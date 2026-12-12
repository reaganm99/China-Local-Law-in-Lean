import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第二十五条（节选）　三清山风景名胜区内的村（居）民建房，应当按照统一规划进行建设，
遵照依据核对
-/
def check_ecad950d4b36_25 : Rule := ⟨"三清山风景名胜区内的村（居）民建房，", .source, "按照", "统一规划", "进行建设"⟩
theorem rule_ecad950d4b36_25 (e : Evidence) :
    review check_ecad950d4b36_25 e = .met ↔ fulfilled check_ecad950d4b36_25 e :=
  met_iff check_ecad950d4b36_25 e
example : tests check_ecad950d4b36_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第二十六条（节选）　三清山管委会应当根据三清山风景名胜区《总体规划》和《详细规划》，合理利用风景名胜资源，
遵照依据核对
-/
def check_ecad950d4b36_26 : Rule := ⟨"三清山管委会", .source, "根据", "三清山风景名胜区《总体规划》和《详细规划》", "合理利用风景名胜资源"⟩
theorem rule_ecad950d4b36_26 (e : Evidence) :
    review check_ecad950d4b36_26 e = .met ↔ fulfilled check_ecad950d4b36_26 e :=
  met_iff check_ecad950d4b36_26 e
example : tests check_ecad950d4b36_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第九条（节选）　设区的市和县级人民政府应当按照国家和本省有关规定，对本地区发明创造、促进专利产业化成绩显著的单位和个人给予奖励。
遵照依据核对
-/
def check_a0df11f840b3_9 : Rule := ⟨"设区的市和县级人民政府", .source, "按照", "国家和本省有关规定", "对本地区发明创造、促进专利产业化成绩显著的单位和个人给予奖励"⟩
theorem rule_a0df11f840b3_9 (e : Evidence) :
    review check_a0df11f840b3_9 e = .met ↔ fulfilled check_a0df11f840b3_9 e :=
  met_iff check_a0df11f840b3_9 e
example : tests check_a0df11f840b3_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第十三条（节选）　县级以上人民政府及其教育主管部门和学校应当采取措施，保证进城务工人员子女在入学、升学、编班、学籍管理、奖励、考核评价等方面，
明示途径核对
-/
def check_2df52d3c7884_13 : Rule := ⟨"县级以上人民政府及其教育主管部门和学校", .means, "采取", "措施", "保证进城务工人员子女在入学、升学、编班、学籍管理、奖励、考核评价等方面"⟩
theorem rule_2df52d3c7884_13 (e : Evidence) :
    review check_2df52d3c7884_13 e = .met ↔ fulfilled check_2df52d3c7884_13 e :=
  met_iff check_2df52d3c7884_13 e
example : tests check_2df52d3c7884_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第三十三条（节选）　招聘教师应当按照国家有关规定和公开、平等、竞争的原则，择优招聘，
遵照依据核对
-/
def check_2df52d3c7884_33 : Rule := ⟨"招聘教师", .source, "按照", "国家有关规定和公开、平等、竞争的原则", "择优招聘"⟩
theorem rule_2df52d3c7884_33 (e : Evidence) :
    review check_2df52d3c7884_33 e = .met ↔ fulfilled check_2df52d3c7884_33 e :=
  met_iff check_2df52d3c7884_33 e
example : tests check_2df52d3c7884_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第四条（节选）　职工实际工资水平应当与企业劳动生产率、经济效益和当地经济社会发展水平相适应。
适应关系核对
-/
def check_835ef11d152a_4 : Rule := ⟨"职工实际工资水平", .relation, "与", "企业劳动生产率、经济效益和当地经济社会发展水平", "相适应"⟩
theorem rule_835ef11d152a_4 (e : Evidence) :
    review check_835ef11d152a_4 e = .met ↔ fulfilled check_835ef11d152a_4 e :=
  met_iff check_835ef11d152a_4 e
example : tests check_835ef11d152a_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第十八条（节选）　行政机关对企业实施执法监督检查，应当依照法律、法规、规章的规定进行。
遵照依据核对
-/
def check_0b1dfaaef8bd_18 : Rule := ⟨"行政机关对企业实施执法监督检查，", .source, "依照", "法律、法规、规章的规定", "进行"⟩
theorem rule_0b1dfaaef8bd_18 (e : Evidence) :
    review check_0b1dfaaef8bd_18 e = .met ↔ fulfilled check_0b1dfaaef8bd_18 e :=
  met_iff check_0b1dfaaef8bd_18 e
example : tests check_0b1dfaaef8bd_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第十二条（节选）　行政机关向企业颁发行政许可证件，应当依照法律、法规和规章的规定办理，
遵照依据核对
-/
def check_9c6fca3bdf23_12 : Rule := ⟨"行政机关向企业颁发行政许可证件，", .source, "依照", "法律、法规和规章的规定", "办理"⟩
theorem rule_9c6fca3bdf23_12 (e : Evidence) :
    review check_9c6fca3bdf23_12 e = .met ↔ fulfilled check_9c6fca3bdf23_12 e :=
  met_iff check_9c6fca3bdf23_12 e
