import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第二条（节选）　华侨是指定居在国外的中国公民。
同版术语与属类核对
-/
def check_1787c6279cac_2 : Rule :=
  ⟨"1787c6279cac_2", "华侨", none, "定居在国外", "中国公民"⟩
theorem rule_1787c6279cac_2 (e : Evidence) :
    review check_1787c6279cac_2 e = .fits ↔ e.key = check_1787c6279cac_2.key ∧ validName check_1787c6279cac_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_1787c6279cac_2.category = .yes ∧
      e.testFact e.objectId check_1787c6279cac_2.qualifier = .yes :=
  fits_iff check_1787c6279cac_2 e
example : tests check_1787c6279cac_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第九条（节选）　房地产转让，是指房地产权利人通过买卖、赠与或者其他合法方式将其房地产转移给他人的行为。
同版术语与属类核对
-/
def check_6f9de4c4238f_9 : Rule :=
  ⟨"6f9de4c4238f_9", "房地产转让", none, "房地产权利人通过买卖、赠与或者其他合法方式将其房地产转移给他人", "行为"⟩
theorem rule_6f9de4c4238f_9 (e : Evidence) :
    review check_6f9de4c4238f_9 e = .fits ↔ e.key = check_6f9de4c4238f_9.key ∧ validName check_6f9de4c4238f_9 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_6f9de4c4238f_9.category = .yes ∧
      e.testFact e.objectId check_6f9de4c4238f_9.qualifier = .yes :=
  fits_iff check_6f9de4c4238f_9 e
example : tests check_6f9de4c4238f_9 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第三条（节选）　基本农田保护区是指为对基本农田实行特殊保护而依据土地利用总体规划和依照法定程序确定的特定保护区域。
同版术语与属类核对
-/
def check_34af40edb745_3 : Rule :=
  ⟨"34af40edb745_3", "基本农田保护区", none, "为对基本农田实行特殊保护而依据土地利用总体规划和依照法定程序确定", "特定保护区域"⟩
theorem rule_34af40edb745_3 (e : Evidence) :
    review check_34af40edb745_3 e = .fits ↔ e.key = check_34af40edb745_3.key ∧ validName check_34af40edb745_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_34af40edb745_3.category = .yes ∧
      e.testFact e.objectId check_34af40edb745_3.qualifier = .yes :=
  fits_iff check_34af40edb745_3 e
example : tests check_34af40edb745_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第四条（节选）　市场信用信息是指信用服务机构、行业协会商会和其他对交易服务对象实施信用管理的企业事业单位等市场信用信息采集单位，在生产经营或者行业自律管理活动中产生、获取的信用信息。
同版术语与属类核对
-/
def check_1e7b9c7ee0a1_4 : Rule :=
  ⟨"1e7b9c7ee0a1_4", "市场信用信息", none, "信用服务机构、行业协会商会和其他对交易服务对象实施信用管理的企业事业单位等市场信用信息采集单位，在生产经营或者行业自律管理活动中产生、获取", "信用信息"⟩
theorem rule_1e7b9c7ee0a1_4 (e : Evidence) :
    review check_1e7b9c7ee0a1_4 e = .fits ↔ e.key = check_1e7b9c7ee0a1_4.key ∧ validName check_1e7b9c7ee0a1_4 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_1e7b9c7ee0a1_4.category = .yes ∧
      e.testFact e.objectId check_1e7b9c7ee0a1_4.qualifier = .yes :=
  fits_iff check_1e7b9c7ee0a1_4 e
example : tests check_1e7b9c7ee0a1_4 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第九十九条（节选）　本条例所称行政确认，是指行政机关依法对公民、法人或者其他组织的法律地位、法律关系和法律事实进行甄别，给予确定、认定、证明等的行政行为。
同版术语与属类核对
-/
def check_9058c6e11002_99 : Rule :=
  ⟨"9058c6e11002_99", "行政确认", none, "行政机关依法对公民、法人或者其他组织的法律地位、法律关系和法律事实进行甄别，给予确定、认定、证明等", "行政行为"⟩
theorem rule_9058c6e11002_99 (e : Evidence) :
    review check_9058c6e11002_99 e = .fits ↔ e.key = check_9058c6e11002_99.key ∧ validName check_9058c6e11002_99 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_9058c6e11002_99.category = .yes ∧
      e.testFact e.objectId check_9058c6e11002_99.qualifier = .yes :=
  fits_iff check_9058c6e11002_99 e
