import Std

/- 《无锡市建设工程质量管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2020-05-18，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市建设工程质量管理条例»

/- 原文
第十九条　建筑材料、建筑构配件和设备的生产、供应单位对产品质量负责，应当在进场时提供真实、有效和完整的质量证明文件。
-/

/- 建筑材料、建筑构配件和设备进场时的质量证明文件。生产、供应单位提供的质量证明文件须同时真实、有效、完整。 -/
def qualityDocumentsQualified (authentic valid complete : Bool) : Bool :=
  authentic && valid && complete

theorem qualityDocumentsRequiredProperties (authentic valid complete : Bool)
    (h : qualityDocumentsQualified authentic valid complete = true) :
    authentic = true ∧ valid = true ∧ complete = true := by
  cases authentic <;> cases valid <;> cases complete <;> simp_all [qualityDocumentsQualified]

example : qualityDocumentsQualified true true true = true := rfl
example : qualityDocumentsQualified true true false = false := rfl

/- 原文
第三十七条　依法应当申请建设工程施工许可的，建设单位应当在开工前按照基本建设程序依法申请领取施工许可证。建设单位领取施工许可证后，施工单位方可进行施工。
施工许可证领取后，建设单位或者施工单位变更的，建设单位应当重新申请领取施工许可证。
-/

/- 依法应当申请施工许可的建设工程。领取施工许可证是施工的前提，领证后建设单位或者施工单位变更的，建设单位应重新申请领证。 -/
def reapplicationRequired (permitReceived developerChanged contractorChanged : Bool) : Bool :=
  permitReceived && (developerChanged || contractorChanged)

theorem permitReapplicationOnEitherPartyChange (developerChanged contractorChanged : Bool)
    (h : developerChanged = true ∨ contractorChanged = true) :
    reapplicationRequired true developerChanged contractorChanged = true := by
  cases developerChanged <;> cases contractorChanged <;> simp_all [reapplicationRequired]

example : reapplicationRequired true false true = true := rfl
example : reapplicationRequired true false false = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市建设工程质量管理条例»
