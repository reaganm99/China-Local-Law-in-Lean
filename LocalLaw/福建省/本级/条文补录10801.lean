import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第十八条（节选）　集体合同是指企业职工一方与企业就劳动关系有关事项，通过集体协商订立的书面协议。
同版术语与属类核对
-/
def check_4f4d54f4ee91_18 : Rule :=
  ⟨"4f4d54f4ee91_18", "集体合同", none, "企业职工一方与企业就劳动关系有关事项，通过集体协商订立", "书面协议"⟩
theorem rule_4f4d54f4ee91_18 (e : Evidence) :
    review check_4f4d54f4ee91_18 e = .fits ↔ e.key = check_4f4d54f4ee91_18.key ∧ validName check_4f4d54f4ee91_18 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_4f4d54f4ee91_18.category = .yes ∧
      e.testFact e.objectId check_4f4d54f4ee91_18.qualifier = .yes :=
  fits_iff check_4f4d54f4ee91_18 e
example : tests check_4f4d54f4ee91_18 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第三条（节选）　本条例所称现代物流业是指融合运输业、仓储业、货代业和信息业等的复合型服务产业。
同版术语与属类核对
-/
def check_63bd457f2811_3 : Rule :=
  ⟨"63bd457f2811_3", "现代物流业", none, "融合运输业、仓储业、货代业和信息业等", "复合型服务产业"⟩
theorem rule_63bd457f2811_3 (e : Evidence) :
    review check_63bd457f2811_3 e = .fits ↔ e.key = check_63bd457f2811_3.key ∧ validName check_63bd457f2811_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_63bd457f2811_3.category = .yes ∧
      e.testFact e.objectId check_63bd457f2811_3.qualifier = .yes :=
  fits_iff check_63bd457f2811_3 e
example : tests check_63bd457f2811_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第二条（节选）　本办法所称台湾同胞捐赠，是指台湾同胞自愿无偿为我省教育、科技、文化、卫生、体育、环境保护、社会福利等公益事业和公共设施、工农业生产设备捐赠款、物的行为。
同版术语与属类核对
-/
def check_7cdcbcab7822_2 : Rule :=
  ⟨"7cdcbcab7822_2", "台湾同胞捐赠", none, "台湾同胞自愿无偿为我省教育、科技、文化、卫生、体育、环境保护、社会福利等公益事业和公共设施、工农业生产设备捐赠款、物", "行为"⟩
theorem rule_7cdcbcab7822_2 (e : Evidence) :
    review check_7cdcbcab7822_2 e = .fits ↔ e.key = check_7cdcbcab7822_2.key ∧ validName check_7cdcbcab7822_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_7cdcbcab7822_2.category = .yes ∧
      e.testFact e.objectId check_7cdcbcab7822_2.qualifier = .yes :=
  fits_iff check_7cdcbcab7822_2 e
example : tests check_7cdcbcab7822_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
