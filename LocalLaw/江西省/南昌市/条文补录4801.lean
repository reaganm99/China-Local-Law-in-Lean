import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第四十八条（节选）　市人民政府对在低碳发展促进工作中做出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ee196aaff2f9_48 : Rule :=
  ⟨"市人民政府对", "在低碳发展促进工作中做出突出贡献的", true, true, "给予", .both⟩
theorem rule_ee196aaff2f9_48 (e : Evidence) :
    review check_ee196aaff2f9_48 e = .both ↔ ready check_ee196aaff2f9_48 e :=
  ready_iff check_ee196aaff2f9_48 e
example : tests check_ee196aaff2f9_48 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第五条（节选）　对在公园建设、保护和管理工作中做出显著成绩的单位和个人，市、县（区）人民政府或者园林行政主管部门应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_448c2ac7e967_5 : Rule :=
  ⟨"对", "在公园建设、保护和管理工作中做出显著成绩的", true, true, "，市、县（区）人民政府或者园林行政主管部门应当给予", .listed⟩
theorem rule_448c2ac7e967_5 (e : Evidence) :
    review check_448c2ac7e967_5 e = .listed ↔ ready check_448c2ac7e967_5 e :=
  ready_iff check_448c2ac7e967_5 e
example : tests check_448c2ac7e967_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第八条（节选）　对城市绿化建设、保护、管理工作成绩显著的单位和个人，市、区人民政府或者市、区城市绿化主管部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a6ecceefda9d_8 : Rule :=
  ⟨"对", "城市绿化建设、保护、管理工作成绩显著的", true, true, "，市、区人民政府或者市、区城市绿化主管部门应当给予", .both⟩
theorem rule_a6ecceefda9d_8 (e : Evidence) :
    review check_a6ecceefda9d_8 e = .both ↔ ready check_a6ecceefda9d_8 e :=
  ready_iff check_a6ecceefda9d_8 e
example : tests check_a6ecceefda9d_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第二十五条（节选）　对发展散装水泥、预拌混凝土和预拌砂浆事业做出显著成绩的单位和个人，由县级以上人民政府及其散装水泥主管部门予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_1f655f44a267_25 : Rule :=
  ⟨"对", "发展散装水泥、预拌混凝土和预拌砂浆事业做出显著成绩的", true, true, "，由县级以上人民政府及其散装水泥主管部门予以", .listed⟩
theorem rule_1f655f44a267_25 (e : Evidence) :
    review check_1f655f44a267_25 e = .listed ↔ ready check_1f655f44a267_25 e :=
  ready_iff check_1f655f44a267_25 e
example : tests check_1f655f44a267_25 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第十六条（节选）　对在滕王阁名胜区保护工作中做出显著成绩的单位和个人，市人民政府及其滕王阁管理部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_93f65d7999e0_16 : Rule :=
  ⟨"对", "在滕王阁名胜区保护工作中做出显著成绩的", true, true, "，市人民政府及其滕王阁管理部门应当给予", .both⟩
theorem rule_93f65d7999e0_16 (e : Evidence) :
    review check_93f65d7999e0_16 e = .both ↔ ready check_93f65d7999e0_16 e :=
  ready_iff check_93f65d7999e0_16 e
example : tests check_93f65d7999e0_16 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第二十四条（节选）　对在粉煤灰综合利用、科学研究工作中有突出贡献的单位或者个人，由市、县人民政府或者粉煤灰综合利用主管部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_9c8449e245f8_24 : Rule :=
  ⟨"对", "在粉煤灰综合利用、科学研究工作中有突出贡献的", true, true, "，由市、县人民政府或者粉煤灰综合利用主管部门给予", .listed⟩
theorem rule_9c8449e245f8_24 (e : Evidence) :
    review check_9c8449e245f8_24 e = .listed ↔ ready check_9c8449e245f8_24 e :=
  ready_iff check_9c8449e245f8_24 e
example : tests check_9c8449e245f8_24 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门对在职业教育工作中做出显著成绩的单位和个人应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_d4e08f31507b_8 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门对", "在职业教育工作中做出显著成绩的", true, true, "应当给予", .listed⟩
theorem rule_d4e08f31507b_8 (e : Evidence) :
    review check_d4e08f31507b_8 e = .listed ↔ ready check_d4e08f31507b_8 e :=
  ready_iff check_d4e08f31507b_8 e
example : tests check_d4e08f31507b_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第十二条（节选）　对在饮用水水源保护工作中取得显著成绩的单位和个人，所在地县（区）人民政府按照国家和省有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_acf80030145a_12 : Rule :=
  ⟨"对", "在饮用水水源保护工作中取得显著成绩的", true, true, "，所在地县（区）人民政府按照国家和省有关规定予以", .listed⟩
theorem rule_acf80030145a_12 (e : Evidence) :
    review check_acf80030145a_12 e = .listed ↔ ready check_acf80030145a_12 e :=
  ready_iff check_acf80030145a_12 e
example : tests check_acf80030145a_12 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
