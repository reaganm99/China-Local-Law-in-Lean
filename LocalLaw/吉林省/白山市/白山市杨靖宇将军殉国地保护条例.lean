import Std

/- 《白山市杨靖宇将军殉国地保护条例》
白山市人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2020-09-03
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
-/

namespace LocalLaw.«吉林省».«白山市».«白山市杨靖宇将军殉国地保护条例»

/- 原文
第二十条　在保证杨靖宇将军等抗联遗址安全和不破坏历史风貌的前提下，可以依法有效整合东北抗联遗址资源，并利用遗址资源发展文化事业、红色旅游业。
-/

/- 全文。遗址资源整合与利用须符合法律规定，并以保证遗址安全、不破坏历史风貌为前提 -/
def Art20ResourceUse (lawful siteSafe preservesAppearance : Bool) : Bool :=
  lawful && siteSafe && preservesAppearance

theorem resourceUseMeetsConditions (lawful siteSafe preservesAppearance : Bool)
    (hl : lawful = true) (hs : siteSafe = true) (hp : preservesAppearance = true) :
    Art20ResourceUse lawful siteSafe preservesAppearance = true := by
  simp [Art20ResourceUse, hl, hs, hp]

example : Art20ResourceUse true true true = true := by decide
example : Art20ResourceUse true true false = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市杨靖宇将军殉国地保护条例»


/- 《白山市杨靖宇将军殉国地保护条例》
白山市人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2020-09-03
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
-/

namespace LocalLaw.«吉林省».«白山市».«白山市杨靖宇将军殉国地保护条例».Extra10

/- 原文
第十条　杨靖宇将军殉国地保护范围内不得进行与保护、管理和利用无关的建设工程或者爆破、钻探、挖掘等作业。但是，保护性维修、恢复原有纪念性建筑以及因特殊情况需要进行的其他建设工程或者爆破、钻探、挖掘等作业的，应当依照相关法律法规以及有关规定报经批准。
-/

/- 第十条节选：保护范围内的建设工程。保护性维修、恢复原有纪念性建筑或因特殊情况需要进行的其他建设工程须报经批准；其他与保护、管理和利用无关的建设工程被禁止 -/
inductive ConstructionClass where
  | protectiveRepair
  | restoreOriginalMemorial
  | otherNeededInSpecialCircumstances
  | ordinaryRelated
  | ordinaryUnrelated

def constructionBarred (inProtectedArea : Bool) (kind : ConstructionClass) (approved : Bool) : Bool :=
  inProtectedArea &&
    match kind with
    | .protectiveRepair | .restoreOriginalMemorial | .otherNeededInSpecialCircumstances => !approved
    | .ordinaryRelated => false
    | .ordinaryUnrelated => true

theorem approvalRequiredInProtectedArea :
    constructionBarred true .protectiveRepair false = true ∧
    constructionBarred true .restoreOriginalMemorial false = true ∧
    constructionBarred true .otherNeededInSpecialCircumstances false = true := by decide

example : constructionBarred true .restoreOriginalMemorial true = false := by decide
example : constructionBarred true .ordinaryUnrelated true = true := by decide
example : constructionBarred false .ordinaryUnrelated false = false := by decide

/- 原文
第十四条　禁止歪曲、丑化、亵渎、否定杨靖宇将军的事迹和精神，从事有损烈士英名的演讲、集会、散发宣传品等行为。
-/

/- 第十四条全文。禁止歪曲、丑化、亵渎、否定杨靖宇将军的事迹和精神，或者从事有损烈士英名的演讲、集会、散发宣传品等行为 -/
def prohibitedConduct (distorts vilifies desecrates denies harmsMartyrReputation : Bool) : Bool :=
  distorts || vilifies || desecrates || denies || harmsMartyrReputation

theorem distortionIndependentlyProhibited (vilifies desecrates denies : Bool) :
    prohibitedConduct true vilifies desecrates denies false = true := by rfl

example : prohibitedConduct false false false false true = true := by decide
example : prohibitedConduct false false false false false = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市杨靖宇将军殉国地保护条例».Extra10
