# Data Directory

This directory should contain your chest X-ray dataset.

## Recommended Structure

```
data/
├── chest_xray/
│   ├── train/
│   │   ├── NORMAL/
│   │   │   ├── IM-0001-0001.jpeg
│   │   │   ├── IM-0002-0001.jpeg
│   │   │   └── ...
│   │   └── PNEUMONIA/
│   │       ├── person1_bacteria_1.jpeg
│   │       ├── person1_virus_1.jpeg
│   │       └── ...
│   ├── test/
│   │   ├── NORMAL/
│   │   │   ├── IM-0025-0001.jpeg
│   │   │   └── ...
│   │   └── PNEUMONIA/
│   │       ├── person1_bacteria_2.jpeg
│   │       └── ...
│   └── val/
│       ├── NORMAL/
│       └── PNEUMONIA/
└── sample_images/
    └── peacock.jpg  # Optional: for SLIC and Felzenszwalb examples
```

## Dataset Sources

You can download chest X-ray datasets from:

1. **Kaggle - Chest X-Ray Images (Pneumonia)**
   - URL: https://www.kaggle.com/paultimothymooney/chest-xray-pneumonia
   - Contains: 5,863 X-Ray images (JPEG) and 2 categories (Pneumonia/Normal)

2. **NIH Chest X-ray Dataset**
   - URL: https://www.kaggle.com/nih-chest-xrays/data
   - Contains: 112,120 frontal-view chest X-ray images

## Usage

1. Download your preferred dataset
2. Extract it to the `data/` directory
3. Update the paths in the Jupyter notebook to match your dataset structure
4. Run the segmentation algorithms on your images

## Notes

- Make sure images are in JPEG format
- The notebook expects the structure shown above
- You can modify the paths in the notebook to match your specific dataset structure
