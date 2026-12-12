import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第十八条（节选）　在核心保护区内不得饲养犬只。
直接禁止行为
-/
def check_bc246a44de47_18 : Rule := ⟨.direct, "在核心保护区内", "", "饲养犬只"⟩
theorem rule_bc246a44de47_18 (e : Evidence) :
    review check_bc246a44de47_18 e = .conflict ↔ conflictFacts check_bc246a44de47_18 e :=
  conflict_iff check_bc246a44de47_18 e
example : tests check_bc246a44de47_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第十四条（节选）　政府采购和招标投标等公共资源交易活动，不得有限制或者排斥潜在供应商或者投标人的行为。
直接禁止行为
-/
def check_b99e924cb398_14 : Rule := ⟨.direct, "政府采购和招标投标等公共资源交易活动，", "", "有限制或者排斥潜在供应商或者投标人的行为"⟩
theorem rule_b99e924cb398_14 (e : Evidence) :
    review check_b99e924cb398_14 e = .conflict ↔ conflictFacts check_b99e924cb398_14 e :=
  conflict_iff check_b99e924cb398_14 e
example : tests check_b99e924cb398_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第二十八条（节选）　市、县（市）区、乡镇人民政府及其有关部门不得违反合同约定拖欠市场主体的货物、工程、服务等各项账款。
直接禁止行为
-/
def check_b99e924cb398_28 : Rule := ⟨.direct, "市、县（市）区、乡镇人民政府及其有关部门", "", "违反合同约定拖欠市场主体的货物、工程、服务等各项账款"⟩
theorem rule_b99e924cb398_28 (e : Evidence) :
    review check_b99e924cb398_28 e = .conflict ↔ conflictFacts check_b99e924cb398_28 e :=
  conflict_iff check_b99e924cb398_28 e
example : tests check_b99e924cb398_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第二十九条（节选）　公园内不得设立为特定群体服务的会所、会馆等非公益性场所。
直接禁止行为
-/
def check_d615cb1ded8d_29 : Rule := ⟨.direct, "公园内", "", "设立为特定群体服务的会所、会馆等非公益性场所"⟩
theorem rule_d615cb1ded8d_29 (e : Evidence) :
    review check_d615cb1ded8d_29 e = .conflict ↔ conflictFacts check_d615cb1ded8d_29 e :=
  conflict_iff check_d615cb1ded8d_29 e
example : tests check_d615cb1ded8d_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第二十九条（节选）　鼓励涉犬行业协会、合法动物保护组织等社会组织领养无主犬只，但不得用于经营活动。
直接禁止行为
-/
def check_0ed234e1bec3_29 : Rule := ⟨.direct, "鼓励涉犬行业协会、合法动物保护组织等社会组织领养无主犬只，但", "", "用于经营活动"⟩
theorem rule_0ed234e1bec3_29 (e : Evidence) :
    review check_0ed234e1bec3_29 e = .conflict ↔ conflictFacts check_0ed234e1bec3_29 e :=
  conflict_iff check_0ed234e1bec3_29 e
example : tests check_0ed234e1bec3_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第三十三条（节选）　禁止在重点管理区域从事经营性养殖和禁养犬的销售活动。
直接禁止行为
-/
def check_0ed234e1bec3_33 : Rule := ⟨.direct, "", "", "在重点管理区域从事经营性养殖和禁养犬的销售活动"⟩
theorem rule_0ed234e1bec3_33 (e : Evidence) :
    review check_0ed234e1bec3_33 e = .conflict ↔ conflictFacts check_0ed234e1bec3_33 e :=
  conflict_iff check_0ed234e1bec3_33 e
