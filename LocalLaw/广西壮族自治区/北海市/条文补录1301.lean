import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第十四条（节选）　不得以直排或者渗透的方式向饮用水源、海洋、河流、湖泊等自然水体和洼地排放污水。
直接禁止行为
-/
def check_81b656b923e3_14 : Rule := ⟨.direct, "", "", "以直排或者渗透的方式向饮用水源、海洋、河流、湖泊等自然水体和洼地排放污水"⟩
theorem rule_81b656b923e3_14 (e : Evidence) :
    review check_81b656b923e3_14 e = .conflict ↔ conflictFacts check_81b656b923e3_14 e :=
  conflict_iff check_81b656b923e3_14 e
example : tests check_81b656b923e3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第十五条（节选）　禁止改变自然保护区内海岛的海岸线。
直接禁止行为
-/
def check_f3bf2095b7ad_15 : Rule := ⟨.direct, "", "", "改变自然保护区内海岛的海岸线"⟩
theorem rule_f3bf2095b7ad_15 (e : Evidence) :
    review check_f3bf2095b7ad_15 e = .conflict ↔ conflictFacts check_f3bf2095b7ad_15 e :=
  conflict_iff check_f3bf2095b7ad_15 e
example : tests check_f3bf2095b7ad_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第二十四条（节选）　涠洲岛生态环境保护范围为高污染燃料禁燃区，禁止燃用高污染燃料。
直接禁止行为
-/
def check_f3bf2095b7ad_24 : Rule := ⟨.direct, "涠洲岛生态环境保护范围为高污染燃料禁燃区，", "", "燃用高污染燃料"⟩
theorem rule_f3bf2095b7ad_24 (e : Evidence) :
    review check_f3bf2095b7ad_24 e = .conflict ↔ conflictFacts check_f3bf2095b7ad_24 e :=
  conflict_iff check_f3bf2095b7ad_24 e
example : tests check_f3bf2095b7ad_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第三十五条（节选）　禁止在涠洲岛销售和在经营中使用一次性发泡餐盒、不可降解的塑料袋和塑料膜等污染生态环境的物品。
直接禁止行为
-/
def check_f3bf2095b7ad_35 : Rule := ⟨.direct, "", "", "在涠洲岛销售和在经营中使用一次性发泡餐盒、不可降解的塑料袋和塑料膜等污染生态环境的物品"⟩
theorem rule_f3bf2095b7ad_35 (e : Evidence) :
    review check_f3bf2095b7ad_35 e = .conflict ↔ conflictFacts check_f3bf2095b7ad_35 e :=
  conflict_iff check_f3bf2095b7ad_35 e
example : tests check_f3bf2095b7ad_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第十三条（节选）　禁止非法开采矿产资源。
直接禁止行为
-/
def check_acc68d3d4573_13 : Rule := ⟨.direct, "", "", "非法开采矿产资源"⟩
theorem rule_acc68d3d4573_13 (e : Evidence) :
    review check_acc68d3d4573_13 e = .conflict ↔ conflictFacts check_acc68d3d4573_13 e :=
  conflict_iff check_acc68d3d4573_13 e
example : tests check_acc68d3d4573_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第四条（节选）　本市立法不得与宪法、法律、行政法规和自治区地方性法规相抵触。
直接禁止行为
-/
def check_321b9ca12ad7_4 : Rule := ⟨.direct, "本市立法", "", "与宪法、法律、行政法规和自治区地方性法规相抵触"⟩
theorem rule_321b9ca12ad7_4 (e : Evidence) :
    review check_321b9ca12ad7_4 e = .conflict ↔ conflictFacts check_321b9ca12ad7_4 e :=
  conflict_iff check_321b9ca12ad7_4 e
example : tests check_321b9ca12ad7_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
