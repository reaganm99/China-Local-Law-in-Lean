import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第四十一条（节选）　本市应当与成都市、眉山市、资阳市建立大气污染防治专项信息平台，
与字限定与同案行为核对
-/
def check_2f28138581ab_41 : Rule :=
  ⟨"本市", false, .withParty, "成都市、眉山市、资阳市", "建立", "大气污染防治专项信息平台"⟩
theorem rule_2f28138581ab_41 (e : Evidence) :
    review check_2f28138581ab_41 e = .matched ↔ confirmed check_2f28138581ab_41 e :=
  matched_iff check_2f28138581ab_41 e
example : tests check_2f28138581ab_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第二十三条（节选）　住房城乡建设、城市管理、交通运输、水利等相关部门应当将海绵城市建设内容纳入建设工程质量监督范围，
将字限定与同案行为核对
-/
def check_6807aac419f3_23 : Rule :=
  ⟨"住房城乡建设、城市管理、交通运输、水利等相关部门", false, .object, "海绵城市建设内容", "纳入", "建设工程质量监督范围"⟩
theorem rule_6807aac419f3_23 (e : Evidence) :
    review check_6807aac419f3_23 e = .matched ↔ confirmed check_6807aac419f3_23 e :=
  matched_iff check_6807aac419f3_23 e
example : tests check_6807aac419f3_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
