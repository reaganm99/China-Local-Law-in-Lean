import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第四条（节选）　村集体所有的财产受法律保护，禁止任何单位和个人侵占、哄抢、私分、破坏村集体所有财产。
直接禁止行为
-/
def check_edb23f184acc_4 : Rule := ⟨.direct, "村集体所有的财产受法律保护，", "", "任何单位和个人侵占、哄抢、私分、破坏村集体所有财产"⟩
theorem rule_edb23f184acc_4 (e : Evidence) :
    review check_edb23f184acc_4 e = .conflict ↔ conflictFacts check_edb23f184acc_4 e :=
  conflict_iff check_edb23f184acc_4 e
example : tests check_edb23f184acc_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
