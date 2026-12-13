import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第四十一条（节选）　各级人民政府和有关部门以及有管理和服务职责的工作人员在优化营商环境工作中违反本条例相关规定，未依法履行职责或者侵犯市场主体合法权益的，由有权机关责令改正；情节严重的，对直接负责人和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_1135e221887c_41 : Rule :=
  ⟨"各级人民政府和有关部门以及有管理和服务职责的工作人员在优化营商环境工作中违反本条例相关规定，未依法履行职责或者侵犯市场主体合法权益的", "由有权机关责令改正", "情节严重的", "对直接负责人和其他直接责任人员依法给予处分", .degree⟩
theorem rule_1135e221887c_41 (e : Evidence) :
    ((review check_1135e221887c_41 e).1 = .refer check_1135e221887c_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1135e221887c_41.first = .yes) ∧
    ((review check_1135e221887c_41 e).2 = .refer check_1135e221887c_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1135e221887c_41.second = .yes ∧ additional check_1135e221887c_41 e = .yes) :=
  review_iff check_1135e221887c_41 e
set_option maxRecDepth 4096 in
example : tests check_1135e221887c_41 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
