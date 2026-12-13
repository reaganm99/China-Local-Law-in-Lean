import Std

/- 《广州市绣花式城市治理规定》
广州市人民代表大会常务委员会 · 索引公布日 2024-10-12，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
-/

namespace LocalLaw.«广东省».«广州市».«广州市绣花式城市治理规定»

/- 原文
第一条　为了践行“人民城市人民建，人民城市为人民”理念，压实城市治理责任，提高城市治理水平，进一步提升人民群众的获得感、幸福感、安全感，根据有关法律法规，结合本市实际，制定本规定。
-/

/- 绣花式城市治理规定的立法目的。列举人民城市理念、治理责任、治理水平和群众感受方面的明确立法目的。 -/
inductive PolicyObjective where
  | peopleCenteredCity | accountability | governanceQuality | senseOfGain | happiness | senseOfSecurity | retailLicensing

def isStatedPurpose : PolicyObjective → Bool
  | .peopleCenteredCity | .accountability | .governanceQuality | .senseOfGain | .happiness | .senseOfSecurity => true
  | .retailLicensing => false

theorem statedPurposeBoundary :
    isStatedPurpose .peopleCenteredCity = true ∧ isStatedPurpose .retailLicensing = false := by decide

example : isStatedPurpose .accountability = true := by decide
example : isStatedPurpose .retailLicensing = false := by decide

end LocalLaw.«广东省».«广州市».«广州市绣花式城市治理规定»
