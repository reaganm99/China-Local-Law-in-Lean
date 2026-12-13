import Std

/- 《乌兰察布市农用地膜污染防治条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2026-06-09，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市农用地膜污染防治条例»

/- 原文
第六条　禁止生产、销售、使用国家明令禁止或者不符合强制性国家标准的地膜。
-/

/- 地膜生产、销售和使用。国家明令禁止或违反强制性国家标准即触发禁令。 -/
def filmActivityProhibited (expresslyBanned meetsMandatoryStandard : Bool) : Bool :=
  expresslyBanned || !meetsMandatoryStandard

theorem explicitBanSuffices (meetsMandatoryStandard : Bool) :
    filmActivityProhibited true meetsMandatoryStandard = true := rfl

example : filmActivityProhibited false false = true := rfl
example : filmActivityProhibited false true = false := rfl

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市农用地膜污染防治条例»
