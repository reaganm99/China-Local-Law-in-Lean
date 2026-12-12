import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第十条（节选）　浏阳河的河道、航道属国家所有，任何单位和个人不得非法占用和破坏。
直接禁止行为
-/
def check_9723e4b8a9b8_10 : Rule := ⟨.direct, "浏阳河的河道、航道属国家所有，任何单位和个人", "", "非法占用和破坏"⟩
theorem rule_9723e4b8a9b8_10 (e : Evidence) :
    review check_9723e4b8a9b8_10 e = .conflict ↔ conflictFacts check_9723e4b8a9b8_10 e :=
  conflict_iff check_9723e4b8a9b8_10 e
example : tests check_9723e4b8a9b8_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第十八条（节选）　浏阳河的各种水坝、渠道等水利设施，不得侵占和破坏。
直接禁止行为
-/
def check_9723e4b8a9b8_18 : Rule := ⟨.direct, "浏阳河的各种水坝、渠道等水利设施，", "", "侵占和破坏"⟩
theorem rule_9723e4b8a9b8_18 (e : Evidence) :
    review check_9723e4b8a9b8_18 e = .conflict ↔ conflictFacts check_9723e4b8a9b8_18 e :=
  conflict_iff check_9723e4b8a9b8_18 e
example : tests check_9723e4b8a9b8_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第三十条（节选）　禁止向非住房公积金缴存职工发放住房公积金贷款。
直接禁止行为
-/
def check_1d3b17c1168b_30 : Rule := ⟨.direct, "", "", "向非住房公积金缴存职工发放住房公积金贷款"⟩
theorem rule_1d3b17c1168b_30 (e : Evidence) :
    review check_1d3b17c1168b_30 e = .conflict ↔ conflictFacts check_1d3b17c1168b_30 e :=
  conflict_iff check_1d3b17c1168b_30 e
example : tests check_1d3b17c1168b_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第三十四条（节选）　企业在预售或者现售商品房时不得阻挠或者拒绝购房人选择住房公积金贷款。
直接禁止行为
-/
def check_1d3b17c1168b_34 : Rule := ⟨.direct, "企业在预售或者现售商品房时", "", "阻挠或者拒绝购房人选择住房公积金贷款"⟩
theorem rule_1d3b17c1168b_34 (e : Evidence) :
    review check_1d3b17c1168b_34 e = .conflict ↔ conflictFacts check_1d3b17c1168b_34 e :=
  conflict_iff check_1d3b17c1168b_34 e
example : tests check_1d3b17c1168b_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第十七条（节选）　已形成的夹公路集镇，不得再沿公路两侧发展。
直接禁止行为
-/
def check_6a80de6dc6a8_17 : Rule := ⟨.direct, "已形成的夹公路集镇，", "", "再沿公路两侧发展"⟩
theorem rule_6a80de6dc6a8_17 (e : Evidence) :
    review check_6a80de6dc6a8_17 e = .conflict ↔ conflictFacts check_6a80de6dc6a8_17 e :=
  conflict_iff check_6a80de6dc6a8_17 e
example : tests check_6a80de6dc6a8_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市关于集会游行示威的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3
原文节选
第十五条（节选）　游行、示威队伍不得在市区交叉路口、铁路道口、桥梁上停留。
直接禁止行为
-/
def check_0871af04e981_15 : Rule := ⟨.direct, "游行、示威队伍", "", "在市区交叉路口、铁路道口、桥梁上停留"⟩
theorem rule_0871af04e981_15 (e : Evidence) :
    review check_0871af04e981_15 e = .conflict ↔ conflictFacts check_0871af04e981_15 e :=
  conflict_iff check_0871af04e981_15 e
example : tests check_0871af04e981_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第十二条（节选）　禁止养犬区是指机关办公区、医院、幼儿园、学校教学区、学生宿舍区及单位集体宿舍区等区域。
直接禁止行为
-/
def check_ec363f4c69fb_12 : Rule := ⟨.direct, "", "", "养犬区是指机关办公区、医院、幼儿园、学校教学区、学生宿舍区及单位集体宿舍区等区域"⟩
theorem rule_ec363f4c69fb_12 (e : Evidence) :
    review check_ec363f4c69fb_12 e = .conflict ↔ conflictFacts check_ec363f4c69fb_12 e :=
  conflict_iff check_ec363f4c69fb_12 e
