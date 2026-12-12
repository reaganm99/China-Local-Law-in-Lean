import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第三条（节选）　农村村民住房建设应当坚持规划先行、先批后建、一户一宅、节约集约、生态环保的原则，
并列原则核对
-/
def check_b4cd5f3e43f3_3 : Rule := ⟨.principles, "农村村民住房建设", "坚持", "规划先行", ["先批后建", "一户一宅", "节约集约", "生态环保"]⟩
theorem rule_b4cd5f3e43f3_3 (e : Evidence) :
    review check_b4cd5f3e43f3_3 e = .unmet ↔ gap check_b4cd5f3e43f3_3 e :=
  gap_iff check_b4cd5f3e43f3_3 e
example : tests check_b4cd5f3e43f3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第三条（节选）　城市河湖环境保护应当遵循保护优先、统一规划、综合治理、合理利用的原则。
并列原则核对
-/
def check_9be2a5f6bec0_3 : Rule := ⟨.principles, "城市河湖环境保护", "遵循", "保护优先", ["统一规划", "综合治理", "合理利用"]⟩
theorem rule_9be2a5f6bec0_3 (e : Evidence) :
    review check_9be2a5f6bec0_3 e = .unmet ↔ gap check_9be2a5f6bec0_3 e :=
  gap_iff check_9be2a5f6bec0_3 e
example : tests check_9be2a5f6bec0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第十九条（节选）　自然资源规划部门审查批准城市建设项目时应当符合城市蓝线、水资源综合利用规划、城市河湖污染防治规划、海绵城市建设专项规划、城市排水和污水处理规划，
规划方案核对
-/
def check_9be2a5f6bec0_19 : Rule := ⟨.planning, "自然资源规划部门审查批准城市建设项目时", "符合", "城市蓝线、水资源综合利用规划、城市河湖污染防治规划、海绵城市建设专项规划、城市排水和污水处理规划", []⟩
theorem rule_9be2a5f6bec0_19 (e : Evidence) :
    review check_9be2a5f6bec0_19 e = .unmet ↔ gap check_9be2a5f6bec0_19 e :=
  gap_iff check_9be2a5f6bec0_19 e
example : tests check_9be2a5f6bec0_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
