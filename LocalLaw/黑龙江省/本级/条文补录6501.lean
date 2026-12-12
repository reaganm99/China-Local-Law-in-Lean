import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第二十四条（节选）　报请批准的地方性法规、自治条例和单行条例，由法制委员会提出对民族事务以外的地方性法规的审议意见的报告;由民族侨务外事委员会提出对民族事务的地方性法规、自治条例和单行条例审议意见的报告。
明示承办与办理环节
-/
def check_0637f9d1bc83_24 : Rule :=
  ⟨"报请批准的地方性法规、自治条例和单行条例，", false, .committee, "法制委员会", .drafting, "提出对民族事务以外的地方性法规的审议意见的报告;由民族侨务外事委员会提出对民族事务的地方性法规、自治条例和单行条例审议意见的报告"⟩
theorem rule_0637f9d1bc83_24 (e : Evidence) :
    review check_0637f9d1bc83_24 e = .matched ↔ confirmed check_0637f9d1bc83_24 e :=
  matched_iff check_0637f9d1bc83_24 e
example : tests check_0637f9d1bc83_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第十二条（节选）　省人大各专门委员会和省人大常委会工作机构对代表在人民代表大会会议期间提出的建议、批评和意见，应当进行综合分析，提出拟重点督办的代表建议、批评和意见的意见，由省人大人事委员会负责汇总并报告省人大常委会主任会议，
明示承办与办理环节
-/
def check_9ec88050963a_12 : Rule :=
  ⟨"省人大各专门委员会和省人大常委会工作机构对代表在人民代表大会会议期间提出的建议、批评和意见，应当进行综合分析，提出拟重点督办的代表建议、批评和意见的意见，", false, .committee, "省人大人事委员会", .operation, "负责汇总并报告省人大常委会主任会议"⟩
theorem rule_9ec88050963a_12 (e : Evidence) :
    review check_9ec88050963a_12 e = .matched ↔ confirmed check_9ec88050963a_12 e :=
  matched_iff check_9ec88050963a_12 e
example : tests check_9ec88050963a_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第六十八条（节选）　法规案经三次常务委员会会议审议后仍有重大问题需要进一步研究的，由主任会议决定，
明示承办与办理环节
-/
def check_56ec4f7d4708_68 : Rule :=
  ⟨"法规案经三次常务委员会会议审议后仍有重大问题需要进一步研究的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_56ec4f7d4708_68 (e : Evidence) :
    review check_56ec4f7d4708_68 e = .matched ↔ confirmed check_56ec4f7d4708_68 e :=
  matched_iff check_56ec4f7d4708_68 e
example : tests check_56ec4f7d4708_68 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第八十六条（节选）　设区的市人民代表大会及其常务委员会制定的地方性法规报经批准后，由设区的市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_56ec4f7d4708_86 : Rule :=
  ⟨"设区的市人民代表大会及其常务委员会制定的地方性法规报经批准后，", false, .standing, "设区的市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_56ec4f7d4708_86 (e : Evidence) :
    review check_56ec4f7d4708_86 e = .matched ↔ confirmed check_56ec4f7d4708_86 e :=
  matched_iff check_56ec4f7d4708_86 e
example : tests check_56ec4f7d4708_86 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第二十条（节选）　省人大常委会审议人事任免案时，提出需要查清问题的，提请机关应当尽快调查核实作出报告;会议期间查不清的，可以由常委会主任会议决定暂不审议，
可选承办与办理环节
-/
def check_95416d903dba_20 : Rule :=
  ⟨"省人大常委会审议人事任免案时，提出需要查清问题的，提请机关应当尽快调查核实作出报告;会议期间查不清的，可以", true, .meeting, "常委会主任会议", .decision, "决定暂不审议"⟩
theorem rule_95416d903dba_20 (e : Evidence) :
    review check_95416d903dba_20 e = .matched ↔ confirmed check_95416d903dba_20 e :=
  matched_iff check_95416d903dba_20 e
