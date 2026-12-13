import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第十三条（节选）　代表在代表大会会议期间提出的议案经大会主席团决定改作建议、批评和意见办理的和代表在闭会期间提出的建议、批评和意见，均按本办法办理。
明确转引的办理依据及事项
-/
def check_a88871655d06_13 : Rule :=
  ⟨"代表在代表大会会议期间提出的议案经大会主席团决定改作建议、批评和意见办理的和代表在闭会期间提出的建议、批评和意见，均", "本办法", "办理", .direct⟩
theorem rule_a88871655d06_13 (e : Evidence) :
    documented check_a88871655d06_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_a88871655d06_13.matter = .yes ∧
      e.identified check_a88871655d06_13.basis = .yes ∧ e.fits check_a88871655d06_13.matter check_a88871655d06_13.basis = .yes ∧
      condition check_a88871655d06_13.mode e = true ∧ e.performed check_a88871655d06_13.basis check_a88871655d06_13.action = .yes :=
  documented_iff check_a88871655d06_13 e
example : tests check_a88871655d06_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第八条（节选）　对在省医学科学院发展促进工作中做出突出贡献的组织或者个人，按照国家和省有关规定给予表彰奖励。
明确转引的办理依据及事项
-/
def check_724feb0f9d73_8 : Rule :=
  ⟨"对在省医学科学院发展促进工作中做出突出贡献的组织或者个人，", "国家和省有关规定", "给予表彰奖励", .direct⟩
theorem rule_724feb0f9d73_8 (e : Evidence) :
    documented check_724feb0f9d73_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_724feb0f9d73_8.matter = .yes ∧
      e.identified check_724feb0f9d73_8.basis = .yes ∧ e.fits check_724feb0f9d73_8.matter check_724feb0f9d73_8.basis = .yes ∧
      condition check_724feb0f9d73_8.mode e = true ∧ e.performed check_724feb0f9d73_8.basis check_724feb0f9d73_8.action = .yes :=
  documented_iff check_724feb0f9d73_8 e
example : tests check_724feb0f9d73_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
