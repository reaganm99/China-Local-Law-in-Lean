import Std

/- 《石嘴山市工业遗产保护与利用条例》
石嘴山市人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
-/

namespace LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市工业遗产保护与利用条例»

/- 原文
第十三条　工业遗产核心物项损毁且无法修复，已不具备工业遗产条件的，从工业遗产名录中移除；原工业遗产所有权人及有关方面不得继续使用工业遗产相关字样及标识。
-/

/- 工业遗产除名和标识停用。核心物项损毁、无法修复且已不具备工业遗产条件时除名，原所有权人及有关方面不得继续使用相关字样或标识。 -/
def art13Delisting (damaged irreparable disqualified : Bool) : Bool :=
  damaged && irreparable && disqualified
def art13LabelDiscontinuation (damaged irreparable disqualified : Bool) : Bool :=
  art13Delisting damaged irreparable disqualified
theorem delistingTriggersLabelDiscontinuation (damaged irreparable disqualified : Bool)
    (h : art13Delisting damaged irreparable disqualified = true) :
    art13LabelDiscontinuation damaged irreparable disqualified = true := h
example : art13LabelDiscontinuation true true true = true := by decide
example : art13LabelDiscontinuation true false true = false := by decide

end LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市工业遗产保护与利用条例»
