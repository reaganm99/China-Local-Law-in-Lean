import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第三十八条（节选）　禁止违法将污染环境、破坏生态的产业、企业向农村转移。
直接禁止行为
-/
def check_27fb002d2d23_38 : Rule := ⟨.direct, "", "", "违法将污染环境、破坏生态的产业、企业向农村转移"⟩
theorem rule_27fb002d2d23_38 (e : Evidence) :
    review check_27fb002d2d23_38 e = .conflict ↔ conflictFacts check_27fb002d2d23_38 e :=
  conflict_iff check_27fb002d2d23_38 e
example : tests check_27fb002d2d23_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第四十五条（节选）　禁止伪造、变造、买卖、租借采伐许可证。
直接禁止行为
-/
def check_f705b04fed9c_45 : Rule := ⟨.direct, "", "", "伪造、变造、买卖、租借采伐许可证"⟩
theorem rule_f705b04fed9c_45 (e : Evidence) :
    review check_f705b04fed9c_45 e = .conflict ↔ conflictFacts check_f705b04fed9c_45 e :=
  conflict_iff check_f705b04fed9c_45 e
example : tests check_f705b04fed9c_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
