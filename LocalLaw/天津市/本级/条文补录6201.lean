import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第三十七条（节选）　地下建设项目的建设单位、施工单位在施工过程中发现不明地下建筑物、构筑物或者其他设施的，应当立即向城乡规划主管部门和其他相关部门报告，
履行时间限定核对
-/
def check_d03b7849f840_37 : Rule :=
  ⟨"地下建设项目的建设单位、施工单位在施工过程中发现不明地下建筑物、构筑物或者其他设施的，应当", "向城乡规划主管部门和其他相关部门报告", .immediate, none⟩
theorem rule_d03b7849f840_37 (e : Evidence) :
    review check_d03b7849f840_37 e = .met ↔ fulfilled check_d03b7849f840_37 e :=
  met_iff check_d03b7849f840_37 e
example : tests check_d03b7849f840_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第二十二条（节选）　直接从事供水作业的人员应当定期进行健康检查，
履行时间限定核对
-/
def check_bbd99c4fbf77_22 : Rule :=
  ⟨"直接从事供水作业的人员应当", "进行健康检查", .periodic, none⟩
theorem rule_bbd99c4fbf77_22 (e : Evidence) :
    review check_bbd99c4fbf77_22 e = .met ↔ fulfilled check_bbd99c4fbf77_22 e :=
  met_iff check_bbd99c4fbf77_22 e
example : tests check_bbd99c4fbf77_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第二十三条（节选）　所筹集的资金按预算外资金管理，收支帐目应当及时公布，
履行时间限定核对
-/
def check_20c636b1e497_23 : Rule :=
  ⟨"所筹集的资金按预算外资金管理，收支帐目应当", "公布", .timely, none⟩
theorem rule_20c636b1e497_23 (e : Evidence) :
    review check_20c636b1e497_23 e = .met ↔ fulfilled check_20c636b1e497_23 e :=
  met_iff check_20c636b1e497_23 e
example : tests check_20c636b1e497_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9
原文节选
第二条（节选）　本市各级人民代表大会及市和区人民代表大会常务委员会（以下简称人大常委会）选举、表决通过或者任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_f8f99820d071_2 : Rule :=
  ⟨"本市各级人民代表大会及市和区人民代表大会常务委员会（以下简称人大常委会）选举、表决通过或者任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_f8f99820d071_2 (e : Evidence) :
    review check_f8f99820d071_2 e = .met ↔ fulfilled check_f8f99820d071_2 e :=
  met_iff check_f8f99820d071_2 e
example : tests check_f8f99820d071_2 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第二十六条（节选）　市和区、县人民政府应当及时、准确地向社会发布气象灾害发生、发展和应急处置信息。
履行双限定核对
-/
def check_33053375771f_26 : Rule :=
  ⟨"市和区、县人民政府应当", "地向社会发布气象灾害发生、发展和应急处置信息", .timely, (some .accurate)⟩
theorem rule_33053375771f_26 (e : Evidence) :
    review check_33053375771f_26 e = .met ↔ fulfilled check_33053375771f_26 e :=
  met_iff check_33053375771f_26 e
example : tests check_33053375771f_26 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第二十九条（节选）　从业人员应当定期接受健康检查，
履行时间限定核对
-/
def check_cdf1fbc5e57d_29 : Rule :=
  ⟨"从业人员应当", "接受健康检查", .periodic, none⟩
theorem rule_cdf1fbc5e57d_29 (e : Evidence) :
    review check_cdf1fbc5e57d_29 e = .met ↔ fulfilled check_cdf1fbc5e57d_29 e :=
  met_iff check_cdf1fbc5e57d_29 e
example : tests check_cdf1fbc5e57d_29 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第六十八条（节选）　突发事件发生地的区人民政府及其有关部门、乡镇人民政府、街道办事处、有关单位应当及时为投保人出具办理保险理赔的相关证明，
履行时间限定核对
-/
def check_17aebc376d83_68 : Rule :=
  ⟨"突发事件发生地的区人民政府及其有关部门、乡镇人民政府、街道办事处、有关单位应当", "为投保人出具办理保险理赔的相关证明", .timely, none⟩
theorem rule_17aebc376d83_68 (e : Evidence) :
    review check_17aebc376d83_68 e = .met ↔ fulfilled check_17aebc376d83_68 e :=
  met_iff check_17aebc376d83_68 e
example : tests check_17aebc376d83_68 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第二十二条（节选）　由于车辆故障等特殊原因确需旅客换乘车辆的，应当及时调换，
履行时间限定核对
-/
def check_b31ded5f9ff3_22 : Rule :=
  ⟨"由于车辆故障等特殊原因确需旅客换乘车辆的，应当", "调换", .timely, none⟩
theorem rule_b31ded5f9ff3_22 (e : Evidence) :
    review check_b31ded5f9ff3_22 e = .met ↔ fulfilled check_b31ded5f9ff3_22 e :=
  met_iff check_b31ded5f9ff3_22 e
example : tests check_b31ded5f9ff3_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
