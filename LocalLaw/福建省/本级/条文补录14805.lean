import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第二十四条（节选）　发生林权争议的，不得核发林木采伐许可证；林木采伐许可证核发后，发现有林权争议的，应当由发证机关通知暂停采伐。
两处明示条件及对应事项核对
-/
def check_16e65e9f344c_24 : Rule :=
  ⟨"发生林权争议的", "不得核发林木采伐许可证", "林木采伐许可证核发后，发现有林权争议的", "应当由发证机关通知暂停采伐", .independent⟩
theorem rule_16e65e9f344c_24 (e : Evidence) :
    ((review check_16e65e9f344c_24 e).1 = .refer check_16e65e9f344c_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_16e65e9f344c_24.first = .yes) ∧
    ((review check_16e65e9f344c_24 e).2 = .refer check_16e65e9f344c_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_16e65e9f344c_24.second = .yes ∧ additional check_16e65e9f344c_24 e = .yes) :=
  review_iff check_16e65e9f344c_24 e
set_option maxRecDepth 4096 in
example : tests check_16e65e9f344c_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
