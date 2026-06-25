def stock_picker(prices)
  # Ketentuan awal
  best_days = [0, 0]
  max_profit = 0

  # Lakukan perulangan untuk setiap hari beli (buy_day)
  prices.each_with_index do |buy_price, buy_day|
    
    # Perulangan untuk hari jual (sell_day) dimulai dari hari SETELAH hari beli
    ((buy_day + 1)...prices.length).each do |sell_day|
      sell_price = prices[sell_day]
      profit = sell_price - buy_price

      # Jika profit saat ini lebih besar dari max_profit sebelumnya, perbarui datanya
      if profit > max_profit
        max_profit = profit
        best_days = [buy_day, sell_day]
      end
    end
  end

  # Kembalikan hasil pasangan hari terbaik
  best_days
end

# --- AREA UNTUK MENCOBA KODE ---
# Test case dari instruksi Anda
prices = [17, 3, 6, 9, 15, 8, 6, 1, 10]
result = stock_picker(prices)

puts "Daftar Harga: #{prices}"
puts "Hari terbaik untuk [Beli, Jual]: #{result}" 
puts "Keuntungan Maksimal: $#{prices[result[1]]} - $#{prices[result[0]]} == $#{prices[result[1]] - prices[result[0]]}"