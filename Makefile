SCRIPT = starnet/scripts/train_StarNet.py
DATA = home/scratch/raw_mpia_spectra_GES_paper
SAVE = home/minjih/scratch/starnet_train

train:
	PYTHONPATH=. python3 $(SCRIPT) \
	--data_path $(DATA) \
  	--num_train 50000 \
  	--targets teff logg M_H a_M \
  	--spec_key spectra_starnetnorm \
  	--save_folder $(SAVE) \
  	--batch_size 32 \
  	--epochs 35 \
  	--model_type StarNet2017

clean:
	rm -rf $(SAVE)/*