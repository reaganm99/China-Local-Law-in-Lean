import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第三十四条（节选）　在云冈石窟保护范围内，不得举行可能危及文物安全的大型文化体育等群体活动。
直接禁止行为
-/
def check_200a2db448db_34 : Rule := ⟨.direct, "在云冈石窟保护范围内，", "", "举行可能危及文物安全的大型文化体育等群体活动"⟩
theorem rule_200a2db448db_34 (e : Evidence) :
    review check_200a2db448db_34 e = .conflict ↔ conflictFacts check_200a2db448db_34 e :=
  conflict_iff check_200a2db448db_34 e
example : tests check_200a2db448db_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第十九条（节选）　任何车辆不得进入重点保护区。
直接禁止行为
-/
def check_441f4910760c_19 : Rule := ⟨.direct, "任何车辆", "", "进入重点保护区"⟩
theorem rule_441f4910760c_19 (e : Evidence) :
    review check_441f4910760c_19 e = .conflict ↔ conflictFacts check_441f4910760c_19 e :=
  conflict_iff check_441f4910760c_19 e
example : tests check_441f4910760c_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第三十条（节选）　乡、镇人民代表大会的主席、副主席不得担任国家行政机关的职务；
直接禁止行为
-/
def check_5b8472ceeae1_30 : Rule := ⟨.direct, "乡、镇人民代表大会的主席、副主席", "", "担任国家行政机关的职务"⟩
theorem rule_5b8472ceeae1_30 (e : Evidence) :
    review check_5b8472ceeae1_30 e = .conflict ↔ conflictFacts check_5b8472ceeae1_30 e :=
  conflict_iff check_5b8472ceeae1_30 e
example : tests check_5b8472ceeae1_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第二十九条（节选）　市人大常委会组成人员，不得担任地方国家行政机关、监察机关、审判机关、检察机关的职务。
直接禁止行为
-/
def check_9fe493ce44e8_29 : Rule := ⟨.direct, "市人大常委会组成人员，", "", "担任地方国家行政机关、监察机关、审判机关、检察机关的职务"⟩
theorem rule_9fe493ce44e8_29 (e : Evidence) :
    review check_9fe493ce44e8_29 e = .conflict ↔ conflictFacts check_9fe493ce44e8_29 e :=
  conflict_iff check_9fe493ce44e8_29 e
example : tests check_9fe493ce44e8_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第四条（节选）　依法签订的集体合同对企业和企业全体职工具有约束力，企业制定的规章制度不得与集体合同相抵触。
直接禁止行为
-/
def check_2c095083ca06_4 : Rule := ⟨.direct, "依法签订的集体合同对企业和企业全体职工具有约束力，企业制定的规章制度", "", "与集体合同相抵触"⟩
theorem rule_2c095083ca06_4 (e : Evidence) :
    review check_2c095083ca06_4 e = .conflict ↔ conflictFacts check_2c095083ca06_4 e :=
  conflict_iff check_2c095083ca06_4 e
example : tests check_2c095083ca06_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第十一条（节选）　企务公开不得泄露国家秘密和商业秘密。
直接禁止行为
-/
def check_feb4429d0b5c_11 : Rule := ⟨.direct, "企务公开", "", "泄露国家秘密和商业秘密"⟩
theorem rule_feb4429d0b5c_11 (e : Evidence) :
    review check_feb4429d0b5c_11 e = .conflict ↔ conflictFacts check_feb4429d0b5c_11 e :=
  conflict_iff check_feb4429d0b5c_11 e
example : tests check_feb4429d0b5c_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第五条（节选）　农村公路、公路用地及公路附属设施受国家保护，任何单位和个人不得破坏、损毁或者非法占用。
直接禁止行为
-/
def check_fdc9dd0261d6_5 : Rule := ⟨.direct, "农村公路、公路用地及公路附属设施受国家保护，任何单位和个人", "", "破坏、损毁或者非法占用"⟩
theorem rule_fdc9dd0261d6_5 (e : Evidence) :
    review check_fdc9dd0261d6_5 e = .conflict ↔ conflictFacts check_fdc9dd0261d6_5 e :=
  conflict_iff check_fdc9dd0261d6_5 e
