import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第十八条（节选）　在汪氏家族墓地建设控制地带内进行工程建设的，应当符合汪氏家族墓地保护规划，
规划方案核对
-/
def check_cc4364dfccc8_18 : Rule := ⟨.planning, "在汪氏家族墓地建设控制地带内进行工程建设的，", "符合", "汪氏家族墓地保护规划", []⟩
theorem rule_cc4364dfccc8_18 (e : Evidence) :
    review check_cc4364dfccc8_18 e = .unmet ↔ gap check_cc4364dfccc8_18 e :=
  gap_iff check_cc4364dfccc8_18 e
example : tests check_cc4364dfccc8_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第七条（节选）　气象监测设施应当符合国家气象技术标准、规范和规程，
标准规范核对
-/
def check_4ab5d237a6d7_7 : Rule := ⟨.technical, "气象监测设施", "符合", "国家气象技术标准、规范和规程", []⟩
theorem rule_4ab5d237a6d7_7 (e : Evidence) :
    review check_4ab5d237a6d7_7 e = .unmet ↔ gap check_4ab5d237a6d7_7 e :=
  gap_iff check_4ab5d237a6d7_7 e
example : tests check_4ab5d237a6d7_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第十八条（节选）　雷电防护装置检测单位应当执行国家有关标准和规范，
规定要求核对
-/
def check_4ab5d237a6d7_18 : Rule := ⟨.provisions, "雷电防护装置检测单位", "执行", "国家有关标准和规范", []⟩
theorem rule_4ab5d237a6d7_18 (e : Evidence) :
    review check_4ab5d237a6d7_18 e = .unmet ↔ gap check_4ab5d237a6d7_18 e :=
  gap_iff check_4ab5d237a6d7_18 e
example : tests check_4ab5d237a6d7_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第六条（节选）　物业管理区域内的供水、供电、供气、供热、通信、有线电视等终端用户的分户计量表及其专业经营设施设备，应当符合技术标准。
标准规范核对
-/
def check_a5538cdc7801_6 : Rule := ⟨.technical, "物业管理区域内的供水、供电、供气、供热、通信、有线电视等终端用户的分户计量表及其专业经营设施设备，", "符合", "技术标准", []⟩
theorem rule_a5538cdc7801_6 (e : Evidence) :
    review check_a5538cdc7801_6 e = .unmet ↔ gap check_a5538cdc7801_6 e :=
  gap_iff check_a5538cdc7801_6 e
example : tests check_a5538cdc7801_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第四条（节选）　红色资源的保护传承，应当遵循尊重史实、传承弘扬、分级认定、属地管理的原则，
并列原则核对
-/
def check_36b7e20ad8e0_4 : Rule := ⟨.principles, "红色资源的保护传承，", "遵循", "尊重史实", ["传承弘扬", "分级认定", "属地管理"]⟩
theorem rule_36b7e20ad8e0_4 (e : Evidence) :
    review check_36b7e20ad8e0_4 e = .unmet ↔ gap check_36b7e20ad8e0_4 e :=
  gap_iff check_36b7e20ad8e0_4 e
example : tests check_36b7e20ad8e0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第二十一条（节选）　不可移动红色资源的修缮应当遵循不改变原状、最小干预的原则，
并列原则核对
-/
def check_36b7e20ad8e0_21 : Rule := ⟨.principles, "不可移动红色资源的修缮", "遵循", "不改变原状", ["最小干预"]⟩
theorem rule_36b7e20ad8e0_21 (e : Evidence) :
    review check_36b7e20ad8e0_21 e = .unmet ↔ gap check_36b7e20ad8e0_21 e :=
  gap_iff check_36b7e20ad8e0_21 e
example : tests check_36b7e20ad8e0_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
