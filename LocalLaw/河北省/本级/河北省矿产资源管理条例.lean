import Std

/- 《河北省矿产资源管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-03-28
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
-/

namespace LocalLaw.«河北省».«本级».«河北省矿产资源管理条例»

/- 原文
第十八条　自领取采矿许可证之日起，大型矿山企业三年，中型矿山企业二年，小型矿山企业一年，无正当理由未进行建设或者生产的，由地质矿产主管部门吊销其采矿许可证。
-/

/- 采矿许可证的行政管理。自领证起按矿山企业规模确定三年、二年或一年期限。期限届满且无正当理由未开展建设或生产的，由地质矿产主管部门吊销许可证 -/
inductive MineSize where
  | large | medium | small

def allowedYears : MineSize → Nat
  | .large => 3
  | .medium => 2
  | .small => 1

def licenseRevocationConditions
    (size : MineSize) (elapsedYears : Nat) (validReason built produced : Bool) : Bool :=
  decide (allowedYears size ≤ elapsedYears) && !validReason && !built && !produced

theorem mediumMineMeetsRevocationConditionsAfterTwoYears
    (elapsedYears : Nat) (elapsed : 2 ≤ elapsedYears) :
    licenseRevocationConditions .medium elapsedYears false false false = true := by
  simp [licenseRevocationConditions, allowedYears, elapsed]

example : licenseRevocationConditions .small 1 false false false = true := by decide
example : licenseRevocationConditions .large 2 false false false = false := by decide
example : licenseRevocationConditions .medium 2 true false false = false := by decide
example : licenseRevocationConditions .medium 2 false false true = false := by decide

/- 原文
第二十七条　矿山企业及个体采矿户因关闭矿山或者停办、解散等原因停止采矿的，应当提前编制矿山闭坑报告或者附有实测图的开采现状报告，经地质矿产主管部门对矿产资源利用和保护情况进行审核后，报省矿产储量审批机构和有关主管部门批准，注销采矿许可证。在采矿许可证注销前，采矿权人不得拆除和损毁主要采矿生产设备、设施，并按照有关法律、法规和规章的规定做好劳动安全、水土保持、土地复垦和环境保护等项工作。
-/

/- 停止采矿后的注销手续。因关闭矿山、停办、解散等原因停止采矿时，注销手续须有提前编制的闭坑报告或附实测图的开采现状报告，并须完成主管部门审核和两类审批 -/
def mineLicenseCancellationSteps
    (advanceClosureReport advanceStatusReport surveyMap resourcesReview
      provincialReserveApproval relevantAuthoritiesApproval : Bool) : Bool :=
  (advanceClosureReport || (advanceStatusReport && surveyMap)) &&
    resourcesReview && provincialReserveApproval && relevantAuthoritiesApproval

theorem statusReportWithoutSurveyMapIsInsufficient :
    mineLicenseCancellationSteps false true false true true true = false := by
  decide

example : mineLicenseCancellationSteps true false false true true true = true := by decide
example : mineLicenseCancellationSteps false true true true true true = true := by decide
example : mineLicenseCancellationSteps true false false true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省矿产资源管理条例»