example : tests check_9c6fca3bdf23_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第十七条（节选）　传统村落保护发展规划的编制，应当与土地利用总体规划、城乡规划相衔接，
衔接关系核对
-/
def check_ec49ceb88006_17 : Rule := ⟨"传统村落保护发展规划的编制，", .relation, "与", "土地利用总体规划、城乡规划", "相衔接"⟩
theorem rule_ec49ceb88006_17 (e : Evidence) :
    review check_ec49ceb88006_17 e = .met ↔ fulfilled check_ec49ceb88006_17 e :=
  met_iff check_ec49ceb88006_17 e
example : tests check_ec49ceb88006_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第三十五条（节选）　传统建筑的保护性利用应当与其历史价值、内部结构相适应，
适应关系核对
-/
def check_ec49ceb88006_35 : Rule := ⟨"传统建筑的保护性利用", .relation, "与", "其历史价值、内部结构", "相适应"⟩
theorem rule_ec49ceb88006_35 (e : Evidence) :
    review check_ec49ceb88006_35 e = .met ↔ fulfilled check_ec49ceb88006_35 e :=
  met_iff check_ec49ceb88006_35 e
example : tests check_ec49ceb88006_35 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第三条（节选）　本省各级检察机关、行政监察机关和对被举报单位、被举报人以及举报内容有管辖权的机关或组织（以下简称受理举报机关），应当按照各自职责，互相配合，
遵照依据核对
-/
def check_a748fcf009d4_3 : Rule := ⟨"本省各级检察机关、行政监察机关和对被举报单位、被举报人以及举报内容有管辖权的机关或组织（以下简称受理举报机关），", .source, "按照", "各自职责", "互相配合"⟩
theorem rule_a748fcf009d4_3 (e : Evidence) :
    review check_a748fcf009d4_3 e = .met ↔ fulfilled check_a748fcf009d4_3 e :=
  met_iff check_a748fcf009d4_3 e
example : tests check_a748fcf009d4_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第十四条（节选）　保护性矿种的选冶矿生产计划应当与采矿生产计划相衔接，
衔接关系核对
-/
def check_8c0f1066c9fe_14 : Rule := ⟨"保护性矿种的选冶矿生产计划", .relation, "与", "采矿生产计划", "相衔接"⟩
theorem rule_8c0f1066c9fe_14 (e : Evidence) :
    review check_8c0f1066c9fe_14 e = .met ↔ fulfilled check_8c0f1066c9fe_14 e :=
  met_iff check_8c0f1066c9fe_14 e
example : tests check_8c0f1066c9fe_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第四十二条（节选）　确需封闭一条以上车道时，应当采取安全管理措施，避免发生阻塞，
明示途径核对
-/
def check_831da815302e_42 : Rule := ⟨"确需封闭一条以上车道时，", .means, "采取", "安全管理措施", "避免发生阻塞"⟩
theorem rule_831da815302e_42 (e : Evidence) :
    review check_831da815302e_42 e = .met ↔ fulfilled check_831da815302e_42 e :=
  met_iff check_831da815302e_42 e
example : tests check_831da815302e_42 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第五十七条（节选）　村道建设标准应当根据当地实际需要和经济条件确定，
遵照依据核对
-/
def check_831da815302e_57 : Rule := ⟨"村道建设标准", .source, "根据", "当地实际需要和经济条件", "确定"⟩
theorem rule_831da815302e_57 (e : Evidence) :
    review check_831da815302e_57 e = .met ↔ fulfilled check_831da815302e_57 e :=
  met_iff check_831da815302e_57 e
example : tests check_831da815302e_57 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第三十二条（节选）　交通运输主管部门在审查超限运输申请时，应当根据实际情况，对需经路线进行勘测，
遵照依据核对
-/
def check_ce5dd1c93fb7_32 : Rule := ⟨"交通运输主管部门在审查超限运输申请时，", .source, "根据", "实际情况", "对需经路线进行勘测"⟩
theorem rule_ce5dd1c93fb7_32 (e : Evidence) :
    review check_ce5dd1c93fb7_32 e = .met ↔ fulfilled check_ce5dd1c93fb7_32 e :=
  met_iff check_ce5dd1c93fb7_32 e
example : tests check_ce5dd1c93fb7_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第三十五条（节选）　拖拉机和联合收割机驾驶培训机构、驾驶培训班应当按照国家有关规定，对学员进行道路交通和农机安全法律、法规、驾驶技能的培训，
遵照依据核对
-/
def check_da1a1e9ed21e_35 : Rule := ⟨"拖拉机和联合收割机驾驶培训机构、驾驶培训班", .source, "按照", "国家有关规定", "对学员进行道路交通和农机安全法律、法规、驾驶技能的培训"⟩
theorem rule_da1a1e9ed21e_35 (e : Evidence) :
    review check_da1a1e9ed21e_35 e = .met ↔ fulfilled check_da1a1e9ed21e_35 e :=
  met_iff check_da1a1e9ed21e_35 e
example : tests check_da1a1e9ed21e_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第十一条（节选）　对安全利用类农用地中的耕地集中区域，县级以上人民政府农业主管部门、环境保护主管部门应当结合当地主要作物品种和种植习惯，制定实施受污染耕地安全利用方案，
结合情形核对
-/
def check_9daca2d18a89_11 : Rule := ⟨"对安全利用类农用地中的耕地集中区域，县级以上人民政府农业主管部门、环境保护主管部门", .circumstance, "结合", "当地主要作物品种和种植习惯", "制定实施受污染耕地安全利用方案"⟩
theorem rule_9daca2d18a89_11 (e : Evidence) :
    review check_9daca2d18a89_11 e = .met ↔ fulfilled check_9daca2d18a89_11 e :=
  met_iff check_9daca2d18a89_11 e