example : tests check_0ed234e1bec3_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第二十三条（节选）　禁止在网络平台开展暴饮暴食以及其他铺张浪费的直播行为。
直接禁止行为
-/
def check_19c55b744c7d_23 : Rule := ⟨.direct, "", "", "在网络平台开展暴饮暴食以及其他铺张浪费的直播行为"⟩
theorem rule_19c55b744c7d_23 (e : Evidence) :
    review check_19c55b744c7d_23 e = .conflict ↔ conflictFacts check_19c55b744c7d_23 e :=
  conflict_iff check_19c55b744c7d_23 e
example : tests check_19c55b744c7d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第十三条（节选）　房屋所有人、管理人或者使用人不得将房屋提供他人从事非法职业中介活动。
直接禁止行为
-/
def check_6b6e6808be09_13 : Rule := ⟨.direct, "房屋所有人、管理人或者使用人", "", "将房屋提供他人从事非法职业中介活动"⟩
theorem rule_6b6e6808be09_13 (e : Evidence) :
    review check_6b6e6808be09_13 e = .conflict ↔ conflictFacts check_6b6e6808be09_13 e :=
  conflict_iff check_6b6e6808be09_13 e
example : tests check_6b6e6808be09_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第十二条（节选）　禁止生产、进口、销售、使用产生严重噪声污染的淘汰设备和工艺。
直接禁止行为
-/
def check_c18dfeedc321_12 : Rule := ⟨.direct, "", "", "生产、进口、销售、使用产生严重噪声污染的淘汰设备和工艺"⟩
theorem rule_c18dfeedc321_12 (e : Evidence) :
    review check_c18dfeedc321_12 e = .conflict ↔ conflictFacts check_c18dfeedc321_12 e :=
  conflict_iff check_c18dfeedc321_12 e
example : tests check_c18dfeedc321_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第二十五条（节选）　在商业经营活动中不得使用高音广播喇叭或者采用其他持续发出高噪声的方法进行广告宣传。
直接禁止行为
-/
def check_c18dfeedc321_25 : Rule := ⟨.direct, "在商业经营活动中", "", "使用高音广播喇叭或者采用其他持续发出高噪声的方法进行广告宣传"⟩
theorem rule_c18dfeedc321_25 (e : Evidence) :
    review check_c18dfeedc321_25 e = .conflict ↔ conflictFacts check_c18dfeedc321_25 e :=
  conflict_iff check_c18dfeedc321_25 e
example : tests check_c18dfeedc321_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第二十七条（节选）　未确定规划条件的地块，不得出让国有土地使用权；
直接禁止行为
-/
def check_17f0adbb0342_27 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有土地使用权"⟩
theorem rule_17f0adbb0342_27 (e : Evidence) :
    review check_17f0adbb0342_27 e = .conflict ↔ conflictFacts check_17f0adbb0342_27 e :=
  conflict_iff check_17f0adbb0342_27 e
example : tests check_17f0adbb0342_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第九条（节选）　在城市公共供水管网覆盖范围内，不得自备取水设施取用地下水。
直接禁止行为
-/
def check_26073ceee461_9 : Rule := ⟨.direct, "在城市公共供水管网覆盖范围内，", "", "自备取水设施取用地下水"⟩
theorem rule_26073ceee461_9 (e : Evidence) :
    review check_26073ceee461_9 e = .conflict ↔ conflictFacts check_26073ceee461_9 e :=
  conflict_iff check_26073ceee461_9 e
example : tests check_26073ceee461_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第十二条（节选）　禁止无证或者超越资质证书规定的经营范围承担城市供水工程的勘察、设计、施工、监理任务。
直接禁止行为
-/
def check_26073ceee461_12 : Rule := ⟨.direct, "", "", "无证或者超越资质证书规定的经营范围承担城市供水工程的勘察、设计、施工、监理任务"⟩
theorem rule_26073ceee461_12 (e : Evidence) :
    review check_26073ceee461_12 e = .conflict ↔ conflictFacts check_26073ceee461_12 e :=
  conflict_iff check_26073ceee461_12 e
