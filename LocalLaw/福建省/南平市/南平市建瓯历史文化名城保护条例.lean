import Std

/- 《南平市建瓯历史文化名城保护条例》
南平市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
-/

namespace LocalLaw.«福建省».«南平市».«南平市建瓯历史文化名城保护条例»

/- 原文
第二条　本条例适用于南平市建瓯历史文化名城的规划、保护、管理和利用等活动。
本条例保护的重点是建瓯历史城区。保护的对象包括历史城区的整体格局与风貌、历史文化街区、历史地段、历史建筑、传统风貌建筑、不可移动文物、非物质文化遗产和法律、法规规定的其他保护对象。具体保护范围由建瓯历史文化名城保护规划确定公布。
前款涉及对象的保护，法律、法规另有规定的，从其规定。
-/

/- 保护范围的确定和公布。由建瓯历史文化名城保护规划确定并公布具体保护范围。 -/
def protectionScopeProcedure (designatedByPlan published : Bool) : Bool :=
  designatedByPlan && published

theorem designationWithoutPublicationIncomplete :
    protectionScopeProcedure true false = false := by decide

example : protectionScopeProcedure true true = true := by decide
example : protectionScopeProcedure false true = false := by decide

end LocalLaw.«福建省».«南平市».«南平市建瓯历史文化名城保护条例»
