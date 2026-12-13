import Std

/- 《鹤岗市文明祭祀条例》
鹤岗市人民代表大会常务委员会 · 索引公布日 2026-09-22，施行日 2026-09-22
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
-/

namespace LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市文明祭祀条例»

/- 原文
第六条　国家公职人员应当带头抵制、劝阻使用违反法律法规或者违背公序良俗的丧葬用品进行祭祀的行为，带动家庭、亲友及周边群众文明祭祀。
-/

/- 公职人员劝阻责任。国家公职人员对使用违法或违背公序良俗的丧葬用品进行祭祀的行为，应带头抵制、劝阻 -/
def mustResistAndDiscourage (publicOfficial usesSuppliesForRite illegal contraryToPublicDecency : Bool) : Bool :=
  publicOfficial && usesSuppliesForRite && (illegal || contraryToPublicDecency)

theorem publicDecencyAloneTriggersDuty (illegal : Bool) :
    mustResistAndDiscourage true true illegal true = true := by
  cases illegal <;> decide

example : mustResistAndDiscourage true true true false = true := by decide
example : mustResistAndDiscourage true false true true = false := by decide

/- 原文
第八条　在禁止区域内不得焚烧、抛撒各类祭祀用品。
禁止焚烧、抛撒的区域由市、县（区）人民政府根据实际情况依法合理划定，并向社会公布，禁止区域应当根据社会发展情况及时调整。
-/

/- 第一款区域禁令。在禁止区域内焚烧或抛撒祭祀用品均受本款禁止 -/
def riteSuppliesProhibited (prohibitedArea riteSupplies burned scattered : Bool) : Bool :=
  prohibitedArea && riteSupplies && (burned || scattered)

theorem areaProhibitionNeedsProhibitedArea (area supplies burned scattered : Bool)
    (prohibited : riteSuppliesProhibited area supplies burned scattered = true) :
    area = true := by
  cases area <;> simp_all [riteSuppliesProhibited]

example : riteSuppliesProhibited true true false true = true := by decide
example : riteSuppliesProhibited false true true false = false := by decide

end LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市文明祭祀条例»
