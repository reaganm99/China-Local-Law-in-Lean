import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第十八条（节选）　专项保护规划应当与国土空间总体规划相衔接，
衔接关系核对
-/
def check_35a9ae37604f_18 : Rule := ⟨"专项保护规划", .relation, "与", "国土空间总体规划", "相衔接"⟩
theorem rule_35a9ae37604f_18 (e : Evidence) :
    review check_35a9ae37604f_18 e = .met ↔ fulfilled check_35a9ae37604f_18 e :=
  met_iff check_35a9ae37604f_18 e
example : tests check_35a9ae37604f_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第四条（节选）　制定地方性法规应当根据本市行政区域的具体情况和实际需要，突出地方特色。
遵照依据核对
-/
def check_578ea3df8164_4 : Rule := ⟨"制定地方性法规", .source, "根据", "本市行政区域的具体情况和实际需要", "突出地方特色"⟩
theorem rule_578ea3df8164_4 (e : Evidence) :
    review check_578ea3df8164_4 e = .met ↔ fulfilled check_578ea3df8164_4 e :=
  met_iff check_578ea3df8164_4 e
example : tests check_578ea3df8164_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第十三条（节选）　立法建议项目应当采用书面形式，主要内容包括项目的名称，
明示途径核对
-/
def check_578ea3df8164_13 : Rule := ⟨"立法建议项目", .means, "采用", "书面形式", "主要内容包括项目的名称"⟩
theorem rule_578ea3df8164_13 (e : Evidence) :
    review check_578ea3df8164_13 e = .met ↔ fulfilled check_578ea3df8164_13 e :=
  met_iff check_578ea3df8164_13 e
example : tests check_578ea3df8164_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第三条（节选）　发展改革、规划、水、国土资源、环保、卫生、技术监督、工商、价格等行政主管部门，应当按照各自的职权范围，做好城市供水管理工作。
遵照依据核对
-/
def check_fa176c358cbc_3 : Rule := ⟨"发展改革、规划、水、国土资源、环保、卫生、技术监督、工商、价格等行政主管部门，", .source, "按照", "各自的职权范围", "做好城市供水管理工作"⟩
theorem rule_fa176c358cbc_3 (e : Evidence) :
    review check_fa176c358cbc_3 e = .met ↔ fulfilled check_fa176c358cbc_3 e :=
  met_iff check_fa176c358cbc_3 e
example : tests check_fa176c358cbc_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第十六条（节选）　向供热单位供应水、电、燃气等单位，应当按照供用双方合同约定保障供应，
遵照依据核对
-/
def check_f0c5a083d1f8_16 : Rule := ⟨"向供热单位供应水、电、燃气等单位，", .source, "按照", "供用双方合同约定", "保障供应"⟩
theorem rule_f0c5a083d1f8_16 (e : Evidence) :
    review check_f0c5a083d1f8_16 e = .met ↔ fulfilled check_f0c5a083d1f8_16 e :=
  met_iff check_f0c5a083d1f8_16 e
example : tests check_f0c5a083d1f8_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第三十四条（节选）　城市供热价格应当按照热电共享、保本微利的原则制定。
遵照依据核对
-/
def check_f0c5a083d1f8_34 : Rule := ⟨"城市供热价格", .source, "按照", "热电共享、保本微利的原则", "制定"⟩
theorem rule_f0c5a083d1f8_34 (e : Evidence) :
    review check_f0c5a083d1f8_34 e = .met ↔ fulfilled check_f0c5a083d1f8_34 e :=
  met_iff check_f0c5a083d1f8_34 e
example : tests check_f0c5a083d1f8_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第二十二条（节选）　市、县级人民政府交通运输主管部门应当根据社会经济发展水平、鼓励公交出行、服务质量、运营成本等因素，提出价格方案，
遵照依据核对
-/
def check_ff77a28c0f33_22 : Rule := ⟨"市、县级人民政府交通运输主管部门", .source, "根据", "社会经济发展水平、鼓励公交出行、服务质量、运营成本等因素", "提出价格方案"⟩
theorem rule_ff77a28c0f33_22 (e : Evidence) :
    review check_ff77a28c0f33_22 e = .met ↔ fulfilled check_ff77a28c0f33_22 e :=
  met_iff check_ff77a28c0f33_22 e
