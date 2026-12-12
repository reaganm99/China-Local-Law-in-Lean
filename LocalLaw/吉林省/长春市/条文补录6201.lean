import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第七十五条（节选）　市人民代表大会通过的地方性法规、决议、决定，发布的公告，以及法规草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报和长春人大信息网上刊载。
履行时间限定核对
-/
def check_ba56b5dabdff_75 : Rule :=
  ⟨"市人民代表大会通过的地方性法规、决议、决定，发布的公告，以及法规草案的说明、审议结果报告等，应当", "在市人民代表大会常务委员会公报和长春人大信息网上刊载", .timely, none⟩
theorem rule_ba56b5dabdff_75 (e : Evidence) :
    review check_ba56b5dabdff_75 e = .met ↔ fulfilled check_ba56b5dabdff_75 e :=
  met_iff check_ba56b5dabdff_75 e
example : tests check_ba56b5dabdff_75 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第五十九条（节选）　市、县（市）区人民政府应急管理部门应当定期统计分析本行政区域内发生生产安全事故的情况，
履行时间限定核对
-/
def check_df78ac8642fc_59 : Rule :=
  ⟨"市、县（市）区人民政府应急管理部门应当", "统计分析本行政区域内发生生产安全事故的情况", .periodic, none⟩
theorem rule_df78ac8642fc_59 (e : Evidence) :
    review check_df78ac8642fc_59 e = .met ↔ fulfilled check_df78ac8642fc_59 e :=
  met_iff check_df78ac8642fc_59 e
example : tests check_df78ac8642fc_59 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第二十五条（节选）　对符合条件的少数民族民办教师和在民族中学、小学工作的汉族民办教师，应当优先选招为公办教师。
履行方式限定核对
-/
def check_0f14257b68c7_25 : Rule :=
  ⟨"对符合条件的少数民族民办教师和在民族中学、小学工作的汉族民办教师，应当", "选招为公办教师", .priority, none⟩
theorem rule_0f14257b68c7_25 (e : Evidence) :
    review check_0f14257b68c7_25 e = .met ↔ fulfilled check_0f14257b68c7_25 e :=
  met_iff check_0f14257b68c7_25 e
example : tests check_0f14257b68c7_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第六十七条（节选）　市容和环境卫生主管部门执法人员在执行公务时，应当主动出示行政执法证件，
履行方式限定核对
-/
def check_19bd959a2791_67 : Rule :=
  ⟨"市容和环境卫生主管部门执法人员在执行公务时，应当", "出示行政执法证件", .proactive, none⟩
theorem rule_19bd959a2791_67 (e : Evidence) :
    review check_19bd959a2791_67 e = .met ↔ fulfilled check_19bd959a2791_67 e :=
  met_iff check_19bd959a2791_67 e
example : tests check_19bd959a2791_67 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第二十一条（节选）　对破坏、毁损海绵城市设施的行为，单位和个人有权向建设主管部门举报、投诉，建设主管部门应当及时依法处理。
履行时间限定核对
-/
def check_8538a111b5d9_21 : Rule :=
  ⟨"对破坏、毁损海绵城市设施的行为，单位和个人有权向建设主管部门举报、投诉，建设主管部门应当", "依法处理", .timely, none⟩
theorem rule_8538a111b5d9_21 (e : Evidence) :
    review check_8538a111b5d9_21 e = .met ↔ fulfilled check_8538a111b5d9_21 e :=
  met_iff check_8538a111b5d9_21 e
example : tests check_8538a111b5d9_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