example : tests check_9daca2d18a89_11 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第二十四条（节选）　受委托方应当按照委托协议确定的品种和数量从事生产、代销活动，
遵照依据核对
-/
def check_71ae564d8fc3_24 : Rule := ⟨"受委托方", .source, "按照", "委托协议", "确定的品种和数量从事生产、代销活动"⟩
theorem rule_71ae564d8fc3_24 (e : Evidence) :
    review check_71ae564d8fc3_24 e = .met ↔ fulfilled check_71ae564d8fc3_24 e :=
  met_iff check_71ae564d8fc3_24 e
example : tests check_71ae564d8fc3_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第十五条（节选）　在全民国防教育日活动中，各级国防教育工作机构应当采取报告会、知识竞赛、文艺演出、参观国防教育基地等多种形式，集中开展国防教育。
明示途径核对
-/
def check_6946faa686b2_15 : Rule := ⟨"在全民国防教育日活动中，各级国防教育工作机构", .means, "采取", "报告会、知识竞赛、文艺演出、参观国防教育基地等多种形式", "集中开展国防教育"⟩
theorem rule_6946faa686b2_15 (e : Evidence) :
    review check_6946faa686b2_15 e = .met ↔ fulfilled check_6946faa686b2_15 e :=
  met_iff check_6946faa686b2_15 e
example : tests check_6946faa686b2_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第十七条（节选）　受让方应当按出让合同规定，将土地出让价款全额缴入财政部门的土地出让金财政专户。
遵照依据核对
-/
def check_0a05f7f7fd9a_17 : Rule := ⟨"受让方", .source, "按", "出让合同规定", "将土地出让价款全额缴入财政部门的土地出让金财政专户"⟩
theorem rule_0a05f7f7fd9a_17 (e : Evidence) :
    review check_0a05f7f7fd9a_17 e = .met ↔ fulfilled check_0a05f7f7fd9a_17 e :=
  met_iff check_0a05f7f7fd9a_17 e
example : tests check_0a05f7f7fd9a_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第二十四条（节选）　实施城镇老旧街区改造，应当根据实际需要和街区特点完善配套设施，
遵照依据核对
-/
def check_17ff11528cde_24 : Rule := ⟨"实施城镇老旧街区改造，", .source, "根据", "实际需要和街区特点", "完善配套设施"⟩
theorem rule_17ff11528cde_24 (e : Evidence) :
    review check_17ff11528cde_24 e = .met ↔ fulfilled check_17ff11528cde_24 e :=
  met_iff check_17ff11528cde_24 e
example : tests check_17ff11528cde_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第二十六条（节选）　实施城中村改造，应当采取拆除新建、整治提升、拆整结合等方式，做好征求村民意见、产业搬迁、人员安置、历史文化保护等工作。
明示途径核对
-/
def check_17ff11528cde_26 : Rule := ⟨"实施城中村改造，", .means, "采取", "拆除新建、整治提升、拆整结合等方式", "做好征求村民意见、产业搬迁、人员安置、历史文化保护等工作"⟩
theorem rule_17ff11528cde_26 (e : Evidence) :
    review check_17ff11528cde_26 e = .met ↔ fulfilled check_17ff11528cde_26 e :=
  met_iff check_17ff11528cde_26 e
example : tests check_17ff11528cde_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第二十一条（节选）　从事房屋建筑、市政基础设施施工、水利工程施工、道路建设、建（构）筑物拆除、物料运输和堆放、园林绿化等可能产生扬尘污染活动的建设单位和施工单位，应当采取措施，防止产生扬尘污染。
明示途径核对
-/
def check_22c0a992b1de_21 : Rule := ⟨"从事房屋建筑、市政基础设施施工、水利工程施工、道路建设、建（构）筑物拆除、物料运输和堆放、园林绿化等可能产生扬尘污染活动的建设单位和施工单位，", .means, "采取", "措施", "防止产生扬尘污染"⟩
theorem rule_22c0a992b1de_21 (e : Evidence) :
    review check_22c0a992b1de_21 e = .met ↔ fulfilled check_22c0a992b1de_21 e :=
  met_iff check_22c0a992b1de_21 e
example : tests check_22c0a992b1de_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第二十六条（节选）　各级人民政府和有关部门、学校应当采取有效措施，解决适龄女性未成年人就学存在的实际困难，
明示途径核对
-/
def check_59500a935225_26 : Rule := ⟨"各级人民政府和有关部门、学校", .means, "采取", "有效措施", "解决适龄女性未成年人就学存在的实际困难"⟩
theorem rule_59500a935225_26 (e : Evidence) :
    review check_59500a935225_26 e = .met ↔ fulfilled check_59500a935225_26 e :=
  met_iff check_59500a935225_26 e
example : tests check_59500a935225_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第二十条（节选）　医疗、保健机构提供保健服务应当按照本办法的规定，对保健保偿对象进行定期检查、访视和监护、监测，
遵照依据核对
-/
def check_930992925cd6_20 : Rule := ⟨"医疗、保健机构提供保健服务", .source, "按照", "本办法的规定", "对保健保偿对象进行定期检查、访视和监护、监测"⟩
theorem rule_930992925cd6_20 (e : Evidence) :
    review check_930992925cd6_20 e = .met ↔ fulfilled check_930992925cd6_20 e :=
  met_iff check_930992925cd6_20 e
