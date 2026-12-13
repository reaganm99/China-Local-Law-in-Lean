import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第二十五条（节选）　市人民代表大会各专门委员会可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_f406f8e72cc4_25 : Rule :=
  ⟨"市人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_f406f8e72cc4_25 (e : Evidence) :
    review check_f406f8e72cc4_25 e = .matched ↔ confirmed check_f406f8e72cc4_25 e :=
  matched_iff check_f406f8e72cc4_25 e
example : tests check_f406f8e72cc4_25 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第六十二条（节选）　市人民代表大会常务委员会法制工作委员会可以对市的地方性法规有关具体问题的询问进行研究后予以答复，
对字限定与同案行为核对
-/
def check_f406f8e72cc4_62 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "市的地方性法规有关具体问题的询问", "进行", "研究后予以答复"⟩
theorem rule_f406f8e72cc4_62 (e : Evidence) :
    review check_f406f8e72cc4_62 e = .matched ↔ confirmed check_f406f8e72cc4_62 e :=
  matched_iff check_f406f8e72cc4_62 e
example : tests check_f406f8e72cc4_62 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第十条（节选）　风景区内建(构)筑物或者设施的选址、布局和高度、体量、造型、风格、色调等,应当与周围景观和环境相协调。
与字限定与同案行为核对
-/
def check_c9b5e131215f_10 : Rule :=
  ⟨"风景区内建(构)筑物或者设施的选址、布局和高度、体量、造型、风格、色调等,", false, .withParty, "周围景观和环境", "相协调", ""⟩
theorem rule_c9b5e131215f_10 (e : Evidence) :
    review check_c9b5e131215f_10 e = .matched ↔ confirmed check_c9b5e131215f_10 e :=
  matched_iff check_c9b5e131215f_10 e
example : tests check_c9b5e131215f_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第三十二条（节选）　业主大会筹备组开展筹备工作前和业主委员会成立、换届时，街道办事处、乡（镇）人民政府应当对筹备组成员和业主委员会委员、候补委员等进行相关业务指导，
对字限定与同案行为核对
-/
def check_74c4a0b62f43_32 : Rule :=
  ⟨"业主大会筹备组开展筹备工作前和业主委员会成立、换届时，街道办事处、乡（镇）人民政府", false, .regarding, "筹备组成员和业主委员会委员、候补委员等", "进行", "相关业务指导"⟩
theorem rule_74c4a0b62f43_32 (e : Evidence) :
    review check_74c4a0b62f43_32 e = .matched ↔ confirmed check_74c4a0b62f43_32 e :=
  matched_iff check_74c4a0b62f43_32 e
example : tests check_74c4a0b62f43_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第四十九条（节选）　市、县（区）物业管理行政主管部门应当对物业服务企业、物业项目经理和物业企业其他管理人员实行信用评价管理，
对字限定与同案行为核对
-/
def check_74c4a0b62f43_49 : Rule :=
  ⟨"市、县（区）物业管理行政主管部门", false, .regarding, "物业服务企业、物业项目经理和物业企业其他管理人员", "实行", "信用评价管理"⟩
theorem rule_74c4a0b62f43_49 (e : Evidence) :
    review check_74c4a0b62f43_49 e = .matched ↔ confirmed check_74c4a0b62f43_49 e :=
  matched_iff check_74c4a0b62f43_49 e
example : tests check_74c4a0b62f43_49 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
