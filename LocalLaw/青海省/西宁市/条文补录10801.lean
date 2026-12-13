import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第四条（节选）　本条例所称的全民义务植树，是指十一周岁至六十周岁的男性公民和十一周岁至五十五周岁的女性公民，除丧失劳动能力者外，按照有关规划、标准和技术要求，无报酬地以直接或者间接方式履行植树义务的行为。
同版术语与属类核对
-/
def check_57a001b8b52d_4 : Rule :=
  ⟨"57a001b8b52d_4", "全民义务植树", none, "十一周岁至六十周岁的男性公民和十一周岁至五十五周岁的女性公民，除丧失劳动能力者外，按照有关规划、标准和技术要求，无报酬地以直接或者间接方式履行植树义务", "行为"⟩
theorem rule_57a001b8b52d_4 (e : Evidence) :
    review check_57a001b8b52d_4 e = .fits ↔ e.key = check_57a001b8b52d_4.key ∧ validName check_57a001b8b52d_4 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_57a001b8b52d_4.category = .yes ∧
      e.testFact e.objectId check_57a001b8b52d_4.qualifier = .yes :=
  fits_iff check_57a001b8b52d_4 e
example : tests check_57a001b8b52d_4 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第二条（节选）　本条例所称的出租汽车客运，是指依法取得经营权，可在道路上巡游揽客、站点候客，喷涂、安装出租汽车标识，为乘客提供出行服务，并按照乘客意愿行驶，根据行驶里程和时间计费的经营活动。
同版术语与属类核对
-/
def check_8dfa612722eb_2 : Rule :=
  ⟨"8dfa612722eb_2", "出租汽车客运", none, "依法取得经营权，可在道路上巡游揽客、站点候客，喷涂、安装出租汽车标识，为乘客提供出行服务，并按照乘客意愿行驶，根据行驶里程和时间计费", "经营活动"⟩
theorem rule_8dfa612722eb_2 (e : Evidence) :
    review check_8dfa612722eb_2 e = .fits ↔ e.key = check_8dfa612722eb_2.key ∧ validName check_8dfa612722eb_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8dfa612722eb_2.category = .yes ∧
      e.testFact e.objectId check_8dfa612722eb_2.qualifier = .yes :=
  fits_iff check_8dfa612722eb_2 e
example : tests check_8dfa612722eb_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
