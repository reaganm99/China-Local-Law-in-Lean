import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第二十六条（节选）　市、县人民政府及其有关部门不得继续实施、变相恢复已经取消或者下放的行政权力事项。
直接禁止行为
-/
def check_0935029951d5_26 : Rule := ⟨.direct, "市、县人民政府及其有关部门", "", "继续实施、变相恢复已经取消或者下放的行政权力事项"⟩
theorem rule_0935029951d5_26 (e : Evidence) :
    review check_0935029951d5_26 e = .conflict ↔ conflictFacts check_0935029951d5_26 e :=
  conflict_iff check_0935029951d5_26 e
example : tests check_0935029951d5_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第二十八条（节选）　清单之外，政府部门、公用企事业单位和服务机构不得索要证明。
直接禁止行为
-/
def check_0935029951d5_28 : Rule := ⟨.direct, "清单之外，政府部门、公用企事业单位和服务机构", "", "索要证明"⟩
theorem rule_0935029951d5_28 (e : Evidence) :
    review check_0935029951d5_28 e = .conflict ↔ conflictFacts check_0935029951d5_28 e :=
  conflict_iff check_0935029951d5_28 e
example : tests check_0935029951d5_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第二十八条（节选）　市管理中心不得向他人提供担保。
直接禁止行为
-/
def check_ed219cc9e0fa_28 : Rule := ⟨.direct, "市管理中心", "", "向他人提供担保"⟩
theorem rule_ed219cc9e0fa_28 (e : Evidence) :
    review check_ed219cc9e0fa_28 e = .conflict ↔ conflictFacts check_ed219cc9e0fa_28 e :=
  conflict_iff check_ed219cc9e0fa_28 e
example : tests check_ed219cc9e0fa_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第十九条（节选）　禁止移植古树名木。
直接禁止行为
-/
def check_9f8125b16bc6_19 : Rule := ⟨.direct, "", "", "移植古树名木"⟩
theorem rule_9f8125b16bc6_19 (e : Evidence) :
    review check_9f8125b16bc6_19 e = .conflict ↔ conflictFacts check_9f8125b16bc6_19 e :=
  conflict_iff check_9f8125b16bc6_19 e
example : tests check_9f8125b16bc6_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第十五条（节选）　不符合法定条件、权限和程序，任何组织、单位和个人不得改变城乡规划。
直接禁止行为
-/
def check_57c46b0142f8_15 : Rule := ⟨.direct, "不符合法定条件、权限和程序，任何组织、单位和个人", "", "改变城乡规划"⟩
theorem rule_57c46b0142f8_15 (e : Evidence) :
    review check_57c46b0142f8_15 e = .conflict ↔ conflictFacts check_57c46b0142f8_15 e :=
  conflict_iff check_57c46b0142f8_15 e
example : tests check_57c46b0142f8_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第十二条（节选）　鞍山市城市市区内各类饭店一律不得悬挂营业幌。
直接禁止行为
-/
def check_04c0d6be4552_12 : Rule := ⟨.direct, "鞍山市城市市区内各类饭店一律", "", "悬挂营业幌"⟩
theorem rule_04c0d6be4552_12 (e : Evidence) :
    review check_04c0d6be4552_12 e = .conflict ↔ conflictFacts check_04c0d6be4552_12 e :=
  conflict_iff check_04c0d6be4552_12 e
example : tests check_04c0d6be4552_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第三十八条（节选）　禁止在现场动用明火、开关电器、拨打电话等。
直接禁止行为
-/
def check_8474f0cee302_38 : Rule := ⟨.direct, "", "", "在现场动用明火、开关电器、拨打电话等"⟩
theorem rule_8474f0cee302_38 (e : Evidence) :
    review check_8474f0cee302_38 e = .conflict ↔ conflictFacts check_8474f0cee302_38 e :=
  conflict_iff check_8474f0cee302_38 e
example : tests check_8474f0cee302_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第十条（节选）　禁止通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行大气污染防治设施等逃避监管的方式排放大气污染物。
直接禁止行为
-/
def check_61235a447140_10 : Rule := ⟨.direct, "", "", "通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行大气污染防治设施等逃避监管的方式排放大气污染物"⟩
theorem rule_61235a447140_10 (e : Evidence) :
    review check_61235a447140_10 e = .conflict ↔ conflictFacts check_61235a447140_10 e :=
  conflict_iff check_61235a447140_10 e
example : tests check_61235a447140_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第十五条（节选）　被淘汰的设备和产品，不得转让给他人使用。
直接禁止行为
-/
def check_61235a447140_15 : Rule := ⟨.direct, "被淘汰的设备和产品，", "", "转让给他人使用"⟩
theorem rule_61235a447140_15 (e : Evidence) :
    review check_61235a447140_15 e = .conflict ↔ conflictFacts check_61235a447140_15 e :=
  conflict_iff check_61235a447140_15 e
example : tests check_61235a447140_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第十七条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_61235a447140_17 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_61235a447140_17 (e : Evidence) :
    review check_61235a447140_17 e = .conflict ↔ conflictFacts check_61235a447140_17 e :=
  conflict_iff check_61235a447140_17 e
example : tests check_61235a447140_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第二十二条（节选）　禁止从事露天喷漆、喷涂、喷砂、翻砂、铸造等行业直接排放有毒有害大气污染物的生产作业。
直接禁止行为
-/
def check_61235a447140_22 : Rule := ⟨.direct, "", "", "从事露天喷漆、喷涂、喷砂、翻砂、铸造等行业直接排放有毒有害大气污染物的生产作业"⟩
theorem rule_61235a447140_22 (e : Evidence) :
    review check_61235a447140_22 e = .conflict ↔ conflictFacts check_61235a447140_22 e :=
  conflict_iff check_61235a447140_22 e
