import Std

/- 《贺州市秸秆露天禁烧和综合利用条例》
贺州市人民代表大会常务委员会 · 索引公布日 2023-10-08，施行日 2023-10-15
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市秸秆露天禁烧和综合利用条例»

/- 原文
第十五条　禁止在秸秆全时禁烧区和限时禁烧区禁烧的时段内露天焚烧秸秆，但经检疫确需焚烧的病虫害秸秆除外。
县（区）人民政府农业农村主管部门应当及时对病虫害秸秆进行检疫，确需露天焚烧的，由乡镇人民政府、街道办事处组织就地焚烧并报告县（区）人民政府生态环境主管部门。
-/

/- 秸秆露天焚烧的禁烧时空条件及法定例外。全时禁烧区或限时禁烧区的禁烧时段内禁止露天焚烧秸秆，但已检疫并认定确需焚烧的病虫害秸秆除外。 -/
def strawBurningProhibited (permanentZone timedZone restrictedHours statutoryException : Bool) :
    Bool :=
  (permanentZone || (timedZone && restrictedHours)) && !statutoryException

theorem timedZoneProhibitionDuringRestrictedHours :
    strawBurningProhibited false true true false = true := by decide

example : strawBurningProhibited false true false false = false := by decide
example : strawBurningProhibited true false false false = true := by decide
example : strawBurningProhibited true false false true = false := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市秸秆露天禁烧和综合利用条例»
