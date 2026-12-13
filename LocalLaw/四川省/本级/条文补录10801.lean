import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第二条（节选）　本条例所称人民调解，是指人民调解委员会根据有关法律、法规和政策，遵循社会公德，对矛盾纠纷当事人进行规劝疏导，促使当事人互谅互让，自愿达成调解协议，妥善解决矛盾纠纷的活动。
同版术语与属类核对
-/
def check_93e482a949c5_2 : Rule :=
  ⟨"93e482a949c5_2", "人民调解", none, "人民调解委员会根据有关法律、法规和政策，遵循社会公德，对矛盾纠纷当事人进行规劝疏导，促使当事人互谅互让，自愿达成调解协议，妥善解决矛盾纠纷", "活动"⟩
theorem rule_93e482a949c5_2 (e : Evidence) :
    review check_93e482a949c5_2 e = .fits ↔ e.key = check_93e482a949c5_2.key ∧ validName check_93e482a949c5_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_93e482a949c5_2.category = .yes ∧
      e.testFact e.objectId check_93e482a949c5_2.qualifier = .yes :=
  fits_iff check_93e482a949c5_2 e
example : tests check_93e482a949c5_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第二条（节选）　本条例所称公共图书馆，是指向社会公众免费开放，收集、整理、保存文献信息并提供查询、借阅及相关服务，开展社会教育的公共文化设施。
同版术语与属类核对
-/
def check_34b61cae5968_2 : Rule :=
  ⟨"34b61cae5968_2", "公共图书馆", none, "向社会公众免费开放，收集、整理、保存文献信息并提供查询、借阅及相关服务，开展社会教育", "公共文化设施"⟩
theorem rule_34b61cae5968_2 (e : Evidence) :
    review check_34b61cae5968_2 e = .fits ↔ e.key = check_34b61cae5968_2.key ∧ validName check_34b61cae5968_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_34b61cae5968_2.category = .yes ∧
      e.testFact e.objectId check_34b61cae5968_2.qualifier = .yes :=
  fits_iff check_34b61cae5968_2 e
example : tests check_34b61cae5968_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第二条（节选）　司法鉴定是指在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动。
同版术语与属类核对
-/
def check_7268988f6dfc_2 : Rule :=
  ⟨"7268988f6dfc_2", "司法鉴定", none, "在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见", "活动"⟩
theorem rule_7268988f6dfc_2 (e : Evidence) :
    review check_7268988f6dfc_2 e = .fits ↔ e.key = check_7268988f6dfc_2.key ∧ validName check_7268988f6dfc_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_7268988f6dfc_2.category = .yes ∧
      e.testFact e.objectId check_7268988f6dfc_2.qualifier = .yes :=
  fits_iff check_7268988f6dfc_2 e
example : tests check_7268988f6dfc_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第三条（节选）　本条例所称现代农业园区，是指经营主体围绕农业主导产业，通过集聚土地、劳动力、资金等要素，运用先进技术和现代经营方式构建现代农业产业体系，从事农产品生产、加工、运输、销售、储存等活动形成的具有一定规模的农业经济区域。
同版术语与属类核对
-/
def check_2bb447e90871_3 : Rule :=
  ⟨"2bb447e90871_3", "现代农业园区", none, "经营主体围绕农业主导产业，通过集聚土地、劳动力、资金等要素，运用先进技术和现代经营方式构建现代农业产业体系，从事农产品生产、加工、运输、销售、储存等活动形成的具有一定规模", "农业经济区域"⟩
theorem rule_2bb447e90871_3 (e : Evidence) :
    review check_2bb447e90871_3 e = .fits ↔ e.key = check_2bb447e90871_3.key ∧ validName check_2bb447e90871_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_2bb447e90871_3.category = .yes ∧
      e.testFact e.objectId check_2bb447e90871_3.qualifier = .yes :=
  fits_iff check_2bb447e90871_3 e
example : tests check_2bb447e90871_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第五十条（节选）　校企合作是指职业学校、职业培训机构和企业通过共同育人、合作研究、共建机构、共享资源等方式实施的合作活动。
同版术语与属类核对
-/
def check_3198c03cb11b_50 : Rule :=
  ⟨"3198c03cb11b_50", "校企合作", none, "职业学校、职业培训机构和企业通过共同育人、合作研究、共建机构、共享资源等方式实施", "合作活动"⟩
theorem rule_3198c03cb11b_50 (e : Evidence) :
    review check_3198c03cb11b_50 e = .fits ↔ e.key = check_3198c03cb11b_50.key ∧ validName check_3198c03cb11b_50 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_3198c03cb11b_50.category = .yes ∧
      e.testFact e.objectId check_3198c03cb11b_50.qualifier = .yes :=
  fits_iff check_3198c03cb11b_50 e
example : tests check_3198c03cb11b_50 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第二条（节选）　成都国家自主创新示范区是指经国务院批准设立，在推进自主创新和高新技术产业发展方面先行先试、探索经验、做出示范的区域。
同版术语与属类核对
-/
def check_98d30541d00d_2 : Rule :=
  ⟨"98d30541d00d_2", "成都国家自主创新示范区", none, "经国务院批准设立，在推进自主创新和高新技术产业发展方面先行先试、探索经验、做出示范", "区域"⟩
theorem rule_98d30541d00d_2 (e : Evidence) :
    review check_98d30541d00d_2 e = .fits ↔ e.key = check_98d30541d00d_2.key ∧ validName check_98d30541d00d_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_98d30541d00d_2.category = .yes ∧
      e.testFact e.objectId check_98d30541d00d_2.qualifier = .yes :=
  fits_iff check_98d30541d00d_2 e
example : tests check_98d30541d00d_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
