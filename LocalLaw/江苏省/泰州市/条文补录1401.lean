import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第四十八条（节选）　既有住宅增设电梯应当遵循业主自愿、政府引导、依法审批、保障安全的原则。
并列原则核对
-/
def check_c919c7221288_48 : Rule := ⟨.principles, "既有住宅增设电梯", "遵循", "业主自愿", ["政府引导", "依法审批", "保障安全"]⟩
theorem rule_c919c7221288_48 (e : Evidence) :
    review check_c919c7221288_48 e = .unmet ↔ gap check_c919c7221288_48 e :=
  gap_iff check_c919c7221288_48 e
example : tests check_c919c7221288_48 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第十三条（节选）　公共体育场地设施的设计和建设，应当符合国家规定的技术规范，
标准规范核对
-/
def check_213cdfb1590b_13 : Rule := ⟨.technical, "公共体育场地设施的设计和建设，", "符合", "国家规定的技术规范", []⟩
theorem rule_213cdfb1590b_13 (e : Evidence) :
    review check_213cdfb1590b_13 e = .unmet ↔ gap check_213cdfb1590b_13 e :=
  gap_iff check_213cdfb1590b_13 e
example : tests check_213cdfb1590b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第三条（节选）　历史文化名城名镇保护应当遵循统筹规划、严格保护、科学管理、合理利用的原则，
并列原则核对
-/
def check_906544868dc1_3 : Rule := ⟨.principles, "历史文化名城名镇保护", "遵循", "统筹规划", ["严格保护", "科学管理", "合理利用"]⟩
theorem rule_906544868dc1_3 (e : Evidence) :
    review check_906544868dc1_3 e = .unmet ↔ gap check_906544868dc1_3 e :=
  gap_iff check_906544868dc1_3 e
example : tests check_906544868dc1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第二十条（节选）　垛田利用应当符合垛田保护规划，
规划方案核对
-/
def check_3da8cfe813da_20 : Rule := ⟨.planning, "垛田利用", "符合", "垛田保护规划", []⟩
theorem rule_3da8cfe813da_20 (e : Evidence) :
    review check_3da8cfe813da_20 e = .unmet ↔ gap check_3da8cfe813da_20 e :=
  gap_iff check_3da8cfe813da_20 e
example : tests check_3da8cfe813da_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文节选
第四条（节选）　城市快速路管理应当遵循协调发展、规范管理、安全畅通和高效便民的原则。
并列原则核对
-/
def check_1dec30e61c4c_4 : Rule := ⟨.principles, "城市快速路管理", "遵循", "协调发展", ["规范管理", "安全畅通和高效便民"]⟩
theorem rule_1dec30e61c4c_4 (e : Evidence) :
    review check_1dec30e61c4c_4 e = .unmet ↔ gap check_1dec30e61c4c_4 e :=
  gap_iff check_1dec30e61c4c_4 e
example : tests check_1dec30e61c4c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第三条（节选）　标准化工作应当遵循融合创新、聚焦重点、协同推进、服务发展的原则。
并列原则核对
-/
def check_8b345bf64c37_3 : Rule := ⟨.principles, "标准化工作", "遵循", "融合创新", ["聚焦重点", "协同推进", "服务发展"]⟩
theorem rule_8b345bf64c37_3 (e : Evidence) :
    review check_8b345bf64c37_3 e = .unmet ↔ gap check_8b345bf64c37_3 e :=
  gap_iff check_8b345bf64c37_3 e
example : tests check_8b345bf64c37_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第二十条（节选）　用于出租的房屋，应当符合消防安全要求。
规定要求核对
-/
def check_4aaa91f4290a_20 : Rule := ⟨.provisions, "用于出租的房屋，", "符合", "消防安全要求", []⟩
theorem rule_4aaa91f4290a_20 (e : Evidence) :
    review check_4aaa91f4290a_20 e = .unmet ↔ gap check_4aaa91f4290a_20 e :=
  gap_iff check_4aaa91f4290a_20 e
example : tests check_4aaa91f4290a_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第二十三条（节选）　医疗机构应当遵循科学、合理的原则，
并列原则核对
-/
def check_75d69d44958f_23 : Rule := ⟨.principles, "医疗机构", "遵循", "科学", ["合理"]⟩
theorem rule_75d69d44958f_23 (e : Evidence) :
    review check_75d69d44958f_23 e = .unmet ↔ gap check_75d69d44958f_23 e :=
  gap_iff check_75d69d44958f_23 e
example : tests check_75d69d44958f_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第三条（节选）　知识产权促进和保护应当遵循激励创新、强化运用、严格保护、优化服务、科学管理的原则。
并列原则核对
-/
def check_d96ca45a26fa_3 : Rule := ⟨.principles, "知识产权促进和保护", "遵循", "激励创新", ["强化运用", "严格保护", "优化服务", "科学管理"]⟩
theorem rule_d96ca45a26fa_3 (e : Evidence) :
    review check_d96ca45a26fa_3 e = .unmet ↔ gap check_d96ca45a26fa_3 e :=
  gap_iff check_d96ca45a26fa_3 e
example : tests check_d96ca45a26fa_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
