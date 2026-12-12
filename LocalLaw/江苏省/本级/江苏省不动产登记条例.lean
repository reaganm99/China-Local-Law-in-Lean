import Std

/- 《江苏省不动产登记条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
-/

namespace LocalLaw.«江苏省».«本级».«江苏省不动产登记条例»

/- 原文
第十八条　无民事行为能力人、限制民事行为能力人的不动产登记，应当由其监护人代为申请。 
监护人代为申请的，应当提供监护人与被监护人的身份证明、有关监护关系等材料；因处分不动产而申请登记的，应当提供为被监护人利益的书面保证。 
-/

/- 监护人代为申请不动产登记的材料。须提交双方身份证明及监护关系等材料，处分不动产还须提交利益书面保证。 -/
def guardianDocumentsComplete (guardianId wardId relationship disposition assurance : Bool) : Bool :=
  guardianId && wardId && relationship && (!disposition || assurance)

theorem dispositionRequiresWrittenAssurance (guardianId wardId relationship : Bool) :
    guardianDocumentsComplete guardianId wardId relationship true false = false := by
  simp [guardianDocumentsComplete]

example : guardianDocumentsComplete true true true false false = true := by decide
example : guardianDocumentsComplete true false true true true = false := by decide

/- 原文
第三十二条　不动产登记确有错误，且通过更正登记不能纠正的，不动产登记机构应当撤销不动产登记行为，但不动产权利已由善意第三人取得或者撤销将给公共利益造成重大损害的除外。 
不动产权利登记
-/

/- 错误不动产登记的撤销义务。确有错误且不能通过更正登记纠正时应撤销，存在善意第三人取得或重大公共利益损害时除外。 -/
def mustRevokeErroneousRegistration (erroneous correctable goodFaithAcquisition publicHarm : Bool) : Bool :=
  erroneous && !correctable && !goodFaithAcquisition && !publicHarm

theorem goodFaithAcquisitionExceptsRevocation (erroneous correctable publicHarm : Bool) :
    mustRevokeErroneousRegistration erroneous correctable true publicHarm = false := by
  simp [mustRevokeErroneousRegistration]

example : mustRevokeErroneousRegistration true false false false = true := by decide
example : mustRevokeErroneousRegistration true false false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省不动产登记条例»
