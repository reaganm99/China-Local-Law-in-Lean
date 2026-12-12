import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第十一条（节选）　临时性建筑和在建项目应当按照配建指标设置各类临时停车设施。
遵照依据核对
-/
def check_c0ab153d938a_11 : Rule := ⟨"临时性建筑和在建项目", .source, "按照", "配建指标", "设置各类临时停车设施"⟩
theorem rule_c0ab153d938a_11 (e : Evidence) :
    review check_c0ab153d938a_11 e = .met ↔ fulfilled check_c0ab153d938a_11 e :=
  met_iff check_c0ab153d938a_11 e
example : tests check_c0ab153d938a_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第六条（节选）　编制工业固体废物利用专项规划，应当采取座谈会、论证会、听证会等方式，广泛听取专家和公众的意见。
明示途径核对
-/
def check_f4bb120028fc_6 : Rule := ⟨"编制工业固体废物利用专项规划，", .means, "采取", "座谈会、论证会、听证会等方式", "广泛听取专家和公众的意见"⟩
theorem rule_f4bb120028fc_6 (e : Evidence) :
    review check_f4bb120028fc_6 e = .met ↔ fulfilled check_f4bb120028fc_6 e :=
  met_iff check_f4bb120028fc_6 e
example : tests check_f4bb120028fc_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第十二条（节选）　市、县（市、区）人民政府工业和信息化、发展和改革等部门，应当依据国务院工业和信息化部门定期发布的工业固体废物综合利用技术、工艺、设备和产品导向目录，组织推广工业固体废物综合利用的先进生产工艺和设备。
遵照依据核对
-/
def check_f4bb120028fc_12 : Rule := ⟨"市、县（市、区）人民政府工业和信息化、发展和改革等部门，", .source, "依据", "国务院工业和信息化部门定期发布的工业固体废物综合利用技术、工艺、设备和产品导向目录", "组织推广工业固体废物综合利用的先进生产工艺和设备"⟩
theorem rule_f4bb120028fc_12 (e : Evidence) :
    review check_f4bb120028fc_12 e = .met ↔ fulfilled check_f4bb120028fc_12 e :=
  met_iff check_f4bb120028fc_12 e
example : tests check_f4bb120028fc_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第十一条（节选）　市、县（市、区）人民政府应当通过在所在地主要报刊、政府网站发布公告等形式，将认定的违法建设工程向社会公布。
明示途径核对
-/
def check_100b8614b602_11 : Rule := ⟨"市、县（市、区）人民政府", .means, "通过", "在所在地主要报刊、政府网站发布公告等形式", "将认定的违法建设工程向社会公布"⟩
theorem rule_100b8614b602_11 (e : Evidence) :
    review check_100b8614b602_11 e = .met ↔ fulfilled check_100b8614b602_11 e :=
  met_iff check_100b8614b602_11 e
example : tests check_100b8614b602_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第九条（节选）　编制城乡建设、土地开发、矿山开采、水利、林业、农业、旅游等规划应当与柳林泉域水资源保护规划相协调。
协调关系核对
-/
def check_df5ebb7a5476_9 : Rule := ⟨"编制城乡建设、土地开发、矿山开采、水利、林业、农业、旅游等规划", .relation, "与", "柳林泉域水资源保护规划", "相协调"⟩
theorem rule_df5ebb7a5476_9 (e : Evidence) :
    review check_df5ebb7a5476_9 e = .met ↔ fulfilled check_df5ebb7a5476_9 e :=
  met_iff check_df5ebb7a5476_9 e
example : tests check_df5ebb7a5476_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第九条（节选）　建设单位采购电梯的选型、配置应当与建筑结构、使用需求相适应，
适应关系核对
-/
def check_b33ce7ed29b7_9 : Rule := ⟨"建设单位采购电梯的选型、配置", .relation, "与", "建筑结构、使用需求", "相适应"⟩
theorem rule_b33ce7ed29b7_9 (e : Evidence) :
    review check_b33ce7ed29b7_9 e = .met ↔ fulfilled check_b33ce7ed29b7_9 e :=
  met_iff check_b33ce7ed29b7_9 e
example : tests check_b33ce7ed29b7_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门对禁牧休牧后生产、生活有困难的农村低收入人口，应当结合乡村振兴等相关政策，统筹资金在移民搬迁、绿色产业发展等方面给予补助。
结合情形核对
-/
def check_8d38ffc76a67_18 : Rule := ⟨"市、县（市、区）人民政府及其有关部门对禁牧休牧后生产、生活有困难的农村低收入人口，", .circumstance, "结合", "乡村振兴等相关政策", "统筹资金在移民搬迁、绿色产业发展等方面给予补助"⟩
theorem rule_8d38ffc76a67_18 (e : Evidence) :
    review check_8d38ffc76a67_18 e = .met ↔ fulfilled check_8d38ffc76a67_18 e :=
  met_iff check_8d38ffc76a67_18 e
example : tests check_8d38ffc76a67_18 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第十七条（节选）　对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，市、县（市、区）文化主管部门应当根据需要，为非物质文化遗产代表性项目的代表性传承人提供必要的展示场所，
遵照依据核对
-/
def check_ee9e0fdf7f8b_17 : Rule := ⟨"对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，市、县（市、区）文化主管部门", .source, "根据", "需要", "为非物质文化遗产代表性项目的代表性传承人提供必要的展示场所"⟩
theorem rule_ee9e0fdf7f8b_17 (e : Evidence) :
    review check_ee9e0fdf7f8b_17 e = .met ↔ fulfilled check_ee9e0fdf7f8b_17 e :=
  met_iff check_ee9e0fdf7f8b_17 e
example : tests check_ee9e0fdf7f8b_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第二十五条（节选）　市、县（市、区）非物质文化遗产行业协会和相关专业协会应当按照各自章程，开展非物质文化遗产保护以及相关的学术交流、咨询服务、权益维护等活动。
遵照依据核对
-/
def check_ee9e0fdf7f8b_25 : Rule := ⟨"市、县（市、区）非物质文化遗产行业协会和相关专业协会", .source, "按照", "各自章程", "开展非物质文化遗产保护以及相关的学术交流、咨询服务、权益维护等活动"⟩
theorem rule_ee9e0fdf7f8b_25 (e : Evidence) :
    review check_ee9e0fdf7f8b_25 e = .met ↔ fulfilled check_ee9e0fdf7f8b_25 e :=
  met_iff check_ee9e0fdf7f8b_25 e
example : tests check_ee9e0fdf7f8b_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