example : tests check_fdc9dd0261d6_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第三十五条（节选）　农村公路交叉道口五十米内和急弯道的内侧不得栽种树木。
直接禁止行为
-/
def check_fdc9dd0261d6_35 : Rule := ⟨.direct, "农村公路交叉道口五十米内和急弯道的内侧", "", "栽种树木"⟩
theorem rule_fdc9dd0261d6_35 (e : Evidence) :
    review check_fdc9dd0261d6_35 e = .conflict ↔ conflictFacts check_fdc9dd0261d6_35 e :=
  conflict_iff check_fdc9dd0261d6_35 e
example : tests check_fdc9dd0261d6_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第三十五条（节选）　规划建设的停车场位和公共厕所不得改变用途。
直接禁止行为
-/
def check_f61218c63b89_35 : Rule := ⟨.direct, "规划建设的停车场位和公共厕所", "", "改变用途"⟩
theorem rule_f61218c63b89_35 (e : Evidence) :
    review check_f61218c63b89_35 e = .conflict ↔ conflictFacts check_f61218c63b89_35 e :=
  conflict_iff check_f61218c63b89_35 e
example : tests check_f61218c63b89_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第九条（节选）　禁止在城市供水工程中使用国家明令淘汰的产品。
直接禁止行为
-/
def check_5134dad0058b_9 : Rule := ⟨.direct, "", "", "在城市供水工程中使用国家明令淘汰的产品"⟩
theorem rule_5134dad0058b_9 (e : Evidence) :
    review check_5134dad0058b_9 e = .conflict ↔ conflictFacts check_5134dad0058b_9 e :=
  conflict_iff check_5134dad0058b_9 e
example : tests check_5134dad0058b_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第十二条（节选）　二次供水水箱外围2米内、水池10米内，不得有化粪池、渗水厕所、污水渗水坑、垃圾堆放点等污染源。
直接禁止行为
-/
def check_5134dad0058b_12 : Rule := ⟨.direct, "二次供水水箱外围2米内、水池10米内，", "", "有化粪池、渗水厕所、污水渗水坑、垃圾堆放点等污染源"⟩
theorem rule_5134dad0058b_12 (e : Evidence) :
    review check_5134dad0058b_12 e = .conflict ↔ conflictFacts check_5134dad0058b_12 e :=
  conflict_iff check_5134dad0058b_12 e
example : tests check_5134dad0058b_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第二十九条（节选）　禁止盗用、转供、非法转卖城市公共供水。
直接禁止行为
-/
def check_5134dad0058b_29 : Rule := ⟨.direct, "", "", "盗用、转供、非法转卖城市公共供水"⟩
theorem rule_5134dad0058b_29 (e : Evidence) :
    review check_5134dad0058b_29 e = .conflict ↔ conflictFacts check_5134dad0058b_29 e :=
  conflict_iff check_5134dad0058b_29 e
example : tests check_5134dad0058b_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第三十六条（节选）　禁止在公共供水管道上直接装泵抽水。
直接禁止行为
-/
def check_5134dad0058b_36 : Rule := ⟨.direct, "", "", "在公共供水管道上直接装泵抽水"⟩
theorem rule_5134dad0058b_36 (e : Evidence) :
    review check_5134dad0058b_36 e = .conflict ↔ conflictFacts check_5134dad0058b_36 e :=
  conflict_iff check_5134dad0058b_36 e
example : tests check_5134dad0058b_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第八条（节选）　在已建成和规划建设的热电联产集中供热范围内，不得新建、改建、扩建燃煤供热锅炉。
直接禁止行为
-/
def check_972a537b5bc5_8 : Rule := ⟨.direct, "在已建成和规划建设的热电联产集中供热范围内，", "", "新建、改建、扩建燃煤供热锅炉"⟩
theorem rule_972a537b5bc5_8 (e : Evidence) :
    review check_972a537b5bc5_8 e = .conflict ↔ conflictFacts check_972a537b5bc5_8 e :=
  conflict_iff check_972a537b5bc5_8 e