example : tests check_95416d903dba_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第十二条（节选）　常务委员会举行全体会议、联组会议的时候，按照《黑龙江省人民代表大会常务委员会会议公民旁听办法》的规定，由常务委员会办公厅组织公民旁听。
明示承办与办理环节
-/
def check_7e6495edd671_12 : Rule :=
  ⟨"常务委员会举行全体会议、联组会议的时候，按照《黑龙江省人民代表大会常务委员会会议公民旁听办法》的规定，", false, .office, "常务委员会办公厅", .operation, "组织公民旁听"⟩
theorem rule_7e6495edd671_12 (e : Evidence) :
    review check_7e6495edd671_12 e = .matched ↔ confirmed check_7e6495edd671_12 e :=
  matched_iff check_7e6495edd671_12 e
example : tests check_7e6495edd671_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第二十七条（节选）　依法需要报经常务委员会批准的法规和自治条例、单行条例等，由制定机关报送常务委员会，
明示承办与办理环节
-/
def check_7e6495edd671_27 : Rule :=
  ⟨"依法需要报经常务委员会批准的法规和自治条例、单行条例等，", false, .body, "制定机关", .submission, "报送常务委员会"⟩
theorem rule_7e6495edd671_27 (e : Evidence) :
    review check_7e6495edd671_27 e = .matched ↔ confirmed check_7e6495edd671_27 e :=
  matched_iff check_7e6495edd671_27 e
example : tests check_7e6495edd671_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第五十五条（节选）　常务委员会通过的地方性法规，其他决议、决定，地方性法规的解释，关于省人民代表大会代表选举、补选、辞职、罢免等事项，由常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_7e6495edd671_55 : Rule :=
  ⟨"常务委员会通过的地方性法规，其他决议、决定，地方性法规的解释，关于省人民代表大会代表选举、补选、辞职、罢免等事项，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_7e6495edd671_55 (e : Evidence) :
    review check_7e6495edd671_55 e = .matched ↔ confirmed check_7e6495edd671_55 e :=
  matched_iff check_7e6495edd671_55 e
example : tests check_7e6495edd671_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第五条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_812790524f39_5 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_812790524f39_5 (e : Evidence) :
    review check_812790524f39_5 e = .matched ↔ confirmed check_812790524f39_5 e :=
  matched_iff check_812790524f39_5 e
example : tests check_812790524f39_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第五十一条（节选）　省人民代表大会选举办法由大会全体会议通过。
明示承办与办理环节
-/
def check_812790524f39_51 : Rule :=
  ⟨"省人民代表大会选举办法", false, .meeting, "大会全体会议", .approval, "通过"⟩
theorem rule_812790524f39_51 (e : Evidence) :
    review check_812790524f39_51 e = .matched ↔ confirmed check_812790524f39_51 e :=
  matched_iff check_812790524f39_51 e
example : tests check_812790524f39_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第五十九条（节选）　公职人员和有关人员在工作中涉嫌滥用职权、玩忽职守、徇私舞弊等职务违法和职务犯罪的，由监察机关等有权机关依法处理。
明示承办与办理环节
-/
def check_579466a734db_59 : Rule :=
  ⟨"公职人员和有关人员在工作中涉嫌滥用职权、玩忽职守、徇私舞弊等职务违法和职务犯罪的，", false, .body, "监察机关等有权机关", .response, "依法处理"⟩
theorem rule_579466a734db_59 (e : Evidence) :
    review check_579466a734db_59 e = .matched ↔ confirmed check_579466a734db_59 e :=
  matched_iff check_579466a734db_59 e
example : tests check_579466a734db_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第二十五条（节选）　负责管护的单位或者个人违反本条例规定，不履行管护责任造成林木丢失、损毁的，由县级人民政府绿化委员会办公室责令限期补植；
明示承办与办理环节
-/
def check_b4b01a578af5_25 : Rule :=
  ⟨"负责管护的单位或者个人违反本条例规定，不履行管护责任造成林木丢失、损毁的，", false, .office, "县级人民政府绿化委员会办公室", .order, "责令限期补植"⟩
