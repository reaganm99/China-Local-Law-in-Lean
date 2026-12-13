import Std

/- 《昭通市城市管理条例》
昭通市人民代表大会常务委员会 · 索引公布日 2018-04-23，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
-/

namespace LocalLaw.«云南省».«昭通市».«昭通市城市管理条例»

/- 原文
第三条　本条例所称城市管理，包括城市建设、市政公用设施、市容与环境卫生、道路交通等公共事务的管理和监督。
-/

/- 列举的管理监督事项，编号依次为城市建设、市政公用设施、市容与环境卫生、道路交通。按本条列明事项分类 -/
def listedUrbanAffair (x : Nat) : Bool :=
  x == 0 || x == 1 || x == 2 || x == 3

theorem listedUrbanAffairExcludesOther : listedUrbanAffair 4 = false := by decide

example : listedUrbanAffair 3 = true := by decide
example : listedUrbanAffair 5 = false := by decide

/- 原文
第七条　市、县两级人民政府应当严格执行批准的城市规划，建设城市道路、停车场、公交站点和出租汽车停靠点、绿地、环境卫生设施、公厕、户外广告专栏、人行过街设施、消防设施、无障碍设施、应急避难场所等市政公用设施，并设置规范的标识标牌。
新建城市道路时，供排水、电力、通信、燃气、有线电视、消防、治安监控等涉及的各种管线和绿化、路灯、交通信号装置、标识标牌等各种设施应当与城市道路同步规划、同步建设、同步投入使用。
新建城市管线应当埋地敷设，已建的架空管线应当逐步改造入地或者采取隐蔽措施。
-/

/- 新建道路配套设施同步要求。各项条件同时满足 -/
def roadFacilityTiming (plannedTogether builtTogether openedTogether : Bool) : Bool := plannedTogether && builtTogether && openedTogether

theorem roadFacilityTimingRequiresFirst (builtTogether openedTogether : Bool) :
    roadFacilityTiming false builtTogether openedTogether = false := by rfl

example : roadFacilityTiming true true true = true := by decide
example : roadFacilityTiming false true true = false := by decide

/- 原文
第十四条　城市市容与环境卫生工作实行责任制。
（一）环境卫生管理部门是城市道路、广场等公共区域的市容与环境卫生责任人；
（二）建筑物、构筑物或者其他设施、场所的所有权人是市容与环境卫生责任人。所有权人与使用人、管理人之间约定市容与环境卫生管理责任的，从其约定；
（三）临街门店的经营者与环境卫生管理部门是门店和门前人行道的市容与环境卫生共同责任人。
-/

/- 设施场所卫生责任归属。有约定时从约定，否则由所有权人负责 -/
def facilitySanitationParty (owner : Nat) (agreement : Option Nat) : Nat :=
  agreement.getD owner

theorem ownerWithoutAgreement (owner : Nat) : facilitySanitationParty owner none = owner := rfl

example : facilitySanitationParty 1 none = 1 := by decide
example : facilitySanitationParty 1 (some 2) ≠ 1 := by decide

/- 原文
第二十八条　住房和城乡建设行政主管部门、公安交通管理部门应当结合城区道路状况、交通流量和停车实际需求，对部分路段施划停车泊位和摩托车、非机动车停放点，在不影响行人安全通行的人行道上设置摩托车、非机动车停放点。
-/

/- 人行道设置摩托车和非机动车停放点部分。各项条件同时满足 -/
def sidewalkParking (safePedestrianPassage motorcycleOrNonmotorVehicle : Bool) : Bool := safePedestrianPassage && motorcycleOrNonmotorVehicle

theorem sidewalkParkingRequiresFirst (motorcycleOrNonmotorVehicle : Bool) :
    sidewalkParking false motorcycleOrNonmotorVehicle = false := by rfl

example : sidewalkParking true true = true := by decide
example : sidewalkParking false true = false := by decide

/- 原文
第四十条　违反本条例第二十二条规定的，由城市管理综合行政执法部门责令停止违法行为，处1000元以上5000元以下罚款；
-/

/- 第二十二条违法的罚款区间。金额在一千至五千元之间并包含端点 -/
def article22Fine (yuan : Nat) : Bool := decide (1000 ≤ yuan ∧ yuan ≤ 5000)

theorem fineEndpoints : article22Fine 1000 = true ∧ article22Fine 5000 = true := by decide

example : article22Fine 3000 = true := by decide
example : article22Fine 5001 = false := by decide

end LocalLaw.«云南省».«昭通市».«昭通市城市管理条例»
