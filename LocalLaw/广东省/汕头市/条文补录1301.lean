import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第八条（节选）　新建住宅区内不得规划建设可能产生噪声污染的餐饮、健身、娱乐和机动车维修等项目。
直接禁止行为
-/
def check_5c10fbd45c80_8 : Rule := ⟨.direct, "新建住宅区内", "", "规划建设可能产生噪声污染的餐饮、健身、娱乐和机动车维修等项目"⟩
theorem rule_5c10fbd45c80_8 (e : Evidence) :
    review check_5c10fbd45c80_8 e = .conflict ↔ conflictFacts check_5c10fbd45c80_8 e :=
  conflict_iff check_5c10fbd45c80_8 e
example : tests check_5c10fbd45c80_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第九条（节选）　禁止在噪声敏感建筑物集中区域内和风景名胜区、自然保护区或者其他特别需要安静的区域内设立产生噪声污染的工业生产项目或者从事产生噪声污染的生产经营活动。
直接禁止行为
-/
def check_5c10fbd45c80_9 : Rule := ⟨.direct, "", "", "在噪声敏感建筑物集中区域内和风景名胜区、自然保护区或者其他特别需要安静的区域内设立产生噪声污染的工业生产项目或者从事产生噪声污染的生产经营活动"⟩
theorem rule_5c10fbd45c80_9 (e : Evidence) :
    review check_5c10fbd45c80_9 e = .conflict ↔ conflictFacts check_5c10fbd45c80_9 e :=
  conflict_iff check_5c10fbd45c80_9 e
example : tests check_5c10fbd45c80_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第十六条（节选）　禁止营运车站（场）和营运车辆使用广播喇叭招揽顾客。
直接禁止行为
-/
def check_5c10fbd45c80_16 : Rule := ⟨.direct, "", "", "营运车站（场）和营运车辆使用广播喇叭招揽顾客"⟩
theorem rule_5c10fbd45c80_16 (e : Evidence) :
    review check_5c10fbd45c80_16 e = .conflict ↔ conflictFacts check_5c10fbd45c80_16 e :=
  conflict_iff check_5c10fbd45c80_16 e
example : tests check_5c10fbd45c80_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第十九条（节选）　每日的十二时至十四时、二十二时至次日八时，禁止在住宅区进行产生噪声的机动车维修作业。
直接禁止行为
-/
def check_5c10fbd45c80_19 : Rule := ⟨.direct, "每日的十二时至十四时、二十二时至次日八时，", "", "在住宅区进行产生噪声的机动车维修作业"⟩
theorem rule_5c10fbd45c80_19 (e : Evidence) :
    review check_5c10fbd45c80_19 e = .conflict ↔ conflictFacts check_5c10fbd45c80_19 e :=
  conflict_iff check_5c10fbd45c80_19 e
example : tests check_5c10fbd45c80_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第四十五条（节选）　城市消防、环卫、绿化等用水不得用于其他用途。
直接禁止行为
-/
def check_1483ca679844_45 : Rule := ⟨.direct, "城市消防、环卫、绿化等用水", "", "用于其他用途"⟩
theorem rule_1483ca679844_45 (e : Evidence) :
    review check_1483ca679844_45 e = .conflict ↔ conflictFacts check_1483ca679844_45 e :=
  conflict_iff check_1483ca679844_45 e
example : tests check_1483ca679844_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第二十八条（节选）　任何单位和个人不得在该区域内饲养家禽家畜；
直接禁止行为
-/
def check_e05c9160648f_28 : Rule := ⟨.direct, "任何单位和个人", "", "在该区域内饲养家禽家畜"⟩
theorem rule_e05c9160648f_28 (e : Evidence) :
    review check_e05c9160648f_28 e = .conflict ↔ conflictFacts check_e05c9160648f_28 e :=
  conflict_iff check_e05c9160648f_28 e
example : tests check_e05c9160648f_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第十四条（节选）　严禁寺庙向社会开展焚化业务；
直接禁止行为
-/
def check_f739e30f605d_14 : Rule := ⟨.direct, "", "", "寺庙向社会开展焚化业务"⟩
theorem rule_f739e30f605d_14 (e : Evidence) :
    review check_f739e30f605d_14 e = .conflict ↔ conflictFacts check_f739e30f605d_14 e :=
  conflict_iff check_f739e30f605d_14 e
