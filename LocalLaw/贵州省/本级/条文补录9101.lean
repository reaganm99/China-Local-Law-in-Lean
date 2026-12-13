import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第二十四条（节选）　适龄儿童、少年父母或者其他法定监护人应当切实履行监护责任，防止被监护人辍学。
义务履行逐份记录核对
-/
def check_a3325c4dc336_24 : Rule :=
  ⟨"适龄儿童、少年父母或者其他法定监护人", .duty, "切实履行监护责任，防止被监护人辍学"⟩
theorem rule_a3325c4dc336_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_a3325c4dc336_24 s allSeen xs = positive check_a3325c4dc336_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a3325c4dc336_24 x) ∧
    (review check_a3325c4dc336_24 s allSeen xs = negative check_a3325c4dc336_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a3325c4dc336_24 xs = .no) :=
  ⟨positive_iff check_a3325c4dc336_24 s allSeen xs, negative_iff check_a3325c4dc336_24 s allSeen xs⟩
example : tests check_a3325c4dc336_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第三十三条（节选）　施工单位应当按照标准化工作要求，在高速公路建设工程中采用工地标准化、施工标准化和管理标准化的组织方式和施工流程。
义务履行逐份记录核对
-/
def check_847767d81c15_33 : Rule :=
  ⟨"施工单位", .duty, "按照标准化工作要求，在高速公路建设工程中采用工地标准化、施工标准化和管理标准化的组织方式和施工流程"⟩
theorem rule_847767d81c15_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_847767d81c15_33 s allSeen xs = positive check_847767d81c15_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_847767d81c15_33 x) ∧
    (review check_847767d81c15_33 s allSeen xs = negative check_847767d81c15_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_847767d81c15_33 xs = .no) :=
  ⟨positive_iff check_847767d81c15_33 s allSeen xs, negative_iff check_847767d81c15_33 s allSeen xs⟩
example : tests check_847767d81c15_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第二十三条（节选）　企业可以通过公平竞争，独立或者与其他单位和合作者联合承担政府组织实施的科技研究开发和科技成果转化项目。
可选行为逐份记录核对
-/
def check_cbe903034ad2_23 : Rule :=
  ⟨"企业", .permission, "通过公平竞争，独立或者与其他单位和合作者联合承担政府组织实施的科技研究开发和科技成果转化项目"⟩
theorem rule_cbe903034ad2_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_cbe903034ad2_23 s allSeen xs = positive check_cbe903034ad2_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cbe903034ad2_23 x) ∧
    (review check_cbe903034ad2_23 s allSeen xs = negative check_cbe903034ad2_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cbe903034ad2_23 xs = .no) :=
  ⟨positive_iff check_cbe903034ad2_23 s allSeen xs, negative_iff check_cbe903034ad2_23 s allSeen xs⟩
example : tests check_cbe903034ad2_23 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第三十条（节选）　公共服务企业、事业单位应当准确、及时和全面地提供与人民群众生活相关的信息服务，逐步通过信息化手段开展业务办理、费用收缴、服务预订等便民服务。
义务履行逐份记录核对
-/
def check_ad01ba2e01b0_30 : Rule :=
  ⟨"公共服务企业、事业单位", .duty, "准确、及时和全面地提供与人民群众生活相关的信息服务，逐步通过信息化手段开展业务办理、费用收缴、服务预订等便民服务"⟩
theorem rule_ad01ba2e01b0_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_ad01ba2e01b0_30 s allSeen xs = positive check_ad01ba2e01b0_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ad01ba2e01b0_30 x) ∧
    (review check_ad01ba2e01b0_30 s allSeen xs = negative check_ad01ba2e01b0_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ad01ba2e01b0_30 xs = .no) :=
  ⟨positive_iff check_ad01ba2e01b0_30 s allSeen xs, negative_iff check_ad01ba2e01b0_30 s allSeen xs⟩
example : tests check_ad01ba2e01b0_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第三十五条（节选）　省人民政府可以根据本条例制定具体办法。
可选行为逐份记录核对
-/
def check_ab3ae86e2ad9_35 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定具体办法"⟩
theorem rule_ab3ae86e2ad9_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_ab3ae86e2ad9_35 s allSeen xs = positive check_ab3ae86e2ad9_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ab3ae86e2ad9_35 x) ∧
    (review check_ab3ae86e2ad9_35 s allSeen xs = negative check_ab3ae86e2ad9_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ab3ae86e2ad9_35 xs = .no) :=
  ⟨positive_iff check_ab3ae86e2ad9_35 s allSeen xs, negative_iff check_ab3ae86e2ad9_35 s allSeen xs⟩
