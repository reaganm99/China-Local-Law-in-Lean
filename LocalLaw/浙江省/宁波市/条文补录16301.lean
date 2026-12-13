import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第五条（节选）　保税区管委会主要履行下列职责：（一）贯彻实施有关法律、法规，制定并组织实施保税区的具体行政管理规定；（二）编制保税区的经济社会发展规划和产业发展目录，经市人民政府批准后负责组织实施；
按引导语核对前两项义务
-/
def check_c92b2b524862_5 : Rule :=
  ⟨"保税区管委会主要履行下列职责", .must, "贯彻实施有关法律、法规，制定并组织实施保税区的具体行政管理规定", "编制保税区的经济社会发展规划和产业发展目录，经市人民政府批准后负责组织实施"⟩
theorem rule_c92b2b524862_5 (e : Evidence) (i : Position) :
    review check_c92b2b524862_5 e i = .fulfilled ↔
    e.applies check_c92b2b524862_5 i (words check_c92b2b524862_5 i) = .yes ∧
    e.fact check_c92b2b524862_5 i (words check_c92b2b524862_5 i) = .yes :=
  positive_iff check_c92b2b524862_5 e i
example : tests check_c92b2b524862_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第三十七条（节选）　有违反本条例行为之一的，分别按照下列规定处理：（一）移用学校校舍和场地的，由教育或劳动部门会同土地、房产等有关部门责令其限期退还，造成损失的，责令其赔偿损失；（二）未经批准开办中等职业学校的，由教育或劳动部门会同有关部门责令其补办手续，不具备办学条件的，责令其停办，并没收非法所得，其所发的学历证书或技术等级证书不予承认；
按引导语核对前两项的归属
-/
def check_a89cd1c9031c_37 : Rule :=
  ⟨"有违反本条例行为之一的，分别按照下列规定处理", .member, "移用学校校舍和场地的，由教育或劳动部门会同土地、房产等有关部门责令其限期退还，造成损失的，责令其赔偿损失", "未经批准开办中等职业学校的，由教育或劳动部门会同有关部门责令其补办手续，不具备办学条件的，责令其停办，并没收非法所得，其所发的学历证书或技术等级证书不予承认"⟩
theorem rule_a89cd1c9031c_37 (e : Evidence) (i : Position) :
    review check_a89cd1c9031c_37 e i = .listed ↔
    e.applies check_a89cd1c9031c_37 i (words check_a89cd1c9031c_37 i) = .yes ∧
    e.fact check_a89cd1c9031c_37 i (words check_a89cd1c9031c_37 i) = .yes :=
  positive_iff check_a89cd1c9031c_37 e i
example : tests check_a89cd1c9031c_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第八条（节选）　人民调解委员会是依法设立的调解民间纠纷的群众性组织，其任务是：（一）调解民间纠纷，防止民间纠纷激化；（二）通过人民调解工作开展法制宣传；
按引导语核对前两项的归属
-/
def check_059b6c9e0ed7_8 : Rule :=
  ⟨"人民调解委员会是依法设立的调解民间纠纷的群众性组织，其任务是", .member, "调解民间纠纷，防止民间纠纷激化", "通过人民调解工作开展法制宣传"⟩
theorem rule_059b6c9e0ed7_8 (e : Evidence) (i : Position) :
    review check_059b6c9e0ed7_8 e i = .listed ↔
    e.applies check_059b6c9e0ed7_8 i (words check_059b6c9e0ed7_8 i) = .yes ∧
    e.fact check_059b6c9e0ed7_8 i (words check_059b6c9e0ed7_8 i) = .yes :=
  positive_iff check_059b6c9e0ed7_8 e i
example : tests check_059b6c9e0ed7_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第五十六条（节选）　物业服务企业应当建立健全并妥善保管物业管理区域的下列档案资料：（一）业主房屋专有部分装修信息资料；（二）水箱清洗记录以及水箱水质检测报告；
按引导语核对前两项的归属
-/
def check_b4d71d310d83_56 : Rule :=
  ⟨"物业服务企业应当建立健全并妥善保管物业管理区域的下列档案资料", .member, "业主房屋专有部分装修信息资料", "水箱清洗记录以及水箱水质检测报告"⟩