example : tests check_f739e30f605d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第十九条（节选）　禁止将骨灰装入棺材土葬。
直接禁止行为
-/
def check_f739e30f605d_19 : Rule := ⟨.direct, "", "", "将骨灰装入棺材土葬"⟩
theorem rule_f739e30f605d_19 (e : Evidence) :
    review check_f739e30f605d_19 e = .conflict ↔ conflictFacts check_f739e30f605d_19 e :=
  conflict_iff check_f739e30f605d_19 e
example : tests check_f739e30f605d_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第二十三条（节选）　禁止擅自将公益性公墓改变为经营性公墓。
擅自行为限制
-/
def check_f739e30f605d_23 : Rule := ⟨.unilateral, "", "擅自", "将公益性公墓改变为经营性公墓"⟩
theorem rule_f739e30f605d_23 (e : Evidence) :
    review check_f739e30f605d_23 e = .conflict ↔ conflictFacts check_f739e30f605d_23 e :=
  conflict_iff check_f739e30f605d_23 e
example : tests check_f739e30f605d_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第二十八条（节选）　禁止生产、销售棺材等土葬用品。
直接禁止行为
-/
def check_f739e30f605d_28 : Rule := ⟨.direct, "", "", "生产、销售棺材等土葬用品"⟩
theorem rule_f739e30f605d_28 (e : Evidence) :
    review check_f739e30f605d_28 e = .conflict ↔ conflictFacts check_f739e30f605d_28 e :=
  conflict_iff check_f739e30f605d_28 e
example : tests check_f739e30f605d_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第八条（节选）　电力发展规划和电力设施建设规划不得随意更改；
直接禁止行为
-/
def check_efe8b96558f0_8 : Rule := ⟨.direct, "电力发展规划和电力设施建设规划", "", "随意更改"⟩
theorem rule_efe8b96558f0_8 (e : Evidence) :
    review check_efe8b96558f0_8 e = .conflict ↔ conflictFacts check_efe8b96558f0_8 e :=
  conflict_iff check_efe8b96558f0_8 e
example : tests check_efe8b96558f0_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第二十七条（节选）　任何单位和个人不得侵占、挪用电力设施工程建设材料、设备；
直接禁止行为
-/
def check_efe8b96558f0_27 : Rule := ⟨.direct, "任何单位和个人", "", "侵占、挪用电力设施工程建设材料、设备"⟩
theorem rule_efe8b96558f0_27 (e : Evidence) :
    review check_efe8b96558f0_27 e = .conflict ↔ conflictFacts check_efe8b96558f0_27 e :=
  conflict_iff check_efe8b96558f0_27 e
example : tests check_efe8b96558f0_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第三十八条（节选）　禁止在电力设施保护区内兴建建（构）筑物。
直接禁止行为
-/
def check_efe8b96558f0_38 : Rule := ⟨.direct, "", "", "在电力设施保护区内兴建建（构）筑物"⟩
theorem rule_efe8b96558f0_38 (e : Evidence) :
    review check_efe8b96558f0_38 e = .conflict ↔ conflictFacts check_efe8b96558f0_38 e :=
  conflict_iff check_efe8b96558f0_38 e
example : tests check_efe8b96558f0_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第四十八条（节选）　禁止非法出售、收购废旧电力设施器材。
直接禁止行为
-/
def check_efe8b96558f0_48 : Rule := ⟨.direct, "", "", "非法出售、收购废旧电力设施器材"⟩
theorem rule_efe8b96558f0_48 (e : Evidence) :
    review check_efe8b96558f0_48 e = .conflict ↔ conflictFacts check_efe8b96558f0_48 e :=
  conflict_iff check_efe8b96558f0_48 e
example : tests check_efe8b96558f0_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第二十条（节选）　园区外污水管网未覆盖或者污水集中处理设施容量不足的区域，不得审批新建、扩建排放工业废水项目。
直接禁止行为
-/
def check_1a86ba00de2b_20 : Rule := ⟨.direct, "园区外污水管网未覆盖或者污水集中处理设施容量不足的区域，", "", "审批新建、扩建排放工业废水项目"⟩
theorem rule_1a86ba00de2b_20 (e : Evidence) :
    review check_1a86ba00de2b_20 e = .conflict ↔ conflictFacts check_1a86ba00de2b_20 e :=
  conflict_iff check_1a86ba00de2b_20 e
example : tests check_1a86ba00de2b_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
