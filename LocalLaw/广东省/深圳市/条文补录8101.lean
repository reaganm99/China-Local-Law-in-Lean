import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第二十二条（节选）　需要义工服务的个人或者单位，可以向义工服务组织提出服务申请。
向字限定与同案行为核对
-/
def check_859ead5dff3e_22 : Rule :=
  ⟨"需要义工服务的个人或者单位，", true, .toward, "义工服务组织", "提出", "服务申请"⟩
theorem rule_859ead5dff3e_22 (e : Evidence) :
    review check_859ead5dff3e_22 e = .matched ↔ confirmed check_859ead5dff3e_22 e :=
  matched_iff check_859ead5dff3e_22 e
example : tests check_859ead5dff3e_22 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第十八条（节选）　修正案应当对所提议盼事项、理由作出详细说明；
对字限定与同案行为核对
-/
def check_4900fe93bf39_18 : Rule :=
  ⟨"修正案", false, .regarding, "所提议盼事项、理由", "作出", "详细说明"⟩
theorem rule_4900fe93bf39_18 (e : Evidence) :
    review check_4900fe93bf39_18 e = .matched ↔ confirmed check_4900fe93bf39_18 e :=
  matched_iff check_4900fe93bf39_18 e
example : tests check_4900fe93bf39_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第四十九条（节选）　主管部门应当对保障性住房使用情况进行监督检查，
对字限定与同案行为核对
-/
def check_7257f4aa1490_49 : Rule :=
  ⟨"主管部门", false, .regarding, "保障性住房使用情况", "进行", "监督检查"⟩
theorem rule_7257f4aa1490_49 (e : Evidence) :
    review check_7257f4aa1490_49 e = .matched ↔ confirmed check_7257f4aa1490_49 e :=
  matched_iff check_7257f4aa1490_49 e
example : tests check_7257f4aa1490_49 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第三十二条（节选）　经营者应当对公用设施进行定期检修保养和更新改造，
对字限定与同案行为核对
-/
def check_0549520b35d8_32 : Rule :=
  ⟨"经营者", false, .regarding, "公用设施", "进行", "定期检修保养和更新改造"⟩
theorem rule_0549520b35d8_32 (e : Evidence) :
    review check_0549520b35d8_32 e = .matched ↔ confirmed check_0549520b35d8_32 e :=
  matched_iff check_0549520b35d8_32 e
example : tests check_0549520b35d8_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第二十四条（节选）　主席团常务主席可以在必要时召开各代表团团长会议，
在字限定与同案行为核对
-/
def check_eed50226ea34_24 : Rule :=
  ⟨"主席团常务主席", true, .setting, "必要时", "召开", "各代表团团长会议"⟩
theorem rule_eed50226ea34_24 (e : Evidence) :
    review check_eed50226ea34_24 e = .matched ↔ confirmed check_eed50226ea34_24 e :=
  matched_iff check_eed50226ea34_24 e
example : tests check_eed50226ea34_24 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第三条（节选）　市、区政府应当对有突出贡献的人民调解委员会和人民调解员给予表彰和奖励。
对字限定与同案行为核对
-/
def check_121760d8b423_3 : Rule :=
  ⟨"市、区政府", false, .regarding, "有突出贡献的人民调解委员会和人民调解员", "给予", "表彰和奖励"⟩
theorem rule_121760d8b423_3 (e : Evidence) :
    review check_121760d8b423_3 e = .matched ↔ confirmed check_121760d8b423_3 e :=
  matched_iff check_121760d8b423_3 e
example : tests check_121760d8b423_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第二十七条（节选）　区主管部门、街道办事处应当与从事生活垃圾运输的单位签订运输经营协议，
与字限定与同案行为核对
-/
def check_c9757f2a337c_27 : Rule :=
  ⟨"区主管部门、街道办事处", false, .withParty, "从事生活垃圾运输的单位", "签订", "运输经营协议"⟩
theorem rule_c9757f2a337c_27 (e : Evidence) :
    review check_c9757f2a337c_27 e = .matched ↔ confirmed check_c9757f2a337c_27 e :=
  matched_iff check_c9757f2a337c_27 e
example : tests check_c9757f2a337c_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
