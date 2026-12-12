import Std

/- 《浙江省建筑业管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2014-11-28
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
-/

namespace LocalLaw.«浙江省».«本级».«浙江省建筑业管理条例»

/- 原文
第八条　业主发包建设工程采取招标或协议的方式。国有和集体所有制单位投资或参与投资的建设工程的发包，除国家和省另有规定外，一律实行招标。
业主发包建设工程，应当按规定选择资质符合工程要求的承包商。国有资金投资或参与投资的建设工程实行工程总承包的，应当在总承包招标文件或合同中明确可分包的范围、内容和分包商的资质条件、选择方式及程序。
业主发包建设工程，不得向承包商指定分包单位。
-/

/- 国有或集体单位参与投资建设工程的发包方式。国家和省均无另行规定时，国有或集体所有制单位投资或参与投资触发招标要求。 -/
def requiresTender (stateInvestment collectiveInvestment nationalException provincialException : Bool) : Bool :=
  (stateInvestment || collectiveInvestment) && !nationalException && !provincialException

theorem collectiveInvestmentRequiresTender (stateInvestment : Bool) :
    requiresTender stateInvestment true false false = true := by
  cases stateInvestment <;> decide

example : requiresTender true false false false = true := by decide
example : requiresTender true true false true = false := by decide
example : requiresTender false false false false = false := by decide

/- 原文
第十九条　具有总包资格的承包商可按规定将建设工程分包给具有相应资质条件的单位；但是，除总承包合同中约定的分包外，必须经业主认可。总包商对业主负责，分包商对总包商负责。总包商和分包商就分包工程对业主承担连带责任。
总包商将建设工程分包给其他单位后，应对分包的工程进行全面有效管理。
分包商不得将建设工程再分包。
禁止将承包的建设工程倒手转包。
-/

/- 总包商将建设工程分包给其他单位的条件。总包商和分包单位应符合相应资格及规定，分包须由总承包合同约定或经业主认可。 -/
def meetsSubcontractConditions (qualifiedContractor qualifiedSubcontractor
    meetsOtherRules agreedInContract ownerApproval : Bool) : Bool :=
  qualifiedContractor && qualifiedSubcontractor && meetsOtherRules &&
    (agreedInContract || ownerApproval)

theorem subcontractNeedsAgreementOrApproval
    (qualifiedContractor qualifiedSubcontractor meetsOtherRules : Bool) :
    meetsSubcontractConditions qualifiedContractor qualifiedSubcontractor
      meetsOtherRules false false = false := by
  simp [meetsSubcontractConditions]

example : meetsSubcontractConditions true true true false true = true := by decide
example : meetsSubcontractConditions true true true true false = true := by decide
example : meetsSubcontractConditions true false true true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省建筑业管理条例»
