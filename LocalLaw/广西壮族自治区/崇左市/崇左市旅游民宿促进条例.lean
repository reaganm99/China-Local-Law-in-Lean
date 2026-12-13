import Std

/- 《崇左市旅游民宿促进条例》
崇左市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
-/

namespace LocalLaw.«广西壮族自治区».«崇左市».«崇左市旅游民宿促进条例»

/- 原文
第二十三条　旅游民宿经营者应当依法保护消费者隐私，除依法向相关管理部门提供住宿数据外，对登记入住人员的个人信息应当严格保密，不得泄露、出售或者非法向他人提供；不得非法采集个人隐私信息。
-/

/- 登记入住个人信息保密与住宿数据提供例外。对外提供登记入住人员个人信息，仅模型化依法向相关管理部门提供住宿数据的例外。 -/
def fallsUnderLodgingDataException (lodgingData competentRecipient providedLawfully : Bool) : Bool :=
  lodgingData && competentRecipient && providedLawfully

theorem exceptionRequiresCompetentRecipient (lodgingData providedLawfully : Bool) :
    fallsUnderLodgingDataException lodgingData false providedLawfully = false := by
  simp [fallsUnderLodgingDataException]

example : fallsUnderLodgingDataException true true true = true := by decide
example : fallsUnderLodgingDataException true true false = false := by decide

end LocalLaw.«广西壮族自治区».«崇左市».«崇左市旅游民宿促进条例»