example : tests check_ab3ae86e2ad9_35 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第六条（节选）　市、州人民政府和地区行政公署、县级人民政府应当结合本地实际制定耕地耕作层保护相关规定和政策措施，鼓励占用耕地的单位将所占用耕地耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良。
义务履行逐份记录核对
-/
def check_02ae5f3ccc9d_6 : Rule :=
  ⟨"市、州人民政府和地区行政公署、县级人民政府", .duty, "结合本地实际制定耕地耕作层保护相关规定和政策措施，鼓励占用耕地的单位将所占用耕地耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良"⟩
theorem rule_02ae5f3ccc9d_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_02ae5f3ccc9d_6 s allSeen xs = positive check_02ae5f3ccc9d_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_02ae5f3ccc9d_6 x) ∧
    (review check_02ae5f3ccc9d_6 s allSeen xs = negative check_02ae5f3ccc9d_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_02ae5f3ccc9d_6 xs = .no) :=
  ⟨positive_iff check_02ae5f3ccc9d_6 s allSeen xs, negative_iff check_02ae5f3ccc9d_6 s allSeen xs⟩
example : tests check_02ae5f3ccc9d_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第二十五条（节选）　地质遗迹保护区、地质公园管理机构应当有专业技术人员负责地质遗迹保护工作。
义务履行逐份记录核对
-/
def check_fcf593e694bf_25 : Rule :=
  ⟨"地质遗迹保护区、地质公园管理机构", .duty, "有专业技术人员负责地质遗迹保护工作"⟩
theorem rule_fcf593e694bf_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_fcf593e694bf_25 s allSeen xs = positive check_fcf593e694bf_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fcf593e694bf_25 x) ∧
    (review check_fcf593e694bf_25 s allSeen xs = negative check_fcf593e694bf_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fcf593e694bf_25 xs = .no) :=
  ⟨positive_iff check_fcf593e694bf_25 s allSeen xs, negative_iff check_fcf593e694bf_25 s allSeen xs⟩
example : tests check_fcf593e694bf_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第二十七条（节选）　房地产开发企业、房地产经纪机构应当在商品房销售场所公示房地产开发企业资质证书、房地产经纪机构备案证明、商品房预售许可证、经批准的房地产开发项目修建性详细规划图以及临时管理规约、前期物业服务合同、商品房买卖合同示范文本等资料。
义务履行逐份记录核对
-/
def check_ccc6e08697fc_27 : Rule :=
  ⟨"房地产开发企业、房地产经纪机构", .duty, "在商品房销售场所公示房地产开发企业资质证书、房地产经纪机构备案证明、商品房预售许可证、经批准的房地产开发项目修建性详细规划图以及临时管理规约、前期物业服务合同、商品房买卖合同示范文本等资料"⟩
theorem rule_ccc6e08697fc_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_ccc6e08697fc_27 s allSeen xs = positive check_ccc6e08697fc_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ccc6e08697fc_27 x) ∧
    (review check_ccc6e08697fc_27 s allSeen xs = negative check_ccc6e08697fc_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ccc6e08697fc_27 xs = .no) :=
  ⟨positive_iff check_ccc6e08697fc_27 s allSeen xs, negative_iff check_ccc6e08697fc_27 s allSeen xs⟩
example : tests check_ccc6e08697fc_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第十七条（节选）　安顺市及安顺屯堡所在地县(区)、乡(镇)人民政府应当结合新农村建设，做好村寨规划和建设，逐步改善屯堡居民的居住生活条件。
义务履行逐份记录核对
-/
def check_f0a9db752601_17 : Rule :=
  ⟨"安顺市及安顺屯堡所在地县(区)、乡(镇)人民政府", .duty, "结合新农村建设，做好村寨规划和建设，逐步改善屯堡居民的居住生活条件"⟩
theorem rule_f0a9db752601_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_f0a9db752601_17 s allSeen xs = positive check_f0a9db752601_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f0a9db752601_17 x) ∧
    (review check_f0a9db752601_17 s allSeen xs = negative check_f0a9db752601_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f0a9db752601_17 xs = .no) :=
  ⟨positive_iff check_f0a9db752601_17 s allSeen xs, negative_iff check_f0a9db752601_17 s allSeen xs⟩
