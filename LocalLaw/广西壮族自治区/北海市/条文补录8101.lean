import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第十四条（节选）　市场开办者应当与经营者签订书面合同，
与字限定与同案行为核对
-/
def check_1ceda34ac6d6_14 : Rule :=
  ⟨"市场开办者", false, .withParty, "经营者", "签订", "书面合同"⟩
theorem rule_1ceda34ac6d6_14 (e : Evidence) :
    review check_1ceda34ac6d6_14 e = .matched ↔ confirmed check_1ceda34ac6d6_14 e :=
  matched_iff check_1ceda34ac6d6_14 e
example : tests check_1ceda34ac6d6_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第七十九条（节选）　市人民代表大会及其常务委员会根据区域协调发展需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协调立法工作机制，
与字限定与同案行为核对
-/
def check_321b9ca12ad7_79 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展需要，", true, .withParty, "有关设区的市人民代表大会及其常务委员会", "建立", "区域协调立法工作机制"⟩
theorem rule_321b9ca12ad7_79 (e : Evidence) :
    review check_321b9ca12ad7_79 e = .matched ↔ confirmed check_321b9ca12ad7_79 e :=
  matched_iff check_321b9ca12ad7_79 e
example : tests check_321b9ca12ad7_79 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第七条（节选）　市、县（区）人民政府应当将非物质文化遗产保护工作经费列入本级预算，
将字限定与同案行为核对
-/
def check_167d3175d0d2_7 : Rule :=
  ⟨"市、县（区）人民政府", false, .object, "非物质文化遗产保护工作经费", "列入", "本级预算"⟩
theorem rule_167d3175d0d2_7 (e : Evidence) :
    review check_167d3175d0d2_7 e = .matched ↔ confirmed check_167d3175d0d2_7 e :=
  matched_iff check_167d3175d0d2_7 e
example : tests check_167d3175d0d2_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
