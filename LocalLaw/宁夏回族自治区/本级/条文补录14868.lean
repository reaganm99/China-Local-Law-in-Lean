import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第三十一条（节选）　禁止任何单位和个人为他人做假节育手术或者非法摘取宫内节育器、皮下埋植剂。
直接禁止行为
-/
def check_d5e54530b5b8_31 : Rule := ⟨.direct, "", "", "任何单位和个人为他人做假节育手术或者非法摘取宫内节育器、皮下埋植剂"⟩
theorem rule_d5e54530b5b8_31 (e : Evidence) :
    review check_d5e54530b5b8_31 e = .conflict ↔ conflictFacts check_d5e54530b5b8_31 e :=
  conflict_iff check_d5e54530b5b8_31 e
example : tests check_d5e54530b5b8_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第二十七条（节选）　禁止任何单位和个人闲置、荒芜基本农田。
直接禁止行为
-/
def check_8cc958491582_27 : Rule := ⟨.direct, "", "", "任何单位和个人闲置、荒芜基本农田"⟩
theorem rule_8cc958491582_27 (e : Evidence) :
    review check_8cc958491582_27 e = .conflict ↔ conflictFacts check_8cc958491582_27 e :=
  conflict_iff check_8cc958491582_27 e
example : tests check_8cc958491582_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第十五条（节选）　父母要教育子女遵纪守法，不得纵容包庇子女的违法犯罪行为。
直接禁止行为
-/
def check_1563c21dc89d_15 : Rule := ⟨.direct, "父母要教育子女遵纪守法，", "", "纵容包庇子女的违法犯罪行为"⟩
theorem rule_1563c21dc89d_15 (e : Evidence) :
    review check_1563c21dc89d_15 e = .conflict ↔ conflictFacts check_1563c21dc89d_15 e :=
  conflict_iff check_1563c21dc89d_15 e
example : tests check_1563c21dc89d_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
