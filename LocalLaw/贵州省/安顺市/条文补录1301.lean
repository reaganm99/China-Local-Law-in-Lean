import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第十五条（节选）　禁止任何单位、个人破坏或者损毁体现亚鲁王非物质文化遗产的乐器、兵器、器皿等实物。
直接禁止行为
-/
def check_4ffdf117a502_15 : Rule := ⟨.direct, "", "", "任何单位、个人破坏或者损毁体现亚鲁王非物质文化遗产的乐器、兵器、器皿等实物"⟩
theorem rule_4ffdf117a502_15 (e : Evidence) :
    review check_4ffdf117a502_15 e = .conflict ↔ conflictFacts check_4ffdf117a502_15 e :=
  conflict_iff check_4ffdf117a502_15 e
example : tests check_4ffdf117a502_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第十六条（节选）　禁止破坏或者损毁亚鲁王非物质文化遗产的古墓、古旧建（构）筑物和遗迹、遗址、山体等场所。
直接禁止行为
-/
def check_4ffdf117a502_16 : Rule := ⟨.direct, "", "", "破坏或者损毁亚鲁王非物质文化遗产的古墓、古旧建（构）筑物和遗迹、遗址、山体等场所"⟩
theorem rule_4ffdf117a502_16 (e : Evidence) :
    review check_4ffdf117a502_16 e = .conflict ↔ conflictFacts check_4ffdf117a502_16 e :=
  conflict_iff check_4ffdf117a502_16 e
example : tests check_4ffdf117a502_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第三十一条（节选）　禁止利用亚鲁王非物质文化遗产代表性项目进行虚假或者误导性宣传。
直接禁止行为
-/
def check_4ffdf117a502_31 : Rule := ⟨.direct, "", "", "利用亚鲁王非物质文化遗产代表性项目进行虚假或者误导性宣传"⟩
theorem rule_4ffdf117a502_31 (e : Evidence) :
    review check_4ffdf117a502_31 e = .conflict ↔ conflictFacts check_4ffdf117a502_31 e :=
  conflict_iff check_4ffdf117a502_31 e
example : tests check_4ffdf117a502_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第十四条（节选）　禁止城镇居民到农村购买宅基地及其建（构）筑物。
直接禁止行为
-/
def check_e20c5a812fd7_14 : Rule := ⟨.direct, "", "", "城镇居民到农村购买宅基地及其建（构）筑物"⟩
theorem rule_e20c5a812fd7_14 (e : Evidence) :
    review check_e20c5a812fd7_14 e = .conflict ↔ conflictFacts check_e20c5a812fd7_14 e :=
  conflict_iff check_e20c5a812fd7_14 e
example : tests check_e20c5a812fd7_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第二十五条（节选）　禁止污染水环境。
直接禁止行为
-/
def check_e20c5a812fd7_25 : Rule := ⟨.direct, "", "", "污染水环境"⟩
theorem rule_e20c5a812fd7_25 (e : Evidence) :
    review check_e20c5a812fd7_25 e = .conflict ↔ conflictFacts check_e20c5a812fd7_25 e :=
  conflict_iff check_e20c5a812fd7_25 e
example : tests check_e20c5a812fd7_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第二十九条（节选）　禁止占用村寨建设规划区域内的公共绿地建房。
直接禁止行为
-/
def check_e20c5a812fd7_29 : Rule := ⟨.direct, "", "", "占用村寨建设规划区域内的公共绿地建房"⟩
theorem rule_e20c5a812fd7_29 (e : Evidence) :
    review check_e20c5a812fd7_29 e = .conflict ↔ conflictFacts check_e20c5a812fd7_29 e :=
  conflict_iff check_e20c5a812fd7_29 e
example : tests check_e20c5a812fd7_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第十三条（节选）　虹山湖片区内，不得从事规划建设许可的公用设施以外的其他项目建设。
直接禁止行为
-/
def check_5948e66cd92b_13 : Rule := ⟨.direct, "虹山湖片区内，", "", "从事规划建设许可的公用设施以外的其他项目建设"⟩
theorem rule_5948e66cd92b_13 (e : Evidence) :
    review check_5948e66cd92b_13 e = .conflict ↔ conflictFacts check_5948e66cd92b_13 e :=
  conflict_iff check_5948e66cd92b_13 e
example : tests check_5948e66cd92b_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第十四条（节选）　虹山湖公园内，不得从事城镇房地产开发和新建、改建、扩建机关企事业单位、村（居）民委员会办公用房；
直接禁止行为
-/
def check_5948e66cd92b_14 : Rule := ⟨.direct, "虹山湖公园内，", "", "从事城镇房地产开发和新建、改建、扩建机关企事业单位、村（居）民委员会办公用房"⟩
theorem rule_5948e66cd92b_14 (e : Evidence) :
    review check_5948e66cd92b_14 e = .conflict ↔ conflictFacts check_5948e66cd92b_14 e :=
  conflict_iff check_5948e66cd92b_14 e
example : tests check_5948e66cd92b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
