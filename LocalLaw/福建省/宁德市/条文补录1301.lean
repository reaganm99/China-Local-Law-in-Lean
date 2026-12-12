import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第十一条（节选）　禁止在氮磷浓度严重超标的近岸海域新增或者扩大投饵、投肥海水养殖规模。
直接禁止行为
-/
def check_a22f20a4fa58_11 : Rule := ⟨.direct, "", "", "在氮磷浓度严重超标的近岸海域新增或者扩大投饵、投肥海水养殖规模"⟩
theorem rule_a22f20a4fa58_11 (e : Evidence) :
    review check_a22f20a4fa58_11 e = .conflict ↔ conflictFacts check_a22f20a4fa58_11 e :=
  conflict_iff check_a22f20a4fa58_11 e
example : tests check_a22f20a4fa58_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第十六条（节选）　禁止采取冲滩方式进行船舶拆解作业。
直接禁止行为
-/
def check_a22f20a4fa58_16 : Rule := ⟨.direct, "", "", "采取冲滩方式进行船舶拆解作业"⟩
theorem rule_a22f20a4fa58_16 (e : Evidence) :
    review check_a22f20a4fa58_16 e = .conflict ↔ conflictFacts check_a22f20a4fa58_16 e :=
  conflict_iff check_a22f20a4fa58_16 e
example : tests check_a22f20a4fa58_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第二十二条（节选）　在商业经营活动中，禁止使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传。
直接禁止行为
-/
def check_b1ed619d3fc4_22 : Rule := ⟨.direct, "在商业经营活动中，", "", "使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传"⟩
theorem rule_b1ed619d3fc4_22 (e : Evidence) :
    review check_b1ed619d3fc4_22 e = .conflict ↔ conflictFacts check_b1ed619d3fc4_22 e :=
  conflict_iff check_b1ed619d3fc4_22 e
example : tests check_b1ed619d3fc4_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第二十四条（节选）　不得违反规定使用音响器材产生过大音量。
直接禁止行为
-/
def check_b1ed619d3fc4_24 : Rule := ⟨.direct, "", "", "违反规定使用音响器材产生过大音量"⟩
theorem rule_b1ed619d3fc4_24 (e : Evidence) :
    review check_b1ed619d3fc4_24 e = .conflict ↔ conflictFacts check_b1ed619d3fc4_24 e :=
  conflict_iff check_b1ed619d3fc4_24 e
example : tests check_b1ed619d3fc4_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第二十五条（节选）　工作日的十二时至十四时三十分、二十时至次日八时，不得在已竣工交付使用的商铺、办公楼等建筑物内进行产生噪声污染的室内装修活动。
直接禁止行为
-/
def check_b1ed619d3fc4_25 : Rule := ⟨.direct, "工作日的十二时至十四时三十分、二十时至次日八时，", "", "在已竣工交付使用的商铺、办公楼等建筑物内进行产生噪声污染的室内装修活动"⟩
theorem rule_b1ed619d3fc4_25 (e : Evidence) :
    review check_b1ed619d3fc4_25 e = .conflict ↔ conflictFacts check_b1ed619d3fc4_25 e :=
  conflict_iff check_b1ed619d3fc4_25 e
example : tests check_b1ed619d3fc4_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第三十二条（节选）　机动车停放者不得在非路内停车泊位或者路内停车泊位的非停车时段停放车辆。
直接禁止行为
-/
def check_9fa9361329b2_32 : Rule := ⟨.direct, "机动车停放者", "", "在非路内停车泊位或者路内停车泊位的非停车时段停放车辆"⟩
theorem rule_9fa9361329b2_32 (e : Evidence) :
    review check_9fa9361329b2_32 e = .conflict ↔ conflictFacts check_9fa9361329b2_32 e :=
  conflict_iff check_9fa9361329b2_32 e
example : tests check_9fa9361329b2_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第十八条（节选）　禁止在道路、桥梁、护栏、路名牌、电线杆、路灯杆、树木、绿篱等公共场所的设施上晾晒、吊挂衣物和其他物品。
直接禁止行为
-/
def check_1afae8ff2aa6_18 : Rule := ⟨.direct, "", "", "在道路、桥梁、护栏、路名牌、电线杆、路灯杆、树木、绿篱等公共场所的设施上晾晒、吊挂衣物和其他物品"⟩
theorem rule_1afae8ff2aa6_18 (e : Evidence) :
    review check_1afae8ff2aa6_18 e = .conflict ↔ conflictFacts check_1afae8ff2aa6_18 e :=
  conflict_iff check_1afae8ff2aa6_18 e
example : tests check_1afae8ff2aa6_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第二十条（节选）　禁止任何单位和个人占用城市道路从事经营性车辆维修、装饰或者清洗作业。
直接禁止行为
-/
def check_1afae8ff2aa6_20 : Rule := ⟨.direct, "", "", "任何单位和个人占用城市道路从事经营性车辆维修、装饰或者清洗作业"⟩
theorem rule_1afae8ff2aa6_20 (e : Evidence) :
    review check_1afae8ff2aa6_20 e = .conflict ↔ conflictFacts check_1afae8ff2aa6_20 e :=
  conflict_iff check_1afae8ff2aa6_20 e
