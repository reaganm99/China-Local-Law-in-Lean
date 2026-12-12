import Std

/- 《浙江省森林管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
-/

namespace LocalLaw.«浙江省».«本级».«浙江省森林管理条例»

/- 原文
第十六条　承包到户经营的宜林荒山、荒地、荒滩，在承包合同规定的期限内未进行绿化的，由村集体经济组织收归集体经营，或者合作造林，或者重新发包经营。
坡度在二十五度以上已开垦的陡坡地，应当退耕还林。退耕还林的，按照规定享受补助和优惠政策。对生活困难的山区林农，当地人民政府还应当有计划地实施下山安置。
-/

/- 第二款首句的退耕还林条件。已开垦的陡坡地达到二十五度时，应当退耕还林。坡度参数以度为单位。 -/
def mustRestoreForest (cultivated steepLand : Bool) (slopeDegrees : Rat) : Bool :=
  cultivated && steepLand && decide (25 ≤ slopeDegrees)

theorem cultivatedSteepSlopeAtThreshold : mustRestoreForest true true 25 = true := by decide

example : mustRestoreForest true true 26 = true := by decide
example : mustRestoreForest true true (24) = false := by decide
example : mustRestoreForest false true 30 = false := by decide

/- 原文
第三十一条　采伐林木应当依法申领采伐许可证，按许可证的规定进行采伐，但农村居民采伐自留地和房前屋后个人所有的零星林木除外。
审核发放采伐许可证的部门，不得超过年采伐限额发放采伐许可证。发放采伐许可证应当核定采伐的目的、地点、树种、林况、面积、蓄积、采伐方式和更新措施等项目。
-/

/- 第一款的申领采伐许可证规则。把农村居民采伐自留地和房前屋后个人所有的零星林木建模为许可例外。 -/
def needsHarvestPermit (harvest ruralResident privatePlot nearHome personallyOwned scattered : Bool) : Bool :=
  harvest && !(ruralResident && (privatePlot || nearHome) && personallyOwned && scattered)

theorem ruralResidentOwnedScatteredTreesExempt (privatePlot nearHome : Bool)
    (h : (privatePlot || nearHome) = true) :
    needsHarvestPermit true true privatePlot nearHome true true = false := by
  simp [needsHarvestPermit, h]

example : needsHarvestPermit true true false true true true = false := by decide
example : needsHarvestPermit true true false true false true = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省森林管理条例»
