import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第六条（节选）　市、县（市、区）人民政府应当组织规划行政部门、体育行政部门按照国家城乡公共体育设施用地定额指标的规定，
组织活动
-/
def check_4d6bf2d4a39f_6 : Rule := ⟨"市、县（市、区）人民政府", .organize, "规划行政部门、体育行政部门按照国家城乡公共体育设施用地定额指标的规定"⟩
theorem rule_4d6bf2d4a39f_6 (e : Evidence) :
    review check_4d6bf2d4a39f_6 e = .missing ↔ gap check_4d6bf2d4a39f_6 e :=
  gap_iff check_4d6bf2d4a39f_6 e
example : tests check_4d6bf2d4a39f_6 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第二十条（节选）　体育行政主管部门、财政部门和其他部门应当加强对体育设施管理单位收支的监督管理。
加强工作
-/
def check_4d6bf2d4a39f_20 : Rule := ⟨"体育行政主管部门、财政部门和其他部门", .strengthen, "对体育设施管理单位收支的监督管理"⟩
theorem rule_4d6bf2d4a39f_20 (e : Evidence) :
    review check_4d6bf2d4a39f_20 e = .missing ↔ gap check_4d6bf2d4a39f_20 e :=
  gap_iff check_4d6bf2d4a39f_20 e
example : tests check_4d6bf2d4a39f_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对专利工作的领导，
加强工作
-/
def check_1a7ec86dc159_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对专利工作的领导"⟩
theorem rule_1a7ec86dc159_4 (e : Evidence) :
    review check_1a7ec86dc159_4 e = .missing ↔ gap check_1a7ec86dc159_4 e :=
  gap_iff check_1a7ec86dc159_4 e
example : tests check_1a7ec86dc159_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第十九条（节选）　市财政部门、审计机关应当加强对科技服务业发展引导资金使用情况的监督检查。
加强工作
-/
def check_c37173d4ef99_19 : Rule := ⟨"市财政部门、审计机关", .strengthen, "对科技服务业发展引导资金使用情况的监督检查"⟩
theorem rule_c37173d4ef99_19 (e : Evidence) :
    review check_c37173d4ef99_19 e = .missing ↔ gap check_c37173d4ef99_19 e :=
  gap_iff check_c37173d4ef99_19 e
example : tests check_c37173d4ef99_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第四条（节选）　市、有关县（市、区）人民政府应当加强对兰村泉域水资源保护和管理工作的领导，
加强工作
-/
def check_d37420083469_4 : Rule := ⟨"市、有关县（市、区）人民政府", .strengthen, "对兰村泉域水资源保护和管理工作的领导"⟩
theorem rule_d37420083469_4 (e : Evidence) :
    review check_d37420083469_4 e = .missing ↔ gap check_d37420083469_4 e :=
  gap_iff check_d37420083469_4 e
example : tests check_d37420083469_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第五十四条（节选）　县（市、区）、乡（镇）人民政府以及村级组织应当加强人民调解组织建设，
加强工作
-/
def check_76cfd516c917_54 : Rule := ⟨"县（市、区）、乡（镇）人民政府以及村级组织", .strengthen, "人民调解组织建设"⟩
theorem rule_76cfd516c917_54 (e : Evidence) :
    review check_76cfd516c917_54 e = .missing ↔ gap check_76cfd516c917_54 e :=
  gap_iff check_76cfd516c917_54 e
example : tests check_76cfd516c917_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第七条（节选）　市、县（市、区）人民政府应当开展评级创优活动，
开展活动
-/
def check_e843eefbe43f_7 : Rule := ⟨"市、县（市、区）人民政府", .conduct, "评级创优活动"⟩
theorem rule_e843eefbe43f_7 (e : Evidence) :
    review check_e843eefbe43f_7 e = .missing ↔ gap check_e843eefbe43f_7 e :=
  gap_iff check_e843eefbe43f_7 e
example : tests check_e843eefbe43f_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对医疗急救服务工作的领导，
加强工作
-/
def check_02613bc8e383_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对医疗急救服务工作的领导"⟩
theorem rule_02613bc8e383_4 (e : Evidence) :
    review check_02613bc8e383_4 e = .missing ↔ gap check_02613bc8e383_4 e :=
  gap_iff check_02613bc8e383_4 e
example : tests check_02613bc8e383_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当加强医疗急救的应急储备。
加强工作
-/
def check_02613bc8e383_36 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "医疗急救的应急储备"⟩
theorem rule_02613bc8e383_36 (e : Evidence) :
    review check_02613bc8e383_36 e = .missing ↔ gap check_02613bc8e383_36 e :=
  gap_iff check_02613bc8e383_36 e
