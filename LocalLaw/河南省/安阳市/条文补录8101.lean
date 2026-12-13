import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第十三条（节选）　市、县人民政府及其有关部门应当与毗邻的同级人民政府及其有关部门和海河水利委员会及其所属管理机构建立健全卫河流域水生态保护、防洪减灾等监测网络体系和信息共享系统，
与字限定与同案行为核对
-/
def check_47cf90c40795_13 : Rule :=
  ⟨"市、县人民政府及其有关部门", false, .withParty, "毗邻的同级人民政府及其有关部门和海河水利委员会及其所属管理机构", "建立", "健全卫河流域水生态保护、防洪减灾等监测网络体系和信息共享系统"⟩
theorem rule_47cf90c40795_13 (e : Evidence) :
    review check_47cf90c40795_13 e = .matched ↔ confirmed check_47cf90c40795_13 e :=
  matched_iff check_47cf90c40795_13 e
example : tests check_47cf90c40795_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第十七条（节选）　市、县人民代表大会常务委员会应当与焦作市、新乡市、鹤壁市、濮阳市同级人民代表大会常务委员会建立监督协作机制，
与字限定与同案行为核对
-/
def check_47cf90c40795_17 : Rule :=
  ⟨"市、县人民代表大会常务委员会", false, .withParty, "焦作市、新乡市、鹤壁市、濮阳市同级人民代表大会常务委员会", "建立", "监督协作机制"⟩
theorem rule_47cf90c40795_17 (e : Evidence) :
    review check_47cf90c40795_17 e = .matched ↔ confirmed check_47cf90c40795_17 e :=
  matched_iff check_47cf90c40795_17 e
example : tests check_47cf90c40795_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
