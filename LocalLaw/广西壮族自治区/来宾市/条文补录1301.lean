import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第八条（节选）　市、县（市、区）国土空间规划和城乡消防规划确定的消防站、消防取水平台等公共消防设施建设用地、水上岸线，任何单位和个人不得擅自改变、占用。
擅自行为限制
-/
def check_db3a414dc42e_8 : Rule := ⟨.unilateral, "市、县（市、区）国土空间规划和城乡消防规划确定的消防站、消防取水平台等公共消防设施建设用地、水上岸线，任何单位和个人", "擅自", "改变、占用"⟩
theorem rule_db3a414dc42e_8 (e : Evidence) :
    review check_db3a414dc42e_8 e = .conflict ↔ conflictFacts check_db3a414dc42e_8 e :=
  conflict_iff check_db3a414dc42e_8 e
example : tests check_db3a414dc42e_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第十五条（节选）　县（市、区）城区原则上不得设置临时农贸市场。
直接禁止行为
-/
def check_114f15131365_15 : Rule := ⟨.direct, "县（市、区）城区原则上", "", "设置临时农贸市场"⟩
theorem rule_114f15131365_15 (e : Evidence) :
    review check_114f15131365_15 e = .conflict ↔ conflictFacts check_114f15131365_15 e :=
  conflict_iff check_114f15131365_15 e
example : tests check_114f15131365_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第二十八条（节选）　禁止在地下河集水区、地下水漏斗区进行采矿活动。
直接禁止行为
-/
def check_657404751534_28 : Rule := ⟨.direct, "", "", "在地下河集水区、地下水漏斗区进行采矿活动"⟩
theorem rule_657404751534_28 (e : Evidence) :
    review check_657404751534_28 e = .conflict ↔ conflictFacts check_657404751534_28 e :=
  conflict_iff check_657404751534_28 e
example : tests check_657404751534_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第三十一条（节选）　禁止向北之江流域水体丢弃畜禽动物尸体、排放畜禽养殖废弃物。
直接禁止行为
-/
def check_657404751534_31 : Rule := ⟨.direct, "", "", "向北之江流域水体丢弃畜禽动物尸体、排放畜禽养殖废弃物"⟩
theorem rule_657404751534_31 (e : Evidence) :
    review check_657404751534_31 e = .conflict ↔ conflictFacts check_657404751534_31 e :=
  conflict_iff check_657404751534_31 e
example : tests check_657404751534_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第二十四条（节选）　任何单位和个人不得擅自变更经验收合格并投入使用的高层建筑的使用功能导致降低其防火条件；
擅自行为限制
-/
def check_414f7201db68_24 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "变更经验收合格并投入使用的高层建筑的使用功能导致降低其防火条件"⟩
theorem rule_414f7201db68_24 (e : Evidence) :
    review check_414f7201db68_24 e = .conflict ↔ conflictFacts check_414f7201db68_24 e :=
  conflict_iff check_414f7201db68_24 e
example : tests check_414f7201db68_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第二十五条（节选）　禁止设置构筑物、固定隔离桩、园林景观等设施、障碍物以及停放任何车辆或者堆放杂物堵塞、封闭、占用高层建筑消防车通道、消防车登高操作场地。
直接禁止行为
-/
def check_414f7201db68_25 : Rule := ⟨.direct, "", "", "设置构筑物、固定隔离桩、园林景观等设施、障碍物以及停放任何车辆或者堆放杂物堵塞、封闭、占用高层建筑消防车通道、消防车登高操作场地"⟩
theorem rule_414f7201db68_25 (e : Evidence) :
    review check_414f7201db68_25 e = .conflict ↔ conflictFacts check_414f7201db68_25 e :=
  conflict_iff check_414f7201db68_25 e
example : tests check_414f7201db68_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第二十七条（节选）　禁止在高层建筑内部及地下部分的公共区域、高层建筑外部私自拉接电线或者私自安装不符合消防安全要求的充电装置给各类机动车、助力车、电动自行车进行充电。
直接禁止行为
-/
def check_414f7201db68_27 : Rule := ⟨.direct, "", "", "在高层建筑内部及地下部分的公共区域、高层建筑外部私自拉接电线或者私自安装不符合消防安全要求的充电装置给各类机动车、助力车、电动自行车进行充电"⟩
theorem rule_414f7201db68_27 (e : Evidence) :
    review check_414f7201db68_27 e = .conflict ↔ conflictFacts check_414f7201db68_27 e :=
  conflict_iff check_414f7201db68_27 e
example : tests check_414f7201db68_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