theorem rule_b4d71d310d83_56 (e : Evidence) (i : Position) :
    review check_b4d71d310d83_56 e i = .listed ↔
    e.applies check_b4d71d310d83_56 i (words check_b4d71d310d83_56 i) = .yes ∧
    e.fact check_b4d71d310d83_56 i (words check_b4d71d310d83_56 i) = .yes :=
  positive_iff check_b4d71d310d83_56 e i
example : tests check_b4d71d310d83_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第五十八条（节选）　物业服务合同终止的，原物业服务企业应当在约定期限或者合理期限内退出物业管理区域，配合新选聘的物业服务企业做好交接工作，如实告知业主委员会物业的使用和管理状况，并在镇（乡）人民政府、街道办事处的指导、监督下，按照下列规定，与业主委员会办理移交手续：（一）按照物业服务合同约定，结算预收、代收、垫支的相关经费；（二）查验、腾空、移交物业服务办公用房和物业服务企业使用的其他物业共用部位、共用设施设备；
按引导语核对前两项的归属
-/
def check_b4d71d310d83_58 : Rule :=
  ⟨"物业服务合同终止的，原物业服务企业应当在约定期限或者合理期限内退出物业管理区域，配合新选聘的物业服务企业做好交接工作，如实告知业主委员会物业的使用和管理状况，并在镇（乡）人民政府、街道办事处的指导、监督下，按照下列规定，与业主委员会办理移交手续", .member, "按照物业服务合同约定，结算预收、代收、垫支的相关经费", "查验、腾空、移交物业服务办公用房和物业服务企业使用的其他物业共用部位、共用设施设备"⟩
theorem rule_b4d71d310d83_58 (e : Evidence) (i : Position) :
    review check_b4d71d310d83_58 e i = .listed ↔
    e.applies check_b4d71d310d83_58 i (words check_b4d71d310d83_58 i) = .yes ∧
    e.fact check_b4d71d310d83_58 i (words check_b4d71d310d83_58 i) = .yes :=
  positive_iff check_b4d71d310d83_58 e i
example : tests check_b4d71d310d83_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第四十八条（节选）　本条例有关用语含义：（一）村级水站，是指以行政村、自然村为单位，由独立的水源、净水工程以及输配水管网组成独立供水系统的供水工程，包括单村水站和联村水站。（二）用水单位，是指在生产、经营、科研、教学、管理等过程中发生用水行为的非居民用水主体。
按引导语核对前两项的归属
-/
def check_6a34b440c0dd_48 : Rule :=
  ⟨"本条例有关用语含义", .member, "村级水站，是指以行政村、自然村为单位，由独立的水源、净水工程以及输配水管网组成独立供水系统的供水工程，包括单村水站和联村水站", "用水单位，是指在生产、经营、科研、教学、管理等过程中发生用水行为的非居民用水主体"⟩
theorem rule_6a34b440c0dd_48 (e : Evidence) (i : Position) :
    review check_6a34b440c0dd_48 e i = .listed ↔
    e.applies check_6a34b440c0dd_48 i (words check_6a34b440c0dd_48 i) = .yes ∧
    e.fact check_6a34b440c0dd_48 i (words check_6a34b440c0dd_48 i) = .yes :=
  positive_iff check_6a34b440c0dd_48 e i
example : tests check_6a34b440c0dd_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第二十八条（节选）　乘客应当遵守下列规定:（一）在站点候车时依次排队，不得爬窗、吊门或者阻拦车辆运行；（二）上车主动购票、投币、出示有效乘车凭证或者使用电子乘车卡；
按引导语核对前两项的归属
-/
def check_0c395085d9ab_28 : Rule :=
  ⟨"乘客应当遵守下列规定", .member, "在站点候车时依次排队，不得爬窗、吊门或者阻拦车辆运行", "上车主动购票、投币、出示有效乘车凭证或者使用电子乘车卡"⟩
theorem rule_0c395085d9ab_28 (e : Evidence) (i : Position) :
    review check_0c395085d9ab_28 e i = .listed ↔
    e.applies check_0c395085d9ab_28 i (words check_0c395085d9ab_28 i) = .yes ∧
    e.fact check_0c395085d9ab_28 i (words check_0c395085d9ab_28 i) = .yes :=
  positive_iff check_0c395085d9ab_28 e i