theorem rule_b4b01a578af5_25 (e : Evidence) :
    review check_b4b01a578af5_25 e = .matched ↔ confirmed check_b4b01a578af5_25 e :=
  matched_iff check_b4b01a578af5_25 e
example : tests check_b4b01a578af5_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第八条（节选）　经批准的公路规划，需要调整或修改的，由原编制机关提出调整或修改方案，
明示承办与办理环节
-/
def check_847340ced319_8 : Rule :=
  ⟨"经批准的公路规划，需要调整或修改的，", false, .body, "原编制机关", .drafting, "提出调整或修改方案"⟩
theorem rule_847340ced319_8 (e : Evidence) :
    review check_847340ced319_8 e = .matched ↔ confirmed check_847340ced319_8 e :=
  matched_iff check_847340ced319_8 e
example : tests check_847340ced319_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第二十二条（节选）　当公路建设需要时，由所在区域内的人民政府负责动迁安置。
明示承办与办理环节
-/
def check_847340ced319_22 : Rule :=
  ⟨"当公路建设需要时，", false, .government, "所在区域内的人民政府", .operation, "负责动迁安置"⟩
theorem rule_847340ced319_22 (e : Evidence) :
    review check_847340ced319_22 e = .matched ↔ confirmed check_847340ced319_22 e :=
  matched_iff check_847340ced319_22 e
example : tests check_847340ced319_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第十二条（节选）　四级以上的农村公路工程设计，应当由具有相应资质的设计单位承担；
明示承办与办理环节
-/
def check_9f51e910a6a9_12 : Rule :=
  ⟨"四级以上的农村公路工程设计，应当", false, .unit, "具有相应资质的设计单位", .operation, "承担"⟩
theorem rule_9f51e910a6a9_12 (e : Evidence) :
    review check_9f51e910a6a9_12 e = .matched ↔ confirmed check_9f51e910a6a9_12 e :=
  matched_iff check_9f51e910a6a9_12 e
example : tests check_9f51e910a6a9_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第四十一条（节选）　违反本条例第三十二条规定，承担农村可再生能源开发利用工程设计、施工的单位，未向所在地农业行政主管部门备案的，由农业行政主管部门责令限期改正；
明示承办与办理环节
-/
def check_fbffbd5cd8bd_41 : Rule :=
  ⟨"违反本条例第三十二条规定，承担农村可再生能源开发利用工程设计、施工的单位，未向所在地农业行政主管部门备案的，", false, .department, "农业行政主管部门", .order, "责令限期改正"⟩
theorem rule_fbffbd5cd8bd_41 (e : Evidence) :
    review check_fbffbd5cd8bd_41 e = .matched ↔ confirmed check_fbffbd5cd8bd_41 e :=
  matched_iff check_fbffbd5cd8bd_41 e
example : tests check_fbffbd5cd8bd_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第十七条（节选）　扶贫开发项目建设完成后，由县级人民政府组织相关部门或者第三方，
明示承办与办理环节
-/
def check_3fe91283670b_17 : Rule :=
  ⟨"扶贫开发项目建设完成后，", false, .government, "县级人民政府", .operation, "组织相关部门或者第三方"⟩
theorem rule_3fe91283670b_17 (e : Evidence) :
    review check_3fe91283670b_17 e = .matched ↔ confirmed check_3fe91283670b_17 e :=
  matched_iff check_3fe91283670b_17 e
example : tests check_3fe91283670b_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第十八条（节选）　农田水利工程竣工后，按照国家有关规定应当履行政府验收程序的，由工程建设审批机关组织工程验收，
明示承办与办理环节
-/
def check_342de8a767b8_18 : Rule :=
  ⟨"农田水利工程竣工后，按照国家有关规定应当履行政府验收程序的，", false, .body, "工程建设审批机关", .operation, "组织工程验收"⟩
