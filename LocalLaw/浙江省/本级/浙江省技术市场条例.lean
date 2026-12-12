import Std

/- 《浙江省技术市场条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-09-30
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
-/

namespace LocalLaw.«浙江省».«本级».«浙江省技术市场条例»

/- 原文
第七条　技术交易服务机构应当依法注册或者登记，国家对其资质另有规定的，从其规定。
技术交易服务机构应当遵循诚实信用的原则，依照法律、法规以及行业规范开展技术交易服务活动。
-/

/- 技术交易服务机构的登记和特别资质要求。依法注册或者登记可满足机构登记要求，国家另规定资质时还须符合特别资质要求。 -/
def agencyEntryRequirements (registered recorded specialRule qualified : Bool) : Bool :=
  (registered || recorded) && (!specialRule || qualified)

theorem specialQualificationRequired (registered recorded : Bool) :
    agencyEntryRequirements registered recorded true false = false := by
  simp [agencyEntryRequirements]

example : agencyEntryRequirements false true false false = true := by decide
example : agencyEntryRequirements false false true true = false := by decide

/- 原文
第十五条　本省实行技术合同认定登记制度。技术合同经认定登记后，当事人享受国家和本省规定的优惠待遇。未经认定登记或者不予认定的技术合同，不得享受国家和本省规定的优惠待遇。
技术交易当事人申请技术合同认定登记实行自愿原则。
-/

/- 技术合同认定登记与规定优惠。申请自愿，合同经过认定和登记才能获得本条规定的国家和本省优惠待遇。 -/
def contractPreference (recognized registered : Bool) : Bool :=
  recognized && registered

theorem recognitionStillRequiresRegistration (registered : Bool) :
    contractPreference true registered = registered := by
  simp [contractPreference]

example : contractPreference true true = true := by decide
example : contractPreference false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省技术市场条例»
