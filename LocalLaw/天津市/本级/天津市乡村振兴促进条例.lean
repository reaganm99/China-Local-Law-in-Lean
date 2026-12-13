import Std

/- 《天津市乡村振兴促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-09-27，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
-/

namespace LocalLaw.«天津市».«天津市乡村振兴促进条例»

/- 原文
第三十八条　市和区人民政府应当统筹城乡环境治理。禁止违法将污染环境、破坏生态的产业、企业向农村转移。禁止违法将城镇垃圾、工业固体废物、未经达标处理的城镇污水等向农业农村转移。禁止向农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥以及可能造成土壤污染的清淤底泥、尾矿、矿渣等；禁止将有毒有害废物用作肥料或者用于造田和土地复垦。
-/

/- 向农用地排放超标污水、污泥的禁止规定。向农用地排放的污水或者污泥，重金属或其他有毒有害物质含量超标即触发该项禁止 -/
inductive DischargeMaterial where
  | wastewater | sludge | other
  deriving DecidableEq

def article38DischargeForbidden (ontoAgriculturalLand : Bool)
    (material : DischargeMaterial) (heavyMetalExcess toxicExcess : Bool) : Prop :=
  ontoAgriculturalLand = true ∧
    (material = .wastewater ∨ material = .sludge) ∧
    (heavyMetalExcess = true ∨ toxicExcess = true)

theorem sludgeDischargeForbiddenOnEitherExcess (heavyMetalExcess toxicExcess : Bool)
    (excess : heavyMetalExcess = true ∨ toxicExcess = true) :
    article38DischargeForbidden true .sludge heavyMetalExcess toxicExcess :=
  ⟨rfl, Or.inr rfl, excess⟩

example : article38DischargeForbidden true .wastewater false true := by
  unfold article38DischargeForbidden
  decide

example : ¬ article38DischargeForbidden false .sludge true true := by
  unfold article38DischargeForbidden
  decide

example : ¬ article38DischargeForbidden true .sludge false false := by
  unfold article38DischargeForbidden
  decide

end LocalLaw.«天津市».«天津市乡村振兴促进条例»


/- 《天津市乡村振兴促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-09-27，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
-/

namespace LocalLaw.«天津市».«本级».«天津市乡村振兴促进条例».Extra26

/- 原文
第二十六条　支持引进国内外现代农业领域科技顶尖人才、专家，鼓励涉农科研院所、涉农企业引进育种、农药、肥料、兽药、兽用生物制品及疫苗等方面专业人才。
-/

/- 现代农业高端专家及专业人才鼓励政策。支持引进现代农业专家，鼓励涉农科研院所企业引进专业人才 -/
def ruralAgriculturalTalentRecruitment (modernAgriculturalTalent topExpert professionalSpecialist agricultureResearchOrBusiness : Bool) : Bool :=
  modernAgriculturalTalent && (topExpert || (professionalSpecialist && agricultureResearchOrBusiness))

theorem ruralAgriculturalTalentRecruitmentBoundary :
    ruralAgriculturalTalentRecruitment true true true true = true ∧ ruralAgriculturalTalentRecruitment false true true true = false := by decide

example : ruralAgriculturalTalentRecruitment true true true true = true := by decide
example : ruralAgriculturalTalentRecruitment false true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市乡村振兴促进条例».Extra26
