import Std

/- 《赤峰市禁牧休牧和草畜平衡条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市禁牧休牧和草畜平衡条例»

/- 原文
第三条　本条例所称禁牧是指在确定的区域实行一年以上禁止放牧的生态保护措施；休牧是指在草畜平衡区实行季节性禁止放牧的生态保护措施；草畜平衡是指天然草原牧草产量与放牧的牲畜数量所需牧草量保持动态平衡。
-/

/- 禁牧定义。在确定区域禁止放牧至少一年并作为生态保护措施，属于禁牧 -/
def qualifiesAsGrazingBan
    (areaDesignated prohibitsGrazing ecologicalProtection : Bool)
    (durationAtLeastOneYear : Bool) : Bool :=
  areaDesignated && prohibitsGrazing && ecologicalProtection && durationAtLeastOneYear

theorem grazingBanRequiresDesignatedArea :
    qualifiesAsGrazingBan false true true true = false := rfl

example : qualifiesAsGrazingBan true true true true = true := rfl
example : qualifiesAsGrazingBan true true true false = false := rfl

/- 原文
第二十三条　市、旗县区人民政府林业草原主管部门及其监督管理机构、苏木乡镇人民政府工作人员及其他国家机关工作人员在禁牧休牧和草畜平衡管理中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 禁牧休牧和草畜平衡管理中的处分及刑事责任。对相关失职违法行为的直接责任人员依法给予处分，构成犯罪的依法追究刑事责任 -/
def disciplinaryGround (inGrazingManagement coveredOfficial directlyResponsible
    neglectsDuty abusesPower practicesFavoritism : Bool) : Bool :=
  inGrazingManagement && coveredOfficial && directlyResponsible &&
    (neglectsDuty || abusesPower || practicesFavoritism)

def criminalGround (disciplinaryConditions constitutesCrime : Bool) : Bool :=
  disciplinaryConditions && constitutesCrime

theorem criminalLiabilityRequiresCrime (disciplinaryConditions : Bool) :
    criminalGround disciplinaryConditions false = false := by
  cases disciplinaryConditions <;> rfl

example : criminalGround (disciplinaryGround true true true false true false) true = true := rfl
example : disciplinaryGround true true false true false false = false := rfl
example : criminalGround (disciplinaryGround true true true false true false) false = false := rfl

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市禁牧休牧和草畜平衡条例»
