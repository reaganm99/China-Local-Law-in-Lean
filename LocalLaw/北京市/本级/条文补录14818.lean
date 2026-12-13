import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第三十二条（节选）　禁止非法剥夺、限制妇女人身自由。
直接禁止行为
-/
def check_608c67bfe4b5_32 : Rule := ⟨.direct, "", "", "非法剥夺、限制妇女人身自由"⟩
theorem rule_608c67bfe4b5_32 (e : Evidence) :
    review check_608c67bfe4b5_32 e = .conflict ↔ conflictFacts check_608c67bfe4b5_32 e :=
  conflict_iff check_608c67bfe4b5_32 e
example : tests check_608c67bfe4b5_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第三条（节选）　禁止任何组织或者个人用任何手段侵占或者破坏矿产资源。
直接禁止行为
-/
def check_d3a0e77d33e0_3 : Rule := ⟨.direct, "", "", "任何组织或者个人用任何手段侵占或者破坏矿产资源"⟩
theorem rule_d3a0e77d33e0_3 (e : Evidence) :
    review check_d3a0e77d33e0_3 e = .conflict ↔ conflictFacts check_d3a0e77d33e0_3 e :=
  conflict_iff check_d3a0e77d33e0_3 e
example : tests check_d3a0e77d33e0_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第九条（节选）　禁止任何单位和个人进入他人依法设立的勘查作业区和矿区范围内勘查、开采。
直接禁止行为
-/
def check_d3a0e77d33e0_9 : Rule := ⟨.direct, "", "", "任何单位和个人进入他人依法设立的勘查作业区和矿区范围内勘查、开采"⟩
theorem rule_d3a0e77d33e0_9 (e : Evidence) :
    review check_d3a0e77d33e0_9 e = .conflict ↔ conflictFacts check_d3a0e77d33e0_9 e :=
  conflict_iff check_d3a0e77d33e0_9 e
example : tests check_d3a0e77d33e0_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
