import Std

/- 《白山市城市户外广告和招牌设置管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2018-10-08，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
-/

namespace LocalLaw.«吉林省».«白山市».«白山市城市户外广告和招牌设置管理条例»

/- 原文
第十二条　下列情形禁止设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（三）妨碍居民正常生活，损害城市容貌或者建筑物、构筑物形象的；
（四）在国家机关、文物保护单位、名胜风景区等的建筑控制地带；
（五）可能危及建筑物、构筑物安全的；
（六）利用道路两侧的树木、绿化隔离带、绿篱的；
（七）法律、法规规定的其它禁止情形。
除经批准的自设广告外,禁止采用刻画、喷涂、胶贴等难以清除的方式进行广告宣传。
设置电子显示牌（屏）的，应当符合国家规定的噪声污染和光污染等相关标准。
-/

/- 第二款。禁止用难以清除的方式进行广告宣传，经批准的自设广告除外 -/
def Art12ProhibitedMethod (hardToRemove approved selfInstalled : Bool) : Bool :=
  hardToRemove && !(approved && selfInstalled)

theorem hardToRemoveAdvertisingProhibited (approved selfInstalled : Bool)
    (h : (approved && selfInstalled) = false) :
    Art12ProhibitedMethod true approved selfInstalled = true := by
  simp [Art12ProhibitedMethod, h]

example : Art12ProhibitedMethod true true false = true := by decide
example : Art12ProhibitedMethod true true true = false := by decide

/- 原文
第十五条　户外广告和招牌设置人是维护管理责任人，应当依照有关法律法规、技术规范、安全标准进行日常维护管理，负责户外广告和招牌的安全、牢固、整洁、美观。
设置人应当定期对户外广告和招牌进行安全检查。发现安全隐患的，设置人应当立即修复或者拆除。
设置人在设置、修复或者拆除户外广告和招牌期间，应当依照有关技术规范采取安全保障措施，并在施工现场的明显位置设置警示标志。
-/

/- 第二款即时处置。发现安全隐患后，设置人应当立即修复或者拆除 -/
def Art15ImmediateResponse (hazardFound repairedImmediately removedImmediately : Bool) : Bool :=
  !hazardFound || repairedImmediately || removedImmediately

theorem removalRequiredAbsentRepair (repairedImmediately removedImmediately : Bool)
    (h : repairedImmediately = false)
    (compliant : Art15ImmediateResponse true repairedImmediately removedImmediately = true) :
    removedImmediately = true := by
  simpa [Art15ImmediateResponse, h] using compliant

example : Art15ImmediateResponse true false true = true := by decide
example : Art15ImmediateResponse true false false = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市城市户外广告和招牌设置管理条例»
