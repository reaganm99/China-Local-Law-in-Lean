import Std

/- 《衡阳市扬尘污染防治条例》
衡阳市人民代表大会常务委员会 · 索引公布日 2020-10-25，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市扬尘污染防治条例»

/- 原文
第十八条　运输渣土、垃圾、煤炭、砂石、水泥等散装、流体物料的车辆应当采取密闭或者其他措施，防止物料遗撒造成扬尘污染，并按照城市管理主管部门和公安交通管理部门共同确定的路线及通行时间行驶。
-/

/- 散装、流体物料运输车辆扬尘防治。散装或流体物料运输车辆须采取密闭或其他防遗撒措施，并依共同确定的路线和时间行驶。 -/
def transportCompliant
    (coveredLoad sealed otherSpillPrevention followsRoute followsTime : Bool) : Bool :=
  !coveredLoad || ((sealed || otherSpillPrevention) && followsRoute && followsTime)

theorem coveredTransportNeedsRoute (otherSpillPrevention : Bool) :
    transportCompliant true true otherSpillPrevention false true = false := by
  simp [transportCompliant]

example : transportCompliant true false true true true = true := by decide
example : transportCompliant true true false true false = false := by decide

/- 原文
第二十七条　违反本条例规定，由生态环境主管部门按照下列规定处理：
（一）违反本条例第十一条规定，预拌混凝土和预拌砂浆生产企业未采取扬尘污染防治措施的，责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治；
（二）违反本条例第十五条规定，矿山企业或者石材加工经营者在矿产开采、石材加工中未采取扬尘污染防治措施的，责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治或者停工整治。
-/

/- 未采取扬尘措施的罚款与拒不改正后的整治。两类违法均责令改正并处二万元至二十万元的罚款；拒不改正时按主体类别适用停产或停工整治。 -/
inductive DustOffender where
  | readyMixProducer
  | miningOrStoneOperator

inductive DustRectification where
  | suspendProduction
  | suspendWork

def statutoryDustFine (amountYuan : Nat) : Bool :=
  decide (20000 ≤ amountYuan ∧ amountYuan ≤ 200000)

def dustRectificationApplicable
    (offender : DustOffender) (omittedMeasures refusedCorrection : Bool)
    (order : DustRectification) : Bool :=
  omittedMeasures && refusedCorrection &&
    match offender, order with
    | .readyMixProducer, .suspendWork => false
    | _, _ => true

theorem miningOrStoneRefusalAllowsEither (order : DustRectification) :
    dustRectificationApplicable .miningOrStoneOperator true true order = true := by
  cases order <;> rfl

example : statutoryDustFine 20000 && statutoryDustFine 200000 = true := by decide
example : statutoryDustFine 200001 = false := by decide
example : dustRectificationApplicable .readyMixProducer true true .suspendWork = false := by decide
example : dustRectificationApplicable .miningOrStoneOperator true false .suspendWork = false := by decide

end LocalLaw.«湖南省».«衡阳市».«衡阳市扬尘污染防治条例»


/- 《衡阳市扬尘污染防治条例》
衡阳市人民代表大会常务委员会 · 索引公布日 2020-10-25，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市扬尘污染防治条例».Extra10

/- 原文
第十条　施工单位在国土空间规划确定的建设用地范围内拆除房屋或者其他建（构）筑物时，除符合本条例第八条第一款的规定外，还应当采取下列扬尘污染防治措施：
（一）人口密集区及临街区域拆除作业，设置防护排架，并外挂符合标准的密目防尘网（布）；
（二）全程实行持续洒水或者喷淋方式进行湿法作业，但采取洒水或者喷淋可能导致危及施工安全的除外；
（三）采取爆破方式进行拆除的，爆破前采取内外洒水、喷淋等方式淋湿建（构）筑物，爆破后立即采取相应防尘措施。
-/

/- 建设用地拆除作业的扬尘防治义务（限第一、二项）。施工单位在规划确定的建设用地范围实施拆除时，人口密集区或临街区域适用第一项。第二项一般适用，条文所列措施可能危及施工安全时除外。第八条第一款独立适用。 -/
def demolitionDustDuties (inScopeRemoval denseArea streetFacing safetyRisk : Bool) :
    Bool × Bool :=
  (inScopeRemoval && (denseArea || streetFacing), inScopeRemoval && !safetyRisk)

theorem safetyExceptionPreservesDenseAreaDuty (streetFacing : Bool) :
    demolitionDustDuties true true streetFacing true = (true, false) := rfl

example : demolitionDustDuties true false true false = (true, true) := by decide
example : demolitionDustDuties false true true false = (false, false) := by decide

end LocalLaw.«湖南省».«衡阳市».«衡阳市扬尘污染防治条例».Extra10