example : tests check_f0a9db752601_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第五条（节选）　代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_e614d2d8eabb_5 : Rule :=
  ⟨"代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_e614d2d8eabb_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_e614d2d8eabb_5 s allSeen xs = positive check_e614d2d8eabb_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e614d2d8eabb_5 x) ∧
    (review check_e614d2d8eabb_5 s allSeen xs = negative check_e614d2d8eabb_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e614d2d8eabb_5 xs = .no) :=
  ⟨positive_iff check_e614d2d8eabb_5 s allSeen xs, negative_iff check_e614d2d8eabb_5 s allSeen xs⟩
example : tests check_e614d2d8eabb_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第八条（节选）　工会、共产主义青年团、残疾人联合会等群团组织应当在各自的工作范围内，做好维护妇女权益的工作。
义务履行逐份记录核对
-/
def check_8c87335f528a_8 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会等群团组织", .duty, "在各自的工作范围内，做好维护妇女权益的工作"⟩
theorem rule_8c87335f528a_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_8c87335f528a_8 s allSeen xs = positive check_8c87335f528a_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8c87335f528a_8 x) ∧
    (review check_8c87335f528a_8 s allSeen xs = negative check_8c87335f528a_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8c87335f528a_8 xs = .no) :=
  ⟨positive_iff check_8c87335f528a_8 s allSeen xs, negative_iff check_8c87335f528a_8 s allSeen xs⟩
example : tests check_8c87335f528a_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第五条（节选）　大中专院校应当以促进学生就业为导向，引导学生树立正确的就业观念，提高学生就业、创业能力。
义务履行逐份记录核对
-/
def check_4517c8e3a9c4_5 : Rule :=
  ⟨"大中专院校", .duty, "以促进学生就业为导向，引导学生树立正确的就业观念，提高学生就业、创业能力"⟩
theorem rule_4517c8e3a9c4_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_4517c8e3a9c4_5 s allSeen xs = positive check_4517c8e3a9c4_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4517c8e3a9c4_5 x) ∧
    (review check_4517c8e3a9c4_5 s allSeen xs = negative check_4517c8e3a9c4_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4517c8e3a9c4_5 xs = .no) :=
  ⟨positive_iff check_4517c8e3a9c4_5 s allSeen xs, negative_iff check_4517c8e3a9c4_5 s allSeen xs⟩
example : tests check_4517c8e3a9c4_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第三十条（节选）　招标人应当按照招标文件规定的时间、地点开标。
义务履行逐份记录核对
-/
def check_f3c80488bb5b_30 : Rule :=
  ⟨"招标人", .duty, "按照招标文件规定的时间、地点开标"⟩
theorem rule_f3c80488bb5b_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_f3c80488bb5b_30 s allSeen xs = positive check_f3c80488bb5b_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f3c80488bb5b_30 x) ∧
    (review check_f3c80488bb5b_30 s allSeen xs = negative check_f3c80488bb5b_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f3c80488bb5b_30 xs = .no) :=
  ⟨positive_iff check_f3c80488bb5b_30 s allSeen xs, negative_iff check_f3c80488bb5b_30 s allSeen xs⟩
example : tests check_f3c80488bb5b_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第十条（节选）　各级人民政府及其教育行政部门、学校主管部门、学校及其他教育机构，应当逐步为教师提供符合国家标准的设施设备、图书资料以及其他必需的教育教学用品。
义务履行逐份记录核对
-/
def check_94309a0da2f0_10 : Rule :=
  ⟨"各级人民政府及其教育行政部门、学校主管部门、学校及其他教育机构", .duty, "逐步为教师提供符合国家标准的设施设备、图书资料以及其他必需的教育教学用品"⟩
theorem rule_94309a0da2f0_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_94309a0da2f0_10 s allSeen xs = positive check_94309a0da2f0_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_94309a0da2f0_10 x) ∧
    (review check_94309a0da2f0_10 s allSeen xs = negative check_94309a0da2f0_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_94309a0da2f0_10 xs = .no) :=
  ⟨positive_iff check_94309a0da2f0_10 s allSeen xs, negative_iff check_94309a0da2f0_10 s allSeen xs⟩
example : tests check_94309a0da2f0_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第十六条（节选）　学校或者其他教育机构应当按照教师编制标准、教师职务结构比例设置教师职务。
义务履行逐份记录核对
-/
def check_94309a0da2f0_16 : Rule :=
  ⟨"学校或者其他教育机构", .duty, "按照教师编制标准、教师职务结构比例设置教师职务"⟩
