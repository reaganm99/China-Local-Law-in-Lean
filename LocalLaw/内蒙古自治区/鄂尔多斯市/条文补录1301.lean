import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第二十二条（节选）　任何人不得遗弃、虐待犬只。
直接禁止行为
-/
def check_aa6199ec458d_22 : Rule := ⟨.direct, "任何人", "", "遗弃、虐待犬只"⟩
theorem rule_aa6199ec458d_22 (e : Evidence) :
    review check_aa6199ec458d_22 e = .conflict ↔ conflictFacts check_aa6199ec458d_22 e :=
  conflict_iff check_aa6199ec458d_22 e
example : tests check_aa6199ec458d_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第八条（节选）　养老服务设施用地非经法定程序不得改变用途。
直接禁止行为
-/
def check_9f28d338bd12_8 : Rule := ⟨.direct, "养老服务设施用地非经法定程序", "", "改变用途"⟩
theorem rule_9f28d338bd12_8 (e : Evidence) :
    review check_9f28d338bd12_8 e = .conflict ↔ conflictFacts check_9f28d338bd12_8 e :=
  conflict_iff check_9f28d338bd12_8 e
example : tests check_9f28d338bd12_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第四十九条（节选）　纳入严重失信主体名单管理的安全评价机构不得在本市行政区域内开展安全评价业务。
直接禁止行为
-/
def check_7a0f5ab5fc11_49 : Rule := ⟨.direct, "纳入严重失信主体名单管理的安全评价机构", "", "在本市行政区域内开展安全评价业务"⟩
theorem rule_7a0f5ab5fc11_49 (e : Evidence) :
    review check_7a0f5ab5fc11_49 e = .conflict ↔ conflictFacts check_7a0f5ab5fc11_49 e :=
  conflict_iff check_7a0f5ab5fc11_49 e
example : tests check_7a0f5ab5fc11_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第二十一条（节选）　电缆井、管道井内供电、供气、供热、通信等管道或者线路的安装、改造，不得影响防火分隔功能。
直接禁止行为
-/
def check_15495d608bd7_21 : Rule := ⟨.direct, "电缆井、管道井内供电、供气、供热、通信等管道或者线路的安装、改造，", "", "影响防火分隔功能"⟩
theorem rule_15495d608bd7_21 (e : Evidence) :
    review check_15495d608bd7_21 e = .conflict ↔ conflictFacts check_15495d608bd7_21 e :=
  conflict_iff check_15495d608bd7_21 e
example : tests check_15495d608bd7_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第三十一条（节选）　在库布其沙漠毛乌素沙地治理区域内的沙地上，治理项目建设期间不得从事放牧以及其他破坏生态植被的行为；
直接禁止行为
-/
def check_d1405020d9d6_31 : Rule := ⟨.direct, "在库布其沙漠毛乌素沙地治理区域内的沙地上，治理项目建设期间", "", "从事放牧以及其他破坏生态植被的行为"⟩
theorem rule_d1405020d9d6_31 (e : Evidence) :
    review check_d1405020d9d6_31 e = .conflict ↔ conflictFacts check_d1405020d9d6_31 e :=
  conflict_iff check_d1405020d9d6_31 e
example : tests check_d1405020d9d6_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第三十二条（节选）　政务服务部门不得索要清单之外的证明。
直接禁止行为
-/
def check_6e673c210492_32 : Rule := ⟨.direct, "政务服务部门", "", "索要清单之外的证明"⟩
theorem rule_6e673c210492_32 (e : Evidence) :
    review check_6e673c210492_32 e = .conflict ↔ conflictFacts check_6e673c210492_32 e :=
  conflict_iff check_6e673c210492_32 e
example : tests check_6e673c210492_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第二十一条（节选）　禁止在工程建设项目招标投标、政府采购等过程中设置限制或者排斥民营经济组织的条件。
直接禁止行为
-/
def check_031a5ec38e46_21 : Rule := ⟨.direct, "", "", "在工程建设项目招标投标、政府采购等过程中设置限制或者排斥民营经济组织的条件"⟩
theorem rule_031a5ec38e46_21 (e : Evidence) :
    review check_031a5ec38e46_21 e = .conflict ↔ conflictFacts check_031a5ec38e46_21 e :=
  conflict_iff check_031a5ec38e46_21 e
example : tests check_031a5ec38e46_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第二十七条（节选）　实施行政执法检查，不得妨碍民营经济组织正常的生产经营活动。
直接禁止行为
-/
def check_031a5ec38e46_27 : Rule := ⟨.direct, "实施行政执法检查，", "", "妨碍民营经济组织正常的生产经营活动"⟩
theorem rule_031a5ec38e46_27 (e : Evidence) :
    review check_031a5ec38e46_27 e = .conflict ↔ conflictFacts check_031a5ec38e46_27 e :=
  conflict_iff check_031a5ec38e46_27 e
example : tests check_031a5ec38e46_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第十三条（节选）　禁止将农牧业灌溉合理用水变更为非农牧业用途。
直接禁止行为
-/
def check_50b22565abb8_13 : Rule := ⟨.direct, "", "", "将农牧业灌溉合理用水变更为非农牧业用途"⟩
theorem rule_50b22565abb8_13 (e : Evidence) :
    review check_50b22565abb8_13 e = .conflict ↔ conflictFacts check_50b22565abb8_13 e :=
  conflict_iff check_50b22565abb8_13 e
example : tests check_50b22565abb8_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第二十一条（节选）　禁止在自然保护区、风景名胜区、基本农田、森林公园、重要湿地等重要区域进行煤炭、石油、天然气开发。
直接禁止行为
-/
def check_acf0f3999ed2_21 : Rule := ⟨.direct, "", "", "在自然保护区、风景名胜区、基本农田、森林公园、重要湿地等重要区域进行煤炭、石油、天然气开发"⟩
theorem rule_acf0f3999ed2_21 (e : Evidence) :
    review check_acf0f3999ed2_21 e = .conflict ↔ conflictFacts check_acf0f3999ed2_21 e :=
  conflict_iff check_acf0f3999ed2_21 e
example : tests check_acf0f3999ed2_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第四十八条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域熔化或者焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_acf0f3999ed2_48 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域熔化或者焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_acf0f3999ed2_48 (e : Evidence) :
    review check_acf0f3999ed2_48 e = .conflict ↔ conflictFacts check_acf0f3999ed2_48 e :=
  conflict_iff check_acf0f3999ed2_48 e
example : tests check_acf0f3999ed2_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