example : tests check_930992925cd6_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第九条（节选）　县级以上红十字会应当依照《红十字会法》和本办法以及红十字会章程履行职责，
遵照依据核对
-/
def check_161d08e058a3_9 : Rule := ⟨"县级以上红十字会", .source, "依照", "《红十字会法》和本办法以及红十字会章程", "履行职责"⟩
theorem rule_161d08e058a3_9 (e : Evidence) :
    review check_161d08e058a3_9 e = .met ↔ fulfilled check_161d08e058a3_9 e :=
  met_iff check_161d08e058a3_9 e
example : tests check_161d08e058a3_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第三十六条（节选）　县级以上人民政府和有关部门应当依照国家法律有关规定，对养老机构的建设和运营以及企业事业单位、社会组织和个人向公益性养老机构的捐赠，
遵照依据核对
-/
def check_a0a3e8b3a550_36 : Rule := ⟨"县级以上人民政府和有关部门", .source, "依照", "国家法律有关规定", "对养老机构的建设和运营以及企业事业单位、社会组织和个人向公益性养老机构的捐赠"⟩
theorem rule_a0a3e8b3a550_36 (e : Evidence) :
    review check_a0a3e8b3a550_36 e = .met ↔ fulfilled check_a0a3e8b3a550_36 e :=
  met_iff check_a0a3e8b3a550_36 e
example : tests check_a0a3e8b3a550_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第十四条（节选）　城市河道岸线的利用和建设应当按照防洪规划的要求，保持行洪畅通。
遵照依据核对
-/
def check_b5d1a5ca8b9e_14 : Rule := ⟨"城市河道岸线的利用和建设", .source, "按照", "防洪规划的要求", "保持行洪畅通"⟩
theorem rule_b5d1a5ca8b9e_14 (e : Evidence) :
    review check_b5d1a5ca8b9e_14 e = .met ↔ fulfilled check_b5d1a5ca8b9e_14 e :=
  met_iff check_b5d1a5ca8b9e_14 e
example : tests check_b5d1a5ca8b9e_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第二十五条（节选）　风景区内的宗教活动场所的管理应当依照国家和本省有关宗教的法律法规的规定执行。
遵照依据核对
-/
def check_7ccb75805a56_25 : Rule := ⟨"风景区内的宗教活动场所的管理", .source, "依照", "国家和本省有关宗教的法律法规的规定", "执行"⟩
theorem rule_7ccb75805a56_25 (e : Evidence) :
    review check_7ccb75805a56_25 e = .met ↔ fulfilled check_7ccb75805a56_25 e :=
  met_iff check_7ccb75805a56_25 e
example : tests check_7ccb75805a56_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第二十九条（节选）　建设单位应当根据承发包合同约定，对建筑工程的现场安全管理承担相应责任。
遵照依据核对
-/
def check_8d837087e819_29 : Rule := ⟨"建设单位", .source, "根据", "承发包合同约定", "对建筑工程的现场安全管理承担相应责任"⟩
theorem rule_8d837087e819_29 (e : Evidence) :
    review check_8d837087e819_29 e = .met ↔ fulfilled check_8d837087e819_29 e :=
  met_iff check_8d837087e819_29 e
example : tests check_8d837087e819_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第三十五条（节选）　招标投标的建筑工程，合同约定的主要条款应当与招标文件以及投标时承诺的条件相一致。
一致关系核对
-/
def check_8d837087e819_35 : Rule := ⟨"招标投标的建筑工程，合同约定的主要条款", .relation, "与", "招标文件以及投标时承诺的条件", "相一致"⟩
theorem rule_8d837087e819_35 (e : Evidence) :
    review check_8d837087e819_35 e = .met ↔ fulfilled check_8d837087e819_35 e :=
  met_iff check_8d837087e819_35 e
example : tests check_8d837087e819_35 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第六条（节选）　开发区发展规划应当与国民经济和社会发展规划、国土空间规划、水资源开发利用相关规划和生态环境保护规划相衔接。
衔接关系核对
-/
def check_6acfc96cd556_6 : Rule := ⟨"开发区发展规划", .relation, "与", "国民经济和社会发展规划、国土空间规划、水资源开发利用相关规划和生态环境保护规划", "相衔接"⟩
theorem rule_6acfc96cd556_6 (e : Evidence) :
    review check_6acfc96cd556_6 e = .met ↔ fulfilled check_6acfc96cd556_6 e :=
  met_iff check_6acfc96cd556_6 e
example : tests check_6acfc96cd556_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第二十四条（节选）　征收依法取得的集体经营性建设用地，应当按照同地同权的要求，参照宗地地价评估的价格确定补偿标准。
遵照依据核对
-/
def check_d6a105acbdd2_24 : Rule := ⟨"征收依法取得的集体经营性建设用地，", .source, "按照", "同地同权的要求", "参照宗地地价评估的价格确定补偿标准"⟩
theorem rule_d6a105acbdd2_24 (e : Evidence) :
    review check_d6a105acbdd2_24 e = .met ↔ fulfilled check_d6a105acbdd2_24 e :=
  met_iff check_d6a105acbdd2_24 e
