import Std

/- 《朝阳市历史文化名城保护条例》
朝阳市人民代表大会常务委员会 · 索引公布日 2025-04-14，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
-/

namespace LocalLaw.«辽宁省».«朝阳市».«朝阳市历史文化名城保护条例»

/- 原文
第二十九条　在历史文化名城、历史文化名镇、历史文化名村保护范围内禁止进行下列活动：
（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）在历史建筑上刻划、涂污；
（五）法律法规禁止的其他活动。
-/

/- 保护范围内占用规划保留用地。仅编码第二项。保护范围内且对象由保护规划确定保留时，占用触发该项禁止。 -/
def reservedOccupationForbidden (inside retained occupies : Bool) : Bool :=
  inside && retained && occupies

theorem reservedUseForbidden (inside retained occupies : Bool)
    (h : reservedOccupationForbidden inside retained occupies = true) :
    inside = true ∧ retained = true ∧ occupies = true := by
  cases inside <;> cases retained <;> cases occupies <;>
    simp_all [reservedOccupationForbidden]

example : reservedOccupationForbidden true true true = true := rfl
example : reservedOccupationForbidden true false true = false := rfl

/- 原文
第三十条　历史建筑的利用严禁下列行为：
（一）擅自涂改、迁移、拆除；
（二）损坏承重结构，危害建筑安全；
（三）破坏历史特征、艺术特征、空间和风貌特色的修缮维护、设施添加或者结构改变；
（四）在历史建筑内生产、储存、经营爆炸性、易燃性、毒害性、放射性、腐蚀性等危险品；
（五）法律法规禁止的其他行为。
-/

/- 历史建筑利用中的修缮、增设设施或改变结构。仅编码第三项。相关作业破坏任一受保护特征即触发禁止。 -/
def alterationForbidden (relevantWork historical artistic spatial appearance : Bool) : Bool :=
  relevantWork && (historical || artistic || spatial || appearance)

theorem characterDamageForbidden (relevantWork historical artistic spatial : Bool)
    (h : relevantWork = true) :
    alterationForbidden relevantWork historical artistic spatial true = true := by
  simp [alterationForbidden, h]

example : alterationForbidden true false false true false = true := rfl
example : alterationForbidden true false false false false = false := rfl

end LocalLaw.«辽宁省».«朝阳市».«朝阳市历史文化名城保护条例»