example : tests check_ec363f4c69fb_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第十三条（节选）　严格管理区内不得饲养、繁殖、经营危险犬只。
直接禁止行为
-/
def check_ec363f4c69fb_13 : Rule := ⟨.direct, "严格管理区内", "", "饲养、繁殖、经营危险犬只"⟩
theorem rule_ec363f4c69fb_13 (e : Evidence) :
    review check_ec363f4c69fb_13 e = .conflict ↔ conflictFacts check_ec363f4c69fb_13 e :=
  conflict_iff check_ec363f4c69fb_13 e
example : tests check_ec363f4c69fb_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第二十五条（节选）　重大节日或者举办大型活动期间，养犬人不得携犬进入公安机关划定的犬只临时禁入区域。
直接禁止行为
-/
def check_ec363f4c69fb_25 : Rule := ⟨.direct, "重大节日或者举办大型活动期间，养犬人", "", "携犬进入公安机关划定的犬只临时禁入区域"⟩
theorem rule_ec363f4c69fb_25 (e : Evidence) :
    review check_ec363f4c69fb_25 e = .conflict ↔ conflictFacts check_ec363f4c69fb_25 e :=
  conflict_iff check_ec363f4c69fb_25 e
example : tests check_ec363f4c69fb_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第二十条（节选）　街区内禁止违反规划的拆除、开发活动；
直接禁止行为
-/
def check_8cd18d6a2722_20 : Rule := ⟨.direct, "街区内", "", "违反规划的拆除、开发活动"⟩
theorem rule_8cd18d6a2722_20 (e : Evidence) :
    review check_8cd18d6a2722_20 e = .conflict ↔ conflictFacts check_8cd18d6a2722_20 e :=
  conflict_iff check_8cd18d6a2722_20 e
example : tests check_8cd18d6a2722_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第二十九条（节选）　重点保护建筑不得改变原有的外形、结构体系、平面布局和有特色的室内装修；
直接禁止行为
-/
def check_8cd18d6a2722_29 : Rule := ⟨.direct, "重点保护建筑", "", "改变原有的外形、结构体系、平面布局和有特色的室内装修"⟩
theorem rule_8cd18d6a2722_29 (e : Evidence) :
    review check_8cd18d6a2722_29 e = .conflict ↔ conflictFacts check_8cd18d6a2722_29 e :=
  conflict_iff check_8cd18d6a2722_29 e
example : tests check_8cd18d6a2722_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第六条（节选）　拆迁和重建工作不得影响和中断学校的正常教育教学活动。
直接禁止行为
-/
def check_d68ae3c5c176_6 : Rule := ⟨.direct, "拆迁和重建工作", "", "影响和中断学校的正常教育教学活动"⟩
theorem rule_d68ae3c5c176_6 (e : Evidence) :
    review check_d68ae3c5c176_6 e = .conflict ↔ conflictFacts check_d68ae3c5c176_6 e :=
  conflict_iff check_d68ae3c5c176_6 e
example : tests check_d68ae3c5c176_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第二十条（节选）　在饮用水水源一级保护区内禁止从事网箱养殖、旅游、游泳、垂钓等可能污染饮用水水体的活动。
直接禁止行为
-/
def check_d905177eea96_20 : Rule := ⟨.direct, "在饮用水水源一级保护区内", "", "从事网箱养殖、旅游、游泳、垂钓等可能污染饮用水水体的活动"⟩
theorem rule_d905177eea96_20 (e : Evidence) :
    review check_d905177eea96_20 e = .conflict ↔ conflictFacts check_d905177eea96_20 e :=
  conflict_iff check_d905177eea96_20 e
example : tests check_d905177eea96_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第四十四条（节选）　在安全保护范围内，任何单位和个人不得修建有碍站场使用的建筑物、构筑物或者进行其他妨碍公共客运的活动。
直接禁止行为
-/
def check_186f49e2f736_44 : Rule := ⟨.direct, "在安全保护范围内，任何单位和个人", "", "修建有碍站场使用的建筑物、构筑物或者进行其他妨碍公共客运的活动"⟩
theorem rule_186f49e2f736_44 (e : Evidence) :
    review check_186f49e2f736_44 e = .conflict ↔ conflictFacts check_186f49e2f736_44 e :=
  conflict_iff check_186f49e2f736_44 e
example : tests check_186f49e2f736_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第十九条（节选）　建设单位或者管线产权单位查阅本单位移交的地下管线工程档案资料，市城市建设档案馆不得收取费用。
直接禁止行为
-/
def check_d5d0d0730aab_19 : Rule := ⟨.direct, "建设单位或者管线产权单位查阅本单位移交的地下管线工程档案资料，市城市建设档案馆", "", "收取费用"⟩
theorem rule_d5d0d0730aab_19 (e : Evidence) :
    review check_d5d0d0730aab_19 e = .conflict ↔ conflictFacts check_d5d0d0730aab_19 e :=
  conflict_iff check_d5d0d0730aab_19 e
