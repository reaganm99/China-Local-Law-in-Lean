import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第六条（节选）　本市地方性法规不得与宪法、法律、行政法规和省地方性法规相抵触。
直接禁止行为
-/
def check_66e50e816a9c_6 : Rule := ⟨.direct, "本市地方性法规", "", "与宪法、法律、行政法规和省地方性法规相抵触"⟩
theorem rule_66e50e816a9c_6 (e : Evidence) :
    review check_66e50e816a9c_6 e = .conflict ↔ conflictFacts check_66e50e816a9c_6 e :=
  conflict_iff check_66e50e816a9c_6 e
example : tests check_66e50e816a9c_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第十一条（节选）　公园内不得建设与公园功能无关的建（构）筑物。
直接禁止行为
-/
def check_d9fef56c45ff_11 : Rule := ⟨.direct, "公园内", "", "建设与公园功能无关的建（构）筑物"⟩
theorem rule_d9fef56c45ff_11 (e : Evidence) :
    review check_d9fef56c45ff_11 e = .conflict ↔ conflictFacts check_d9fef56c45ff_11 e :=
  conflict_iff check_d9fef56c45ff_11 e
example : tests check_d9fef56c45ff_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第八条（节选）　禁止违法占用、损害自然岸线。
直接禁止行为
-/
def check_305e53522c2a_8 : Rule := ⟨.direct, "", "", "违法占用、损害自然岸线"⟩
theorem rule_305e53522c2a_8 (e : Evidence) :
    review check_305e53522c2a_8 e = .conflict ↔ conflictFacts check_305e53522c2a_8 e :=
  conflict_iff check_305e53522c2a_8 e
example : tests check_305e53522c2a_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第十一条（节选）　不得挪用、转借、涂改、伪造、变造或者使用伪造、变造的电动自行车行驶证和号牌。
直接禁止行为
-/
def check_ffa451c7b02c_11 : Rule := ⟨.direct, "", "", "挪用、转借、涂改、伪造、变造或者使用伪造、变造的电动自行车行驶证和号牌"⟩
theorem rule_ffa451c7b02c_11 (e : Evidence) :
    review check_ffa451c7b02c_11 e = .conflict ↔ conflictFacts check_ffa451c7b02c_11 e :=
  conflict_iff check_ffa451c7b02c_11 e
example : tests check_ffa451c7b02c_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
