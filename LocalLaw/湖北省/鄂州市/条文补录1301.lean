import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第十五条（节选）　禁止伪造、变造或者买卖与养犬和从事犬只经营活动相关的证件、证明、标识。
直接禁止行为
-/
def check_ed78a2cbabdc_15 : Rule := ⟨.direct, "", "", "伪造、变造或者买卖与养犬和从事犬只经营活动相关的证件、证明、标识"⟩
theorem rule_ed78a2cbabdc_15 (e : Evidence) :
    review check_ed78a2cbabdc_15 e = .conflict ↔ conflictFacts check_ed78a2cbabdc_15 e :=
  conflict_iff check_ed78a2cbabdc_15 e
example : tests check_ed78a2cbabdc_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第十四条（节选）　禁止在湖泊控制区内从事可能对湖泊产生污染的项目建设和其他危害湖泊生态环境的活动。
直接禁止行为
-/
def check_2def3514f422_14 : Rule := ⟨.direct, "", "", "在湖泊控制区内从事可能对湖泊产生污染的项目建设和其他危害湖泊生态环境的活动"⟩
theorem rule_2def3514f422_14 (e : Evidence) :
    review check_2def3514f422_14 e = .conflict ↔ conflictFacts check_2def3514f422_14 e :=
  conflict_iff check_2def3514f422_14 e
example : tests check_2def3514f422_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第十八条（节选）　禁止将湖泊水域承包给经营者养殖。
直接禁止行为
-/
def check_2def3514f422_18 : Rule := ⟨.direct, "", "", "将湖泊水域承包给经营者养殖"⟩
theorem rule_2def3514f422_18 (e : Evidence) :
    review check_2def3514f422_18 e = .conflict ↔ conflictFacts check_2def3514f422_18 e :=
  conflict_iff check_2def3514f422_18 e
example : tests check_2def3514f422_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第二十条（节选）　禁止在湖泊、入湖港最高水位线以下的滩地和岸坡倾倒、堆放、贮存固体废物和其他污染物。
直接禁止行为
-/
def check_2def3514f422_20 : Rule := ⟨.direct, "", "", "在湖泊、入湖港最高水位线以下的滩地和岸坡倾倒、堆放、贮存固体废物和其他污染物"⟩
theorem rule_2def3514f422_20 (e : Evidence) :
    review check_2def3514f422_20 e = .conflict ↔ conflictFacts check_2def3514f422_20 e :=
  conflict_iff check_2def3514f422_20 e
example : tests check_2def3514f422_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第二十九条（节选）　禁止对湖泊保护范围内的山体实施采石、采矿、取土和采伐林木等破坏湖泊生态环境的行为；
直接禁止行为
-/
def check_2def3514f422_29 : Rule := ⟨.direct, "", "", "对湖泊保护范围内的山体实施采石、采矿、取土和采伐林木等破坏湖泊生态环境的行为"⟩
theorem rule_2def3514f422_29 (e : Evidence) :
    review check_2def3514f422_29 e = .conflict ↔ conflictFacts check_2def3514f422_29 e :=
  conflict_iff check_2def3514f422_29 e
example : tests check_2def3514f422_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第二十三条（节选）　禁止使用列入国务院有关部门公布的淘汰名录的技术、工艺、设备和材料。
直接禁止行为
-/
def check_f56d63836b01_23 : Rule := ⟨.direct, "", "", "使用列入国务院有关部门公布的淘汰名录的技术、工艺、设备和材料"⟩
theorem rule_f56d63836b01_23 (e : Evidence) :
    review check_f56d63836b01_23 e = .conflict ↔ conflictFacts check_f56d63836b01_23 e :=
  conflict_iff check_f56d63836b01_23 e
example : tests check_f56d63836b01_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
