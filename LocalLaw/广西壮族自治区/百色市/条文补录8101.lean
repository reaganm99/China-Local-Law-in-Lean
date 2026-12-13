import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第十八条（节选）　城市绿化行政主管部门应当对列为古树后续资源的城市树木进行普查建档，
对字限定与同案行为核对
-/
def check_b254d3e25eaa_18 : Rule :=
  ⟨"城市绿化行政主管部门", false, .regarding, "列为古树后续资源的城市树木", "进行", "普查建档"⟩
theorem rule_b254d3e25eaa_18 (e : Evidence) :
    review check_b254d3e25eaa_18 e = .matched ↔ confirmed check_b254d3e25eaa_18 e :=
  matched_iff check_b254d3e25eaa_18 e
example : tests check_b254d3e25eaa_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第六十六条（节选）　常务委员会法制工作机构可以对地方性法规适用中的有关具体问题的询问进行研究答复，
对字限定与同案行为核对
-/
def check_a34a827487c2_66 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "地方性法规适用中的有关具体问题的询问", "进行", "研究答复"⟩
theorem rule_a34a827487c2_66 (e : Evidence) :
    review check_a34a827487c2_66 e = .matched ↔ confirmed check_a34a827487c2_66 e :=
  matched_iff check_a34a827487c2_66 e
example : tests check_a34a827487c2_66 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第七十八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立协同立法工作机制，
与字限定与同案行为核对
-/
def check_a34a827487c2_78 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市人民代表大会及其常务委员会", "建立", "协同立法工作机制"⟩
theorem rule_a34a827487c2_78 (e : Evidence) :
    review check_a34a827487c2_78 e = .matched ↔ confirmed check_a34a827487c2_78 e :=
  matched_iff check_a34a827487c2_78 e
example : tests check_a34a827487c2_78 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当将非物质文化遗产保护工作经费列入本级预算，
将字限定与同案行为核对
-/
def check_7c6bd195432b_27 : Rule :=
  ⟨"市、县（市、区）人民政府", false, .object, "非物质文化遗产保护工作经费", "列入", "本级预算"⟩
theorem rule_7c6bd195432b_27 (e : Evidence) :
    review check_7c6bd195432b_27 e = .matched ↔ confirmed check_7c6bd195432b_27 e :=
  matched_iff check_7c6bd195432b_27 e
example : tests check_7c6bd195432b_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
