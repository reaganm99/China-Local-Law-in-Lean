import Std

/-
《重庆市养犬管理条例》 · 2022年12月14日通过，2026年7月30日修正，修正决定自2026年8月15日起施行
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
市公安局原文及市人大常委会第140号公告（本次修正未改第十六、二十六条）
https://gaj.cq.gov.cn/zwgk/zfxxgkml/zcwj/dfxfg/202507/t20250723_14838390.html
https://www.cqrd.gov.cn/web/article/1532466088960069632/web/content_1532466088960069632.html
-/

namespace LocalLaw.«重庆市».«养犬»

/- 原文 · 第十六条
第十六条　重点管理区内养犬人、一般管理区内单位养犬人，在申请养犬登记前应当按照规定通过电子标识植入或者生物技术识别等方式进行犬只个体识别。
犬只个体识别的具体办法由市公安机关另行制定。
-/

/- 第十六条第一款。管理区已由外部确定，养犬人拟申请养犬登记。
只判断本条列出的主体范围，不据此推断其他人的登记或免疫义务。 -/
inductive Zone where
  | key
  | general
  deriving DecidableEq

def needsIdentification (zone : Zone) (isUnit : Bool) : Prop :=
  zone = .key ∨ (zone = .general ∧ isUnit = true)

theorem identityScope (zone : Zone) (isUnit : Bool) :
    ¬ needsIdentification zone isUnit ↔ zone = .general ∧ isUnit = false := by
  cases zone <;> cases isUnit <;> simp [needsIdentification]

example : needsIdentification .key false := Or.inl rfl

/- 原文 · 第二十六条
第二十六条　养犬人和管理人不得有下列行为：
（一）携犬进入机关、医院、学校、幼儿园、托育机构、疗养院、少年儿童活动场所、候车（机、船）室、娱乐场所、体育场馆、博物馆、文物保护单位、宗教场所、图书馆、影剧院以及设有禁止携犬进入标识的宾馆、餐饮场所、商场、公园、风景名胜区等公共场所；
（二）携犬乘坐除小型出租汽车以外的公共交通工具，或者未征得驾驶员、同车其他乘客同意携犬乘坐小型出租汽车；
（三）放任、驱使犬只恐吓、攻击他人或者损毁他人财物；
（四）将一般管理区饲养的烈性犬、攻击性犬带入重点管理区；
（五）饲养有严重伤人记录的犬只；
（六）重点管理区携犬出户不系犬绳或者不佩戴犬牌，所系犬绳长度超过1.5米；
（七）饲养烈性犬、攻击性犬、大型犬，未进行栓养、圈养，或者未在显著位置张贴警示标牌；
（八）携烈性犬、攻击性犬、大型犬出户未采取装入犬笼或者加戴嘴套的防护措施；
（九）遗弃饲养犬只；
（十）占用公共区域饲养犬只；
（十一）在住宅区内违法从事犬只养殖、出售、诊疗、寄养、培训、理容、收留等活动，扰乱公共秩序；
（十二）放任犬吠干扰他人正常生活；
（十三）犬只在公共场所产生的粪便不立即清除，影响市容环境卫生。
养犬人、管理人有前款第一项至第十二项行为的，任何单位和个人可以向公安机关投诉、举报；有前款第十三项行为的，可以向城市管理部门投诉、举报。公安机关、城市管理部门应当依法及时处理。
-/

/- 第二十六条第一款第六项。假定是本条例调整的养犬人或管理人携犬出户。
none 为未系绳，some cm 为精确整厘米绳长，不对非整厘米实测值向下取整。
本项三个禁止情形分别为未系绳、未佩牌、所系犬绳过长。 -/
def violation (zone : Zone) (tag : Bool) (leash : Option Nat) : Prop :=
  zone = .key ∧ (leash = none ∨ tag = false ∨ ∃ cm, leash = some cm ∧ 150 < cm)

theorem leashAndTag (tag : Bool) (leash : Option Nat) :
    ¬ violation .key tag leash ↔ tag = true ∧ ∃ cm, leash = some cm ∧ cm ≤ 150 := by
  cases tag <;> cases leash <;> simp [violation]

example : ¬ violation .key true (some 150) := by simp [violation]
example : violation .key false (some 150) := by simp [violation]
example : violation .key true (some 151) := by simp [violation]

end LocalLaw.«重庆市».«养犬»


/- 《重庆市养犬管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
-/

namespace LocalLaw.«重庆市».«本级».«重庆市养犬管理条例».Extra36

/- 原文
第三十六条　犬只收容留检场所的无主犬只，经检疫合格的，可以由符合养犬条件的养犬人领养，但不得领养其曾经放弃饲养或者被没收的犬只。
-/

/- 收容犬领养限制。检疫合格无主犬可由合格养犬人领养，曾放弃饲养或被没收的原犬不得领养。 -/
def shelterDogAdoptable (ownerless quarantinedEligible eligibleAdopter previouslyAbandoned previouslyConfiscated : Bool) : Bool :=
  ownerless && quarantinedEligible && eligibleAdopter && !previouslyAbandoned && !previouslyConfiscated
theorem shelterDogAdoptionIff (previouslyAbandoned previouslyConfiscated : Bool) :
    shelterDogAdoptable true true true previouslyAbandoned previouslyConfiscated = true ↔
    previouslyAbandoned = false ∧ previouslyConfiscated = false := by
  cases previouslyAbandoned <;> cases previouslyConfiscated <;> decide
example : shelterDogAdoptable true true true false false = true := by decide
example : shelterDogAdoptable true true true false true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市养犬管理条例».Extra36