example : tests check_02613bc8e383_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当加强急救人员队伍建设。
加强工作
-/
def check_02613bc8e383_43 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "急救人员队伍建设"⟩
theorem rule_02613bc8e383_43 (e : Evidence) :
    review check_02613bc8e383_43 e = .missing ↔ gap check_02613bc8e383_43 e :=
  gap_iff check_02613bc8e383_43 e
example : tests check_02613bc8e383_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第二十八条（节选）　市、县（市）新型墙体材料行政主管部门应当加强对发展新型墙体材料相关法律、法规、政策和知识的宣传，
加强工作
-/
def check_fa05841297a5_28 : Rule := ⟨"市、县（市）新型墙体材料行政主管部门", .strengthen, "对发展新型墙体材料相关法律、法规、政策和知识的宣传"⟩
theorem rule_fa05841297a5_28 (e : Evidence) :
    review check_fa05841297a5_28 e = .missing ↔ gap check_fa05841297a5_28 e :=
  gap_iff check_fa05841297a5_28 e
example : tests check_fa05841297a5_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强古树名木保护的宣传教育，
加强工作
-/
def check_0b4e1c458090_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "古树名木保护的宣传教育"⟩
theorem rule_0b4e1c458090_6 (e : Evidence) :
    review check_0b4e1c458090_6 e = .missing ↔ gap check_0b4e1c458090_6 e :=
  gap_iff check_0b4e1c458090_6 e
example : tests check_0b4e1c458090_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当组织开展城乡环境卫生设施的科学技术研究，
组织开展活动
-/
def check_a40f2a7cf73e_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .organizeConduct, "城乡环境卫生设施的科学技术研究"⟩
theorem rule_a40f2a7cf73e_7 (e : Evidence) :
    review check_a40f2a7cf73e_7 e = .missing ↔ gap check_a40f2a7cf73e_7 e :=
  gap_iff check_a40f2a7cf73e_7 e
example : tests check_a40f2a7cf73e_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第九条（节选）　市、县（市、区）人民政府应当加强城乡环境卫生设施管理工作的考核，
加强工作
-/
def check_a40f2a7cf73e_9 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城乡环境卫生设施管理工作的考核"⟩
theorem rule_a40f2a7cf73e_9 (e : Evidence) :
    review check_a40f2a7cf73e_9 e = .missing ↔ gap check_a40f2a7cf73e_9 e :=
  gap_iff check_a40f2a7cf73e_9 e
example : tests check_a40f2a7cf73e_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第三十一条（节选）　县（市、区）人民政府及其有关部门应当加强住宅小区物业管理，
加强工作
-/
def check_d8e921adfebe_31 : Rule := ⟨"县（市、区）人民政府及其有关部门", .strengthen, "住宅小区物业管理"⟩
theorem rule_d8e921adfebe_31 (e : Evidence) :
    review check_d8e921adfebe_31 e = .missing ↔ gap check_d8e921adfebe_31 e :=
  gap_iff check_d8e921adfebe_31 e
example : tests check_d8e921adfebe_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当加强对城乡社区治理经费使用的管理和监督，
加强工作
-/
def check_d8e921adfebe_45 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城乡社区治理经费使用的管理和监督"⟩
theorem rule_d8e921adfebe_45 (e : Evidence) :
    review check_d8e921adfebe_45 e = .missing ↔ gap check_d8e921adfebe_45 e :=
  gap_iff check_d8e921adfebe_45 e
example : tests check_d8e921adfebe_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第四十一条（节选）　市、县（市、区）人民政府城市绿化主管部门应当加强对移植、砍伐城市树木、临时占用城市绿化用地的监管。
加强工作
-/
def check_c2ddfae5d921_41 : Rule := ⟨"市、县（市、区）人民政府城市绿化主管部门", .strengthen, "对移植、砍伐城市树木、临时占用城市绿化用地的监管"⟩
theorem rule_c2ddfae5d921_41 (e : Evidence) :
    review check_c2ddfae5d921_41 e = .missing ↔ gap check_c2ddfae5d921_41 e :=
  gap_iff check_c2ddfae5d921_41 e
example : tests check_c2ddfae5d921_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第二十四条（节选）　供水企业和自建供水设施的单位应当加强供水设施的维修管理，
加强工作
-/
def check_eb9b05a7743c_24 : Rule := ⟨"供水企业和自建供水设施的单位", .strengthen, "供水设施的维修管理"⟩
theorem rule_eb9b05a7743c_24 (e : Evidence) :
    review check_eb9b05a7743c_24 e = .missing ↔ gap check_eb9b05a7743c_24 e :=
  gap_iff check_eb9b05a7743c_24 e
