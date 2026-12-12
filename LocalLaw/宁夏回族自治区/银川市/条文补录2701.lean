import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第三条（节选）　市人民代表大会及其常务委员会制定地方性法规应当根据本市的具体情况和实际需要，体现和反映人民的意志和利益，
遵照依据核对
-/
def check_008ac7551bd8_3 : Rule := ⟨"市人民代表大会及其常务委员会制定地方性法规", .source, "根据", "本市的具体情况和实际需要", "体现和反映人民的意志和利益"⟩
theorem rule_008ac7551bd8_3 (e : Evidence) :
    review check_008ac7551bd8_3 e = .met ↔ fulfilled check_008ac7551bd8_3 e :=
  met_iff check_008ac7551bd8_3 e
example : tests check_008ac7551bd8_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第八条（节选）　各级绿化委员会每年应当根据国家规定及义务植树规划和年度计划，将义务植树的任务以义务植树通知书的形式下达到各单位。
遵照依据核对
-/
def check_dee6175aa738_8 : Rule := ⟨"各级绿化委员会每年", .source, "根据", "国家规定及义务植树规划和年度计划", "将义务植树的任务以义务植树通知书的形式下达到各单位"⟩
theorem rule_dee6175aa738_8 (e : Evidence) :
    review check_dee6175aa738_8 e = .met ↔ fulfilled check_dee6175aa738_8 e :=
  met_iff check_dee6175aa738_8 e
example : tests check_dee6175aa738_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第十条（节选）　机关、团体、企业事业单位及其他组织应当按照绿化委员会的安排，组织本单位的人员参加义务植树。
遵照依据核对
-/
def check_dee6175aa738_10 : Rule := ⟨"机关、团体、企业事业单位及其他组织", .source, "按照", "绿化委员会的安排", "组织本单位的人员参加义务植树"⟩
theorem rule_dee6175aa738_10 (e : Evidence) :
    review check_dee6175aa738_10 e = .met ↔ fulfilled check_dee6175aa738_10 e :=
  met_iff check_dee6175aa738_10 e
example : tests check_dee6175aa738_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第八条（节选）　公园周边建设工程应当与公园景观相协调，
协调关系核对
-/
def check_136b1c01fea5_8 : Rule := ⟨"公园周边建设工程", .relation, "与", "公园景观", "相协调"⟩
theorem rule_136b1c01fea5_8 (e : Evidence) :
    review check_136b1c01fea5_8 e = .met ↔ fulfilled check_136b1c01fea5_8 e :=
  met_iff check_136b1c01fea5_8 e
example : tests check_136b1c01fea5_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第十六条（节选）　新建公园的绿化用地比例应当根据公园的等级、类别，达到国家规定的标准，
遵照依据核对
-/
def check_136b1c01fea5_16 : Rule := ⟨"新建公园的绿化用地比例", .source, "根据", "公园的等级、类别", "达到国家规定的标准"⟩
theorem rule_136b1c01fea5_16 (e : Evidence) :
    review check_136b1c01fea5_16 e = .met ↔ fulfilled check_136b1c01fea5_16 e :=
  met_iff check_136b1c01fea5_16 e
example : tests check_136b1c01fea5_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第二十八条（节选）　市、县（市）区人民政府应当通过政策引导、资金扶持等方式，促进历史城区、历史文化街区、历史建筑、传统村落等名城保护对象的合理利用。
明示途径核对
-/
def check_c0619fd4103b_28 : Rule := ⟨"市、县（市）区人民政府", .means, "通过", "政策引导、资金扶持等方式", "促进历史城区、历史文化街区、历史建筑、传统村落等名城保护对象的合理利用"⟩
theorem rule_c0619fd4103b_28 (e : Evidence) :
    review check_c0619fd4103b_28 e = .met ↔ fulfilled check_c0619fd4103b_28 e :=
  met_iff check_c0619fd4103b_28 e
example : tests check_c0619fd4103b_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第三十一条（节选）　对历史建筑的合理利用应当与其历史价值、内部结构相适应，
适应关系核对
-/
def check_c0619fd4103b_31 : Rule := ⟨"对历史建筑的合理利用", .relation, "与", "其历史价值、内部结构", "相适应"⟩
theorem rule_c0619fd4103b_31 (e : Evidence) :
    review check_c0619fd4103b_31 e = .met ↔ fulfilled check_c0619fd4103b_31 e :=
  met_iff check_c0619fd4103b_31 e