theorem rule_94309a0da2f0_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_94309a0da2f0_16 s allSeen xs = positive check_94309a0da2f0_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_94309a0da2f0_16 x) ∧
    (review check_94309a0da2f0_16 s allSeen xs = negative check_94309a0da2f0_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_94309a0da2f0_16 xs = .no) :=
  ⟨positive_iff check_94309a0da2f0_16 s allSeen xs, negative_iff check_94309a0da2f0_16 s allSeen xs⟩
example : tests check_94309a0da2f0_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第四十七条（节选）　文化和旅游、新闻出版、广播电视、电影、通信管理等部门应当严格影视和各种出版物审查制度，加强对传媒行业的监督和指导，加强对互联网上网服务场所、网络运营商、网络阅读平台的监督管理。
义务履行逐份记录核对
-/
def check_89d8fa268aac_47 : Rule :=
  ⟨"文化和旅游、新闻出版、广播电视、电影、通信管理等部门", .duty, "严格影视和各种出版物审查制度，加强对传媒行业的监督和指导，加强对互联网上网服务场所、网络运营商、网络阅读平台的监督管理"⟩
theorem rule_89d8fa268aac_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_89d8fa268aac_47 s allSeen xs = positive check_89d8fa268aac_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_89d8fa268aac_47 x) ∧
    (review check_89d8fa268aac_47 s allSeen xs = negative check_89d8fa268aac_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_89d8fa268aac_47 xs = .no) :=
  ⟨positive_iff check_89d8fa268aac_47 s allSeen xs, negative_iff check_89d8fa268aac_47 s allSeen xs⟩
example : tests check_89d8fa268aac_47 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第二十四条（节选）　幼儿园、中小学、中等职业学校应当成立家长学校，定期组织家长开展家庭教育信息交流、指导服务与实践活动。
义务履行逐份记录核对
-/
def check_fa3cc8e38677_24 : Rule :=
  ⟨"幼儿园、中小学、中等职业学校", .duty, "成立家长学校，定期组织家长开展家庭教育信息交流、指导服务与实践活动"⟩
theorem rule_fa3cc8e38677_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_fa3cc8e38677_24 s allSeen xs = positive check_fa3cc8e38677_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fa3cc8e38677_24 x) ∧
    (review check_fa3cc8e38677_24 s allSeen xs = negative check_fa3cc8e38677_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fa3cc8e38677_24 xs = .no) :=
  ⟨positive_iff check_fa3cc8e38677_24 s allSeen xs, negative_iff check_fa3cc8e38677_24 s allSeen xs⟩
example : tests check_fa3cc8e38677_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第十四条（节选）　档案主管部门、档案馆和机关、团体、企业事业单位以及其他组织应当为档案工作人员的教育培训、职称评审、岗位聘用等创造条件，不断提高档案工作人员的专业知识水平和业务能力。
义务履行逐份记录核对
-/
def check_97a7792f7b11_14 : Rule :=
  ⟨"档案主管部门、档案馆和机关、团体、企业事业单位以及其他组织", .duty, "为档案工作人员的教育培训、职称评审、岗位聘用等创造条件，不断提高档案工作人员的专业知识水平和业务能力"⟩
theorem rule_97a7792f7b11_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_97a7792f7b11_14 s allSeen xs = positive check_97a7792f7b11_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97a7792f7b11_14 x) ∧
    (review check_97a7792f7b11_14 s allSeen xs = negative check_97a7792f7b11_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97a7792f7b11_14 xs = .no) :=
  ⟨positive_iff check_97a7792f7b11_14 s allSeen xs, negative_iff check_97a7792f7b11_14 s allSeen xs⟩
example : tests check_97a7792f7b11_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第十三条（节选）　法律援助机构应当综合律师政治素质、业务能力、执业年限等确定值班律师人选，建立值班律师名册或者值班律师库。
义务履行逐份记录核对
-/
def check_be512f61fbd4_13 : Rule :=
  ⟨"法律援助机构", .duty, "综合律师政治素质、业务能力、执业年限等确定值班律师人选，建立值班律师名册或者值班律师库"⟩
theorem rule_be512f61fbd4_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_be512f61fbd4_13 s allSeen xs = positive check_be512f61fbd4_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_be512f61fbd4_13 x) ∧
    (review check_be512f61fbd4_13 s allSeen xs = negative check_be512f61fbd4_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_be512f61fbd4_13 xs = .no) :=
  ⟨positive_iff check_be512f61fbd4_13 s allSeen xs, negative_iff check_be512f61fbd4_13 s allSeen xs⟩
