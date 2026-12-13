import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第二十二条（节选）　本条例所称公共数据共享，是指公共管理和服务机构因履行法定职责或者提供公共服务需要，依法使用其他公共管理和服务机构的数据，或者向其他公共管理和服务机构提供数据的行为。
同版术语与属类核对
-/
def check_45e0a4ea979f_22 : Rule :=
  ⟨"45e0a4ea979f_22", "公共数据共享", none, "公共管理和服务机构因履行法定职责或者提供公共服务需要，依法使用其他公共管理和服务机构的数据，或者向其他公共管理和服务机构提供数据", "行为"⟩
theorem rule_45e0a4ea979f_22 (e : Evidence) :
    review check_45e0a4ea979f_22 e = .fits ↔ e.key = check_45e0a4ea979f_22.key ∧ validName check_45e0a4ea979f_22 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_45e0a4ea979f_22.category = .yes ∧
      e.testFact e.objectId check_45e0a4ea979f_22.qualifier = .yes :=
  fits_iff check_45e0a4ea979f_22 e
example : tests check_45e0a4ea979f_22 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第三条（节选）　本条例所称的农民专业合作社（以下简称合作社）是指在家庭承包经营的基础上，从事同类、相关农产品的生产经营者或者同类、相关农业生产经营服务的提供者、利用者，依据加入自愿、退出自由、民主管理、盈余返还的原则，按照章程进行共同生产、经营、服务活动的互助性经济组织。
同版术语及简称与属类核对
-/
def check_8f538e7242cf_3 : Rule :=
  ⟨"8f538e7242cf_3", "农民专业合作社", some "合作社", "在家庭承包经营的基础上，从事同类、相关农产品的生产经营者或者同类、相关农业生产经营服务的提供者、利用者，依据加入自愿、退出自由、民主管理、盈余返还的原则，按照章程进行共同生产、经营、服务活动", "互助性经济组织"⟩
theorem rule_8f538e7242cf_3 (e : Evidence) :
    review check_8f538e7242cf_3 e = .fits ↔ e.key = check_8f538e7242cf_3.key ∧ validName check_8f538e7242cf_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8f538e7242cf_3.category = .yes ∧
      e.testFact e.objectId check_8f538e7242cf_3.qualifier = .yes :=
  fits_iff check_8f538e7242cf_3 e
example : tests check_8f538e7242cf_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第九条（节选）　遗产区是指对大运河遗产本体及周围一定范围实施重点保护的区域。
同版术语与属类核对
-/
def check_eba578d8fae2_9 : Rule :=
  ⟨"eba578d8fae2_9", "遗产区", none, "对大运河遗产本体及周围一定范围实施重点保护", "区域"⟩
theorem rule_eba578d8fae2_9 (e : Evidence) :
    review check_eba578d8fae2_9 e = .fits ↔ e.key = check_eba578d8fae2_9.key ∧ validName check_eba578d8fae2_9 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_eba578d8fae2_9.category = .yes ∧
      e.testFact e.objectId check_eba578d8fae2_9.qualifier = .yes :=
  fits_iff check_eba578d8fae2_9 e
example : tests check_eba578d8fae2_9 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第五十条（节选）　本条例所称城镇生活垃圾，是指本省行政区域内城市、县人民政府所在地镇（中心城区）和其他镇的建成区，经济开发区、工业园区等实行城市化管理的区域以及县级以上人民政府划定并公布的其他区域内的生活垃圾。
同版术语与属类核对
-/
def check_8356279fe0f8_50 : Rule :=
  ⟨"8356279fe0f8_50", "城镇生活垃圾", none, "本省行政区域内城市、县人民政府所在地镇（中心城区）和其他镇的建成区，经济开发区、工业园区等实行城市化管理的区域以及县级以上人民政府划定并公布的其他区域内", "生活垃圾"⟩
theorem rule_8356279fe0f8_50 (e : Evidence) :
    review check_8356279fe0f8_50 e = .fits ↔ e.key = check_8356279fe0f8_50.key ∧ validName check_8356279fe0f8_50 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8356279fe0f8_50.category = .yes ∧
      e.testFact e.objectId check_8356279fe0f8_50.qualifier = .yes :=
  fits_iff check_8356279fe0f8_50 e
example : tests check_8356279fe0f8_50 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
