import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第二十四条（节选）　经初步认定，发生口蹄疫、高致病性禽流感、小反刍兽疫、非洲猪瘟等符合国家规定快报情形的，县级动物疫病预防控制机构应当按照规定启动快报程序，
明示办理依据核对
-/
def check_9375f55d4569_24 : Rule :=
  ⟨"经初步认定，发生口蹄疫、高致病性禽流感、小反刍兽疫、非洲猪瘟等符合国家规定快报情形的，县级动物疫病预防控制机构应当", false, "按照规定", "启动快报程序", .rules, false⟩
theorem rule_9375f55d4569_24 (e : Evidence) :
    review check_9375f55d4569_24 e = .met ↔ observed check_9375f55d4569_24 e :=
  met_iff check_9375f55d4569_24 e
example : tests check_9375f55d4569_24 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第五十二条（节选）　司法鉴定机构办理与法律援助案件相关的司法鉴定事项，应当按照有关规定减收或者免收鉴定费用。
明示办理依据核对
-/
def check_8d9affa2c75a_52 : Rule :=
  ⟨"司法鉴定机构办理与法律援助案件相关的司法鉴定事项，应当", false, "按照有关规定", "减收或者免收鉴定费用", .rules, false⟩
theorem rule_8d9affa2c75a_52 (e : Evidence) :
    review check_8d9affa2c75a_52 e = .met ↔ observed check_8d9affa2c75a_52 e :=
  met_iff check_8d9affa2c75a_52 e
example : tests check_8d9affa2c75a_52 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第三十二条（节选）　乡（镇）、村兴办企业用地，乡（镇）、村兴建公共设施和公益事业用地，必须按照有关规定从严控制。
明示办理依据核对
-/
def check_4631bcea6ac5_32 : Rule :=
  ⟨"乡（镇）、村兴办企业用地，乡（镇）、村兴建公共设施和公益事业用地，必须", false, "按照有关规定", "从严控制", .rules, false⟩
theorem rule_4631bcea6ac5_32 (e : Evidence) :
    review check_4631bcea6ac5_32 e = .met ↔ observed check_4631bcea6ac5_32 e :=
  met_iff check_4631bcea6ac5_32 e
example : tests check_4631bcea6ac5_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第十八条（节选）　企业通过公益性的社会团体或者县级以上人民政府及其部门，用于残疾人福利事业的公益性捐赠支出，可以按照规定在计算企业应纳税所得额中扣除；
可选办理依据核对
-/
def check_b335d74bc9ca_18 : Rule :=
  ⟨"企业通过公益性的社会团体或者县级以上人民政府及其部门，用于残疾人福利事业的公益性捐赠支出，可以", true, "按照规定", "在计算企业应纳税所得额中扣除", .rules, false⟩
theorem rule_b335d74bc9ca_18 (e : Evidence) :
    review check_b335d74bc9ca_18 e = .met ↔ observed check_b335d74bc9ca_18 e :=
  met_iff check_b335d74bc9ca_18 e
example : tests check_b335d74bc9ca_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第九条（节选）　各级气象主管机构所属气象台站应当按照职责制作和公开发布气象预报和灾害性天气警报，
明示办理依据核对
-/
def check_cb57d4479c58_9 : Rule :=
  ⟨"各级气象主管机构所属气象台站应当", false, "按照职责", "制作和公开发布气象预报和灾害性天气警报", .division, false⟩
theorem rule_cb57d4479c58_9 (e : Evidence) :
    review check_cb57d4479c58_9 e = .met ↔ observed check_cb57d4479c58_9 e :=
  met_iff check_cb57d4479c58_9 e
example : tests check_cb57d4479c58_9 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第十二条（节选）　校车驾驶人应当按照相关规定取得校车驾驶资格。
明示办理依据核对
-/
def check_c95c89e21102_12 : Rule :=
  ⟨"校车驾驶人应当", false, "按照相关规定", "取得校车驾驶资格", .rules, false⟩
theorem rule_c95c89e21102_12 (e : Evidence) :
    review check_c95c89e21102_12 e = .met ↔ observed check_c95c89e21102_12 e :=
  met_iff check_c95c89e21102_12 e
example : tests check_c95c89e21102_12 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第三十四条（节选）　对有特殊困难的散居少数民族学生，高等院校、中等专业学校和普通高级中学应当按照规定减免学杂费。
明示办理依据核对
-/
def check_862d13e5b518_34 : Rule :=
  ⟨"对有特殊困难的散居少数民族学生，高等院校、中等专业学校和普通高级中学应当", false, "按照规定", "减免学杂费", .rules, false⟩
theorem rule_862d13e5b518_34 (e : Evidence) :
    review check_862d13e5b518_34 e = .met ↔ observed check_862d13e5b518_34 e :=
  met_iff check_862d13e5b518_34 e
example : tests check_862d13e5b518_34 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第十九条（节选）　船舶靠岸进行装卸作业前，应当按照规定向港口、码头交付船舶水污染物，
明示办理依据核对
-/
def check_5dcb054b2bcb_19 : Rule :=
  ⟨"船舶靠岸进行装卸作业前，应当", false, "按照规定", "向港口、码头交付船舶水污染物", .rules, false⟩
theorem rule_5dcb054b2bcb_19 (e : Evidence) :
    review check_5dcb054b2bcb_19 e = .met ↔ observed check_5dcb054b2bcb_19 e :=
  met_iff check_5dcb054b2bcb_19 e
example : tests check_5dcb054b2bcb_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
