#!/bin/bash

case $MODEL in
	
	Korla/Wav2Vec2BertForCTC-hsb-2024)
		if [ ! -e /cache/Korla_Wav2Vec2BertForCTC-hsb-2024 ]; then
			git clone https://huggingface.co/Korla/Wav2Vec2BertForCTC-hsb /cache/Korla_Wav2Vec2BertForCTC-hsb-2024
		fi
		
		pushd /cache/Korla_Wav2Vec2BertForCTC-hsb-2024
		git checkout f24ed5bdee8bee672db9f9cc758a03e1482b2450
		popd

		# copy to output folder
		mkdir -p /output/Korla/Wav2Vec2BertForCTC-hsb-2024/
		cp /cache/Korla_Wav2Vec2BertForCTC-hsb-2024/*.json        /output/Korla/Wav2Vec2BertForCTC-hsb-2024/
		cp /cache/Korla_Wav2Vec2BertForCTC-hsb-2024/*.safetensors /output/Korla/Wav2Vec2BertForCTC-hsb-2024/
		cp /cache/Korla_Wav2Vec2BertForCTC-hsb-2024/*.md          /output/Korla/Wav2Vec2BertForCTC-hsb-2024/

		ls -l /output/Korla/Wav2Vec2BertForCTC-hsb-2024/

		;;
		
	Korla/Wav2Vec2BertForCTC-hsb-2025)
		if [ ! -e /cache/Korla_Wav2Vec2BertForCTC-hsb-2025 ]; then
			git clone https://huggingface.co/Korla/Wav2Vec2BertForCTC-hsb /cache/Korla_Wav2Vec2BertForCTC-hsb-2025
		fi
		
		pushd /cache/Korla_Wav2Vec2BertForCTC-hsb-2025
		git checkout 585ce204aaf6471087cf981677f0d6e35cce8f17
		popd

		# copy to output folder
		mkdir -p /output/Korla/Wav2Vec2BertForCTC-hsb-2025/
		cp /cache/Korla_Wav2Vec2BertForCTC-hsb-2025/*.json        /output/Korla/Wav2Vec2BertForCTC-hsb-2025/
		cp /cache/Korla_Wav2Vec2BertForCTC-hsb-2025/*.safetensors /output/Korla/Wav2Vec2BertForCTC-hsb-2025/
		cp /cache/Korla_Wav2Vec2BertForCTC-hsb-2025/*.md          /output/Korla/Wav2Vec2BertForCTC-hsb-2025/
		
		ls -l /output/Korla/Wav2Vec2BertForCTC-hsb-2025/

		;;
		
	Korla/Wav2Vec2BertForCTC-hsb-0)
		if [ ! -e /cache/Korla_Wav2Vec2BertForCTC-hsb-0 ]; then
			git clone https://huggingface.co/Korla/Wav2Vec2BertForCTC-hsb-0 /cache/Korla_Wav2Vec2BertForCTC-hsb-0
		fi
		
		pushd /cache/Korla_Wav2Vec2BertForCTC-hsb-0
		# git checkout 585ce204aaf6471087cf981677f0d6e35cce8f17
		popd
		
		# copy unprocessed version to output for usage by forcealign scripts
		mkdir -p /output/Korla/Wav2Vec2BertForCTC-hsb-0/
		cp /cache/Korla_Wav2Vec2BertForCTC-hsb-0/*.json        /output/Korla/Wav2Vec2BertForCTC-hsb-0/
		cp /cache/Korla_Wav2Vec2BertForCTC-hsb-0/*.safetensors /output/Korla/Wav2Vec2BertForCTC-hsb-0/
		cp /cache/Korla_Wav2Vec2BertForCTC-hsb-0/*.md          /output/Korla/Wav2Vec2BertForCTC-hsb-0/

		mkdir -p /output/Korla/Wav2Vec2BertForCTC-hsb-0/onnx/
		python3 ./convert-to-onnx.py     /cache/Korla_Wav2Vec2BertForCTC-hsb-0/                    /output/Korla/Wav2Vec2BertForCTC-hsb-0/onnx/wav2vec2.onnx 
		python3 ./convert-to-openvino.py /output/Korla/Wav2Vec2BertForCTC-hsb-0/onnx/wav2vec2.onnx /output/Korla/Wav2Vec2BertForCTC-hsb-0/openvino/ov_fp16/model.xml
		
		ls -l /output/Korla/Wav2Vec2BertForCTC-hsb-0/

		;;
		
	*)
		echo "Model $MODEL unknown!"
		;;
	
esac
