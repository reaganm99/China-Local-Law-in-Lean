import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第四十条（节选）　对公路造成较大损害的车辆，必须立即停车，
履行时间限定核对
-/
def check_1dd93ce1ee1b_40 : Rule :=
  ⟨"对公路造成较大损害的车辆，必须", "停车", .immediate, none⟩
theorem rule_1dd93ce1ee1b_40 (e : Evidence) :
    review check_1dd93ce1ee1b_40 e = .met ↔ fulfilled check_1dd93ce1ee1b_40 e :=
  met_iff check_1dd93ce1ee1b_40 e
example : tests check_1dd93ce1ee1b_40 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第三十一条（节选）　在性能、技术、服务等指标相同条件下，政府采购应当优先采购再生资源利用产品。
履行方式限定核对
-/
def check_66861cdfde92_31 : Rule :=
  ⟨"在性能、技术、服务等指标相同条件下，政府采购应当", "采购再生资源利用产品", .priority, none⟩
theorem rule_66861cdfde92_31 (e : Evidence) :
    review check_66861cdfde92_31 e = .met ↔ fulfilled check_66861cdfde92_31 e :=
  met_iff check_66861cdfde92_31 e
example : tests check_66861cdfde92_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第十五条（节选）　依法划定的饮用水水源保护区，市或者区、县（市）人民政府应当及时公布，
履行时间限定核对
-/
def check_f2d8f4d6441a_15 : Rule :=
  ⟨"依法划定的饮用水水源保护区，市或者区、县（市）人民政府应当", "公布", .timely, none⟩
theorem rule_f2d8f4d6441a_15 (e : Evidence) :
    review check_f2d8f4d6441a_15 e = .met ↔ fulfilled check_f2d8f4d6441a_15 e :=
  met_iff check_f2d8f4d6441a_15 e
example : tests check_f2d8f4d6441a_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第十九条（节选）　街路、广场、公共场所的造型植物、攀援植物和绿篱，管理单位应当及时剪修，
履行时间限定核对
-/
def check_2f130a0cf90e_19 : Rule :=
  ⟨"街路、广场、公共场所的造型植物、攀援植物和绿篱，管理单位应当", "剪修", .timely, none⟩
theorem rule_2f130a0cf90e_19 (e : Evidence) :
    review check_2f130a0cf90e_19 e = .met ↔ fulfilled check_2f130a0cf90e_19 e :=
  met_iff check_2f130a0cf90e_19 e
example : tests check_2f130a0cf90e_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第二十二条（节选）　城市绿地内的硬铺装应当优先采用环保材料。
履行方式限定核对
-/
def check_a1efe5e31b9a_22 : Rule :=
  ⟨"城市绿地内的硬铺装应当", "采用环保材料", .priority, none⟩
theorem rule_a1efe5e31b9a_22 (e : Evidence) :
    review check_a1efe5e31b9a_22 e = .met ↔ fulfilled check_a1efe5e31b9a_22 e :=
  met_iff check_a1efe5e31b9a_22 e
example : tests check_a1efe5e31b9a_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第二十四条（节选）　对符合城市保障性住房、农村危房改造条件的残疾人家庭，应当优先安排。
履行方式限定核对
-/
def check_b8507bae058c_24 : Rule :=
  ⟨"对符合城市保障性住房、农村危房改造条件的残疾人家庭，应当", "安排", .priority, none⟩
theorem rule_b8507bae058c_24 (e : Evidence) :
    review check_b8507bae058c_24 e = .met ↔ fulfilled check_b8507bae058c_24 e :=
  met_iff check_b8507bae058c_24 e
example : tests check_b8507bae058c_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第十五条（节选）　本市公共信用信息目录应当及时更新。
履行时间限定核对
-/
def check_7964b1f8de6f_15 : Rule :=
  ⟨"本市公共信用信息目录应当", "更新", .timely, none⟩
theorem rule_7964b1f8de6f_15 (e : Evidence) :
    review check_7964b1f8de6f_15 e = .met ↔ fulfilled check_7964b1f8de6f_15 e :=
  met_iff check_7964b1f8de6f_15 e
example : tests check_7964b1f8de6f_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第十条（节选）　用人单位工作场所存在职业病目录所列职业病的危害因素的，按照属地分级管理的原则，应当及时、如实向市或者区、县（市）安全生产监督管理部门申报危害项目，
履行双限定核对
-/
def check_2510e7210ace_10 : Rule :=
  ⟨"用人单位工作场所存在职业病目录所列职业病的危害因素的，按照属地分级管理的原则，应当", "向市或者区、县（市）安全生产监督管理部门申报危害项目", .timely, (some .truthful)⟩
theorem rule_2510e7210ace_10 (e : Evidence) :
    review check_2510e7210ace_10 e = .met ↔ fulfilled check_2510e7210ace_10 e :=
  met_iff check_2510e7210ace_10 e
example : tests check_2510e7210ace_10 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第二十四条（节选）　劳动者在离岗前，用人单位应当无偿为劳动者进行离岗前职业健康检查，
履行方式限定核对
-/
def check_2510e7210ace_24 : Rule :=
  ⟨"劳动者在离岗前，用人单位应当", "为劳动者进行离岗前职业健康检查", .free, none⟩
theorem rule_2510e7210ace_24 (e : Evidence) :
    review check_2510e7210ace_24 e = .met ↔ fulfilled check_2510e7210ace_24 e :=
  met_iff check_2510e7210ace_24 e
example : tests check_2510e7210ace_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
