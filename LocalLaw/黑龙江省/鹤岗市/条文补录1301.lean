import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第十一条（节选）　禁止任何单位和个人向公园广场的水体水面倾倒、抛洒废弃物或者排放污水、废水。
直接禁止行为
-/
def check_2908e4d3bf54_11 : Rule := ⟨.direct, "", "", "任何单位和个人向公园广场的水体水面倾倒、抛洒废弃物或者排放污水、废水"⟩
theorem rule_2908e4d3bf54_11 (e : Evidence) :
    review check_2908e4d3bf54_11 e = .conflict ↔ conflictFacts check_2908e4d3bf54_11 e :=
  conflict_iff check_2908e4d3bf54_11 e
example : tests check_2908e4d3bf54_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第十四条（节选）　公园广场不得新增进驻单位和住户。
直接禁止行为
-/
def check_2908e4d3bf54_14 : Rule := ⟨.direct, "公园广场", "", "新增进驻单位和住户"⟩
theorem rule_2908e4d3bf54_14 (e : Evidence) :
    review check_2908e4d3bf54_14 e = .conflict ↔ conflictFacts check_2908e4d3bf54_14 e :=
  conflict_iff check_2908e4d3bf54_14 e
example : tests check_2908e4d3bf54_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第七条（节选）　本市行政区域内禁止制造、销售违反法律法规或者违背公序良俗的丧葬用品。
直接禁止行为
-/
def check_c876273e193c_7 : Rule := ⟨.direct, "本市行政区域内", "", "制造、销售违反法律法规或者违背公序良俗的丧葬用品"⟩
theorem rule_c876273e193c_7 (e : Evidence) :
    review check_c876273e193c_7 e = .conflict ↔ conflictFacts check_c876273e193c_7 e :=
  conflict_iff check_c876273e193c_7 e
example : tests check_c876273e193c_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第十九条（节选）　河道管理范围内土地的使用，不得损害河道功能和影响河道安全。
直接禁止行为
-/
def check_b1c99735ff53_19 : Rule := ⟨.direct, "河道管理范围内土地的使用，", "", "损害河道功能和影响河道安全"⟩
theorem rule_b1c99735ff53_19 (e : Evidence) :
    review check_b1c99735ff53_19 e = .conflict ↔ conflictFacts check_b1c99735ff53_19 e :=
  conflict_iff check_b1c99735ff53_19 e
example : tests check_b1c99735ff53_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