theorem rule_342de8a767b8_18 (e : Evidence) :
    review check_342de8a767b8_18 e = .matched ↔ confirmed check_342de8a767b8_18 e :=
  matched_iff check_342de8a767b8_18 e
example : tests check_342de8a767b8_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第十九条（节选）　本条例由省价格主管部门负责应用解释。
明示承办与办理环节
-/
def check_5381e953ac77_19 : Rule :=
  ⟨"本条例", false, .department, "省价格主管部门", .operation, "负责应用解释"⟩
theorem rule_5381e953ac77_19 (e : Evidence) :
    review check_5381e953ac77_19 e = .matched ↔ confirmed check_5381e953ac77_19 e :=
  matched_iff check_5381e953ac77_19 e
example : tests check_5381e953ac77_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第三十六条（节选）　用人单位无故拖欠或者克扣劳动者劳动报酬的，由人力资源和社会保障行政部门责令限期支付；
明示承办与办理环节
-/
def check_87247e0a3ac6_36 : Rule :=
  ⟨"用人单位无故拖欠或者克扣劳动者劳动报酬的，", false, .department, "人力资源和社会保障行政部门", .order, "责令限期支付"⟩
theorem rule_87247e0a3ac6_36 (e : Evidence) :
    review check_87247e0a3ac6_36 e = .matched ↔ confirmed check_87247e0a3ac6_36 e :=
  matched_iff check_87247e0a3ac6_36 e
example : tests check_87247e0a3ac6_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第三十六条（节选）　违反本条例规定，用人单位招用人员后未办理有关手续的，由人力资源和社会保障行政部门责令补办手续；
明示承办与办理环节
-/
def check_84da2867285b_36 : Rule :=
  ⟨"违反本条例规定，用人单位招用人员后未办理有关手续的，", false, .department, "人力资源和社会保障行政部门", .order, "责令补办手续"⟩
theorem rule_84da2867285b_36 (e : Evidence) :
    review check_84da2867285b_36 e = .matched ↔ confirmed check_84da2867285b_36 e :=
  matched_iff check_84da2867285b_36 e
example : tests check_84da2867285b_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第三十条（节选）　文物保护单位自核定公布之日起一年内，未定级不可移动文物自登记公布之日起一年内，由县级以上人民政府划定必要的保护范围，
明示承办与办理环节
-/
def check_6a7768162515_30 : Rule :=
  ⟨"文物保护单位自核定公布之日起一年内，未定级不可移动文物自登记公布之日起一年内，", false, .government, "县级以上人民政府", .decision, "划定必要的保护范围"⟩
theorem rule_6a7768162515_30 (e : Evidence) :
    review check_6a7768162515_30 e = .matched ↔ confirmed check_6a7768162515_30 e :=
  matched_iff check_6a7768162515_30 e
example : tests check_6a7768162515_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第四十四条（节选）　司法鉴定机构和司法鉴定人在停业整改期间继续从事司法鉴定业务的，由省司法行政部门撤销登记。
明示承办与办理环节
-/
def check_a7757cac9279_44 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人在停业整改期间继续从事司法鉴定业务的，", false, .department, "省司法行政部门", .response, "撤销登记"⟩
theorem rule_a7757cac9279_44 (e : Evidence) :
    review check_a7757cac9279_44 e = .matched ↔ confirmed check_a7757cac9279_44 e :=
  matched_iff check_a7757cac9279_44 e
example : tests check_a7757cac9279_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第四十一条（节选）　违反本条例规定，以哲学社会科学普及的名义从事危及国家安全、传播封建迷信和邪教、损害社会公共利益或者他人合法权益的，由有关主管部门依法予以处理。
明示承办与办理环节
-/
def check_0f36afe8b8b3_41 : Rule :=
  ⟨"违反本条例规定，以哲学社会科学普及的名义从事危及国家安全、传播封建迷信和邪教、损害社会公共利益或者他人合法权益的，", false, .department, "有关主管部门", .response, "依法予以处理"⟩
