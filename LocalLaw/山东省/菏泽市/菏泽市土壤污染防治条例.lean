import Std

/- 《菏泽市土壤污染防治条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市土壤污染防治条例»

/- 原文
第十七条　禁止向耕地、林地、草地等农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等。
-/

/- 受限制物料向农用地排放。向农用地排放的物料属于条文所列超标污水污泥或可能造成土壤污染的物料时，适用禁止规定。 -/
def dischargeProhibited (agriculturalLand excessWastewaterOrSludge otherPollutingMaterial : Bool) : Bool :=
  agriculturalLand && (excessWastewaterOrSludge || otherPollutingMaterial)

theorem excessDischargeOnAgriculturalLandIsProhibited (otherPollutingMaterial : Bool) : dischargeProhibited true true otherPollutingMaterial = true := by
  rfl

example : dischargeProhibited true false true = true := by decide
example : dischargeProhibited true false false = false := by decide

/- 原文
第十九条　生态环境主管部门应当按照国务院生态环境主管部门的规定，根据有毒有害物质排放情况，制定土壤污染重点监管单位名录，向社会公示并适时更新，同时应当定期对土壤污染重点监管单位周边土壤、地下水进行监测。
-/

/- 土壤污染重点监管单位名录管理。生态环境主管部门制定重点监管单位名录后，须向社会公示并在适当时机更新。 -/
def supervisionListProcedure (compiled published updateDue updated : Bool) : Bool :=
  compiled && published && (!updateDue || updated)

theorem supervisionListNeedsPublication (compiled updateDue updated : Bool) : supervisionListProcedure compiled false updateDue updated = false := by
  simp [supervisionListProcedure]

example : supervisionListProcedure true true false false = true := by decide
example : supervisionListProcedure true true true false = false := by decide

end LocalLaw.«山东省».«菏泽市».«菏泽市土壤污染防治条例»
