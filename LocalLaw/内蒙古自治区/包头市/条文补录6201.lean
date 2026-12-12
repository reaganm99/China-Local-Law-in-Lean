import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第十一条（节选）　在评定专业技术职务任职资格和聘任专业技术职务时，对于获得专利权的发明人、设计人应当优先评聘。
履行方式限定核对
-/
def check_511dfeb2afa4_11 : Rule :=
  ⟨"在评定专业技术职务任职资格和聘任专业技术职务时，对于获得专利权的发明人、设计人应当", "评聘", .priority, none⟩
theorem rule_511dfeb2afa4_11 (e : Evidence) :
    review check_511dfeb2afa4_11 e = .met ↔ fulfilled check_511dfeb2afa4_11 e :=
  met_iff check_511dfeb2afa4_11 e
example : tests check_511dfeb2afa4_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第六十七条（节选）　街道办事处、居民委员会、嘎查村民委员会、物业服务企业发现本区域内违法建设行为时，有权予以制止，同时应当及时向城乡规划主管部门、城市管理部门、乡镇人民政府报告，
履行时间限定核对
-/
def check_4bcc27febdad_67 : Rule :=
  ⟨"街道办事处、居民委员会、嘎查村民委员会、物业服务企业发现本区域内违法建设行为时，有权予以制止，同时应当", "向城乡规划主管部门、城市管理部门、乡镇人民政府报告", .timely, none⟩
theorem rule_4bcc27febdad_67 (e : Evidence) :
    review check_4bcc27febdad_67 e = .met ↔ fulfilled check_4bcc27febdad_67 e :=
  met_iff check_4bcc27febdad_67 e
example : tests check_4bcc27febdad_67 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第五十八条（节选）　出现照明设施损坏情况，应当及时更换。
履行时间限定核对
-/
def check_2adbdcce9b70_58 : Rule :=
  ⟨"出现照明设施损坏情况，应当", "更换", .timely, none⟩
theorem rule_2adbdcce9b70_58 (e : Evidence) :
    review check_2adbdcce9b70_58 e = .met ↔ fulfilled check_2adbdcce9b70_58 e :=
  met_iff check_2adbdcce9b70_58 e
example : tests check_2adbdcce9b70_58 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
