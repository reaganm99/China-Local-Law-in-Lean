import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文节选
第三条（节选）　华强沟水库饮用水水源保护区、准保护区的划定和调整，由德阳市人民政府提出方案，依法报省人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_423f8109b586_3 : Rule := ⟨"华强沟水库饮用水水源保护区、准保护区的划定和调整，由德阳市人民政府提出方案，依法", "报", "省人民政府", .approval, .publicNotice, none⟩
theorem rule_423f8109b586_3 (e : Evidence) : review check_423f8109b586_3 e = .met ↔ inOrder check_423f8109b586_3 e :=
  ordered_iff check_423f8109b586_3 e
example : tests check_423f8109b586_3 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第十一条（节选）　经济和信息化主管部门会同发展改革、生态环境等相关部门，按照国家综合性产业政策目录，严格控制污染大气的产业发展，提出淘汰落后产能年度计划，报同级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_2f28138581ab_11 : Rule := ⟨"经济和信息化主管部门会同发展改革、生态环境等相关部门，按照国家综合性产业政策目录，严格控制污染大气的产业发展，提出淘汰落后产能年度计划，", "报", "同级人民政府", .approval, .publish, some .implement⟩
theorem rule_2f28138581ab_11 (e : Evidence) : review check_2f28138581ab_11 e = .met ↔ inOrder check_2f28138581ab_11 e :=
  ordered_iff check_2f28138581ab_11 e
example : tests check_2f28138581ab_11 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
