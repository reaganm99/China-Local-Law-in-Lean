import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第十七条（节选）　已在户籍所在地或者居住地登记参加村（居）民委员会选举的村民，不得再登记参加其他地方村（居）民委员会的选举。
直接禁止行为
-/
def check_8932e57a0540_17 : Rule := ⟨.direct, "已在户籍所在地或者居住地登记参加村（居）民委员会选举的村民，", "", "再登记参加其他地方村（居）民委员会的选举"⟩
theorem rule_8932e57a0540_17 (e : Evidence) :
    review check_8932e57a0540_17 e = .conflict ↔ conflictFacts check_8932e57a0540_17 e :=
  conflict_iff check_8932e57a0540_17 e
example : tests check_8932e57a0540_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第十二条（节选）　禁止制定机关通过制定规范性文件设定带有立法性质的规定。
直接禁止行为
-/
def check_4b078fa4f571_12 : Rule := ⟨.direct, "", "", "制定机关通过制定规范性文件设定带有立法性质的规定"⟩
theorem rule_4b078fa4f571_12 (e : Evidence) :
    review check_4b078fa4f571_12 e = .conflict ↔ conflictFacts check_4b078fa4f571_12 e :=
  conflict_iff check_4b078fa4f571_12 e
example : tests check_4b078fa4f571_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