theorem rule_0f36afe8b8b3_41 (e : Evidence) :
    review check_0f36afe8b8b3_41 e = .matched ↔ confirmed check_0f36afe8b8b3_41 e :=
  matched_iff check_0f36afe8b8b3_41 e
example : tests check_0f36afe8b8b3_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第十九条（节选）　一次性开发超过一百公顷的，由省人民政府批准。
明示承办与办理环节
-/
def check_c35184502caf_19 : Rule :=
  ⟨"一次性开发超过一百公顷的，", false, .government, "省人民政府", .approval, "批准"⟩
theorem rule_c35184502caf_19 (e : Evidence) :
    review check_c35184502caf_19 e = .matched ↔ confirmed check_c35184502caf_19 e :=
  matched_iff check_c35184502caf_19 e
example : tests check_c35184502caf_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第四十二条（节选）　年度代表工作计划由主任会议通过，
明示承办与办理环节
-/
def check_84ad85b43a94_42 : Rule :=
  ⟨"年度代表工作计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_84ad85b43a94_42 (e : Evidence) :
    review check_84ad85b43a94_42 e = .matched ↔ confirmed check_84ad85b43a94_42 e :=
  matched_iff check_84ad85b43a94_42 e
example : tests check_84ad85b43a94_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第十七条（节选）　城市、县人民政府应当向本级人民代表大会常务委员会提报重要地块名录，经审议通过后由本级人民代表大会常务委员会向社会公布。
明示承办与办理环节
-/
def check_2f5df1a2147b_17 : Rule :=
  ⟨"城市、县人民政府应当向本级人民代表大会常务委员会提报重要地块名录，经审议通过后", false, .standing, "本级人民代表大会常务委员会", .publication, "向社会公布"⟩
theorem rule_2f5df1a2147b_17 (e : Evidence) :
    review check_2f5df1a2147b_17 e = .matched ↔ confirmed check_2f5df1a2147b_17 e :=
  matched_iff check_2f5df1a2147b_17 e
example : tests check_2f5df1a2147b_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第二十二条（节选）　城镇体系规划、城市和镇总体规划、乡规划和村庄规划、各类专项规划以及控制性详细规划、重要地块的修建性详细规划的编制和修改，应当由各级城乡规划委员会组织技术论证。
明示承办与办理环节
-/
def check_2f5df1a2147b_22 : Rule :=
  ⟨"城镇体系规划、城市和镇总体规划、乡规划和村庄规划、各类专项规划以及控制性详细规划、重要地块的修建性详细规划的编制和修改，应当", false, .committee, "各级城乡规划委员会", .operation, "组织技术论证"⟩
theorem rule_2f5df1a2147b_22 (e : Evidence) :
    review check_2f5df1a2147b_22 e = .matched ↔ confirmed check_2f5df1a2147b_22 e :=
  matched_iff check_2f5df1a2147b_22 e
example : tests check_2f5df1a2147b_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第十五条（节选）　公有房产使用权转让、转租人应当向产权单位交纳一定数额的转让、转租收益，具体办法由各市人民政府制定。
明示承办与办理环节
-/
def check_3cb78e362f64_15 : Rule :=
  ⟨"公有房产使用权转让、转租人应当向产权单位交纳一定数额的转让、转租收益，具体办法", false, .government, "各市人民政府", .drafting, "制定"⟩
theorem rule_3cb78e362f64_15 (e : Evidence) :
    review check_3cb78e362f64_15 e = .matched ↔ confirmed check_3cb78e362f64_15 e :=
  matched_iff check_3cb78e362f64_15 e
example : tests check_3cb78e362f64_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第二十五条（节选）　买卖时，应由当地房产主管部门审查产权证照、房产评价、办理产权变更手续。
明示承办与办理环节
-/
def check_3cb78e362f64_25 : Rule :=
  ⟨"买卖时，应", false, .department, "当地房产主管部门", .approval, "审查产权证照、房产评价、办理产权变更手续"⟩
