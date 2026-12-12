import Std

/- 《宁夏回族自治区实施宪法宣誓制度办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2018-04-03，施行日 2018-04-03
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施宪法宣誓制度办法»

/- 原文
第八条　宣誓仪式一般应当在国家工作人员依照法定程序产生后当即进行，遇有特殊情况时应当在三个月内进行。
-/

/- 宪法宣誓仪式时间。一般应当在国家工作人员依法产生后当即举行，特殊情况应在三个月内举行。 -/
def oathOnTime (special immediate withinThreeMonths : Bool) : Bool :=
  if special then withinThreeMonths else immediate

theorem specialOathWithinThreeMonths (immediate withinThreeMonths : Bool)
    (onTime : oathOnTime true immediate withinThreeMonths = true) :
    withinThreeMonths = true := by
  simpa [oathOnTime] using onTime

example : oathOnTime true false true = true := by decide
example : oathOnTime false false true = false := by decide

/- 原文
第九条　宣誓仪式根据情况，可以采取单独宣誓或者集体宣誓的形式。
单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。集体宣誓时，由一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，跟诵誓词；诵读誓词后，宣誓人报本人姓名。
宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。宣誓仪式应当奏唱中华人民共和国国歌。
-/

/- 两类宣誓仪式共同适用的场所与国歌要求。场所应当庄重、严肃，悬挂国旗或者国徽，并在仪式中奏唱国歌。 -/
def oathVenueCompliant (solemn flag emblem anthem : Bool) : Bool :=
  solemn && (flag || emblem) && anthem

theorem oathVenueRequiresAnthem (solemn flag emblem : Bool) :
    oathVenueCompliant solemn flag emblem false = false := by
  simp [oathVenueCompliant]

example : oathVenueCompliant true false true true = true := by decide
example : oathVenueCompliant true true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施宪法宣誓制度办法»
