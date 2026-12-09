class AxyvoraMl < Formula
  include Language::Python::Virtualenv

  desc "NumPy-native deep learning framework with a model server and CLI"
  homepage "https://github.com/vishwas1234567/Axyvora-ML"
  url "https://github.com/vishwas1234567/Axyvora-ML/releases/download/v0.2.0/axyvora_ml-0.2.0.tar.gz"
  sha256 "de144e3b0b4792b28a90356cdcbca2d33760b953c5063bedb9fa07a21b8ab446"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "numpy"
  depends_on "python@3.14"

  def install
    # The only runtime dependency, NumPy, comes from Homebrew's numpy formula (system site-packages);
    # pip builds this package from the source archive with setuptools in an isolated environment.
    virtualenv_install_with_resources
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/axyvora --version").strip
    system bin/"axyvora", "info"
    system libexec/"bin/python", "-c", <<~PYTHON
      import axyvora as ax
      assert ax.grad(lambda x: x ** 3)(2.0).item() == 12.0
      import numpy as np
      print("numpy", np.__version__)
    PYTHON
  end
end