example : tests check_d6a105acbdd2_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第十条（节选）　审批机关应当通过召开座谈会、听证会、书面征求意见、向社会公开征求意见等形式，听取相关部门、单位和社会公众的意见和建议。
明示途径核对
-/
def check_1034aad14dff_10 : Rule := ⟨"审批机关", .means, "通过", "召开座谈会、听证会、书面征求意见、向社会公开征求意见等形式", "听取相关部门、单位和社会公众的意见和建议"⟩
theorem rule_1034aad14dff_10 (e : Evidence) :
    review check_1034aad14dff_10 e = .met ↔ fulfilled check_1034aad14dff_10 e :=
  met_iff check_1034aad14dff_10 e
example : tests check_1034aad14dff_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第三十三条（节选）　交通运输、民航、铁路、广播电视等系统（行业）依法设置、使用的无线电台（站）受到有害干扰，应当按照先自查后投诉的原则，先行开展监测和自查，
遵照依据核对
-/
def check_7afb6123e475_33 : Rule := ⟨"交通运输、民航、铁路、广播电视等系统（行业）依法设置、使用的无线电台（站）受到有害干扰，", .source, "按照", "先自查后投诉的原则", "先行开展监测和自查"⟩
theorem rule_7afb6123e475_33 (e : Evidence) :
    review check_7afb6123e475_33 e = .met ↔ fulfilled check_7afb6123e475_33 e :=
  met_iff check_7afb6123e475_33 e
example : tests check_7afb6123e475_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第二十一条（节选）　省、设区的市人民政府有关部门对其提出立项申请并组织起草的地方标准，应当采取配套措施，推进地方标准的实施。
明示途径核对
-/
def check_21da0d8f9015_21 : Rule := ⟨"省、设区的市人民政府有关部门对其提出立项申请并组织起草的地方标准，", .means, "采取", "配套措施", "推进地方标准的实施"⟩
theorem rule_21da0d8f9015_21 (e : Evidence) :
    review check_21da0d8f9015_21 e = .met ↔ fulfilled check_21da0d8f9015_21 e :=
  met_iff check_21da0d8f9015_21 e
example : tests check_21da0d8f9015_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第三十八条（节选）　在国有森林资源为主体建立的森林公园内开发经营性项目，应当采取招投标等方式确定经营者，
明示途径核对
-/
def check_afc61c98027f_38 : Rule := ⟨"在国有森林资源为主体建立的森林公园内开发经营性项目，", .means, "采取", "招投标等方式", "确定经营者"⟩
theorem rule_afc61c98027f_38 (e : Evidence) :
    review check_afc61c98027f_38 e = .met ↔ fulfilled check_afc61c98027f_38 e :=
  met_iff check_afc61c98027f_38 e
example : tests check_afc61c98027f_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第二十二条（节选）　受让人应当按照经批准的用途，对转让的森林资源进行开发利用和管护。
遵照依据核对
-/
def check_9b197cccc512_22 : Rule := ⟨"受让人", .source, "按照", "经批准的用途", "对转让的森林资源进行开发利用和管护"⟩
theorem rule_9b197cccc512_22 (e : Evidence) :
    review check_9b197cccc512_22 e = .met ↔ fulfilled check_9b197cccc512_22 e :=
  met_iff check_9b197cccc512_22 e
example : tests check_9b197cccc512_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第十三条（节选）　春节、清明、冬至等森林火灾易发期，各级人民政府、村（居）民委员会和有关单位应当采取有效措施，加强森林防火宣传。
明示途径核对
-/
def check_06fceebdb4c2_13 : Rule := ⟨"春节、清明、冬至等森林火灾易发期，各级人民政府、村（居）民委员会和有关单位", .means, "采取", "有效措施", "加强森林防火宣传"⟩
theorem rule_06fceebdb4c2_13 (e : Evidence) :
    review check_06fceebdb4c2_13 e = .met ↔ fulfilled check_06fceebdb4c2_13 e :=
  met_iff check_06fceebdb4c2_13 e
example : tests check_06fceebdb4c2_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第六条（节选）　武夷山国家公园所在地县级以上人民政府应当按照财政事权和支出责任，加大对武夷山国家公园保护、建设、管理以及绿色产业发展、原住居民生产生活环境改善的财政投入。
遵照依据核对
-/
def check_48e7f3ed55fa_6 : Rule := ⟨"武夷山国家公园所在地县级以上人民政府", .source, "按照", "财政事权和支出责任", "加大对武夷山国家公园保护、建设、管理以及绿色产业发展、原住居民生产生活环境改善的财政投入"⟩
theorem rule_48e7f3ed55fa_6 (e : Evidence) :
    review check_48e7f3ed55fa_6 e = .met ↔ fulfilled check_48e7f3ed55fa_6 e :=
  met_iff check_48e7f3ed55fa_6 e
example : tests check_48e7f3ed55fa_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第十一条（节选）　编制城乡规划、土地利用总体规划和区域、流域建设开发利用规划，以及工业、农业、林业、水利、交通运输、旅游、通信、能源、生态环境保护和自然资源开发等专项规划，应当与气象灾害防御规划相衔接。
衔接关系核对
-/
def check_161f3c56700e_11 : Rule := ⟨"编制城乡规划、土地利用总体规划和区域、流域建设开发利用规划，以及工业、农业、林业、水利、交通运输、旅游、通信、能源、生态环境保护和自然资源开发等专项规划，", .relation, "与", "气象灾害防御规划", "相衔接"⟩
theorem rule_161f3c56700e_11 (e : Evidence) :
    review check_161f3c56700e_11 e = .met ↔ fulfilled check_161f3c56700e_11 e :=
  met_iff check_161f3c56700e_11 e
