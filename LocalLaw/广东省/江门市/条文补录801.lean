import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第五条（节选）　公安机关负责出租屋的治安管理工作。
直接负责事项
-/
def check_acdd724711be_5 : Rule := ⟨.direct, "公安机关", "出租屋的治安管理工作"⟩
theorem rule_acdd724711be_5 (x : Record) :
    assess check_acdd724711be_5 x = .missing ↔
      x.inScope check_acdd724711be_5.office check_acdd724711be_5.matter = .yes ∧
      allocation check_acdd724711be_5 x = .yes ∧ x.performed check_acdd724711be_5.office check_acdd724711be_5.matter = .no :=
  missing_iff _ _
example : tests check_acdd724711be_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第十九条（节选）　市公安机关负责出租屋治安的统一监督管理。
直接负责事项
-/
def check_acdd724711be_19 : Rule := ⟨.direct, "市公安机关", "出租屋治安的统一监督管理"⟩
theorem rule_acdd724711be_19 (x : Record) :
    assess check_acdd724711be_19 x = .missing ↔
      x.inScope check_acdd724711be_19.office check_acdd724711be_19.matter = .yes ∧
      allocation check_acdd724711be_19 x = .yes ∧ x.performed check_acdd724711be_19.office check_acdd724711be_19.matter = .no :=
  missing_iff _ _
example : tests check_acdd724711be_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第二十条（节选）　市消防救援部门负责指导和监督其下属单位、有关部门开展出租屋消防安全管理工作。
直接负责事项
-/
def check_acdd724711be_20 : Rule := ⟨.direct, "市消防救援部门", "指导和监督其下属单位、有关部门开展出租屋消防安全管理工作"⟩
theorem rule_acdd724711be_20 (x : Record) :
    assess check_acdd724711be_20 x = .missing ↔
      x.inScope check_acdd724711be_20.office check_acdd724711be_20.matter = .yes ∧
      allocation check_acdd724711be_20 x = .yes ∧ x.performed check_acdd724711be_20.office check_acdd724711be_20.matter = .no :=
  missing_iff _ _
example : tests check_acdd724711be_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第十九条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作机构在各自职责范围内具体组织实施。
职责分工事项
-/
def check_3fd52927ae36_19 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会、常务委员会有关的工作机构", "具体组织实施"⟩
theorem rule_3fd52927ae36_19 (x : Record) :
    assess check_3fd52927ae36_19 x = .missing ↔
      x.inScope check_3fd52927ae36_19.office check_3fd52927ae36_19.matter = .yes ∧
      allocation check_3fd52927ae36_19 x = .yes ∧ x.performed check_3fd52927ae36_19.office check_3fd52927ae36_19.matter = .no :=
  missing_iff _ _
example : tests check_3fd52927ae36_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第四条（节选）　发展改革、工业和信息化、商务、教育、科技、司法行政、财政、人力资源社会保障、住房城乡建设、自然资源、金融、税务、外事等主管部门按照各自职责，做好华侨华人文化交流合作促进工作。
职责分工事项
-/
def check_145441482432_4 : Rule := ⟨.allocated, "发展改革、工业和信息化、商务、教育、科技、司法行政、财政、人力资源社会保障、住房城乡建设、自然资源、金融、税务、外事等主管部门", "做好华侨华人文化交流合作促进工作"⟩
theorem rule_145441482432_4 (x : Record) :
    assess check_145441482432_4 x = .missing ↔
      x.inScope check_145441482432_4.office check_145441482432_4.matter = .yes ∧
      allocation check_145441482432_4 x = .yes ∧ x.performed check_145441482432_4.office check_145441482432_4.matter = .no :=
  missing_iff _ _
example : tests check_145441482432_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第五条（节选）　城乡规划主管部门负责历史文化街区和历史建筑的普查申报、名录管理、保护规划编制、监督管理等工作。
直接负责事项
-/
def check_0e2108622560_5 : Rule := ⟨.direct, "城乡规划主管部门", "历史文化街区和历史建筑的普查申报、名录管理、保护规划编制、监督管理等工作"⟩
theorem rule_0e2108622560_5 (x : Record) :
    assess check_0e2108622560_5 x = .missing ↔
      x.inScope check_0e2108622560_5.office check_0e2108622560_5.matter = .yes ∧
      allocation check_0e2108622560_5 x = .yes ∧ x.performed check_0e2108622560_5.office check_0e2108622560_5.matter = .no :=
  missing_iff _ _
example : tests check_0e2108622560_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第五条（节选）　市市容和环境卫生行政主管部门负责指导、协调和监督全市市容和环境卫生管理工作。
直接负责事项
-/
def check_d5a316941c3b_5 : Rule := ⟨.direct, "市市容和环境卫生行政主管部门", "指导、协调和监督全市市容和环境卫生管理工作"⟩
theorem rule_d5a316941c3b_5 (x : Record) :
    assess check_d5a316941c3b_5 x = .missing ↔
      x.inScope check_d5a316941c3b_5.office check_d5a316941c3b_5.matter = .yes ∧
      allocation check_d5a316941c3b_5 x = .yes ∧ x.performed check_d5a316941c3b_5.office check_d5a316941c3b_5.matter = .no :=
  missing_iff _ _