example : tests check_0c395085d9ab_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第二十二条（节选）　承租人应当遵守法律、法规规定的治安管理要求，包括：（一）属于流动人口的，及时向公安机关申报居住登记；（二）不得留宿无合法有效身份证明的人员；
按引导语核对前两项的归属
-/
def check_51ede8742c23_22 : Rule :=
  ⟨"承租人应当遵守法律、法规规定的治安管理要求，包括", .member, "属于流动人口的，及时向公安机关申报居住登记", "不得留宿无合法有效身份证明的人员"⟩
theorem rule_51ede8742c23_22 (e : Evidence) (i : Position) :
    review check_51ede8742c23_22 e i = .listed ↔
    e.applies check_51ede8742c23_22 i (words check_51ede8742c23_22 i) = .yes ∧
    e.fact check_51ede8742c23_22 i (words check_51ede8742c23_22 i) = .yes :=
  positive_iff check_51ede8742c23_22 e i
example : tests check_51ede8742c23_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第四十五条（节选）　本条例下列用语的含义：（一）居住出租房，是指出租后用作或者兼用作居住的房屋，旅馆业客房、民宿、学校和企业自建自用宿舍除外；（二）生产经营出租房，是指出租后用作产品生产、工程建设和商业、娱乐业以及其他服务业的经营活动的房屋；
按引导语核对前两项的归属
-/
def check_51ede8742c23_45 : Rule :=
  ⟨"本条例下列用语的含义", .member, "居住出租房，是指出租后用作或者兼用作居住的房屋，旅馆业客房、民宿、学校和企业自建自用宿舍除外", "生产经营出租房，是指出租后用作产品生产、工程建设和商业、娱乐业以及其他服务业的经营活动的房屋"⟩
theorem rule_51ede8742c23_45 (e : Evidence) (i : Position) :
    review check_51ede8742c23_45 e i = .listed ↔
    e.applies check_51ede8742c23_45 i (words check_51ede8742c23_45 i) = .yes ∧
    e.fact check_51ede8742c23_45 i (words check_51ede8742c23_45 i) = .yes :=
  positive_iff check_51ede8742c23_45 e i
example : tests check_51ede8742c23_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第三十条（节选）　出租汽车管理机构应当依法履行以下职责：（一）根据本条例和有关法规制定出租汽车管理的具体制度；（二）核发出租汽车营运权证、经营许可证和驾驶员从业资格证、服务监督卡；
按引导语核对前两项义务
-/
def check_3235b669d0ec_30 : Rule :=
  ⟨"出租汽车管理机构应当依法履行以下职责", .must, "根据本条例和有关法规制定出租汽车管理的具体制度", "核发出租汽车营运权证、经营许可证和驾驶员从业资格证、服务监督卡"⟩
theorem rule_3235b669d0ec_30 (e : Evidence) (i : Position) :
    review check_3235b669d0ec_30 e i = .fulfilled ↔
    e.applies check_3235b669d0ec_30 i (words check_3235b669d0ec_30 i) = .yes ∧
    e.fact check_3235b669d0ec_30 i (words check_3235b669d0ec_30 i) = .yes :=
  positive_iff check_3235b669d0ec_30 e i
example : tests check_3235b669d0ec_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第二十三条（节选）　公安机关接到医疗纠纷报警后，应当依照下列规定进行处置：（一）及时组织警力赶赴现场；（二）开展教育疏导，制止过激行为，维护正常的医疗工作秩序；
按引导语核对前两项的归属
-/
def check_50d1ce11ad48_23 : Rule :=
  ⟨"公安机关接到医疗纠纷报警后，应当依照下列规定进行处置", .member, "及时组织警力赶赴现场", "开展教育疏导，制止过激行为，维护正常的医疗工作秩序"⟩
theorem rule_50d1ce11ad48_23 (e : Evidence) (i : Position) :
    review check_50d1ce11ad48_23 e i = .listed ↔
    e.applies check_50d1ce11ad48_23 i (words check_50d1ce11ad48_23 i) = .yes ∧
    e.fact check_50d1ce11ad48_23 i (words check_50d1ce11ad48_23 i) = .yes :=
  positive_iff check_50d1ce11ad48_23 e i