example : tests check_be512f61fbd4_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第六条（节选）　乡级人民政府、街道办事处、机关、团体、企业事业单位、村（居）民委员会和其他组织，应当设立爱卫会或者指定人员负责本辖区、本单位的爱国卫生日常工作。
义务履行逐份记录核对
-/
def check_75633743746a_6 : Rule :=
  ⟨"乡级人民政府、街道办事处、机关、团体、企业事业单位、村（居）民委员会和其他组织", .duty, "设立爱卫会或者指定人员负责本辖区、本单位的爱国卫生日常工作"⟩
theorem rule_75633743746a_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_75633743746a_6 s allSeen xs = positive check_75633743746a_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_75633743746a_6 x) ∧
    (review check_75633743746a_6 s allSeen xs = negative check_75633743746a_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_75633743746a_6 xs = .no) :=
  ⟨positive_iff check_75633743746a_6 s allSeen xs, negative_iff check_75633743746a_6 s allSeen xs⟩
example : tests check_75633743746a_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第十五条（节选）　各级爱卫会和卫生行政部门应当有计划地建设健康教育专业网络；
义务履行逐份记录核对
-/
def check_75633743746a_15 : Rule :=
  ⟨"各级爱卫会和卫生行政部门", .duty, "有计划地建设健康教育专业网络"⟩
theorem rule_75633743746a_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_75633743746a_15 s allSeen xs = positive check_75633743746a_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_75633743746a_15 x) ∧
    (review check_75633743746a_15 s allSeen xs = negative check_75633743746a_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_75633743746a_15 xs = .no) :=
  ⟨positive_iff check_75633743746a_15 s allSeen xs, negative_iff check_75633743746a_15 s allSeen xs⟩
example : tests check_75633743746a_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第二十二条（节选）　市、州以上人民政府发展改革部门应当制定并公布信用信息共享平台服务规范，通过信用门户网站、国家企业信用信息公示系统、手机移动客户端等多种途径，无偿提供社会信用信息查询服务。
义务履行逐份记录核对
-/
def check_12718b360098_22 : Rule :=
  ⟨"市、州以上人民政府发展改革部门", .duty, "制定并公布信用信息共享平台服务规范，通过信用门户网站、国家企业信用信息公示系统、手机移动客户端等多种途径，无偿提供社会信用信息查询服务"⟩
theorem rule_12718b360098_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_12718b360098_22 s allSeen xs = positive check_12718b360098_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_12718b360098_22 x) ∧
    (review check_12718b360098_22 s allSeen xs = negative check_12718b360098_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_12718b360098_22 xs = .no) :=
  ⟨positive_iff check_12718b360098_22 s allSeen xs, negative_iff check_12718b360098_22 s allSeen xs⟩
example : tests check_12718b360098_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第十三条（节选）　各级人民政府、有关部门和单位应当深入企业、农村、机关、校园、社区、军营、网络等开展社会科学普及工作。
义务履行逐份记录核对
-/
def check_fe6b11dfd193_13 : Rule :=
  ⟨"各级人民政府、有关部门和单位", .duty, "深入企业、农村、机关、校园、社区、军营、网络等开展社会科学普及工作"⟩
theorem rule_fe6b11dfd193_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_fe6b11dfd193_13 s allSeen xs = positive check_fe6b11dfd193_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fe6b11dfd193_13 x) ∧
    (review check_fe6b11dfd193_13 s allSeen xs = negative check_fe6b11dfd193_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fe6b11dfd193_13 xs = .no) :=
  ⟨positive_iff check_fe6b11dfd193_13 s allSeen xs, negative_iff check_fe6b11dfd193_13 s allSeen xs⟩
example : tests check_fe6b11dfd193_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第二十八条（节选）　党校（行政学院）、干部学院、社会主义学院、团校等干部教育培训机构应当依托红色资源设置教学课程，开展现场教学。
义务履行逐份记录核对
-/
def check_de3c6091d0b1_28 : Rule :=
  ⟨"党校（行政学院）、干部学院、社会主义学院、团校等干部教育培训机构", .duty, "依托红色资源设置教学课程，开展现场教学"⟩
theorem rule_de3c6091d0b1_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_de3c6091d0b1_28 s allSeen xs = positive check_de3c6091d0b1_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_de3c6091d0b1_28 x) ∧
    (review check_de3c6091d0b1_28 s allSeen xs = negative check_de3c6091d0b1_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_de3c6091d0b1_28 xs = .no) :=
  ⟨positive_iff check_de3c6091d0b1_28 s allSeen xs, negative_iff check_de3c6091d0b1_28 s allSeen xs⟩