example : tests check_26073ceee461_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第三十四条（节选）　在居民住宅楼和商住综合楼中与居住层相邻的楼层，不得设立上述服务业经营项目。
直接禁止行为
-/
def check_c30e87c6a164_34 : Rule := ⟨.direct, "在居民住宅楼和商住综合楼中与居住层相邻的楼层，", "", "设立上述服务业经营项目"⟩
theorem rule_c30e87c6a164_34 (e : Evidence) :
    review check_c30e87c6a164_34 e = .conflict ↔ conflictFacts check_c30e87c6a164_34 e :=
  conflict_iff check_c30e87c6a164_34 e
example : tests check_c30e87c6a164_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第三十六条（节选）　禁止以任何方式进行传销活动。
直接禁止行为
-/
def check_c30e87c6a164_36 : Rule := ⟨.direct, "", "", "以任何方式进行传销活动"⟩
theorem rule_c30e87c6a164_36 (e : Evidence) :
    review check_c30e87c6a164_36 e = .conflict ↔ conflictFacts check_c30e87c6a164_36 e :=
  conflict_iff check_c30e87c6a164_36 e
example : tests check_c30e87c6a164_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第十二条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_ee7cbd50941c_12 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_ee7cbd50941c_12 (e : Evidence) :
    review check_ee7cbd50941c_12 e = .conflict ↔ conflictFacts check_ee7cbd50941c_12 e :=
  conflict_iff check_ee7cbd50941c_12 e
example : tests check_ee7cbd50941c_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第二十五条（节选）　供热企业不得无故推迟、中止供热或者提前结束供热；
直接禁止行为
-/
def check_ee7cbd50941c_25 : Rule := ⟨.direct, "供热企业", "", "无故推迟、中止供热或者提前结束供热"⟩
theorem rule_ee7cbd50941c_25 (e : Evidence) :
    review check_ee7cbd50941c_25 e = .conflict ↔ conflictFacts check_ee7cbd50941c_25 e :=
  conflict_iff check_ee7cbd50941c_25 e
example : tests check_ee7cbd50941c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第十六条（节选）　禁止任何单位和个人在基本农田保护区内建窑、建房、建坟、挖砂、采石、取土、堆放固体废弃物或者进行其他破坏基本农田的活动。
直接禁止行为
-/
def check_3f953737490f_16 : Rule := ⟨.direct, "", "", "任何单位和个人在基本农田保护区内建窑、建房、建坟、挖砂、采石、取土、堆放固体废弃物或者进行其他破坏基本农田的活动"⟩
theorem rule_3f953737490f_16 (e : Evidence) :
    review check_3f953737490f_16 e = .conflict ↔ conflictFacts check_3f953737490f_16 e :=
  conflict_iff check_3f953737490f_16 e
example : tests check_3f953737490f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第十九条（节选）　禁止闲置基本农田。
直接禁止行为
-/
def check_3f953737490f_19 : Rule := ⟨.direct, "", "", "闲置基本农田"⟩
theorem rule_3f953737490f_19 (e : Evidence) :
    review check_3f953737490f_19 e = .conflict ↔ conflictFacts check_3f953737490f_19 e :=
  conflict_iff check_3f953737490f_19 e
example : tests check_3f953737490f_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第九条（节选）　未依法进行环境影响评价的建设项目，不得开工建设。
直接禁止行为
-/
def check_efcd18cdaea5_9 : Rule := ⟨.direct, "未依法进行环境影响评价的建设项目，", "", "开工建设"⟩
theorem rule_efcd18cdaea5_9 (e : Evidence) :
    review check_efcd18cdaea5_9 e = .conflict ↔ conflictFacts check_efcd18cdaea5_9 e :=
  conflict_iff check_efcd18cdaea5_9 e
example : tests check_efcd18cdaea5_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第十四条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_efcd18cdaea5_14 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_efcd18cdaea5_14 (e : Evidence) :
    review check_efcd18cdaea5_14 e = .conflict ↔ conflictFacts check_efcd18cdaea5_14 e :=
  conflict_iff check_efcd18cdaea5_14 e