theorem rule_3cb78e362f64_25 (e : Evidence) :
    review check_3cb78e362f64_25 e = .matched ↔ confirmed check_3cb78e362f64_25 e :=
  matched_iff check_3cb78e362f64_25 e
example : tests check_3cb78e362f64_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第六十八条（节选）　撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
明示承办与办理环节
-/
def check_4c1bc09cc0a7_68 : Rule :=
  ⟨"撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，", false, .meeting, "主任会议", .decision, "决定印发常务委员会会议"⟩
theorem rule_4c1bc09cc0a7_68 (e : Evidence) :
    review check_4c1bc09cc0a7_68 e = .matched ↔ confirmed check_4c1bc09cc0a7_68 e :=
  matched_iff check_4c1bc09cc0a7_68 e
example : tests check_4c1bc09cc0a7_68 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第三条（节选）　同华侨、归侨有长期扶养关系的其他亲属，其侨眷身份可以由公证机关出具扶养公证后审核认定。
可选承办与办理环节
-/
def check_4a7fc570db0b_3 : Rule :=
  ⟨"同华侨、归侨有长期扶养关系的其他亲属，其侨眷身份可以", true, .body, "公证机关", .operation, "出具扶养公证后审核认定"⟩
theorem rule_4a7fc570db0b_3 (e : Evidence) :
    review check_4a7fc570db0b_3 e = .matched ↔ confirmed check_4a7fc570db0b_3 e :=
  matched_iff check_4a7fc570db0b_3 e
example : tests check_4a7fc570db0b_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第十条（节选）　归侨、侨眷接受境外亲友赠与的物资，直接用于公益事业的，由举办该项目公益事业的组织提出申请，
明示承办与办理环节
-/
def check_4a7fc570db0b_10 : Rule :=
  ⟨"归侨、侨眷接受境外亲友赠与的物资，直接用于公益事业的，", false, .organization, "举办该项目公益事业的组织", .drafting, "提出申请"⟩
theorem rule_4a7fc570db0b_10 (e : Evidence) :
    review check_4a7fc570db0b_10 e = .matched ↔ confirmed check_4a7fc570db0b_10 e :=
  matched_iff check_4a7fc570db0b_10 e
example : tests check_4a7fc570db0b_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第二十七条（节选）　违反本办法规定，外国组织和个人设立气象观测站点或者携带气象资料的原始记录出境的，由省气象主管机构责令拆除气象观测站点及设施，
明示承办与办理环节
-/
def check_7e0b5c96dda3_27 : Rule :=
  ⟨"违反本办法规定，外国组织和个人设立气象观测站点或者携带气象资料的原始记录出境的，", false, .agency, "省气象主管机构", .order, "责令拆除气象观测站点及设施"⟩
theorem rule_7e0b5c96dda3_27 (e : Evidence) :
    review check_7e0b5c96dda3_27 e = .matched ↔ confirmed check_7e0b5c96dda3_27 e :=
  matched_iff check_7e0b5c96dda3_27 e
example : tests check_7e0b5c96dda3_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第六条（节选）　松花江、嫩江干流防洪规划，依据流域综合规划，在流域管理机构的指导下，由省人民政府水行政主管部门负责组织编制，
明示承办与办理环节
-/
def check_d2e42380659c_6 : Rule :=
  ⟨"松花江、嫩江干流防洪规划，依据流域综合规划，在流域管理机构的指导下，", false, .department, "省人民政府水行政主管部门", .drafting, "负责组织编制"⟩
theorem rule_d2e42380659c_6 (e : Evidence) :
    review check_d2e42380659c_6 e = .matched ↔ confirmed check_d2e42380659c_6 e :=
  matched_iff check_d2e42380659c_6 e
example : tests check_d2e42380659c_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第十条（节选）　松花江、嫩江的规划治导线由流域管理机构拟定，
明示承办与办理环节
-/
def check_d2e42380659c_10 : Rule :=
  ⟨"松花江、嫩江的规划治导线", false, .agency, "流域管理机构", .drafting, "拟定"⟩
