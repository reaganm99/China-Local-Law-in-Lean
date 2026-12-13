import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第十五条（节选）　市、县级人民政府应当在年度财政预算中安排旅游发展专项资金，
在字限定与同案行为核对
-/
def check_7d91180beef9_15 : Rule :=
  ⟨"市、县级人民政府", false, .setting, "年度财政预算中", "安排", "旅游发展专项资金"⟩
theorem rule_7d91180beef9_15 (e : Evidence) :
    review check_7d91180beef9_15 e = .matched ↔ confirmed check_7d91180beef9_15 e :=
  matched_iff check_7d91180beef9_15 e
example : tests check_7d91180beef9_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第五十二条（节选）　常委会法制工作机构可以对法规有关具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_f42f8f9dbd44_52 : Rule :=
  ⟨"常委会法制工作机构", true, .regarding, "法规有关具体问题的询问", "进行", "研究"⟩
theorem rule_f42f8f9dbd44_52 (e : Evidence) :
    review check_f42f8f9dbd44_52 e = .matched ↔ confirmed check_f42f8f9dbd44_52 e :=
  matched_iff check_f42f8f9dbd44_52 e
example : tests check_f42f8f9dbd44_52 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第五十六条（节选）　供水、供电、供气、供热、通信等单位接管物业管理区域内共用设施设备后，应当与最终用户签订服务合同，
与字限定与同案行为核对
-/
def check_25c00395baee_56 : Rule :=
  ⟨"供水、供电、供气、供热、通信等单位接管物业管理区域内共用设施设备后，", false, .withParty, "最终用户", "签订", "服务合同"⟩
theorem rule_25c00395baee_56 (e : Evidence) :
    review check_25c00395baee_56 e = .matched ↔ confirmed check_25c00395baee_56 e :=
  matched_iff check_25c00395baee_56 e
example : tests check_25c00395baee_56 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
