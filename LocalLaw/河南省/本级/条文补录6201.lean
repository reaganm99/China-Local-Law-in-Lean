import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第十八条（节选）　作业地气象台站应当及时为作业组织无偿提供人工影响天气作业所需的气象探测资料、情报和预报，
履行时间限定核对
-/
def check_8d38401746cb_18 : Rule :=
  ⟨"作业地气象台站应当", "为作业组织无偿提供人工影响天气作业所需的气象探测资料、情报和预报", .timely, none⟩
theorem rule_8d38401746cb_18 (e : Evidence) :
    review check_8d38401746cb_18 e = .met ↔ fulfilled check_8d38401746cb_18 e :=
  met_iff check_8d38401746cb_18 e
example : tests check_8d38401746cb_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第八条（节选）　各级人民政府及有关部门、新闻媒体应当及时、准确宣传优化营商环境法律法规、政策措施、经验成效和先进典型，
履行双限定核对
-/
def check_691b26ad3739_8 : Rule :=
  ⟨"各级人民政府及有关部门、新闻媒体应当", "宣传优化营商环境法律法规、政策措施、经验成效和先进典型", .timely, (some .accurate)⟩
theorem rule_691b26ad3739_8 (e : Evidence) :
    review check_691b26ad3739_8 e = .met ↔ fulfilled check_691b26ad3739_8 e :=
  met_iff check_691b26ad3739_8 e
example : tests check_691b26ad3739_8 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第六十八条（节选）　设区的市的人民代表大会常务委员会对地方性法规草案第一次审议后，其法制工作机构应当及时征询省人民代表大会常务委员会法制工作委员会对该地方性法规草案的意见，
履行时间限定核对
-/
def check_8f72b9c1c125_68 : Rule :=
  ⟨"设区的市的人民代表大会常务委员会对地方性法规草案第一次审议后，其法制工作机构应当", "征询省人民代表大会常务委员会法制工作委员会对该地方性法规草案的意见", .timely, none⟩
theorem rule_8f72b9c1c125_68 (e : Evidence) :
    review check_8f72b9c1c125_68 e = .met ↔ fulfilled check_8f72b9c1c125_68 e :=
  met_iff check_8f72b9c1c125_68 e
example : tests check_8f72b9c1c125_68 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第四十条（节选）　收支帐目应当及时公布，
履行时间限定核对
-/
def check_d2dd28b37cc8_40 : Rule :=
  ⟨"收支帐目应当", "公布", .timely, none⟩
theorem rule_d2dd28b37cc8_40 (e : Evidence) :
    review check_d2dd28b37cc8_40 e = .met ↔ fulfilled check_d2dd28b37cc8_40 e :=
  met_iff check_d2dd28b37cc8_40 e
example : tests check_d2dd28b37cc8_40 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第四十四条（节选）　对确认属实的零就业家庭成员提出就业申请并愿意服从岗位安排的，县级以上人力资源行政部门及其街道、社区、乡（镇）的公共就业服务机构，应当及时为其安排就业岗位，
履行时间限定核对
-/
def check_c4e74e50d9c5_44 : Rule :=
  ⟨"对确认属实的零就业家庭成员提出就业申请并愿意服从岗位安排的，县级以上人力资源行政部门及其街道、社区、乡（镇）的公共就业服务机构，应当", "为其安排就业岗位", .timely, none⟩
theorem rule_c4e74e50d9c5_44 (e : Evidence) :
    review check_c4e74e50d9c5_44 e = .met ↔ fulfilled check_c4e74e50d9c5_44 e :=
  met_iff check_c4e74e50d9c5_44 e
example : tests check_c4e74e50d9c5_44 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第十八条（节选）　对散存的开封城墙的墙砖、碑刻等文物，开封市文物行政部门应当及时回收，
履行时间限定核对
-/
def check_56719b7be624_18 : Rule :=
  ⟨"对散存的开封城墙的墙砖、碑刻等文物，开封市文物行政部门应当", "回收", .timely, none⟩
theorem rule_56719b7be624_18 (e : Evidence) :
    review check_56719b7be624_18 e = .met ↔ fulfilled check_56719b7be624_18 e :=
  met_iff check_56719b7be624_18 e
example : tests check_56719b7be624_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第十四条（节选）　林地权属发生争议，各级人民政府应当及时处理。
履行时间限定核对
-/
def check_d27e3fa95473_14 : Rule :=
  ⟨"林地权属发生争议，各级人民政府应当", "处理", .timely, none⟩
theorem rule_d27e3fa95473_14 (e : Evidence) :
    review check_d27e3fa95473_14 e = .met ↔ fulfilled check_d27e3fa95473_14 e :=
  met_iff check_d27e3fa95473_14 e
example : tests check_d27e3fa95473_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第二十三条（节选）　建设绿色建筑应当优先采用新技术、新工艺、新材料和新设备，
履行方式限定核对
-/
def check_9e22f5844bb1_23 : Rule :=
  ⟨"建设绿色建筑应当", "采用新技术、新工艺、新材料和新设备", .priority, none⟩
theorem rule_9e22f5844bb1_23 (e : Evidence) :
    review check_9e22f5844bb1_23 e = .met ↔ fulfilled check_9e22f5844bb1_23 e :=
  met_iff check_9e22f5844bb1_23 e
example : tests check_9e22f5844bb1_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第二十八条（节选）　对被授予见义勇为荣誉称号人员的子女接受学前教育的，公办幼儿园应当优先接收；
履行方式限定核对
-/
def check_2ddc3bb664dd_28 : Rule :=
  ⟨"对被授予见义勇为荣誉称号人员的子女接受学前教育的，公办幼儿园应当", "接收", .priority, none⟩
theorem rule_2ddc3bb664dd_28 (e : Evidence) :
    review check_2ddc3bb664dd_28 e = .met ↔ fulfilled check_2ddc3bb664dd_28 e :=
  met_iff check_2ddc3bb664dd_28 e
example : tests check_2ddc3bb664dd_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第四十三条（节选）　劳动保障行政部门对拖欠务工人员工资的违法行为，应当及时查处。
履行时间限定核对
-/
def check_22cf6d0080c0_43 : Rule :=
  ⟨"劳动保障行政部门对拖欠务工人员工资的违法行为，应当", "查处", .timely, none⟩
theorem rule_22cf6d0080c0_43 (e : Evidence) :
    review check_22cf6d0080c0_43 e = .met ↔ fulfilled check_22cf6d0080c0_43 e :=
  met_iff check_22cf6d0080c0_43 e
example : tests check_22cf6d0080c0_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