example : tests check_eb9b05a7743c_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加强政务信息化项目在规划、资金、审批、建设等方面的统筹管理，
加强工作
-/
def check_6f42d9794473_11 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "政务信息化项目在规划、资金、审批、建设等方面的统筹管理"⟩
theorem rule_6f42d9794473_11 (e : Evidence) :
    review check_6f42d9794473_11 e = .missing ↔ gap check_6f42d9794473_11 e :=
  gap_iff check_6f42d9794473_11 e
example : tests check_6f42d9794473_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当加强智慧城市建设，
加强工作
-/
def check_6f42d9794473_18 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "智慧城市建设"⟩
theorem rule_6f42d9794473_18 (e : Evidence) :
    review check_6f42d9794473_18 e = .missing ↔ gap check_6f42d9794473_18 e :=
  gap_iff check_6f42d9794473_18 e
example : tests check_6f42d9794473_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当加强数字基础设施建设，
加强工作
-/
def check_6f42d9794473_21 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "数字基础设施建设"⟩
theorem rule_6f42d9794473_21 (e : Evidence) :
    review check_6f42d9794473_21 e = .missing ↔ gap check_6f42d9794473_21 e :=
  gap_iff check_6f42d9794473_21 e
example : tests check_6f42d9794473_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强大数据人才队伍培养，
加强工作
-/
def check_6f42d9794473_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "大数据人才队伍培养"⟩
theorem rule_6f42d9794473_22 (e : Evidence) :
    review check_6f42d9794473_22 e = .missing ↔ gap check_6f42d9794473_22 e :=
  gap_iff check_6f42d9794473_22 e
example : tests check_6f42d9794473_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强道路、广场、停车场和其他公共场所的清扫保洁管理，
加强工作
-/
def check_a835eea91058_29 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "道路、广场、停车场和其他公共场所的清扫保洁管理"⟩
theorem rule_a835eea91058_29 (e : Evidence) :
    review check_a835eea91058_29 e = .missing ↔ gap check_a835eea91058_29 e :=
  gap_iff check_a835eea91058_29 e
example : tests check_a835eea91058_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第三十条（节选）　市、县（市、区）人民政府应当加强城中村、城乡结合部和农村地区散煤治理，
加强工作
-/
def check_a835eea91058_30 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城中村、城乡结合部和农村地区散煤治理"⟩
theorem rule_a835eea91058_30 (e : Evidence) :
    review check_a835eea91058_30 e = .missing ↔ gap check_a835eea91058_30 e :=
  gap_iff check_a835eea91058_30 e
example : tests check_a835eea91058_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第四条（节选）　市、有关县（市、区）人民政府应当加强对晋祠泉域水资源保护和管理工作的领导，
加强工作
-/
def check_5289593fbb88_4 : Rule := ⟨"市、有关县（市、区）人民政府", .strengthen, "对晋祠泉域水资源保护和管理工作的领导"⟩
theorem rule_5289593fbb88_4 (e : Evidence) :
    review check_5289593fbb88_4 e = .missing ↔ gap check_5289593fbb88_4 e :=
  gap_iff check_5289593fbb88_4 e
example : tests check_5289593fbb88_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第七条（节选）　市、区人民政府应当组织研究西山自然生态与晋阳湖生态保护与修复的关系，
组织活动
-/
def check_d7d3b02e592c_7 : Rule := ⟨"市、区人民政府", .organize, "研究西山自然生态与晋阳湖生态保护与修复的关系"⟩
theorem rule_d7d3b02e592c_7 (e : Evidence) :
    review check_d7d3b02e592c_7 e = .missing ↔ gap check_d7d3b02e592c_7 e :=
  gap_iff check_d7d3b02e592c_7 e
example : tests check_d7d3b02e592c_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当加强对机动车和非道路移动机械排气污染防治法律法规的宣传教育。
加强工作
-/
def check_6ba9e0822b7a_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "对机动车和非道路移动机械排气污染防治法律法规的宣传教育"⟩
theorem rule_6ba9e0822b7a_7 (e : Evidence) :
    review check_6ba9e0822b7a_7 e = .missing ↔ gap check_6ba9e0822b7a_7 e :=
  gap_iff check_6ba9e0822b7a_7 e
example : tests check_6ba9e0822b7a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对残疾人工作的领导，
加强工作
-/
def check_5adcd3d18e69_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对残疾人工作的领导"⟩
theorem rule_5adcd3d18e69_3 (e : Evidence) :
    review check_5adcd3d18e69_3 e = .missing ↔ gap check_5adcd3d18e69_3 e :=
  gap_iff check_5adcd3d18e69_3 e
