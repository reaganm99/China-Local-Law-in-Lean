import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第十四条（节选）　建设海水浴场应当由建设单位提出规划设计方案和建设方案，报县、区海水浴场主管部门批准后实施。
报批后单项程序核对
-/
def check_89e5066661fc_14 : Rule := ⟨"建设海水浴场应当由建设单位提出规划设计方案和建设方案，", "报", "县、区海水浴场主管部门", .approval, .implement, none⟩
theorem rule_89e5066661fc_14 (e : Evidence) : review check_89e5066661fc_14 e = .met ↔ inOrder check_89e5066661fc_14 e :=
  ordered_iff check_89e5066661fc_14 e
example : tests check_89e5066661fc_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第二条（节选）　饮用水水源保护区的划定，由市、县级人民政府根据国家有关技术规范提出划定方案，按照规定报省人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_52659eff2075_2 : Rule := ⟨"饮用水水源保护区的划定，由市、县级人民政府根据国家有关技术规范提出划定方案，按照规定", "报", "省人民政府", .approval, .publicNotice, none⟩
theorem rule_52659eff2075_2 (e : Evidence) : review check_52659eff2075_2 e = .met ↔ inOrder check_52659eff2075_2 e :=
  ordered_iff check_52659eff2075_2 e
example : tests check_52659eff2075_2 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
