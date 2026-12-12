import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第六条（节选）　市、县（区）人民政府及其发展改革、住房和城乡建设、生态环境等行政主管部门对单位和个人的意见建议、举报投诉，应当及时处理。
履行时间限定核对
-/
def check_815670e9a2aa_6 : Rule :=
  ⟨"市、县（区）人民政府及其发展改革、住房和城乡建设、生态环境等行政主管部门对单位和个人的意见建议、举报投诉，应当", "处理", .timely, none⟩
theorem rule_815670e9a2aa_6 (e : Evidence) :
    review check_815670e9a2aa_6 e = .met ↔ fulfilled check_815670e9a2aa_6 e :=
  met_iff check_815670e9a2aa_6 e
example : tests check_815670e9a2aa_6 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第四十一条（节选）　市、县（区）人民政府投资的建设项目应当优先采用符合循环经济生态城市建设要求的设计方案、工艺、材料和技术设备，
履行方式限定核对
-/
def check_815670e9a2aa_41 : Rule :=
  ⟨"市、县（区）人民政府投资的建设项目应当", "采用符合循环经济生态城市建设要求的设计方案、工艺、材料和技术设备", .priority, none⟩
theorem rule_815670e9a2aa_41 (e : Evidence) :
    review check_815670e9a2aa_41 e = .met ↔ fulfilled check_815670e9a2aa_41 e :=
  met_iff check_815670e9a2aa_41 e
example : tests check_815670e9a2aa_41 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
