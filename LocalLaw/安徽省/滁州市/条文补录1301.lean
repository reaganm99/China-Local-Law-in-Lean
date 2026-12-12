import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第十四条（节选）　市场主体提交的年度报告涉及政府各有关部门已有的信息，政府各有关部门不得要求市场主体重复提交。
直接禁止行为
-/
def check_3a4a2cfe2c46_14 : Rule := ⟨.direct, "市场主体提交的年度报告涉及政府各有关部门已有的信息，政府各有关部门", "", "要求市场主体重复提交"⟩
theorem rule_3a4a2cfe2c46_14 (e : Evidence) :
    review check_3a4a2cfe2c46_14 e = .conflict ↔ conflictFacts check_3a4a2cfe2c46_14 e :=
  conflict_iff check_3a4a2cfe2c46_14 e
example : tests check_3a4a2cfe2c46_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第十六条（节选）　历史建筑的修缮不得改变原有形式、高度、体量、风格、色彩等。
直接禁止行为
-/
def check_1ee4ce11d046_16 : Rule := ⟨.direct, "历史建筑的修缮", "", "改变原有形式、高度、体量、风格、色彩等"⟩
theorem rule_1ee4ce11d046_16 (e : Evidence) :
    review check_1ee4ce11d046_16 e = .conflict ↔ conflictFacts check_1ee4ce11d046_16 e :=
  conflict_iff check_1ee4ce11d046_16 e
example : tests check_1ee4ce11d046_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第十二条（节选）　在饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_ce9b5e1b2b82_12 : Rule := ⟨.direct, "在饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_ce9b5e1b2b82_12 (e : Evidence) :
    review check_ce9b5e1b2b82_12 e = .conflict ↔ conflictFacts check_ce9b5e1b2b82_12 e :=
  conflict_iff check_ce9b5e1b2b82_12 e
example : tests check_ce9b5e1b2b82_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第三十五条（节选）　拒不改正的，车辆不得上道路行驶。
直接禁止行为
-/
def check_ad7f44e6dc70_35 : Rule := ⟨.direct, "拒不改正的，车辆", "", "上道路行驶"⟩
theorem rule_ad7f44e6dc70_35 (e : Evidence) :
    review check_ad7f44e6dc70_35 e = .conflict ↔ conflictFacts check_ad7f44e6dc70_35 e :=
  conflict_iff check_ad7f44e6dc70_35 e
example : tests check_ad7f44e6dc70_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第十九条（节选）　风景名胜区内禁止私埋乱葬、修坟立碑。
直接禁止行为
-/
def check_a247c38206bb_19 : Rule := ⟨.direct, "风景名胜区内", "", "私埋乱葬、修坟立碑"⟩
theorem rule_a247c38206bb_19 (e : Evidence) :
    review check_a247c38206bb_19 e = .conflict ↔ conflictFacts check_a247c38206bb_19 e :=
  conflict_iff check_a247c38206bb_19 e
example : tests check_a247c38206bb_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第十六条（节选）　餐厨垃圾产生、收运、处置单位和个人不得随意倾倒、抛撒、堆放、焚烧或者填埋餐厨垃圾。
直接禁止行为
-/
def check_c34574dd3030_16 : Rule := ⟨.direct, "餐厨垃圾产生、收运、处置单位和个人", "", "随意倾倒、抛撒、堆放、焚烧或者填埋餐厨垃圾"⟩
theorem rule_c34574dd3030_16 (e : Evidence) :
    review check_c34574dd3030_16 e = .conflict ↔ conflictFacts check_c34574dd3030_16 e :=
  conflict_iff check_c34574dd3030_16 e
example : tests check_c34574dd3030_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第十七条（节选）　禁止将餐厨垃圾及其加工物用于食品生产加工。
直接禁止行为
-/
def check_c34574dd3030_17 : Rule := ⟨.direct, "", "", "将餐厨垃圾及其加工物用于食品生产加工"⟩
theorem rule_c34574dd3030_17 (e : Evidence) :
    review check_c34574dd3030_17 e = .conflict ↔ conflictFacts check_c34574dd3030_17 e :=
  conflict_iff check_c34574dd3030_17 e
example : tests check_c34574dd3030_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
