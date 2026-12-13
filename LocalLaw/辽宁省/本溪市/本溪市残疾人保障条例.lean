import Std

/- 《本溪市残疾人保障条例》
本溪市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612803440a44ee
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市残疾人保障条例»

/- 原文
第九条　贫困残疾人和重度残疾人参加城镇居民基本医疗保险、城镇居民社会养老保险、新型农村合作医疗、新型农村社会养老保险，由政府代缴全部或者部分费用。
残疾居（村）民在享受基本医疗保险待遇后仍存在困难的，应当纳入全市城乡特困居民医疗救助范围，给予救助。
-/

/- 第二款，城乡特困居民医疗救助。享受基本医保待遇后仍存在困难的残疾居（村）民应纳入救助范围并获得救助 -/
def requiredMedicalAid (residentWithDisability receivedBasicCoverage remainingHardship : Bool) : Bool :=
  residentWithDisability && receivedBasicCoverage && remainingHardship

theorem remainingHardshipControlsAid (remainingHardship : Bool) :
    requiredMedicalAid true true remainingHardship = remainingHardship := by
  simp [requiredMedicalAid]

example : requiredMedicalAid true true true = true := by decide
example : requiredMedicalAid true false true = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市残疾人保障条例»
