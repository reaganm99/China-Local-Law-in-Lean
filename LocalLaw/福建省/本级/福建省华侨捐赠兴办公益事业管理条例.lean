import Std

/- 《福建省华侨捐赠兴办公益事业管理条例》
福建省人民代表大会常务委员会 · 索引公布日 2010-09-30，施行日 2010-09-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
-/

namespace LocalLaw.«福建省».«本级».«福建省华侨捐赠兴办公益事业管理条例»

/- 原文
第十七条　受赠人不得将捐赠的进口物资转让、出售。特殊情况确需转让、出售的，应当事先征得捐赠人书面同意，并按照国家有关规定办理。
-/

/- 受赠进口物资的转让或出售。特殊情况确需处置时，须事先取得捐赠人书面同意，并按照国家有关规定办理。 -/
def importedGiftDisposal (specialNeed priorWrittenConsent followsNationalRules : Bool) : Bool :=
  specialNeed && priorWrittenConsent && followsNationalRules

theorem noDisposalWithoutPriorWrittenConsent (specialNeed followsNationalRules : Bool) :
    importedGiftDisposal specialNeed false followsNationalRules = false := by
  cases specialNeed <;> rfl

example : importedGiftDisposal true true true = true := rfl
example : importedGiftDisposal true true false = false := rfl
example : importedGiftDisposal false true true = false := rfl

/- 原文
第十九条　华侨捐赠公益事业的财产因特殊情况确需改变用途的，应当向捐赠人说明理由，并报所在地县级人民政府负责侨务工作的机构和原审批机关备案。
-/

/- 特殊情况确需变更公益捐赠财产用途时的手续。须向捐赠人说明理由，并分别向所在地县级人民政府负责侨务工作的机构及原审批机关备案。 -/
def purposeChangeProcedure (reasonExplained countyOverseasAffairsFiled originalAuthorityFiled : Bool) : Bool :=
  reasonExplained && countyOverseasAffairsFiled && originalAuthorityFiled

theorem originalApprovingAuthorityFilingRequired (reasonExplained countyOverseasAffairsFiled : Bool) :
    purposeChangeProcedure reasonExplained countyOverseasAffairsFiled false = false := by
  cases reasonExplained <;> cases countyOverseasAffairsFiled <;> rfl

example : purposeChangeProcedure true true true = true := rfl
example : purposeChangeProcedure true false true = false := rfl
example : purposeChangeProcedure false true true = false := rfl

/- 原文
第二十四条　受赠人不得随意更改工程项目的规模和标准。捐建工程项目结余款项应当按照捐赠人意愿处理；超出原捐赠数额的工程支出部分由受赠人负责，不得要求捐赠人追加捐赠款额，但捐赠人自愿或者捐赠协议另有约定的除外。
-/

/- 捐建工程支出超出原捐赠数额时的追加捐赠要求。捐赠人自愿或者捐赠协议另有约定时，适用对不得要求追加捐赠款额规定的例外。 -/
def additionalDonationRequestBarred (overrun donorVolunteers agreementProvidesOtherwise : Bool) : Bool :=
  overrun && !(donorVolunteers || agreementProvidesOtherwise)

theorem overrunWithoutExceptionBarsAdditionalRequest :
    additionalDonationRequestBarred true false false = true := rfl

example : additionalDonationRequestBarred true true false = false := rfl
example : additionalDonationRequestBarred true false true = false := rfl
example : additionalDonationRequestBarred false false false = false := rfl

end LocalLaw.«福建省».«本级».«福建省华侨捐赠兴办公益事业管理条例»