example : tests check_d5a316941c3b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第五条（节选）　自然资源主管部门负责建筑外立面规划管理工作。
直接负责事项
-/
def check_46c3ea00d35f_5 : Rule := ⟨.direct, "自然资源主管部门", "建筑外立面规划管理工作"⟩
theorem rule_46c3ea00d35f_5 (x : Record) :
    assess check_46c3ea00d35f_5 x = .missing ↔
      x.inScope check_46c3ea00d35f_5.office check_46c3ea00d35f_5.matter = .yes ∧
      allocation check_46c3ea00d35f_5 x = .yes ∧ x.performed check_46c3ea00d35f_5.office check_46c3ea00d35f_5.matter = .no :=
  missing_iff _ _
example : tests check_46c3ea00d35f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第四条（节选）　发展改革、财政、住房城乡建设、自然资源、人力资源社会保障等有关部门按照各自职责做好居家社区养老服务工作。
职责分工事项
-/
def check_84d14424f208_4 : Rule := ⟨.allocated, "发展改革、财政、住房城乡建设、自然资源、人力资源社会保障等有关部门", "做好居家社区养老服务工作"⟩
theorem rule_84d14424f208_4 (x : Record) :
    assess check_84d14424f208_4 x = .missing ↔
      x.inScope check_84d14424f208_4.office check_84d14424f208_4.matter = .yes ∧
      allocation check_84d14424f208_4 x = .yes ∧ x.performed check_84d14424f208_4.office check_84d14424f208_4.matter = .no :=
  missing_iff _ _
example : tests check_84d14424f208_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第五条（节选）　县级城市管理主管部门负责本行政区域内户外广告设施和招牌设置管理工作。
直接负责事项
-/
def check_4b2525276af1_5 : Rule := ⟨.direct, "县级城市管理主管部门", "本行政区域内户外广告设施和招牌设置管理工作"⟩
theorem rule_4b2525276af1_5 (x : Record) :
    assess check_4b2525276af1_5 x = .missing ↔
      x.inScope check_4b2525276af1_5.office check_4b2525276af1_5.matter = .yes ∧
      allocation check_4b2525276af1_5 x = .yes ∧ x.performed check_4b2525276af1_5.office check_4b2525276af1_5.matter = .no :=
  missing_iff _ _
example : tests check_4b2525276af1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第五条（节选）　文化市场综合执法机构负责海丝史迹文物执法。
直接负责事项
-/
def check_a943fb54a33d_5 : Rule := ⟨.direct, "文化市场综合执法机构", "海丝史迹文物执法"⟩
theorem rule_a943fb54a33d_5 (x : Record) :
    assess check_a943fb54a33d_5 x = .missing ↔
      x.inScope check_a943fb54a33d_5.office check_a943fb54a33d_5.matter = .yes ∧
      allocation check_a943fb54a33d_5 x = .yes ∧ x.performed check_a943fb54a33d_5.office check_a943fb54a33d_5.matter = .no :=
  missing_iff _ _
example : tests check_a943fb54a33d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第四条（节选）　市场监督管理部门负责电动自行车及其配套产品质量、强制性产品认证的监督管理。
直接负责事项
-/
def check_0ad1a04685be_4 : Rule := ⟨.direct, "市场监督管理部门", "电动自行车及其配套产品质量、强制性产品认证的监督管理"⟩
theorem rule_0ad1a04685be_4 (x : Record) :
    assess check_0ad1a04685be_4 x = .missing ↔
      x.inScope check_0ad1a04685be_4.office check_0ad1a04685be_4.matter = .yes ∧
      allocation check_0ad1a04685be_4 x = .yes ∧ x.performed check_0ad1a04685be_4.office check_0ad1a04685be_4.matter = .no :=
  missing_iff _ _
example : tests check_0ad1a04685be_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第五条（节选）　水行政主管部门负责组织流域水功能区划编制、水资源保护、河道综合治理等监督管理工作。
直接负责事项
-/
def check_ed93aaefa81e_5 : Rule := ⟨.direct, "水行政主管部门", "组织流域水功能区划编制、水资源保护、河道综合治理等监督管理工作"⟩
theorem rule_ed93aaefa81e_5 (x : Record) :
    assess check_ed93aaefa81e_5 x = .missing ↔
      x.inScope check_ed93aaefa81e_5.office check_ed93aaefa81e_5.matter = .yes ∧
      allocation check_ed93aaefa81e_5 x = .yes ∧ x.performed check_ed93aaefa81e_5.office check_ed93aaefa81e_5.matter = .no :=
  missing_iff _ _
example : tests check_ed93aaefa81e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文节选
第五条（节选）　市公安机关负责组织、协调、监督、指导全市门楼号牌管理工作；
直接负责事项
-/
def check_27c11633c76a_5 : Rule := ⟨.direct, "市公安机关", "组织、协调、监督、指导全市门楼号牌管理工作"⟩
theorem rule_27c11633c76a_5 (x : Record) :
    assess check_27c11633c76a_5 x = .missing ↔
      x.inScope check_27c11633c76a_5.office check_27c11633c76a_5.matter = .yes ∧
      allocation check_27c11633c76a_5 x = .yes ∧ x.performed check_27c11633c76a_5.office check_27c11633c76a_5.matter = .no :=
  missing_iff _ _
example : tests check_27c11633c76a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
