import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第六条（节选）　代表联名提出建议、批评和意见的，领衔代表应当采取个别征求意见、召开座谈会等方式，使参加联名的代表了解建议、批评和意见的内容。
明示途径核对
-/
def check_521b9a902060_6 : Rule := ⟨"代表联名提出建议、批评和意见的，领衔代表", .means, "采取", "个别征求意见、召开座谈会等方式", "使参加联名的代表了解建议、批评和意见的内容"⟩
theorem rule_521b9a902060_6 (e : Evidence) :
    review check_521b9a902060_6 e = .met ↔ fulfilled check_521b9a902060_6 e :=
  met_iff check_521b9a902060_6 e
example : tests check_521b9a902060_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第十四条（节选）　承办单位在办理代表建议、批评和意见时，应当采取实地察看、走访代表、召开代表座谈会等方式，听取代表意见，
明示途径核对
-/
def check_521b9a902060_14 : Rule := ⟨"承办单位在办理代表建议、批评和意见时，", .means, "采取", "实地察看、走访代表、召开代表座谈会等方式", "听取代表意见"⟩
theorem rule_521b9a902060_14 (e : Evidence) :
    review check_521b9a902060_14 e = .met ↔ fulfilled check_521b9a902060_14 e :=
  met_iff check_521b9a902060_14 e
example : tests check_521b9a902060_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第六十四条（节选）　住宅小区应当根据需要设置电动汽车、电动自行车的停车场所和充电设施。
遵照依据核对
-/
def check_80715d826da0_64 : Rule := ⟨"住宅小区", .source, "根据", "需要", "设置电动汽车、电动自行车的停车场所和充电设施"⟩
theorem rule_80715d826da0_64 (e : Evidence) :
    review check_80715d826da0_64 e = .met ↔ fulfilled check_80715d826da0_64 e :=
  met_iff check_80715d826da0_64 e
example : tests check_80715d826da0_64 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第六十八条（节选）　超过一定额度的物业专项维修资金使用项目，应当采取招标投标、审价等方式，保障资金安全。
明示途径核对
-/
def check_80715d826da0_68 : Rule := ⟨"超过一定额度的物业专项维修资金使用项目，", .means, "采取", "招标投标、审价等方式", "保障资金安全"⟩
theorem rule_80715d826da0_68 (e : Evidence) :
    review check_80715d826da0_68 e = .met ↔ fulfilled check_80715d826da0_68 e :=
  met_iff check_80715d826da0_68 e
example : tests check_80715d826da0_68 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第六条（节选）　市、县（市、区）人民政府相关部门应当通过设立热线、公布邮箱、举办座谈会等方式，广泛听取社会公众对历史文化名城保护工作的意见和建议，
明示途径核对
-/
def check_ce53811ab09c_6 : Rule := ⟨"市、县（市、区）人民政府相关部门", .means, "通过", "设立热线、公布邮箱、举办座谈会等方式", "广泛听取社会公众对历史文化名城保护工作的意见和建议"⟩
theorem rule_ce53811ab09c_6 (e : Evidence) :
    review check_ce53811ab09c_6 e = .met ↔ fulfilled check_ce53811ab09c_6 e :=
  met_iff check_ce53811ab09c_6 e
example : tests check_ce53811ab09c_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第十七条（节选）　地名标志的设计、制作应当按照国家规定的标准执行，
遵照依据核对
-/
def check_9d4a8e95732d_17 : Rule := ⟨"地名标志的设计、制作", .source, "按照", "国家规定的标准", "执行"⟩
theorem rule_9d4a8e95732d_17 (e : Evidence) :
    review check_9d4a8e95732d_17 e = .met ↔ fulfilled check_9d4a8e95732d_17 e :=
  met_iff check_9d4a8e95732d_17 e
example : tests check_9d4a8e95732d_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第十七条（节选）　骆马湖、微山湖等重要饮用水水源保护区所在地的县（市）、区人民政府应当按照饮用水源地环境保护规划制定实施方案和退圩还湖计划。
遵照依据核对
-/
def check_150bbff7aa16_17 : Rule := ⟨"骆马湖、微山湖等重要饮用水水源保护区所在地的县（市）、区人民政府", .source, "按照", "饮用水源地环境", "保护规划制定实施方案和退圩还湖计划"⟩
theorem rule_150bbff7aa16_17 (e : Evidence) :
    review check_150bbff7aa16_17 e = .met ↔ fulfilled check_150bbff7aa16_17 e :=
  met_iff check_150bbff7aa16_17 e
