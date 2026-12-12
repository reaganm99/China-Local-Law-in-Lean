import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第三条（节选）　公园的管理应当坚持政府主导、科学规划、规范管理、服务公众的原则。
并列原则核对
-/
def check_5c0c15245c16_3 : Rule := ⟨.principles, "公园的管理", "坚持", "政府主导", ["科学规划", "规范管理", "服务公众"]⟩
theorem rule_5c0c15245c16_3 (e : Evidence) :
    review check_5c0c15245c16_3 e = .unmet ↔ gap check_5c0c15245c16_3 e :=
  gap_iff check_5c0c15245c16_3 e
example : tests check_5c0c15245c16_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第十三条（节选）　在公园内进行施工活动应当符合相关安全规范要求，
规定要求核对
-/
def check_5c0c15245c16_13 : Rule := ⟨.provisions, "在公园内进行施工活动", "符合", "相关安全规范要求", []⟩
theorem rule_5c0c15245c16_13 (e : Evidence) :
    review check_5c0c15245c16_13 e = .unmet ↔ gap check_5c0c15245c16_13 e :=
  gap_iff check_5c0c15245c16_13 e
example : tests check_5c0c15245c16_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第三条（节选）　地下水保护应当遵循统筹规划、严格保护、生态治理、采补平衡和防止污染的原则。
并列原则核对
-/
def check_dbaa281283b3_3 : Rule := ⟨.principles, "地下水保护", "遵循", "统筹规划", ["严格保护", "生态治理", "采补平衡和防止污染"]⟩
theorem rule_dbaa281283b3_3 (e : Evidence) :
    review check_dbaa281283b3_3 e = .unmet ↔ gap check_dbaa281283b3_3 e :=
  gap_iff check_dbaa281283b3_3 e
example : tests check_dbaa281283b3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第二十条（节选）　地下水源热泵系统的建设和管理应当符合国家相关技术规范，
标准规范核对
-/
def check_dbaa281283b3_20 : Rule := ⟨.technical, "地下水源热泵系统的建设和管理", "符合", "国家相关技术规范", []⟩
theorem rule_dbaa281283b3_20 (e : Evidence) :
    review check_dbaa281283b3_20 e = .unmet ↔ gap check_dbaa281283b3_20 e :=
  gap_iff check_dbaa281283b3_20 e
example : tests check_dbaa281283b3_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第二十六条（节选）　建设、设置环境卫生设施，应当符合城市规划和设置标准。
标准规范核对
-/
def check_c9df224107f8_26 : Rule := ⟨.technical, "建设、设置环境卫生设施，", "符合", "城市规划和设置标准", []⟩
theorem rule_c9df224107f8_26 (e : Evidence) :
    review check_c9df224107f8_26 e = .unmet ↔ gap check_c9df224107f8_26 e :=
  gap_iff check_c9df224107f8_26 e
example : tests check_c9df224107f8_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第二十一条（节选）　锅炉污染物排放应当符合国家和省规定的污染物排放标准。
标准规范核对
-/
def check_1b642e31db52_21 : Rule := ⟨.technical, "锅炉污染物排放", "符合", "国家和省规定的污染物排放标准", []⟩
theorem rule_1b642e31db52_21 (e : Evidence) :
    review check_1b642e31db52_21 e = .unmet ↔ gap check_1b642e31db52_21 e :=
  gap_iff check_1b642e31db52_21 e
example : tests check_1b642e31db52_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第三条（节选）　浚县古城的保护应当遵循保护优先、科学规划、严格管理、合理利用的原则，
并列原则核对
-/
def check_a41118621cb2_3 : Rule := ⟨.principles, "浚县古城的保护", "遵循", "保护优先", ["科学规划", "严格管理", "合理利用"]⟩
theorem rule_a41118621cb2_3 (e : Evidence) :
    review check_a41118621cb2_3 e = .unmet ↔ gap check_a41118621cb2_3 e :=
  gap_iff check_a41118621cb2_3 e
example : tests check_a41118621cb2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第三条（节选）　淇河保护应当遵循规划引领、保护优先、属地管理、综合治理的原则。
并列原则核对
-/
def check_b57c8a14ed80_3 : Rule := ⟨.principles, "淇河保护", "遵循", "规划引领", ["保护优先", "属地管理", "综合治理"]⟩
theorem rule_b57c8a14ed80_3 (e : Evidence) :
    review check_b57c8a14ed80_3 e = .unmet ↔ gap check_b57c8a14ed80_3 e :=
  gap_iff check_b57c8a14ed80_3 e
example : tests check_b57c8a14ed80_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第四条（节选）　电动自行车的管理应当遵循科学规划、规范管理、保障安全、方便群众的原则。
并列原则核对
-/
def check_9360361b7127_4 : Rule := ⟨.principles, "电动自行车的管理", "遵循", "科学规划", ["规范管理", "保障安全", "方便群众"]⟩
theorem rule_9360361b7127_4 (e : Evidence) :
    review check_9360361b7127_4 e = .unmet ↔ gap check_9360361b7127_4 e :=
  gap_iff check_9360361b7127_4 e
example : tests check_9360361b7127_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
