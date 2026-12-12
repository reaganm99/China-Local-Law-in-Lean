import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第十三条（节选）　重点管理区内，禁止在居民区楼道、楼顶、房顶、地下车库等地上地下公共区域养犬。
直接禁止行为
-/
def check_f0827efcffa1_13 : Rule := ⟨.direct, "重点管理区内，", "", "在居民区楼道、楼顶、房顶、地下车库等地上地下公共区域养犬"⟩
theorem rule_f0827efcffa1_13 (e : Evidence) :
    review check_f0827efcffa1_13 e = .conflict ↔ conflictFacts check_f0827efcffa1_13 e :=
  conflict_iff check_f0827efcffa1_13 e
example : tests check_f0827efcffa1_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第二十四条（节选）　养犬人不得遗弃犬只。
直接禁止行为
-/
def check_f0827efcffa1_24 : Rule := ⟨.direct, "养犬人", "", "遗弃犬只"⟩
theorem rule_f0827efcffa1_24 (e : Evidence) :
    review check_f0827efcffa1_24 e = .conflict ↔ conflictFacts check_f0827efcffa1_24 e :=
  conflict_iff check_f0827efcffa1_24 e
example : tests check_f0827efcffa1_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第三十条（节选）　重点管理区内，不得从事犬只养殖；
直接禁止行为
-/
def check_f0827efcffa1_30 : Rule := ⟨.direct, "重点管理区内，", "", "从事犬只养殖"⟩
theorem rule_f0827efcffa1_30 (e : Evidence) :
    review check_f0827efcffa1_30 e = .conflict ↔ conflictFacts check_f0827efcffa1_30 e :=
  conflict_iff check_f0827efcffa1_30 e
example : tests check_f0827efcffa1_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第二十一条（节选）　文物保护单位保护范围以及历史文化街区核心保护范围内禁止地下空间开发与建设。
直接禁止行为
-/
def check_0dc296fb761a_21 : Rule := ⟨.direct, "文物保护单位保护范围以及历史文化街区核心保护范围内", "", "地下空间开发与建设"⟩
theorem rule_0dc296fb761a_21 (e : Evidence) :
    review check_0dc296fb761a_21 e = .conflict ↔ conflictFacts check_0dc296fb761a_21 e :=
  conflict_iff check_0dc296fb761a_21 e
example : tests check_0dc296fb761a_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第十条（节选）　建筑物的外廊、阳台外和窗外不得吊挂、放置影响市容的物品；
直接禁止行为
-/
def check_8187ee855d7d_10 : Rule := ⟨.direct, "建筑物的外廊、阳台外和窗外", "", "吊挂、放置影响市容的物品"⟩
theorem rule_8187ee855d7d_10 (e : Evidence) :
    review check_8187ee855d7d_10 e = .conflict ↔ conflictFacts check_8187ee855d7d_10 e :=
  conflict_iff check_8187ee855d7d_10 e
example : tests check_8187ee855d7d_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第二十八条（节选）　城市主要街道两侧和重点区域禁止设置收购废旧物品的经营场所。
直接禁止行为
-/
def check_8187ee855d7d_28 : Rule := ⟨.direct, "城市主要街道两侧和重点区域", "", "设置收购废旧物品的经营场所"⟩
theorem rule_8187ee855d7d_28 (e : Evidence) :
    review check_8187ee855d7d_28 e = .conflict ↔ conflictFacts check_8187ee855d7d_28 e :=
  conflict_iff check_8187ee855d7d_28 e
example : tests check_8187ee855d7d_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第二十一条（节选）　各类建设项目原则上不得占用沿海防护林林地。
直接禁止行为
-/
def check_ca4279ab4aa8_21 : Rule := ⟨.direct, "各类建设项目原则上", "", "占用沿海防护林林地"⟩
theorem rule_ca4279ab4aa8_21 (e : Evidence) :
    review check_ca4279ab4aa8_21 e = .conflict ↔ conflictFacts check_ca4279ab4aa8_21 e :=
  conflict_iff check_ca4279ab4aa8_21 e
