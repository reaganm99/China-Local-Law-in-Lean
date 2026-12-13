import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第三十一条（节选）　前款规定以外的地名，可以根据实际需要和环境条件设置地名标志。
转引依据与办理记录
-/
def check_de0b118bafec_31 : Rule :=
  ⟨"前款规定以外的地名，可以", "实际需要和环境条件", "设置地名标志", .direct⟩
theorem rule_de0b118bafec_31 (e : Evidence) :
    documented check_de0b118bafec_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_de0b118bafec_31.matter = .yes ∧
      e.identified check_de0b118bafec_31.basis = .yes ∧ e.fits check_de0b118bafec_31.matter check_de0b118bafec_31.basis = .yes ∧
      condition check_de0b118bafec_31.mode e = true ∧ e.performed check_de0b118bafec_31.basis check_de0b118bafec_31.action = .yes :=
  documented_iff check_de0b118bafec_31 e
example : tests check_de0b118bafec_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第二十四条（节选）　对违反本条例规定的行为，按照《中华人民共和国档案法》、《浙江省实施〈中华人民共和国档案法〉办法》等有关法律法规的规定进行处理。
转引依据与办理记录
-/
def check_36b6f5904303_24 : Rule :=
  ⟨"对违反本条例规定的行为，", "《中华人民共和国档案法》、《浙江省实施〈中华人民共和国档案法〉办法》等有关法律法规的规定", "进行处理", .direct⟩
theorem rule_36b6f5904303_24 (e : Evidence) :
    documented check_36b6f5904303_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_36b6f5904303_24.matter = .yes ∧
      e.identified check_36b6f5904303_24.basis = .yes ∧ e.fits check_36b6f5904303_24.matter check_36b6f5904303_24.basis = .yes ∧
      condition check_36b6f5904303_24.mode e = true ∧ e.performed check_36b6f5904303_24.basis check_36b6f5904303_24.action = .yes :=
  documented_iff check_36b6f5904303_24 e
example : tests check_36b6f5904303_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
