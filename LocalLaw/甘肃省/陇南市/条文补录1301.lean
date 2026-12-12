import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第十六条（节选）　严格管理区内不得饲养、繁殖、经营禁养犬。
直接禁止行为
-/
def check_e400bf82e349_16 : Rule := ⟨.direct, "严格管理区内", "", "饲养、繁殖、经营禁养犬"⟩
theorem rule_e400bf82e349_16 (e : Evidence) :
    review check_e400bf82e349_16 e = .conflict ↔ conflictFacts check_e400bf82e349_16 e :=
  conflict_iff check_e400bf82e349_16 e
example : tests check_e400bf82e349_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第三十五条（节选）　物业服务人不得以业主拖欠物业服务费用为由限制或者变相限制专业服务。
直接禁止行为
-/
def check_7c74d41aef51_35 : Rule := ⟨.direct, "物业服务人", "", "以业主拖欠物业服务费用为由限制或者变相限制专业服务"⟩
theorem rule_7c74d41aef51_35 (e : Evidence) :
    review check_7c74d41aef51_35 e = .conflict ↔ conflictFacts check_7c74d41aef51_35 e :=
  conflict_iff check_7c74d41aef51_35 e
example : tests check_7c74d41aef51_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第十五条（节选）　新建公路、铁路、桥梁、输油输气管线、输变电工程、通讯工程等基础设施，不得穿越饮用水水源一级保护区；
直接禁止行为
-/
def check_83f1837a87aa_15 : Rule := ⟨.direct, "新建公路、铁路、桥梁、输油输气管线、输变电工程、通讯工程等基础设施，", "", "穿越饮用水水源一级保护区"⟩
theorem rule_83f1837a87aa_15 (e : Evidence) :
    review check_83f1837a87aa_15 e = .conflict ↔ conflictFacts check_83f1837a87aa_15 e :=
  conflict_iff check_83f1837a87aa_15 e
example : tests check_83f1837a87aa_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
