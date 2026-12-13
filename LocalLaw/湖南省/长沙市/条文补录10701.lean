import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第十五条（节选）　管理中心应当在受委托银行设立住房公积金专户。
主语或事项与履行记录
-/
def check_1d3b17c1168b_15 : Rule :=
  ⟨"管理中心", .subject, "应当在受委托银行设立住房公积金专户"⟩
theorem rule_1d3b17c1168b_15 (e : Evidence) :
    review check_1d3b17c1168b_15 e = .supports ↔ e.scope check_1d3b17c1168b_15.lead = .yes ∧
      e.subject check_1d3b17c1168b_15.lead = .yes ∧ frameMatches check_1d3b17c1168b_15 e = .yes ∧ e.excepted = .no ∧
      found check_1d3b17c1168b_15 e true = true ∧ found check_1d3b17c1168b_15 e false = false :=
  support_iff check_1d3b17c1168b_15 e
example : tests check_1d3b17c1168b_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第十条（节选）　县（市）、乡（镇）人民政府对公路养护需要的挖砂、采石、取土以及取水，应当给予支持和协助。
主语或事项与履行记录
-/
def check_6a80de6dc6a8_10 : Rule :=
  ⟨"县（市）、乡（镇）人民政府对公路养护需要的挖砂、采石、取土以及取水，", .subject, "应当给予支持和协助"⟩
theorem rule_6a80de6dc6a8_10 (e : Evidence) :
    review check_6a80de6dc6a8_10 e = .supports ↔ e.scope check_6a80de6dc6a8_10.lead = .yes ∧
      e.subject check_6a80de6dc6a8_10.lead = .yes ∧ frameMatches check_6a80de6dc6a8_10 e = .yes ∧ e.excepted = .no ∧
      found check_6a80de6dc6a8_10 e true = true ∧ found check_6a80de6dc6a8_10 e false = false :=
  support_iff check_6a80de6dc6a8_10 e
example : tests check_6a80de6dc6a8_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市关于集会游行示威的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3
原文节选
第四条（节选）　举行集会、游行、示威，必须有负责人。
主语或事项与履行记录
-/
def check_0871af04e981_4 : Rule :=
  ⟨"举行集会、游行、示威，", .subject, "必须有负责人"⟩
theorem rule_0871af04e981_4 (e : Evidence) :
    review check_0871af04e981_4 e = .supports ↔ e.scope check_0871af04e981_4.lead = .yes ∧
      e.subject check_0871af04e981_4.lead = .yes ∧ frameMatches check_0871af04e981_4 e = .yes ∧ e.excepted = .no ∧
      found check_0871af04e981_4 e true = true ∧ found check_0871af04e981_4 e false = false :=
  support_iff check_0871af04e981_4 e
example : tests check_0871af04e981_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第十一条（节选）　村民住宅建设选址，应当充分利用原有宅基地和村内空闲地，严格控制使用耕地和公益林地。
主语或事项与履行记录
-/
def check_3b7e8ad42dc8_11 : Rule :=
  ⟨"村民住宅建设选址，", .subject, "应当充分利用原有宅基地和村内空闲地，严格控制使用耕地和公益林地"⟩
theorem rule_3b7e8ad42dc8_11 (e : Evidence) :
    review check_3b7e8ad42dc8_11 e = .supports ↔ e.scope check_3b7e8ad42dc8_11.lead = .yes ∧
      e.subject check_3b7e8ad42dc8_11.lead = .yes ∧ frameMatches check_3b7e8ad42dc8_11 e = .yes ∧ e.excepted = .no ∧
      found check_3b7e8ad42dc8_11 e true = true ∧ found check_3b7e8ad42dc8_11 e false = false :=
  support_iff check_3b7e8ad42dc8_11 e
example : tests check_3b7e8ad42dc8_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第二十九条（节选）　市、区县（市）人民政府应当将乡镇国土空间规划、村庄规划和村民住宅建筑设计图集编制经费，以及村民集中居住区公共配套设施建设、相关奖励和补助、执法等经费纳入本级财政预算。
主语或事项与履行记录
-/
def check_3b7e8ad42dc8_29 : Rule :=
  ⟨"市、区县（市）人民政府", .subject, "应当将乡镇国土空间规划、村庄规划和村民住宅建筑设计图集编制经费，以及村民集中居住区公共配套设施建设、相关奖励和补助、执法等经费纳入本级财政预算"⟩
theorem rule_3b7e8ad42dc8_29 (e : Evidence) :
    review check_3b7e8ad42dc8_29 e = .supports ↔ e.scope check_3b7e8ad42dc8_29.lead = .yes ∧
      e.subject check_3b7e8ad42dc8_29.lead = .yes ∧ frameMatches check_3b7e8ad42dc8_29 e = .yes ∧ e.excepted = .no ∧
      found check_3b7e8ad42dc8_29 e true = true ∧ found check_3b7e8ad42dc8_29 e false = false :=
  support_iff check_3b7e8ad42dc8_29 e
