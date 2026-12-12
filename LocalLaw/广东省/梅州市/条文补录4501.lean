import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第五十三条（节选）　本市生活垃圾的服务收费实行政府定价，由发展改革主管部门会同市容和环境卫生行政主管部门拟定，报同级人民政府批准后执行。
报批后单项程序核对
-/
def check_e4f9fb83b21e_53 : Rule := ⟨"本市生活垃圾的服务收费实行政府定价，由发展改革主管部门会同市容和环境卫生行政主管部门拟定，", "报", "同级人民政府", .approval, .execute, none⟩
theorem rule_e4f9fb83b21e_53 (e : Evidence) : review check_e4f9fb83b21e_53 e = .met ↔ inOrder check_e4f9fb83b21e_53 e :=
  ordered_iff check_e4f9fb83b21e_53 e
example : tests check_e4f9fb83b21e_53 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第五条（节选）　客家菜名菜名录认定、调整等程序的具体规定由市人民政府商务主管部门制定，并报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_825d5d748cb5_5 : Rule := ⟨"客家菜名菜名录认定、调整等程序的具体规定由市人民政府商务主管部门制定，并", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_825d5d748cb5_5 (e : Evidence) : review check_825d5d748cb5_5 e = .met ↔ inOrder check_825d5d748cb5_5 e :=
  ordered_iff check_825d5d748cb5_5 e
example : tests check_825d5d748cb5_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
