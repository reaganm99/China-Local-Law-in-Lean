import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第三十九条（节选）　禁止占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只饲养、销售、诊疗、美容、寄养、训练、展览、表演等活动。
直接禁止行为
-/
def check_c6cc90aee13c_39 : Rule := ⟨.direct, "", "", "占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只饲养、销售、诊疗、美容、寄养、训练、展览、表演等活动"⟩
theorem rule_c6cc90aee13c_39 (e : Evidence) :
    review check_c6cc90aee13c_39 e = .conflict ↔ conflictFacts check_c6cc90aee13c_39 e :=
  conflict_iff check_c6cc90aee13c_39 e
example : tests check_c6cc90aee13c_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
