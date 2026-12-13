import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第二十三条（节选）　本市可以与其他设区的市建立区域协同立法工作机制。
与字限定与同案行为核对
-/
def check_b2c79f8cedf7_23 : Rule :=
  ⟨"本市", true, .withParty, "其他设区的市", "建立", "区域协同立法工作机制"⟩
theorem rule_b2c79f8cedf7_23 (e : Evidence) :
    review check_b2c79f8cedf7_23 e = .matched ↔ confirmed check_b2c79f8cedf7_23 e :=
  matched_iff check_b2c79f8cedf7_23 e
example : tests check_b2c79f8cedf7_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第七十六条（节选）　市人民代表大会常务委员会法制工作机构可以对地方性法规有关具体问题的询问予以答复，
对字限定与同案行为核对
-/
def check_b2c79f8cedf7_76 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "地方性法规有关具体问题的询问", "予以", "答复"⟩
theorem rule_b2c79f8cedf7_76 (e : Evidence) :
    review check_b2c79f8cedf7_76 e = .matched ↔ confirmed check_b2c79f8cedf7_76 e :=
  matched_iff check_b2c79f8cedf7_76 e
example : tests check_b2c79f8cedf7_76 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第四十二条（节选）　公共场所、沿街店铺、企事业单位等应当为公众提供避雨场所。
为字限定与同案行为核对
-/
def check_05738ec084b0_42 : Rule :=
  ⟨"公共场所、沿街店铺、企事业单位等", false, .forParty, "公众", "提供", "避雨场所"⟩
theorem rule_05738ec084b0_42 (e : Evidence) :
    review check_05738ec084b0_42 e = .matched ↔ confirmed check_05738ec084b0_42 e :=
  matched_iff check_05738ec084b0_42 e
example : tests check_05738ec084b0_42 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第四十六条（节选）　管道燃气经营企业负责维护、更新责任范围内的燃气设施，燃气用户或者相关责任单位需要改装、迁移或者拆除的，应当向燃气经营企业提出申请，
向字限定与同案行为核对
-/
def check_bffdb70d1a41_46 : Rule :=
  ⟨"管道燃气经营企业负责维护、更新责任范围内的燃气设施，燃气用户或者相关责任单位需要改装、迁移或者拆除的，", false, .toward, "燃气经营企业", "提出", "申请"⟩
theorem rule_bffdb70d1a41_46 (e : Evidence) :
    review check_bffdb70d1a41_46 e = .matched ↔ confirmed check_bffdb70d1a41_46 e :=
  matched_iff check_bffdb70d1a41_46 e
example : tests check_bffdb70d1a41_46 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第二十一条（节选）　对于居住地或者山林权属地在端砚石资源保护区内，因端砚石资源保护致使生产生活受到影响的村（居）民，所在地县级人民政府应当对村（居）民的生产生活给予适当的政策或资金扶持。
对字限定与同案行为核对
-/
def check_a743344a668c_21 : Rule :=
  ⟨"对于居住地或者山林权属地在端砚石资源保护区内，因端砚石资源保护致使生产生活受到影响的村（居）民，所在地县级人民政府", false, .regarding, "村（居）民的生产生活", "给予", "适当的政策或资金扶持"⟩
theorem rule_a743344a668c_21 (e : Evidence) :
    review check_a743344a668c_21 e = .matched ↔ confirmed check_a743344a668c_21 e :=
  matched_iff check_a743344a668c_21 e
example : tests check_a743344a668c_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
