import Std

/- 《辽源市柞蚕产业发展条例》
辽源市人民代表大会常务委员会 · 索引公布日 2022-08-08，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市柞蚕产业发展条例»

/- 原文
第十八条　任何单位和个人不得在蚕场内进行下列破坏蚕场的行为：
（一）开垦、采石、挖沙、取土、建坟、放牧、砍柴、搂草、刨柞树根等；
（二）侵占、毁坏蚕场及蚕场基础设施；
（三）排放废水、废气，倾倒、堆放固体废物及其他有毒有害物质；
（四）蚕期内喷洒非利蚕类农药；
（五）非生产用机动车进入蚕场；
（六）餐饮、烧烤、露营等损害蚕场环境的活动；
（七）法律、法规禁止的其他行为。
-/

/- 蚕场破坏行为禁令的部分列举。对任何主体，在蚕场内开采石料、挖沙、侵占设施或驾驶非生产机动车进入触发禁令。 -/
def groundProtectionBan (inGround quarry sand occupy nonProductionVehicle : Bool) : Bool := inGround && (quarry || sand || occupy || nonProductionVehicle)

theorem groundProtectionBanRule (q s o v : Bool) : groundProtectionBan false q s o v = false := rfl

example : groundProtectionBan true false true false false = true := by decide
example : groundProtectionBan false true true true true = false := by decide

/- 原文
第二十五条　蚕场可以因地制宜，结合土壤、气候、生态环境等自然因素，林下间作药材、山野菜、食用菌等经济作物，实行多种经营增产增收。
-/

/- 林下间作的列举作物。结合当地自然条件，列示药材、山野菜及食用菌三种间作对象。 -/
def listedIntercrop (localConditions herbs wildVegetables edibleFungi : Bool) : Bool := localConditions && (herbs || wildVegetables || edibleFungi)

theorem listedIntercropRule (h w e : Bool) : listedIntercrop false h w e = false := rfl

example : listedIntercrop true false true false = true := by decide
example : listedIntercrop false true true true = false := by decide

/- 原文
第二十七条　完善柞蚕产品存储设施建设，研究推广适合柞蚕产品存储的新方法、新技术，延长柞蚕产品的供应期。
-/

/- 存储安排。将完善存储设施、研究并推广适合的存储技术作为本条列举安排。 -/
def storageMeasures (facilities research promote : Bool) : Bool := facilities && research && promote

theorem storageMeasuresRule (f r : Bool) : storageMeasures f r false = false := by simp [storageMeasures]

example : storageMeasures true true true = true := by decide
example : storageMeasures true false true = false := by decide

end LocalLaw.«吉林省».«辽源市».«辽源市柞蚕产业发展条例»