example : tests check_972a537b5bc5_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第十条（节选）　严禁使用国家明令淘汰的材料和设备。
直接禁止行为
-/
def check_972a537b5bc5_10 : Rule := ⟨.direct, "", "", "使用国家明令淘汰的材料和设备"⟩
theorem rule_972a537b5bc5_10 (e : Evidence) :
    review check_972a537b5bc5_10 e = .conflict ↔ conflictFacts check_972a537b5bc5_10 e :=
  conflict_iff check_972a537b5bc5_10 e
example : tests check_972a537b5bc5_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第三十五条（节选）　禁止在犬只交易市场外销售犬只。
直接禁止行为
-/
def check_5432534a8641_35 : Rule := ⟨.direct, "", "", "在犬只交易市场外销售犬只"⟩
theorem rule_5432534a8641_35 (e : Evidence) :
    review check_5432534a8641_35 e = .conflict ↔ conflictFacts check_5432534a8641_35 e :=
  conflict_iff check_5432534a8641_35 e
example : tests check_5432534a8641_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第十二条（节选）　任何单位和个人不得擅自占用城市道路、人行过街天桥、人行地下过街通道以及其他公共场所设摊经营、搭建临时设施（展台、棚、伞、架等）；
擅自行为限制
-/
def check_c4f271ab3711_12 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "占用城市道路、人行过街天桥、人行地下过街通道以及其他公共场所设摊经营、搭建临时设施（展台、棚、伞、架等）"⟩
theorem rule_c4f271ab3711_12 (e : Evidence) :
    review check_c4f271ab3711_12 e = .conflict ↔ conflictFacts check_c4f271ab3711_12 e :=
  conflict_iff check_c4f271ab3711_12 e
example : tests check_c4f271ab3711_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第十四条（节选）　不得在城市道路、桥梁、护栏、路名牌、电线杆、路灯杆、树木、绿篱等设施上晾晒、吊挂衣物和其他物品。
直接禁止行为
-/
def check_c4f271ab3711_14 : Rule := ⟨.direct, "", "", "在城市道路、桥梁、护栏、路名牌、电线杆、路灯杆、树木、绿篱等设施上晾晒、吊挂衣物和其他物品"⟩
theorem rule_c4f271ab3711_14 (e : Evidence) :
    review check_c4f271ab3711_14 e = .conflict ↔ conflictFacts check_c4f271ab3711_14 e :=
  conflict_iff check_c4f271ab3711_14 e
example : tests check_c4f271ab3711_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第二十六条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_6937638dab03_26 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_6937638dab03_26 (e : Evidence) :
    review check_6937638dab03_26 e = .conflict ↔ conflictFacts check_6937638dab03_26 e :=
  conflict_iff check_6937638dab03_26 e
example : tests check_6937638dab03_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第十四条（节选）　禁止在校园内开办、经营或者变相经营电子游戏。
直接禁止行为
-/
def check_ad8cd816021b_14 : Rule := ⟨.direct, "", "", "在校园内开办、经营或者变相经营电子游戏"⟩
theorem rule_ad8cd816021b_14 (e : Evidence) :
    review check_ad8cd816021b_14 e = .conflict ↔ conflictFacts check_ad8cd816021b_14 e :=
  conflict_iff check_ad8cd816021b_14 e
example : tests check_ad8cd816021b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第十五条（节选）　学校对校园内的英烈碑陵、文化遗址、遗迹和文物负有保护义务，不得擅自改变其原有状态。
擅自行为限制
-/
def check_ad8cd816021b_15 : Rule := ⟨.unilateral, "学校对校园内的英烈碑陵、文化遗址、遗迹和文物负有保护义务，", "擅自", "改变其原有状态"⟩
theorem rule_ad8cd816021b_15 (e : Evidence) :
    review check_ad8cd816021b_15 e = .conflict ↔ conflictFacts check_ad8cd816021b_15 e :=
  conflict_iff check_ad8cd816021b_15 e