example : tests check_efcd18cdaea5_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第十七条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_efcd18cdaea5_17 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_efcd18cdaea5_17 (e : Evidence) :
    review check_efcd18cdaea5_17 e = .conflict ↔ conflictFacts check_efcd18cdaea5_17 e :=
  conflict_iff check_efcd18cdaea5_17 e
example : tests check_efcd18cdaea5_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第十九条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_efcd18cdaea5_19 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_efcd18cdaea5_19 (e : Evidence) :
    review check_efcd18cdaea5_19 e = .conflict ↔ conflictFacts check_efcd18cdaea5_19 e :=
  conflict_iff check_efcd18cdaea5_19 e
example : tests check_efcd18cdaea5_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第二十六条（节选）　禁止生产、进口、销售不符合国家标准的车用燃料。
直接禁止行为
-/
def check_efcd18cdaea5_26 : Rule := ⟨.direct, "", "", "生产、进口、销售不符合国家标准的车用燃料"⟩
theorem rule_efcd18cdaea5_26 (e : Evidence) :
    review check_efcd18cdaea5_26 e = .conflict ↔ conflictFacts check_efcd18cdaea5_26 e :=
  conflict_iff check_efcd18cdaea5_26 e
example : tests check_efcd18cdaea5_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第二十五条（节选）　禁止在城市道路范围内和公共场地借助护栏、电线杆、树木、绿篱等吊挂、晾晒物品。
直接禁止行为
-/
def check_de04d8fbddfd_25 : Rule := ⟨.direct, "", "", "在城市道路范围内和公共场地借助护栏、电线杆、树木、绿篱等吊挂、晾晒物品"⟩
theorem rule_de04d8fbddfd_25 (e : Evidence) :
    review check_de04d8fbddfd_25 e = .conflict ↔ conflictFacts check_de04d8fbddfd_25 e :=
  conflict_iff check_de04d8fbddfd_25 e
example : tests check_de04d8fbddfd_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第二十九条（节选）　禁止将垃圾扫入城市排水设施和绿化带。
直接禁止行为
-/
def check_de04d8fbddfd_29 : Rule := ⟨.direct, "", "", "将垃圾扫入城市排水设施和绿化带"⟩
theorem rule_de04d8fbddfd_29 (e : Evidence) :
    review check_de04d8fbddfd_29 e = .conflict ↔ conflictFacts check_de04d8fbddfd_29 e :=
  conflict_iff check_de04d8fbddfd_29 e
example : tests check_de04d8fbddfd_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第十五条（节选）　不得利用志愿服务组织或者志愿服务的名义、志愿服务标志等进行以营利为目的或者其他非志愿服务的活动。
直接禁止行为
-/
def check_badc40058ed6_15 : Rule := ⟨.direct, "", "", "利用志愿服务组织或者志愿服务的名义、志愿服务标志等进行以营利为目的或者其他非志愿服务的活动"⟩
theorem rule_badc40058ed6_15 (e : Evidence) :
    review check_badc40058ed6_15 e = .conflict ↔ conflictFacts check_badc40058ed6_15 e :=
  conflict_iff check_badc40058ed6_15 e
example : tests check_badc40058ed6_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第二十三条（节选）　在实施最低生活保障制度中，优抚对象享受的抚恤金、定期定量补助、伤残抚恤（保健）金不得计入其家庭收入。
直接禁止行为
-/
def check_2947e2d52673_23 : Rule := ⟨.direct, "在实施最低生活保障制度中，优抚对象享受的抚恤金、定期定量补助、伤残抚恤（保健）金", "", "计入其家庭收入"⟩
theorem rule_2947e2d52673_23 (e : Evidence) :
    review check_2947e2d52673_23 e = .conflict ↔ conflictFacts check_2947e2d52673_23 e :=
  conflict_iff check_2947e2d52673_23 e
