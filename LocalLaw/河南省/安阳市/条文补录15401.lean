import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第十一条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）不在公共场所大声喧哗、粗言秽语；（二）不在禁烟场所吸烟、劝烟；（三）等候服务时依次排队、不得插队；（四）开展健身、娱乐、庆典、施工、经营等活动，应当符合环境噪声管理规定；不得飙车竞技，噪声扰民；（五）遵守图书馆、纪念馆、博物馆、影剧院、车站等公共场所秩序，不干扰他人；（六）文明就医，尊重医务人员，不扰乱正常的医疗秩序；（七）观看体育比赛、文艺演出时，应当尊重运动员、教练员、裁判员、演职员等，服从现场管理，遵守场馆秩序；（八）在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_72fe52c6eb0c_11 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定：", .duty, ["不在公共场所大声喧哗、粗言秽语", "不在禁烟场所吸烟、劝烟", "等候服务时依次排队、不得插队", "开展健身、娱乐、庆典、施工、经营等活动，应当符合环境噪声管理规定；不得飙车竞技，噪声扰民", "遵守图书馆、纪念馆、博物馆、影剧院、车站等公共场所秩序，不干扰他人", "文明就医，尊重医务人员，不扰乱正常的医疗秩序", "观看体育比赛、文艺演出时，应当尊重运动员、教练员、裁判员、演职员等，服从现场管理，遵守场馆秩序", "在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范"]⟩
theorem rule_72fe52c6eb0c_11 (e : Evidence) :
    confirmed check_72fe52c6eb0c_11 e = true ↔ e.sameCase = true ∧ e.common check_72fe52c6eb0c_11.head = .yes ∧
      (∃ s ∈ check_72fe52c6eb0c_11.items, matched check_72fe52c6eb0c_11 e s = true) ∧
      (requiresAll check_72fe52c6eb0c_11.mode = true → ∀ s ∈ check_72fe52c6eb0c_11.items, accounted check_72fe52c6eb0c_11 e s = true) :=
  confirmed_iff check_72fe52c6eb0c_11 e
set_option maxRecDepth 4096 in
example : tests check_72fe52c6eb0c_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
