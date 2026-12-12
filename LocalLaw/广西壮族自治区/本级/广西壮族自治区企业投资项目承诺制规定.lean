import Std

/- 《广西壮族自治区企业投资项目承诺制规定》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-07-28，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区企业投资项目承诺制规定»

/- 原文
第十四条　县级以上人民政府应当按照方便企业投资的原则，梳理并公布统一的实行企业投资项目承诺制容缺受理申请材料的范围。对主要申报材料齐全且符合法定形式要件，缺项材料在容缺受理申请材料的范围内的企业投资项目报建审批申请，县级以上人民政府有关部门应当先行受理，并一次性告知企业需要补充、更正的材料及补交、更正期限。
-/

/- 企业投资项目报建审批申请。主要材料齐全且符合法定形式，缺项均在公布的容缺范围内时，应先行受理并一次性告知补充更正的材料和期限。 -/
def provisionalAcceptance (mainComplete lawfulForm allOmissionsListed : Bool) : Bool :=
  mainComplete && lawfulForm && allOmissionsListed

theorem defectiveFormBlocksAcceptance (complete listed : Bool) :
    provisionalAcceptance complete false listed = false := by
  cases complete <;> rfl

example : provisionalAcceptance true true true = true := rfl
example : provisionalAcceptance true true false = false := rfl

/- 原文
第十七条　项目竣工后，应当组织验收，根据项目技术方案、联合验收意见和全过程监管记录等组织综合评估，复核企业是否兑现承诺事项。
属于企业自主验收的事项，由企业组织完成验收并向县级以上人民政府有关部门备案。
属于政府有关部门验收的事项，由企业通过广西数字政务一体化平台在自治区工程建设项目审批管理系统提出竣工验收申请，有关部门在规定时限内完成联合验收。验收合格的，投入运行；验收不合格的，限期整改。
-/

/- 企业投资项目政府联合竣工验收。政府有关部门完成联合验收后，合格则投入运行，不合格则限期整改。 -/
def jointInspectionOutcome (completed passed : Bool) : Bool × Bool :=
  (completed && passed, completed && !passed)

theorem completedInspectionHasExclusiveOutcome (passed : Bool) :
    (jointInspectionOutcome true passed).1 = !(jointInspectionOutcome true passed).2 := by
  cases passed <;> rfl

example : jointInspectionOutcome true true = (true, false) := rfl
example : jointInspectionOutcome true false = (false, true) := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区企业投资项目承诺制规定»
