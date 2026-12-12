import Std

/- 《湖南省法律援助条例》
湖南省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281876cb592c
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
-/

namespace LocalLaw.«湖南省».«本级».«湖南省法律援助条例»

/- 原文
第十三条　申请法律援助应当提交下列材料：
（一）身份证或者其他有效的身份证明，代理申请人还应当提交有代理权的证明；
（二）经济困难的证明；
（三）与所申请法律援助事项相关的证据材料和其他材料。
法律援助机构认为申请人提供的材料有疑问的，可以要求申请人说明。
-/

/- 法律援助申请材料。申请材料须包括有效身份证明、经济困难证明及相关材料；代理申请时还须提交代理权证明。 -/
def applicationMaterialsComplete (identity financialHardship supportingMaterials byRepresentative authority : Bool) : Bool :=
  identity && financialHardship && supportingMaterials && (!byRepresentative || authority)

theorem representative_application_requires_authority (authority : Bool) :
    applicationMaterialsComplete true true true true authority = authority := by
  cases authority <;> rfl

example : applicationMaterialsComplete true true true false false = true := by decide
example : applicationMaterialsComplete true true true true false = false := by decide

/- 原文
第十六条　有下列情形之一的，法律援助机构可以先行提供法律援助，再进行审查：
（一）诉讼、仲裁、行政复议时效即将届满的；
（二）必须立即采取财产保全措施的；
（三）其他紧急或者特殊情况。
法律援助机构经审查发现先行提供法律援助不符合条件的，应当终止法律援助。
-/

/- 先行提供法律援助及复核终止。相关时效即将届满、必须立即财产保全或有其他紧急特殊情况时，可以先援助后审查；已先行援助且审查发现不符合条件的，应当终止。 -/
def mayProvideEarlyAid (deadlineNear immediatePreservation otherUrgencyOrSpecialCase : Bool) : Bool :=
  deadlineNear || immediatePreservation || otherUrgencyOrSpecialCase

def mustEndEarlyAid (earlyAidProvided reviewFoundIneligible : Bool) : Bool :=
  earlyAidProvided && reviewFoundIneligible

theorem urgent_preservation_and_failed_review (deadlineNear otherUrgencyOrSpecialCase : Bool) :
    mayProvideEarlyAid deadlineNear true otherUrgencyOrSpecialCase = true ∧
    mustEndEarlyAid true true = true := by
  exact ⟨by cases deadlineNear <;> rfl, rfl⟩

example : mayProvideEarlyAid false false false = false := by decide
example : mayProvideEarlyAid false false true = true := by decide
example : mustEndEarlyAid true false = false := by decide

end LocalLaw.«湖南省».«本级».«湖南省法律援助条例»