example : tests check_3b7e8ad42dc8_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第十五条（节选）　向城市建设档案馆移交的城乡建设档案,内容应当真实、完整地反映建设活动的实际状况。
主语或事项与履行记录
-/
def check_f9d79e449f34_15 : Rule :=
  ⟨"向城市建设档案馆移交的城乡建设档案,内容", .subject, "应当真实、完整地反映建设活动的实际状况"⟩
theorem rule_f9d79e449f34_15 (e : Evidence) :
    review check_f9d79e449f34_15 e = .supports ↔ e.scope check_f9d79e449f34_15.lead = .yes ∧
      e.subject check_f9d79e449f34_15.lead = .yes ∧ frameMatches check_f9d79e449f34_15 e = .yes ∧ e.excepted = .no ∧
      found check_f9d79e449f34_15 e true = true ∧ found check_f9d79e449f34_15 e false = false :=
  support_iff check_f9d79e449f34_15 e
example : tests check_f9d79e449f34_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第二十二条（节选）　城市建设档案馆对馆藏的重要珍贵档案应当用复制品代替原件提供利用。
主语或事项与履行记录
-/
def check_f9d79e449f34_22 : Rule :=
  ⟨"城市建设档案馆对馆藏的重要珍贵档案", .subject, "应当用复制品代替原件提供利用"⟩
theorem rule_f9d79e449f34_22 (e : Evidence) :
    review check_f9d79e449f34_22 e = .supports ↔ e.scope check_f9d79e449f34_22.lead = .yes ∧
      e.subject check_f9d79e449f34_22.lead = .yes ∧ frameMatches check_f9d79e449f34_22 e = .yes ∧ e.excepted = .no ∧
      found check_f9d79e449f34_22 e true = true ∧ found check_f9d79e449f34_22 e false = false :=
  support_iff check_f9d79e449f34_22 e
example : tests check_f9d79e449f34_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第三十一条（节选）　城市环卫、绿化、市政等用水，应当向城市公共供水企业办理用水手续，设立专用水栓，安装计量水表，并按有关规定与城市公共供水企业结算水费。
主语或事项与履行记录
-/
def check_d905177eea96_31 : Rule :=
  ⟨"城市环卫、绿化、市政等用水，", .subject, "应当向城市公共供水企业办理用水手续，设立专用水栓，安装计量水表，并按有关规定与城市公共供水企业结算水费"⟩
theorem rule_d905177eea96_31 (e : Evidence) :
    review check_d905177eea96_31 e = .supports ↔ e.scope check_d905177eea96_31.lead = .yes ∧
      e.subject check_d905177eea96_31.lead = .yes ∧ frameMatches check_d905177eea96_31 e = .yes ∧ e.excepted = .no ∧
      found check_d905177eea96_31 e true = true ∧ found check_d905177eea96_31 e false = false :=
  support_iff check_d905177eea96_31 e
example : tests check_d905177eea96_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第二十五条（节选）　居民生活垃圾应当倒入垃圾站。
主语或事项与履行记录
-/
def check_010ccf4d1ae8_25 : Rule :=
  ⟨"居民生活垃圾", .subject, "应当倒入垃圾站"⟩
theorem rule_010ccf4d1ae8_25 (e : Evidence) :
    review check_010ccf4d1ae8_25 e = .supports ↔ e.scope check_010ccf4d1ae8_25.lead = .yes ∧
      e.subject check_010ccf4d1ae8_25.lead = .yes ∧ frameMatches check_010ccf4d1ae8_25 e = .yes ∧ e.excepted = .no ∧
      found check_010ccf4d1ae8_25 e true = true ∧ found check_010ccf4d1ae8_25 e false = false :=
  support_iff check_010ccf4d1ae8_25 e
example : tests check_010ccf4d1ae8_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第三十条（节选）　广播电台、电视台、报刊出版单位、网络平台等大众传播媒介应当褒扬文明行为，宣传先进典型，加强对不文明行为的舆论监督，按照规定的版面、时段、时长发布公益广告。
主语或事项与履行记录
-/
def check_e183ce488332_30 : Rule :=
  ⟨"广播电台、电视台、报刊出版单位、网络平台等大众传播媒介", .subject, "应当褒扬文明行为，宣传先进典型，加强对不文明行为的舆论监督，按照规定的版面、时段、时长发布公益广告"⟩
theorem rule_e183ce488332_30 (e : Evidence) :
    review check_e183ce488332_30 e = .supports ↔ e.scope check_e183ce488332_30.lead = .yes ∧
      e.subject check_e183ce488332_30.lead = .yes ∧ frameMatches check_e183ce488332_30 e = .yes ∧ e.excepted = .no ∧
      found check_e183ce488332_30 e true = true ∧ found check_e183ce488332_30 e false = false :=
  support_iff check_e183ce488332_30 e
