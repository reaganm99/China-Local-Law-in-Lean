import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第三十条（节选）　从事电子信息产品设计、制造、软件开发，应当按照《中华人民共和国标准化法》的有关规定组织生产、开发，保证产品和服务质量。
转引依据与办理记录
-/
def check_1ac8ba9c4060_30 : Rule :=
  ⟨"从事电子信息产品设计、制造、软件开发，应当", "《中华人民共和国标准化法》的有关规定", "组织生产、开发，保证产品和服务质量", .direct⟩
theorem rule_1ac8ba9c4060_30 (e : Evidence) :
    documented check_1ac8ba9c4060_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_1ac8ba9c4060_30.matter = .yes ∧
      e.identified check_1ac8ba9c4060_30.basis = .yes ∧ e.fits check_1ac8ba9c4060_30.matter check_1ac8ba9c4060_30.basis = .yes ∧
      condition check_1ac8ba9c4060_30.mode e = true ∧ e.performed check_1ac8ba9c4060_30.basis check_1ac8ba9c4060_30.action = .yes :=
  documented_iff check_1ac8ba9c4060_30 e
example : tests check_1ac8ba9c4060_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第三十三条（节选）　对违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_3afcb192b6e7_33 : Rule :=
  ⟨"对违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_3afcb192b6e7_33 (e : Evidence) :
    documented check_3afcb192b6e7_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_3afcb192b6e7_33.matter = .yes ∧
      e.identified check_3afcb192b6e7_33.basis = .yes ∧ e.fits check_3afcb192b6e7_33.matter check_3afcb192b6e7_33.basis = .yes ∧
      condition check_3afcb192b6e7_33.mode e = true ∧ e.performed check_3afcb192b6e7_33.basis check_3afcb192b6e7_33.action = .yes :=
  documented_iff check_3afcb192b6e7_33 e
example : tests check_3afcb192b6e7_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