example : tests check_ad8cd816021b_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第二十三条（节选）　禁止在教室、学生宿舍和其他学生集体活动场所吸烟。
直接禁止行为
-/
def check_ad8cd816021b_23 : Rule := ⟨.direct, "", "", "在教室、学生宿舍和其他学生集体活动场所吸烟"⟩
theorem rule_ad8cd816021b_23 (e : Evidence) :
    review check_ad8cd816021b_23 e = .conflict ↔ conflictFacts check_ad8cd816021b_23 e :=
  conflict_iff check_ad8cd816021b_23 e
example : tests check_ad8cd816021b_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第三十条（节选）　中小学校周边二百米内，禁止设置歌舞厅、录像厅（室）、台球室、电子游戏厅、网吧以及其他影响学校环境或未成年人不宜进入的营业性场所。
直接禁止行为
-/
def check_ad8cd816021b_30 : Rule := ⟨.direct, "中小学校周边二百米内，", "", "设置歌舞厅、录像厅（室）、台球室、电子游戏厅、网吧以及其他影响学校环境或未成年人不宜进入的营业性场所"⟩
theorem rule_ad8cd816021b_30 (e : Evidence) :
    review check_ad8cd816021b_30 e = .conflict ↔ conflictFacts check_ad8cd816021b_30 e :=
  conflict_iff check_ad8cd816021b_30 e
example : tests check_ad8cd816021b_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第三十条（节选）　建筑安全生产监督管理机构对涉及建筑安全生产的事项进行审查、验收，不得收取费用；
直接禁止行为
-/
def check_163982b22200_30 : Rule := ⟨.direct, "建筑安全生产监督管理机构对涉及建筑安全生产的事项进行审查、验收，", "", "收取费用"⟩
theorem rule_163982b22200_30 (e : Evidence) :
    review check_163982b22200_30 e = .conflict ↔ conflictFacts check_163982b22200_30 e :=
  conflict_iff check_163982b22200_30 e
example : tests check_163982b22200_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第九条（节选）　禁止在二十五度以上陡坡地开垦种植农作物。
直接禁止行为
-/
def check_d55b51104188_9 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地开垦种植农作物"⟩
theorem rule_d55b51104188_9 (e : Evidence) :
    review check_d55b51104188_9 e = .conflict ↔ conflictFacts check_d55b51104188_9 e :=
  conflict_iff check_d55b51104188_9 e
example : tests check_d55b51104188_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第十六条（节选）　任何单位和个人不得擅自在公共场所设置、张贴、散发广告；
擅自行为限制
-/
def check_bb825c5980f3_16 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "在公共场所设置、张贴、散发广告"⟩
theorem rule_bb825c5980f3_16 (e : Evidence) :
    review check_bb825c5980f3_16 e = .conflict ↔ conflictFacts check_bb825c5980f3_16 e :=
  conflict_iff check_bb825c5980f3_16 e
example : tests check_bb825c5980f3_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第二十二条（节选）　重点街区不得设置擎天柱、龙门架等严重影响城市景观、市容市貌的户外广告设施。
直接禁止行为
-/
def check_bb825c5980f3_22 : Rule := ⟨.direct, "重点街区", "", "设置擎天柱、龙门架等严重影响城市景观、市容市貌的户外广告设施"⟩
theorem rule_bb825c5980f3_22 (e : Evidence) :
    review check_bb825c5980f3_22 e = .conflict ↔ conflictFacts check_bb825c5980f3_22 e :=
  conflict_iff check_bb825c5980f3_22 e
example : tests check_bb825c5980f3_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第二十三条（节选）　在户外广告经营活动中，禁止任何形式的垄断及不正当竞争行为。
直接禁止行为
-/
def check_bb825c5980f3_23 : Rule := ⟨.direct, "在户外广告经营活动中，", "", "任何形式的垄断及不正当竞争行为"⟩
theorem rule_bb825c5980f3_23 (e : Evidence) :
    review check_bb825c5980f3_23 e = .conflict ↔ conflictFacts check_bb825c5980f3_23 e :=
  conflict_iff check_bb825c5980f3_23 e