example : tests check_2947e2d52673_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第三条（节选）　一切机关、组织和个人都有依法保护文物的义务，经济建设、社会活动等不得对文物造成损害。
直接禁止行为
-/
def check_c88ce677dfa7_3 : Rule := ⟨.direct, "一切机关、组织和个人都有依法保护文物的义务，经济建设、社会活动等", "", "对文物造成损害"⟩
theorem rule_c88ce677dfa7_3 (e : Evidence) :
    review check_c88ce677dfa7_3 e = .conflict ↔ conflictFacts check_c88ce677dfa7_3 e :=
  conflict_iff check_c88ce677dfa7_3 e
example : tests check_c88ce677dfa7_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第十一条（节选）　不得擅自改变文物保护单位的建设控制地带。
擅自行为限制
-/
def check_c88ce677dfa7_11 : Rule := ⟨.unilateral, "", "擅自", "改变文物保护单位的建设控制地带"⟩
theorem rule_c88ce677dfa7_11 (e : Evidence) :
    review check_c88ce677dfa7_11 e = .conflict ↔ conflictFacts check_c88ce677dfa7_11 e :=
  conflict_iff check_c88ce677dfa7_11 e
example : tests check_c88ce677dfa7_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第九条（节选）　支持利用公园、绿地、广场、道路以及公交场站等公共设施地下空间规划建设公共停车场，但不得影响地上设施的使用功能和安全。
直接禁止行为
-/
def check_f48c7f0b6012_9 : Rule := ⟨.direct, "支持利用公园、绿地、广场、道路以及公交场站等公共设施地下空间规划建设公共停车场，但", "", "影响地上设施的使用功能和安全"⟩
theorem rule_f48c7f0b6012_9 (e : Evidence) :
    review check_f48c7f0b6012_9 e = .conflict ↔ conflictFacts check_f48c7f0b6012_9 e :=
  conflict_iff check_f48c7f0b6012_9 e
example : tests check_f48c7f0b6012_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第六条（节选）　禁止生产、进口、销售不符合大气污染物排放标准的机动车和非道路移动机械及其发动机。
直接禁止行为
-/
def check_9fa3009e1518_6 : Rule := ⟨.direct, "", "", "生产、进口、销售不符合大气污染物排放标准的机动车和非道路移动机械及其发动机"⟩
theorem rule_9fa3009e1518_6 (e : Evidence) :
    review check_9fa3009e1518_6 e = .conflict ↔ conflictFacts check_9fa3009e1518_6 e :=
  conflict_iff check_9fa3009e1518_6 e
example : tests check_9fa3009e1518_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第十二条（节选）　任何单位和个人不得干扰远程排放监控设备的功能；
直接禁止行为
-/
def check_9fa3009e1518_12 : Rule := ⟨.direct, "任何单位和个人", "", "干扰远程排放监控设备的功能"⟩
theorem rule_9fa3009e1518_12 (e : Evidence) :
    review check_9fa3009e1518_12 e = .conflict ↔ conflictFacts check_9fa3009e1518_12 e :=
  conflict_iff check_9fa3009e1518_12 e
example : tests check_9fa3009e1518_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第十七条（节选）　市、县（市）区水行政部门对取用水总量已达到或者超过控制指标的地区，不得审批建设项目新增取水；
直接禁止行为
-/
def check_9dc5c5065217_17 : Rule := ⟨.direct, "市、县（市）区水行政部门对取用水总量已达到或者超过控制指标的地区，", "", "审批建设项目新增取水"⟩
theorem rule_9dc5c5065217_17 (e : Evidence) :
    review check_9dc5c5065217_17 e = .conflict ↔ conflictFacts check_9dc5c5065217_17 e :=
  conflict_iff check_9dc5c5065217_17 e