example : tests check_161f3c56700e_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第二十四条（节选）　县级以上人民政府水行政主管部门应当根据排污口管理权限，对本行政区域内的排污口进行普查登记。
遵照依据核对
-/
def check_a0bbe7789089_24 : Rule := ⟨"县级以上人民政府水行政主管部门", .source, "根据", "排污口管理权限", "对本行政区域内的排污口进行普查登记"⟩
theorem rule_a0bbe7789089_24 (e : Evidence) :
    review check_a0bbe7789089_24 e = .met ↔ fulfilled check_a0bbe7789089_24 e :=
  met_iff check_a0bbe7789089_24 e
example : tests check_a0bbe7789089_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第十一条（节选）　编制湿地保护规划，应当与土地利用总体规划、林地保护利用规划、水利和水土保持总体规划、城乡规划、环境保护规划、旅游发展规划和渔业发展规划等相衔接，
衔接关系核对
-/
def check_017f367cf7cb_11 : Rule := ⟨"编制湿地保护规划，", .relation, "与", "土地利用总体规划、林地保护利用规划、水利和水土保持总体规划、城乡规划、环境保护规划、旅游发展规划和渔业发展规划等", "相衔接"⟩
theorem rule_017f367cf7cb_11 (e : Evidence) :
    review check_017f367cf7cb_11 e = .met ↔ fulfilled check_017f367cf7cb_11 e :=
  met_iff check_017f367cf7cb_11 e
example : tests check_017f367cf7cb_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第三十条（节选）　住宅物业的建设单位应当通过招投标的方式选聘物业服务企业实施前期物业管理；
明示途径核对
-/
def check_6f620ce6e5e2_30 : Rule := ⟨"住宅物业的建设单位", .means, "通过", "招投标的方式", "选聘物业服务企业实施前期物业管理"⟩
theorem rule_6f620ce6e5e2_30 (e : Evidence) :
    review check_6f620ce6e5e2_30 e = .met ↔ fulfilled check_6f620ce6e5e2_30 e :=
  met_iff check_6f620ce6e5e2_30 e
example : tests check_6f620ce6e5e2_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第八条（节选）　省环保部门应当根据国家核定的总量控制指标，拟定削减和控制全省的主要污染物排放总量计划，
遵照依据核对
-/
def check_d9d8aef24565_8 : Rule := ⟨"省环保部门", .source, "根据", "国家核定的总量控制指标", "拟定削减和控制全省的主要污染物排放总量计划"⟩
theorem rule_d9d8aef24565_8 (e : Evidence) :
    review check_d9d8aef24565_8 e = .met ↔ fulfilled check_d9d8aef24565_8 e :=
  met_iff check_d9d8aef24565_8 e
example : tests check_d9d8aef24565_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第三十八条（节选）　经人民调解委员会调解达成的调解协议，具有法律约束力，当事人应当按照约定履行。
遵照依据核对
-/
def check_0c592052d1b8_38 : Rule := ⟨"经人民调解委员会调解达成的调解协议，具有法律约束力，当事人", .source, "按照", "约定", "履行"⟩
theorem rule_0c592052d1b8_38 (e : Evidence) :
    review check_0c592052d1b8_38 e = .met ↔ fulfilled check_0c592052d1b8_38 e :=
  met_iff check_0c592052d1b8_38 e
example : tests check_0c592052d1b8_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第八条（节选）　各级人民政府、有关部门和单位应当采取有效措施，加强重点人群科普工作，
明示途径核对
-/
def check_3e9b7ef3c1a1_8 : Rule := ⟨"各级人民政府、有关部门和单位", .means, "采取", "有效措施", "加强重点人群科普工作"⟩
theorem rule_3e9b7ef3c1a1_8 (e : Evidence) :
    review check_3e9b7ef3c1a1_8 e = .met ↔ fulfilled check_3e9b7ef3c1a1_8 e :=
  met_iff check_3e9b7ef3c1a1_8 e
example : tests check_3e9b7ef3c1a1_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第三十四条（节选）　各级人民政府、企业事业单位和社会组织应当采取措施，完善体现知识、技术等创新要素价值的收益分配机制，
明示途径核对
-/
def check_c0971a342a03_34 : Rule := ⟨"各级人民政府、企业事业单位和社会组织", .means, "采取", "措施", "完善体现知识、技术等创新要素价值的收益分配机制"⟩
theorem rule_c0971a342a03_34 (e : Evidence) :
    review check_c0971a342a03_34 e = .met ↔ fulfilled check_c0971a342a03_34 e :=
  met_iff check_c0971a342a03_34 e
example : tests check_c0971a342a03_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第五十九条（节选）　县级以上人民政府和相关行业主管部门应当采取各种措施加强科研诚信建设，
明示途径核对
-/
def check_c0971a342a03_59 : Rule := ⟨"县级以上人民政府和相关行业主管部门", .means, "采取", "各种措施", "加强科研诚信建设"⟩
theorem rule_c0971a342a03_59 (e : Evidence) :
    review check_c0971a342a03_59 e = .met ↔ fulfilled check_c0971a342a03_59 e :=
  met_iff check_c0971a342a03_59 e
