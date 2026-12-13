import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第四十八条（节选）　禁止不符合污染防治要求的挂桨机船、流动加油船在㵲阳河流域内航行、停泊和作业。
直接禁止行为
-/
def check_5a1b3fc336a1_48 : Rule := ⟨.direct, "", "", "不符合污染防治要求的挂桨机船、流动加油船在㵲阳河流域内航行、停泊和作业"⟩
theorem rule_5a1b3fc336a1_48 (e : Evidence) :
    review check_5a1b3fc336a1_48 e = .conflict ↔ conflictFacts check_5a1b3fc336a1_48 e :=
  conflict_iff check_5a1b3fc336a1_48 e
example : tests check_5a1b3fc336a1_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