example : tests check_50d1ce11ad48_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第四十四条（节选）　各级人民政府及其有关部门工作人员在医疗纠纷预防与处置工作中，违反本条例，有下列情形之一的，由有权机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）接到医疗纠纷报告、报警后，未及时采取相关处置措施的；（二）在医疗纠纷预防和处置过程中，非法收受他人财物或者其他利益的；
按引导语核对前两项的归属
-/
def check_50d1ce11ad48_44 : Rule :=
  ⟨"各级人民政府及其有关部门工作人员在医疗纠纷预防与处置工作中，违反本条例，有下列情形之一的，由有权机关依法给予处分；构成犯罪的，依法追究刑事责任", .member, "接到医疗纠纷报告、报警后，未及时采取相关处置措施的", "在医疗纠纷预防和处置过程中，非法收受他人财物或者其他利益的"⟩
theorem rule_50d1ce11ad48_44 (e : Evidence) (i : Position) :
    review check_50d1ce11ad48_44 e i = .listed ↔
    e.applies check_50d1ce11ad48_44 i (words check_50d1ce11ad48_44 i) = .yes ∧
    e.fact check_50d1ce11ad48_44 i (words check_50d1ce11ad48_44 i) = .yes :=
  positive_iff check_50d1ce11ad48_44 e i
example : tests check_50d1ce11ad48_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第四十条（节选）　历史文化名镇、名村所在地村（居）民委员会应当配合镇（乡）人民政府、街道办事处做好下列工作：（一）依法通过制定、修改村规民约（居民公约）等方式开展保护宣传；（二）引导村（居）民保护文物保护单位、合理利用历史建筑；
按引导语核对前两项义务
-/
def check_584f3ba643b1_40 : Rule :=
  ⟨"历史文化名镇、名村所在地村（居）民委员会应当配合镇（乡）人民政府、街道办事处做好下列工作", .must, "依法通过制定、修改村规民约（居民公约）等方式开展保护宣传", "引导村（居）民保护文物保护单位、合理利用历史建筑"⟩
theorem rule_584f3ba643b1_40 (e : Evidence) (i : Position) :
    review check_584f3ba643b1_40 e i = .fulfilled ↔
    e.applies check_584f3ba643b1_40 i (words check_584f3ba643b1_40 i) = .yes ∧
    e.fact check_584f3ba643b1_40 i (words check_584f3ba643b1_40 i) = .yes :=
  positive_iff check_584f3ba643b1_40 e i
example : tests check_584f3ba643b1_40 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第四十一条（节选）　在市历史文化名村保护范围内禁止下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_584f3ba643b1_41 : Rule :=
  ⟨"在市历史文化名村保护范围内禁止下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_584f3ba643b1_41 (e : Evidence) (i : Position) :
    review check_584f3ba643b1_41 e i = .prohibited ↔
    e.applies check_584f3ba643b1_41 i (words check_584f3ba643b1_41 i) = .yes ∧
    e.fact check_584f3ba643b1_41 i (words check_584f3ba643b1_41 i) = .yes :=
  positive_iff check_584f3ba643b1_41 e i
example : tests check_584f3ba643b1_41 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第七十一条（节选）　本条例下列用语的含义：（一）郊野单元详细规划，是指在城镇开发边界外，兼具城市和农村发展功能的城乡接合地区，为优化城乡功能空间布局，促进城乡资源要素的统筹安排和综合调控而编制的特殊的村庄规划。（二）城镇开发边界，是指在一定时期内因城镇发展需要，可以集中进行城镇开发建设，重点完善城镇功能的区域边界，涉及城市、建制镇以及各类开发区等。
按引导语核对前两项的归属
-/
def check_b3a1bd18e58b_71 : Rule :=
  ⟨"本条例下列用语的含义", .member, "郊野单元详细规划，是指在城镇开发边界外，兼具城市和农村发展功能的城乡接合地区，为优化城乡功能空间布局，促进城乡资源要素的统筹安排和综合调控而编制的特殊的村庄规划", "城镇开发边界，是指在一定时期内因城镇发展需要，可以集中进行城镇开发建设，重点完善城镇功能的区域边界，涉及城市、建制镇以及各类开发区等"⟩
theorem rule_b3a1bd18e58b_71 (e : Evidence) (i : Position) :
    review check_b3a1bd18e58b_71 e i = .listed ↔
    e.applies check_b3a1bd18e58b_71 i (words check_b3a1bd18e58b_71 i) = .yes ∧
    e.fact check_b3a1bd18e58b_71 i (words check_b3a1bd18e58b_71 i) = .yes :=
  positive_iff check_b3a1bd18e58b_71 e i