example : tests check_c0619fd4103b_31 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第二十条（节选）　在噪声敏感建筑物集中区域内，改建、扩建工业企业的，应当采取有效措施防止工业噪声污染。
明示途径核对
-/
def check_7ce56fcc2d7c_20 : Rule := ⟨"在噪声敏感建筑物集中区域内，改建、扩建工业企业的，", .means, "采取", "有效措施", "防止工业噪声污染"⟩
theorem rule_7ce56fcc2d7c_20 (e : Evidence) :
    review check_7ce56fcc2d7c_20 e = .met ↔ fulfilled check_7ce56fcc2d7c_20 e :=
  met_iff check_7ce56fcc2d7c_20 e
example : tests check_7ce56fcc2d7c_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第三十五条（节选）　文化娱乐、体育、餐饮等场所经营管理者应当采取有效措施，使其边界噪声排放符合国家规定标准和有关法律法规、规章的要求，
明示途径核对
-/
def check_7ce56fcc2d7c_35 : Rule := ⟨"文化娱乐、体育、餐饮等场所经营管理者", .means, "采取", "有效措施", "使其边界噪声排放符合国家规定标准和有关法律法规、规章的要求"⟩
theorem rule_7ce56fcc2d7c_35 (e : Evidence) :
    review check_7ce56fcc2d7c_35 e = .met ↔ fulfilled check_7ce56fcc2d7c_35 e :=
  met_iff check_7ce56fcc2d7c_35 e
example : tests check_7ce56fcc2d7c_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第三十六条（节选）　商业经营场所和营业性文化娱乐场所安装使用空调器、冷却塔、风机、发电机、水泵、油烟净化器、变压器、锅炉、装卸设备、音响等可能产生噪声污染的设备、设施的，应当采取优化布局、集中排放、配置有效的噪声污染防治设施等措施，防止、减轻噪声污染。
明示途径核对
-/
def check_7ce56fcc2d7c_36 : Rule := ⟨"商业经营场所和营业性文化娱乐场所安装使用空调器、冷却塔、风机、发电机、水泵、油烟净化器、变压器、锅炉、装卸设备、音响等可能产生噪声污染的设备、设施的，", .means, "采取", "优化布局、集中排放、配置有效的噪声污染防治设施等措施", "防止、减轻噪声污染"⟩
theorem rule_7ce56fcc2d7c_36 (e : Evidence) :
    review check_7ce56fcc2d7c_36 e = .met ↔ fulfilled check_7ce56fcc2d7c_36 e :=
  met_iff check_7ce56fcc2d7c_36 e
example : tests check_7ce56fcc2d7c_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第四十三条（节选）　物业服务人从事树木草坪修剪、设施维护维修，应当采取降低噪声、调整作业时间等有效措施，防止噪声污染。
明示途径核对
-/
def check_7ce56fcc2d7c_43 : Rule := ⟨"物业服务人从事树木草坪修剪、设施维护维修，", .means, "采取", "降低噪声、调整作业时间等有效措施", "防止噪声污染"⟩
theorem rule_7ce56fcc2d7c_43 (e : Evidence) :
    review check_7ce56fcc2d7c_43 e = .met ↔ fulfilled check_7ce56fcc2d7c_43 e :=
  met_iff check_7ce56fcc2d7c_43 e
example : tests check_7ce56fcc2d7c_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第二十六条（节选）　室内温度不合格天数内，不属于热用户责任的采暖费按百分之五十计收，同时供热单位应当采取措施，保证供热温度达到规定标准。
明示途径核对
-/
def check_7643bc850a98_26 : Rule := ⟨"室内温度不合格天数内，不属于热用户责任的采暖费按百分之五十计收，同时供热单位", .means, "采取", "措施", "保证供热温度达到规定标准"⟩
theorem rule_7643bc850a98_26 (e : Evidence) :
    review check_7643bc850a98_26 e = .met ↔ fulfilled check_7643bc850a98_26 e :=
  met_iff check_7643bc850a98_26 e
example : tests check_7643bc850a98_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第十九条（节选）　城市中的照明、供电、给排水、供气、供热、道路路面、路牙、通讯、园林绿化、环境卫生、城市雕塑、防洪、防震等市政公用设施应当与周围环境相协调，
协调关系核对
-/
def check_0375b653bad7_19 : Rule := ⟨"城市中的照明、供电、给排水、供气、供热、道路路面、路牙、通讯、园林绿化、环境卫生、城市雕塑、防洪、防震等市政公用设施", .relation, "与", "周围环境", "相协调"⟩
theorem rule_0375b653bad7_19 (e : Evidence) :
    review check_0375b653bad7_19 e = .met ↔ fulfilled check_0375b653bad7_19 e :=
  met_iff check_0375b653bad7_19 e