example : tests check_ff77a28c0f33_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第十九条（节选）　市、县（市）、峰峰矿区、永年区、肥乡区人民政府应当按照有关城市规划，利用空闲场地开辟早市、夜市和便民市场。
遵照依据核对
-/
def check_2b7615f24642_19 : Rule := ⟨"市、县（市）、峰峰矿区、永年区、肥乡区人民政府", .source, "按照", "有关城市规划", "利用空闲场地开辟早市、夜市和便民市场"⟩
theorem rule_2b7615f24642_19 (e : Evidence) :
    review check_2b7615f24642_19 e = .met ↔ fulfilled check_2b7615f24642_19 e :=
  met_iff check_2b7615f24642_19 e
example : tests check_2b7615f24642_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第二十五条（节选）　在临街或景观区域内的单位，应当按照城市容貌标准，定期对其建筑物、构筑物或其他设施的外部进行清洗、粉刷、维护。
遵照依据核对
-/
def check_2b7615f24642_25 : Rule := ⟨"在临街或景观区域内的单位，", .source, "按照", "城市容貌标准", "定期对其建筑物、构筑物或其他设施的外部进行清洗、粉刷、维护"⟩
theorem rule_2b7615f24642_25 (e : Evidence) :
    review check_2b7615f24642_25 e = .met ↔ fulfilled check_2b7615f24642_25 e :=
  met_iff check_2b7615f24642_25 e
example : tests check_2b7615f24642_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第四十八条（节选）　街道及其他公共场所的专业清扫保洁责任单位，应当按照作业规范和环境卫生质量标准要求，定时清扫，
遵照依据核对
-/
def check_2b7615f24642_48 : Rule := ⟨"街道及其他公共场所的专业清扫保洁责任单位，", .source, "按照", "作业规范和环境卫生质量标准要求", "定时清扫"⟩
theorem rule_2b7615f24642_48 (e : Evidence) :
    review check_2b7615f24642_48 e = .met ↔ fulfilled check_2b7615f24642_48 e :=
  met_iff check_2b7615f24642_48 e
example : tests check_2b7615f24642_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第二十五条（节选）　承担城市排水防涝排放通道功能的河、湖、渠，其行政主管部门应当根据城市道路路面和雨水管入河口的高程与城市排水主管部门共同制定日常、汛期、主汛期不同的水位高程方案，确保城市景观和汛期排沥需要。
遵照依据核对
-/
def check_b6fa0ff1c522_25 : Rule := ⟨"承担城市排水防涝排放通道功能的河、湖、渠，其行政主管部门", .source, "根据", "城市道路路面和雨水管入河口的高程与城市排水主管部门共同制定日常、汛期、主汛期不同的水位高程方案", "确保城市景观和汛期排沥需要"⟩
theorem rule_b6fa0ff1c522_25 (e : Evidence) :
    review check_b6fa0ff1c522_25 e = .met ↔ fulfilled check_b6fa0ff1c522_25 e :=
  met_iff check_b6fa0ff1c522_25 e
example : tests check_b6fa0ff1c522_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第二十八条（节选）　实施历史文化街区和历史风貌区域更新的，应当采用小规模、渐进式、微改造等更新方式，保持老城格局和街巷肌理，
明示途径核对
-/
def check_6e7ba13f4f1d_28 : Rule := ⟨"实施历史文化街区和历史风貌区域更新的，", .means, "采用", "小规模、渐进式、微改造等更新方式", "保持老城格局和街巷肌理"⟩
theorem rule_6e7ba13f4f1d_28 (e : Evidence) :
    review check_6e7ba13f4f1d_28 e = .met ↔ fulfilled check_6e7ba13f4f1d_28 e :=
  met_iff check_6e7ba13f4f1d_28 e
example : tests check_6e7ba13f4f1d_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第十条（节选）　县级人民政府应当根据当地实际情况制定基本农田保护区内耕地地力分等定级办法，
遵照依据核对
-/
def check_057d1334abd3_10 : Rule := ⟨"县级人民政府", .source, "根据", "当地实际情况", "制定基本农田保护区内耕地地力分等定级办法"⟩
theorem rule_057d1334abd3_10 (e : Evidence) :
    review check_057d1334abd3_10 e = .met ↔ fulfilled check_057d1334abd3_10 e :=
  met_iff check_057d1334abd3_10 e
example : tests check_057d1334abd3_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第十条（节选）　城市供水、排水、燃气、热力、供电、通信、消防、道路绿化等依附于城市道路的各种管线、杆线设施的建设计划，应当与市政设施专项规划和年度建设计划相协调，
协调关系核对
-/
def check_5357dddde63f_10 : Rule := ⟨"城市供水、排水、燃气、热力、供电、通信、消防、道路绿化等依附于城市道路的各种管线、杆线设施的建设计划，", .relation, "与", "市政设施专项规划和年度建设计划", "相协调"⟩
theorem rule_5357dddde63f_10 (e : Evidence) :
    review check_5357dddde63f_10 e = .met ↔ fulfilled check_5357dddde63f_10 e :=
  met_iff check_5357dddde63f_10 e