example : tests check_b3a1bd18e58b_71 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第四十三条（节选）　危险房屋的解危费用，根据造成房屋险情的实际情况，适用下列规定：（一）因不可抗力因素、超过房屋合理使用年限或者不当使用造成房屋险情的，由房屋所有权人承担。异产毗连房屋，由所有权人按照各自房屋建筑面积分摊；（二）因施工、堆放、撞击等人为因素造成房屋险情的，由造成房屋险情的责任人承担；
按引导语核对前两项的归属
-/
def check_2106932b6914_43 : Rule :=
  ⟨"危险房屋的解危费用，根据造成房屋险情的实际情况，适用下列规定", .member, "因不可抗力因素、超过房屋合理使用年限或者不当使用造成房屋险情的，由房屋所有权人承担。异产毗连房屋，由所有权人按照各自房屋建筑面积分摊", "因施工、堆放、撞击等人为因素造成房屋险情的，由造成房屋险情的责任人承担"⟩
theorem rule_2106932b6914_43 (e : Evidence) (i : Position) :
    review check_2106932b6914_43 e i = .listed ↔
    e.applies check_2106932b6914_43 i (words check_2106932b6914_43 i) = .yes ∧
    e.fact check_2106932b6914_43 i (words check_2106932b6914_43 i) = .yes :=
  positive_iff check_2106932b6914_43 e i
example : tests check_2106932b6914_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第三十二条（节选）　因下列情形之一造成安全事故，学校证明已履行了相应职责，行为并无不当的，学校不承担赔偿责任；事故责任应当按有关法律、法规或者其他有关规定认定：（一）不可抗力造成的；（二）来自学校外部的突发性、偶发性侵害造成的；
按引导语核对前两项的归属
-/
def check_d0bbd11e06a9_32 : Rule :=
  ⟨"因下列情形之一造成安全事故，学校证明已履行了相应职责，行为并无不当的，学校不承担赔偿责任；事故责任应当按有关法律、法规或者其他有关规定认定", .member, "不可抗力造成的", "来自学校外部的突发性、偶发性侵害造成的"⟩
theorem rule_d0bbd11e06a9_32 (e : Evidence) (i : Position) :
    review check_d0bbd11e06a9_32 e i = .listed ↔
    e.applies check_d0bbd11e06a9_32 i (words check_d0bbd11e06a9_32 i) = .yes ∧
    e.fact check_d0bbd11e06a9_32 i (words check_d0bbd11e06a9_32 i) = .yes :=
  positive_iff check_d0bbd11e06a9_32 e i
example : tests check_d0bbd11e06a9_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第三十五条（节选）　城市桥涵及其附属设施范围内禁止下列行为:（一）从事本条例第二十二条第二项至第十项所指的行为；（二）擅自占用、挖掘桥涵或者改变桥涵结构；
按引导语核对前两项禁止事项
-/
def check_d9814042bbfa_35 : Rule :=
  ⟨"城市桥涵及其附属设施范围内禁止下列行为", .ban, "从事本条例第二十二条第二项至第十项所指的行为", "擅自占用、挖掘桥涵或者改变桥涵结构"⟩
theorem rule_d9814042bbfa_35 (e : Evidence) (i : Position) :
    review check_d9814042bbfa_35 e i = .prohibited ↔
    e.applies check_d9814042bbfa_35 i (words check_d9814042bbfa_35 i) = .yes ∧
    e.fact check_d9814042bbfa_35 i (words check_d9814042bbfa_35 i) = .yes :=
  positive_iff check_d9814042bbfa_35 e i
example : tests check_d9814042bbfa_35 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第三十四条（节选）　本条例中下列用语的含义：（一）广播电视设施管理单位，是指依法设立的广播电视台（站）以及对广播电视传输网中的信号发射设施、信号专用传输设施、信号监测设施承担维修保养义务的机构。（二）广播电视网络运营单位，是指利用有线方式从事广播电视节目传输和接入服务的机构。广播电视网络运营与广播电视台（站）未分离的区县（市），广播电视台（站）即为广播电视网络运营单位。
按引导语核对前两项的归属
-/
def check_645e77e2a964_34 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "广播电视设施管理单位，是指依法设立的广播电视台（站）以及对广播电视传输网中的信号发射设施、信号专用传输设施、信号监测设施承担维修保养义务的机构", "广播电视网络运营单位，是指利用有线方式从事广播电视节目传输和接入服务的机构。广播电视网络运营与广播电视台（站）未分离的区县（市），广播电视台（站）即为广播电视网络运营单位"⟩
theorem rule_645e77e2a964_34 (e : Evidence) (i : Position) :
    review check_645e77e2a964_34 e i = .listed ↔
    e.applies check_645e77e2a964_34 i (words check_645e77e2a964_34 i) = .yes ∧
    e.fact check_645e77e2a964_34 i (words check_645e77e2a964_34 i) = .yes :=
  positive_iff check_645e77e2a964_34 e i
