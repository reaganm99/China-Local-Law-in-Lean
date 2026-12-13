import Std

/- 《三明市城市养犬管理条例》
三明市人民代表大会常务委员会 · 索引公布日 2023-04-07，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
-/

namespace LocalLaw.«福建省».«三明市».«三明市城市养犬管理条例»

/- 原文
第二条　本市行政区域内城市建成区的养犬行为及其相关管理活动，适用本条例。
军用、警用、导盲等工作犬以及动物园、专业表演团体、教学科研机构等单位饲养的特定用途犬只管理，不适用本条例。
-/

/- 第二条适用范围及例外。本市行政区域内城市建成区养犬及相关管理活动适用条例，工作犬和规定单位饲养的特定用途犬只管理除外 -/
def dogActivityCovered
    (inCity inBuiltUpArea dogActivity managesWorkingDog managesInstitutionalSpecialDog : Bool) : Bool :=
  inCity && inBuiltUpArea && dogActivity && !managesWorkingDog && !managesInstitutionalSpecialDog

theorem coveredDogActivityExcludesSpecialManagement
    {inCity inBuiltUpArea dogActivity managesWorkingDog managesInstitutionalSpecialDog : Bool}
    (h : dogActivityCovered inCity inBuiltUpArea dogActivity
      managesWorkingDog managesInstitutionalSpecialDog = true) :
    inCity = true ∧ inBuiltUpArea = true ∧ dogActivity = true ∧
      managesWorkingDog = false ∧ managesInstitutionalSpecialDog = false := by
  simpa [dogActivityCovered, Bool.and_eq_true, and_assoc] using h

example : dogActivityCovered true true true false false = true := by decide
example : dogActivityCovered true true true true false = false := by decide
example : dogActivityCovered true true true false true = false := by decide
example : dogActivityCovered true false true false false = false := by decide

/- 原文
第十七条　下列场所或者区域，禁止携带犬只进入：
（一）党政机关、事业单位办公场所；
（二）医疗机构、教育机构、金融机构；
（三）图书馆、博物馆、美术馆、科技馆、展览馆、体育场馆、影剧院、歌舞厅、游乐场等公共文化体育娱乐场所；
（四）社区、住宅小区内的公共健身场所、游乐场所；
（五）宾馆、商场、室内餐饮场所和农贸市场；
（六）除出租（网约）车以外的其他公共交通工具以及候车（机、船）室；
（七）烈士陵园、文物保护单位；
（八）法律法规规定或者城市管理部门根据需要临时划定的其他场所或者区域。
为犬只开设的专门服务场所或者区域不受前款规定限制。
禁止上学、放学期间在中小学和幼儿园校门口周边五十米内道路携犬逗留。
-/

/- 第十七条前两款场所限制。禁止携带犬只进入首款所列场所，犬只专门服务场所不受该款限制；出租车和网约车不在第六项交通工具范围内 -/
def barsEntryWithDog (otherwiseListed publicTransport taxiOrRideHailing
    dedicatedDogService : Bool) : Bool :=
  (otherwiseListed || (publicTransport && !taxiOrRideHailing)) && !dedicatedDogService

theorem ordinaryPublicTransportBarsDogs (otherwiseListed : Bool) :
    barsEntryWithDog otherwiseListed true false false = true := by
  simp [barsEntryWithDog]

example : barsEntryWithDog false true false false = true := by decide
example : barsEntryWithDog false true true false = false := by decide
example : barsEntryWithDog true false false true = false := by decide

end LocalLaw.«福建省».«三明市».«三明市城市养犬管理条例»
