import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第七条（节选）　市人民政府供水主管部门会同发展改革、财政、自然资源、生态环境、住房城乡建设、卫生健康等部门，根据市国土空间总体规划及相关规划，编制市城市供水专项规划，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_dd076b7da067_7 : Rule := ⟨"市人民政府供水主管部门会同发展改革、财政、自然资源、生态环境、住房城乡建设、卫生健康等部门，根据市国土空间总体规划及相关规划，编制市城市供水专项规划，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_dd076b7da067_7 (e : Evidence) : review check_dd076b7da067_7 e = .met ↔ inOrder check_dd076b7da067_7 e :=
  ordered_iff check_dd076b7da067_7 e
example : tests check_dd076b7da067_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第八条（节选）　市、旗县区人民政府供水主管部门根据供水专项规划和城乡建设发展需要制定年度建设计划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_dd076b7da067_8 : Rule := ⟨"市、旗县区人民政府供水主管部门根据供水专项规划和城乡建设发展需要制定年度建设计划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_dd076b7da067_8 (e : Evidence) : review check_dd076b7da067_8 e = .met ↔ inOrder check_dd076b7da067_8 e :=
  ordered_iff check_dd076b7da067_8 e
example : tests check_dd076b7da067_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第七条（节选）　河道主管部门根据经济社会发展与防洪安全需要，编制河道整治与建设规划和年度计划，报同级人民政府审定后组织实施。
报批后单项程序核对
-/
def check_882f73f9d970_7 : Rule := ⟨"河道主管部门根据经济社会发展与防洪安全需要，编制河道整治与建设规划和年度计划，", "报", "同级人民政府", .decision, .organize, none⟩
theorem rule_882f73f9d970_7 (e : Evidence) : review check_882f73f9d970_7 e = .met ↔ inOrder check_882f73f9d970_7 e :=
  ordered_iff check_882f73f9d970_7 e
example : tests check_882f73f9d970_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
