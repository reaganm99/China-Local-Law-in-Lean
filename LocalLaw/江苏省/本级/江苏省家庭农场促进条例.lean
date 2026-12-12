import Std

/- 《江苏省家庭农场促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
-/

namespace LocalLaw.«江苏省».«本级».«江苏省家庭农场促进条例»

/- 原文
第九条　土地经营权流转的方式、期限、价款以及相关投资补偿、违约责任、期满续约等具体内容，由流转双方依法平等协商确定并签订土地经营权流转合同。
农业农村部门应当推广使用国家和省发布的土地经营权流转合同示范文本。
-/

/- 土地经营权流转双方确定具体内容的程序。双方依法平等协商确定具体内容并签订流转合同。 -/
def transferProcedureComplete (agreedByLawfulEqualNegotiation signedContract : Bool) : Bool :=
  agreedByLawfulEqualNegotiation && signedContract

theorem unsignedTransferProcedureIncomplete (agreedByLawfulEqualNegotiation : Bool) :
    transferProcedureComplete agreedByLawfulEqualNegotiation false = false := by
  simp [transferProcedureComplete]

example : transferProcedureComplete true true = true := by decide
example : transferProcedureComplete true false = false := by decide

/- 原文
第二十八条　家庭农场按照规定享受税收、有关行政事业性收费减免的优惠政策。
税务等有关部门应当为家庭农场办理涉税、减费事项提供便利。
-/

/- 家庭农场税收与有关行政事业性收费减免。两类优惠分别以适用规定为依据。 -/
def familyFarmRelief (meetsTaxRules meetsFeeRules : Bool) : Bool × Bool :=
  (meetsTaxRules, meetsFeeRules)

theorem feeReliefFollowsApplicableRules (meetsTaxRules : Bool) :
    (familyFarmRelief meetsTaxRules true).2 = true := by rfl

example : familyFarmRelief true false = (true, false) := by decide
example : familyFarmRelief false true = (false, true) := by decide

end LocalLaw.«江苏省».«本级».«江苏省家庭农场促进条例»
