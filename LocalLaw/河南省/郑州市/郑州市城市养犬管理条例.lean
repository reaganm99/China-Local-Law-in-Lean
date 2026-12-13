import Std

/- 《郑州市城市养犬管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2022-01-01，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市城市养犬管理条例»

/- 原文
第八条　养犬实行强制免疫制度。单位和个人养犬，应当按有关规定定期到依法设立的动物防疫机构对犬只进行检疫、防疫，办理免疫证明。
禁止冒用、涂改、伪造、转让、买卖免疫证明。
-/

/- 免疫证明管理。禁止冒用、涂改、伪造、转让或买卖免疫证明。 -/
def dogCertificateMisuseApplies (impersonated altered forged transferred traded : Bool) : Bool :=
  impersonated || altered || forged || transferred || traded

theorem dogCertificateMisuse (impersonated altered forged traded : Bool) : dogCertificateMisuseApplies impersonated altered forged true traded = true := by
  simp [dogCertificateMisuseApplies]

example : dogCertificateMisuseApplies false false true false false = true := by decide
example : dogCertificateMisuseApplies false false false false false = false := by decide

/- 原文
第二十条　养犬单位或者个人，发现所养犬只有狂犬病征兆时，应当立即将犬只送至动物防疫机构留验观察，严禁丢弃。动物防疫机构对确认为狂犬病的犬只，应当立即捕杀，并对犬尸作无害化处理。留验观察和对犬尸作无害化处理的费用，由养犬人承担。
-/

/- 养犬人的费用承担。留验观察和无害化处理费用由养犬人承担。 -/
def dogOwnerCostLiabilityApplies (inspectionCost disposalCost : Bool) : Bool :=
  inspectionCost || disposalCost

theorem dogOwnerCostLiability (disposal : Bool) : dogOwnerCostLiabilityApplies true disposal = true := by
  simp [dogOwnerCostLiabilityApplies]

example : dogOwnerCostLiabilityApplies false true = true := by decide
example : dogOwnerCostLiabilityApplies false false = false := by decide

/- 原文
第二十五条　冒用、涂改、伪造、转让、买卖养犬证、犬只标识或者免疫证明的，由城市管理行政执法部门处以二千元罚款，有违法所得的，没收违法所得。
-/

/- 养犬凭证违法行为的罚款和没收。冒用、涂改、伪造、转让或买卖指定凭证或标识，由城管行政执法部门处二千元罚款，有违法所得时没收。 -/
def dogDocumentProceedsForfeitureApplies (listedViolation illegalProceeds : Bool) : Bool :=
  listedViolation && illegalProceeds

theorem dogDocumentProceedsForfeiture (violation : Bool) : dogDocumentProceedsForfeitureApplies violation false = false := by
  simp [dogDocumentProceedsForfeitureApplies]

example : dogDocumentProceedsForfeitureApplies true true = true := by decide
example : dogDocumentProceedsForfeitureApplies true false = false := by decide

def dogDocumentFine (listedViolation : Bool) : Nat :=
  if listedViolation then 2000 else 0

example : dogDocumentFine true = 2000 := by decide
example : dogDocumentFine false = 0 := by decide

end LocalLaw.«河南省».«郑州市».«郑州市城市养犬管理条例»
