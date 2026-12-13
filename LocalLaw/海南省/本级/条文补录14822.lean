import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第十六条（节选）　已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。
直接禁止行为
-/
def check_95be9d924bec_16 : Rule := ⟨.direct, "已在户籍所在村或者居住村登记参加选举的村民，", "", "再参加其他地方村民委员会的选举"⟩
theorem rule_95be9d924bec_16 (e : Evidence) :
    review check_95be9d924bec_16 e = .conflict ↔ conflictFacts check_95be9d924bec_16 e :=
  conflict_iff check_95be9d924bec_16 e
example : tests check_95be9d924bec_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第三十一条（节选）　禁止任何单位和个人以任何方式窃电。
直接禁止行为
-/
def check_b939f600d908_31 : Rule := ⟨.direct, "", "", "任何单位和个人以任何方式窃电"⟩
theorem rule_b939f600d908_31 (e : Evidence) :
    review check_b939f600d908_31 e = .conflict ↔ conflictFacts check_b939f600d908_31 e :=
  conflict_iff check_b939f600d908_31 e
example : tests check_b939f600d908_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第三条（节选）　禁止任何单位或者个人非法占用、破坏矿产资源。
直接禁止行为
-/
def check_06c0be1e6aae_3 : Rule := ⟨.direct, "", "", "任何单位或者个人非法占用、破坏矿产资源"⟩
theorem rule_06c0be1e6aae_3 (e : Evidence) :
    review check_06c0be1e6aae_3 e = .conflict ↔ conflictFacts check_06c0be1e6aae_3 e :=
  conflict_iff check_06c0be1e6aae_3 e
example : tests check_06c0be1e6aae_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