example : tests check_e183ce488332_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第三十七条（节选）　长沙市湘江流域按照属地管理原则实行河流分段环境卫生管理责任制，区县（市）人民政府应当加强和完善河流环境卫生管理。
主语或事项与履行记录
-/
def check_4f541893adba_37 : Rule :=
  ⟨"长沙市湘江流域按照属地管理原则实行河流分段环境卫生管理责任制，区县（市）人民政府", .subject, "应当加强和完善河流环境卫生管理"⟩
theorem rule_4f541893adba_37 (e : Evidence) :
    review check_4f541893adba_37 e = .supports ↔ e.scope check_4f541893adba_37.lead = .yes ∧
      e.subject check_4f541893adba_37.lead = .yes ∧ frameMatches check_4f541893adba_37 e = .yes ∧ e.excepted = .no ∧
      found check_4f541893adba_37 e true = true ∧ found check_4f541893adba_37 e false = false :=
  support_iff check_4f541893adba_37 e
example : tests check_4f541893adba_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第十二条（节选）　在目录范围内的湿地上建设建筑物、构筑物，应当依法办理相关手续。
主语或事项与履行记录
-/
def check_b8f0e46ee953_12 : Rule :=
  ⟨"在目录范围内的湿地上建设建筑物、构筑物，", .subject, "应当依法办理相关手续"⟩
theorem rule_b8f0e46ee953_12 (e : Evidence) :
    review check_b8f0e46ee953_12 e = .supports ↔ e.scope check_b8f0e46ee953_12.lead = .yes ∧
      e.subject check_b8f0e46ee953_12.lead = .yes ∧ frameMatches check_b8f0e46ee953_12 e = .yes ∧ e.excepted = .no ∧
      found check_b8f0e46ee953_12 e true = true ∧ found check_b8f0e46ee953_12 e false = false :=
  support_iff check_b8f0e46ee953_12 e
example : tests check_b8f0e46ee953_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第二十五条（节选）　在炭河里遗址保护范围及建设控制地带内，任何单位或者个人发现文物，应当保护现场，并立即报告炭河里遗址保护管理机构或其他相关部门。
主语或事项与履行记录
-/
def check_fe561022b93d_25 : Rule :=
  ⟨"在炭河里遗址保护范围及建设控制地带内，任何单位或者个人发现文物，", .subject, "应当保护现场，并立即报告炭河里遗址保护管理机构或其他相关部门"⟩
theorem rule_fe561022b93d_25 (e : Evidence) :
    review check_fe561022b93d_25 e = .supports ↔ e.scope check_fe561022b93d_25.lead = .yes ∧
      e.subject check_fe561022b93d_25.lead = .yes ∧ frameMatches check_fe561022b93d_25 e = .yes ∧ e.excepted = .no ∧
      found check_fe561022b93d_25 e true = true ∧ found check_fe561022b93d_25 e false = false :=
  support_iff check_fe561022b93d_25 e
example : tests check_fe561022b93d_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第十四条（节选）　与长沙铜官窑制瓷相关的传统工艺等非物质文化遗产应当予以保护。
主语或事项与履行记录
-/
def check_ccf8c61819f7_14 : Rule :=
  ⟨"与长沙铜官窑制瓷相关的传统工艺等非物质文化遗产", .subject, "应当予以保护"⟩
theorem rule_ccf8c61819f7_14 (e : Evidence) :
    review check_ccf8c61819f7_14 e = .supports ↔ e.scope check_ccf8c61819f7_14.lead = .yes ∧
      e.subject check_ccf8c61819f7_14.lead = .yes ∧ frameMatches check_ccf8c61819f7_14 e = .yes ∧ e.excepted = .no ∧
      found check_ccf8c61819f7_14 e true = true ∧ found check_ccf8c61819f7_14 e false = false :=
  support_iff check_ccf8c61819f7_14 e
example : tests check_ccf8c61819f7_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第二十三条（节选）　在长沙铜官窑遗址保护范围和建设控制地带内，任何单位或者个人发现文物，应当保护现场，并立即报告长沙铜官窑遗址保护管理机构或其他相关部门。
主语或事项与履行记录
-/
def check_ccf8c61819f7_23 : Rule :=
  ⟨"在长沙铜官窑遗址保护范围和建设控制地带内，任何单位或者个人发现文物，", .subject, "应当保护现场，并立即报告长沙铜官窑遗址保护管理机构或其他相关部门"⟩
theorem rule_ccf8c61819f7_23 (e : Evidence) :
    review check_ccf8c61819f7_23 e = .supports ↔ e.scope check_ccf8c61819f7_23.lead = .yes ∧
      e.subject check_ccf8c61819f7_23.lead = .yes ∧ frameMatches check_ccf8c61819f7_23 e = .yes ∧ e.excepted = .no ∧
      found check_ccf8c61819f7_23 e true = true ∧ found check_ccf8c61819f7_23 e false = false :=
  support_iff check_ccf8c61819f7_23 e
example : tests check_ccf8c61819f7_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
