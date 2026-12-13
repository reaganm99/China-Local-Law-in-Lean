import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第二十二条（节选）　有关单位和个人在优化营商环境工作中违反本条例有关规定，未依法履行职责或者侵犯市场主体合法权益的，由有权机关责令改正；情节严重的，对直接负责人和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_6504949c0f4e_22 : Rule :=
  ⟨"有关单位和个人在优化营商环境工作中违反本条例有关规定，未依法履行职责或者侵犯市场主体合法权益的", "由有权机关责令改正", "情节严重的", "对直接负责人和其他直接责任人员依法给予处分", .degree⟩
theorem rule_6504949c0f4e_22 (e : Evidence) :
    ((review check_6504949c0f4e_22 e).1 = .refer check_6504949c0f4e_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6504949c0f4e_22.first = .yes) ∧
    ((review check_6504949c0f4e_22 e).2 = .refer check_6504949c0f4e_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6504949c0f4e_22.second = .yes ∧ additional check_6504949c0f4e_22 e = .yes) :=
  review_iff check_6504949c0f4e_22 e
set_option maxRecDepth 4096 in
example : tests check_6504949c0f4e_22 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
