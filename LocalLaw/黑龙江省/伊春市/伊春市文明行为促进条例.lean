import Std

/- 《伊春市文明行为促进条例》
伊春市人民代表大会常务委员会 · 索引公布日 2021-08-23，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
-/

namespace LocalLaw.«黑龙江省».«伊春市».«伊春市文明行为促进条例»

/- 原文
第三十条　违反本条例规定的不文明行为，依法应当给予行政处罚的，依照《中华人民共和国治安管理处罚法》《中华人民共和国道路交通安全法》《中华人民共和国环境噪声污染防治法》《黑龙江省城市市容和环境卫生管理条例》《伊春市城市综合管理条例》等相关法律、法规规定，由有关行政执法机关给予相应的行政处罚。
-/

/- 行政处罚的衔接条件。对违反本条例的不文明行为，依法应予处罚时，由有关行政执法机关依相关规定给予相应处罚 -/
def conformingCivilConductPenalty
    (violatesOrdinance punishableByLaw competentAuthority matchesApplicableRule : Bool) : Bool :=
  violatesOrdinance && punishableByLaw && competentAuthority && matchesApplicableRule

theorem penalty_requires_applicable_law_and_authority
    (punishableByLaw competentAuthority matchesApplicableRule : Bool) :
    conformingCivilConductPenalty true punishableByLaw competentAuthority matchesApplicableRule = true
      ↔ punishableByLaw = true ∧ competentAuthority = true ∧ matchesApplicableRule = true := by
  simp [conformingCivilConductPenalty, Bool.and_eq_true, and_assoc]

example : conformingCivilConductPenalty true true true true = true := by decide
example : conformingCivilConductPenalty true false true true = false := by decide
example : conformingCivilConductPenalty true true false true = false := by decide

end LocalLaw.«黑龙江省».«伊春市».«伊春市文明行为促进条例»
