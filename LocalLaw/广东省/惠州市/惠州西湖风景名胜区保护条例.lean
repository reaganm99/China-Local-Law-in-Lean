import Std

/- 《惠州西湖风景名胜区保护条例》
惠州市人民代表大会常务委员会 · 索引公布日 2019-10-30，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
-/

namespace LocalLaw.«广东省».«惠州市».«惠州西湖风景名胜区保护条例»

/- 原文
第十三条　惠州西湖风景名胜区管理机构应当建立风景名胜资源保护名录，将下列保护对象纳入保护名录，会同有关主管部门建立保护档案，制定保护措施，并向社会公布：
（一）泗洲塔、王朝云墓、陈炯明墓、丰湖书院匾联石刻、留丹亭、百花洲落霞古榭、拱北桥、飞鹅岭东征遗址、黄埔军校东征阵亡烈士纪念碑、东江人民革命烈士纪念碑、丰山抗日军事机要庋藏室、元妙观等文物古迹；
（二）故乡园、三江园等纪念性景园；
（三）菩提树、细叶榕、牛蹄豆、朴树、秋枫、木棉等古树名木；
（四）白鹭、灰鹭等野生动物；
（五）市人民政府确定的其他保护对象。
-/

/- 保护对象名录及管理措施。列举的保护对象及市政府确定的其他对象应纳入名录，管理机构还须会同有关主管部门建立档案、制定措施并向社会公布。 -/
def protectionCatalogComplies (listed archived measures published : Bool) : Bool :=
  listed && archived && measures && published

theorem public_notice_required (listed archived measures : Bool) :
    protectionCatalogComplies listed archived measures false = false := by
  simp [protectionCatalogComplies]

example : protectionCatalogComplies true true true true = true := by decide
example : protectionCatalogComplies true true true false = false := by decide

/- 原文
第十四条　禁止在惠州西湖风景名胜区内从事下列活动：
（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）砍伐古树名木；
（四）在禁火区内吸烟、生火、燃放孔明灯；
（五）放生、游泳、垂钓、非法捕捞水生动植物；
（六）在景物或者设施上刻划、涂污；
（七）乱扔垃圾，攀折树、竹、花、草；
（八）法律、法规禁止的其他行为。
-/

/- 景区内乱扔垃圾及刻划涂污禁令。风景名胜区内禁止乱扔垃圾，亦禁止在景物或者设施上刻划、涂污。 -/
def listedConductForbidden (inScenicArea littering markingOrStaining : Bool) : Bool :=
  inScenicArea && (littering || markingOrStaining)

theorem littering_in_area_forbidden (markingOrStaining : Bool) :
    listedConductForbidden true true markingOrStaining = true := by
  simp [listedConductForbidden]

example : listedConductForbidden true false true = true := by decide
example : listedConductForbidden false true true = false := by decide

end LocalLaw.«广东省».«惠州市».«惠州西湖风景名胜区保护条例»
