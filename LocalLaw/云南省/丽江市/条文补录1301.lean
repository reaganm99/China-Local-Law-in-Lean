import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第二十二条（节选）　旅行社安排导游服务，不得要求导游垫付或者向导游收取任何费用。
直接禁止行为
-/
def check_d62a4ddcdbe3_22 : Rule := ⟨.direct, "旅行社安排导游服务，", "", "要求导游垫付或者向导游收取任何费用"⟩
theorem rule_d62a4ddcdbe3_22 (e : Evidence) :
    review check_d62a4ddcdbe3_22 e = .conflict ↔ conflictFacts check_d62a4ddcdbe3_22 e :=
  conflict_iff check_d62a4ddcdbe3_22 e
example : tests check_d62a4ddcdbe3_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第十六条（节选）　在雨污分流区域，不得将雨水管网和污水管网混接或者将污水排入雨水管网。
直接禁止行为
-/
def check_05e1837b6982_16 : Rule := ⟨.direct, "在雨污分流区域，", "", "将雨水管网和污水管网混接或者将污水排入雨水管网"⟩
theorem rule_05e1837b6982_16 (e : Evidence) :
    review check_05e1837b6982_16 e = .conflict ↔ conflictFacts check_05e1837b6982_16 e :=
  conflict_iff check_05e1837b6982_16 e
example : tests check_05e1837b6982_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第十八条（节选）　在准保护区内，禁止新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_c3ea6ddcb00c_18 : Rule := ⟨.direct, "在准保护区内，", "", "新建、扩建对水体污染严重的建设项目"⟩
theorem rule_c3ea6ddcb00c_18 (e : Evidence) :
    review check_c3ea6ddcb00c_18 e = .conflict ↔ conflictFacts check_c3ea6ddcb00c_18 e :=
  conflict_iff check_c3ea6ddcb00c_18 e
example : tests check_c3ea6ddcb00c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
