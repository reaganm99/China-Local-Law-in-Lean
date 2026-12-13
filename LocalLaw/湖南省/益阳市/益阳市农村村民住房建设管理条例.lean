import Std

/- 《益阳市农村村民住房建设管理条例》
益阳市人民代表大会常务委员会 · 索引公布日 2021-11-08，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
-/

namespace LocalLaw.«湖南省».«益阳市».«益阳市农村村民住房建设管理条例»

/- 原文
第十条　农村村民一户只能拥有一处宅基地。每一户宅基地占地面积使用耕地不超过一百三十平方米，使用荒山荒地不超过二百一十平方米，使用原宅基地等其他土地不超过一百八十平方米。
-/

/- 宅基地数量和面积。每户最多一处宅基地；耕地、荒山荒地及其他土地适用三档面积上限。 -/
inductive LandKind where
  | cultivated | barren | other

def plotAreaLimit : LandKind → Nat
  | .cultivated => 130
  | .barren => 210
  | .other => 180

def withinPlotLimits (plotCount area : Nat) (kind : LandKind) : Bool :=
  decide (plotCount ≤ 1 ∧ area ≤ plotAreaLimit kind)

theorem cultivated_land_boundary :
    withinPlotLimits 1 130 .cultivated = true ∧ withinPlotLimits 1 131 .cultivated = false := by decide

example : withinPlotLimits 1 210 .barren = true := by decide
example : withinPlotLimits 2 180 .other = false := by decide

/- 原文
第十二条　允许进城落户的村民依法自愿有偿退出宅基地，鼓励农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅。
-/

/- 自愿有偿退出及闲置资源利用。进城落户村民可以依法自愿有偿退出宅基地；鼓励集体经济组织及成员盘活闲置宅基地或闲置住宅。 -/
def qualifiesForUrbanSettlementWithdrawal
    (settledInCity lawful voluntary compensated : Bool) : Bool :=
  settledInCity && lawful && voluntary && compensated

def idleReuseEncouraged (collectiveOrMember idlePlot idleDwelling : Bool) : Bool :=
  collectiveOrMember && (idlePlot || idleDwelling)

theorem withdrawal_requires_voluntariness :
    qualifiesForUrbanSettlementWithdrawal true true false true = false := rfl

example : qualifiesForUrbanSettlementWithdrawal true true true true = true := rfl
example : qualifiesForUrbanSettlementWithdrawal true true true false = false := rfl
example : idleReuseEncouraged true false true = true := rfl
example : idleReuseEncouraged true false false = false := rfl

end LocalLaw.«湖南省».«益阳市».«益阳市农村村民住房建设管理条例»
