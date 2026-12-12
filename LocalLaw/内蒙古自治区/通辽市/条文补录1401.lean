import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第三条（节选）　城市排水工作应当遵循尊重自然、统筹规划、配套建设、保障安全、综合利用的原则。
并列原则核对
-/
def check_b81ffa0b4bf9_3 : Rule := ⟨.principles, "城市排水工作", "遵循", "尊重自然", ["统筹规划", "配套建设", "保障安全", "综合利用"]⟩
theorem rule_b81ffa0b4bf9_3 (e : Evidence) :
    review check_b81ffa0b4bf9_3 e = .unmet ↔ gap check_b81ffa0b4bf9_3 e :=
  gap_iff check_b81ffa0b4bf9_3 e
example : tests check_b81ffa0b4bf9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第八条（节选）　城市排水专项规划中内涝防治部分应当符合城市、区域防洪总体规划。
规划方案核对
-/
def check_b81ffa0b4bf9_8 : Rule := ⟨.planning, "城市排水专项规划中内涝防治部分", "符合", "城市、区域防洪总体规划", []⟩
theorem rule_b81ffa0b4bf9_8 (e : Evidence) :
    review check_b81ffa0b4bf9_8 e = .unmet ↔ gap check_b81ffa0b4bf9_8 e :=
  gap_iff check_b81ffa0b4bf9_8 e
example : tests check_b81ffa0b4bf9_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第十二条（节选）　新建住宅小区自用排水设施应当符合本市城市排水专项规划及相关标准。
标准规范核对
-/
def check_b81ffa0b4bf9_12 : Rule := ⟨.technical, "新建住宅小区自用排水设施", "符合", "本市城市排水专项规划及相关标准", []⟩
theorem rule_b81ffa0b4bf9_12 (e : Evidence) :
    review check_b81ffa0b4bf9_12 e = .unmet ↔ gap check_b81ffa0b4bf9_12 e :=
  gap_iff check_b81ffa0b4bf9_12 e
example : tests check_b81ffa0b4bf9_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第四条（节选）　保护区应当坚持保护优先、科学规划、严格管理、合理利用、有序建设、永续发展的原则。
并列原则核对
-/
def check_8b0ce4593f62_4 : Rule := ⟨.principles, "保护区", "坚持", "保护优先", ["科学规划", "严格管理", "合理利用", "有序建设", "永续发展"]⟩
theorem rule_8b0ce4593f62_4 (e : Evidence) :
    review check_8b0ce4593f62_4 e = .unmet ↔ gap check_8b0ce4593f62_4 e :=
  gap_iff check_8b0ce4593f62_4 e
example : tests check_8b0ce4593f62_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
