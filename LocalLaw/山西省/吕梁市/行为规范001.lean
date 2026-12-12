import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
-/
/- 原文节选　第六条　教育主管部门应当会同规划和自然资源主管部门编制中小学校、幼儿园布局专项规划（以下简称布局专项规划），经本级人民政府批准后实施，并报本级人民代表大会常务委员会备案。 -/
def norm_937947e8bcaf_6 : Norm := ⟨"教育主管部门", "会同规划和自然资源主管部门编制中小学校、幼儿园布局专项规划（以下简称布局专项规划），经本级人民政府批准后实施，并报本级人民代表大会常务委员会备案", .require⟩
theorem cases_937947e8bcaf_6 : Cases norm_937947e8bcaf_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　教育主管部门应当会同规划和自然资源主管部门，每三年对布局专项规划实施情况进行评估，并向本级人民政府提交评估报告。 -/
def norm_937947e8bcaf_8 : Norm := ⟨"教育主管部门", "会同规划和自然资源主管部门，每三年对布局专项规划实施情况进行评估，并向本级人民政府提交评估报告", .require⟩
theorem cases_937947e8bcaf_8 : Cases norm_937947e8bcaf_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　教育主管部门应当会同发展和改革、财政、规划和自然资源等部门，根据本行政区域内适龄人口入学（园）需求，按照布局专项规划和国土空间详细规划，提出中小学校、幼儿园年度建设计划，报本级人民政府批准后实施。 -/
def norm_937947e8bcaf_16 : Norm := ⟨"教育主管部门", "会同发展和改革、财政、规划和自然资源等部门，根据本行政区域内适龄人口入学（园）需求，按照布局专项规划和国土空间详细规划，提出中小学校、幼儿园年度建设计划，报本级人民政府批准后实施", .require⟩
theorem cases_937947e8bcaf_16 : Cases norm_937947e8bcaf_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得在中小学校、幼儿园用地范围内、校园围墙上建造或者倚建与教育教学无关的建筑物、构筑物或者其他设施。 -/
def norm_937947e8bcaf_23 : Norm := ⟨"任何单位和个人", "在中小学校、幼儿园用地范围内、校园围墙上建造或者倚建与教育教学无关的建筑物、构筑物或者其他设施", .forbid⟩
theorem cases_937947e8bcaf_23 : Cases norm_937947e8bcaf_23 .opposed .aligned := prohibition _ _

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
-/
/- 原文节选　第六条　村民委员会应当按照职责分工履行乡村绿化建设和管护职责，协助林草主管部门和乡（镇）人民政府做好乡村绿化工作，将乡村绿化纳入村规民约。 -/
def norm_9fe9c63433b4_6 : Norm := ⟨"村民委员会", "按照职责分工履行乡村绿化建设和管护职责，协助林草主管部门和乡（镇）人民政府做好乡村绿化工作，将乡村绿化纳入村规民约", .require⟩
theorem cases_9fe9c63433b4_6 : Cases norm_9fe9c63433b4_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府林草主管部门应当根据国土空间总体规划和黄河流域国土空间生态修复规划，会同有关部门编制全市乡村绿化专项规划，经市人民政府批准后组织实施，并报市人民代表大会常务委员会备案。 -/
def norm_9fe9c63433b4_7 : Norm := ⟨"市人民政府林草主管部门", "根据国土空间总体规划和黄河流域国土空间生态修复规划，会同有关部门编制全市乡村绿化专项规划，经市人民政府批准后组织实施，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_9fe9c63433b4_7 : Cases norm_9fe9c63433b4_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府林草主管部门应当根据乡村绿化专项规划，制定年度实施计划报市人民政府批准，并依据年度实施计划分解绿化责任指标。 -/
def norm_9fe9c63433b4_9 : Norm := ⟨"市人民政府林草主管部门", "根据乡村绿化专项规划，制定年度实施计划报市人民政府批准，并依据年度实施计划分解绿化责任指标", .require⟩
theorem cases_9fe9c63433b4_9 : Cases norm_9fe9c63433b4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得侵占绿化用地。 -/
def norm_9fe9c63433b4_11 : Norm := ⟨"任何单位和个人", "侵占绿化用地", .forbid⟩
theorem cases_9fe9c63433b4_11 : Cases norm_9fe9c63433b4_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　采矿权人应当按照绿色矿山建设要求对乡村周边的矿山进行生态复绿，并结合植被修复开展水土流失治理和地形地貌景观重塑、土壤重构。 -/
def norm_9fe9c63433b4_15 : Norm := ⟨"采矿权人", "按照绿色矿山建设要求对乡村周边的矿山进行生态复绿，并结合植被修复开展水土流失治理和地形地貌景观重塑、土壤重构", .require⟩
theorem cases_9fe9c63433b4_15 : Cases norm_9fe9c63433b4_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当根据本条例规定制定实施办法。 -/
def norm_9fe9c63433b4_24 : Norm := ⟨"市人民政府", "根据本条例规定制定实施办法", .require⟩
theorem cases_9fe9c63433b4_24 : Cases norm_9fe9c63433b4_24 .aligned .opposed := obligation _ _

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
-/
/- 原文节选　第三条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_d5f91d80b5c7_3 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_d5f91d80b5c7_3 : Cases norm_d5f91d80b5c7_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　常务委员会应当根据本市经济社会发展和民主法治建设的需要，编制本届立法规划和年度立法计划。 -/
def norm_d5f91d80b5c7_5 : Norm := ⟨"常务委员会", "根据本市经济社会发展和民主法治建设的需要，编制本届立法规划和年度立法计划", .require⟩
theorem cases_d5f91d80b5c7_5 : Cases norm_d5f91d80b5c7_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　法制工作委员会应当在市人民代表大会每届任期第一年编制立法规划草案，在每年第四季度拟订下一年度立法计划草案，经主任会议通过后向社会公布，并报省人民代表大会常务委员会。 -/
def norm_d5f91d80b5c7_7 : Norm := ⟨"法制工作委员会", "在市人民代表大会每届任期第一年编制立法规划草案，在每年第四季度拟订下一年度立法计划草案，经主任会议通过后向社会公布，并报省人民代表大会常务委员会", .require⟩
theorem cases_d5f91d80b5c7_7 : Cases norm_d5f91d80b5c7_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　法规起草组织应当制定起草工作方案，并报送有关的专门委员会和法制工作委员会。 -/
def norm_d5f91d80b5c7_10 : Norm := ⟨"法规起草组织", "制定起草工作方案，并报送有关的专门委员会和法制工作委员会", .require⟩
theorem cases_d5f91d80b5c7_10 : Cases norm_d5f91d80b5c7_10 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　法制工作委员会应当对相关立法解释要求进行审查，认为有必要解释的，研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。 -/
def norm_d5f91d80b5c7_40 : Norm := ⟨"法制工作委员会", "对相关立法解释要求进行审查，认为有必要解释的，研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程", .require⟩
theorem cases_d5f91d80b5c7_40 : Cases norm_d5f91d80b5c7_40 .aligned .opposed := obligation _ _

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
-/
/- 原文节选　第八条　居（村）民委员会应当协助街道办事处、乡镇人民政府做好住宅物业管理相关工作，调解物业服务纠纷。 -/
def norm_704841aea4cf_8 : Norm := ⟨"居（村）民委员会", "协助街道办事处、乡镇人民政府做好住宅物业管理相关工作，调解物业服务纠纷", .require⟩
theorem cases_704841aea4cf_8 : Cases norm_704841aea4cf_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　物业管理行业协会应当依法制定和组织实施自律性规范，组织业务培训，协助调解处理物业管理纠纷。 -/
def norm_704841aea4cf_9 : Norm := ⟨"物业管理行业协会", "依法制定和组织实施自律性规范，组织业务培训，协助调解处理物业管理纠纷", .require⟩
theorem cases_704841aea4cf_9 : Cases norm_704841aea4cf_9 .aligned .opposed := obligation _ _

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
-/
/- 原文节选　第六条　物业服务企业应当加强对本服务区域内停车设施和车辆停放的管理，配合有关部门做好停车管理工作。 -/
def norm_c0ab153d938a_6 : Norm := ⟨"物业服务企业", "加强对本服务区域内停车设施和车辆停放的管理，配合有关部门做好停车管理工作", .require⟩
theorem cases_c0ab153d938a_6 : Cases norm_c0ab153d938a_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　城市管理部门应当会同规划和自然资源管理、公安机关交通管理、住房和城乡建设、交通运输管理等部门编制停车设施专项规划，确定城市停车总体发展战略，规定建筑物配建停车设施标准和公共停车设施规划等内容，报本级人民政府批准后公布实施。 -/
def norm_c0ab153d938a_9 : Norm := ⟨"城市管理部门", "会同规划和自然资源管理、公安机关交通管理、住房和城乡建设、交通运输管理等部门编制停车设施专项规划，确定城市停车总体发展战略，规定建筑物配建停车设施标准和公共停车设施规划等内容，报本级人民政府批准后公布实施", .require⟩
theorem cases_c0ab153d938a_9 : Cases norm_c0ab153d938a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市管理部门应当根据停车设施专项规划，制定公共停车设施年度建设计划，报本级人民政府批准后实施。 -/
def norm_c0ab153d938a_14 : Norm := ⟨"城市管理部门", "根据停车设施专项规划，制定公共停车设施年度建设计划，报本级人民政府批准后实施", .require⟩
theorem cases_c0ab153d938a_14 : Cases norm_c0ab153d938a_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当建设全市统一的智慧停车信息管理平台，向社会提供信息查询、车位预约、通行后付费等服务。 -/
def norm_c0ab153d938a_22 : Norm := ⟨"市人民政府", "建设全市统一的智慧停车信息管理平台，向社会提供信息查询、车位预约、通行后付费等服务", .require⟩
theorem cases_c0ab153d938a_22 : Cases norm_c0ab153d938a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　发展和改革部门应当会同城市管理部门，制定政府投资建设实行收费管理的公共停车设施和路内停车泊位收费服务标准，实行动态管理，并向社会公布。 -/
def norm_c0ab153d938a_25 : Norm := ⟨"发展和改革部门", "会同城市管理部门，制定政府投资建设实行收费管理的公共停车设施和路内停车泊位收费服务标准，实行动态管理，并向社会公布", .require⟩
theorem cases_c0ab153d938a_25 : Cases norm_c0ab153d938a_25 .aligned .opposed := obligation _ _

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
-/
/- 原文节选　第六条　任何单位和个人应当依法履行植树以及其他绿化义务，爱护花草树木和绿化设施，有权制止和举报破坏城市绿化以及绿化设施的行为。 -/
def norm_a7dab256e405_6 : Norm := ⟨"任何单位和个人", "依法履行植树以及其他绿化义务，爱护花草树木和绿化设施，有权制止和举报破坏城市绿化以及绿化设施的行为", .require⟩
theorem cases_a7dab256e405_6 : Cases norm_a7dab256e405_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城市绿化主管部门应当会同规划主管部门组织编制城市绿化规划，报本级人民政府批准后公布实施。 -/
def norm_a7dab256e405_8 : Norm := ⟨"城市绿化主管部门", "会同规划主管部门组织编制城市绿化规划，报本级人民政府批准后公布实施", .require⟩
theorem cases_a7dab256e405_8 : Cases norm_a7dab256e405_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　城市绿化主管部门应当会同规划主管部门根据城市绿化规划划定各类绿地范围的控制线（以下简称城市绿线），并向社会公布。 -/
def norm_a7dab256e405_9 : Norm := ⟨"城市绿化主管部门", "会同规划主管部门根据城市绿化规划划定各类绿地范围的控制线（以下简称城市绿线），并向社会公布", .require⟩
theorem cases_a7dab256e405_9 : Cases norm_a7dab256e405_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城市绿化主管部门应当根据城市绿化规划，编制年度绿化建设计划，报本级人民政府批准后实施。 -/
def norm_a7dab256e405_10 : Norm := ⟨"城市绿化主管部门", "根据城市绿化规划，编制年度绿化建设计划，报本级人民政府批准后实施", .require⟩
theorem cases_a7dab256e405_10 : Cases norm_a7dab256e405_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市城市绿化主管部门应当结合本市地理气候特征，制定立体绿化技术规范，编制技术应用手册。 -/
def norm_a7dab256e405_18 : Norm := ⟨"市城市绿化主管部门", "结合本市地理气候特征，制定立体绿化技术规范，编制技术应用手册", .require⟩
theorem cases_a7dab256e405_18 : Cases norm_a7dab256e405_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自占用城市绿化用地。 -/
def norm_a7dab256e405_22 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_a7dab256e405_22 : Cases norm_a7dab256e405_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自改变城市绿地性质。 -/
def norm_a7dab256e405_23 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地性质", .forbid⟩
theorem cases_a7dab256e405_23 : Cases norm_a7dab256e405_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自移植树木。 -/
def norm_a7dab256e405_24 : Norm := ⟨"任何单位和个人", "擅自移植树木", .forbid⟩
theorem cases_a7dab256e405_24 : Cases norm_a7dab256e405_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自砍伐树木。 -/
def norm_a7dab256e405_25 : Norm := ⟨"任何单位和个人", "擅自砍伐树木", .forbid⟩
theorem cases_a7dab256e405_25 : Cases norm_a7dab256e405_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自修剪城市道路树木。 -/
def norm_a7dab256e405_26 : Norm := ⟨"任何单位和个人", "擅自修剪城市道路树木", .forbid⟩
theorem cases_a7dab256e405_26 : Cases norm_a7dab256e405_26 .opposed .aligned := prohibition _ _

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
-/
/- 原文节选　第九条　挖掘单位和个人应当到行政审批部门办理挖掘审批手续。 -/
def norm_05e8330a2d58_9 : Norm := ⟨"挖掘单位和个人", "到行政审批部门办理挖掘审批手续", .require⟩
theorem cases_05e8330a2d58_9 : Cases norm_05e8330a2d58_9 .aligned .opposed := obligation _ _

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
-/
/- 原文节选　第六条　企业事业单位和其他生产经营者应当履行大气环境保护主体责任，建立大气环境保护责任制度，采取源头预防、过程控制、末端治理等有效措施，防止、减少大气污染。 -/
def norm_b0b99f4349c8_6 : Norm := ⟨"企业事业单位和其他生产经营者", "履行大气环境保护主体责任，建立大气环境保护责任制度，采取源头预防、过程控制、末端治理等有效措施，防止、减少大气污染", .require⟩
theorem cases_b0b99f4349c8_6 : Cases norm_b0b99f4349c8_6 .aligned .opposed := obligation _ _

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
-/
/- 原文节选　第十七条　工业固体废物利用单位应当对接收的工业固体废物的来源、种类、特性、数量和利用方式、处置方式、产品产量、废物产生量等相关信息建立管理台账，报送所在地生态环境部门、工业和信息化部门。 -/
def norm_f4bb120028fc_17 : Norm := ⟨"工业固体废物利用单位", "对接收的工业固体废物的来源、种类、特性、数量和利用方式、处置方式、产品产量、废物产生量等相关信息建立管理台账，报送所在地生态环境部门、工业和信息化部门", .require⟩
theorem cases_f4bb120028fc_17 : Cases norm_f4bb120028fc_17 .aligned .opposed := obligation _ _

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
-/
/- 原文节选　第五条　负有扬尘污染防治监督管理职责的部门应当依法公开扬尘污染防治信息，完善公众参与程序，为公众参与和监督扬尘污染防治提供便利。 -/
def norm_c3575f281dbf_5 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "依法公开扬尘污染防治信息，完善公众参与程序，为公众参与和监督扬尘污染防治提供便利", .require⟩
theorem cases_c3575f281dbf_5 : Cases norm_c3575f281dbf_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　负有扬尘污染防治监督管理职责的部门应当将产生扬尘污染的企业事业单位和其他生产经营者的相关违法信息记入诚信档案，及时向社会公布。 -/
def norm_c3575f281dbf_6 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "将产生扬尘污染的企业事业单位和其他生产经营者的相关违法信息记入诚信档案，及时向社会公布", .require⟩
theorem cases_c3575f281dbf_6 : Cases norm_c3575f281dbf_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　负有扬尘污染防治监督管理职责的部门应当加强扬尘污染防治宣传教育，提高公众的环境保护意识。 -/
def norm_c3575f281dbf_7 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "加强扬尘污染防治宣传教育，提高公众的环境保护意识", .require⟩
theorem cases_c3575f281dbf_7 : Cases norm_c3575f281dbf_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　负有扬尘污染防治监督管理职责的部门应当建立日常巡查制度，依法对容易产生扬尘污染的企业事业单位和其他生产经营者进行现场检查。 -/
def norm_c3575f281dbf_16 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "建立日常巡查制度，依法对容易产生扬尘污染的企业事业单位和其他生产经营者进行现场检查", .require⟩
theorem cases_c3575f281dbf_16 : Cases norm_c3575f281dbf_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　参与工程建设的施工单位应当制定施工扬尘污染防治实施方案，在施工现场醒目位置公示扬尘污染防治责任主体及责任人、防治目标、防治措施，接受社会监督。 -/
def norm_c3575f281dbf_18 : Norm := ⟨"参与工程建设的施工单位", "制定施工扬尘污染防治实施方案，在施工现场醒目位置公示扬尘污染防治责任主体及责任人、防治目标、防治措施，接受社会监督", .require⟩
theorem cases_c3575f281dbf_18 : Cases norm_c3575f281dbf_18 .aligned .opposed := obligation _ _

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
-/
/- 原文节选　第八条　公民应当热爱祖国，践行社会主义核心价值观，弘扬中华民族传统美德,遵守公序良俗及文明行为规范，积极参与社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为。 -/
def norm_bc072e6bf9dd_8 : Norm := ⟨"公民", "热爱祖国，践行社会主义核心价值观，弘扬中华民族传统美德,遵守公序良俗及文明行为规范，积极参与社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为", .require⟩
theorem cases_bc072e6bf9dd_8 : Cases norm_bc072e6bf9dd_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　行政执法部门应当制定文明执法规范，加强执法人员的培训和管理。 -/
def norm_bc072e6bf9dd_10 : Norm := ⟨"行政执法部门", "制定文明执法规范，加强执法人员的培训和管理", .require⟩
theorem cases_bc072e6bf9dd_10 : Cases norm_bc072e6bf9dd_10 .aligned .opposed := obligation _ _

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
-/
/- 原文节选　第三条　市人民政府应当加强对本市行政区域内村民自建房用作经营场所质量安全管理工作的领导，建立健全安全管理工作体系和机制，协调和监督房屋使用安全管理工作。 -/
def norm_5dbc1ac5490f_3 : Norm := ⟨"市人民政府", "加强对本市行政区域内村民自建房用作经营场所质量安全管理工作的领导，建立健全安全管理工作体系和机制，协调和监督房屋使用安全管理工作", .require⟩
theorem cases_5dbc1ac5490f_3 : Cases norm_5dbc1ac5490f_3 .aligned .opposed := obligation _ _

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
-/
/- 原文节选　第八条　市水行政主管部门应当会同市有关部门编制柳林泉域水资源保护规划，报市人民政府批准后公布实施。 -/
def norm_df5ebb7a5476_8 : Norm := ⟨"市水行政主管部门", "会同市有关部门编制柳林泉域水资源保护规划，报市人民政府批准后公布实施", .require⟩
theorem cases_df5ebb7a5476_8 : Cases norm_df5ebb7a5476_8 .aligned .opposed := obligation _ _

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
-/
/- 原文节选　第七条　县人民政府及其有关部门应当组织开展水源水环境保护宣传教育，提高公众水环境保护意识。 -/
def norm_d1f860fe7ac5_7 : Norm := ⟨"县人民政府及其有关部门", "组织开展水源水环境保护宣传教育，提高公众水环境保护意识", .require⟩
theorem cases_d1f860fe7ac5_7 : Cases norm_d1f860fe7ac5_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当组织制定水源保护区、准保护区水环境保护、水资源保护专项规划，实施水污染防治、水资源保护和水生态修复工程等措施，持续改善水源生态环境，保证水环境质量达到国家规定标准。 -/
def norm_d1f860fe7ac5_10 : Norm := ⟨"市人民政府", "组织制定水源保护区、准保护区水环境保护、水资源保护专项规划，实施水污染防治、水资源保护和水生态修复工程等措施，持续改善水源生态环境，保证水环境质量达到国家规定标准", .require⟩
theorem cases_d1f860fe7ac5_10 : Cases norm_d1f860fe7ac5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当建立跨县（区）饮用水水源生态环境保护补偿制度，根据国家、省有关规定制定具体办法。 -/
def norm_d1f860fe7ac5_11 : Norm := ⟨"市人民政府", "建立跨县（区）饮用水水源生态环境保护补偿制度，根据国家、省有关规定制定具体办法", .require⟩
theorem cases_d1f860fe7ac5_11 : Cases norm_d1f860fe7ac5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当在保护区边界设立明确的地理界标和明显的警示标志，在保护区水域边界设立隔离防护、视频监控、监测预警等设施。 -/
def norm_d1f860fe7ac5_15 : Norm := ⟨"市人民政府", "在保护区边界设立明确的地理界标和明显的警示标志，在保护区水域边界设立隔离防护、视频监控、监测预警等设施", .require⟩
theorem cases_d1f860fe7ac5_15 : Cases norm_d1f860fe7ac5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　交通运输和公路部门应当为临近保护区和穿越保护区的主要道路、桥梁，设置减速装置、防撞护栏、应急池等安全防护设施，并加强管理。 -/
def norm_d1f860fe7ac5_16 : Norm := ⟨"交通运输和公路部门", "为临近保护区和穿越保护区的主要道路、桥梁，设置减速装置、防撞护栏、应急池等安全防护设施，并加强管理", .require⟩
theorem cases_d1f860fe7ac5_16 : Cases norm_d1f860fe7ac5_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生态环境主管部门应当定期对保护区、准保护区的环境状况和污染风险进行调查评估，筛查可能存在的污染风险因素，制定相应的风险防范措施并督促落实。 -/
def norm_d1f860fe7ac5_17 : Norm := ⟨"生态环境主管部门", "定期对保护区、准保护区的环境状况和污染风险进行调查评估，筛查可能存在的污染风险因素，制定相应的风险防范措施并督促落实", .require⟩
theorem cases_d1f860fe7ac5_17 : Cases norm_d1f860fe7ac5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生态环境主管部门应当加强保护区水质监测机构的质量管理，提高风险预警预报能力。 -/
def norm_d1f860fe7ac5_20 : Norm := ⟨"生态环境主管部门", "加强保护区水质监测机构的质量管理，提高风险预警预报能力", .require⟩
theorem cases_d1f860fe7ac5_20 : Cases norm_d1f860fe7ac5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　水行政管理部门应当做好水土保持状况和入库水量监测工作，合理调配水资源，优先保证饮用水的供应。 -/
def norm_d1f860fe7ac5_21 : Norm := ⟨"水行政管理部门", "做好水土保持状况和入库水量监测工作，合理调配水资源，优先保证饮用水的供应", .require⟩
theorem cases_d1f860fe7ac5_21 : Cases norm_d1f860fe7ac5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　生态环境和水行政等管理部门应当按照各自职责对保护区、准保护区进行巡查、督查，依法制止和处理影响水源安全的行为。 -/
def norm_d1f860fe7ac5_23 : Norm := ⟨"生态环境和水行政等管理部门", "按照各自职责对保护区、准保护区进行巡查、督查，依法制止和处理影响水源安全的行为", .require⟩
theorem cases_d1f860fe7ac5_23 : Cases norm_d1f860fe7ac5_23 .aligned .opposed := obligation _ _

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
-/
/- 原文节选　第十九条　公安机关交通管理部门应当将电动自行车登记的条件、程序、需提交的材料和申请表范本等向社会公布，并采取增设登记办理点、简化办理程序等方式，为车辆所有人办理登记提供便利。 -/
def norm_a5576143d476_19 : Norm := ⟨"公安机关交通管理部门", "将电动自行车登记的条件、程序、需提交的材料和申请表范本等向社会公布，并采取增设登记办理点、简化办理程序等方式，为车辆所有人办理登记提供便利", .require⟩
theorem cases_a5576143d476_19 : Cases norm_a5576143d476_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公安机关交通管理部门应当建立电动自行车登记管理信息平台，进行信息采集，实行档案管理。 -/
def norm_a5576143d476_20 : Norm := ⟨"公安机关交通管理部门", "建立电动自行车登记管理信息平台，进行信息采集，实行档案管理", .require⟩
theorem cases_a5576143d476_20 : Cases norm_a5576143d476_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当规范互联网租赁电动自行车发展，结合本市实际，制定具体管理办法。 -/
def norm_a5576143d476_28 : Norm := ⟨"市人民政府", "规范互联网租赁电动自行车发展，结合本市实际，制定具体管理办法", .require⟩
theorem cases_a5576143d476_28 : Cases norm_a5576143d476_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府应当根据本条例规定制定实施细则。 -/
def norm_a5576143d476_46 : Norm := ⟨"市人民政府", "根据本条例规定制定实施细则", .require⟩
theorem cases_a5576143d476_46 : Cases norm_a5576143d476_46 .aligned .opposed := obligation _ _

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
-/
/- 原文节选　第二十条　维护保养单位应当按照安全技术规范规定的内容和频次维护保养，对公众聚集场所的电梯、使用15年以上或者故障多发的电梯每10日至少维保一次。 -/
def norm_b33ce7ed29b7_20 : Norm := ⟨"维护保养单位", "按照安全技术规范规定的内容和频次维护保养，对公众聚集场所的电梯、使用15年以上或者故障多发的电梯每10日至少维保一次", .require⟩
theorem cases_b33ce7ed29b7_20 : Cases norm_b33ce7ed29b7_20 .aligned .opposed := obligation _ _

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
-/
/- 原文节选　第四条　市人民政府应当加强古镇保护和管理工作的领导和监督，并设立保护专项资金，用于古镇保护工作。 -/
def norm_f835dac31e6c_4 : Norm := ⟨"市人民政府", "加强古镇保护和管理工作的领导和监督，并设立保护专项资金，用于古镇保护工作", .require⟩
theorem cases_f835dac31e6c_4 : Cases norm_f835dac31e6c_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县人民政府应当依法组织编制古镇专项保护规划和保护详细规划。 -/
def norm_f835dac31e6c_7 : Norm := ⟨"县人民政府", "依法组织编制古镇专项保护规划和保护详细规划", .require⟩
theorem cases_f835dac31e6c_7 : Cases norm_f835dac31e6c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县人民政府应当加强古镇周边山体生态保护，开展植树造林，封山育林，做好护林防火，防止破坏植被景观行为的发生。 -/
def norm_f835dac31e6c_15 : Norm := ⟨"县人民政府", "加强古镇周边山体生态保护，开展植树造林，封山育林，做好护林防火，防止破坏植被景观行为的发生", .require⟩
theorem cases_f835dac31e6c_15 : Cases norm_f835dac31e6c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县人民政府应当统筹建设古镇污水垃圾处理设施，对污水垃圾进行集中处理。 -/
def norm_f835dac31e6c_16 : Norm := ⟨"县人民政府", "统筹建设古镇污水垃圾处理设施，对污水垃圾进行集中处理", .require⟩
theorem cases_f835dac31e6c_16 : Cases norm_f835dac31e6c_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县人民政府及相关主管部门应当总结研究古镇建造特点，为历史建筑保护责任人提供历史建筑修缮保护方面的信息、设计方案和技术指导。 -/
def norm_f835dac31e6c_22 : Norm := ⟨"县人民政府及相关主管部门", "总结研究古镇建造特点，为历史建筑保护责任人提供历史建筑修缮保护方面的信息、设计方案和技术指导", .require⟩
theorem cases_f835dac31e6c_22 : Cases norm_f835dac31e6c_22 .aligned .opposed := obligation _ _

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
-/
/- 原文节选　第十条　市人民政府应当根据国土空间规划、生态建设规划、环境保护规划和畜牧产业发展规划等，结合全市不同地域情况，制定禁牧总体规划。 -/
def norm_8d38ffc76a67_10 : Norm := ⟨"市人民政府", "根据国土空间规划、生态建设规划、环境保护规划和畜牧产业发展规划等，结合全市不同地域情况，制定禁牧总体规划", .require⟩
theorem cases_8d38ffc76a67_10 : Cases norm_8d38ffc76a67_10 .aligned .opposed := obligation _ _

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
-/
/- 原文节选　第八条　供热行政主管部门应当会同规划和自然资源、生态环境等部门，按照城乡统筹、科学配置、节能减排、远期与近期相结合的原则组织编制集中供热专项规划，报本级人民政府批准后实施。 -/
def norm_a3c4bd92e616_8 : Norm := ⟨"供热行政主管部门", "会同规划和自然资源、生态环境等部门，按照城乡统筹、科学配置、节能减排、远期与近期相结合的原则组织编制集中供热专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_a3c4bd92e616_8 : Cases norm_a3c4bd92e616_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　供热单位应当按照政府核定的价格和计费办法收取热费。 -/
def norm_a3c4bd92e616_21 : Norm := ⟨"供热单位", "按照政府核定的价格和计费办法收取热费", .require⟩
theorem cases_a3c4bd92e616_21 : Cases norm_a3c4bd92e616_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　供热行政主管部门应当推动供热领域智能化建设，建立供热信息监管平台，对供热单位的供热设施运行情况进行实时远程监控，实现热源、热网、换热站、热用户室温监测数据的综合应用和数据共享，协调处置供热突发事件。 -/
def norm_a3c4bd92e616_27 : Norm := ⟨"供热行政主管部门", "推动供热领域智能化建设，建立供热信息监管平台，对供热单位的供热设施运行情况进行实时远程监控，实现热源、热网、换热站、热用户室温监测数据的综合应用和数据共享，协调处置供热突发事件", .require⟩
theorem cases_a3c4bd92e616_27 : Cases norm_a3c4bd92e616_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　财政部门应当会同供热行政主管部门对供热单位实施年度绩效评价，评价结果作为发放供热政策性补贴资金的重要依据。 -/
def norm_a3c4bd92e616_28 : Norm := ⟨"财政部门", "会同供热行政主管部门对供热单位实施年度绩效评价，评价结果作为发放供热政策性补贴资金的重要依据", .require⟩
theorem cases_a3c4bd92e616_28 : Cases norm_a3c4bd92e616_28 .aligned .opposed := obligation _ _

end LocalLaw.Duty
