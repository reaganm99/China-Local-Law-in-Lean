import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第十二条（节选）　市、武山县人民政府文化和旅游主管部门应当采取下列措施，支持武山旋鼓舞代表性传承人开展传承、传播活动：（一）提供必要的传承场所；（二）资助其开展授徒、传艺、交流等传承活动；（三）资助其有关技艺资料的整理、出版；（四）支持其参与社会公益活动；（五）支持其开展教学、研究、创作等活动。
连续编号分项核对·列举事项的分项归属
-/
def check_d69c52f8a0f0_12 : Rule :=
  ⟨"市、武山县人民政府文化和旅游主管部门应当采取下列措施，支持武山旋鼓舞代表性传承人开展传承、传播活动：", .candidate, ["提供必要的传承场所", "资助其开展授徒、传艺、交流等传承活动", "资助其有关技艺资料的整理、出版", "支持其参与社会公益活动", "支持其开展教学、研究、创作等活动"]⟩
theorem rule_d69c52f8a0f0_12 (e : Evidence) :
    confirmed check_d69c52f8a0f0_12 e = true ↔ e.sameCase = true ∧ e.common check_d69c52f8a0f0_12.head = .yes ∧
      (∃ s ∈ check_d69c52f8a0f0_12.items, matched check_d69c52f8a0f0_12 e s = true) ∧
      (requiresAll check_d69c52f8a0f0_12.mode = true → ∀ s ∈ check_d69c52f8a0f0_12.items, accounted check_d69c52f8a0f0_12 e s = true) :=
  confirmed_iff check_d69c52f8a0f0_12 e
set_option maxRecDepth 4096 in
example : tests check_d69c52f8a0f0_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