example : tests check_9dc5c5065217_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第二十八条（节选）　禁止向城镇污水集中处理设施排放含其不能处理的有毒有害物质的废水。
直接禁止行为
-/
def check_9dc5c5065217_28 : Rule := ⟨.direct, "", "", "向城镇污水集中处理设施排放含其不能处理的有毒有害物质的废水"⟩
theorem rule_9dc5c5065217_28 (e : Evidence) :
    review check_9dc5c5065217_28 e = .conflict ↔ conflictFacts check_9dc5c5065217_28 e :=
  conflict_iff check_9dc5c5065217_28 e
example : tests check_9dc5c5065217_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第十二条（节选）　任何单位和个人截（蓄）水、引水、排水，不得损害社会公共利益和他人的合法权益。
直接禁止行为
-/
def check_c6737056e579_12 : Rule := ⟨.direct, "任何单位和个人截（蓄）水、引水、排水，", "", "损害社会公共利益和他人的合法权益"⟩
theorem rule_c6737056e579_12 (e : Evidence) :
    review check_c6737056e579_12 e = .conflict ↔ conflictFacts check_c6737056e579_12 e :=
  conflict_iff check_c6737056e579_12 e
example : tests check_c6737056e579_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第十一条（节选）　不得擅自截弯取直或者改变原有河道岸线。
擅自行为限制
-/
def check_537a7c9d3a5a_11 : Rule := ⟨.unilateral, "", "擅自", "截弯取直或者改变原有河道岸线"⟩
theorem rule_537a7c9d3a5a_11 (e : Evidence) :
    review check_537a7c9d3a5a_11 e = .conflict ↔ conflictFacts check_537a7c9d3a5a_11 e :=
  conflict_iff check_537a7c9d3a5a_11 e
example : tests check_537a7c9d3a5a_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第二十九条（节选）　建设、施工单位不得使用不合格的消防产品、国家明令淘汰的消防产品和防火性能不符合消防安全要求的建筑材料。
直接禁止行为
-/
def check_d236f17a97c9_29 : Rule := ⟨.direct, "建设、施工单位", "", "使用不合格的消防产品、国家明令淘汰的消防产品和防火性能不符合消防安全要求的建筑材料"⟩
theorem rule_d236f17a97c9_29 (e : Evidence) :
    review check_d236f17a97c9_29 e = .conflict ↔ conflictFacts check_d236f17a97c9_29 e :=
  conflict_iff check_d236f17a97c9_29 e
example : tests check_d236f17a97c9_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第三十四条（节选）　禁止在高层民用建筑内违反规定存储或者使用瓶装液化石油气。
直接禁止行为
-/
def check_d236f17a97c9_34 : Rule := ⟨.direct, "", "", "在高层民用建筑内违反规定存储或者使用瓶装液化石油气"⟩
theorem rule_d236f17a97c9_34 (e : Evidence) :
    review check_d236f17a97c9_34 e = .conflict ↔ conflictFacts check_d236f17a97c9_34 e :=
  conflict_iff check_d236f17a97c9_34 e
example : tests check_d236f17a97c9_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第十二条（节选）　燃气工程不得违法转包、分包。
直接禁止行为
-/
def check_4025f028eb97_12 : Rule := ⟨.direct, "燃气工程", "", "违法转包、分包"⟩
theorem rule_4025f028eb97_12 (e : Evidence) :
    review check_4025f028eb97_12 e = .conflict ↔ conflictFacts check_4025f028eb97_12 e :=
  conflict_iff check_4025f028eb97_12 e
example : tests check_4025f028eb97_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第七条（节选）　献血屋未经市人民政府批准，不得拆除、迁移。
须事先取得批准
-/
def check_4563cd8632d4_7 : Rule := ⟨.prior .approval, "献血屋未经市人民政府批准，", "未经市人民政府批准", "拆除、迁移"⟩
theorem rule_4563cd8632d4_7 (e : Evidence) :
    review check_4563cd8632d4_7 e = .conflict ↔ conflictFacts check_4563cd8632d4_7 e :=
  conflict_iff check_4563cd8632d4_7 e