example : tests check_d5d0d0730aab_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第十五条（节选）　在城市主、次干道的临街建筑物的阳台和窗外，不得堆放、吊挂有碍市容观瞻的物品。
直接禁止行为
-/
def check_010ccf4d1ae8_15 : Rule := ⟨.direct, "在城市主、次干道的临街建筑物的阳台和窗外，", "", "堆放、吊挂有碍市容观瞻的物品"⟩
theorem rule_010ccf4d1ae8_15 (e : Evidence) :
    review check_010ccf4d1ae8_15 e = .conflict ↔ conflictFacts check_010ccf4d1ae8_15 e :=
  conflict_iff check_010ccf4d1ae8_15 e
example : tests check_010ccf4d1ae8_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第十八条（节选）　禁止践踏、攀摘、毁损树木、花草。
直接禁止行为
-/
def check_010ccf4d1ae8_18 : Rule := ⟨.direct, "", "", "践踏、攀摘、毁损树木、花草"⟩
theorem rule_010ccf4d1ae8_18 (e : Evidence) :
    review check_010ccf4d1ae8_18 e = .conflict ↔ conflictFacts check_010ccf4d1ae8_18 e :=
  conflict_iff check_010ccf4d1ae8_18 e
example : tests check_010ccf4d1ae8_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第二十八条（节选）　禁止在围挡外堆放材料、机具；
直接禁止行为
-/
def check_010ccf4d1ae8_28 : Rule := ⟨.direct, "", "", "在围挡外堆放材料、机具"⟩
theorem rule_010ccf4d1ae8_28 (e : Evidence) :
    review check_010ccf4d1ae8_28 e = .conflict ↔ conflictFacts check_010ccf4d1ae8_28 e :=
  conflict_iff check_010ccf4d1ae8_28 e
example : tests check_010ccf4d1ae8_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第二十一条（节选）　投入使用的停车场不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_936d43f730bf_21 : Rule := ⟨.unilateral, "投入使用的停车场", "擅自", "停止使用或者改作他用"⟩
theorem rule_936d43f730bf_21 (e : Evidence) :
    review check_936d43f730bf_21 e = .conflict ↔ conflictFacts check_936d43f730bf_21 e :=
  conflict_iff check_936d43f730bf_21 e
example : tests check_936d43f730bf_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第二十五条（节选）　禁止在机动车道内从事乞讨、兜售物品、散发宣传品等影响道路交通安全的行为；
直接禁止行为
-/
def check_936d43f730bf_25 : Rule := ⟨.direct, "", "", "在机动车道内从事乞讨、兜售物品、散发宣传品等影响道路交通安全的行为"⟩
theorem rule_936d43f730bf_25 (e : Evidence) :
    review check_936d43f730bf_25 e = .conflict ↔ conflictFacts check_936d43f730bf_25 e :=
  conflict_iff check_936d43f730bf_25 e
example : tests check_936d43f730bf_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第三十七条（节选）　禁止经营性开发项目占用公园绿地。
直接禁止行为
-/
def check_d1bb891ad64f_37 : Rule := ⟨.direct, "", "", "经营性开发项目占用公园绿地"⟩
theorem rule_d1bb891ad64f_37 (e : Evidence) :
    review check_d1bb891ad64f_37 e = .conflict ↔ conflictFacts check_d1bb891ad64f_37 e :=
  conflict_iff check_d1bb891ad64f_37 e
example : tests check_d1bb891ad64f_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第二十四条（节选）　禁止在大围山区域人口集中地区或者大围山区域管理机构公布的重点保护区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_23dc8af0ed94_24 : Rule := ⟨.direct, "", "", "在大围山区域人口集中地区或者大围山区域管理机构公布的重点保护区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_23dc8af0ed94_24 (e : Evidence) :
    review check_23dc8af0ed94_24 e = .conflict ↔ conflictFacts check_23dc8af0ed94_24 e :=
  conflict_iff check_23dc8af0ed94_24 e
example : tests check_23dc8af0ed94_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第十四条（节选）　禁止将公益性公墓变更为经营性公墓。
直接禁止行为
-/
def check_7017398b2769_14 : Rule := ⟨.direct, "", "", "将公益性公墓变更为经营性公墓"⟩
theorem rule_7017398b2769_14 (e : Evidence) :
    review check_7017398b2769_14 e = .conflict ↔ conflictFacts check_7017398b2769_14 e :=
  conflict_iff check_7017398b2769_14 e
