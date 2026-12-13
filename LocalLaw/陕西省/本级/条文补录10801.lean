import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第二十七条（节选）　土地使用权划拨，是指经县级以上人民政府依法批准，在土地使用者缴纳补偿、安置等征地费用后将该宗国有土地交付其使用，或者将国有土地使用权无偿交付给土地使用者使用的行为。
同版术语与属类核对
-/
def check_550fe6edd2e0_27 : Rule :=
  ⟨"550fe6edd2e0_27", "土地使用权划拨", none, "经县级以上人民政府依法批准，在土地使用者缴纳补偿、安置等征地费用后将该宗国有土地交付其使用，或者将国有土地使用权无偿交付给土地使用者使用", "行为"⟩
theorem rule_550fe6edd2e0_27 (e : Evidence) :
    review check_550fe6edd2e0_27 e = .fits ↔ e.key = check_550fe6edd2e0_27.key ∧ validName check_550fe6edd2e0_27 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_550fe6edd2e0_27.category = .yes ∧
      e.testFact e.objectId check_550fe6edd2e0_27.qualifier = .yes :=
  fits_iff check_550fe6edd2e0_27 e
example : tests check_550fe6edd2e0_27 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第三条（节选）　本条例所称城市地下管线，是指城市地面以下，用于供水、排水、燃气、热力、照明、电力、通信、广播电视、交通信号等管线（含附属设施）、地下管线综合管廊及其相关的地下空间设施。
同版术语与属类核对
-/
def check_9243aba48f93_3 : Rule :=
  ⟨"9243aba48f93_3", "城市地下管线", none, "城市地面以下，用于供水、排水、燃气、热力、照明、电力、通信、广播电视、交通信号等管线（含附属设施）、地下管线综合管廊及其相关", "地下空间设施"⟩
theorem rule_9243aba48f93_3 (e : Evidence) :
    review check_9243aba48f93_3 e = .fits ↔ e.key = check_9243aba48f93_3.key ∧ validName check_9243aba48f93_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_9243aba48f93_3.category = .yes ∧
      e.testFact e.objectId check_9243aba48f93_3.qualifier = .yes :=
  fits_iff check_9243aba48f93_3 e
example : tests check_9243aba48f93_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第三十七条（节选）　房地产中介服务是指为房地产开发、转让、抵押和房屋租赁提供咨询、信息、代理、经纪、评估等服务的行为。
同版术语与属类核对
-/
def check_08a127f5685d_37 : Rule :=
  ⟨"08a127f5685d_37", "房地产中介服务", none, "为房地产开发、转让、抵押和房屋租赁提供咨询、信息、代理、经纪、评估等服务", "行为"⟩
theorem rule_08a127f5685d_37 (e : Evidence) :
    review check_08a127f5685d_37 e = .fits ↔ e.key = check_08a127f5685d_37.key ∧ validName check_08a127f5685d_37 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_08a127f5685d_37.category = .yes ∧
      e.testFact e.objectId check_08a127f5685d_37.qualifier = .yes :=
  fits_iff check_08a127f5685d_37 e
example : tests check_08a127f5685d_37 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第二条（节选）　本条例所称机关运行保障，是指对机关运行所需要的经费、资产、服务、能源等资源要素进行统筹配置和监督管理，为机关履行职责提供保障的活动。
同版术语与属类核对
-/
def check_c400b3f14503_2 : Rule :=
  ⟨"c400b3f14503_2", "机关运行保障", none, "对机关运行所需要的经费、资产、服务、能源等资源要素进行统筹配置和监督管理，为机关履行职责提供保障", "活动"⟩
theorem rule_c400b3f14503_2 (e : Evidence) :
    review check_c400b3f14503_2 e = .fits ↔ e.key = check_c400b3f14503_2.key ∧ validName check_c400b3f14503_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_c400b3f14503_2.category = .yes ∧
      e.testFact e.objectId check_c400b3f14503_2.qualifier = .yes :=
  fits_iff check_c400b3f14503_2 e
example : tests check_c400b3f14503_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第二十条（节选）　前期物业服务是指建设单位通过招标或者协议方式选聘物业服务人，在物业服务区域内进行的物业服务活动。
同版术语与属类核对
-/
def check_8fbd45f5ed53_20 : Rule :=
  ⟨"8fbd45f5ed53_20", "前期物业服务", none, "建设单位通过招标或者协议方式选聘物业服务人，在物业服务区域内进行", "物业服务活动"⟩
theorem rule_8fbd45f5ed53_20 (e : Evidence) :
    review check_8fbd45f5ed53_20 e = .fits ↔ e.key = check_8fbd45f5ed53_20.key ∧ validName check_8fbd45f5ed53_20 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8fbd45f5ed53_20.category = .yes ∧
      e.testFact e.objectId check_8fbd45f5ed53_20.qualifier = .yes :=
  fits_iff check_8fbd45f5ed53_20 e
example : tests check_8fbd45f5ed53_20 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第三条（节选）　本条例所称食品小作坊，是指有固定生产经营场所，生产条件简单、经营规模小、从业人员少，从事地方特色或者传统工艺生产加工食品以及销售活动的个体生产经营者。
同版术语与属类核对
-/
def check_24bcf4fbd2f5_3 : Rule :=
  ⟨"24bcf4fbd2f5_3", "食品小作坊", none, "有固定生产经营场所，生产条件简单、经营规模小、从业人员少，从事地方特色或者传统工艺生产加工食品以及销售活动", "个体生产经营者"⟩
theorem rule_24bcf4fbd2f5_3 (e : Evidence) :
    review check_24bcf4fbd2f5_3 e = .fits ↔ e.key = check_24bcf4fbd2f5_3.key ∧ validName check_24bcf4fbd2f5_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_24bcf4fbd2f5_3.category = .yes ∧
      e.testFact e.objectId check_24bcf4fbd2f5_3.qualifier = .yes :=
  fits_iff check_24bcf4fbd2f5_3 e
example : tests check_24bcf4fbd2f5_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第二十六条（节选）　高技术产业基地是指经国务院有关部门或者省人民政府批准，对高技术发展和区域经济发展具有支撑、示范和带动功能的特色高技术产业集聚区域。
同版术语与属类核对
-/
def check_28b65dc24aef_26 : Rule :=
  ⟨"28b65dc24aef_26", "高技术产业基地", none, "经国务院有关部门或者省人民政府批准，对高技术发展和区域经济发展具有支撑、示范和带动功能", "特色高技术产业集聚区域"⟩
theorem rule_28b65dc24aef_26 (e : Evidence) :
    review check_28b65dc24aef_26 e = .fits ↔ e.key = check_28b65dc24aef_26.key ∧ validName check_28b65dc24aef_26 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_28b65dc24aef_26.category = .yes ∧
      e.testFact e.objectId check_28b65dc24aef_26.qualifier = .yes :=
  fits_iff check_28b65dc24aef_26 e
example : tests check_28b65dc24aef_26 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
