import Std

/- 《西安市出租汽车管理条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-07-05，施行日 2024-07-05
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
-/

namespace LocalLaw.«陕西省».«西安市».«西安市出租汽车管理条例»

/- 原文
第十五条　中标人凭中标确认书，办理车辆牌照、道路运输经营许可证和出租汽车道路运输证等相关营运手续。
-/

/- 中标确认书办理营运手续。中标人凭确认书办理车辆牌照及所列运输营运许可证件 -/
def taxiBidConfirmationProcedure (winningBidder bidConfirmationDocument vehicleRegistration roadTransportBusinessPermit taxiTransportCertificate : Bool) : Bool :=
  winningBidder && bidConfirmationDocument && (vehicleRegistration || roadTransportBusinessPermit || taxiTransportCertificate)

theorem taxiBidConfirmationProcedureBoundary :
    taxiBidConfirmationProcedure true true true true true = true ∧ taxiBidConfirmationProcedure true false true true true = false := by decide

example : taxiBidConfirmationProcedure true true true true true = true := by decide
example : taxiBidConfirmationProcedure true false true true true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市出租汽车管理条例»