example : tests check_1afae8ff2aa6_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第十六条（节选）　在木拱廊桥的保护范围内，不得建设污染木拱廊桥的建筑物、构筑物以及其他设施。
直接禁止行为
-/
def check_1f7454a102f4_16 : Rule := ⟨.direct, "在木拱廊桥的保护范围内，", "", "建设污染木拱廊桥的建筑物、构筑物以及其他设施"⟩
theorem rule_1f7454a102f4_16 (e : Evidence) :
    review check_1f7454a102f4_16 e = .conflict ↔ conflictFacts check_1f7454a102f4_16 e :=
  conflict_iff check_1f7454a102f4_16 e
example : tests check_1f7454a102f4_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第十九条（节选）　电动自行车不得停放在建筑公共门厅、疏散走道、楼梯间、安全出口等公共区域。
直接禁止行为
-/
def check_1663955cf742_19 : Rule := ⟨.direct, "电动自行车", "", "停放在建筑公共门厅、疏散走道、楼梯间、安全出口等公共区域"⟩
theorem rule_1663955cf742_19 (e : Evidence) :
    review check_1663955cf742_19 e = .conflict ↔ conflictFacts check_1663955cf742_19 e :=
  conflict_iff check_1663955cf742_19 e
example : tests check_1663955cf742_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第四条（节选）　对畲族文化遗存不得进行破坏性的活动。
直接禁止行为
-/
def check_d8a11a7b0d59_4 : Rule := ⟨.direct, "对畲族文化遗存", "", "进行破坏性的活动"⟩
theorem rule_d8a11a7b0d59_4 (e : Evidence) :
    review check_d8a11a7b0d59_4 e = .conflict ↔ conflictFacts check_d8a11a7b0d59_4 e :=
  conflict_iff check_d8a11a7b0d59_4 e
example : tests check_d8a11a7b0d59_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第十二条（节选）　在不可移动红色文化遗存的保护范围内，不得建设污染红色文化遗存的建筑物、构筑物以及其他设施。
直接禁止行为
-/
def check_1ba834c66766_12 : Rule := ⟨.direct, "在不可移动红色文化遗存的保护范围内，", "", "建设污染红色文化遗存的建筑物、构筑物以及其他设施"⟩
theorem rule_1ba834c66766_12 (e : Evidence) :
    review check_1ba834c66766_12 e = .conflict ↔ conflictFacts check_1ba834c66766_12 e :=
  conflict_iff check_1ba834c66766_12 e
example : tests check_1ba834c66766_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第二十条（节选）　禁止以歪曲、贬损、丑化等方式利用红色文化遗存。
直接禁止行为
-/
def check_1ba834c66766_20 : Rule := ⟨.direct, "", "", "以歪曲、贬损、丑化等方式利用红色文化遗存"⟩
theorem rule_1ba834c66766_20 (e : Evidence) :
    review check_1ba834c66766_20 e = .conflict ↔ conflictFacts check_1ba834c66766_20 e :=
  conflict_iff check_1ba834c66766_20 e
example : tests check_1ba834c66766_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第十六条（节选）　流域内禁止新建、扩建以发电为主的水电站项目。
直接禁止行为
-/
def check_7d4f54d272e5_16 : Rule := ⟨.direct, "流域内", "", "新建、扩建以发电为主的水电站项目"⟩
theorem rule_7d4f54d272e5_16 (e : Evidence) :
    review check_7d4f54d272e5_16 e = .conflict ↔ conflictFacts check_7d4f54d272e5_16 e :=
  conflict_iff check_7d4f54d272e5_16 e
example : tests check_7d4f54d272e5_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第二十条（节选）　禁止在流域内水库从事投饵式网箱养殖以及可能造成水域污染的其他养殖。
直接禁止行为
-/
def check_7d4f54d272e5_20 : Rule := ⟨.direct, "", "", "在流域内水库从事投饵式网箱养殖以及可能造成水域污染的其他养殖"⟩
theorem rule_7d4f54d272e5_20 (e : Evidence) :
    review check_7d4f54d272e5_20 e = .conflict ↔ conflictFacts check_7d4f54d272e5_20 e :=
  conflict_iff check_7d4f54d272e5_20 e
example : tests check_7d4f54d272e5_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第二十五条（节选）　在流域干流、一级支流沿岸一千米或者一重山范围内，禁止修建尾矿库、垃圾填埋场或者倾倒工程弃渣、弃土等建筑垃圾。
直接禁止行为
-/
def check_7d4f54d272e5_25 : Rule := ⟨.direct, "在流域干流、一级支流沿岸一千米或者一重山范围内，", "", "修建尾矿库、垃圾填埋场或者倾倒工程弃渣、弃土等建筑垃圾"⟩
theorem rule_7d4f54d272e5_25 (e : Evidence) :
    review check_7d4f54d272e5_25 e = .conflict ↔ conflictFacts check_7d4f54d272e5_25 e :=
  conflict_iff check_7d4f54d272e5_25 e
example : tests check_7d4f54d272e5_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第十五条（节选）　禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
直接禁止行为
-/
def check_d7fa16089cf9_15 : Rule := ⟨.direct, "", "", "在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_d7fa16089cf9_15 (e : Evidence) :
    review check_d7fa16089cf9_15 e = .conflict ↔ conflictFacts check_d7fa16089cf9_15 e :=
  conflict_iff check_d7fa16089cf9_15 e
example : tests check_d7fa16089cf9_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
