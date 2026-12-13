import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第四十一条（节选）　市、县（区）人民政府应当与人民法院建立健全常态化企业破产府院联动机制，
与字限定与同案行为核对
-/
def check_0a599f01b7f1_41 : Rule :=
  ⟨"市、县（区）人民政府", false, .withParty, "人民法院", "建立", "健全常态化企业破产府院联动机制"⟩
theorem rule_0a599f01b7f1_41 (e : Evidence) :
    review check_0a599f01b7f1_41 e = .matched ↔ confirmed check_0a599f01b7f1_41 e :=
  matched_iff check_0a599f01b7f1_41 e
example : tests check_0a599f01b7f1_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第四十四条（节选）　市、县（区）人民政府及其有关部门应当与同级监察机关、检察机关建立协作机制，
与字限定与同案行为核对
-/
def check_0a599f01b7f1_44 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", false, .withParty, "同级监察机关、检察机关", "建立", "协作机制"⟩
theorem rule_0a599f01b7f1_44 (e : Evidence) :
    review check_0a599f01b7f1_44 e = .matched ↔ confirmed check_0a599f01b7f1_44 e :=
  matched_iff check_0a599f01b7f1_44 e
example : tests check_0a599f01b7f1_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第三十三条（节选）　提请常务委员会会议第一次审议的地方性法规案，应当在常务委员会会议举行的一个月前提交常务委员会，
在字限定与同案行为核对
-/
def check_fa0e2ee84748_33 : Rule :=
  ⟨"提请常务委员会会议第一次审议的地方性法规案，", false, .setting, "常务委员会会议举行的一个月前", "提交", "常务委员会"⟩
theorem rule_fa0e2ee84748_33 (e : Evidence) :
    review check_fa0e2ee84748_33 e = .matched ↔ confirmed check_fa0e2ee84748_33 e :=
  matched_iff check_fa0e2ee84748_33 e
example : tests check_fa0e2ee84748_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第四十五条（节选）　在镇（乡）、村庄规划区内，使用宅基地进行农村村民住宅建设的，村民应当向镇（乡）人民政府提出申请，
向字限定与同案行为核对
-/
def check_9565b474d907_45 : Rule :=
  ⟨"在镇（乡）、村庄规划区内，使用宅基地进行农村村民住宅建设的，村民", false, .toward, "镇（乡）人民政府", "提出", "申请"⟩
theorem rule_9565b474d907_45 (e : Evidence) :
    review check_9565b474d907_45 e = .matched ↔ confirmed check_9565b474d907_45 e :=
  matched_iff check_9565b474d907_45 e
example : tests check_9565b474d907_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第三十四条（节选）　街道办事处、镇（乡）人民政府，应当在街巷、居住区选择适当地点组织设置公共信息栏，
在字限定与同案行为核对
-/
def check_8a8b041c14cb_34 : Rule :=
  ⟨"街道办事处、镇（乡）人民政府，", false, .setting, "街巷、居住区选择适当地点", "组织", "设置公共信息栏"⟩
theorem rule_8a8b041c14cb_34 (e : Evidence) :
    review check_8a8b041c14cb_34 e = .matched ↔ confirmed check_8a8b041c14cb_34 e :=
  matched_iff check_8a8b041c14cb_34 e
example : tests check_8a8b041c14cb_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
