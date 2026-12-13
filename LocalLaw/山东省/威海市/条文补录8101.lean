import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第七十六条（节选）　市人民代表大会常务委员会法制工作委员会可以对地方性法规的有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_8dabf71afec6_76 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "地方性法规的有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_8dabf71afec6_76 (e : Evidence) :
    review check_8dabf71afec6_76 e = .matched ↔ confirmed check_8dabf71afec6_76 e :=
  matched_iff check_8dabf71afec6_76 e
example : tests check_8dabf71afec6_76 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第三十二条（节选）　船舶检验机构应当对申请检验的休闲船舶进行检验，
对字限定与同案行为核对
-/
def check_8fc48d1f0467_32 : Rule :=
  ⟨"船舶检验机构", false, .regarding, "申请检验的休闲船舶", "进行", "检验"⟩
theorem rule_8fc48d1f0467_32 (e : Evidence) :
    review check_8fc48d1f0467_32 e = .matched ↔ confirmed check_8fc48d1f0467_32 e :=
  matched_iff check_8fc48d1f0467_32 e
example : tests check_8fc48d1f0467_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第二十四条（节选）　区、县级市人民政府应当在饮用水水源保护区范围内设立水源保护协管员队伍，
在字限定与同案行为核对
-/
def check_ccbaa8488601_24 : Rule :=
  ⟨"区、县级市人民政府", false, .setting, "饮用水水源保护区范围内", "设立", "水源保护协管员队伍"⟩
theorem rule_ccbaa8488601_24 (e : Evidence) :
    review check_ccbaa8488601_24 e = .matched ↔ confirmed check_ccbaa8488601_24 e :=
  matched_iff check_ccbaa8488601_24 e
example : tests check_ccbaa8488601_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
