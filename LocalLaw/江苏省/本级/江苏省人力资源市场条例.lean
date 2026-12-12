import Std

/- 《江苏省人力资源市场条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
-/

namespace LocalLaw.«江苏省».«本级».«江苏省人力资源市场条例»

/- 原文
第二十条　支持人力资源服务机构根据本地区重点产业、重点行业、重要领域等方面的人才需求，提供人才供求对接服务。人力资源服务机构引进高层次人才、高技能人才或者急需紧缺人才的，有条件的地方可以按照规定给予补助。
-/

/- 符合规定的人才引进补助。地方有条件、符合补助规定且机构引进三类人才之一时，地方可以给予补助。 -/
def talentSubsidy (localCapacity followsRules highLevel highlySkilled shortage : Bool) : Bool :=
  localCapacity && followsRules && (highLevel || highlySkilled || shortage)

theorem subsidyForHighlySkilledTalent (highLevel shortage : Bool) :
    talentSubsidy true true highLevel true shortage = true := by
  cases highLevel <;> rfl

example : talentSubsidy true true false false true = true := rfl
example : talentSubsidy false true true true true = false := rfl

/- 原文
第三十五条　人力资源服务机构接受用人单位委托招聘人员的，应当订立协议，要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、委托证明，并对用人单位所提供材料的真实性、合法性进行审查。
-/

/- 受托招聘材料与审查。接受用人单位委托招聘时，须订立协议，要求提交全部规定材料，并进行真实性与合法性审查。 -/
def delegatedRecruitment (agreement notice license establishmentApproval handlerId authorization
    authenticityReview legalityReview : Bool) : Bool :=
  agreement && notice && (license || establishmentApproval) && handlerId &&
    authorization && authenticityReview && legalityReview

theorem recruitmentRequiresAgreement (notice license establishmentApproval handlerId authorization
    authenticityReview legalityReview : Bool) :
    delegatedRecruitment false notice license establishmentApproval handlerId authorization
      authenticityReview legalityReview = false := rfl

example : delegatedRecruitment true true false true true true true true = true := rfl
example : delegatedRecruitment true true true false true true true false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省人力资源市场条例»
