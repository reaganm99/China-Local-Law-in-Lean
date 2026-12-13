import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第十五条（节选）　停车场规划建设应当为电动汽车等新能源车辆的普及和推广提供便利，
为字限定与同案行为核对
-/
def check_7425016024ba_15 : Rule :=
  ⟨"停车场规划建设", false, .forParty, "电动汽车等新能源车辆的普及和推广", "提供", "便利"⟩
theorem rule_7425016024ba_15 (e : Evidence) :
    review check_7425016024ba_15 e = .matched ↔ confirmed check_7425016024ba_15 e :=
  matched_iff check_7425016024ba_15 e
example : tests check_7425016024ba_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第七十五条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_611093d40eb6_75 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_611093d40eb6_75 (e : Evidence) :
    review check_611093d40eb6_75 e = .matched ↔ confirmed check_611093d40eb6_75 e :=
  matched_iff check_611093d40eb6_75 e
example : tests check_611093d40eb6_75 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
