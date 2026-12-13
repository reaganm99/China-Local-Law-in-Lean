import Std

/- 《营口市城市供水用水管理条例》
营口市人民代表大会常务委员会 · 索引公布日 2023-08-10，施行日 2023-08-10
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市城市供水用水管理条例»

/- 原文
第四十一条　产生或者使用有毒有害物质的用户，应当以间接方式取用城市供水，禁止将生产用水管网与城市供水管网直接连接。
-/

/- 特定用户的城市供水取用方式。产生或使用有毒有害物质的用户须间接取水，生产用水管网不得直接连接城市供水管网。 -/
def waterIntakeComplies (produces uses indirect directConnection : Bool) : Bool :=
  !(produces || uses) || (indirect && !directConnection)

theorem indirectIntakeCannotCureDirectConnection (produces uses : Bool)
    (h : produces = true ∨ uses = true) :
    waterIntakeComplies produces uses true true = false := by
  have covered : (produces || uses) = true := by simpa using h
  simp [waterIntakeComplies, covered]

example : waterIntakeComplies true false true false = true := by decide
example : waterIntakeComplies false true true true = false := by decide
example : waterIntakeComplies true false false false = false := by decide

end LocalLaw.«辽宁省».«营口市».«营口市城市供水用水管理条例»
