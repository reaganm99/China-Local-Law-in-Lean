import Std

/- 《北海市矿产资源保护条例》
北海市人民代表大会常务委员会 · 索引公布日 2020-04-14，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市矿产资源保护条例»

/- 原文
第二十六条　本条例自2020年5月1日开始实施。
-/

/- 施行日。本条例自2020年5月1日开始实施。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachedStatedStartDate (validDateYYYYMMDD : Nat) : Bool :=
  decide (20200501 ≤ validDateYYYYMMDD)

theorem startsOnStatedDate : reachedStatedStartDate 20200501 = true := by decide

example : reachedStatedStartDate 20200430 = false := by decide
example : reachedStatedStartDate 20200502 = true := by decide

end LocalLaw.«广西壮族自治区».«北海市».«北海市矿产资源保护条例»
