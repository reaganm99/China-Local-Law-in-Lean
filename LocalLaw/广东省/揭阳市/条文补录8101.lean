import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第七十九条（节选）　市人民代表大会常务委员会法制工作机构可以对有关具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_7c8889f3aa24_79 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "有关具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_7c8889f3aa24_79 (e : Evidence) :
    review check_7c8889f3aa24_79 e = .matched ↔ confirmed check_7c8889f3aa24_79 e :=
  matched_iff check_7c8889f3aa24_79 e
example : tests check_7c8889f3aa24_79 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《揭阳市练江流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ab63d43c343b
原文节选
第五条（节选）　市人民政府应当与汕头市人民政府协同开展练江流域生态保护，
与字限定与同案行为核对
-/
def check_7b6eb2075263_5 : Rule :=
  ⟨"市人民政府", false, .withParty, "汕头市人民政府协同", "开展", "练江流域生态保护"⟩
theorem rule_7b6eb2075263_5 (e : Evidence) :
    review check_7b6eb2075263_5 e = .matched ↔ confirmed check_7b6eb2075263_5 e :=
  matched_iff check_7b6eb2075263_5 e
example : tests check_7b6eb2075263_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第四十条（节选）　乡镇人民政府、街道办事处、村（居）民委员会等应当对相关部门日常监管巡查工作予以协助。
对字限定与同案行为核对
-/
def check_ff3fc6fe5f77_40 : Rule :=
  ⟨"乡镇人民政府、街道办事处、村（居）民委员会等", false, .regarding, "相关部门日常监管巡查工作", "予以", "协助"⟩
theorem rule_ff3fc6fe5f77_40 (e : Evidence) :
    review check_ff3fc6fe5f77_40 e = .matched ↔ confirmed check_ff3fc6fe5f77_40 e :=
  matched_iff check_ff3fc6fe5f77_40 e
example : tests check_ff3fc6fe5f77_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
