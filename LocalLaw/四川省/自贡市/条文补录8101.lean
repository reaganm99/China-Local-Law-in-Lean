import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第二十五条（节选）　地名文化遗产的保护责任人应当对具有重要历史文化价值、体现自贡历史文脉的地名进行普查，
对字限定与同案行为核对
-/
def check_336cf44b95eb_25 : Rule :=
  ⟨"地名文化遗产的保护责任人", false, .regarding, "具有重要历史文化价值、体现自贡历史文脉的地名", "进行", "普查"⟩
theorem rule_336cf44b95eb_25 (e : Evidence) :
    review check_336cf44b95eb_25 e = .matched ↔ confirmed check_336cf44b95eb_25 e :=
  matched_iff check_336cf44b95eb_25 e
example : tests check_336cf44b95eb_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第四十五条（节选）　施工现场应当对强光作业和照明灯具采取遮挡措施，
对字限定与同案行为核对
-/
def check_873902405857_45 : Rule :=
  ⟨"施工现场", false, .regarding, "强光作业和照明灯具", "采取", "遮挡措施"⟩
theorem rule_873902405857_45 (e : Evidence) :
    review check_873902405857_45 e = .matched ↔ confirmed check_873902405857_45 e :=
  matched_iff check_873902405857_45 e
example : tests check_873902405857_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第十二条（节选）　新建物业服务区域内配建的会所、幼儿园、车位车库、架空层、环卫设施、邮件（快件）接收等配套设施，应当在房屋销售合同中载明投资主体、权利归属。
在字限定与同案行为核对
-/
def check_7e556fc8ed1b_12 : Rule :=
  ⟨"新建物业服务区域内配建的会所、幼儿园、车位车库、架空层、环卫设施、邮件（快件）接收等配套设施，", false, .setting, "房屋销售合同中", "载明", "投资主体、权利归属"⟩
theorem rule_7e556fc8ed1b_12 (e : Evidence) :
    review check_7e556fc8ed1b_12 e = .matched ↔ confirmed check_7e556fc8ed1b_12 e :=
  matched_iff check_7e556fc8ed1b_12 e
example : tests check_7e556fc8ed1b_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
