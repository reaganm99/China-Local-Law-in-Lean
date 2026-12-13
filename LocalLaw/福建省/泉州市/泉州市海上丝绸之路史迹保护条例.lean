import Std

/- 《泉州市海上丝绸之路史迹保护条例》
泉州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fb0fe63bf8
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
-/

namespace LocalLaw.«福建省».«泉州市».«泉州市海上丝绸之路史迹保护条例»

/- 原文
第六条　市、县（市、区）人民政府根据实际需要，对列入文物保护单位的海丝史迹，设置专门机构或者指定机构、专人负责管理；对指定专人负责管理或者尚未核定公布为文物保护单位的海丝史迹，可以聘请文物保护员进行保护管理。
-/

/- 海丝史迹聘请文物保护员。对指定专人负责管理或尚未核定公布为文物保护单位的海丝史迹，可以聘请文物保护员。 -/
def mayHireConservationStaff (individualDesignated publishedProtectedSite : Bool) : Bool :=
  individualDesignated || !publishedProtectedSite

theorem designatedIndividualAllowsConservationStaff (publishedProtectedSite : Bool) :
    mayHireConservationStaff true publishedProtectedSite = true := by
  rfl

example : mayHireConservationStaff false false = true := by decide
example : mayHireConservationStaff false true = false := by decide

end LocalLaw.«福建省».«泉州市».«泉州市海上丝绸之路史迹保护条例»
