import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第五条（节选）　禁止任何单位或者个人侵占、哄抢或者以其他方式破坏广播电视设施。
直接禁止行为
-/
def check_568a48b678f6_5 : Rule := ⟨.direct, "", "", "任何单位或者个人侵占、哄抢或者以其他方式破坏广播电视设施"⟩
theorem rule_568a48b678f6_5 (e : Evidence) :
    review check_568a48b678f6_5 e = .conflict ↔ conflictFacts check_568a48b678f6_5 e :=
  conflict_iff check_568a48b678f6_5 e
example : tests check_568a48b678f6_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第十二条（节选）　已在户籍所在村、居住村或者从事村务工作的村登记参加选举的村民，不得再参加其他地方村民委员会的选举。
直接禁止行为
-/
def check_ef70b5ebcc81_12 : Rule := ⟨.direct, "已在户籍所在村、居住村或者从事村务工作的村登记参加选举的村民，", "", "再参加其他地方村民委员会的选举"⟩
theorem rule_ef70b5ebcc81_12 (e : Evidence) :
    review check_ef70b5ebcc81_12 e = .conflict ↔ conflictFacts check_ef70b5ebcc81_12 e :=
  conflict_iff check_ef70b5ebcc81_12 e
example : tests check_ef70b5ebcc81_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第三十四条（节选）　禁止在特别保护地带建造坟墓。
直接禁止行为
-/
def check_0bc4ca759e9e_34 : Rule := ⟨.direct, "", "", "在特别保护地带建造坟墓"⟩
theorem rule_0bc4ca759e9e_34 (e : Evidence) :
    review check_0bc4ca759e9e_34 e = .conflict ↔ conflictFacts check_0bc4ca759e9e_34 e :=
  conflict_iff check_0bc4ca759e9e_34 e
example : tests check_0bc4ca759e9e_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第三条（节选）　禁止任何组织和个人侵占或破坏矿产资源。
直接禁止行为
-/
def check_db10386e0afb_3 : Rule := ⟨.direct, "", "", "任何组织和个人侵占或破坏矿产资源"⟩
theorem rule_db10386e0afb_3 (e : Evidence) :
    review check_db10386e0afb_3 e = .conflict ↔ conflictFacts check_db10386e0afb_3 e :=
  conflict_iff check_db10386e0afb_3 e
example : tests check_db10386e0afb_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
