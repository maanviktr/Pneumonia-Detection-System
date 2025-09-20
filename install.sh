#!/bin/bash

# Pneumonia Detection Installation Script

echo "🏥 Pneumonia Detection Setup"
echo "=============================="

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3.7+ first."
    exit 1
fi

echo "✅ Python 3 found: $(python3 --version)"

# Check if pip is installed
if ! command -v pip3 &> /dev/null; then
    echo "❌ pip3 is not installed. Please install pip first."
    exit 1
fi

echo "✅ pip3 found: $(pip3 --version)"

# Create virtual environment (optional)
read -p "Do you want to create a virtual environment? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
    source venv/bin/activate
    echo "✅ Virtual environment created and activated"
fi

# Install requirements
echo "Installing required packages..."
pip3 install -r requirements.txt

if [ $? -eq 0 ]; then
    echo "✅ All packages installed successfully"
else
    echo "❌ Failed to install some packages"
    exit 1
fi

# Check setup
echo "Checking setup..."
python3 -c "import pneumonia_detection.cli; pneumonia_detection.cli.check_setup()"

echo ""
echo "🎉 Setup completed successfully!"
echo ""
echo "Next steps:"
echo "1. Download a chest X-ray dataset to the 'data/' directory"
echo "2. Update image paths in the Jupyter notebook"
echo "3. Run: jupyter notebook"
echo "4. Open scikit_image_segmentation.ipynb"
echo ""
echo "For more information, see README.md"