example : tests check_5357dddde63f_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第十五条（节选）　单位和临街门店装饰装修产生建筑垃圾的，应当采取措施防止污染，
明示途径核对
-/
def check_72e9a35c3025_15 : Rule := ⟨"单位和临街门店装饰装修产生建筑垃圾的，", .means, "采取", "措施", "防止污染"⟩
theorem rule_72e9a35c3025_15 (e : Evidence) :
    review check_72e9a35c3025_15 e = .met ↔ fulfilled check_72e9a35c3025_15 e :=
  met_iff check_72e9a35c3025_15 e
example : tests check_72e9a35c3025_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第十一条（节选）　评定为历史文化名村和传统村落的村庄，新建、改建、扩建建筑应当与原有建筑风格相协调。
协调关系核对
-/
def check_77217e2e99d3_11 : Rule := ⟨"评定为历史文化名村和传统村落的村庄，新建、改建、扩建建筑", .relation, "与", "原有建筑风格", "相协调"⟩
theorem rule_77217e2e99d3_11 (e : Evidence) :
    review check_77217e2e99d3_11 e = .met ↔ fulfilled check_77217e2e99d3_11 e :=
  met_iff check_77217e2e99d3_11 e
example : tests check_77217e2e99d3_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第十三条（节选）　村庄建设应当按照村庄规划执行。
遵照依据核对
-/
def check_77217e2e99d3_13 : Rule := ⟨"村庄建设", .source, "按照", "村庄规划", "执行"⟩
theorem rule_77217e2e99d3_13 (e : Evidence) :
    review check_77217e2e99d3_13 e = .met ↔ fulfilled check_77217e2e99d3_13 e :=
  met_iff check_77217e2e99d3_13 e
example : tests check_77217e2e99d3_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第三十一条（节选）　市、县（市、区）人民政府以及相关部门和单位，应当采取措施，鼓励建设文明村庄、环保村庄、节能低碳村庄，
明示途径核对
-/
def check_77217e2e99d3_31 : Rule := ⟨"市、县（市、区）人民政府以及相关部门和单位，", .means, "采取", "措施", "鼓励建设文明村庄、环保村庄、节能低碳村庄"⟩
theorem rule_77217e2e99d3_31 (e : Evidence) :
    review check_77217e2e99d3_31 e = .met ↔ fulfilled check_77217e2e99d3_31 e :=
  met_iff check_77217e2e99d3_31 e
example : tests check_77217e2e99d3_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第八条（节选）　编制土地利用和区域、流域开发规划，以及工业、农牧业、林业、水利、交通运输、航空、旅游、通信、能源、环境保护和自然资源开发利用等专项规划，应当与气象灾害防御规划相协调。
协调关系核对
-/
def check_f1b305a135e4_8 : Rule := ⟨"编制土地利用和区域、流域开发规划，以及工业、农牧业、林业、水利、交通运输、航空、旅游、通信、能源、环境保护和自然资源开发利用等专项规划，", .relation, "与", "气象灾害防御规划", "相协调"⟩
theorem rule_f1b305a135e4_8 (e : Evidence) :
    review check_f1b305a135e4_8 e = .met ↔ fulfilled check_f1b305a135e4_8 e :=
  met_iff check_f1b305a135e4_8 e
example : tests check_f1b305a135e4_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第五条（节选）　重大建设项目的布局，应当与水资源承载能力及水环境相适应。
适应关系核对
-/
def check_f0d16e0372f3_5 : Rule := ⟨"重大建设项目的布局，", .relation, "与", "水资源承载能力及水环境", "相适应"⟩
theorem rule_f0d16e0372f3_5 (e : Evidence) :
    review check_f0d16e0372f3_5 e = .met ↔ fulfilled check_f0d16e0372f3_5 e :=
  met_iff check_f0d16e0372f3_5 e
example : tests check_f0d16e0372f3_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第二十七条（节选）　市和县（市、区）人民政府生态环境主管部门应当按照水功能区对水质的要求和水体的自然净化能力，核定该水域的纳污能力，
遵照依据核对
-/
def check_f0d16e0372f3_27 : Rule := ⟨"市和县（市、区）人民政府生态环境主管部门", .source, "按照", "水功能区对水质的要求和水体的自然净化能力", "核定该水域的纳污能力"⟩
theorem rule_f0d16e0372f3_27 (e : Evidence) :
    review check_f0d16e0372f3_27 e = .met ↔ fulfilled check_f0d16e0372f3_27 e :=
  met_iff check_f0d16e0372f3_27 e
