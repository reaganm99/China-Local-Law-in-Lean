import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第七条（节选）　市、县人民政府及其有关部门、新闻媒体应当及时、准确宣传优化营商环境的法律、法规和政策措施以及经验成果，
履行双限定核对
-/
def check_0935029951d5_7 : Rule :=
  ⟨"市、县人民政府及其有关部门、新闻媒体应当", "宣传优化营商环境的法律、法规和政策措施以及经验成果", .timely, (some .accurate)⟩
theorem rule_0935029951d5_7 (e : Evidence) :
    review check_0935029951d5_7 e = .met ↔ fulfilled check_0935029951d5_7 e :=
  met_iff check_0935029951d5_7 e
example : tests check_0935029951d5_7 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第三十一条（节选）　气象主管机构所属气象台站应当无偿为单位和个人提供保险理赔所需的气象灾害证明材料。
履行方式限定核对
-/
def check_7edc535ebdf6_31 : Rule :=
  ⟨"气象主管机构所属气象台站应当", "为单位和个人提供保险理赔所需的气象灾害证明材料", .free, none⟩
theorem rule_7edc535ebdf6_31 (e : Evidence) :
    review check_7edc535ebdf6_31 e = .met ↔ fulfilled check_7edc535ebdf6_31 e :=
  met_iff check_7edc535ebdf6_31 e
example : tests check_7edc535ebdf6_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
