import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第十二条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_11d725c005da_12 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "其他设区的市", "建立", "区域协同立法工作机制"⟩
theorem rule_11d725c005da_12 (e : Evidence) :
    review check_11d725c005da_12 e = .matched ↔ confirmed check_11d725c005da_12 e :=
  matched_iff check_11d725c005da_12 e
example : tests check_11d725c005da_12 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第八十八条（节选）　常务委员会法制工作机构可以对地方性法规中有关具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_11d725c005da_88 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "地方性法规中有关具体问题的询问", "进行", "研究"⟩
theorem rule_11d725c005da_88 (e : Evidence) :
    review check_11d725c005da_88 e = .matched ↔ confirmed check_11d725c005da_88 e :=
  matched_iff check_11d725c005da_88 e
example : tests check_11d725c005da_88 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第十二条（节选）　国家机关、企业事业单位、社会团体和其他组织应当将大庆精神（铁人精神）教育作为群众入党、青年入团、少年入队、员工入职的学习内容，
将字限定与同案行为核对
-/
def check_7db97db6278d_12 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和其他组织", false, .object, "大庆精神（铁人精神）教育", "作为", "群众入党、青年入团、少年入队、员工入职的学习内容"⟩
theorem rule_7db97db6278d_12 (e : Evidence) :
    review check_7db97db6278d_12 e = .matched ↔ confirmed check_7db97db6278d_12 e :=
  matched_iff check_7db97db6278d_12 e
example : tests check_7db97db6278d_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第四十条（节选）　业主委员会应当与业主大会依法选聘的物业服务人订立书面物业服务合同。
与字限定与同案行为核对
-/
def check_cbae8a51b995_40 : Rule :=
  ⟨"业主委员会", false, .withParty, "业主大会依法选聘的物业服务人", "订立", "书面物业服务合同"⟩
theorem rule_cbae8a51b995_40 (e : Evidence) :
    review check_cbae8a51b995_40 e = .matched ↔ confirmed check_cbae8a51b995_40 e :=
  matched_iff check_cbae8a51b995_40 e
example : tests check_cbae8a51b995_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