example : tests check_bb825c5980f3_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第十二条（节选）　在二级保护区，不得建设造纸、制革、印染以及其他严重污染环境的项目；
直接禁止行为
-/
def check_49f911ba85e6_12 : Rule := ⟨.direct, "在二级保护区，", "", "建设造纸、制革、印染以及其他严重污染环境的项目"⟩
theorem rule_49f911ba85e6_12 (e : Evidence) :
    review check_49f911ba85e6_12 e = .conflict ↔ conflictFacts check_49f911ba85e6_12 e :=
  conflict_iff check_49f911ba85e6_12 e
example : tests check_49f911ba85e6_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第十三条（节选）　禁止在文瀛湖景区规划建设宾馆、饭店、培训中心、疗养院等与文瀛湖生态保护、休闲游览无关的建筑和设施。
直接禁止行为
-/
def check_49f911ba85e6_13 : Rule := ⟨.direct, "", "", "在文瀛湖景区规划建设宾馆、饭店、培训中心、疗养院等与文瀛湖生态保护、休闲游览无关的建筑和设施"⟩
theorem rule_49f911ba85e6_13 (e : Evidence) :
    review check_49f911ba85e6_13 e = .conflict ↔ conflictFacts check_49f911ba85e6_13 e :=
  conflict_iff check_49f911ba85e6_13 e
example : tests check_49f911ba85e6_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第二十四条（节选）　非星级饭店不得冒用星级名义或者称谓进行经营活动。
直接禁止行为
-/
def check_6749ea80942f_24 : Rule := ⟨.direct, "非星级饭店", "", "冒用星级名义或者称谓进行经营活动"⟩
theorem rule_6749ea80942f_24 (e : Evidence) :
    review check_6749ea80942f_24 e = .conflict ↔ conflictFacts check_6749ea80942f_24 e :=
  conflict_iff check_6749ea80942f_24 e
example : tests check_6749ea80942f_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第二十五条（节选）　景区管理机构不得限制旅行社委派的导游提供讲解服务。
直接禁止行为
-/
def check_6749ea80942f_25 : Rule := ⟨.direct, "景区管理机构", "", "限制旅行社委派的导游提供讲解服务"⟩
theorem rule_6749ea80942f_25 (e : Evidence) :
    review check_6749ea80942f_25 e = .conflict ↔ conflictFacts check_6749ea80942f_25 e :=
  conflict_iff check_6749ea80942f_25 e
example : tests check_6749ea80942f_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第二十六条（节选）　禁止强行出售联票、套票或者搭配书籍、保险售票。
直接禁止行为
-/
def check_6749ea80942f_26 : Rule := ⟨.direct, "", "", "强行出售联票、套票或者搭配书籍、保险售票"⟩
theorem rule_6749ea80942f_26 (e : Evidence) :
    review check_6749ea80942f_26 e = .conflict ↔ conflictFacts check_6749ea80942f_26 e :=
  conflict_iff check_6749ea80942f_26 e
example : tests check_6749ea80942f_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第二十七条（节选）　禁止举办低级庸俗等有害旅游者身心健康的活动。
直接禁止行为
-/
def check_6749ea80942f_27 : Rule := ⟨.direct, "", "", "举办低级庸俗等有害旅游者身心健康的活动"⟩
theorem rule_6749ea80942f_27 (e : Evidence) :
    review check_6749ea80942f_27 e = .conflict ↔ conflictFacts check_6749ea80942f_27 e :=
  conflict_iff check_6749ea80942f_27 e
example : tests check_6749ea80942f_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第二十九条（节选）　禁止纠缠、诱骗或者强制、胁迫旅游者购物。
直接禁止行为
-/
def check_6749ea80942f_29 : Rule := ⟨.direct, "", "", "纠缠、诱骗或者强制、胁迫旅游者购物"⟩
theorem rule_6749ea80942f_29 (e : Evidence) :
    review check_6749ea80942f_29 e = .conflict ↔ conflictFacts check_6749ea80942f_29 e :=
  conflict_iff check_6749ea80942f_29 e
