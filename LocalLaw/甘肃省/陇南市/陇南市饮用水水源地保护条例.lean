import Std

/- 《陇南市饮用水水源地保护条例》
陇南市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
-/

namespace LocalLaw.«甘肃省».«陇南市».«陇南市饮用水水源地保护条例»

/- 原文
第十一条　集中式饮用水水源地是指进入输水管网送到用户，并且供水人口一般在一千人以上的在用、备用和规划饮用水水源地。
-/

/- 集中式水源通常认定条件。对在用、备用或规划水源，集中式通常要求通过输水管网服务用户且供水人口不少于一千。 -/
def typicalCentralWaterSource (listedStatus : Bool) (networkDelivery : Bool) (population : Nat) : Bool :=
  listedStatus && (networkDelivery && decide (1000 ≤ population))

theorem typicalCentralWaterSource_conditions (listedStatus : Bool) (networkDelivery : Bool) (population : Nat) :
    typicalCentralWaterSource listedStatus networkDelivery population = true ↔ listedStatus = true ∧ networkDelivery = true ∧ 1000 ≤ population := by
  simp [typicalCentralWaterSource]

example : typicalCentralWaterSource true true 1000 = true := by decide

example : typicalCentralWaterSource true true 999 = false := by decide

/- 原文
第十七条　在饮用水水源一级保护区、二级保护区以及准保护区内不得实施《中华人民共和国生态环境法典》等法律、法规规定的禁止性行为。
-/

/- 保护区禁止规则适用。三个级别的保护区都适用法定禁止性行为规定。 -/
def waterProtectionBan (primary : Bool) (secondary : Bool) (quasi : Bool) (statutoryBan : Bool) : Bool :=
  (primary || (secondary || quasi)) && statutoryBan

theorem waterProtectionBan_conditions (primary : Bool) (secondary : Bool) (quasi : Bool) (statutoryBan : Bool) :
    waterProtectionBan primary secondary quasi statutoryBan = true ↔ (primary = true ∨ secondary = true ∨ quasi = true) ∧ statutoryBan = true := by
  simp [waterProtectionBan]

example : waterProtectionBan false false true true = true := by decide

example : waterProtectionBan false true false false = false := by decide

/- 原文
第二十条　分散式饮用水水源地是指供水人口一般在一千人以下的在用、备用和规划饮用水水源地。
分散式饮用水水源地包含地表水水源、地下水水源和其他等类型，地表水水源主要包括河流、湖库（坑、塘）、山涧水、集水池等类型，地下水水源主要包括井水、泉水等类型。
-/

/- 分散式水源通常认定条件。在用、备用和规划水源的供水人口通常在一千人以下。 -/
def typicalDispersedWaterSource (listedStatus : Bool) (population : Nat) : Bool :=
  listedStatus && decide (population ≤ 1000)

theorem typicalDispersedWaterSource_conditions (listedStatus : Bool) (population : Nat) :
    typicalDispersedWaterSource listedStatus population = true ↔ listedStatus = true ∧ population ≤ 1000 := by
  simp [typicalDispersedWaterSource]

example : typicalDispersedWaterSource true 1000 = true := by decide

example : typicalDispersedWaterSource true 1001 = false := by decide

/- 原文
第二十三条　分散式饮用水水源地按照水源类型划定保护范围。
河流型水源地取水口上游不小于一千米，下游不小于一百米，两岸纵深不小于五十米，但是不超过集雨范围。
湖库型水源地取水口半径二百米范围的区域，但是不超过集雨范围。
水窖水源保护集水场地区域。
井水、泉水等水源地取水口周边三十米至五十米范围。
-/

/- 河流型保护范围划定。河流型保护范围须达到三个距离下界且不得超过集雨范围。 -/
def riverProtectionExtent (upstream : Nat) (downstream : Nat) (bankDepth : Nat) (withinCatchment : Bool) : Bool :=
  decide (1000 ≤ upstream) && (decide (100 ≤ downstream) && (decide (50 ≤ bankDepth) && withinCatchment))

theorem riverProtectionExtent_conditions (upstream : Nat) (downstream : Nat) (bankDepth : Nat) (withinCatchment : Bool) :
    riverProtectionExtent upstream downstream bankDepth withinCatchment = true ↔ 1000 ≤ upstream ∧ 100 ≤ downstream ∧ 50 ≤ bankDepth ∧ withinCatchment = true := by
  simp [riverProtectionExtent]

example : riverProtectionExtent 1000 100 50 true = true := by decide

example : riverProtectionExtent 1000 100 50 false = false := by decide

example : riverProtectionExtent 1000 99 50 true = false := by decide

/- 原文
第二十五条　分散式饮用水水源地保护范围参照集中式饮用水水源保护区设立隔离设施、警示标志等。
河流取水口周围一百米及上游五百米处，湖库周围五百米处应当设立隔离防护设施或者标志。
联村、联片或者单村取水井水周围一百米处应当设立隔离防护设施或者标志；泉水周围一百米及上游五百米处应当修建栅栏等隔离防护设施，泉水旁设简易导流沟。
-/

/- 设置隔离防护设施或标志。对本条允许采用隔离防护设施或标志的指定地点，设置两者之一即可满足形式要求。 -/
def waterProtectionMarking (eligibleSite : Bool) (barrier : Bool) (sign : Bool) : Bool :=
  eligibleSite && (barrier || sign)

theorem waterProtectionMarking_conditions (eligibleSite : Bool) (barrier : Bool) (sign : Bool) :
    waterProtectionMarking eligibleSite barrier sign = true ↔ eligibleSite = true ∧ (barrier = true ∨ sign = true) := by
  simp [waterProtectionMarking]

example : waterProtectionMarking true false true = true := by decide

example : waterProtectionMarking true false false = false := by decide

/- 原文
第三十五条　对饮用水水源地内不能确定责任人的污染源，先由所在地县（区）人民政府组织有关部门和单位予以治理，由此产生的费用由确定后的污染责任人承担。
-/

/- 污染源先行治理。水源地内污染源的责任人不能确定时，由所在地县（区）人民政府组织治理。 -/
def countyOrganizesWaterCleanup (sourceInsideProtectedWaterSite : Bool) (responsiblePartyKnown : Bool) : Bool :=
  sourceInsideProtectedWaterSite && !responsiblePartyKnown

theorem countyOrganizesWaterCleanup_conditions (sourceInsideProtectedWaterSite : Bool) (responsiblePartyKnown : Bool) :
    countyOrganizesWaterCleanup sourceInsideProtectedWaterSite responsiblePartyKnown = true ↔ sourceInsideProtectedWaterSite = true ∧ responsiblePartyKnown = false := by
  simp [countyOrganizesWaterCleanup]

example : countyOrganizesWaterCleanup true false = true := by decide

example : countyOrganizesWaterCleanup true true = false := by decide

end LocalLaw.«甘肃省».«陇南市».«陇南市饮用水水源地保护条例»
