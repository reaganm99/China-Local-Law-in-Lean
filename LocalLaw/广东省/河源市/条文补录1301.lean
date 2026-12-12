import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第十五条（节选）　禁止将废弃大件家具或者家庭建筑废弃料、装修废弃物投放到垃圾分类收集点或者收集容器内。
直接禁止行为
-/
def check_c1ef0ed3419a_15 : Rule := ⟨.direct, "", "", "将废弃大件家具或者家庭建筑废弃料、装修废弃物投放到垃圾分类收集点或者收集容器内"⟩
theorem rule_c1ef0ed3419a_15 (e : Evidence) :
    review check_c1ef0ed3419a_15 e = .conflict ↔ conflictFacts check_c1ef0ed3419a_15 e :=
  conflict_iff check_c1ef0ed3419a_15 e
example : tests check_c1ef0ed3419a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第四条（节选）　地方性法规不得与宪法、法律、行政法规和本省的地方性法规相抵触。
直接禁止行为
-/
def check_e7f25b64f67b_4 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规和本省的地方性法规相抵触"⟩
theorem rule_e7f25b64f67b_4 (e : Evidence) :
    review check_e7f25b64f67b_4 e = .conflict ↔ conflictFacts check_e7f25b64f67b_4 e :=
  conflict_iff check_e7f25b64f67b_4 e
example : tests check_e7f25b64f67b_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第十条（节选）　禁止任何单位和个人以歪曲、贬损、丑化等方式利用革命旧址。
直接禁止行为
-/
def check_3639ae57cd04_10 : Rule := ⟨.direct, "", "", "任何单位和个人以歪曲、贬损、丑化等方式利用革命旧址"⟩
theorem rule_3639ae57cd04_10 (e : Evidence) :
    review check_3639ae57cd04_10 e = .conflict ↔ conflictFacts check_3639ae57cd04_10 e :=
  conflict_iff check_3639ae57cd04_10 e
example : tests check_3639ae57cd04_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
