import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第十三条（节选）　住宅电梯使用单位无法确定的，住宅物业所在地的镇人民政府、街道办事处应当督促电梯所有权人及时确定使用单位；经过书面督促仍不能确定使用单位的，由住宅物业所在地的镇人民政府、街道办事处指定使用单位。
两处明示条件及对应事项核对
-/
def check_ff2e9311b668_13 : Rule :=
  ⟨"住宅电梯使用单位无法确定的", "住宅物业所在地的镇人民政府、街道办事处应当督促电梯所有权人及时确定使用单位", "经过书面督促仍不能确定使用单位的", "由住宅物业所在地的镇人民政府、街道办事处指定使用单位", .independent⟩
theorem rule_ff2e9311b668_13 (e : Evidence) :
    ((review check_ff2e9311b668_13 e).1 = .refer check_ff2e9311b668_13.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ff2e9311b668_13.first = .yes) ∧
    ((review check_ff2e9311b668_13 e).2 = .refer check_ff2e9311b668_13.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ff2e9311b668_13.second = .yes ∧ additional check_ff2e9311b668_13 e = .yes) :=
  review_iff check_ff2e9311b668_13 e
set_option maxRecDepth 4096 in
example : tests check_ff2e9311b668_13 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