example : tests check_7017398b2769_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第十七条（节选）　禁止建造或者恢复宗族墓地；
直接禁止行为
-/
def check_7017398b2769_17 : Rule := ⟨.direct, "", "", "建造或者恢复宗族墓地"⟩
theorem rule_7017398b2769_17 (e : Evidence) :
    review check_7017398b2769_17 e = .conflict ↔ conflictFacts check_7017398b2769_17 e :=
  conflict_iff check_7017398b2769_17 e
example : tests check_7017398b2769_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第十八条（节选）　公墓区域以外的已有坟墓不得重建、扩建为大型坟墓。
直接禁止行为
-/
def check_7017398b2769_18 : Rule := ⟨.direct, "公墓区域以外的已有坟墓", "", "重建、扩建为大型坟墓"⟩
theorem rule_7017398b2769_18 (e : Evidence) :
    review check_7017398b2769_18 e = .conflict ↔ conflictFacts check_7017398b2769_18 e :=
  conflict_iff check_7017398b2769_18 e
example : tests check_7017398b2769_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第二十五条（节选）　禁止将骨灰装棺土葬、散埋乱葬。
直接禁止行为
-/
def check_7017398b2769_25 : Rule := ⟨.direct, "", "", "将骨灰装棺土葬、散埋乱葬"⟩
theorem rule_7017398b2769_25 (e : Evidence) :
    review check_7017398b2769_25 e = .conflict ↔ conflictFacts check_7017398b2769_25 e :=
  conflict_iff check_7017398b2769_25 e
example : tests check_7017398b2769_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第二十七条（节选）　禁止在丧事活动中开展封建迷信活动。
直接禁止行为
-/
def check_7017398b2769_27 : Rule := ⟨.direct, "", "", "在丧事活动中开展封建迷信活动"⟩
theorem rule_7017398b2769_27 (e : Evidence) :
    review check_7017398b2769_27 e = .conflict ↔ conflictFacts check_7017398b2769_27 e :=
  conflict_iff check_7017398b2769_27 e
example : tests check_7017398b2769_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第三十一条（节选）　禁止生产、销售封建迷信殡葬用品和棺木、龙头杠具等土葬用品。
直接禁止行为
-/
def check_7017398b2769_31 : Rule := ⟨.direct, "", "", "生产、销售封建迷信殡葬用品和棺木、龙头杠具等土葬用品"⟩
theorem rule_7017398b2769_31 (e : Evidence) :
    review check_7017398b2769_31 e = .conflict ↔ conflictFacts check_7017398b2769_31 e :=
  conflict_iff check_7017398b2769_31 e
example : tests check_7017398b2769_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第三十三条（节选）　禁止在沩山风景名胜区内道路上学习驾驶机动车辆。
直接禁止行为
-/
def check_169b04385274_33 : Rule := ⟨.direct, "", "", "在沩山风景名胜区内道路上学习驾驶机动车辆"⟩
theorem rule_169b04385274_33 (e : Evidence) :
    review check_169b04385274_33 e = .conflict ↔ conflictFacts check_169b04385274_33 e :=
  conflict_iff check_169b04385274_33 e
example : tests check_169b04385274_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第二十条（节选）　禁止建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电及其他严重污染水环境的生产项目。
直接禁止行为
-/
def check_4f541893adba_20 : Rule := ⟨.direct, "", "", "建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电及其他严重污染水环境的生产项目"⟩
theorem rule_4f541893adba_20 (e : Evidence) :
    review check_4f541893adba_20 e = .conflict ↔ conflictFacts check_4f541893adba_20 e :=
  conflict_iff check_4f541893adba_20 e
example : tests check_4f541893adba_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第三十三条（节选）　禁止在长沙市湘江流域饮用水水源一级保护区内从事游泳等各类水上体育运动、旅游、垂钓或者可能污染饮用水水体的其他活动。
直接禁止行为
-/
def check_4f541893adba_33 : Rule := ⟨.direct, "", "", "在长沙市湘江流域饮用水水源一级保护区内从事游泳等各类水上体育运动、旅游、垂钓或者可能污染饮用水水体的其他活动"⟩
theorem rule_4f541893adba_33 (e : Evidence) :
    review check_4f541893adba_33 e = .conflict ↔ conflictFacts check_4f541893adba_33 e :=
  conflict_iff check_4f541893adba_33 e