theorem rule_d2e42380659c_10 (e : Evidence) :
    review check_d2e42380659c_10 e = .matched ↔ confirmed check_d2e42380659c_10 e :=
  matched_iff check_d2e42380659c_10 e
example : tests check_d2e42380659c_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第三十八条（节选）　监理单位未向工程质量监督机构报告的，由工程质量监督机构责令限期改正，
明示承办与办理环节
-/
def check_751d72f078e2_38 : Rule :=
  ⟨"监理单位未向工程质量监督机构报告的，", false, .agency, "工程质量监督机构", .order, "责令限期改正"⟩
theorem rule_751d72f078e2_38 (e : Evidence) :
    review check_751d72f078e2_38 e = .matched ↔ confirmed check_751d72f078e2_38 e :=
  matched_iff check_751d72f078e2_38 e
example : tests check_751d72f078e2_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第三十九条（节选）　建设工程质量检测单位违反本条例第二十条第一款规定的，由工程质量监督机构责令限期改正；
明示承办与办理环节
-/
def check_751d72f078e2_39 : Rule :=
  ⟨"建设工程质量检测单位违反本条例第二十条第一款规定的，", false, .agency, "工程质量监督机构", .order, "责令限期改正"⟩
theorem rule_751d72f078e2_39 (e : Evidence) :
    review check_751d72f078e2_39 e = .matched ↔ confirmed check_751d72f078e2_39 e :=
  matched_iff check_751d72f078e2_39 e
example : tests check_751d72f078e2_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第三十六条（节选）　公用企业事业单位违反本条例规定，损害投资者合法权益的，由有关主管部门依法处理。
明示承办与办理环节
-/
def check_bd7007b3b854_36 : Rule :=
  ⟨"公用企业事业单位违反本条例规定，损害投资者合法权益的，", false, .department, "有关主管部门", .response, "依法处理"⟩
theorem rule_bd7007b3b854_36 (e : Evidence) :
    review check_bd7007b3b854_36 e = .matched ↔ confirmed check_bd7007b3b854_36 e :=
  matched_iff check_bd7007b3b854_36 e
example : tests check_bd7007b3b854_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第二十八条（节选）　县级以上人民政府机关事务主管部门按照事权财权相统一的原则，对办公用房配置和维修、节能或者集中办公区服务保障等事项统一管理的，所需经费由机关事务主管部门编制年度支出计划和预算安排建议。
明示承办与办理环节
-/
def check_cfbe950072cf_28 : Rule :=
  ⟨"县级以上人民政府机关事务主管部门按照事权财权相统一的原则，对办公用房配置和维修、节能或者集中办公区服务保障等事项统一管理的，所需经费", false, .department, "机关事务主管部门", .drafting, "编制年度支出计划和预算安排建议"⟩
theorem rule_cfbe950072cf_28 (e : Evidence) :
    review check_cfbe950072cf_28 e = .matched ↔ confirmed check_cfbe950072cf_28 e :=
  matched_iff check_cfbe950072cf_28 e
example : tests check_cfbe950072cf_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第三十三条（节选）　违反本条例规定的责任人员，需要给予行政处分的，由水行政主管部门提出处理建议，
明示承办与办理环节
-/
def check_8db6c6f9919e_33 : Rule :=
  ⟨"违反本条例规定的责任人员，需要给予行政处分的，", false, .department, "水行政主管部门", .drafting, "提出处理建议"⟩
theorem rule_8db6c6f9919e_33 (e : Evidence) :
    review check_8db6c6f9919e_33 e = .matched ↔ confirmed check_8db6c6f9919e_33 e :=
  matched_iff check_8db6c6f9919e_33 e
example : tests check_8db6c6f9919e_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第五十一条（节选）　违反本条例规定，生产建设活动结束后，未及时回覆表土、植树种草、恢复植被或者复垦的，由县级以上水行政主管部门责令生产建设单位限期整改；
明示承办与办理环节
-/
def check_6a7349b3b443_51 : Rule :=
  ⟨"违反本条例规定，生产建设活动结束后，未及时回覆表土、植树种草、恢复植被或者复垦的，", false, .department, "县级以上水行政主管部门", .order, "责令生产建设单位限期整改"⟩