example : tests check_c0971a342a03_59 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第二十七条（节选）　依法负有税费扣缴义务的商业性的演出、赛事、会展、拍卖、经贸交流等活动的单位，应当按照有关规定将合同和收入分配方案报送活动举办地的主管税务机关，
遵照依据核对
-/
def check_10edd4804f41_27 : Rule := ⟨"依法负有税费扣缴义务的商业性的演出、赛事、会展、拍卖、经贸交流等活动的单位，", .source, "按照", "有关规定将合同和收入分配方案", "报送活动举办地的主管税务机关"⟩
theorem rule_10edd4804f41_27 (e : Evidence) :
    review check_10edd4804f41_27 e = .met ↔ fulfilled check_10edd4804f41_27 e :=
  met_iff check_10edd4804f41_27 e
example : tests check_10edd4804f41_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第十八条（节选）　省人民代表大会常务委员会年度立法计划应当与立法规划相衔接。
衔接关系核对
-/
def check_797d3d25c0f4_18 : Rule := ⟨"省人民代表大会常务委员会年度立法计划", .relation, "与", "立法规划", "相衔接"⟩
theorem rule_797d3d25c0f4_18 (e : Evidence) :
    review check_797d3d25c0f4_18 e = .met ↔ fulfilled check_797d3d25c0f4_18 e :=
  met_iff check_797d3d25c0f4_18 e
example : tests check_797d3d25c0f4_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第二十八条（节选）　企业、事业单位以及其他组织应当根据本单位实际制定职工代表大会实施细则，
遵照依据核对
-/
def check_e4717c4274ad_28 : Rule := ⟨"企业、事业单位以及其他组织", .source, "根据", "本单位实际", "制定职工代表大会实施细则"⟩
theorem rule_e4717c4274ad_28 (e : Evidence) :
    review check_e4717c4274ad_28 e = .met ↔ fulfilled check_e4717c4274ad_28 e :=
  met_iff check_e4717c4274ad_28 e
example : tests check_e4717c4274ad_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第四条（节选）　资源综合利用应当与节约资源、治理污染、保护环境、调整经济结构、发展经济相结合，
结合关系核对
-/
def check_2df9c29578e6_4 : Rule := ⟨"资源综合利用", .relation, "与", "节约资源、治理污染、保护环境、调整经济结构、发展经济", "相结合"⟩
theorem rule_2df9c29578e6_4 (e : Evidence) :
    review check_2df9c29578e6_4 e = .met ↔ fulfilled check_2df9c29578e6_4 e :=
  met_iff check_2df9c29578e6_4 e
example : tests check_2df9c29578e6_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第二十六条（节选）　出租汽车客运经营、车辆经营和驾驶员从业的许可条件和程序，应当按照国家有关规定执行。
遵照依据核对
-/
def check_27675f8628bd_26 : Rule := ⟨"出租汽车客运经营、车辆经营和驾驶员从业的许可条件和程序，", .source, "按照", "国家有关规定", "执行"⟩
theorem rule_27675f8628bd_26 (e : Evidence) :
    review check_27675f8628bd_26 e = .met ↔ fulfilled check_27675f8628bd_26 e :=
  met_iff check_27675f8628bd_26 e
example : tests check_27675f8628bd_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第十二条（节选）　颁发采矿许可证的有效期应当与重点项目建设时间相一致，
一致关系核对
-/
def check_def7f30fb3e0_12 : Rule := ⟨"颁发采矿许可证的有效期", .relation, "与", "重点项目建设时间", "相一致"⟩
theorem rule_def7f30fb3e0_12 (e : Evidence) :
    review check_def7f30fb3e0_12 e = .met ↔ fulfilled check_def7f30fb3e0_12 e :=
  met_iff check_def7f30fb3e0_12 e
example : tests check_def7f30fb3e0_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第十条（节选）　船舶污染物接收设施应当与城乡污染物公共转运、处置设施相衔接。
衔接关系核对
-/
def check_9105903affcf_10 : Rule := ⟨"船舶污染物接收设施", .relation, "与", "城乡污染物公共转运、处置设施", "相衔接"⟩
theorem rule_9105903affcf_10 (e : Evidence) :
    review check_9105903affcf_10 e = .met ↔ fulfilled check_9105903affcf_10 e :=
  met_iff check_9105903affcf_10 e
example : tests check_9105903affcf_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第二十三条（节选）　对学校、医院等人员密集场所的建设工程，应当按照国家有关规定，高于当地房屋建筑的抗震设防要求进行抗震设防。
遵照依据核对
-/
def check_ee0c0e3e8790_23 : Rule := ⟨"对学校、医院等人员密集场所的建设工程，", .source, "按照", "国家有关规定", "高于当地房屋建筑的抗震设防要求进行抗震设防"⟩
theorem rule_ee0c0e3e8790_23 (e : Evidence) :
    review check_ee0c0e3e8790_23 e = .met ↔ fulfilled check_ee0c0e3e8790_23 e :=
  met_iff check_ee0c0e3e8790_23 e
example : tests check_ee0c0e3e8790_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第二十七条（节选）　从事地震安全性评价工作的单位，必须按照国务院《地震安全性评价管理条例》的有关规定，有与从事地震安全性评价相适应的地震学、地震地质学、工程地震学方面的专业技术人员和从事地震安全性评价的技术条件。
遵照依据核对
-/
def check_ee0c0e3e8790_27 : Rule := ⟨"从事地震安全性评价工作的单位，", .source, "按照", "国务院《地震安全性评价管理条例》的有关规定", "有与从事地震安全性评价相适应的地震学、地震地质学、工程地震学方面的专业技术人员和从事地震安全性评价的技术条件"⟩
theorem rule_ee0c0e3e8790_27 (e : Evidence) :
    review check_ee0c0e3e8790_27 e = .met ↔ fulfilled check_ee0c0e3e8790_27 e :=
  met_iff check_ee0c0e3e8790_27 e
