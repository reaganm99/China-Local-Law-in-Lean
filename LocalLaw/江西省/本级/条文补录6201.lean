import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第十八条（节选）　省人民代表大会举行会议的时候，省人民代表大会代表应当按时出席。
履行时间限定核对
-/
def check_c00bf9c04d49_18 : Rule :=
  ⟨"省人民代表大会举行会议的时候，省人民代表大会代表应当", "出席", .onTime, none⟩
theorem rule_c00bf9c04d49_18 (e : Evidence) :
    review check_c00bf9c04d49_18 e = .met ↔ fulfilled check_c00bf9c04d49_18 e :=
  met_iff check_c00bf9c04d49_18 e
example : tests check_c00bf9c04d49_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第二十七条（节选）　驾驶车辆对公路及公路附属设施造成较大损害的，必须立即停车，
履行时间限定核对
-/
def check_ce5dd1c93fb7_27 : Rule :=
  ⟨"驾驶车辆对公路及公路附属设施造成较大损害的，必须", "停车", .immediate, none⟩
theorem rule_ce5dd1c93fb7_27 (e : Evidence) :
    review check_ce5dd1c93fb7_27 e = .met ↔ fulfilled check_ce5dd1c93fb7_27 e :=
  met_iff check_ce5dd1c93fb7_27 e
example : tests check_ce5dd1c93fb7_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第十二条（节选）　人民代表大会有关专门委员会、常务委员会有关工作机构或者备案审查工作机构审查认为规范性文件存在本条例第九条所列情形之一的，应当书面提出审查意见，
履行方式限定核对
-/
def check_19dd859fe38f_12 : Rule :=
  ⟨"人民代表大会有关专门委员会、常务委员会有关工作机构或者备案审查工作机构审查认为规范性文件存在本条例第九条所列情形之一的，应当", "提出审查意见", .written, none⟩
theorem rule_19dd859fe38f_12 (e : Evidence) :
    review check_19dd859fe38f_12 e = .met ↔ fulfilled check_19dd859fe38f_12 e :=
  met_iff check_19dd859fe38f_12 e
example : tests check_19dd859fe38f_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第三十九条（节选）　非道路移动机械排放大气污染物超过标准的，应当及时进行维修，
履行时间限定核对
-/
def check_22c0a992b1de_39 : Rule :=
  ⟨"非道路移动机械排放大气污染物超过标准的，应当", "进行维修", .timely, none⟩
theorem rule_22c0a992b1de_39 (e : Evidence) :
    review check_22c0a992b1de_39 e = .met ↔ fulfilled check_22c0a992b1de_39 e :=
  met_iff check_22c0a992b1de_39 e
example : tests check_22c0a992b1de_39 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第二十二条（节选）　代表因故不能参加闭会期间统一组织的视察、专题调研、执法检查等履职活动，应当及时请假。
履行时间限定核对
-/
def check_edbfb52739d6_22 : Rule :=
  ⟨"代表因故不能参加闭会期间统一组织的视察、专题调研、执法检查等履职活动，应当", "请假", .timely, none⟩
theorem rule_edbfb52739d6_22 (e : Evidence) :
    review check_edbfb52739d6_22 e = .met ↔ fulfilled check_edbfb52739d6_22 e :=
  met_iff check_edbfb52739d6_22 e
example : tests check_edbfb52739d6_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第二十九条（节选）　农业技术示范和推广单位进行技术开发、推广所需贷款，农业金融单位在符合贷款条件的前提下应当优先安排。
履行方式限定核对
-/
def check_87477599c5d5_29 : Rule :=
  ⟨"农业技术示范和推广单位进行技术开发、推广所需贷款，农业金融单位在符合贷款条件的前提下应当", "安排", .priority, none⟩
theorem rule_87477599c5d5_29 (e : Evidence) :
    review check_87477599c5d5_29 e = .met ↔ fulfilled check_87477599c5d5_29 e :=
  met_iff check_87477599c5d5_29 e
example : tests check_87477599c5d5_29 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920aa7502e2472
原文节选
第二条（节选）　江西省地方各级人民代表大会及县级以上地方各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_0244fceb1a24_2 : Rule :=
  ⟨"江西省地方各级人民代表大会及县级以上地方各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_0244fceb1a24_2 (e : Evidence) :
    review check_0244fceb1a24_2 e = .met ↔ fulfilled check_0244fceb1a24_2 e :=
  met_iff check_0244fceb1a24_2 e
example : tests check_0244fceb1a24_2 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第十一条（节选）　武夷山国家公园规划编制应当公开征求相关部门、专家和社会公众的意见。
履行方式限定核对
-/
def check_48e7f3ed55fa_11 : Rule :=
  ⟨"武夷山国家公园规划编制应当", "征求相关部门、专家和社会公众的意见", .publicly, none⟩
theorem rule_48e7f3ed55fa_11 (e : Evidence) :
    review check_48e7f3ed55fa_11 e = .met ↔ fulfilled check_48e7f3ed55fa_11 e :=
  met_iff check_48e7f3ed55fa_11 e
example : tests check_48e7f3ed55fa_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第九条（节选）　非道路移动机械所有人或者使用人应当定期对作业机械进行排放检验和维修养护;对排气污染物超过标准且经维修后仍不达标的机械，
履行时间限定核对
-/
def check_272ee52d9bcb_9 : Rule :=
  ⟨"非道路移动机械所有人或者使用人应当", "对作业机械进行排放检验和维修养护;对排气污染物超过标准且经维修后仍不达标的机械", .periodic, none⟩
theorem rule_272ee52d9bcb_9 (e : Evidence) :
    review check_272ee52d9bcb_9 e = .met ↔ fulfilled check_272ee52d9bcb_9 e :=
  met_iff check_272ee52d9bcb_9 e
example : tests check_272ee52d9bcb_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
