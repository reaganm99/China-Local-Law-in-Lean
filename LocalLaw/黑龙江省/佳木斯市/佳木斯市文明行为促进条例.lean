import Std

/- 《佳木斯市文明行为促进条例》
佳木斯市人民代表大会常务委员会 · 索引公布日 2021-08-23，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市文明行为促进条例»

/- 原文
第十二条　在生活文明行为方面，遵守下列行为规范：
（一）装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动，应当遵守有关规定，避免干扰周边居民正常生活；
（二）不违反规定燃放烟花爆竹；
（三）不在住宅小区楼道等公共区域堆放物品，不占用公共绿地，不在公共区域或者禁养区域饲养家禽和家畜；
（四）不私接管线，不乱搭乱建，不进行影响楼体安全的装修；
（五）不堵塞他人车库，不占用他人停车位，不占用、堵塞、封闭消防车通道；
（六）不在室外摆放、悬挂有碍观瞻或者危害公共安全的物品；
（七）不在建筑内的公用通道、楼梯间、安全出口等区域为电动车充电；
（八）减少生活垃圾产生量，按规定分类投放；
（九）文明饲养宠物，做好安全防护及防噪措施，不干扰他人正常生活，不携带犬只(导盲犬、搜救犬等工作犬除外)等宠物乘坐公共汽车、进入人员密集公共场所，不虐待、遗弃宠物；
（十）携犬出户时挂犬牌、束犬链，主动清理犬只排泄物；
（十一）抵制黄赌毒、封建迷信、邪教等活动；
（十二）其他生活文明行为规范。
-/

/- 第九项携带宠物。工作犬适用例外 -/
def petCarriageProhibited (onBus inCrowdedPublicPlace carryingPet exemptWorkingDog : Bool) : Bool :=
  (onBus || inCrowdedPublicPlace) && carryingPet && !exemptWorkingDog

theorem workingDogExempt (inCrowdedPublicPlace : Bool) :
    petCarriageProhibited true inCrowdedPublicPlace true true = false := by
  rfl

example : petCarriageProhibited false true true false = true := by decide
example : petCarriageProhibited true false true true = false := by decide

/- 原文
第三十条　违反本条例规定有下列行为之一的，由公安机关交通管理部门按照下列规定予以处罚：
擅自设置停车障碍，私占公共停车位的，责令限期清除；逾期不清除的，处200元罚款。
行人有不遵守交通标志、标线、信号灯、翻越护栏、不走人行横道等违反法律、法规、规章关于道路通行规定的行为的，处以警告或者20元罚款。
-/

/- 第一类停车处罚。擅设停车障碍私占公共停车位，责令限期清除，逾期未清除处二百元罚款 -/
def parkingFine (unauthorizedObstruction occupyingPublicSpace missedRemovalDeadline : Bool) : Option Nat :=
  if unauthorizedObstruction && occupyingPublicSpace && missedRemovalDeadline then
    some 200
  else
    none

theorem fineRequiresMissedRemovalDeadline (obstruction occupation : Bool)
    (h : parkingFine obstruction occupation false = some 200) : False := by
  cases obstruction <;> cases occupation <;> simp [parkingFine] at h

example : parkingFine true true true = some 200 := by decide
example : parkingFine true true false = none := by decide

end LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市文明行为促进条例»
