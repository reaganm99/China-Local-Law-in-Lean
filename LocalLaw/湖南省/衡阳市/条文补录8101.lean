import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第五十二条（节选）　市人民代表大会常务委员会法制工作委员会可以对地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_1085f4ddfce7_52 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_1085f4ddfce7_52 (e : Evidence) :
    review check_1085f4ddfce7_52 e = .matched ↔ confirmed check_1085f4ddfce7_52 e :=
  matched_iff check_1085f4ddfce7_52 e
example : tests check_1085f4ddfce7_52 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第十条（节选）　市、县（市、区）人民政府住房和城乡建设、文化文物等部门应当对本行政区域内历史文化街区、历史建筑、历史文化名镇、历史文化名村、传统村落、文物、非物质文化遗产、古树名木等方面的潜在资源进行普查，
对字限定与同案行为核对
-/
def check_691de0cbc7a1_10 : Rule :=
  ⟨"市、县（市、区）人民政府住房和城乡建设、文化文物等部门", false, .regarding, "本行政区域内历史文化街区、历史建筑、历史文化名镇、历史文化名村、传统村落、文物、非物质文化遗产、古树名木等方面的潜在资源", "进行", "普查"⟩
theorem rule_691de0cbc7a1_10 (e : Evidence) :
    review check_691de0cbc7a1_10 e = .matched ↔ confirmed check_691de0cbc7a1_10 e :=
  matched_iff check_691de0cbc7a1_10 e
example : tests check_691de0cbc7a1_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
