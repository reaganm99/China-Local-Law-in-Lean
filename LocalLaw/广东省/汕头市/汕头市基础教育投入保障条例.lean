import Std

/- 《汕头市基础教育投入保障条例》
汕头市人民代表大会常务委员会 · 索引公布日 2008-12-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市基础教育投入保障条例»

/- 原文
第五条　基础教育投入来源：
（一）市、区（县）人民政府的财政拨款，主要包括：年度预算安排的资金，国家、省、市转移支付用于基础教育的资金，教育费附加，地方教育附加费中用于基础教育的部分；
（二）非义务教育阶段学校依法收取的学杂费、保教费、借读费；
（三）基础教育学校通过兴办校办产业、开展勤工俭学和社会服务等形式获取的收入（包括校办产业减免的税、费部分）；
（四）社会组织、企业、华侨、港澳台同胞和其他个人的捐赠；
（五）法律、法规允许的其他基础教育投入。
-/

/- 基础教育投入来源。区分前四项列举来源和第五项法律法规允许的其他投入，学校收费须处于非义务教育阶段且依法收取。 -/
inductive EducationFunding
  | fiscalAppropriation
  | schoolFees (nonCompulsory lawful : Bool)
  | schoolActivities
  | donation
  | other (legallyPermitted : Bool)

def isEducationFundingSource : EducationFunding → Bool
  | .fiscalAppropriation | .schoolActivities | .donation => true
  | .schoolFees nonCompulsory lawful => nonCompulsory && lawful
  | .other legallyPermitted => legallyPermitted

theorem compulsoryFeesExcluded (lawful : Bool) :
    isEducationFundingSource (.schoolFees false lawful) = false := rfl

example : isEducationFundingSource (.schoolFees true true) = true := rfl
example : isEducationFundingSource (.other false) = false := rfl

end LocalLaw.«广东省».«汕头市».«汕头市基础教育投入保障条例»