theorem rule_6a7349b3b443_51 (e : Evidence) :
    review check_6a7349b3b443_51 e = .matched ↔ confirmed check_6a7349b3b443_51 e :=
  matched_iff check_6a7349b3b443_51 e
example : tests check_6a7349b3b443_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第三十一条（节选）　违反本条例第二十六条至第三十条规定的各项行政处罚，由爱国卫生运动委员会办公室执行。
明示承办与办理环节
-/
def check_7ef417de5629_31 : Rule :=
  ⟨"违反本条例第二十六条至第三十条规定的各项行政处罚，", false, .office, "爱国卫生运动委员会办公室", .operation, "执行"⟩
theorem rule_7ef417de5629_31 (e : Evidence) :
    review check_7ef417de5629_31 e = .matched ↔ confirmed check_7ef417de5629_31 e :=
  matched_iff check_7ef417de5629_31 e
example : tests check_7ef417de5629_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第六十二条（节选）　人民调解组织、行业调解组织、行政机关调解组织化解纠纷，向当事人收取费用或者以其他名义收取报酬的，由主管部门责令退还，
明示承办与办理环节
-/
def check_982cf178c284_62 : Rule :=
  ⟨"人民调解组织、行业调解组织、行政机关调解组织化解纠纷，向当事人收取费用或者以其他名义收取报酬的，", false, .department, "主管部门", .order, "责令退还"⟩
theorem rule_982cf178c284_62 (e : Evidence) :
    review check_982cf178c284_62 e = .matched ↔ confirmed check_982cf178c284_62 e :=
  matched_iff check_982cf178c284_62 e
example : tests check_982cf178c284_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第七十二条（节选）　违反本条例规定，逾期未开通公共汽（电）车线路的，由市道路运输管理机构责令公共汽（电）车客运经营者在三十日内开通；
明示承办与办理环节
-/
def check_12453068b92d_72 : Rule :=
  ⟨"违反本条例规定，逾期未开通公共汽（电）车线路的，", false, .agency, "市道路运输管理机构", .order, "责令公共汽（电）车客运经营者在三十日内开通"⟩
theorem rule_12453068b92d_72 (e : Evidence) :
    review check_12453068b92d_72 e = .matched ↔ confirmed check_12453068b92d_72 e :=
  matched_iff check_12453068b92d_72 e
example : tests check_12453068b92d_72 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第五条（节选）　本条例由县级以上地方人民政府人力资源和社会保障行政部门组织实施。
明示承办与办理环节
-/
def check_13379cd1c1cf_5 : Rule :=
  ⟨"本条例", false, .department, "县级以上地方人民政府人力资源和社会保障行政部门", .operation, "组织实施"⟩
theorem rule_13379cd1c1cf_5 (e : Evidence) :
    review check_13379cd1c1cf_5 e = .matched ↔ confirmed check_13379cd1c1cf_5 e :=
  matched_iff check_13379cd1c1cf_5 e
example : tests check_13379cd1c1cf_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第一百二十七条（节选）　食品生产加工小作坊、食品小经营在一年内累计三次因违反本条例规定受到责令停产停业、吊销核准证以外处罚的，由市场监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_0060519ef94d_127 : Rule :=
  ⟨"食品生产加工小作坊、食品小经营在一年内累计三次因违反本条例规定受到责令停产停业、吊销核准证以外处罚的，", false, .department, "市场监督管理部门", .order, "责令停产停业"⟩
theorem rule_0060519ef94d_127 (e : Evidence) :
    review check_0060519ef94d_127 e = .matched ↔ confirmed check_0060519ef94d_127 e :=
  matched_iff check_0060519ef94d_127 e
example : tests check_0060519ef94d_127 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
