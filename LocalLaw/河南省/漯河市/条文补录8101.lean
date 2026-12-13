import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第三十五条（节选）　同一建设单位取得两宗以上毗连建设地块,主导用地性质相同，需要统一编制修建性详细规划或者建设工程设计方案总平面图的建设项目，可以对各自地块的各项规划指标进行适度增减、总量平衡，
对字限定与同案行为核对
-/
def check_a828623c4362_35 : Rule :=
  ⟨"同一建设单位取得两宗以上毗连建设地块,主导用地性质相同，需要统一编制修建性详细规划或者建设工程设计方案总平面图的建设项目，", true, .regarding, "各自地块的各项规划指标", "进行", "适度增减、总量平衡"⟩
theorem rule_a828623c4362_35 (e : Evidence) :
    review check_a828623c4362_35 e = .matched ↔ confirmed check_a828623c4362_35 e :=
  matched_iff check_a828623c4362_35 e
example : tests check_a828623c4362_35 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第二十条（节选）　机动车、非道路移动机械排放检验机构及其负责人应当对检验数据的真实性、准确性和完整性负责。
对字限定与同案行为核对
-/
def check_d63706766b0d_20 : Rule :=
  ⟨"机动车、非道路移动机械排放检验机构及其负责人", false, .regarding, "检验数据的真实性、准确性和完整性", "负责", ""⟩
theorem rule_d63706766b0d_20 (e : Evidence) :
    review check_d63706766b0d_20 e = .matched ↔ confirmed check_d63706766b0d_20 e :=
  matched_iff check_d63706766b0d_20 e
example : tests check_d63706766b0d_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
