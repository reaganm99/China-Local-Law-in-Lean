import Std

/- 《鹰潭市大上清宫遗址保护管理规定》
鹰潭市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市大上清宫遗址保护管理规定»

/- 原文
第四条　大上清宫遗址按照依法划定和公布的区域确定保护范围和建设控制地带，实行分层次保护。
（一）保护范围共65334.2平方米：东侧以2017年发掘区最东侧隔梁一线为界，向北延伸至鹰厦铁路南缘，向南延伸至小路南缘；南侧以小路南缘为界，向东延伸至2017年发掘区最东侧隔梁一线，向西延伸至上清林场办公楼东侧外墙；西侧以上清林场办公楼、上清林场宿舍楼东侧外墙一线为界，向南延伸至南侧小路南缘，向北延伸至鹰厦铁路南缘；北侧东、西两端以鹰厦铁路南缘为界，北至鹰厦铁路以北240米处、瞭望塔以东山脊一线。
（二）建设控制地带共177784.8平方米：以保护范围为界,东延伸至伏魔殿以东30米处（边山东脊）；南延伸至天乙池、福地门（边山南脊）；西延伸至王家山东麓山脚；北延伸至鹰厦铁路以北240米处、瞭望塔以东山脊。
-/

/- 保护区域确定程序。保护范围和建设控制地带按依法划定并公布的区域确定。 -/
def article4 (lawfullyDemarcated : Bool) (published : Bool) : Bool := lawfullyDemarcated && published
theorem protectionAreaRequiresDesignationAndPublication : article4 true true = true := by decide
example : article4 true true = true := by decide
example : article4 true false = false := by decide

/- 原文
第六条　在大上清宫遗址的建设控制地带内，禁止从事下列活动：
（一）建设污染大上清宫遗址及其环境的设施；
（二）存放易燃、易爆、易腐蚀等危及大上清宫遗址安全的物品；
（三）殡葬、祭祀活动；
（四）其他可能影响大上清宫遗址安全及其环境的活动。
-/

/- 建设控制地带第一、三项。在建设控制地带禁止建设污染遗址及环境的设施，也禁止殡葬、祭祀活动。 -/
def article6 (controlZone : Bool) (pollutingFacility : Bool) (funeralOrSacrifice : Bool) : Bool := controlZone && (pollutingFacility || funeralOrSacrifice)
theorem controlZoneProhibitions : article6 true false true = true := by decide
example : article6 true false true = true := by decide
example : article6 false true true = false := by decide

end LocalLaw.«江西省».«鹰潭市».«鹰潭市大上清宫遗址保护管理规定»