example : tests check_4563cd8632d4_7 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第十六条（节选）　环城公园水体不得进行营利性养殖。
直接禁止行为
-/
def check_f0ff3d26269a_16 : Rule := ⟨.direct, "环城公园水体", "", "进行营利性养殖"⟩
theorem rule_f0ff3d26269a_16 (e : Evidence) :
    review check_f0ff3d26269a_16 e = .conflict ↔ conflictFacts check_f0ff3d26269a_16 e :=
  conflict_iff check_f0ff3d26269a_16 e
example : tests check_f0ff3d26269a_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第十一条（节选）　机关、团体、事业单位内部办公场所不得使用一次性杯具。
直接禁止行为
-/
def check_e29b95f24a95_11 : Rule := ⟨.direct, "机关、团体、事业单位内部办公场所", "", "使用一次性杯具"⟩
theorem rule_e29b95f24a95_11 (e : Evidence) :
    review check_e29b95f24a95_11 e = .conflict ↔ conflictFacts check_e29b95f24a95_11 e :=
  conflict_iff check_e29b95f24a95_11 e
example : tests check_e29b95f24a95_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第二十条（节选）　禁止将工业固体废物、建筑垃圾、医疗废物、危险废物以及园林绿化养护过程中产生的枝条、树叶、枯树等绿化垃圾混入生活垃圾投放。
直接禁止行为
-/
def check_e29b95f24a95_20 : Rule := ⟨.direct, "", "", "将工业固体废物、建筑垃圾、医疗废物、危险废物以及园林绿化养护过程中产生的枝条、树叶、枯树等绿化垃圾混入生活垃圾投放"⟩
theorem rule_e29b95f24a95_20 (e : Evidence) :
    review check_e29b95f24a95_20 e = .conflict ↔ conflictFacts check_e29b95f24a95_20 e :=
  conflict_iff check_e29b95f24a95_20 e
example : tests check_e29b95f24a95_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第二十五条（节选）　禁止将已分类投放的生活垃圾混合收集、运输。
直接禁止行为
-/
def check_e29b95f24a95_25 : Rule := ⟨.direct, "", "", "将已分类投放的生活垃圾混合收集、运输"⟩
theorem rule_e29b95f24a95_25 (e : Evidence) :
    review check_e29b95f24a95_25 e = .conflict ↔ conflictFacts check_e29b95f24a95_25 e :=
  conflict_iff check_e29b95f24a95_25 e
example : tests check_e29b95f24a95_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第六条（节选）　不得强令或者授意统计机构、统计人员篡改统计资料或者编造虚假数据；
直接禁止行为
-/
def check_5a98621ecafb_6 : Rule := ⟨.direct, "", "", "强令或者授意统计机构、统计人员篡改统计资料或者编造虚假数据"⟩
theorem rule_5a98621ecafb_6 (e : Evidence) :
    review check_5a98621ecafb_6 e = .conflict ↔ conflictFacts check_5a98621ecafb_6 e :=
  conflict_iff check_5a98621ecafb_6 e
example : tests check_5a98621ecafb_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第十七条（节选）　从事节能检测和建筑能效测评的机构以及有关责任人员不得出具虚假或者严重失实的节能检测、建筑能效测评报告。
直接禁止行为
-/
def check_70211215ceab_17 : Rule := ⟨.direct, "从事节能检测和建筑能效测评的机构以及有关责任人员", "", "出具虚假或者严重失实的节能检测、建筑能效测评报告"⟩
theorem rule_70211215ceab_17 (e : Evidence) :
    review check_70211215ceab_17 e = .conflict ↔ conflictFacts check_70211215ceab_17 e :=
  conflict_iff check_70211215ceab_17 e
