import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第十五条（节选）　城市公园和广场名录、类别和等级的确定和调整，由县级以上人民政府城市公园和广场主管部门根据相关规范和标准提出意见，报县级以上人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_04dc8b47d38f_15 : Rule := ⟨"城市公园和广场名录、类别和等级的确定和调整，由县级以上人民政府城市公园和广场主管部门根据相关规范和标准提出意见，", "报", "县级以上人民政府", .approval, .publicNotice, none⟩
theorem rule_04dc8b47d38f_15 (e : Evidence) : review check_04dc8b47d38f_15 e = .met ↔ inOrder check_04dc8b47d38f_15 e :=
  ordered_iff check_04dc8b47d38f_15 e
example : tests check_04dc8b47d38f_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第十七条（节选）　编制、调整织金古城保护名录，由织金古城管理机构会同有关部门组织专家论证并向社会公示，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_3ce9f09745cc_17 : Rule := ⟨"编制、调整织金古城保护名录，由织金古城管理机构会同有关部门组织专家论证并向社会公示，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_3ce9f09745cc_17 (e : Evidence) : review check_3ce9f09745cc_17 e = .met ↔ inOrder check_3ce9f09745cc_17 e :=
  ordered_iff check_3ce9f09745cc_17 e
example : tests check_3ce9f09745cc_17 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第九条（节选）　饮用水水源地保护名录由县级人民政府水行政主管部门会同生态环境等部门拟定和调整，报市人民政府核准后向社会公布。
报批后单项程序核对
-/
def check_c65d18a93cf7_9 : Rule := ⟨"饮用水水源地保护名录由县级人民政府水行政主管部门会同生态环境等部门拟定和调整，", "报", "市人民政府", .confirmation, .publicNotice, none⟩
theorem rule_c65d18a93cf7_9 (e : Evidence) : review check_c65d18a93cf7_9 e = .met ↔ inOrder check_c65d18a93cf7_9 e :=
  ordered_iff check_c65d18a93cf7_9 e
example : tests check_c65d18a93cf7_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第十三条（节选）　因城乡规划调整，自然环境改变或者取水发生变化，导致饮用水水源保护范围需要作出调整或者取消的，由市人民政府提出方案，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_c65d18a93cf7_13 : Rule := ⟨"因城乡规划调整，自然环境改变或者取水发生变化，导致饮用水水源保护范围需要作出调整或者取消的，由市人民政府提出方案，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_c65d18a93cf7_13 (e : Evidence) : review check_c65d18a93cf7_13 e = .met ↔ inOrder check_c65d18a93cf7_13 e :=
  ordered_iff check_c65d18a93cf7_13 e
example : tests check_c65d18a93cf7_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