example : tests check_6749ea80942f_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第三十二条（节选）　禁止开发建设破坏旅游资源和生态环境的旅游项目。
直接禁止行为
-/
def check_6749ea80942f_32 : Rule := ⟨.direct, "", "", "开发建设破坏旅游资源和生态环境的旅游项目"⟩
theorem rule_6749ea80942f_32 (e : Evidence) :
    review check_6749ea80942f_32 e = .conflict ↔ conflictFacts check_6749ea80942f_32 e :=
  conflict_iff check_6749ea80942f_32 e
example : tests check_6749ea80942f_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第六条（节选）　鼓励、推广使用低污染燃油、替代燃料等清洁车用燃料，禁止销售不符合国家规定标准的车用燃料。
直接禁止行为
-/
def check_cdff58aa8f4d_6 : Rule := ⟨.direct, "鼓励、推广使用低污染燃油、替代燃料等清洁车用燃料，", "", "销售不符合国家规定标准的车用燃料"⟩
theorem rule_cdff58aa8f4d_6 (e : Evidence) :
    review check_cdff58aa8f4d_6 e = .conflict ↔ conflictFacts check_cdff58aa8f4d_6 e :=
  conflict_iff check_cdff58aa8f4d_6 e
example : tests check_cdff58aa8f4d_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第九条（节选）　不得擅自拆除、闲置、更改机动车排气污染控制装置。
擅自行为限制
-/
def check_cdff58aa8f4d_9 : Rule := ⟨.unilateral, "", "擅自", "拆除、闲置、更改机动车排气污染控制装置"⟩
theorem rule_cdff58aa8f4d_9 (e : Evidence) :
    review check_cdff58aa8f4d_9 e = .conflict ↔ conflictFacts check_cdff58aa8f4d_9 e :=
  conflict_iff check_cdff58aa8f4d_9 e
example : tests check_cdff58aa8f4d_9 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第十一条（节选）　禁止在实行火葬的区域内搭灵棚、摆棺木、发丧送葬沿路抛撒纸钱及其它杂物。
直接禁止行为
-/
def check_4282971dfe6b_11 : Rule := ⟨.direct, "", "", "在实行火葬的区域内搭灵棚、摆棺木、发丧送葬沿路抛撒纸钱及其它杂物"⟩
theorem rule_4282971dfe6b_11 (e : Evidence) :
    review check_4282971dfe6b_11 e = .conflict ↔ conflictFacts check_4282971dfe6b_11 e :=
  conflict_iff check_4282971dfe6b_11 e
example : tests check_4282971dfe6b_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第十一条（节选）　严禁毁林开荒、烧山开荒或者在陡坡地铲草皮等破坏水土保持的行为。
直接禁止行为
-/
def check_361576ddd06d_11 : Rule := ⟨.direct, "", "", "毁林开荒、烧山开荒或者在陡坡地铲草皮等破坏水土保持的行为"⟩
theorem rule_361576ddd06d_11 (e : Evidence) :
    review check_361576ddd06d_11 e = .conflict ↔ conflictFacts check_361576ddd06d_11 e :=
  conflict_iff check_361576ddd06d_11 e
example : tests check_361576ddd06d_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第十六条（节选）　在采煤沉陷区，禁止修建谷坊、淤地坝等水土保持工程。
直接禁止行为
-/
def check_361576ddd06d_16 : Rule := ⟨.direct, "在采煤沉陷区，", "", "修建谷坊、淤地坝等水土保持工程"⟩
theorem rule_361576ddd06d_16 (e : Evidence) :
    review check_361576ddd06d_16 e = .conflict ↔ conflictFacts check_361576ddd06d_16 e :=
  conflict_iff check_361576ddd06d_16 e
example : tests check_361576ddd06d_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第二十九条（节选）　禁止利用有毒有害的废弃物作为肥料。
直接禁止行为
-/
def check_e3b261dde8e6_29 : Rule := ⟨.direct, "", "", "利用有毒有害的废弃物作为肥料"⟩
theorem rule_e3b261dde8e6_29 (e : Evidence) :
    review check_e3b261dde8e6_29 e = .conflict ↔ conflictFacts check_e3b261dde8e6_29 e :=
  conflict_iff check_e3b261dde8e6_29 e
