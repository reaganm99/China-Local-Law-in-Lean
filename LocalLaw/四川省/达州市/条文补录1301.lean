import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第九条（节选）　市、县级人民政府及其有关部门不得以备案、注册、年检、认定、认证、指定、要求设立分公司等形式设定或者变相设定准入障碍。
直接禁止行为
-/
def check_3940ffaaecd4_9 : Rule := ⟨.direct, "市、县级人民政府及其有关部门", "", "以备案、注册、年检、认定、认证、指定、要求设立分公司等形式设定或者变相设定准入障碍"⟩
theorem rule_3940ffaaecd4_9 (e : Evidence) :
    review check_3940ffaaecd4_9 e = .conflict ↔ conflictFacts check_3940ffaaecd4_9 e :=
  conflict_iff check_3940ffaaecd4_9 e
example : tests check_3940ffaaecd4_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第二十六条（节选）　禁止在传统村落核心保护区范围内新建、扩建与传统村落保护无关的建（构）筑物。
直接禁止行为
-/
def check_d2db3588535e_26 : Rule := ⟨.direct, "", "", "在传统村落核心保护区范围内新建、扩建与传统村落保护无关的建（构）筑物"⟩
theorem rule_d2db3588535e_26 (e : Evidence) :
    review check_d2db3588535e_26 e = .conflict ↔ conflictFacts check_d2db3588535e_26 e :=
  conflict_iff check_d2db3588535e_26 e
example : tests check_d2db3588535e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第十八条（节选）　城区农贸市场周边200米内不得擅自设置销售食用农产品的临时摊点。
擅自行为限制
-/
def check_f239a5ad7142_18 : Rule := ⟨.unilateral, "城区农贸市场周边200米内", "擅自", "设置销售食用农产品的临时摊点"⟩
theorem rule_f239a5ad7142_18 (e : Evidence) :
    review check_f239a5ad7142_18 e = .conflict ↔ conflictFacts check_f239a5ad7142_18 e :=
  conflict_iff check_f239a5ad7142_18 e
example : tests check_f239a5ad7142_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第二十条（节选）　按照规划建成的公共停车场、专用停车场，任何单位和个人不得擅自改变用途、缩小使用范围或者停止使用。
擅自行为限制
-/
def check_845971afebf1_20 : Rule := ⟨.unilateral, "按照规划建成的公共停车场、专用停车场，任何单位和个人", "擅自", "改变用途、缩小使用范围或者停止使用"⟩
theorem rule_845971afebf1_20 (e : Evidence) :
    review check_845971afebf1_20 e = .conflict ↔ conflictFacts check_845971afebf1_20 e :=
  conflict_iff check_845971afebf1_20 e
example : tests check_845971afebf1_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第十八条（节选）　运营企业不得转让、出租或者变相转让、出租城市公共汽车客运线路运营权。
直接禁止行为
-/
def check_a1349aab887a_18 : Rule := ⟨.direct, "运营企业", "", "转让、出租或者变相转让、出租城市公共汽车客运线路运营权"⟩
theorem rule_a1349aab887a_18 (e : Evidence) :
    review check_a1349aab887a_18 e = .conflict ↔ conflictFacts check_a1349aab887a_18 e :=
  conflict_iff check_a1349aab887a_18 e
example : tests check_a1349aab887a_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第十六条（节选）　禁止擅自在建（构）筑物的顶部搭建雨棚、遮阳蓬帐等建（构）筑物。
擅自行为限制
-/
def check_efa1d446a626_16 : Rule := ⟨.unilateral, "", "擅自", "在建（构）筑物的顶部搭建雨棚、遮阳蓬帐等建（构）筑物"⟩
theorem rule_efa1d446a626_16 (e : Evidence) :
    review check_efa1d446a626_16 e = .conflict ↔ conflictFacts check_efa1d446a626_16 e :=
  conflict_iff check_efa1d446a626_16 e
example : tests check_efa1d446a626_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第十九条（节选）　禁止擅自在城市道路、广场、城市桥梁、人行天桥、绿地、河道范围内等公共场地搭建设施、摆摊设点、堆放物料、兜售物品、生产加工、营销宣传、摆酒设宴等影响市容和环境卫生。
擅自行为限制
-/
def check_efa1d446a626_19 : Rule := ⟨.unilateral, "", "擅自", "在城市道路、广场、城市桥梁、人行天桥、绿地、河道范围内等公共场地搭建设施、摆摊设点、堆放物料、兜售物品、生产加工、营销宣传、摆酒设宴等影响市容和环境卫生"⟩
theorem rule_efa1d446a626_19 (e : Evidence) :
    review check_efa1d446a626_19 e = .conflict ↔ conflictFacts check_efa1d446a626_19 e :=
  conflict_iff check_efa1d446a626_19 e
