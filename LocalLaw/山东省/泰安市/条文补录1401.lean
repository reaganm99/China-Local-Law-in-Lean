import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第三条（节选）　发展供热事业应当遵循政府主导、企业经营、安全环保、节约能源、统筹规划、规范服务的原则。
并列原则核对
-/
def check_baf467034e26_3 : Rule := ⟨.principles, "发展供热事业", "遵循", "政府主导", ["企业经营", "安全环保", "节约能源", "统筹规划", "规范服务"]⟩
theorem rule_baf467034e26_3 (e : Evidence) :
    review check_baf467034e26_3 e = .unmet ↔ gap check_baf467034e26_3 e :=
  gap_iff check_baf467034e26_3 e
example : tests check_baf467034e26_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第十三条（节选）　使用的设备、管材和计量器具等，应当符合设计要求和国家规定的产品质量标准。
标准规范核对
-/
def check_baf467034e26_13 : Rule := ⟨.technical, "使用的设备、管材和计量器具等，", "符合", "设计要求和国家规定的产品质量标准", []⟩
theorem rule_baf467034e26_13 (e : Evidence) :
    review check_baf467034e26_13 e = .unmet ↔ gap check_baf467034e26_13 e :=
  gap_iff check_baf467034e26_13 e
example : tests check_baf467034e26_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第七条（节选）　停车设施规划与建设，应当遵循集约节约利用土地、分类分区定位、差别供给的原则，
并列原则核对
-/
def check_7604100afbcc_7 : Rule := ⟨.principles, "停车设施规划与建设，", "遵循", "集约节约利用土地", ["分类分区定位", "差别供给"]⟩
theorem rule_7604100afbcc_7 (e : Evidence) :
    review check_7604100afbcc_7 e = .unmet ↔ gap check_7604100afbcc_7 e :=
  gap_iff check_7604100afbcc_7 e
example : tests check_7604100afbcc_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第三条（节选）　大气污染防治应当遵循生态优先、源头控制、防治结合、损害担责的原则，
并列原则核对
-/
def check_0e8a7e200f7a_3 : Rule := ⟨.principles, "大气污染防治", "遵循", "生态优先", ["源头控制", "防治结合", "损害担责"]⟩
theorem rule_0e8a7e200f7a_3 (e : Evidence) :
    review check_0e8a7e200f7a_3 e = .unmet ↔ gap check_0e8a7e200f7a_3 e :=
  gap_iff check_0e8a7e200f7a_3 e
example : tests check_0e8a7e200f7a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第十二条（节选）　大运河文化遗产中列入各级文物保护单位的，管理和保护要求应当符合《中华人民共和国文物保护法》的相关规定。
规定要求核对
-/
def check_ac8b46ac042b_12 : Rule := ⟨.provisions, "大运河文化遗产中列入各级文物保护单位的，管理和保护要求", "符合", "《中华人民共和国文物保护法》的相关规定", []⟩
theorem rule_ac8b46ac042b_12 (e : Evidence) :
    review check_ac8b46ac042b_12 e = .unmet ↔ gap check_ac8b46ac042b_12 e :=
  gap_iff check_ac8b46ac042b_12 e
example : tests check_ac8b46ac042b_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第二十一条（节选）　大运河文化遗产传承和利用应当坚持科学、适度、持续、合理的原则，
并列原则核对
-/
def check_ac8b46ac042b_21 : Rule := ⟨.principles, "大运河文化遗产传承和利用", "坚持", "科学", ["适度", "持续", "合理"]⟩
theorem rule_ac8b46ac042b_21 (e : Evidence) :
    review check_ac8b46ac042b_21 e = .unmet ↔ gap check_ac8b46ac042b_21 e :=
  gap_iff check_ac8b46ac042b_21 e
example : tests check_ac8b46ac042b_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第二十八条（节选）　志愿服务组织接受捐赠、资助，应当符合法律法规的有关要求，
规定要求核对
-/
def check_bac16612ad55_28 : Rule := ⟨.provisions, "志愿服务组织接受捐赠、资助，", "符合", "法律法规的有关要求", []⟩
theorem rule_bac16612ad55_28 (e : Evidence) :
    review check_bac16612ad55_28 e = .unmet ↔ gap check_bac16612ad55_28 e :=
  gap_iff check_bac16612ad55_28 e
example : tests check_bac16612ad55_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第七条（节选）　专项规划应当符合国土空间规划和城市容貌标准，
标准规范核对
-/
def check_95b86cd61084_7 : Rule := ⟨.technical, "专项规划", "符合", "国土空间规划和城市容貌标准", []⟩
theorem rule_95b86cd61084_7 (e : Evidence) :
    review check_95b86cd61084_7 e = .unmet ↔ gap check_95b86cd61084_7 e :=
  gap_iff check_95b86cd61084_7 e
example : tests check_95b86cd61084_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第十六条（节选）　饲养猫、狗等宠物应当遵守相关法律法规，
规定要求核对
-/
def check_b547e52de0d2_16 : Rule := ⟨.provisions, "饲养猫、狗等宠物", "遵守", "相关法律法规", []⟩
theorem rule_b547e52de0d2_16 (e : Evidence) :
    review check_b547e52de0d2_16 e = .unmet ↔ gap check_b547e52de0d2_16 e :=
  gap_iff check_b547e52de0d2_16 e
example : tests check_b547e52de0d2_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第二十五条（节选）　瞻仰、祭扫、参观英雄烈士纪念设施、爱国主义教育基地等场所，应当遵守祭扫制度和礼仪规范，
规定要求核对
-/
def check_b547e52de0d2_25 : Rule := ⟨.provisions, "瞻仰、祭扫、参观英雄烈士纪念设施、爱国主义教育基地等场所，", "遵守", "祭扫制度和礼仪规范", []⟩
theorem rule_b547e52de0d2_25 (e : Evidence) :
    review check_b547e52de0d2_25 e = .unmet ↔ gap check_b547e52de0d2_25 e :=
  gap_iff check_b547e52de0d2_25 e
example : tests check_b547e52de0d2_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第二十四条（节选）　医疗机构应当遵循科学、合理的原则，
并列原则核对
-/
def check_9d554cd35a04_24 : Rule := ⟨.principles, "医疗机构", "遵循", "科学", ["合理"]⟩
theorem rule_9d554cd35a04_24 (e : Evidence) :
    review check_9d554cd35a04_24 e = .unmet ↔ gap check_9d554cd35a04_24 e :=
  gap_iff check_9d554cd35a04_24 e
example : tests check_9d554cd35a04_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
