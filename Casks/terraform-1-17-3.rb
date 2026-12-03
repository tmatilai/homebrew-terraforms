cask "terraform-1-17-3" do
  arch arm: "arm64", intel: "amd64"

  version "1.17.3"
  sha256 arm:   "1ec818694f4905a016f34daf131ea6e8a058d1c8fb031eca3b63a19d1f22d184",
         intel: "f5dc415ff9368b0856f3c97c90191bf4715f9f9cfcbd6e9c9926515cd1f9f2c4"

  url "https://releases.hashicorp.com/terraform/#{version}/terraform_#{version}_darwin_#{arch}.zip"
  name "Terraform"
  homepage "https://www.terraform.io/"

  # Binaries not installed as multiple versions are expected to coexist.
  # Normally the wanted version is selected with `chtf`.
  stage_only true
end
