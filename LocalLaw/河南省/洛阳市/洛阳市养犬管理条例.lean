import Std

/- 《洛阳市养犬管理条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2022-11-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市养犬管理条例»

/- 原文
第十条　本市实行犬只强制免疫制度。养犬人应当按照规定定期到农业农村部门批准的机构进行犬只狂犬病免疫等防疫工作，取得免疫证。
-/

/- 免疫证取得义务。将已取得免疫证作为养犬人满足证件要求的条件 -/
def meetsCertificateRequirement (isKeeper hasCertificate : Bool) : Bool :=
  !isKeeper || hasCertificate

theorem keeperNeedsCertificate (hasCertificate : Bool) :
    meetsCertificateRequirement true hasCertificate = true ↔ hasCertificate = true := by
  simp [meetsCertificateRequirement]

example : meetsCertificateRequirement true true = true := by decide
example : meetsCertificateRequirement true false = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市养犬管理条例»
