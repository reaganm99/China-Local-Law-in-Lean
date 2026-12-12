import Std

/- 《浙江省水污染防治条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
-/

namespace LocalLaw.«浙江省».«本级».«浙江省水污染防治条例»

/- 原文
第二十六条　产生生活污水的船舶，应当按照要求安装并使用生活污水收集、存储装置，产生的生活污水应当送交接收船舶或者岸上接收设施，不得向水体排放。
-/

/- 产生生活污水的船舶。船舶产生生活污水时，应按要求安装及使用收集存储装置，将污水送交接收船舶或岸上设施，并且不得向水体排放。 -/
def vesselSewageCompliant
    (generates installed used deliveredToVessel deliveredOnshore dischargedToWater : Bool) : Bool :=
  !generates || (installed && used && (deliveredToVessel || deliveredOnshore) && !dischargedToWater)

theorem dischargeToWaterViolatesVesselRule (installed used vessel shore : Bool) :
    vesselSewageCompliant true installed used vessel shore true = false := by
  cases installed <;> cases used <;> cases vessel <;> cases shore <;> rfl

example : vesselSewageCompliant true true true true false false = true := rfl
example : vesselSewageCompliant true true true false true false = true := rfl
example : vesselSewageCompliant true true true false false false = false := rfl

/- 原文
第四十七条　排污单位拒不履行县级以上人民政府或者生态环境主管部门作出的责令停产、停业、关闭或者停产整顿决定，继续违法生产的，县级以上人民政府可以作出停止或者限制向排污单位供水、供电的决定。
-/

/- 对拒不履行决定且继续违法生产的排污单位采取供水供电措施。拒不履行法定机关作出的停产、停业、关闭或停产整顿决定且继续违法生产时，县级以上人民政府可以决定停止或者限制供水、供电。 -/
inductive ProductionOrder where
  | stopProduction
  | suspendBusiness
  | close
  | suspendForRectification
  | other

def mayRestrictUtilities
    (order : ProductionOrder)
    (authorizedIssuer refusal continuedUnlawfulProduction countyOrHigherGovernment : Bool) : Bool :=
  authorizedIssuer && refusal && continuedUnlawfulProduction && countyOrHigherGovernment &&
    (match order with
     | .other => false
     | _ => true)

theorem utilityRestrictionRequiresContinuedUnlawfulProduction
    (order : ProductionOrder) (issuer refusal government : Bool) :
    mayRestrictUtilities order issuer refusal false government = false := by
  cases issuer <;> cases refusal <;> rfl

example : mayRestrictUtilities .close true true true true = true := rfl
example : mayRestrictUtilities .other true true true true = false := rfl
example : mayRestrictUtilities .close true false true true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省水污染防治条例»