example : tests check_ee0c0e3e8790_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第三十四条（节选）　非物质文化遗产学术研究机构、保护机构和文化馆、图书馆、博物馆、纪念馆、科技馆等公共文化机构，以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，应当根据各自业务范围，开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的传播活动。
遵照依据核对
-/
def check_116bace29055_34 : Rule := ⟨"非物质文化遗产学术研究机构、保护机构和文化馆、图书馆、博物馆、纪念馆、科技馆等公共文化机构，以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，", .source, "根据", "各自业务范围", "开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的传播活动"⟩
theorem rule_116bace29055_34 (e : Evidence) :
    review check_116bace29055_34 e = .met ↔ fulfilled check_116bace29055_34 e :=
  met_iff check_116bace29055_34 e
example : tests check_116bace29055_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第二十六条（节选）　县级以上人民政府、各部门、各单位应当按照本级人民代表大会批准的预算执行，
遵照依据核对
-/
def check_3bed69c150c6_26 : Rule := ⟨"县级以上人民政府、各部门、各单位", .source, "按照", "本级人民代表大会批准的预算", "执行"⟩
theorem rule_3bed69c150c6_26 (e : Evidence) :
    review check_3bed69c150c6_26 e = .met ↔ fulfilled check_3bed69c150c6_26 e :=
  met_iff check_3bed69c150c6_26 e
example : tests check_3bed69c150c6_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第十五条（节选）　食品小作坊、小餐饮、小食杂店和食品小摊贩在生产经营过程中产生的废弃物应当按照有关规定处理，
遵照依据核对
-/
def check_b335a1bc4d0c_15 : Rule := ⟨"食品小作坊、小餐饮、小食杂店和食品小摊贩在生产经营过程中产生的废弃物", .source, "按照", "有关规定", "处理"⟩
theorem rule_b335a1bc4d0c_15 (e : Evidence) :
    review check_b335a1bc4d0c_15 e = .met ↔ fulfilled check_b335a1bc4d0c_15 e :=
  met_iff check_b335a1bc4d0c_15 e
example : tests check_b335a1bc4d0c_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第二十六条（节选）　龙虎山管委会和龟峰管委会应当根据风景名胜区规划，合理利用风景名胜资源，
遵照依据核对
-/
def check_f49e4e0b1b01_26 : Rule := ⟨"龙虎山管委会和龟峰管委会", .source, "根据", "风景名胜区规划", "合理利用风景名胜资源"⟩
theorem rule_f49e4e0b1b01_26 (e : Evidence) :
    review check_f49e4e0b1b01_26 e = .met ↔ fulfilled check_f49e4e0b1b01_26 e :=
  met_iff check_f49e4e0b1b01_26 e
example : tests check_f49e4e0b1b01_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第十三条（节选）　鄱阳湖生态经济区内的土地利用、矿产资源勘查开发利用、农业发展、防洪抗旱与水资源利用、城乡建设、旅游发展、自然保护区发展等规划应当与环境保护专项规划相协调。
协调关系核对
-/
def check_ec50cc93b5b7_13 : Rule := ⟨"鄱阳湖生态经济区内的土地利用、矿产资源勘查开发利用、农业发展、防洪抗旱与水资源利用、城乡建设、旅游发展、自然保护区发展等规划", .relation, "与", "环境保护专项规划", "相协调"⟩
theorem rule_ec50cc93b5b7_13 (e : Evidence) :
    review check_ec50cc93b5b7_13 e = .met ↔ fulfilled check_ec50cc93b5b7_13 e :=
  met_iff check_ec50cc93b5b7_13 e
example : tests check_ec50cc93b5b7_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第十六条（节选）　沿鄱阳湖各级人民政府应当采取有效措施，改善鄱阳湖生态环境，
明示途径核对
-/
def check_ec50cc93b5b7_16 : Rule := ⟨"沿鄱阳湖各级人民政府", .means, "采取", "有效措施", "改善鄱阳湖生态环境"⟩
theorem rule_ec50cc93b5b7_16 (e : Evidence) :
    review check_ec50cc93b5b7_16 e = .met ↔ fulfilled check_ec50cc93b5b7_16 e :=
  met_iff check_ec50cc93b5b7_16 e
example : tests check_ec50cc93b5b7_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第二十条（节选）　因封洲禁牧影响湖区农民生产活动的，沿鄱阳湖县级以上人民政府应当采取措施，扶持湖区农民发展其他产业。
明示途径核对
-/
def check_ec50cc93b5b7_20 : Rule := ⟨"因封洲禁牧影响湖区农民生产活动的，沿鄱阳湖县级以上人民政府", .means, "采取", "措施", "扶持湖区农民发展其他产业"⟩
theorem rule_ec50cc93b5b7_20 (e : Evidence) :
    review check_ec50cc93b5b7_20 e = .met ↔ fulfilled check_ec50cc93b5b7_20 e :=
  met_iff check_ec50cc93b5b7_20 e
example : tests check_ec50cc93b5b7_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