example : tests check_de3c6091d0b1_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第三十六条（节选）　省人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_e9f8a6ff89a5_36 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_e9f8a6ff89a5_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_e9f8a6ff89a5_36 s allSeen xs = positive check_e9f8a6ff89a5_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e9f8a6ff89a5_36 x) ∧
    (review check_e9f8a6ff89a5_36 s allSeen xs = negative check_e9f8a6ff89a5_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e9f8a6ff89a5_36 xs = .no) :=
  ⟨positive_iff check_e9f8a6ff89a5_36 s allSeen xs, negative_iff check_e9f8a6ff89a5_36 s allSeen xs⟩
example : tests check_e9f8a6ff89a5_36 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第二十四条（节选）　地震活动带、地质构造断裂带等地震易发区的县级以上人民政府应当在科学评估的基础上，合理规划工程建设，提高抗震防灾能力。
义务履行逐份记录核对
-/
def check_46c6e8b741f1_24 : Rule :=
  ⟨"地震活动带、地质构造断裂带等地震易发区的县级以上人民政府", .duty, "在科学评估的基础上，合理规划工程建设，提高抗震防灾能力"⟩
theorem rule_46c6e8b741f1_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_46c6e8b741f1_24 s allSeen xs = positive check_46c6e8b741f1_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_46c6e8b741f1_24 x) ∧
    (review check_46c6e8b741f1_24 s allSeen xs = negative check_46c6e8b741f1_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_46c6e8b741f1_24 xs = .no) :=
  ⟨positive_iff check_46c6e8b741f1_24 s allSeen xs, negative_iff check_46c6e8b741f1_24 s allSeen xs⟩
example : tests check_46c6e8b741f1_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第三十六条（节选）　客运站经营者或者客运经营者应当向服务对象出具道路运输客票。
义务履行逐份记录核对
-/
def check_af7c70afe5e8_36 : Rule :=
  ⟨"客运站经营者或者客运经营者", .duty, "向服务对象出具道路运输客票"⟩
theorem rule_af7c70afe5e8_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_af7c70afe5e8_36 s allSeen xs = positive check_af7c70afe5e8_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_af7c70afe5e8_36 x) ∧
    (review check_af7c70afe5e8_36 s allSeen xs = negative check_af7c70afe5e8_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_af7c70afe5e8_36 xs = .no) :=
  ⟨positive_iff check_af7c70afe5e8_36 s allSeen xs, negative_iff check_af7c70afe5e8_36 s allSeen xs⟩
example : tests check_af7c70afe5e8_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第三十七条（节选）　县级以上人民政府财政、审计部门应当在本级人民代表大会常务委员会会议举行的30日前，向本级人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构通报本级决算草案编制情况、对本级预算执行和其他财政收支以及决算草案审计情况，并提交决算草案及审计工作报告有关材料。
义务履行逐份记录核对
-/
def check_143ab9313683_37 : Rule :=
  ⟨"县级以上人民政府财政、审计部门", .duty, "在本级人民代表大会常务委员会会议举行的30日前，向本级人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构通报本级决算草案编制情况、对本级预算执行和其他财政收支以及决算草案审计情况，并提交决算草案及审计工作报告有关材料"⟩
theorem rule_143ab9313683_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_143ab9313683_37 s allSeen xs = positive check_143ab9313683_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_143ab9313683_37 x) ∧
    (review check_143ab9313683_37 s allSeen xs = negative check_143ab9313683_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_143ab9313683_37 xs = .no) :=
  ⟨positive_iff check_143ab9313683_37 s allSeen xs, negative_iff check_143ab9313683_37 s allSeen xs⟩
example : tests check_143ab9313683_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第二十五条（节选）　企业、科研机构、高等院校、政府相关部门应当给予支持。
义务履行逐份记录核对
-/
def check_bb0aaecca007_25 : Rule :=
  ⟨"企业、科研机构、高等院校、政府相关部门", .duty, "给予支持"⟩
theorem rule_bb0aaecca007_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_bb0aaecca007_25 s allSeen xs = positive check_bb0aaecca007_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bb0aaecca007_25 x) ∧
    (review check_bb0aaecca007_25 s allSeen xs = negative check_bb0aaecca007_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bb0aaecca007_25 xs = .no) :=
  ⟨positive_iff check_bb0aaecca007_25 s allSeen xs, negative_iff check_bb0aaecca007_25 s allSeen xs⟩
example : tests check_bb0aaecca007_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
