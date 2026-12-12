import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第五十八条（节选）　建设单位或者个人应当委托具有甲级建筑设计资质以及相应专业设计资质的单位编制方案，按照规定征求有关部门意见，报市城乡规划主管部门批准后实施。
报批后单项程序核对
-/
def check_01de1bcc0d36_58 : Rule := ⟨"建设单位或者个人应当委托具有甲级建筑设计资质以及相应专业设计资质的单位编制方案，按照规定征求有关部门意见，", "报", "市城乡规划主管部门", .approval, .implement, none⟩
theorem rule_01de1bcc0d36_58 (e : Evidence) : review check_01de1bcc0d36_58 e = .met ↔ inOrder check_01de1bcc0d36_58 e :=
  ordered_iff check_01de1bcc0d36_58 e
example : tests check_01de1bcc0d36_58 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第四十八条（节选）　建设单位或者个人应当委托具有相应专业设计资质的单位编制方案，按照规定征求有关部门意见，报城乡规划主管部门批准后实施。
报批后单项程序核对
-/
def check_f8e0212388ad_48 : Rule := ⟨"建设单位或者个人应当委托具有相应专业设计资质的单位编制方案，按照规定征求有关部门意见，", "报", "城乡规划主管部门", .approval, .implement, none⟩
theorem rule_f8e0212388ad_48 (e : Evidence) : review check_f8e0212388ad_48 e = .met ↔ inOrder check_f8e0212388ad_48 e :=
  ordered_iff check_f8e0212388ad_48 e
example : tests check_f8e0212388ad_48 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第七条（节选）　青岛市环境空气质量功能区划，由市生态环境主管部门划分，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_1f8d1c09cb9c_7 : Rule := ⟨"青岛市环境空气质量功能区划，由市生态环境主管部门划分，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_1f8d1c09cb9c_7 (e : Evidence) : review check_1f8d1c09cb9c_7 e = .met ↔ inOrder check_1f8d1c09cb9c_7 e :=
  ordered_iff check_1f8d1c09cb9c_7 e
example : tests check_1f8d1c09cb9c_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第五条（节选）　河道名录及起止界址由河道主管机关会同有关行政管理部门按照河道管理权限和有关规定编制，报本级人民政府批准后公布。
报批后单项程序核对
-/
def check_a4849ce809c9_5 : Rule := ⟨"河道名录及起止界址由河道主管机关会同有关行政管理部门按照河道管理权限和有关规定编制，", "报", "本级人民政府", .approval, .publish, none⟩
theorem rule_a4849ce809c9_5 (e : Evidence) : review check_a4849ce809c9_5 e = .met ↔ inOrder check_a4849ce809c9_5 e :=
  ordered_iff check_a4849ce809c9_5 e
example : tests check_a4849ce809c9_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第十六条（节选）　市渔业行政主管部门根据国家和省下达的捕捞限额总量,提出分解方案,报市人民政府批准后实施。
报批后单项程序核对
-/
def check_0072a0012f50_16 : Rule := ⟨"市渔业行政主管部门根据国家和省下达的捕捞限额总量,提出分解方案,", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_0072a0012f50_16 (e : Evidence) : review check_0072a0012f50_16 e = .met ↔ inOrder check_0072a0012f50_16 e :=
  ordered_iff check_0072a0012f50_16 e
example : tests check_0072a0012f50_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第十六条（节选）　分散式饮用水水源，由区（市）生态环境、水务等部门会同镇人民政府、街道办事处组织划定保护范围，报区（市）人民政府批准后实施。
报批后单项程序核对
-/
def check_018cd44129b4_16 : Rule := ⟨"分散式饮用水水源，由区（市）生态环境、水务等部门会同镇人民政府、街道办事处组织划定保护范围，", "报", "区（市）人民政府", .approval, .implement, none⟩
theorem rule_018cd44129b4_16 (e : Evidence) : review check_018cd44129b4_16 e = .met ↔ inOrder check_018cd44129b4_16 e :=
  ordered_iff check_018cd44129b4_16 e
example : tests check_018cd44129b4_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
