import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第八条（节选）　林木管护资金实行专项管理，任何单位和个人不得挪用、挤占、截留。
直接禁止行为
-/
def check_25ff0a544b86_8 : Rule := ⟨.direct, "林木管护资金实行专项管理，任何单位和个人", "", "挪用、挤占、截留"⟩
theorem rule_25ff0a544b86_8 (e : Evidence) :
    review check_25ff0a544b86_8 e = .conflict ↔ conflictFacts check_25ff0a544b86_8 e :=
  conflict_iff check_25ff0a544b86_8 e
example : tests check_25ff0a544b86_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第九条（节选）　不得超范围、超剂量使用农业投入品。
直接禁止行为
-/
def check_c22d4a6dd07b_9 : Rule := ⟨.direct, "", "", "超范围、超剂量使用农业投入品"⟩
theorem rule_c22d4a6dd07b_9 (e : Evidence) :
    review check_c22d4a6dd07b_9 e = .conflict ↔ conflictFacts check_c22d4a6dd07b_9 e :=
  conflict_iff check_c22d4a6dd07b_9 e
example : tests check_c22d4a6dd07b_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第十六条（节选）　不得将葡萄干与有毒有害物质一同储存、运输。
直接禁止行为
-/
def check_c22d4a6dd07b_16 : Rule := ⟨.direct, "", "", "将葡萄干与有毒有害物质一同储存、运输"⟩
theorem rule_c22d4a6dd07b_16 (e : Evidence) :
    review check_c22d4a6dd07b_16 e = .conflict ↔ conflictFacts check_c22d4a6dd07b_16 e :=
  conflict_iff check_c22d4a6dd07b_16 e
example : tests check_c22d4a6dd07b_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