example : tests check_f0d16e0372f3_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第十二条（节选）　车站、医院、学校、商场、展览馆、体育场馆、公园等公共建筑、公共场所建设单位应当按照有关标准，配套规划、建设电动自行车集中停放场所和充电设施。
遵照依据核对
-/
def check_780e22bf05d0_12 : Rule := ⟨"车站、医院、学校、商场、展览馆、体育场馆、公园等公共建筑、公共场所建设单位", .source, "按照", "有关标准", "配套规划、建设电动自行车集中停放场所和充电设施"⟩
theorem rule_780e22bf05d0_12 (e : Evidence) :
    review check_780e22bf05d0_12 e = .met ↔ fulfilled check_780e22bf05d0_12 e :=
  met_iff check_780e22bf05d0_12 e
example : tests check_780e22bf05d0_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第六条（节选）　见义勇为专项资金应当按照规定用途使用，
遵照依据核对
-/
def check_4c1e339b97ca_6 : Rule := ⟨"见义勇为专项资金", .source, "按照", "规定用途", "使用"⟩
theorem rule_4c1e339b97ca_6 (e : Evidence) :
    review check_4c1e339b97ca_6 e = .met ↔ fulfilled check_4c1e339b97ca_6 e :=
  met_iff check_4c1e339b97ca_6 e
example : tests check_4c1e339b97ca_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第二十八条（节选）　市、县级人民政府及相关部门和见义勇为工作协会应当按照有关规定，对为见义勇为事业做出突出贡献的单位和个人给予表扬激励。
遵照依据核对
-/
def check_4c1e339b97ca_28 : Rule := ⟨"市、县级人民政府及相关部门和见义勇为工作协会", .source, "按照", "有关规定", "对为见义勇为事业做出突出贡献的单位和个人给予表扬激励"⟩
theorem rule_4c1e339b97ca_28 (e : Evidence) :
    review check_4c1e339b97ca_28 e = .met ↔ fulfilled check_4c1e339b97ca_28 e :=
  met_iff check_4c1e339b97ca_28 e
example : tests check_4c1e339b97ca_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第十一条（节选）　防洪预案应当结合防洪工程现状、社会经济情况，因地制宜进行编制。
结合情形核对
-/
def check_2870ed6439a8_11 : Rule := ⟨"防洪预案", .circumstance, "结合", "防洪工程现状、社会经济情况", "因地制宜进行编制"⟩
theorem rule_2870ed6439a8_11 (e : Evidence) :
    review check_2870ed6439a8_11 e = .met ↔ fulfilled check_2870ed6439a8_11 e :=
  met_iff check_2870ed6439a8_11 e
example : tests check_2870ed6439a8_11 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第十二条（节选）　修改防洪预案，应当依据编制程序办理。
遵照依据核对
-/
def check_2870ed6439a8_12 : Rule := ⟨"修改防洪预案，", .source, "依据", "编制程序", "办理"⟩
theorem rule_2870ed6439a8_12 (e : Evidence) :
    review check_2870ed6439a8_12 e = .met ↔ fulfilled check_2870ed6439a8_12 e :=
  met_iff check_2870ed6439a8_12 e
example : tests check_2870ed6439a8_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第二十一条（节选）　城区建设应当按照城区防洪规划要求，严格控制建设用地竖向标高，
遵照依据核对
-/
def check_2870ed6439a8_21 : Rule := ⟨"城区建设", .source, "按照", "城区防洪规划要求", "严格控制建设用地竖向标高"⟩
theorem rule_2870ed6439a8_21 (e : Evidence) :
    review check_2870ed6439a8_21 e = .met ↔ fulfilled check_2870ed6439a8_21 e :=
  met_iff check_2870ed6439a8_21 e
example : tests check_2870ed6439a8_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第二十九条（节选）　市和县（市）、区防汛指挥机构和有关部门必须按照防汛物资储备定额，足额储备常备物资。
遵照依据核对
-/
def check_2870ed6439a8_29 : Rule := ⟨"市和县（市）、区防汛指挥机构和有关部门", .source, "按照", "防汛物资储备定额", "足额储备常备物资"⟩
theorem rule_2870ed6439a8_29 (e : Evidence) :
    review check_2870ed6439a8_29 e = .met ↔ fulfilled check_2870ed6439a8_29 e :=
  met_iff check_2870ed6439a8_29 e
example : tests check_2870ed6439a8_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
