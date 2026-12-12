import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第二十八条（节选）　徽州古城核心保护区内，不得散放饲养的宠物。
直接禁止行为
-/
def check_e00c3f7fa86a_28 : Rule := ⟨.direct, "徽州古城核心保护区内，", "", "散放饲养的宠物"⟩
theorem rule_e00c3f7fa86a_28 (e : Evidence) :
    review check_e00c3f7fa86a_28 e = .conflict ↔ conflictFacts check_e00c3f7fa86a_28 e :=
  conflict_iff check_e00c3f7fa86a_28 e
example : tests check_e00c3f7fa86a_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第二十九条（节选）　徽州古城保护范围内，不得擅自拆除历史建筑中具有历史、艺术、科学价值的砖、木、石雕等建筑构件。
擅自行为限制
-/
def check_e00c3f7fa86a_29 : Rule := ⟨.unilateral, "徽州古城保护范围内，", "擅自", "拆除历史建筑中具有历史、艺术、科学价值的砖、木、石雕等建筑构件"⟩
theorem rule_e00c3f7fa86a_29 (e : Evidence) :
    review check_e00c3f7fa86a_29 e = .conflict ↔ conflictFacts check_e00c3f7fa86a_29 e :=
  conflict_iff check_e00c3f7fa86a_29 e
example : tests check_e00c3f7fa86a_29 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第十五条（节选）　禁止个人饲养烈性犬。
直接禁止行为
-/
def check_1697c28ebab5_15 : Rule := ⟨.direct, "", "", "个人饲养烈性犬"⟩
theorem rule_1697c28ebab5_15 (e : Evidence) :
    review check_1697c28ebab5_15 e = .conflict ↔ conflictFacts check_1697c28ebab5_15 e :=
  conflict_iff check_1697c28ebab5_15 e
example : tests check_1697c28ebab5_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第二十七条（节选）　鼓励相关行业协会、动物保护组织等社会组织收容、领养无主犬只，收容、领养的犬只不得用于经营活动。
直接禁止行为
-/
def check_1697c28ebab5_27 : Rule := ⟨.direct, "鼓励相关行业协会、动物保护组织等社会组织收容、领养无主犬只，收容、领养的犬只", "", "用于经营活动"⟩
theorem rule_1697c28ebab5_27 (e : Evidence) :
    review check_1697c28ebab5_27 e = .conflict ↔ conflictFacts check_1697c28ebab5_27 e :=
  conflict_iff check_1697c28ebab5_27 e
example : tests check_1697c28ebab5_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第十七条（节选）　不得传播假吃、催吐、猎奇等宣扬量大多吃、暴饮暴食以及其他铺张浪费行为。
直接禁止行为
-/
def check_68630ddc37b0_17 : Rule := ⟨.direct, "", "", "传播假吃、催吐、猎奇等宣扬量大多吃、暴饮暴食以及其他铺张浪费行为"⟩
theorem rule_68630ddc37b0_17 (e : Evidence) :
    review check_68630ddc37b0_17 e = .conflict ↔ conflictFacts check_68630ddc37b0_17 e :=
  conflict_iff check_68630ddc37b0_17 e
example : tests check_68630ddc37b0_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第十六条（节选）　禁止在室内公共场所和其他有禁烟标志的场所吸烟。
直接禁止行为
-/
def check_96bf4bd3dc1d_16 : Rule := ⟨.direct, "", "", "在室内公共场所和其他有禁烟标志的场所吸烟"⟩
theorem rule_96bf4bd3dc1d_16 (e : Evidence) :
    review check_96bf4bd3dc1d_16 e = .conflict ↔ conflictFacts check_96bf4bd3dc1d_16 e :=
  conflict_iff check_96bf4bd3dc1d_16 e
example : tests check_96bf4bd3dc1d_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第十五条（节选）　游客和其他人员不得擅自进入未开发、开放区域进行游览、露营、探险、攀岩等活动。
擅自行为限制
-/
def check_cd4986b2bce7_15 : Rule := ⟨.unilateral, "游客和其他人员", "擅自", "进入未开发、开放区域进行游览、露营、探险、攀岩等活动"⟩
theorem rule_cd4986b2bce7_15 (e : Evidence) :
    review check_cd4986b2bce7_15 e = .conflict ↔ conflictFacts check_cd4986b2bce7_15 e :=
  conflict_iff check_cd4986b2bce7_15 e
example : tests check_cd4986b2bce7_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
