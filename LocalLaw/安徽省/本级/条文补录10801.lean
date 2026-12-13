import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第三十条（节选）　本条例所称企业，是指依法登记注册的各类企业。
同版术语与属类核对
-/
def check_638c84fa5d80_30 : Rule :=
  ⟨"638c84fa5d80_30", "企业", none, "依法登记注册", "各类企业"⟩
theorem rule_638c84fa5d80_30 (e : Evidence) :
    review check_638c84fa5d80_30 e = .fits ↔ e.key = check_638c84fa5d80_30.key ∧ validName check_638c84fa5d80_30 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_638c84fa5d80_30.category = .yes ∧
      e.testFact e.objectId check_638c84fa5d80_30.qualifier = .yes :=
  fits_iff check_638c84fa5d80_30 e
example : tests check_638c84fa5d80_30 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第十三条（节选）　房地产转让是指房地产权利人通过买卖、交换、赠与、继承或其他合法方式，将房地产转移给他人的行为。
同版术语与属类核对
-/
def check_3134aba95732_13 : Rule :=
  ⟨"3134aba95732_13", "房地产转让", none, "房地产权利人通过买卖、交换、赠与、继承或其他合法方式，将房地产转移给他人", "行为"⟩
theorem rule_3134aba95732_13 (e : Evidence) :
    review check_3134aba95732_13 e = .fits ↔ e.key = check_3134aba95732_13.key ∧ validName check_3134aba95732_13 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_3134aba95732_13.category = .yes ∧
      e.testFact e.objectId check_3134aba95732_13.qualifier = .yes :=
  fits_iff check_3134aba95732_13 e
example : tests check_3134aba95732_13 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第二十九条（节选）　房屋租赁是指房屋所有权人作为出租人将其房屋及其附属设施出租给承租人使用，由承租人向出租人支付租金的行为。
同版术语与属类核对
-/
def check_3134aba95732_29 : Rule :=
  ⟨"3134aba95732_29", "房屋租赁", none, "房屋所有权人作为出租人将其房屋及其附属设施出租给承租人使用，由承租人向出租人支付租金", "行为"⟩
theorem rule_3134aba95732_29 (e : Evidence) :
    review check_3134aba95732_29 e = .fits ↔ e.key = check_3134aba95732_29.key ∧ validName check_3134aba95732_29 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_3134aba95732_29.category = .yes ∧
      e.testFact e.objectId check_3134aba95732_29.qualifier = .yes :=
  fits_iff check_3134aba95732_29 e
example : tests check_3134aba95732_29 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第二条（节选）　本条例所称森林公园，是指依法设立，以森林资源为依托，具有一定规模和质量的森林风景资源与环境条件，可供人们游览、休闲和进行科学研究、文化教育等活动的区域。
同版术语与属类核对
-/
def check_e7ee7db05ead_2 : Rule :=
  ⟨"e7ee7db05ead_2", "森林公园", none, "依法设立，以森林资源为依托，具有一定规模和质量的森林风景资源与环境条件，可供人们游览、休闲和进行科学研究、文化教育等活动", "区域"⟩
theorem rule_e7ee7db05ead_2 (e : Evidence) :
    review check_e7ee7db05ead_2 e = .fits ↔ e.key = check_e7ee7db05ead_2.key ∧ validName check_e7ee7db05ead_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_e7ee7db05ead_2.category = .yes ∧
      e.testFact e.objectId check_e7ee7db05ead_2.qualifier = .yes :=
  fits_iff check_e7ee7db05ead_2 e
example : tests check_e7ee7db05ead_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
