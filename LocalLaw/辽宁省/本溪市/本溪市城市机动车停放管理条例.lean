import Std

/- 《本溪市城市机动车停放管理条例》
本溪市人民代表大会常务委员会 · 索引公布日 2016-05-25，施行日 2011-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市城市机动车停放管理条例»

/- 原文
第十二条　停车场的设计方案应当征求市公安交通管理部门和消防部门的意见，经市规划建设行政主管部门审批后，方可进行施工。
-/

/- 停车场设计方案的施工前置条件。征求公安交通管理部门和消防部门意见，并经市规划建设行政主管部门审批后方可施工 -/
def constructionPrerequisites (trafficConsulted fireConsulted planningApproved : Bool) : Bool :=
  trafficConsulted && fireConsulted && planningApproved

theorem noConstructionWithoutFireConsultation (trafficConsulted planningApproved : Bool) :
    constructionPrerequisites trafficConsulted false planningApproved = false := by
  simp [constructionPrerequisites]

example : constructionPrerequisites true true true = true := by decide
example : constructionPrerequisites true true false = false := by decide

/- 原文
第二十五条　住宅区停车位不够时，物业服务企业或者房屋管理单位可以在机动车停放管理机构的指导下划定露天停车泊位,个人不得擅自施划停车泊位。
-/

/- 住宅区露天停车泊位。住宅区车位不足时，物业服务企业或房屋管理单位可在机动车停放管理机构指导下划定露天泊位 -/
inductive ParkingMarker where
  | propertyService | housingManager | individual
  deriving DecidableEq

def mayMarkOutdoorSpaces (marker : ParkingMarker) (shortage guided : Bool) : Bool :=
  shortage && guided &&
    (decide (marker = .propertyService) || decide (marker = .housingManager))

theorem individualCannotMarkSpaces (shortage guided : Bool) :
    mayMarkOutdoorSpaces .individual shortage guided = false := by
  simp [mayMarkOutdoorSpaces]

example : mayMarkOutdoorSpaces .housingManager true true = true := by decide
example : mayMarkOutdoorSpaces .propertyService true false = false := by decide

/- 原文
第三十条　下列区域不得设置道路临时停车泊位：
（一）消防通道和盲道；
（二）道路交叉口和学校出入口五十米、公共交通站点前后三十米范围内；
（三）法律法规规定其他不宜设置的路段。
-/

/- 各类禁设道路临时停车泊位区域。消防通道、盲道、交叉口或学校出入口五十米内、公交站前后三十米内及法规另定路段均禁设 -/
def distanceWithin (distance : Option Nat) (limit : Nat) : Bool :=
  match distance with
  | none => false
  | some metres => decide (metres ≤ limit)

def prohibitedTemporaryBay (fireLane tactilePath otherProhibited : Bool)
    (junction schoolEntrance transitStop : Option Nat) : Bool :=
  fireLane || tactilePath || distanceWithin junction 50 ||
    distanceWithin schoolEntrance 50 || distanceWithin transitStop 30 || otherProhibited

theorem transitDistanceSuffices (junction schoolEntrance : Option Nat) (metres : Nat)
    (within : metres ≤ 30) :
    prohibitedTemporaryBay false false false junction schoolEntrance (some metres) = true := by
  simp [prohibitedTemporaryBay, distanceWithin, within]

example : prohibitedTemporaryBay false false false none (some 50) (some 31) = true := by decide
example : prohibitedTemporaryBay false false false (some 51) (some 51) (some 31) = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市城市机动车停放管理条例»


/- 《本溪市城市机动车停放管理条例》
本溪市人民代表大会常务委员会 · 索引公布日 2016-05-25，施行日 2011-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市城市机动车停放管理条例».Extra21

/- 原文
第二十一条　公共停车场内禁止装载易燃、易爆、有毒、有害等危险物品和垃圾、渣土的车辆停放。
-/

/- 公共停车场禁停范围。装载危险物品、垃圾或渣土的车辆在公共停车场不得停放。 -/
def publicParkingProhibition (publicLot hazardousCargo garbage spoil : Bool) : Bool :=
  publicLot && (hazardousCargo || garbage || spoil)
theorem publicParkingProhibitionIff (publicLot hazardousCargo garbage spoil : Bool) :
    publicParkingProhibition publicLot hazardousCargo garbage spoil = true ↔
    publicLot = true ∧ (hazardousCargo = true ∨ garbage = true ∨ spoil = true) := by
  simp [publicParkingProhibition, Bool.and_eq_true, Bool.or_eq_true, or_assoc]
example : publicParkingProhibition true false true false = true := by decide
example : publicParkingProhibition false true false false = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市城市机动车停放管理条例».Extra21