example : tests check_645e77e2a964_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第八条（节选）　公民应当遵守公共环境文明行为规范，不得实施下列不文明行为：（一）在室内公共场所、公共交通工具、公共电梯间和法律法规规定的其他禁止吸烟的场所内吸烟；（二）在建筑物、构筑物的外墙、楼道、楼梯和树木、电线杆、户外管线及其他户外设施上非法张贴、涂写、刻画及挂置宣传物品；
按引导语核对前两项的归属
-/
def check_c76c2ac3b521_8 : Rule :=
  ⟨"公民应当遵守公共环境文明行为规范，不得实施下列不文明行为", .member, "在室内公共场所、公共交通工具、公共电梯间和法律法规规定的其他禁止吸烟的场所内吸烟", "在建筑物、构筑物的外墙、楼道、楼梯和树木、电线杆、户外管线及其他户外设施上非法张贴、涂写、刻画及挂置宣传物品"⟩
theorem rule_c76c2ac3b521_8 (e : Evidence) (i : Position) :
    review check_c76c2ac3b521_8 e i = .listed ↔
    e.applies check_c76c2ac3b521_8 i (words check_c76c2ac3b521_8 i) = .yes ∧
    e.fact check_c76c2ac3b521_8 i (words check_c76c2ac3b521_8 i) = .yes :=
  positive_iff check_c76c2ac3b521_8 e i
example : tests check_c76c2ac3b521_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第二十八条（节选）　旅游者游览旅游景区应当遵守有关法律、法规的规定和社会公德，保护旅游资源、环境和设施，遵守旅游景区安全、卫生等管理规定，禁止下列行为：（一）乱扔废弃物和倾倒垃圾;（二）攀折、刻划树木和采摘花卉;
按引导语核对前两项的归属
-/
def check_3973bc4a6843_28 : Rule :=
  ⟨"旅游者游览旅游景区应当遵守有关法律、法规的规定和社会公德，保护旅游资源、环境和设施，遵守旅游景区安全、卫生等管理规定，禁止下列行为", .member, "乱扔废弃物和倾倒垃圾", "攀折、刻划树木和采摘花卉"⟩
theorem rule_3973bc4a6843_28 (e : Evidence) (i : Position) :
    review check_3973bc4a6843_28 e i = .listed ↔
    e.applies check_3973bc4a6843_28 i (words check_3973bc4a6843_28 i) = .yes ∧
    e.fact check_3973bc4a6843_28 i (words check_3973bc4a6843_28 i) = .yes :=
  positive_iff check_3973bc4a6843_28 e i
example : tests check_3973bc4a6843_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第三十九条（节选）　违反本条例规定有下列行为之一的，由市或者区县（市）档案行政管理部门、有关主管部门对直接负责的主管人员或者其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）损毁、丢失属于国家所有的档案的；（二）擅自提供、抄录、公布、销毁属于国家所有的档案的；
按引导语核对前两项的归属
-/
def check_3cae32e0732e_39 : Rule :=
  ⟨"违反本条例规定有下列行为之一的，由市或者区县（市）档案行政管理部门、有关主管部门对直接负责的主管人员或者其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "损毁、丢失属于国家所有的档案的", "擅自提供、抄录、公布、销毁属于国家所有的档案的"⟩
theorem rule_3cae32e0732e_39 (e : Evidence) (i : Position) :
    review check_3cae32e0732e_39 e i = .listed ↔
    e.applies check_3cae32e0732e_39 i (words check_3cae32e0732e_39 i) = .yes ∧
    e.fact check_3cae32e0732e_39 i (words check_3cae32e0732e_39 i) = .yes :=
  positive_iff check_3cae32e0732e_39 e i
