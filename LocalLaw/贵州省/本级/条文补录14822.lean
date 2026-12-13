import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第十四条（节选）　已在户籍所在村、居住村、从事村务工作的村登记参加选举的人员，不得再参加其他地方村（居）民委员会的选举。
直接禁止行为
-/
def check_62ffca8ef43f_14 : Rule := ⟨.direct, "已在户籍所在村、居住村、从事村务工作的村登记参加选举的人员，", "", "再参加其他地方村（居）民委员会的选举"⟩
theorem rule_62ffca8ef43f_14 (e : Evidence) :
    review check_62ffca8ef43f_14 e = .conflict ↔ conflictFacts check_62ffca8ef43f_14 e :=
  conflict_iff check_62ffca8ef43f_14 e
example : tests check_62ffca8ef43f_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第二十二条（节选）　对同一违法行为，不得重复处罚。
直接禁止行为
-/
def check_75633743746a_22 : Rule := ⟨.direct, "对同一违法行为，", "", "重复处罚"⟩
theorem rule_75633743746a_22 (e : Evidence) :
    review check_75633743746a_22 e = .conflict ↔ conflictFacts check_75633743746a_22 e :=
  conflict_iff check_75633743746a_22 e
example : tests check_75633743746a_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
