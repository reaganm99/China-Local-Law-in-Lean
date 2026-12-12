import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第十九条（节选）　目录清单之外一律不得收取费用。
直接禁止行为
-/
def check_b18b82cdcd80_19 : Rule := ⟨.direct, "目录清单之外一律", "", "收取费用"⟩
theorem rule_b18b82cdcd80_19 (e : Evidence) :
    review check_b18b82cdcd80_19 e = .conflict ↔ conflictFacts check_b18b82cdcd80_19 e :=
  conflict_iff check_b18b82cdcd80_19 e
example : tests check_b18b82cdcd80_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第八条（节选）　业主代表出席业主代表大会会议不得委托他人；
直接禁止行为
-/
def check_c919c7221288_8 : Rule := ⟨.direct, "业主代表出席业主代表大会会议", "", "委托他人"⟩
theorem rule_c919c7221288_8 (e : Evidence) :
    review check_c919c7221288_8 e = .conflict ↔ conflictFacts check_c919c7221288_8 e :=
  conflict_iff check_c919c7221288_8 e
example : tests check_c919c7221288_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第十七条（节选）　畜禽养殖禁养区内禁止畜禽养殖场、畜禽养殖户从事畜禽养殖活动。
直接禁止行为
-/
def check_ffefa8f52340_17 : Rule := ⟨.direct, "畜禽养殖禁养区内", "", "畜禽养殖场、畜禽养殖户从事畜禽养殖活动"⟩
theorem rule_ffefa8f52340_17 (e : Evidence) :
    review check_ffefa8f52340_17 e = .conflict ↔ conflictFacts check_ffefa8f52340_17 e :=
  conflict_iff check_ffefa8f52340_17 e
example : tests check_ffefa8f52340_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第三十二条（节选）　规划确定的农业面源污染防治配套设施用地非经法定程序，不得改变用途。
直接禁止行为
-/
def check_ffefa8f52340_32 : Rule := ⟨.direct, "规划确定的农业面源污染防治配套设施用地非经法定程序，", "", "改变用途"⟩
theorem rule_ffefa8f52340_32 (e : Evidence) :
    review check_ffefa8f52340_32 e = .conflict ↔ conflictFacts check_ffefa8f52340_32 e :=
  conflict_iff check_ffefa8f52340_32 e
example : tests check_ffefa8f52340_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第十九条（节选）　不符合强制性标准的产品、服务，不得生产、销售、进口或者提供。
直接禁止行为
-/
def check_8b345bf64c37_19 : Rule := ⟨.direct, "不符合强制性标准的产品、服务，", "", "生产、销售、进口或者提供"⟩
theorem rule_8b345bf64c37_19 (e : Evidence) :
    review check_8b345bf64c37_19 e = .conflict ↔ conflictFacts check_8b345bf64c37_19 e :=
  conflict_iff check_8b345bf64c37_19 e
example : tests check_8b345bf64c37_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第二十二条（节选）　禁止在公共门厅、楼道、楼梯间等疏散通道、安全出口、消防车通道及其两侧影响通行的区域停放电动自行车。
直接禁止行为
-/
def check_4aaa91f4290a_22 : Rule := ⟨.direct, "", "", "在公共门厅、楼道、楼梯间等疏散通道、安全出口、消防车通道及其两侧影响通行的区域停放电动自行车"⟩
theorem rule_4aaa91f4290a_22 (e : Evidence) :
    review check_4aaa91f4290a_22 e = .conflict ↔ conflictFacts check_4aaa91f4290a_22 e :=
  conflict_iff check_4aaa91f4290a_22 e
example : tests check_4aaa91f4290a_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第十三条（节选）　改建、扩建住宅小区，任何单位和个人不得擅自变更规划预留的共用配套电力设施用地。
擅自行为限制
-/
def check_60f694c8ea35_13 : Rule := ⟨.unilateral, "改建、扩建住宅小区，任何单位和个人", "擅自", "变更规划预留的共用配套电力设施用地"⟩
theorem rule_60f694c8ea35_13 (e : Evidence) :
    review check_60f694c8ea35_13 e = .conflict ↔ conflictFacts check_60f694c8ea35_13 e :=
  conflict_iff check_60f694c8ea35_13 e
example : tests check_60f694c8ea35_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第十八条（节选）　禁止在本市行政区域内生产、销售孔明灯。
直接禁止行为
-/
def check_60f694c8ea35_18 : Rule := ⟨.direct, "", "", "在本市行政区域内生产、销售孔明灯"⟩
theorem rule_60f694c8ea35_18 (e : Evidence) :
    review check_60f694c8ea35_18 e = .conflict ↔ conflictFacts check_60f694c8ea35_18 e :=
  conflict_iff check_60f694c8ea35_18 e
example : tests check_60f694c8ea35_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第二十八条（节选）　禁止任何单位和个人窃电。
直接禁止行为
-/
def check_60f694c8ea35_28 : Rule := ⟨.direct, "", "", "任何单位和个人窃电"⟩
theorem rule_60f694c8ea35_28 (e : Evidence) :
    review check_60f694c8ea35_28 e = .conflict ↔ conflictFacts check_60f694c8ea35_28 e :=
  conflict_iff check_60f694c8ea35_28 e
example : tests check_60f694c8ea35_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第十二条（节选）　受委托单位不得转委托或者变相转委托电梯安装、改造、修理业务。
直接禁止行为
-/
def check_1fbe2c8d7213_12 : Rule := ⟨.direct, "受委托单位", "", "转委托或者变相转委托电梯安装、改造、修理业务"⟩
theorem rule_1fbe2c8d7213_12 (e : Evidence) :
    review check_1fbe2c8d7213_12 e = .conflict ↔ conflictFacts check_1fbe2c8d7213_12 e :=
  conflict_iff check_1fbe2c8d7213_12 e
example : tests check_1fbe2c8d7213_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第十八条（节选）　在道路交叉口、人行横道口安全视距内以及车辆掉头处，行道树和绿化带不得遮挡视线。
直接禁止行为
-/
def check_737f61e9ffd7_18 : Rule := ⟨.direct, "在道路交叉口、人行横道口安全视距内以及车辆掉头处，行道树和绿化带", "", "遮挡视线"⟩
theorem rule_737f61e9ffd7_18 (e : Evidence) :
    review check_737f61e9ffd7_18 e = .conflict ↔ conflictFacts check_737f61e9ffd7_18 e :=
  conflict_iff check_737f61e9ffd7_18 e
example : tests check_737f61e9ffd7_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
