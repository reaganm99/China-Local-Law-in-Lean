import Std

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
镇江市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市金山焦山北固山南山风景名胜区保护条例»

/- 原文
第十五条　在三山南山风景区内从事本条例第十条、第十四条禁止范围以外的建设活动，应当经三山南山风景区管理机构审核后，依照有关法律、法规的规定办理审批手续。
-/

/- 三山南山风景区内的建设活动。两条禁止范围之外的区内建设须先经管理机构审核，再依法办理审批手续。 -/
def constructionReviewProcedure
    (insideScenicArea isConstruction prohibitedByArt10 prohibitedByArt14 : Bool) : Bool :=
  insideScenicArea && isConstruction && !prohibitedByArt10 && !prohibitedByArt14

theorem construction_requires_review_then_approval :
    constructionReviewProcedure true true false false = true := by decide

example : constructionReviewProcedure true true true false = false := by decide
example : constructionReviewProcedure true true false true = false := by decide
example : constructionReviewProcedure false true false false = false := by decide

/- 原文
第十六条　在三山南山风景区内进行下列活动，应当经三山南山风景区管理机构审核后，依照有关法律、法规的规定办理审批手续：
（一）改变水资源、水环境自然状态的活动；
（二）新增摩崖石刻、碑碣、雕塑等；
（三）设置户外广告；
（四）举办大型或者营业性的游乐、演出、会展等活动；
（五）开展水上训练、竞赛等活动；
（六）其他影响生态和景观的活动。
-/

/- 三山南山风景区内的列举活动。区内列举活动须先经管理机构审核，再依法办理审批手续。 -/
inductive Activity16 where
  | changesNaturalWaterState
  | addsCarvingMonumentOrSculpture
  | outdoorAdvertisement
  | event (large commercial : Bool)
  | waterTrainingOrCompetition
  | other (affectsEcologyAndLandscape : Bool)

def listedActivityProcedure (insideScenicArea : Bool) (activity : Activity16) : Bool :=
  insideScenicArea && (match activity with
    | .changesNaturalWaterState | .addsCarvingMonumentOrSculpture
    | .outdoorAdvertisement | .waterTrainingOrCompetition => true
    | .event large commercial => large || commercial
    | .other affectsEcologyAndLandscape => affectsEcologyAndLandscape)

theorem large_or_commercial_event_requires_procedure (large commercial : Bool) :
    listedActivityProcedure true (.event large commercial) = (large || commercial) := by
  rfl

example : listedActivityProcedure true (.event false true) = true := by decide
example : listedActivityProcedure true (.event false false) = false := by decide
example : listedActivityProcedure false .outdoorAdvertisement = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市金山焦山北固山南山风景名胜区保护条例»
