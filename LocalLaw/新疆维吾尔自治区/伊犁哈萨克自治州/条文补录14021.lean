import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第四十条（节选）　自治州、县(市)人民政府可以根据本条例制定实施办法。
转引依据与办理记录
-/
def check_d069bc92b48a_40 : Rule :=
  ⟨"自治州、县(市)人民政府可以", "本条例", "制定实施办法", .direct⟩
theorem rule_d069bc92b48a_40 (e : Evidence) :
    documented check_d069bc92b48a_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_d069bc92b48a_40.matter = .yes ∧
      e.identified check_d069bc92b48a_40.basis = .yes ∧ e.fits check_d069bc92b48a_40.matter check_d069bc92b48a_40.basis = .yes ∧
      condition check_d069bc92b48a_40.mode e = true ∧ e.performed check_d069bc92b48a_40.basis check_d069bc92b48a_40.action = .yes :=
  documented_iff check_d069bc92b48a_40 e
example : tests check_d069bc92b48a_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第二十五条（节选）　违反本条例应当承担法律责任的行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_524ed0691548_25 : Rule :=
  ⟨"违反本条例应当承担法律责任的行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_524ed0691548_25 (e : Evidence) :
    documented check_524ed0691548_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_524ed0691548_25.matter = .yes ∧
      e.identified check_524ed0691548_25.basis = .yes ∧ e.fits check_524ed0691548_25.matter check_524ed0691548_25.basis = .yes ∧
      condition check_524ed0691548_25.mode e = true ∧ e.performed check_524ed0691548_25.basis check_524ed0691548_25.action = .yes :=
  documented_iff check_524ed0691548_25 e
example : tests check_524ed0691548_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第二十二条（节选）　违反本条例规定的其他行为，应当承担法律责任的，依照《中华人民共和国水污染防治法》等有关法律、法规执行。
转引依据与办理记录
-/
def check_89277aa35227_22 : Rule :=
  ⟨"违反本条例规定的其他行为，应当承担法律责任的，", "《中华人民共和国水污染防治法》等有关法律、法规", "执行", .direct⟩
theorem rule_89277aa35227_22 (e : Evidence) :
    documented check_89277aa35227_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_89277aa35227_22.matter = .yes ∧
      e.identified check_89277aa35227_22.basis = .yes ∧ e.fits check_89277aa35227_22.matter check_89277aa35227_22.basis = .yes ∧
      condition check_89277aa35227_22.mode e = true ∧ e.performed check_89277aa35227_22.basis check_89277aa35227_22.action = .yes :=
  documented_iff check_89277aa35227_22 e
example : tests check_89277aa35227_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第五十七条（节选）　伊犁哈萨克自治州奎屯市人民政府遵照本条例对在辖区内的生态环境保护实施监督与管理。
转引依据与办理记录
-/
def check_b9019dab9155_57 : Rule :=
  ⟨"伊犁哈萨克自治州奎屯市人民政府", "本条例", "对在辖区内的生态环境保护实施监督与管理", .direct⟩
theorem rule_b9019dab9155_57 (e : Evidence) :
    documented check_b9019dab9155_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_b9019dab9155_57.matter = .yes ∧
      e.identified check_b9019dab9155_57.basis = .yes ∧ e.fits check_b9019dab9155_57.matter check_b9019dab9155_57.basis = .yes ∧
      condition check_b9019dab9155_57.mode e = true ∧ e.performed check_b9019dab9155_57.basis check_b9019dab9155_57.action = .yes :=
  documented_iff check_b9019dab9155_57 e
example : tests check_b9019dab9155_57 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第二十二条（节选）　违反本条例应当承担法律责任的行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_29e59cab8284_22 : Rule :=
  ⟨"违反本条例应当承担法律责任的行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_29e59cab8284_22 (e : Evidence) :
    documented check_29e59cab8284_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_29e59cab8284_22.matter = .yes ∧
      e.identified check_29e59cab8284_22.basis = .yes ∧ e.fits check_29e59cab8284_22.matter check_29e59cab8284_22.basis = .yes ∧
      condition check_29e59cab8284_22.mode e = true ∧ e.performed check_29e59cab8284_22.basis check_29e59cab8284_22.action = .yes :=
  documented_iff check_29e59cab8284_22 e
example : tests check_29e59cab8284_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
