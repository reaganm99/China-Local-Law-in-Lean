import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第三十四条（节选）　禁止违反有关规定将城镇生活垃圾、建筑垃圾、工业废弃物等向指定场所以外的乡村转移、倾倒、填埋。
直接禁止行为
-/
def check_d069bc92b48a_34 : Rule := ⟨.direct, "", "", "违反有关规定将城镇生活垃圾、建筑垃圾、工业废弃物等向指定场所以外的乡村转移、倾倒、填埋"⟩
theorem rule_d069bc92b48a_34 (e : Evidence) :
    review check_d069bc92b48a_34 e = .conflict ↔ conflictFacts check_d069bc92b48a_34 e :=
  conflict_iff check_d069bc92b48a_34 e
example : tests check_d069bc92b48a_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
