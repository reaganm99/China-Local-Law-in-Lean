import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第二十七条（节选）　城市供热管网覆盖范围内具备供热条件的新建住宅小区，热用户达到百分之四十八以上的，供热企业应当供热；热用户未达到百分之四十八的，由开发建设单位与供热企业协商供热。
两处明示条件及对应事项核对
-/
def check_5d7cb166ef77_27 : Rule :=
  ⟨"城市供热管网覆盖范围内具备供热条件的新建住宅小区，热用户达到百分之四十八以上的", "供热企业应当供热", "热用户未达到百分之四十八的", "由开发建设单位与供热企业协商供热", .independent⟩
theorem rule_5d7cb166ef77_27 (e : Evidence) :
    ((review check_5d7cb166ef77_27 e).1 = .refer check_5d7cb166ef77_27.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5d7cb166ef77_27.first = .yes) ∧
    ((review check_5d7cb166ef77_27 e).2 = .refer check_5d7cb166ef77_27.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5d7cb166ef77_27.second = .yes ∧ additional check_5d7cb166ef77_27 e = .yes) :=
  review_iff check_5d7cb166ef77_27 e
set_option maxRecDepth 4096 in
example : tests check_5d7cb166ef77_27 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