example : tests check_150bbff7aa16_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第二十一条（节选）　网格化联动部门应当按照法律、行政法规、国家和省有关规定，将网格化服务管理有关业务信息、数据资料与网格化社会治理智能应用平台对接融合，
遵照依据核对
-/
def check_82a0736ffbda_21 : Rule := ⟨"网格化联动部门", .source, "按照", "法律、行政法规、国家和省有关规定", "将网格化服务管理有关业务信息、数据资料与网格化社会治理智能应用平台对接融合"⟩
theorem rule_82a0736ffbda_21 (e : Evidence) :
    review check_82a0736ffbda_21 e = .met ↔ fulfilled check_82a0736ffbda_21 e :=
  met_iff check_82a0736ffbda_21 e
example : tests check_82a0736ffbda_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第十一条（节选）　城市地下空间开发利用专项规划应当与交通、水利、应急等规划相衔接。
衔接关系核对
-/
def check_54790fd5b64a_11 : Rule := ⟨"城市地下空间开发利用专项规划", .relation, "与", "交通、水利、应急等规划", "相衔接"⟩
theorem rule_54790fd5b64a_11 (e : Evidence) :
    review check_54790fd5b64a_11 e = .met ↔ fulfilled check_54790fd5b64a_11 e :=
  met_iff check_54790fd5b64a_11 e
example : tests check_54790fd5b64a_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第九条（节选）　有关部门和单位向学前教育机构收取的煤（气）、水、电、供热等公用事业费及检验、检测、鉴定费用，应当按照向中小学校收费的标准执行。
遵照依据核对
-/
def check_1c57a82d2139_9 : Rule := ⟨"有关部门和单位向学前教育机构收取的煤（气）、水、电、供热等公用事业费及检验、检测、鉴定费用，", .source, "按照", "向中小学校收费的标准", "执行"⟩
theorem rule_1c57a82d2139_9 (e : Evidence) :
    review check_1c57a82d2139_9 e = .met ↔ fulfilled check_1c57a82d2139_9 e :=
  met_iff check_1c57a82d2139_9 e
example : tests check_1c57a82d2139_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第六条（节选）　市、县（市、区）人民政府应当根据规划，利用建筑、道路、绿地、水系等生态系统吸纳、蓄渗和缓释雨水。
遵照依据核对
-/
def check_a5a38bfea25f_6 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "规划", "利用建筑、道路、绿地、水系等生态系统吸纳、蓄渗和缓释雨水"⟩
theorem rule_a5a38bfea25f_6 (e : Evidence) :
    review check_a5a38bfea25f_6 e = .met ↔ fulfilled check_a5a38bfea25f_6 e :=
  met_iff check_a5a38bfea25f_6 e
example : tests check_a5a38bfea25f_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第七条（节选）　新建、改建、扩建建设工程应当按照排水、污水处理、雨污分流和海绵城市建设等专项规划和相关设计规范，预留排水与污水处理设施建设空间，
遵照依据核对
-/
def check_a5a38bfea25f_7 : Rule := ⟨"新建、改建、扩建建设工程", .source, "按照", "排水、污水处理、雨污分流和海绵城市建设等专项规划和相关设计规范", "预留排水与污水处理设施建设空间"⟩
theorem rule_a5a38bfea25f_7 (e : Evidence) :
    review check_a5a38bfea25f_7 e = .met ↔ fulfilled check_a5a38bfea25f_7 e :=
  met_iff check_a5a38bfea25f_7 e
example : tests check_a5a38bfea25f_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第九条（节选）　新建、改建、扩建排水设施，应当按照雨污分流规划建设分流排放设施。
遵照依据核对
-/
def check_a5a38bfea25f_9 : Rule := ⟨"新建、改建、扩建排水设施，", .source, "按照", "雨污分流规划", "建设分流排放设施"⟩
theorem rule_a5a38bfea25f_9 (e : Evidence) :
    review check_a5a38bfea25f_9 e = .met ↔ fulfilled check_a5a38bfea25f_9 e :=
  met_iff check_a5a38bfea25f_9 e
example : tests check_a5a38bfea25f_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第二十条（节选）　公共排水设施未覆盖地区，排水户应当按照排水规划建设排水管网，
遵照依据核对
-/
def check_a5a38bfea25f_20 : Rule := ⟨"公共排水设施未覆盖地区，排水户", .source, "按照", "排水规划", "建设排水管网"⟩
theorem rule_a5a38bfea25f_20 (e : Evidence) :
    review check_a5a38bfea25f_20 e = .met ↔ fulfilled check_a5a38bfea25f_20 e :=
  met_iff check_a5a38bfea25f_20 e
