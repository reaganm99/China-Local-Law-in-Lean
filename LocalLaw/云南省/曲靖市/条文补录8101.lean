import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《曲靖市严重精神障碍患者救助保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
原文节选
第十条（节选）　残联应当为符合困难残疾人生活补贴和重度残疾人护理补贴制度条件的严重精神障碍患者办理残疾人证。
为字限定与同案行为核对
-/
def check_4941c8b91a10_10 : Rule :=
  ⟨"残联", false, .forParty, "符合困难残疾人生活补贴和重度残疾人护理补贴制度条件的严重精神障碍患者", "办理", "残疾人证"⟩
theorem rule_4941c8b91a10_10 (e : Evidence) :
    review check_4941c8b91a10_10 e = .matched ↔ confirmed check_4941c8b91a10_10 e :=
  matched_iff check_4941c8b91a10_10 e
example : tests check_4941c8b91a10_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第三十七条（节选）　提请市人大常委会会议审议的地方性法规案，应当在市人大常委会会议举行的30日前提交市人大常委会，
在字限定与同案行为核对
-/
def check_79d7e9ae22cb_37 : Rule :=
  ⟨"提请市人大常委会会议审议的地方性法规案，", false, .setting, "市人大常委会会议举行的30日前", "提交", "市人大常委会"⟩
theorem rule_79d7e9ae22cb_37 (e : Evidence) :
    review check_79d7e9ae22cb_37 e = .matched ↔ confirmed check_79d7e9ae22cb_37 e :=
  matched_iff check_79d7e9ae22cb_37 e
example : tests check_79d7e9ae22cb_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第十七条（节选）　当事人可以向人民调解组织申请调解，
向字限定与同案行为核对
-/
def check_4a84919ae7a7_17 : Rule :=
  ⟨"当事人", true, .toward, "人民调解组织", "申请", "调解"⟩
theorem rule_4a84919ae7a7_17 (e : Evidence) :
    review check_4a84919ae7a7_17 e = .matched ↔ confirmed check_4a84919ae7a7_17 e :=
  matched_iff check_4a84919ae7a7_17 e
example : tests check_4a84919ae7a7_17 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第二十七条（节选）　施工现场应当对强光作业和照明灯具采取遮挡措施，
对字限定与同案行为核对
-/
def check_cb872867fa85_27 : Rule :=
  ⟨"施工现场", false, .regarding, "强光作业和照明灯具", "采取", "遮挡措施"⟩
theorem rule_cb872867fa85_27 (e : Evidence) :
    review check_cb872867fa85_27 e = .matched ↔ confirmed check_cb872867fa85_27 e :=
  matched_iff check_cb872867fa85_27 e
example : tests check_cb872867fa85_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