example : tests check_61235a447140_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第三十一条（节选）　禁止露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_61235a447140_31 : Rule := ⟨.direct, "", "", "露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_61235a447140_31 (e : Evidence) :
    review check_61235a447140_31 e = .conflict ↔ conflictFacts check_61235a447140_31 e :=
  conflict_iff check_61235a447140_31 e
example : tests check_61235a447140_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第三十四条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_61235a447140_34 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_61235a447140_34 (e : Evidence) :
    review check_61235a447140_34 e = .conflict ↔ conflictFacts check_61235a447140_34 e :=
  conflict_iff check_61235a447140_34 e
example : tests check_61235a447140_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第三十六条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_61235a447140_36 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_61235a447140_36 (e : Evidence) :
    review check_61235a447140_36 e = .conflict ↔ conflictFacts check_61235a447140_36 e :=
  conflict_iff check_61235a447140_36 e
example : tests check_61235a447140_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第十九条（节选）　其他任何组织和个人不得向社会发布灾害性天气警报或者气象灾害预警信号。
直接禁止行为
-/
def check_7edc535ebdf6_19 : Rule := ⟨.direct, "其他任何组织和个人", "", "向社会发布灾害性天气警报或者气象灾害预警信号"⟩
theorem rule_7edc535ebdf6_19 (e : Evidence) :
    review check_7edc535ebdf6_19 e = .conflict ↔ conflictFacts check_7edc535ebdf6_19 e :=
  conflict_iff check_7edc535ebdf6_19 e
example : tests check_7edc535ebdf6_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第十五条（节选）　在矿山地质环境治理恢复过程中禁止对治理恢复区域周边的生态环境造成新的破坏。
直接禁止行为
-/
def check_cab53316512f_15 : Rule := ⟨.direct, "在矿山地质环境治理恢复过程中", "", "对治理恢复区域周边的生态环境造成新的破坏"⟩
theorem rule_cab53316512f_15 (e : Evidence) :
    review check_cab53316512f_15 e = .conflict ↔ conflictFacts check_cab53316512f_15 e :=
  conflict_iff check_cab53316512f_15 e
example : tests check_cab53316512f_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第十三条（节选）　单位用户不得擅自停止使用已建成的节水设施。
擅自行为限制
-/
def check_28f13bc2917b_13 : Rule := ⟨.unilateral, "单位用户", "擅自", "停止使用已建成的节水设施"⟩
theorem rule_28f13bc2917b_13 (e : Evidence) :
    review check_28f13bc2917b_13 e = .conflict ↔ conflictFacts check_28f13bc2917b_13 e :=
  conflict_iff check_28f13bc2917b_13 e
example : tests check_28f13bc2917b_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第十四条（节选）　禁止生产、销售和在生产经营中使用国家明令淘汰的技术落后、耗水量高的工艺、设备和产品。
直接禁止行为
-/
def check_28f13bc2917b_14 : Rule := ⟨.direct, "", "", "生产、销售和在生产经营中使用国家明令淘汰的技术落后、耗水量高的工艺、设备和产品"⟩
theorem rule_28f13bc2917b_14 (e : Evidence) :
    review check_28f13bc2917b_14 e = .conflict ↔ conflictFacts check_28f13bc2917b_14 e :=
  conflict_iff check_28f13bc2917b_14 e
example : tests check_28f13bc2917b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第七条（节选）　禁止新建技术落后、耗能过高、严重浪费能源的工业项目。
直接禁止行为
-/
def check_8849bf7d82dd_7 : Rule := ⟨.direct, "", "", "新建技术落后、耗能过高、严重浪费能源的工业项目"⟩
theorem rule_8849bf7d82dd_7 (e : Evidence) :
    review check_8849bf7d82dd_7 e = .conflict ↔ conflictFacts check_8849bf7d82dd_7 e :=
  conflict_iff check_8849bf7d82dd_7 e
example : tests check_8849bf7d82dd_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第十二条（节选）　禁止使用伪造的节能产品认证标志或者冒用节能产品认证标志。
直接禁止行为
-/
def check_8849bf7d82dd_12 : Rule := ⟨.direct, "", "", "使用伪造的节能产品认证标志或者冒用节能产品认证标志"⟩
theorem rule_8849bf7d82dd_12 (e : Evidence) :
    review check_8849bf7d82dd_12 e = .conflict ↔ conflictFacts check_8849bf7d82dd_12 e :=
  conflict_iff check_8849bf7d82dd_12 e
example : tests check_8849bf7d82dd_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第九条（节选）　禁止以任何名义和方式侵占风景名胜资源和风景区土地。
直接禁止行为
-/
def check_f9b6e26766b2_9 : Rule := ⟨.direct, "", "", "以任何名义和方式侵占风景名胜资源和风景区土地"⟩
theorem rule_f9b6e26766b2_9 (e : Evidence) :
    review check_f9b6e26766b2_9 e = .conflict ↔ conflictFacts check_f9b6e26766b2_9 e :=
  conflict_iff check_f9b6e26766b2_9 e
example : tests check_f9b6e26766b2_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第十五条（节选）　禁止行政管理部门和其他单位要求高新区内企业参加各种形式的评比活动；
直接禁止行为
-/
def check_6d29969ce931_15 : Rule := ⟨.direct, "", "", "行政管理部门和其他单位要求高新区内企业参加各种形式的评比活动"⟩
theorem rule_6d29969ce931_15 (e : Evidence) :
    review check_6d29969ce931_15 e = .conflict ↔ conflictFacts check_6d29969ce931_15 e :=
  conflict_iff check_6d29969ce931_15 e
example : tests check_6d29969ce931_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
