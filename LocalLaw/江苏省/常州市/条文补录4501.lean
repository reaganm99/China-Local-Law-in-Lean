import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第三十六条（节选）　儿童参与的具体办法由市人民政府负责妇女儿童工作的机构制定，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_d3c245e3de8e_36 : Rule := ⟨"儿童参与的具体办法由市人民政府负责妇女儿童工作的机构制定，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_d3c245e3de8e_36 (e : Evidence) : review check_d3c245e3de8e_36 e = .met ↔ inOrder check_d3c245e3de8e_36 e :=
  ordered_iff check_d3c245e3de8e_36 e
example : tests check_d3c245e3de8e_36 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第九条（节选）　市、县级市自然资源和规划主管部门应当会同本级住房城乡建设、管线行业主管部门，根据国土空间总体规划，组织编制地下管线综合规划，统筹各类地下管线专业规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_365cc74902ec_9 : Rule := ⟨"市、县级市自然资源和规划主管部门应当会同本级住房城乡建设、管线行业主管部门，根据国土空间总体规划，组织编制地下管线综合规划，统筹各类地下管线专业规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_365cc74902ec_9 (e : Evidence) : review check_365cc74902ec_9 e = .met ↔ inOrder check_365cc74902ec_9 e :=
  ordered_iff check_365cc74902ec_9 e
example : tests check_365cc74902ec_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第十四条（节选）　市级河道管理范围由市水行政主管部门会同自然资源和规划等主管部门提出划定意见，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_9009cfd5370c_14 : Rule := ⟨"市级河道管理范围由市水行政主管部门会同自然资源和规划等主管部门提出划定意见，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_9009cfd5370c_14 (e : Evidence) : review check_9009cfd5370c_14 e = .met ↔ inOrder check_9009cfd5370c_14 e :=
  ordered_iff check_9009cfd5370c_14 e
example : tests check_9009cfd5370c_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