example : tests check_4f541893adba_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第十九条（节选）　禁止滥捕滥采湿地野生动植物。
直接禁止行为
-/
def check_b8f0e46ee953_19 : Rule := ⟨.direct, "", "", "滥捕滥采湿地野生动植物"⟩
theorem rule_b8f0e46ee953_19 (e : Evidence) :
    review check_b8f0e46ee953_19 e = .conflict ↔ conflictFacts check_b8f0e46ee953_19 e :=
  conflict_iff check_b8f0e46ee953_19 e
example : tests check_b8f0e46ee953_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第三十条（节选）　禁止利用渗井、渗坑、裂隙和溶洞或者无防止渗漏措施的沟渠、坑塘等排放、输送、存贮地热污水。
直接禁止行为
-/
def check_6e79316bbad8_30 : Rule := ⟨.direct, "", "", "利用渗井、渗坑、裂隙和溶洞或者无防止渗漏措施的沟渠、坑塘等排放、输送、存贮地热污水"⟩
theorem rule_6e79316bbad8_30 (e : Evidence) :
    review check_6e79316bbad8_30 e = .conflict ↔ conflictFacts check_6e79316bbad8_30 e :=
  conflict_iff check_6e79316bbad8_30 e
example : tests check_6e79316bbad8_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第二十一条（节选）　炭河里遗址保护范围及建设控制地带内，不得建设危害文物安全、破坏遗址历史风貌或者污染遗址及其环境的设施。
直接禁止行为
-/
def check_fe561022b93d_21 : Rule := ⟨.direct, "炭河里遗址保护范围及建设控制地带内，", "", "建设危害文物安全、破坏遗址历史风貌或者污染遗址及其环境的设施"⟩
theorem rule_fe561022b93d_21 (e : Evidence) :
    review check_fe561022b93d_21 e = .conflict ↔ conflictFacts check_fe561022b93d_21 e :=
  conflict_iff check_fe561022b93d_21 e
example : tests check_fe561022b93d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第二十八条（节选）　禁止将已经分类的生活垃圾混合收集、运输。
直接禁止行为
-/
def check_9a13eacbc090_28 : Rule := ⟨.direct, "", "", "将已经分类的生活垃圾混合收集、运输"⟩
theorem rule_9a13eacbc090_28 (e : Evidence) :
    review check_9a13eacbc090_28 e = .conflict ↔ conflictFacts check_9a13eacbc090_28 e :=
  conflict_iff check_9a13eacbc090_28 e
example : tests check_9a13eacbc090_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第四十一条（节选）　不得持伪造、变造的优惠乘车证件或者冒用他人优惠乘车证件购票乘车。
直接禁止行为
-/
def check_22e2bec29548_41 : Rule := ⟨.direct, "", "", "持伪造、变造的优惠乘车证件或者冒用他人优惠乘车证件购票乘车"⟩
theorem rule_22e2bec29548_41 (e : Evidence) :
    review check_22e2bec29548_41 e = .conflict ↔ conflictFacts check_22e2bec29548_41 e :=
  conflict_iff check_22e2bec29548_41 e
example : tests check_22e2bec29548_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第十九条（节选）　长沙铜官窑遗址保护范围和建设控制地带内，不得葬坟、修墓（含立碑）、毁林开荒；
直接禁止行为
-/
def check_ccf8c61819f7_19 : Rule := ⟨.direct, "长沙铜官窑遗址保护范围和建设控制地带内，", "", "葬坟、修墓（含立碑）、毁林开荒"⟩
theorem rule_ccf8c61819f7_19 (e : Evidence) :
    review check_ccf8c61819f7_19 e = .conflict ↔ conflictFacts check_ccf8c61819f7_19 e :=
  conflict_iff check_ccf8c61819f7_19 e
example : tests check_ccf8c61819f7_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第二十一条（节选）　长沙铜官窑遗址保护范围和建设控制地带内的水利水系、植被、山体等环境地貌现状不得随意改变。
直接禁止行为
-/
def check_ccf8c61819f7_21 : Rule := ⟨.direct, "长沙铜官窑遗址保护范围和建设控制地带内的水利水系、植被、山体等环境地貌现状", "", "随意改变"⟩
theorem rule_ccf8c61819f7_21 (e : Evidence) :
    review check_ccf8c61819f7_21 e = .conflict ↔ conflictFacts check_ccf8c61819f7_21 e :=
  conflict_iff check_ccf8c61819f7_21 e
example : tests check_ccf8c61819f7_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