example : tests check_3cae32e0732e_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第三十三条（节选）　有下列行为之一的，由水行政主管部门或其他有关部门责令其限期改正，并按有关规定处以罚款；逾期拒不改正或情节严重的，可依法注销其取水许可证：（一）未经批准超计划取水的；（二）未在规定期限内装置计量设施的；
按引导语核对前两项的归属
-/
def check_684860845023_33 : Rule :=
  ⟨"有下列行为之一的，由水行政主管部门或其他有关部门责令其限期改正，并按有关规定处以罚款；逾期拒不改正或情节严重的，可依法注销其取水许可证", .member, "未经批准超计划取水的", "未在规定期限内装置计量设施的"⟩
theorem rule_684860845023_33 (e : Evidence) (i : Position) :
    review check_684860845023_33 e i = .listed ↔
    e.applies check_684860845023_33 i (words check_684860845023_33 i) = .yes ∧
    e.fact check_684860845023_33 i (words check_684860845023_33 i) = .yes :=
  positive_iff check_684860845023_33 e i
example : tests check_684860845023_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第三十九条（节选）　违反本条例规定，有关行政机关及其工作人员，有下列行为之一的，由有权机关责令改正；情节严重的，由有权机关对相关责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定组织编制和实施河道专业规划和各类年度计划的；（二）对不符合法定条件的申请人核发各类涉河建设项目许可证、或者对符合法定条件的申请人未在法定期限内核发各类涉河建设项目许可证的；
按引导语核对前两项的归属
-/
def check_4b613b7f200e_39 : Rule :=
  ⟨"违反本条例规定，有关行政机关及其工作人员，有下列行为之一的，由有权机关责令改正；情节严重的，由有权机关对相关责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定组织编制和实施河道专业规划和各类年度计划的", "对不符合法定条件的申请人核发各类涉河建设项目许可证、或者对符合法定条件的申请人未在法定期限内核发各类涉河建设项目许可证的"⟩
theorem rule_4b613b7f200e_39 (e : Evidence) (i : Position) :
    review check_4b613b7f200e_39 e i = .listed ↔
    e.applies check_4b613b7f200e_39 i (words check_4b613b7f200e_39 i) = .yes ∧
    e.fact check_4b613b7f200e_39 i (words check_4b613b7f200e_39 i) = .yes :=
  positive_iff check_4b613b7f200e_39 e i
example : tests check_4b613b7f200e_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第四十二条（节选）　违反本条例规定，承担科普工作职责的相关部门和单位及其工作人员有下列情形的，由其所在单位或者上级机关、监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行科普工作职责；（二）克扣、截留、挪用科普财政经费，贪污、挪用科普捐赠款物，以及其他违反规定使用科普经费的情形；
按引导语核对前两项的归属
-/
def check_60c958db5407_42 : Rule :=
  ⟨"违反本条例规定，承担科普工作职责的相关部门和单位及其工作人员有下列情形的，由其所在单位或者上级机关、监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "不履行科普工作职责", "克扣、截留、挪用科普财政经费，贪污、挪用科普捐赠款物，以及其他违反规定使用科普经费的情形"⟩
theorem rule_60c958db5407_42 (e : Evidence) (i : Position) :
    review check_60c958db5407_42 e i = .listed ↔
    e.applies check_60c958db5407_42 i (words check_60c958db5407_42 i) = .yes ∧
    e.fact check_60c958db5407_42 i (words check_60c958db5407_42 i) = .yes :=
  positive_iff check_60c958db5407_42 e i
example : tests check_60c958db5407_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第三十条（节选）　违反本条例第十三条规定，依照下列规定处理：（一）举办者未按照规定划定农民自产自销专用摊位的，由区县（市）市场监督管理部门责令限期改正；逾期不改正的，没收非法所得，并处非法所得一倍以上三倍以下罚款；（二）举办者向自产自销农民收取摊位使用费的，由区县（市）市场监督管理部门责令改正，退还摊位使用费；拒不改正的，处非法收取的摊位使用费一倍以上三倍以下罚款。
按引导语核对前两项的归属
-/
def check_e4bc445c2a98_30 : Rule :=
  ⟨"违反本条例第十三条规定，依照下列规定处理", .member, "举办者未按照规定划定农民自产自销专用摊位的，由区县（市）市场监督管理部门责令限期改正；逾期不改正的，没收非法所得，并处非法所得一倍以上三倍以下罚款", "举办者向自产自销农民收取摊位使用费的，由区县（市）市场监督管理部门责令改正，退还摊位使用费；拒不改正的，处非法收取的摊位使用费一倍以上三倍以下罚款"⟩