example : tests check_5adcd3d18e69_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强特殊教育师资队伍建设和资源配置。
加强工作
-/
def check_5adcd3d18e69_20 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "特殊教育师资队伍建设和资源配置"⟩
theorem rule_5adcd3d18e69_20 (e : Evidence) :
    review check_5adcd3d18e69_20 e = .missing ↔ gap check_5adcd3d18e69_20 e :=
  gap_iff check_5adcd3d18e69_20 e
example : tests check_5adcd3d18e69_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第十九条（节选）　价格主管部门应当加强对殡葬收费和丧葬用品价格的监督。
加强工作
-/
def check_da2ff37411b1_19 : Rule := ⟨"价格主管部门", .strengthen, "对殡葬收费和丧葬用品价格的监督"⟩
theorem rule_da2ff37411b1_19 (e : Evidence) :
    review check_da2ff37411b1_19 e = .missing ↔ gap check_da2ff37411b1_19 e :=
  gap_iff check_da2ff37411b1_19 e
example : tests check_da2ff37411b1_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强对电动自行车管理工作的领导，
加强工作
-/
def check_034014c7c57e_28 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对电动自行车管理工作的领导"⟩
theorem rule_034014c7c57e_28 (e : Evidence) :
    review check_034014c7c57e_28 e = .missing ↔ gap check_034014c7c57e_28 e :=
  gap_iff check_034014c7c57e_28 e
example : tests check_034014c7c57e_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第二十二条（节选）　公众聚集场所的电梯使用单位应当加强使用安全管理，
加强工作
-/
def check_efcbc5125ba5_22 : Rule := ⟨"公众聚集场所的电梯使用单位", .strengthen, "使用安全管理"⟩
theorem rule_efcbc5125ba5_22 (e : Evidence) :
    review check_efcbc5125ba5_22 e = .missing ↔ gap check_efcbc5125ba5_22 e :=
  gap_iff check_efcbc5125ba5_22 e
example : tests check_efcbc5125ba5_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第三十九条（节选）　市、县（市、区）人民政府及其相关部门应当组织高新技术创业中心、生产力促进中心等技术服务机构在可行性研究的基础上，
组织活动
-/
def check_4bca7d91571b_39 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .organize, "高新技术创业中心、生产力促进中心等技术服务机构在可行性研究的基础上"⟩
theorem rule_4bca7d91571b_39 (e : Evidence) :
    review check_4bca7d91571b_39 e = .missing ↔ gap check_4bca7d91571b_39 e :=
  gap_iff check_4bca7d91571b_39 e
example : tests check_4bca7d91571b_39 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第六条（节选）　文化、广播、电视、新闻、出版等单位应当加强对终身教育与学习型社会建设工作的宣传报道，
加强工作
-/
def check_13ee6d05dd8e_6 : Rule := ⟨"文化、广播、电视、新闻、出版等单位", .strengthen, "对终身教育与学习型社会建设工作的宣传报道"⟩
theorem rule_13ee6d05dd8e_6 (e : Evidence) :
    review check_13ee6d05dd8e_6 e = .missing ↔ gap check_13ee6d05dd8e_6 e :=
  gap_iff check_13ee6d05dd8e_6 e
example : tests check_13ee6d05dd8e_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加强终身教育机构教师和管理人员队伍建设。
加强工作
-/
def check_13ee6d05dd8e_24 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "终身教育机构教师和管理人员队伍建设"⟩
theorem rule_13ee6d05dd8e_24 (e : Evidence) :
    review check_13ee6d05dd8e_24 e = .missing ↔ gap check_13ee6d05dd8e_24 e :=
  gap_iff check_13ee6d05dd8e_24 e
example : tests check_13ee6d05dd8e_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加强社区教育机构建设，
加强工作
-/
def check_13ee6d05dd8e_25 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "社区教育机构建设"⟩
theorem rule_13ee6d05dd8e_25 (e : Evidence) :
    review check_13ee6d05dd8e_25 e = .missing ↔ gap check_13ee6d05dd8e_25 e :=
  gap_iff check_13ee6d05dd8e_25 e
example : tests check_13ee6d05dd8e_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对雷电灾害防御工作的领导，
加强工作
-/
def check_16545f4b3045_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对雷电灾害防御工作的领导"⟩
theorem rule_16545f4b3045_4 (e : Evidence) :
    review check_16545f4b3045_4 e = .missing ↔ gap check_16545f4b3045_4 e :=
  gap_iff check_16545f4b3045_4 e
example : tests check_16545f4b3045_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