example : tests check_a5a38bfea25f_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第二十条（节选）　下达任务的人民政府应当按照有关规定，对承担指令性运输任务的水路交通运输经营人给予公平、合理补偿。
遵照依据核对
-/
def check_ce61188afabf_20 : Rule := ⟨"下达任务的人民政府", .source, "按照", "有关规定", "对承担指令性运输任务的水路交通运输经营人给予公平、合理补偿"⟩
theorem rule_ce61188afabf_20 (e : Evidence) :
    review check_ce61188afabf_20 e = .met ↔ fulfilled check_ce61188afabf_20 e :=
  met_iff check_ce61188afabf_20 e
example : tests check_ce61188afabf_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第十六条（节选）　疏散指示标志和安全出口标志应当按照国家规定和标准设置。
遵照依据核对
-/
def check_87418de26d2b_16 : Rule := ⟨"疏散指示标志和安全出口标志", .source, "按照", "国家规定和标准", "设置"⟩
theorem rule_87418de26d2b_16 (e : Evidence) :
    review check_87418de26d2b_16 e = .met ↔ fulfilled check_87418de26d2b_16 e :=
  met_iff check_87418de26d2b_16 e
example : tests check_87418de26d2b_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当采取多种方式开展公益宣传，
明示途径核对
-/
def check_2dc5c7b23265_7 : Rule := ⟨"广播、电视、报刊、网络等媒体", .means, "采取", "多种方式", "开展公益宣传"⟩
theorem rule_2dc5c7b23265_7 (e : Evidence) :
    review check_2dc5c7b23265_7 e = .met ↔ fulfilled check_2dc5c7b23265_7 e :=
  met_iff check_2dc5c7b23265_7 e
example : tests check_2dc5c7b23265_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当结合青年群体创意型供给和成长发展型消费需求，培育个性化、品质化消费新场景，
结合情形核对
-/
def check_2dc5c7b23265_36 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "结合", "青年群体创意型供给和成长发展型消费需求", "培育个性化、品质化消费新场景"⟩
theorem rule_2dc5c7b23265_36 (e : Evidence) :
    review check_2dc5c7b23265_36 e = .met ↔ fulfilled check_2dc5c7b23265_36 e :=
  met_iff check_2dc5c7b23265_36 e
example : tests check_2dc5c7b23265_36 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第二十三条（节选）　市人民政府、相关县级人民政府应当采取河道清淤、岸坡防护、截污纳管、生态湿地过滤、排污口整治、河道保洁等措施，开展入湖河道综合治理，
明示途径核对
-/
def check_1933e621584d_23 : Rule := ⟨"市人民政府、相关县级人民政府", .means, "采取", "河道清淤、岸坡防护、截污纳管、生态湿地过滤、排污口整治、河道保洁等措施", "开展入湖河道综合治理"⟩
theorem rule_1933e621584d_23 (e : Evidence) :
    review check_1933e621584d_23 e = .met ↔ fulfilled check_1933e621584d_23 e :=
  met_iff check_1933e621584d_23 e
example : tests check_1933e621584d_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第八条（节选）　自然资源和规划部门在审批观音机场净空保护区域内建设项目前，应当按照机场净空审核要求，书面征求地区民用航空管理机构意见。
遵照依据核对
-/
def check_7d45c635e10f_8 : Rule := ⟨"自然资源和规划部门在审批观音机场净空保护区域内建设项目前，", .source, "按照", "机场净空审核要求", "书面征求地区民用航空管理机构意见"⟩
theorem rule_7d45c635e10f_8 (e : Evidence) :
    review check_7d45c635e10f_8 e = .met ↔ fulfilled check_7d45c635e10f_8 e :=
  met_iff check_7d45c635e10f_8 e
example : tests check_7d45c635e10f_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第九条（节选）　在观音机场净空保护区域内，建设单位编制建设工程设计方案时，应当按照地区民用航空管理机构出具的净空审核意见，确保建设工程符合机场净空保护要求。
遵照依据核对
-/
def check_7d45c635e10f_9 : Rule := ⟨"在观音机场净空保护区域内，建设单位编制建设工程设计方案时，", .source, "按照", "地区民用航空管理机构出具的净空审核意见", "确保建设工程符合机场净空保护要求"⟩
theorem rule_7d45c635e10f_9 (e : Evidence) :
    review check_7d45c635e10f_9 e = .met ↔ fulfilled check_7d45c635e10f_9 e :=
  met_iff check_7d45c635e10f_9 e
example : tests check_7d45c635e10f_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