example : tests check_e3b261dde8e6_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第二十一条（节选）　在地下水超采地区，一般不得开凿新井；
直接禁止行为
-/
def check_479b0ee48358_21 : Rule := ⟨.direct, "在地下水超采地区，一般", "", "开凿新井"⟩
theorem rule_479b0ee48358_21 (e : Evidence) :
    review check_479b0ee48358_21 e = .conflict ↔ conflictFacts check_479b0ee48358_21 e :=
  conflict_iff check_479b0ee48358_21 e
example : tests check_479b0ee48358_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第十条（节选）　在河道管理范围内的护堤、护岸林木，不得任意砍伐。
直接禁止行为
-/
def check_3d83fec97de0_10 : Rule := ⟨.direct, "在河道管理范围内的护堤、护岸林木，", "", "任意砍伐"⟩
theorem rule_3d83fec97de0_10 (e : Evidence) :
    review check_3d83fec97de0_10 e = .conflict ↔ conflictFacts check_3d83fec97de0_10 e :=
  conflict_iff check_3d83fec97de0_10 e
example : tests check_3d83fec97de0_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第十一条（节选）　禁止损毁堤防、护岸、闸、坝、洪水位桩等水工程建筑物和防汛、水文观测、测量等设施。
直接禁止行为
-/
def check_3d83fec97de0_11 : Rule := ⟨.direct, "", "", "损毁堤防、护岸、闸、坝、洪水位桩等水工程建筑物和防汛、水文观测、测量等设施"⟩
theorem rule_3d83fec97de0_11 (e : Evidence) :
    review check_3d83fec97de0_11 e = .conflict ↔ conflictFacts check_3d83fec97de0_11 e :=
  conflict_iff check_3d83fec97de0_11 e
example : tests check_3d83fec97de0_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第十一条（节选）　任何单位或者个人不得擅自转让取水权；
擅自行为限制
-/
def check_0d75c8bb2881_11 : Rule := ⟨.unilateral, "任何单位或者个人", "擅自", "转让取水权"⟩
theorem rule_0d75c8bb2881_11 (e : Evidence) :
    review check_0d75c8bb2881_11 e = .conflict ↔ conflictFacts check_0d75c8bb2881_11 e :=
  conflict_iff check_0d75c8bb2881_11 e
example : tests check_0d75c8bb2881_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第二十条（节选）　禁止在民用建筑的公共门厅、疏散走道、楼梯间、安全出口以及其他不符合消防安全要求的室内场所停放电动自行车、电动摩托车或者为其充电。
直接禁止行为
-/
def check_117594f21418_20 : Rule := ⟨.direct, "", "", "在民用建筑的公共门厅、疏散走道、楼梯间、安全出口以及其他不符合消防安全要求的室内场所停放电动自行车、电动摩托车或者为其充电"⟩
theorem rule_117594f21418_20 (e : Evidence) :
    review check_117594f21418_20 e = .conflict ↔ conflictFacts check_117594f21418_20 e :=
  conflict_iff check_117594f21418_20 e
example : tests check_117594f21418_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第十条（节选）　禁止在城市中心城区、风景名胜区和其他环境敏感区新建燃煤项目。
直接禁止行为
-/
def check_712ad7bfcee8_10 : Rule := ⟨.direct, "", "", "在城市中心城区、风景名胜区和其他环境敏感区新建燃煤项目"⟩
theorem rule_712ad7bfcee8_10 (e : Evidence) :
    review check_712ad7bfcee8_10 e = .conflict ↔ conflictFacts check_712ad7bfcee8_10 e :=
  conflict_iff check_712ad7bfcee8_10 e
example : tests check_712ad7bfcee8_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第十三条（节选）　禁燃区内禁止使用硫分、灰分高于规定标准的煤炭；
直接禁止行为
-/
def check_712ad7bfcee8_13 : Rule := ⟨.direct, "禁燃区内", "", "使用硫分、灰分高于规定标准的煤炭"⟩
theorem rule_712ad7bfcee8_13 (e : Evidence) :
    review check_712ad7bfcee8_13 e = .conflict ↔ conflictFacts check_712ad7bfcee8_13 e :=
  conflict_iff check_712ad7bfcee8_13 e