example : tests check_0375b653bad7_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第五条（节选）　进行城市绿化建设，应当根据城市自然特点和防治环境污染、防灾避险、满足市民休闲娱乐等需要，因地制宜，
遵照依据核对
-/
def check_9a474c6cf8a8_5 : Rule := ⟨"进行城市绿化建设，", .source, "根据", "城市自然特点和防治环境污染、防灾避险、满足市民休闲娱乐等需要", "因地制宜"⟩
theorem rule_9a474c6cf8a8_5 (e : Evidence) :
    review check_9a474c6cf8a8_5 e = .met ↔ fulfilled check_9a474c6cf8a8_5 e :=
  met_iff check_9a474c6cf8a8_5 e
example : tests check_9a474c6cf8a8_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第五条（节选）　户外广告设置应当根据城市的容貌、格局、城市规划确定的区域功能、道路特点等统一规划，整体设计，
遵照依据核对
-/
def check_eb1a1ed4a351_5 : Rule := ⟨"户外广告设置", .source, "根据", "城市的容貌、格局、城市规划确定的区域功能、道路特点等统一规划", "整体设计"⟩
theorem rule_eb1a1ed4a351_5 (e : Evidence) :
    review check_eb1a1ed4a351_5 e = .met ↔ fulfilled check_eb1a1ed4a351_5 e :=
  met_iff check_eb1a1ed4a351_5 e
example : tests check_eb1a1ed4a351_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第二十二条（节选）　旅游景区（点）应当按照国家和自治区有关规定，对未成年人及全日制在校学生、老年人、残疾人、伤残军人、现役军人，
遵照依据核对
-/
def check_1f28022bcdd8_22 : Rule := ⟨"旅游景区（点）", .source, "按照", "国家和自治区有关规定", "对未成年人及全日制在校学生、老年人、残疾人、伤残军人、现役军人"⟩
theorem rule_1f28022bcdd8_22 (e : Evidence) :
    review check_1f28022bcdd8_22 e = .met ↔ fulfilled check_1f28022bcdd8_22 e :=
  met_iff check_1f28022bcdd8_22 e
example : tests check_1f28022bcdd8_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第十三条（节选）　智慧城市发展总体规划确定设置智慧城市信息基础设施的建筑物、构筑物和公共设施，政府投资建设的项目应当按照相关建设设计标准，预留所需的机房、电源、管道和空间。
遵照依据核对
-/
def check_92b08fe211a7_13 : Rule := ⟨"智慧城市发展总体规划确定设置智慧城市信息基础设施的建筑物、构筑物和公共设施，政府投资建设的项目", .source, "按照", "相关建设设计标准", "预留所需的机房、电源、管道和空间"⟩
theorem rule_92b08fe211a7_13 (e : Evidence) :
    review check_92b08fe211a7_13 e = .met ↔ fulfilled check_92b08fe211a7_13 e :=
  met_iff check_92b08fe211a7_13 e
example : tests check_92b08fe211a7_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第十三条（节选）　市、县（市、区）人民政府应当采取措施，加强河流、湖泊、水库、河道、沟道、渠道、湿地和自然植被的保护，
明示途径核对
-/
def check_7a952116babf_13 : Rule := ⟨"市、县（市、区）人民政府", .means, "采取", "措施", "加强河流、湖泊、水库、河道、沟道、渠道、湿地和自然植被的保护"⟩
theorem rule_7a952116babf_13 (e : Evidence) :
    review check_7a952116babf_13 e = .met ↔ fulfilled check_7a952116babf_13 e :=
  met_iff check_7a952116babf_13 e
example : tests check_7a952116babf_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第二十二条（节选）　市、县（市、区）人民政府水行政主管部门应当按照耕地和永久基本农田、生态保护红线、城镇开发边界划定范围，严格管理河流、湖泊、水库、河道、沟道、渠道等水域岸线。
遵照依据核对
-/
def check_7a952116babf_22 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .source, "按照", "耕地和永久基本农田、生态保护红线、城镇开发边界划定范围", "严格管理河流、湖泊、水库、河道、沟道、渠道等水域岸线"⟩
theorem rule_7a952116babf_22 (e : Evidence) :
    review check_7a952116babf_22 e = .met ↔ fulfilled check_7a952116babf_22 e :=
  met_iff check_7a952116babf_22 e
example : tests check_7a952116babf_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第八条（节选）　建设单位、设计单位和施工单位应当按照有关规定和标准设置电梯、修建电梯井道、机房、底坑等与电梯使用安全相关的建筑物、附属设施。
遵照依据核对
-/
def check_5d1210f9f77a_8 : Rule := ⟨"建设单位、设计单位和施工单位", .source, "按照", "有关规定和标准", "设置电梯、修建电梯井道、机房、底坑等与电梯使用安全相关的建筑物、附属设施"⟩
theorem rule_5d1210f9f77a_8 (e : Evidence) :
    review check_5d1210f9f77a_8 e = .met ↔ fulfilled check_5d1210f9f77a_8 e :=
  met_iff check_5d1210f9f77a_8 e
example : tests check_5d1210f9f77a_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