example : tests check_ca4279ab4aa8_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第三十条（节选）　禁止在公共场所的室内区域、工作场所的室内区域以及公共交通工具内吸烟。
直接禁止行为
-/
def check_56ab34e53f30_30 : Rule := ⟨.direct, "", "", "在公共场所的室内区域、工作场所的室内区域以及公共交通工具内吸烟"⟩
theorem rule_56ab34e53f30_30 (e : Evidence) :
    review check_56ab34e53f30_30 e = .conflict ↔ conflictFacts check_56ab34e53f30_30 e :=
  conflict_iff check_56ab34e53f30_30 e
example : tests check_56ab34e53f30_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第二十条（节选）　依法取得的电力设施用地和依法划定的电力线路走廊以及电缆通道，任何单位和个人不得非法占用或者改变其用途。
直接禁止行为
-/
def check_c52397c7c526_20 : Rule := ⟨.direct, "依法取得的电力设施用地和依法划定的电力线路走廊以及电缆通道，任何单位和个人", "", "非法占用或者改变其用途"⟩
theorem rule_c52397c7c526_20 (e : Evidence) :
    review check_c52397c7c526_20 e = .conflict ↔ conflictFacts check_c52397c7c526_20 e :=
  conflict_iff check_c52397c7c526_20 e
example : tests check_c52397c7c526_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第十条（节选）　在酿酒葡萄种植区保护范围内禁止规划建设化工、建材、制药、采矿以及产生重金属排放等对土壤、水质、大气造成污染和对葡萄酒产业发展造成重大影响的项目；
直接禁止行为
-/
def check_f0eaa9326ff2_10 : Rule := ⟨.direct, "在酿酒葡萄种植区保护范围内", "", "规划建设化工、建材、制药、采矿以及产生重金属排放等对土壤、水质、大气造成污染和对葡萄酒产业发展造成重大影响的项目"⟩
theorem rule_f0eaa9326ff2_10 (e : Evidence) :
    review check_f0eaa9326ff2_10 e = .conflict ↔ conflictFacts check_f0eaa9326ff2_10 e :=
  conflict_iff check_f0eaa9326ff2_10 e
example : tests check_f0eaa9326ff2_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第十八条（节选）　新建公路、铁路、桥梁、输油输气管线、输变电工程、通信工程等基础设施，不得穿越饮用水水源一级保护区；
直接禁止行为
-/
def check_52659eff2075_18 : Rule := ⟨.direct, "新建公路、铁路、桥梁、输油输气管线、输变电工程、通信工程等基础设施，", "", "穿越饮用水水源一级保护区"⟩
theorem rule_52659eff2075_18 (e : Evidence) :
    review check_52659eff2075_18 e = .conflict ↔ conflictFacts check_52659eff2075_18 e :=
  conflict_iff check_52659eff2075_18 e
example : tests check_52659eff2075_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第二十条（节选）　禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
直接禁止行为
-/
def check_52659eff2075_20 : Rule := ⟨.direct, "", "", "在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_52659eff2075_20 (e : Evidence) :
    review check_52659eff2075_20 e = .conflict ↔ conflictFacts check_52659eff2075_20 e :=
  conflict_iff check_52659eff2075_20 e
example : tests check_52659eff2075_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第二十一条（节选）　在饮用水水源一级保护区内禁止饲养畜禽。
直接禁止行为
-/
def check_52659eff2075_21 : Rule := ⟨.direct, "在饮用水水源一级保护区内", "", "饲养畜禽"⟩
theorem rule_52659eff2075_21 (e : Evidence) :
    review check_52659eff2075_21 e = .conflict ↔ conflictFacts check_52659eff2075_21 e :=
  conflict_iff check_52659eff2075_21 e
example : tests check_52659eff2075_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
