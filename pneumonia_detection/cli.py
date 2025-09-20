#!/usr/bin/env python3
"""
Command-line interface for Pneumonia Detection
"""

import argparse
import sys
import os
from pathlib import Path


def main():
    """Main CLI entry point"""
    parser = argparse.ArgumentParser(
        description="Pneumonia Detection using Image Segmentation",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  pneumonia-detection --help
  pneumonia-detection --version
  pneumonia-detection --check-setup
        """,
    )
    
    parser.add_argument(
        "--version",
        action="version",
        version="Pneumonia Detection 1.0.0"
    )
    
    parser.add_argument(
        "--check-setup",
        action="store_true",
        help="Check if the setup is correct and dependencies are installed"
    )
    
    args = parser.parse_args()
    
    if args.check_setup:
        check_setup()
    else:
        print("Pneumonia Detection CLI")
        print("Use --help for more information")


def check_setup():
    """Check if the setup is correct"""
    print("Checking Pneumonia Detection setup...")
    
    # Check Python version
    python_version = sys.version_info
    if python_version.major < 3 or (python_version.major == 3 and python_version.minor < 7):
        print("❌ Python 3.7+ is required")
        return False
    else:
        print(f"✅ Python {python_version.major}.{python_version.minor}.{python_version.micro}")
    
    # Check required packages
    required_packages = [
        "numpy", "matplotlib", "skimage", "PIL", "tensorflow", "keras", "jupyter"
    ]
    
    missing_packages = []
    for package in required_packages:
        try:
            __import__(package)
            print(f"✅ {package}")
        except ImportError:
            print(f"❌ {package}")
            missing_packages.append(package)
    
    if missing_packages:
        print(f"\n❌ Missing packages: {', '.join(missing_packages)}")
        print("Install them with: pip install -r requirements.txt")
        return False
    
    # Check if notebook exists
    notebook_path = Path("scikit_image_segmentation.ipynb")
    if notebook_path.exists():
        print("✅ Main notebook found")
    else:
        print("❌ Main notebook not found")
        return False
    
    print("\n✅ Setup check completed successfully!")
    print("\nNext steps:")
    print("1. Update image paths in the notebook")
    print("2. Run: jupyter notebook")
    print("3. Open scikit_image_segmentation.ipynb")
    
    return True


if __name__ == "__main__":
    main()