example : tests check_70211215ceab_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第十九条（节选）　建筑材料和设备供应商不得向建设工程提供不合格的绿色建筑相关产品。
直接禁止行为
-/
def check_70211215ceab_19 : Rule := ⟨.direct, "建筑材料和设备供应商", "", "向建设工程提供不合格的绿色建筑相关产品"⟩
theorem rule_70211215ceab_19 (e : Evidence) :
    review check_70211215ceab_19 e = .conflict ↔ conflictFacts check_70211215ceab_19 e :=
  conflict_iff check_70211215ceab_19 e
example : tests check_70211215ceab_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第十二条（节选）　禁止安装、使用可变式号牌或者其他影响交通技术监控设备识别的装置。
直接禁止行为
-/
def check_c8b59d605363_12 : Rule := ⟨.direct, "", "", "安装、使用可变式号牌或者其他影响交通技术监控设备识别的装置"⟩
theorem rule_c8b59d605363_12 (e : Evidence) :
    review check_c8b59d605363_12 e = .conflict ↔ conflictFacts check_c8b59d605363_12 e :=
  conflict_iff check_c8b59d605363_12 e
example : tests check_c8b59d605363_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第二十八条（节选）　公交专用车道仅供公共汽车、校车通行，其他车辆不得在公交专用车道内行驶；
直接禁止行为
-/
def check_c8b59d605363_28 : Rule := ⟨.direct, "公交专用车道仅供公共汽车、校车通行，其他车辆", "", "在公交专用车道内行驶"⟩
theorem rule_c8b59d605363_28 (e : Evidence) :
    review check_c8b59d605363_28 e = .conflict ↔ conflictFacts check_c8b59d605363_28 e :=
  conflict_iff check_c8b59d605363_28 e
example : tests check_c8b59d605363_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第三十六条（节选）　其他各类营运车辆不得在停车场、站以外的城市道路上停车上下乘客或者等客。
直接禁止行为
-/
def check_c8b59d605363_36 : Rule := ⟨.direct, "其他各类营运车辆", "", "在停车场、站以外的城市道路上停车上下乘客或者等客"⟩
theorem rule_c8b59d605363_36 (e : Evidence) :
    review check_c8b59d605363_36 e = .conflict ↔ conflictFacts check_c8b59d605363_36 e :=
  conflict_iff check_c8b59d605363_36 e
example : tests check_c8b59d605363_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第九条（节选）　禁止伪造、变造或者使用伪造、变造的非机动车号牌。
直接禁止行为
-/
def check_a761f4bb454d_9 : Rule := ⟨.direct, "", "", "伪造、变造或者使用伪造、变造的非机动车号牌"⟩
theorem rule_a761f4bb454d_9 (e : Evidence) :
    review check_a761f4bb454d_9 e = .conflict ↔ conflictFacts check_a761f4bb454d_9 e :=
  conflict_iff check_a761f4bb454d_9 e
example : tests check_a761f4bb454d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第十二条（节选）　在饮用水水源保护区，禁止设置排污口。
直接禁止行为
-/
def check_a377b3df02c0_12 : Rule := ⟨.direct, "在饮用水水源保护区，", "", "设置排污口"⟩
theorem rule_a377b3df02c0_12 (e : Evidence) :
    review check_a377b3df02c0_12 e = .conflict ↔ conflictFacts check_a377b3df02c0_12 e :=
  conflict_iff check_a377b3df02c0_12 e
example : tests check_a377b3df02c0_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第十六条（节选）　禁止在饮用水水源准保护区新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_a377b3df02c0_16 : Rule := ⟨.direct, "", "", "在饮用水水源准保护区新建、扩建对水体污染严重的建设项目"⟩
theorem rule_a377b3df02c0_16 (e : Evidence) :
    review check_a377b3df02c0_16 e = .conflict ↔ conflictFacts check_a377b3df02c0_16 e :=
  conflict_iff check_a377b3df02c0_16 e
example : tests check_a377b3df02c0_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
