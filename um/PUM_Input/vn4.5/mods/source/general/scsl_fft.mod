*ID scsl_fft
*DECLARE FOURIE2B
*D FOURIE2B.165
      call dzfft(     0, n, scale, l_data, l_data, l_table, l_work, isy)
*D FOURIE2B.175
      call zdfft(l_sign, n, scale, l_data, l_data, l_table, l_work, isy)
*D FOURIE2B.192
      call dzfft(l_sign, n, scale, l_data, l_data, l_table, l_work, isy)
