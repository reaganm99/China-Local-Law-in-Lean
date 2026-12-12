import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第六条（节选）　本市地方性法规不得与宪法、法律、行政法规和省地方性法规相抵触。
直接禁止行为
-/
def check_d7aad9c26b2b_6 : Rule := ⟨.direct, "本市地方性法规", "", "与宪法、法律、行政法规和省地方性法规相抵触"⟩
theorem rule_d7aad9c26b2b_6 (e : Evidence) :
    review check_d7aad9c26b2b_6 e = .conflict ↔ conflictFacts check_d7aad9c26b2b_6 e :=
  conflict_iff check_d7aad9c26b2b_6 e
example : tests check_d7aad9c26b2b_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第十三条（节选）　禁止将农村地区的生活垃圾、农业生产废弃物和建筑垃圾混合投放、混合收集、混合运输和混合处理。
直接禁止行为
-/
def check_d37c537ce573_13 : Rule := ⟨.direct, "", "", "将农村地区的生活垃圾、农业生产废弃物和建筑垃圾混合投放、混合收集、混合运输和混合处理"⟩
theorem rule_d37c537ce573_13 (e : Evidence) :
    review check_d37c537ce573_13 e = .conflict ↔ conflictFacts check_d37c537ce573_13 e :=
  conflict_iff check_d37c537ce573_13 e
example : tests check_d37c537ce573_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第十四条（节选）　禁止在农村地区随意倾倒、抛撒、丢弃、堆放、遗撒或者焚烧生活垃圾。
直接禁止行为
-/
def check_d37c537ce573_14 : Rule := ⟨.direct, "", "", "在农村地区随意倾倒、抛撒、丢弃、堆放、遗撒或者焚烧生活垃圾"⟩
theorem rule_d37c537ce573_14 (e : Evidence) :
    review check_d37c537ce573_14 e = .conflict ↔ conflictFacts check_d37c537ce573_14 e :=
  conflict_iff check_d37c537ce573_14 e
example : tests check_d37c537ce573_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文节选
第十二条（节选）　禁止直接用于供暖和商品房开发入户。
直接禁止行为
-/
def check_690f2cf3bbcb_12 : Rule := ⟨.direct, "", "", "直接用于供暖和商品房开发入户"⟩
theorem rule_690f2cf3bbcb_12 (e : Evidence) :
    review check_690f2cf3bbcb_12 e = .conflict ↔ conflictFacts check_690f2cf3bbcb_12 e :=
  conflict_iff check_690f2cf3bbcb_12 e
example : tests check_690f2cf3bbcb_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