example : tests check_efa1d446a626_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第二十四条（节选）　禁止违法占用车行道、人行道、广场、公交专用道等公共区域停放车辆或者停放经营。
直接禁止行为
-/
def check_efa1d446a626_24 : Rule := ⟨.direct, "", "", "违法占用车行道、人行道、广场、公交专用道等公共区域停放车辆或者停放经营"⟩
theorem rule_efa1d446a626_24 (e : Evidence) :
    review check_efa1d446a626_24 e = .conflict ↔ conflictFacts check_efa1d446a626_24 e :=
  conflict_iff check_efa1d446a626_24 e
example : tests check_efa1d446a626_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第二十五条（节选）　任何单位和个人不得擅自在城市道路、广场等公共场地设置隔离桩、隔离栏、地锁、水泥墩等隔离设施；
擅自行为限制
-/
def check_efa1d446a626_25 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "在城市道路、广场等公共场地设置隔离桩、隔离栏、地锁、水泥墩等隔离设施"⟩
theorem rule_efa1d446a626_25 (e : Evidence) :
    review check_efa1d446a626_25 e = .conflict ↔ conflictFacts check_efa1d446a626_25 e :=
  conflict_iff check_efa1d446a626_25 e
example : tests check_efa1d446a626_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第四十二条（节选）　禁止在城市道路、广场、公园、绿地（带）、居民小区、河道管理范围内等非指定场所抛撒、焚烧祭祀用品。
直接禁止行为
-/
def check_efa1d446a626_42 : Rule := ⟨.direct, "", "", "在城市道路、广场、公园、绿地（带）、居民小区、河道管理范围内等非指定场所抛撒、焚烧祭祀用品"⟩
theorem rule_efa1d446a626_42 (e : Evidence) :
    review check_efa1d446a626_42 e = .conflict ↔ conflictFacts check_efa1d446a626_42 e :=
  conflict_iff check_efa1d446a626_42 e
example : tests check_efa1d446a626_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第十六条（节选）　禁止擅自设置、移动、拆除保护标识和界桩。
擅自行为限制
-/
def check_79bd50ab3973_16 : Rule := ⟨.unilateral, "", "擅自", "设置、移动、拆除保护标识和界桩"⟩
theorem rule_79bd50ab3973_16 (e : Evidence) :
    review check_79bd50ab3973_16 e = .conflict ↔ conflictFacts check_79bd50ab3973_16 e :=
  conflict_iff check_79bd50ab3973_16 e
example : tests check_79bd50ab3973_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第二十五条（节选）　禁止以歪曲、丑化、亵渎、否定等方式利用红色文化遗存。
直接禁止行为
-/
def check_79bd50ab3973_25 : Rule := ⟨.direct, "", "", "以歪曲、丑化、亵渎、否定等方式利用红色文化遗存"⟩
theorem rule_79bd50ab3973_25 (e : Evidence) :
    review check_79bd50ab3973_25 e = .conflict ↔ conflictFacts check_79bd50ab3973_25 e :=
  conflict_iff check_79bd50ab3973_25 e
example : tests check_79bd50ab3973_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第十七条（节选）　禁止擅自利用基因技术等改变野生药用植物种质资源遗传特性。
擅自行为限制
-/
def check_545de03d9714_17 : Rule := ⟨.unilateral, "", "擅自", "利用基因技术等改变野生药用植物种质资源遗传特性"⟩
theorem rule_545de03d9714_17 (e : Evidence) :
    review check_545de03d9714_17 e = .conflict ↔ conflictFacts check_545de03d9714_17 e :=
  conflict_iff check_545de03d9714_17 e
example : tests check_545de03d9714_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第十八条（节选）　集中式饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_2e4ec1da35e5_18 : Rule := ⟨.direct, "集中式饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_2e4ec1da35e5_18 (e : Evidence) :
    review check_2e4ec1da35e5_18 e = .conflict ↔ conflictFacts check_2e4ec1da35e5_18 e :=
  conflict_iff check_2e4ec1da35e5_18 e
example : tests check_2e4ec1da35e5_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
