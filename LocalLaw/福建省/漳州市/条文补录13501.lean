import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第四十九条（节选）　省人民代表大会常务委员会不予批准的法规，由法制委员会对法规进行修改，经主任会议决定列入常务委员会会议议程，按照本条例第四十三条规定的程序表决通过后，再报请省人民代表大会常务委员会批准。
转引依据与办理记录
-/
def check_a97c2fdcdf8b_49 : Rule :=
  ⟨"省人民代表大会常务委员会不予批准的法规，由法制委员会对法规进行修改，经主任会议决定列入常务委员会会议议程，", "本条例第四十三条规定的程序", "表决通过后，再报请省人民代表大会常务委员会批准", .direct⟩
theorem rule_a97c2fdcdf8b_49 (e : Evidence) :
    documented check_a97c2fdcdf8b_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_a97c2fdcdf8b_49.matter = .yes ∧
      e.identified check_a97c2fdcdf8b_49.basis = .yes ∧ e.fits check_a97c2fdcdf8b_49.matter check_a97c2fdcdf8b_49.basis = .yes ∧
      condition check_a97c2fdcdf8b_49.mode e = true ∧ e.performed check_a97c2fdcdf8b_49.basis check_a97c2fdcdf8b_49.action = .yes :=
  documented_iff check_a97c2fdcdf8b_49 e
example : tests check_a97c2fdcdf8b_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第三十七条（节选）　其他违反户外广告和招牌管理的行为，法律、法规已有法律责任规定的，按照其规定予以执行。
转引依据与办理记录
-/
def check_5385b59c8073_37 : Rule :=
  ⟨"其他违反户外广告和招牌管理的行为，法律、法规已有法律责任规定的，", "其规定", "予以执行", .direct⟩
theorem rule_5385b59c8073_37 (e : Evidence) :
    documented check_5385b59c8073_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_5385b59c8073_37.matter = .yes ∧
      e.identified check_5385b59c8073_37.basis = .yes ∧ e.fits check_5385b59c8073_37.matter check_5385b59c8073_37.basis = .yes ∧
      condition check_5385b59c8073_37.mode e = true ∧ e.performed check_5385b59c8073_37.basis check_5385b59c8073_37.action = .yes :=
  documented_iff check_5385b59c8073_37 e
example : tests check_5385b59c8073_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
