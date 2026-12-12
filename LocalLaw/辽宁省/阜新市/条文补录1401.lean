import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第三条（节选）　优化营商环境工作应当坚持问题导向、公开透明、公平公正、诚实守信、廉洁高效的原则。
并列原则核对
-/
def check_be9b4bb2d1ff_3 : Rule := ⟨.principles, "优化营商环境工作", "坚持", "问题导向", ["公开透明", "公平公正", "诚实守信", "廉洁高效"]⟩
theorem rule_be9b4bb2d1ff_3 (e : Evidence) :
    review check_be9b4bb2d1ff_3 e = .unmet ↔ gap check_be9b4bb2d1ff_3 e :=
  gap_iff check_be9b4bb2d1ff_3 e
example : tests check_be9b4bb2d1ff_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第三条（节选）　停车设施的规划、建设、管理应当遵循政府主导、市场运作、开放共享、依法治理的原则，
并列原则核对
-/
def check_51a6279df315_3 : Rule := ⟨.principles, "停车设施的规划、建设、管理", "遵循", "政府主导", ["市场运作", "开放共享", "依法治理"]⟩
theorem rule_51a6279df315_3 (e : Evidence) :
    review check_51a6279df315_3 e = .unmet ↔ gap check_51a6279df315_3 e :=
  gap_iff check_51a6279df315_3 e
example : tests check_51a6279df315_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文节选
第三条（节选）　清洁取暖工作应当坚持政府主导、属地负责、促管结合、用户可承受的原则。
并列原则核对
-/
def check_272fcc10bcc2_3 : Rule := ⟨.principles, "清洁取暖工作", "坚持", "政府主导", ["属地负责", "促管结合", "用户可承受"]⟩
theorem rule_272fcc10bcc2_3 (e : Evidence) :
    review check_272fcc10bcc2_3 e = .unmet ↔ gap check_272fcc10bcc2_3 e :=
  gap_iff check_272fcc10bcc2_3 e
example : tests check_272fcc10bcc2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文节选
第四条（节选）　温泉水资源的保护，应当遵循统一规划、保护优先、有偿使用的原则，
并列原则核对
-/
def check_690f2cf3bbcb_4 : Rule := ⟨.principles, "温泉水资源的保护，", "遵循", "统一规划", ["保护优先", "有偿使用"]⟩
theorem rule_690f2cf3bbcb_4 (e : Evidence) :
    review check_690f2cf3bbcb_4 e = .unmet ↔ gap check_690f2cf3bbcb_4 e :=
  gap_iff check_690f2cf3bbcb_4 e
example : tests check_690f2cf3bbcb_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第十八条（节选）　细河流域水资源开发利用应当符合相关规划，
规划方案核对
-/
def check_99b2301e1739_18 : Rule := ⟨.planning, "细河流域水资源开发利用", "符合", "相关规划", []⟩
theorem rule_99b2301e1739_18 (e : Evidence) :
    review check_99b2301e1739_18 e = .unmet ↔ gap check_99b2301e1739_18 e :=
  gap_iff check_99b2301e1739_18 e
example : tests check_99b2301e1739_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
