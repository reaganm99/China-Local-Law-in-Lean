import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第三条（节选）　本条例所称城市房屋室内装饰装修（以下简称房屋室内装饰装修），是指房屋所有权人或使用人使用装饰装修材料，对房屋室内进行修饰处理的工程建筑活动。
同版术语及简称与属类核对
-/
def check_41179af19f2f_3 : Rule :=
  ⟨"41179af19f2f_3", "城市房屋室内装饰装修", some "房屋室内装饰装修", "房屋所有权人或使用人使用装饰装修材料，对房屋室内进行修饰处理", "工程建筑活动"⟩
theorem rule_41179af19f2f_3 (e : Evidence) :
    review check_41179af19f2f_3 e = .fits ↔ e.key = check_41179af19f2f_3.key ∧ validName check_41179af19f2f_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_41179af19f2f_3.category = .yes ∧
      e.testFact e.objectId check_41179af19f2f_3.qualifier = .yes :=
  fits_iff check_41179af19f2f_3 e
example : tests check_41179af19f2f_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第三条（节选）　本条例所称的本溪湖工业遗产群是指分布在溪湖区范围内以全国重点文物保护单位为核心的工业遗产。
同版术语与属类核对
-/
def check_316188302870_3 : Rule :=
  ⟨"316188302870_3", "本溪湖工业遗产群", none, "分布在溪湖区范围内以全国重点文物保护单位为核心", "工业遗产"⟩
theorem rule_316188302870_3 (e : Evidence) :
    review check_316188302870_3 e = .fits ↔ e.key = check_316188302870_3.key ∧ validName check_316188302870_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_316188302870_3.category = .yes ∧
      e.testFact e.objectId check_316188302870_3.qualifier = .yes :=
  fits_iff check_316188302870_3 e
example : tests check_316188302870_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第二条（节选）　本条例所称本溪环城国家森林公园（以下简称环城森林公园）是指依据本溪市城市总体规划界定，经国家森林公园行政主管部门批准，由平顶山、东风湖、高程湖、兴隆湖、大冰沟、南天门、威宁营、卧龙、大峪沟、千金岭景区和环城林带组成，以森林资源为依托，以改善生态环境为主要功能，供人们游览、休憩和进行科学、文化、教育活动的区域。
同版术语及简称与属类核对
-/
def check_98ce71ba8d75_2 : Rule :=
  ⟨"98ce71ba8d75_2", "本溪环城国家森林公园", some "环城森林公园", "依据本溪市城市总体规划界定，经国家森林公园行政主管部门批准，由平顶山、东风湖、高程湖、兴隆湖、大冰沟、南天门、威宁营、卧龙、大峪沟、千金岭景区和环城林带组成，以森林资源为依托，以改善生态环境为主要功能，供人们游览、休憩和进行科学、文化、教育活动", "区域"⟩
theorem rule_98ce71ba8d75_2 (e : Evidence) :
    review check_98ce71ba8d75_2 e = .fits ↔ e.key = check_98ce71ba8d75_2.key ∧ validName check_98ce71ba8d75_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_98ce71ba8d75_2.category = .yes ∧
      e.testFact e.objectId check_98ce71ba8d75_2.qualifier = .yes :=
  fits_iff check_98ce71ba8d75_2 e
example : tests check_98ce71ba8d75_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

end LocalLaw.Supplement
