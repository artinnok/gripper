class Gripper < Formula
  include Language::Python::Virtualenv

  desc "Manage cloud GPUs and their time to live from the terminal"
  homepage "https://github.com/artinnok/gripper"
  url "https://github.com/artinnok/gripper/archive/0b2eb0a002bf909f216eb3fef7a40bb90ae4b56c.tar.gz"
  version "0.1.0"
  sha256 "4a6e2d25bdc69e9555676348b3605c6b3e6e2044f1eaa1253863338deb0ed7e3"
  license "Apache-2.0"

  depends_on "uv" => :build
  depends_on "python@3.15"

  on_linux do
    depends_on "openssh"
  end

  def fetch
    ENV["UV_CACHE_DIR"] = buildpath/".uv-cache"
    system "uv", "export", "--locked", "--no-default-groups", "--no-emit-project",
                 "--python", python, "--output-file", "requirements.txt"
    system python, "-m", "pip", "download", "--require-hashes", "--only-binary=:all:",
                   "--dest", "wheels", "-r", "requirements.txt"
    system "uv", "build", "--python", python, "--wheel", "--out-dir", "wheels"
  end

  def install
    virtualenv_create(libexec, python, system_site_packages: false)
    system python, "-m", "pip", "--python", libexec/"bin/python", "install",
                   "--no-index", "--find-links", buildpath/"wheels", "gripper==#{version}"
    bin.install_symlink libexec/"bin/gripper"
    cp tap.path/"LICENSE", prefix
  end

  def python
    formula_opt_bin("python@3.15")/"python3.15"
  end

  test do
    assert_equal [], JSON.parse(shell_output("#{bin}/gripper ls --output json"))
    assert_path_exists testpath/".gripper/state.db"

    (testpath/".gripper/config.toml").write <<~TOML
      [providers.vast]
      api_key = "local-test"
    TOML
    providers = JSON.parse(shell_output("#{bin}/gripper providers --output json"))
    assert_equal ["vast"], providers.select { |provider| provider.fetch("configured") }
                                    .map { |provider| provider.fetch("name") }
  end
end