theorem rule_e4bc445c2a98_30 (e : Evidence) (i : Position) :
    review check_e4bc445c2a98_30 e i = .listed ↔
    e.applies check_e4bc445c2a98_30 i (words check_e4bc445c2a98_30 i) = .yes ∧
    e.fact check_e4bc445c2a98_30 i (words check_e4bc445c2a98_30 i) = .yes :=
  positive_iff check_e4bc445c2a98_30 e i
example : tests check_e4bc445c2a98_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第三十八条（节选）　本条例中下列名词的含义：（一）菜市场举办者，是指为菜市场内经营者提供固定商位和相应配套设施，提供物业服务，对菜市场实施经营管理的企业法人或者其他经济组织。（二）场内经营者，是指在菜市场内从事食用农产品零售经营为主的自然人、法人和非法人组织，包括与菜市场建筑毗连并纳入菜市场统一管理范围的商铺经营者。
按引导语核对前两项的归属
-/
def check_e4bc445c2a98_38 : Rule :=
  ⟨"本条例中下列名词的含义", .member, "菜市场举办者，是指为菜市场内经营者提供固定商位和相应配套设施，提供物业服务，对菜市场实施经营管理的企业法人或者其他经济组织", "场内经营者，是指在菜市场内从事食用农产品零售经营为主的自然人、法人和非法人组织，包括与菜市场建筑毗连并纳入菜市场统一管理范围的商铺经营者"⟩
theorem rule_e4bc445c2a98_38 (e : Evidence) (i : Position) :
    review check_e4bc445c2a98_38 e i = .listed ↔
    e.applies check_e4bc445c2a98_38 i (words check_e4bc445c2a98_38 i) = .yes ∧
    e.fact check_e4bc445c2a98_38 i (words check_e4bc445c2a98_38 i) = .yes :=
  positive_iff check_e4bc445c2a98_38 e i
example : tests check_e4bc445c2a98_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第三十条（节选）　下列区域禁止从事养殖生产和进行捕捞作业：（一）象山港主航道周围；（二）港口、码头作业区；
按引导语核对前两项禁止事项
-/
def check_28c97f0a803d_30 : Rule :=
  ⟨"下列区域禁止从事养殖生产和进行捕捞作业", .ban, "象山港主航道周围", "港口、码头作业区"⟩
theorem rule_28c97f0a803d_30 (e : Evidence) (i : Position) :
    review check_28c97f0a803d_30 e i = .prohibited ↔
    e.applies check_28c97f0a803d_30 i (words check_28c97f0a803d_30 i) = .yes ∧
    e.fact check_28c97f0a803d_30 i (words check_28c97f0a803d_30 i) = .yes :=
  positive_iff check_28c97f0a803d_30 e i
example : tests check_28c97f0a803d_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第九条（节选）　保护区分为核心区、缓冲区、实验区：（一）南韭山小东岩、官船岙、黄礁、上竹山、麒麟头、大青山、将军帽、南耳朵、马补山、蚊虫山小礁、南韭山乌贼山嘴西侧连线组成的区域为核心区；（二）核心区界外三千米处的连线以内的区域，以及南韭山本岛岸线向核心区界外二百米处的连线以内的区域为缓冲区；
按引导语核对前两项的归属
-/
def check_a390109c28f6_9 : Rule :=
  ⟨"保护区分为核心区、缓冲区、实验区", .member, "南韭山小东岩、官船岙、黄礁、上竹山、麒麟头、大青山、将军帽、南耳朵、马补山、蚊虫山小礁、南韭山乌贼山嘴西侧连线组成的区域为核心区", "核心区界外三千米处的连线以内的区域，以及南韭山本岛岸线向核心区界外二百米处的连线以内的区域为缓冲区"⟩
theorem rule_a390109c28f6_9 (e : Evidence) (i : Position) :
    review check_a390109c28f6_9 e i = .listed ↔
    e.applies check_a390109c28f6_9 i (words check_a390109c28f6_9 i) = .yes ∧
    e.fact check_a390109c28f6_9 i (words check_a390109c28f6_9 i) = .yes :=
  positive_iff check_a390109c28f6_9 e i
example : tests check_a390109c28f6_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
