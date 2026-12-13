import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第四条（节选）　本条例所称企业负担是指，具有行政管理职能的部门、组织和垄断性行业及其工作人员违反法律、法规规定，要求企业提供资产和资源的行为。
定义的属类与限定语核对
-/
def check_b9d7096a1780_4 : Rule :=
  ⟨"企业负担", "，具有行政管理职能的部门、组织和垄断性行业及其工作人员违反法律、法规规定，要求企业提供资产和资源", "行为", []⟩
theorem rule_b9d7096a1780_4 (e : Evidence) :
    review check_b9d7096a1780_4 e = .matched ↔ fits check_b9d7096a1780_4 e :=
  matched_iff check_b9d7096a1780_4 e
example : tests check_b9d7096a1780_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第三条（节选）　本条例所称的社区治理,是指在党的领导下,以政府为主导，以社区居民委员会、村民委员会为基础，社会力量协同，群众广泛参与,自治、法治、德治相结合，共建共治共享的社会治理活动。
定义的属类与限定语核对
-/
def check_913c11d90d70_3 : Rule :=
  ⟨"社区治理,", "在党的领导下,以政府为主导，以社区居民委员会、村民委员会为基础，社会力量协同，群众广泛参与,自治、法治、德治相结合，共建共治共享", "社会治理活动", []⟩
theorem rule_913c11d90d70_3 (e : Evidence) :
    review check_913c11d90d70_3 e = .matched ↔ fits check_913c11d90d70_3 e :=
  matched_iff check_913c11d90d70_3 e
example : tests check_913c11d90d70_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第三条（节选）　本条例所称出租汽车是指按照乘客和用户意愿提供客运服务或者租赁服务的客运车辆。
定义的属类与限定语核对
-/
def check_8fad988accee_3 : Rule :=
  ⟨"出租汽车", "按照乘客和用户意愿提供客运服务或者租赁服务", "客运车辆", []⟩
theorem rule_8fad988accee_3 (e : Evidence) :
    review check_8fad988accee_3 e = .matched ↔ fits check_8fad988accee_3 e :=
  matched_iff check_8fad988accee_3 e
example : tests check_8fad988accee_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第二十五条（节选）　本条例所称房屋租赁，是指房屋所有权人作为出租人将其房屋出租给承租人使用，由承租人向出租人支付租金的行为。
定义的属类与限定语核对
-/
def check_264a0976f5e9_25 : Rule :=
  ⟨"房屋租赁", "房屋所有权人作为出租人将其房屋出租给承租人使用，由承租人向出租人支付租金", "行为", []⟩
theorem rule_264a0976f5e9_25 (e : Evidence) :
    review check_264a0976f5e9_25 e = .matched ↔ fits check_264a0976f5e9_25 e :=
  matched_iff check_264a0976f5e9_25 e
example : tests check_264a0976f5e9_25 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第二条（节选）　本条例所称城市管理，是指市、区人民政府及其有关部门，对城市市容环境卫生、市政公用设施、园林绿化及与城市管理有关的公共事务和秩序实施管理的活动。
定义的属类与限定语核对
-/
def check_0b4d06f02c98_2 : Rule :=
  ⟨"城市管理", "市、区人民政府及其有关部门，对城市市容环境卫生、市政公用设施、园林绿化及与城市管理有关的公共事务和秩序实施管理", "活动", []⟩
theorem rule_0b4d06f02c98_2 (e : Evidence) :
    review check_0b4d06f02c98_2 e = .matched ↔ fits check_0b4d06f02c98_2 e :=
  matched_iff check_0b4d06f02c98_2 e
example : tests check_0b4d06f02c98_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第二条（节选）　本条例所称永久基本农田，是指为对永久基本农田实行特殊保护而依照法定程序划定的区域。
定义的属类与限定语核对
-/
def check_ed6aa9107147_2 : Rule :=
  ⟨"永久基本农田", "为对永久基本农田实行特殊保护而依照法定程序划定", "区域", []⟩
theorem rule_ed6aa9107147_2 (e : Evidence) :
    review check_ed6aa9107147_2 e = .matched ↔ fits check_ed6aa9107147_2 e :=
  matched_iff check_ed6aa9107147_2 e
example : tests check_ed6aa9107147_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
