import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第三十一条（节选）　市、县（区）人民政府及其有关部门在优化营商环境工作中不作为、慢作为、乱作为，未依法履行职责或者侵犯市场主体合法权益，违反法律、法规及本条例规定的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_5888c4d61225_31 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门在优化营商环境工作中不作为、慢作为、乱作为，未依法履行职责或者侵犯市场主体合法权益，违反法律、法规及本条例规定的", "由有权机关责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_5888c4d61225_31 (e : Evidence) :
    ((review check_5888c4d61225_31 e).1 = .refer check_5888c4d61225_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5888c4d61225_31.first = .yes) ∧
    ((review check_5888c4d61225_31 e).2 = .refer check_5888c4d61225_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5888c4d61225_31.second = .yes ∧ additional check_5888c4d61225_31 e = .yes) :=
  review_iff check_5888c4d61225_31 e
set_option maxRecDepth 4096 in
example : tests check_5888c4d61225_31 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
