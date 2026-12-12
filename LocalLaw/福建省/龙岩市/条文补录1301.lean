import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第二十一条（节选）　中小学校、幼儿园的建设和装修，禁止使用不合格或者对人体有毒有害的建筑材料。
直接禁止行为
-/
def check_7629b2acbbe3_21 : Rule := ⟨.direct, "中小学校、幼儿园的建设和装修，", "", "使用不合格或者对人体有毒有害的建筑材料"⟩
theorem rule_7629b2acbbe3_21 (e : Evidence) :
    review check_7629b2acbbe3_21 e = .conflict ↔ conflictFacts check_7629b2acbbe3_21 e :=
  conflict_iff check_7629b2acbbe3_21 e
example : tests check_7629b2acbbe3_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第三十一条（节选）　禁止以歪曲、贬损等方式开发利用客家文化资源。
直接禁止行为
-/
def check_c731c0733e39_31 : Rule := ⟨.direct, "", "", "以歪曲、贬损等方式开发利用客家文化资源"⟩
theorem rule_c731c0733e39_31 (e : Evidence) :
    review check_c731c0733e39_31 e = .conflict ↔ conflictFacts check_c731c0733e39_31 e :=
  conflict_iff check_c731c0733e39_31 e
example : tests check_c731c0733e39_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第二十一条（节选）　已建成的电动自行车停放、充电场所和配套设施不得擅自停用或者改作他用。
擅自行为限制
-/
def check_0d4b833aeb67_21 : Rule := ⟨.unilateral, "已建成的电动自行车停放、充电场所和配套设施", "擅自", "停用或者改作他用"⟩
theorem rule_0d4b833aeb67_21 (e : Evidence) :
    review check_0d4b833aeb67_21 e = .conflict ↔ conflictFacts check_0d4b833aeb67_21 e :=
  conflict_iff check_0d4b833aeb67_21 e
example : tests check_0d4b833aeb67_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第十九条（节选）　禁止在不可移动红色文化遗存保护范围和建设控制地带内存放易燃、易爆、易腐蚀物品。
直接禁止行为
-/
def check_099bab24fe28_19 : Rule := ⟨.direct, "", "", "在不可移动红色文化遗存保护范围和建设控制地带内存放易燃、易爆、易腐蚀物品"⟩
theorem rule_099bab24fe28_19 (e : Evidence) :
    review check_099bab24fe28_19 e = .conflict ↔ conflictFacts check_099bab24fe28_19 e :=
  conflict_iff check_099bab24fe28_19 e
example : tests check_099bab24fe28_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第二十二条（节选）　不可移动红色文化遗存实施原址保护，任何单位和个人不得擅自迁移、拆除。
擅自行为限制
-/
def check_099bab24fe28_22 : Rule := ⟨.unilateral, "不可移动红色文化遗存实施原址保护，任何单位和个人", "擅自", "迁移、拆除"⟩
theorem rule_099bab24fe28_22 (e : Evidence) :
    review check_099bab24fe28_22 e = .conflict ↔ conflictFacts check_099bab24fe28_22 e :=
  conflict_iff check_099bab24fe28_22 e
example : tests check_099bab24fe28_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第二十二条（节选）　历史地段保护范围内的建设活动不得改变传统格局和传统风貌。
直接禁止行为
-/
def check_2a2e8e301f15_22 : Rule := ⟨.direct, "历史地段保护范围内的建设活动", "", "改变传统格局和传统风貌"⟩
theorem rule_2a2e8e301f15_22 (e : Evidence) :
    review check_2a2e8e301f15_22 e = .conflict ↔ conflictFacts check_2a2e8e301f15_22 e :=
  conflict_iff check_2a2e8e301f15_22 e
example : tests check_2a2e8e301f15_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第二十三条（节选）　严格保护长汀历史文化名城的山体自然风貌，不得随意开挖山体、砍伐树木。
直接禁止行为
-/
def check_2a2e8e301f15_23 : Rule := ⟨.direct, "严格保护长汀历史文化名城的山体自然风貌，", "", "随意开挖山体、砍伐树木"⟩
theorem rule_2a2e8e301f15_23 (e : Evidence) :
    review check_2a2e8e301f15_23 e = .conflict ↔ conflictFacts check_2a2e8e301f15_23 e :=
  conflict_iff check_2a2e8e301f15_23 e
example : tests check_2a2e8e301f15_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第二十四条（节选）　控制历史城区内汀江、西河两岸新建临水建筑体量、檐口高度、色彩，不得破坏沿岸传统建筑风貌。
直接禁止行为
-/
def check_2a2e8e301f15_24 : Rule := ⟨.direct, "控制历史城区内汀江、西河两岸新建临水建筑体量、檐口高度、色彩，", "", "破坏沿岸传统建筑风貌"⟩
theorem rule_2a2e8e301f15_24 (e : Evidence) :
    review check_2a2e8e301f15_24 e = .conflict ↔ conflictFacts check_2a2e8e301f15_24 e :=
  conflict_iff check_2a2e8e301f15_24 e
example : tests check_2a2e8e301f15_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
