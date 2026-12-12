import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第九条（节选）　村民住房建设不得占用永久基本农田。
直接禁止行为
-/
def check_52d8074c8eb8_9 : Rule := ⟨.direct, "村民住房建设", "", "占用永久基本农田"⟩
theorem rule_52d8074c8eb8_9 (e : Evidence) :
    review check_52d8074c8eb8_9 e = .conflict ↔ conflictFacts check_52d8074c8eb8_9 e :=
  conflict_iff check_52d8074c8eb8_9 e
example : tests check_52d8074c8eb8_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第二十二条（节选）　保持经营工具、商品和包装干净整洁、摆放整齐，不得乱拉乱挂、乱堆乱放。
直接禁止行为
-/
def check_c4557adc36ee_22 : Rule := ⟨.direct, "保持经营工具、商品和包装干净整洁、摆放整齐，", "", "乱拉乱挂、乱堆乱放"⟩
theorem rule_c4557adc36ee_22 (e : Evidence) :
    review check_c4557adc36ee_22 e = .conflict ↔ conflictFacts check_c4557adc36ee_22 e :=
  conflict_iff check_c4557adc36ee_22 e
example : tests check_c4557adc36ee_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第二十六条（节选）　不得占用城市道路及其他公共场地进行车辆清洗、维修和装饰。
直接禁止行为
-/
def check_0b8f22303edb_26 : Rule := ⟨.direct, "", "", "占用城市道路及其他公共场地进行车辆清洗、维修和装饰"⟩
theorem rule_0b8f22303edb_26 (e : Evidence) :
    review check_0b8f22303edb_26 e = .conflict ↔ conflictFacts check_0b8f22303edb_26 e :=
  conflict_iff check_0b8f22303edb_26 e
example : tests check_0b8f22303edb_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第十九条（节选）　在苏仙岭―万华岩风景名胜区外围保护地带内，禁止设立造纸、制革、化工、冶炼、印染、炼油、电镀、石材加工、酿造、制药和其他污染环境的企业。
直接禁止行为
-/
def check_2e11101802d3_19 : Rule := ⟨.direct, "在苏仙岭―万华岩风景名胜区外围保护地带内，", "", "设立造纸、制革、化工、冶炼、印染、炼油、电镀、石材加工、酿造、制药和其他污染环境的企业"⟩
theorem rule_2e11101802d3_19 (e : Evidence) :
    review check_2e11101802d3_19 e = .conflict ↔ conflictFacts check_2e11101802d3_19 e :=
  conflict_iff check_2e11101802d3_19 e
example : tests check_2e11101802d3_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第二十七条（节选）　苏仙岭景区、东塔岭景区规划用地红线外侧五十米范围内禁止新建、改建、扩建高度超过十米（三层）的建（构）筑物；
直接禁止行为
-/
def check_2e11101802d3_27 : Rule := ⟨.direct, "苏仙岭景区、东塔岭景区规划用地红线外侧五十米范围内", "", "新建、改建、扩建高度超过十米（三层）的建（构）筑物"⟩
theorem rule_2e11101802d3_27 (e : Evidence) :
    review check_2e11101802d3_27 e = .conflict ↔ conflictFacts check_2e11101802d3_27 e :=
  conflict_iff check_2e11101802d3_27 e
example : tests check_2e11101802d3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第三十四条（节选）　苏仙岭―万华岩风景名胜区管理机构不得从事以营利为目的的经营活动。
直接禁止行为
-/
def check_2e11101802d3_34 : Rule := ⟨.direct, "苏仙岭―万华岩风景名胜区管理机构", "", "从事以营利为目的的经营活动"⟩
theorem rule_2e11101802d3_34 (e : Evidence) :
    review check_2e11101802d3_34 e = .conflict ↔ conflictFacts check_2e11101802d3_34 e :=
  conflict_iff check_2e11101802d3_34 e
example : tests check_2e11101802d3_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
