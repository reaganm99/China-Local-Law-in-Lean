import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第六十一条（节选）　市人民代表大会常务委员会工作机构可以对有关地方性法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_644c50a64345_61 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_644c50a64345_61 (e : Evidence) :
    review check_644c50a64345_61 e = .matched ↔ confirmed check_644c50a64345_61 e :=
  matched_iff check_644c50a64345_61 e
example : tests check_644c50a64345_61 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当将本级文化和旅游部门纳入国土空间规划协调决策机制成员单位，
将字限定与同案行为核对
-/
def check_5ff8c5397f83_21 : Rule :=
  ⟨"市、县（市、区）人民政府", false, .object, "本级文化和旅游部门", "纳入", "国土空间规划协调决策机制成员单位"⟩
theorem rule_5ff8c5397f83_21 (e : Evidence) :
    review check_5ff8c5397f83_21 e = .matched ↔ confirmed check_5ff8c5397f83_21 e :=
  matched_iff check_5ff8c5397f83_21 e
example : tests check_5ff8c5397f83_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第四十三条（节选）　物业管理委员会应当在物业服务区域内显著位置公示成员名单。
在字限定与同案行为核对
-/
def check_979647aa11db_43 : Rule :=
  ⟨"物业管理委员会", false, .setting, "物业服务区域内显著位置", "公示", "成员名单"⟩
theorem rule_979647aa11db_43 (e : Evidence) :
    review check_979647aa11db_43 e = .matched ↔ confirmed check_979647aa11db_43 e :=
  matched_iff check_979647aa11db_43 e
example : tests check_979647aa11db_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
