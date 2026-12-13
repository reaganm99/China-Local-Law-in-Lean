import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第十二条（节选）　责任范围或者责任人不明确的，由市容和环境卫生行政主管部门确定；责任范围跨区域的，由共同的上一级市容和环境卫生行政主管部门确定。
两处明示条件及对应事项核对
-/
def check_51a243f639ad_12 : Rule :=
  ⟨"责任范围或者责任人不明确的", "由市容和环境卫生行政主管部门确定", "责任范围跨区域的", "由共同的上一级市容和环境卫生行政主管部门确定", .independent⟩
theorem rule_51a243f639ad_12 (e : Evidence) :
    ((review check_51a243f639ad_12 e).1 = .refer check_51a243f639ad_12.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_51a243f639ad_12.first = .yes) ∧
    ((review check_51a243f639ad_12 e).2 = .refer check_51a243f639ad_12.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_51a243f639ad_12.second = .yes ∧ additional check_51a243f639ad_12 e = .yes) :=
  review_iff check_51a243f639ad_12 e
set_option maxRecDepth 4096 in
example : tests check_51a243f639ad_12 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