example : tests check_712ad7bfcee8_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第十四条（节选）　在集中供热管网覆盖的区域，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_712ad7bfcee8_14 : Rule := ⟨.direct, "在集中供热管网覆盖的区域，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_712ad7bfcee8_14 (e : Evidence) :
    review check_712ad7bfcee8_14 e = .conflict ↔ conflictFacts check_712ad7bfcee8_14 e :=
  conflict_iff check_712ad7bfcee8_14 e
example : tests check_712ad7bfcee8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第五条（节选）　物业使用人在物业管理活动中的权利、义务由业主和物业使用人约定，但约定不得违反法律、法规和管理规约的有关规定。
直接禁止行为
-/
def check_e3545483c009_5 : Rule := ⟨.direct, "物业使用人在物业管理活动中的权利、义务由业主和物业使用人约定，但约定", "", "违反法律、法规和管理规约的有关规定"⟩
theorem rule_e3545483c009_5 (e : Evidence) :
    review check_e3545483c009_5 e = .conflict ↔ conflictFacts check_e3545483c009_5 e :=
  conflict_iff check_e3545483c009_5 e
example : tests check_e3545483c009_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第四十二条（节选）　物业管理区域内按照规划建设的公共建筑和共用设施，不得擅自改变用途。
擅自行为限制
-/
def check_e3545483c009_42 : Rule := ⟨.unilateral, "物业管理区域内按照规划建设的公共建筑和共用设施，", "擅自", "改变用途"⟩
theorem rule_e3545483c009_42 (e : Evidence) :
    review check_e3545483c009_42 e = .conflict ↔ conflictFacts check_e3545483c009_42 e :=
  conflict_iff check_e3545483c009_42 e
example : tests check_e3545483c009_42 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第二十二条（节选）　电梯维保单位及其作业人员不得拆除电梯安全保护装置、短接安全回路；
直接禁止行为
-/
def check_939d1fcd30ea_22 : Rule := ⟨.direct, "电梯维保单位及其作业人员", "", "拆除电梯安全保护装置、短接安全回路"⟩
theorem rule_939d1fcd30ea_22 (e : Evidence) :
    review check_939d1fcd30ea_22 e = .conflict ↔ conflictFacts check_939d1fcd30ea_22 e :=
  conflict_iff check_939d1fcd30ea_22 e
example : tests check_939d1fcd30ea_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第四条（节选）　禁止任何形式的家庭暴力。
直接禁止行为
-/
def check_2efcf87bd8c9_4 : Rule := ⟨.direct, "", "", "任何形式的家庭暴力"⟩
theorem rule_2efcf87bd8c9_4 (e : Evidence) :
    review check_2efcf87bd8c9_4 e = .conflict ↔ conflictFacts check_2efcf87bd8c9_4 e :=
  conflict_iff check_2efcf87bd8c9_4 e
example : tests check_2efcf87bd8c9_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第七条（节选）　大同火山群内的地质遗迹属国家所有，任何单位和个人不得破坏、挖掘、买卖和移动。
直接禁止行为
-/
def check_1fa4be074cf1_7 : Rule := ⟨.direct, "大同火山群内的地质遗迹属国家所有，任何单位和个人", "", "破坏、挖掘、买卖和移动"⟩
theorem rule_1fa4be074cf1_7 (e : Evidence) :
    review check_1fa4be074cf1_7 e = .conflict ↔ conflictFacts check_1fa4be074cf1_7 e :=
  conflict_iff check_1fa4be074cf1_7 e
example : tests check_1fa4be074cf1_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第十九条（节选）　恒山风景名胜区特级保护区内不得修建任何建筑和设施；
直接禁止行为
-/
def check_3c85cd6c83a1_19 : Rule := ⟨.direct, "恒山风景名胜区特级保护区内", "", "修建任何建筑和设施"⟩
theorem rule_3c85cd6c83a1_19 (e : Evidence) :
    review check_3c85cd6c83a1_19 e = .conflict ↔ conflictFacts check_3c85cd6c83a1_19 e :=
  conflict_iff check_3c85cd6c83a1_19 e
example : tests check_3c85cd6c83a1_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