example : tests check_9058c6e11002_99 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百一十六条（节选）　本条例所称行政协议，是指行政机关为了实现行政管理或者公共服务目标，与公民、法人或者其他组织协商订立的具有行政法上权利义务内容的协议。
同版术语与属类核对
-/
def check_9058c6e11002_116 : Rule :=
  ⟨"9058c6e11002_116", "行政协议", none, "行政机关为了实现行政管理或者公共服务目标，与公民、法人或者其他组织协商订立的具有行政法上权利义务内容", "协议"⟩
theorem rule_9058c6e11002_116 (e : Evidence) :
    review check_9058c6e11002_116 e = .fits ↔ e.key = check_9058c6e11002_116.key ∧ validName check_9058c6e11002_116 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_9058c6e11002_116.category = .yes ∧
      e.testFact e.objectId check_9058c6e11002_116.qualifier = .yes :=
  fits_iff check_9058c6e11002_116 e
example : tests check_9058c6e11002_116 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第四十四条（节选）　本条例所称沿江地区，是指南京市玄武区、秦淮区、建邺区、鼓楼区、浦口区、栖霞区、雨花台区、江宁区、六合区，江阴市，常州市天宁区、钟楼区、新北区、武进区，常熟市、张家港市、太仓市，南通市崇川区、通州区、海门区和启东市、如皋市，扬州市广陵区、邗江区、江都区和仪征市，镇江市京口区、润州区、丹徒区和丹阳市、扬中市、句容市，泰州市海陵区、高港区和靖江市、泰兴市的行政区域。
同版术语与属类核对
-/
def check_d9f6219c5c9a_44 : Rule :=
  ⟨"d9f6219c5c9a_44", "沿江地区", none, "南京市玄武区、秦淮区、建邺区、鼓楼区、浦口区、栖霞区、雨花台区、江宁区、六合区，江阴市，常州市天宁区、钟楼区、新北区、武进区，常熟市、张家港市、太仓市，南通市崇川区、通州区、海门区和启东市、如皋市，扬州市广陵区、邗江区、江都区和仪征市，镇江市京口区、润州区、丹徒区和丹阳市、扬中市、句容市，泰州市海陵区、高港区和靖江市、泰兴市", "行政区域"⟩
theorem rule_d9f6219c5c9a_44 (e : Evidence) :
    review check_d9f6219c5c9a_44 e = .fits ↔ e.key = check_d9f6219c5c9a_44.key ∧ validName check_d9f6219c5c9a_44 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_d9f6219c5c9a_44.category = .yes ∧
      e.testFact e.objectId check_d9f6219c5c9a_44.qualifier = .yes :=
  fits_iff check_d9f6219c5c9a_44 e
example : tests check_d9f6219c5c9a_44 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第三十三条（节选）　能级工资是指用人单位根据岗位评价因素、职工能力级别、工作绩效考核等确认工资标准的分配方式。
同版术语与属类核对
-/
def check_7456336c1af2_33 : Rule :=
  ⟨"7456336c1af2_33", "能级工资", none, "用人单位根据岗位评价因素、职工能力级别、工作绩效考核等确认工资标准", "分配方式"⟩
theorem rule_7456336c1af2_33 (e : Evidence) :
    review check_7456336c1af2_33 e = .fits ↔ e.key = check_7456336c1af2_33.key ∧ validName check_7456336c1af2_33 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_7456336c1af2_33.category = .yes ∧
      e.testFact e.objectId check_7456336c1af2_33.qualifier = .yes :=
  fits_iff check_7456336c1af2_33 e
example : tests check_7456336c1af2_33 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第二条（节选）　风景名胜区是指具有观赏、文化或者科学价值，自然景观、人文景观比较集中，环境优美，可供人们游览或者进行科学、文化活动的区域。
同版术语与属类核对
-/
def check_2f536304f663_2 : Rule :=
  ⟨"2f536304f663_2", "风景名胜区", none, "具有观赏、文化或者科学价值，自然景观、人文景观比较集中，环境优美，可供人们游览或者进行科学、文化活动", "区域"⟩
theorem rule_2f536304f663_2 (e : Evidence) :
    review check_2f536304f663_2 e = .fits ↔ e.key = check_2f536304f663_2.key ∧ validName check_2f536304f663_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_2f536304f663_2.category = .yes ∧
      e.testFact e.objectId check_2f536304f663_2.qualifier = .yes :=
  fits_iff check_2f536304f663_2 e
example : tests check_2f536304f663_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
