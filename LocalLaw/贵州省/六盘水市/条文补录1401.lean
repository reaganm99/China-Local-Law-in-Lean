import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第三条（节选）　景区的保护、利用和管理等活动，应当遵循保护优先、综合治理、永续利用、绿色发展的原则。
并列原则核对
-/
def check_68ce973a0821_3 : Rule := ⟨.principles, "景区的保护、利用和管理等活动，", "遵循", "保护优先", ["综合治理", "永续利用", "绿色发展"]⟩
theorem rule_68ce973a0821_3 (e : Evidence) :
    review check_68ce973a0821_3 e = .unmet ↔ gap check_68ce973a0821_3 e :=
  gap_iff check_68ce973a0821_3 e
example : tests check_68ce973a0821_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第十三条（节选）　管廊工程的设计应当符合管廊和各入廊管线相关标准和技术规范，
标准规范核对
-/
def check_370a73ff2613_13 : Rule := ⟨.technical, "管廊工程的设计", "符合", "管廊和各入廊管线相关标准和技术规范", []⟩
theorem rule_370a73ff2613_13 (e : Evidence) :
    review check_370a73ff2613_13 e = .unmet ↔ gap check_370a73ff2613_13 e :=
  gap_iff check_370a73ff2613_13 e
example : tests check_370a73ff2613_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第十八条（节选）　管廊建设工程的勘察、设计、施工，应当符合有关技术规范和标准。
标准规范核对
-/
def check_370a73ff2613_18 : Rule := ⟨.technical, "管廊建设工程的勘察、设计、施工，", "符合", "有关技术规范和标准", []⟩
theorem rule_370a73ff2613_18 (e : Evidence) :
    review check_370a73ff2613_18 e = .unmet ↔ gap check_370a73ff2613_18 e :=
  gap_iff check_370a73ff2613_18 e
example : tests check_370a73ff2613_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第八条（节选）　城市山体保护专项规划应当遵循相关技术规范，
标准规范核对
-/
def check_32e302150251_8 : Rule := ⟨.technical, "城市山体保护专项规划", "遵循", "相关技术规范", []⟩
theorem rule_32e302150251_8 (e : Evidence) :
    review check_32e302150251_8 e = .unmet ↔ gap check_32e302150251_8 e :=
  gap_iff check_32e302150251_8 e
example : tests check_32e302150251_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第十条（节选）　在本市生产、销售的机动车和非道路移动机械应当符合国家和地方大气污染物排放标准。
标准规范核对
-/
def check_1967c8443af3_10 : Rule := ⟨.technical, "在本市生产、销售的机动车和非道路移动机械", "符合", "国家和地方大气污染物排放标准", []⟩
theorem rule_1967c8443af3_10 (e : Evidence) :
    review check_1967c8443af3_10 e = .unmet ↔ gap check_1967c8443af3_10 e :=
  gap_iff check_1967c8443af3_10 e
example : tests check_1967c8443af3_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第十二条（节选）　在本市生产、销售或使用的机动车和非道路移动机械所用燃料、发动机油、氮氧化物还原剂、润滑油添加剂以及其他添加剂应当符合国家和地方有关标准。
标准规范核对
-/
def check_1967c8443af3_12 : Rule := ⟨.technical, "在本市生产、销售或使用的机动车和非道路移动机械所用燃料、发动机油、氮氧化物还原剂、润滑油添加剂以及其他添加剂", "符合", "国家和地方有关标准", []⟩
theorem rule_1967c8443af3_12 (e : Evidence) :
    review check_1967c8443af3_12 e = .unmet ↔ gap check_1967c8443af3_12 e :=
  gap_iff check_1967c8443af3_12 e
example : tests check_1967c8443af3_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第十三条（节选）　村寨规划区范围内的建设活动，应当符合经依法批准的村寨规划，
规划方案核对
-/
def check_772b33a82ed0_13 : Rule := ⟨.planning, "村寨规划区范围内的建设活动，", "符合", "经依法批准的村寨规划", []⟩
theorem rule_772b33a82ed0_13 (e : Evidence) :
    review check_772b33a82ed0_13 e = .unmet ↔ gap check_772b33a82ed0_13 e :=
  gap_iff check_772b33a82ed0_13 e
example : tests check_772b33a82ed0_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第三条（节选）　水城河的保护与管理应当遵循科学规划、保护优先、合理利用、综合治理的原则。
并列原则核对
-/
def check_39885dfe01e3_3 : Rule := ⟨.principles, "水城河的保护与管理", "遵循", "科学规划", ["保护优先", "合理利用", "综合治理"]⟩
theorem rule_39885dfe01e3_3 (e : Evidence) :
    review check_39885dfe01e3_3 e = .unmet ↔ gap check_39885dfe01e3_3 e :=
  gap_iff check_39885dfe01e3_3 e
example : tests check_39885dfe01e3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第三条（节选）　景区的规划、保护、管理和利用等活动，应当遵循生态优先、绿色发展、科学规划、统一管理、永续利用、区域协作的原则。
并列原则核对
-/
def check_d6174c76a2a0_3 : Rule := ⟨.principles, "景区的规划、保护、管理和利用等活动，", "遵循", "生态优先", ["绿色发展", "科学规划", "统一管理", "永续利用", "区域协作"]⟩
theorem rule_d6174c76a2a0_3 (e : Evidence) :
    review check_d6174c76a2a0_3 e = .unmet ↔ gap check_d6174c76a2a0_3 e :=
  gap_iff check_d6174c76a2a0_3 e
example : tests check_d6174c76a2a0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第九条（节选）　景区的建设、保护、管理、利用活动应当符合景区规划。
规划方案核对
-/
def check_d6174c76a2a0_9 : Rule := ⟨.planning, "景区的建设、保护、管理、利用活动", "符合", "景区规划", []⟩
theorem rule_d6174c76a2a0_9 (e : Evidence) :
    review check_d6174c76a2a0_9 e = .unmet ↔ gap check_d6174c76a2a0_9 e :=
  gap_iff check_d6174c76a2a0_9 e
example : tests check_d6174c76a2a0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
