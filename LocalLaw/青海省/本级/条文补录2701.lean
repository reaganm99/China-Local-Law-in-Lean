import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第十九条（节选）　在青海湖景区进行建设活动的，建设单位和施工单位应当采取有效措施，封闭施工，
明示途径核对
-/
def check_ca7e241896f9_19 : Rule := ⟨"在青海湖景区进行建设活动的，建设单位和施工单位", .means, "采取", "有效措施", "封闭施工"⟩
theorem rule_ca7e241896f9_19 (e : Evidence) :
    review check_ca7e241896f9_19 e = .met ↔ fulfilled check_ca7e241896f9_19 e :=
  met_iff check_ca7e241896f9_19 e
example : tests check_ca7e241896f9_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第二十九条（节选）　青海湖流域的建设项目必须依照环境影响评价法的规定，先评价后建设。
遵照依据核对
-/
def check_4ca40e61779d_29 : Rule := ⟨"青海湖流域的建设项目", .source, "依照", "环境影响评价法的规定", "先评价后建设"⟩
theorem rule_4ca40e61779d_29 (e : Evidence) :
    review check_4ca40e61779d_29 e = .met ↔ fulfilled check_4ca40e61779d_29 e :=
  met_iff check_4ca40e61779d_29 e
example : tests check_4ca40e61779d_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第二十四条（节选）　县（市、区）、乡（镇）人民政府应当根据不同村庄的发展现状和自然地理格局、禀赋特色，综合考虑土地利用、产业发展、居民分布、自然景观、原始风貌和文化传承等因素，
遵照依据核对
-/
def check_442e73224606_24 : Rule := ⟨"县（市、区）、乡（镇）人民政府", .source, "根据", "不同村庄的发展现状和自然地理格局、禀赋特色", "综合考虑土地利用、产业发展、居民分布、自然景观、原始风貌和文化传承等因素"⟩
theorem rule_442e73224606_24 (e : Evidence) :
    review check_442e73224606_24 e = .met ↔ fulfilled check_442e73224606_24 e :=
  met_iff check_442e73224606_24 e
example : tests check_442e73224606_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省人大常委会关于预算审查前听取省人大代表和社会各界意见建议的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801801142fb
原文节选
第二条（节选）　本规定所称预算审查前听取省人大代表和社会各界意见建议，是指每年省人民代表大会对政府预算审查前，预算编制部门、省人大财政经济委员会（以下简称省人大财经委）应当采取适当方式，听取省人大代表和社会各界对预算及预算工作的意见建议。
明示途径核对
-/
def check_534bc7be58d3_2 : Rule := ⟨"本规定所称预算审查前听取省人大代表和社会各界意见建议，是指每年省人民代表大会对政府预算审查前，预算编制部门、省人大财政经济委员会（以下简称省人大财经委）", .means, "采取", "适当方式", "听取省人大代表和社会各界对预算及预算工作的意见建议"⟩
theorem rule_534bc7be58d3_2 (e : Evidence) :
    review check_534bc7be58d3_2 e = .met ↔ fulfilled check_534bc7be58d3_2 e :=
  met_iff check_534bc7be58d3_2 e
example : tests check_534bc7be58d3_2 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第七十条（节选）　对地方性法规和自治条例、单行条例，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_e847b4816944_70 : Rule := ⟨"对地方性法规和自治条例、单行条例，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_e847b4816944_70 (e : Evidence) :
    review check_e847b4816944_70 e = .met ↔ fulfilled check_e847b4816944_70 e :=
  met_iff check_e847b4816944_70 e
example : tests check_e847b4816944_70 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第二十七条（节选）　开展工资集体协商，企业和职工双方应当采用平和、理性的方式，维持企业正常的生产经营秩序。
明示途径核对
-/
def check_2e4dd505878b_27 : Rule := ⟨"开展工资集体协商，企业和职工双方", .means, "采用", "平和、理性的方式", "维持企业正常的生产经营秩序"⟩
theorem rule_2e4dd505878b_27 (e : Evidence) :
    review check_2e4dd505878b_27 e = .met ↔ fulfilled check_2e4dd505878b_27 e :=
  met_iff check_2e4dd505878b_27 e
example : tests check_2e4dd505878b_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第十条（节选）　广播、电视、报刊、网络等媒体应当通过新闻报道、公益广告、微信、微博、微视频等形式开展宣传活动，
明示途径核对
-/
def check_6692b44af5fb_10 : Rule := ⟨"广播、电视、报刊、网络等媒体", .means, "通过", "新闻报道、公益广告、微信、微博、微视频等形式", "开展宣传活动"⟩
theorem rule_6692b44af5fb_10 (e : Evidence) :
    review check_6692b44af5fb_10 e = .met ↔ fulfilled check_6692b44af5fb_10 e :=
  met_iff check_6692b44af5fb_10 e
example : tests check_6692b44af5fb_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第十一条（节选）　市（州）、县级人民政府应当结合实际，定期举办群众体育比赛活动。
结合情形核对
-/
def check_525242599ec7_11 : Rule := ⟨"市（州）、县级人民政府", .circumstance, "结合", "实际", "定期举办群众体育比赛活动"⟩
theorem rule_525242599ec7_11 (e : Evidence) :
    review check_525242599ec7_11 e = .met ↔ fulfilled check_525242599ec7_11 e :=
  met_iff check_525242599ec7_11 e
example : tests check_525242599ec7_11 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第十五条（节选）　国家机关、企业事业单位和其他组织应当根据各自特点组织开展形式多样的健身活动，
遵照依据核对
-/
def check_525242599ec7_15 : Rule := ⟨"国家机关、企业事业单位和其他组织", .source, "根据", "各自特点", "组织开展形式多样的健身活动"⟩
theorem rule_525242599ec7_15 (e : Evidence) :
    review check_525242599ec7_15 e = .met ↔ fulfilled check_525242599ec7_15 e :=
  met_iff check_525242599ec7_15 e
example : tests check_525242599ec7_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第十八条（节选）　体育总会、行业体育协会、单项体育协会、体育俱乐部等体育组织，应当依照法律法规和章程，宣传全民健身知识，
遵照依据核对
-/
def check_525242599ec7_18 : Rule := ⟨"体育总会、行业体育协会、单项体育协会、体育俱乐部等体育组织，", .source, "依照", "法律法规和章程", "宣传全民健身知识"⟩
theorem rule_525242599ec7_18 (e : Evidence) :
    review check_525242599ec7_18 e = .met ↔ fulfilled check_525242599ec7_18 e :=
  met_iff check_525242599ec7_18 e
example : tests check_525242599ec7_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第二十二条（节选）　县级以上人民政府应当按照有关规定，将公共体育设施建设用地纳入国土空间规划，
遵照依据核对
-/
def check_525242599ec7_22 : Rule := ⟨"县级以上人民政府", .source, "按照", "有关规定", "将公共体育设施建设用地纳入国土空间规划"⟩
theorem rule_525242599ec7_22 (e : Evidence) :
    review check_525242599ec7_22 e = .met ↔ fulfilled check_525242599ec7_22 e :=
  met_iff check_525242599ec7_22 e
example : tests check_525242599ec7_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第九条（节选）　公共信用信息归集、开放和使用应当按照国家公共信用信息基础目录和本省公共信用信息补充目录执行。
遵照依据核对
-/
def check_5798ff94b3e4_9 : Rule := ⟨"公共信用信息归集、开放和使用", .source, "按照", "国家公共信用信息基础目录和本省公共信用信息补充目录", "执行"⟩
theorem rule_5798ff94b3e4_9 (e : Evidence) :
    review check_5798ff94b3e4_9 e = .met ↔ fulfilled check_5798ff94b3e4_9 e :=
  met_iff check_5798ff94b3e4_9 e
example : tests check_5798ff94b3e4_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第十二条（节选）　辅警招聘工作应当按照发布招聘公告、报名、资格审查、笔试、体能测试、面试、体检、政治考察、公示、签订劳动合同等程序实施。
遵照依据核对
-/
def check_8259e09b21f0_12 : Rule := ⟨"辅警招聘工作", .source, "按照", "发布招聘公告、报名、资格", "审查、笔试、体能测试、面试、体检、政治考察、公示、签订劳动合同等程序实施"⟩
theorem rule_8259e09b21f0_12 (e : Evidence) :
    review check_8259e09b21f0_12 e = .met ↔ fulfilled check_8259e09b21f0_12 e :=
  met_iff check_8259e09b21f0_12 e
example : tests check_8259e09b21f0_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第九条（节选）　可可西里自然遗产地规划应当与土地利用总体规划、城乡规划及国家级自然保护区规划、国家公园规划相衔接。
衔接关系核对
-/
def check_a5cdea476cfb_9 : Rule := ⟨"可可西里自然遗产地规划", .relation, "与", "土地利用总体规划、城乡规划及国家级自然保护区规划、国家公园规划", "相衔接"⟩
theorem rule_a5cdea476cfb_9 (e : Evidence) :
    review check_a5cdea476cfb_9 e = .met ↔ fulfilled check_a5cdea476cfb_9 e :=
  met_iff check_a5cdea476cfb_9 e
example : tests check_a5cdea476cfb_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第十二条（节选）　生态环境分区管控方案和生态环境准入清单应当与国土空间规划相衔接。
衔接关系核对
-/
def check_725980c6b219_12 : Rule := ⟨"生态环境分区管控方案和生态环境准入清单", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_725980c6b219_12 (e : Evidence) :
    review check_725980c6b219_12 e = .met ↔ fulfilled check_725980c6b219_12 e :=
  met_iff check_725980c6b219_12 e
example : tests check_725980c6b219_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第三十七条（节选）　停产停业损失补偿应当根据经营效益、纳税凭证、停产停业期限等因素确定。
遵照依据核对
-/
def check_4379b9a28128_37 : Rule := ⟨"停产停业损失补偿", .source, "根据", "经营效益、纳税凭证、停产停业期限等因素", "确定"⟩
theorem rule_4379b9a28128_37 (e : Evidence) :
    review check_4379b9a28128_37 e = .met ↔ fulfilled check_4379b9a28128_37 e :=
  met_iff check_4379b9a28128_37 e
example : tests check_4379b9a28128_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第二十五条（节选）　以宗教活动场所为主要游览内容的景区规划建设，应当与宗教活动场所的风格、环境相协调。
协调关系核对
-/
def check_f3c20823b84a_25 : Rule := ⟨"以宗教活动场所为主要游览内容的景区规划建设，", .relation, "与", "宗教活动场所的风格、环境", "相协调"⟩
theorem rule_f3c20823b84a_25 (e : Evidence) :
    review check_f3c20823b84a_25 e = .met ↔ fulfilled check_f3c20823b84a_25 e :=
  met_iff check_f3c20823b84a_25 e
example : tests check_f3c20823b84a_25 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第五十二条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_934efe060df5_52 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_934efe060df5_52 (e : Evidence) :
    review check_934efe060df5_52 e = .met ↔ fulfilled check_934efe060df5_52 e :=
  met_iff check_934efe060df5_52 e
example : tests check_934efe060df5_52 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第十八条（节选）　县级以上人民政府有关部门组织编制的交通、水利、电力、通信、能源、生态环境保护、防灾减灾等专项规划，应当与城镇体系规划、城市总体规划、镇总体规划相衔接。
衔接关系核对
-/
def check_06da40a84176_18 : Rule := ⟨"县级以上人民政府有关部门组织编制的交通、水利、电力、通信、能源、生态环境保护、防灾减灾等专项规划，", .relation, "与", "城镇体系规划、城市总体规划、镇总体规划", "相衔接"⟩
theorem rule_06da40a84176_18 (e : Evidence) :
    review check_06da40a84176_18 e = .met ↔ fulfilled check_06da40a84176_18 e :=
  met_iff check_06da40a84176_18 e
example : tests check_06da40a84176_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第二十一条（节选）　在城镇道路、广场和其他公共场所进行清扫活动，应当按照规定的时间、方式和要求进行，
遵照依据核对
-/
def check_3bce4ed058a1_21 : Rule := ⟨"在城镇道路、广场和其他公共场所进行清扫活动，", .source, "按照", "规定的时间、方式和要求", "进行"⟩
theorem rule_3bce4ed058a1_21 (e : Evidence) :
    review check_3bce4ed058a1_21 e = .met ↔ fulfilled check_3bce4ed058a1_21 e :=
  met_iff check_3bce4ed058a1_21 e
example : tests check_3bce4ed058a1_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第十一条（节选）　招标人需要对潜在投标人进行资格预审的，应当根据招标项目的特点和要求，编制资格预审文件，
遵照依据核对
-/
def check_d9776e78a871_11 : Rule := ⟨"招标人需要对潜在投标人进行资格预审的，", .source, "根据", "招标项目的特点和要求", "编制资格预审文件"⟩
theorem rule_d9776e78a871_11 (e : Evidence) :
    review check_d9776e78a871_11 e = .met ↔ fulfilled check_d9776e78a871_11 e :=
  met_iff check_d9776e78a871_11 e
example : tests check_d9776e78a871_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第二十二条（节选）　评标委员会应当根据招标文件规定的评标标准和方法，对投标文件进行系统评审和比较，
遵照依据核对
-/
def check_d9776e78a871_22 : Rule := ⟨"评标委员会", .source, "根据", "招标文件规定的评标标准和方法", "对投标文件进行系统评审和比较"⟩
theorem rule_d9776e78a871_22 (e : Evidence) :
    review check_d9776e78a871_22 e = .met ↔ fulfilled check_d9776e78a871_22 e :=
  met_iff check_d9776e78a871_22 e
example : tests check_d9776e78a871_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第十六条（节选）　在文物保护单位的建设控制地带内进行工程建设，其工程的结构布局、建筑风格应当与文物保护单位的历史风貌和周边环境相协调。
协调关系核对
-/
def check_b050fcd417b2_16 : Rule := ⟨"在文物保护单位的建设控制地带内进行工程建设，其工程的结构布局、建筑风格", .relation, "与", "文物保护单位的历史风貌和周边环境", "相协调"⟩
theorem rule_b050fcd417b2_16 (e : Evidence) :
    review check_b050fcd417b2_16 e = .met ↔ fulfilled check_b050fcd417b2_16 e :=
  met_iff check_b050fcd417b2_16 e
example : tests check_b050fcd417b2_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第二十二条（节选）　在风沙区从事生产建设活动，应当采取植物固沙、设置人工沙障等防止风力侵蚀的措施，设置降水蓄渗设施，
明示途径核对
-/
def check_c2d07e3a94ca_22 : Rule := ⟨"在风沙区从事生产建设活动，", .means, "采取", "植物固沙、设置人工沙障等防止风力侵蚀的措施", "设置降水蓄渗设施"⟩
theorem rule_c2d07e3a94ca_22 (e : Evidence) :
    review check_c2d07e3a94ca_22 e = .met ↔ fulfilled check_c2d07e3a94ca_22 e :=
  met_iff check_c2d07e3a94ca_22 e
example : tests check_c2d07e3a94ca_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第十五条（节选）　石油天然气的钻井、采油（气）等作业，应当根据地质条件和作业环境编制井控程序和安全措施。
遵照依据核对
-/
def check_92ee84967417_15 : Rule := ⟨"石油天然气的钻井、采油（气）等作业，", .source, "根据", "地质条件和作业环境", "编制井控程序和安全措施"⟩
theorem rule_92ee84967417_15 (e : Evidence) :
    review check_92ee84967417_15 e = .met ↔ fulfilled check_92ee84967417_15 e :=
  met_iff check_92ee84967417_15 e
example : tests check_92ee84967417_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第二十一条（节选）　河长制湖长制办公室应当根据工作需要，对河长制湖长制工作落实、河湖管理和保护等情况进行通报。
遵照依据核对
-/
def check_64ca5f05315d_21 : Rule := ⟨"河长制湖长制办公室", .source, "根据", "工作需要", "对河长制湖长制工作落实、河湖管理和保护等情况进行通报"⟩
theorem rule_64ca5f05315d_21 (e : Evidence) :
    review check_64ca5f05315d_21 e = .met ↔ fulfilled check_64ca5f05315d_21 e :=
  met_iff check_64ca5f05315d_21 e
example : tests check_64ca5f05315d_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第十七条（节选）　建设工程监理单位应当依照法律、行政法规以及有关的技术标准、设计文件和建筑工程承包合同、监理合同，受建设单位委托，
遵照依据核对
-/
def check_37664d9b87a1_17 : Rule := ⟨"建设工程监理单位", .source, "依照", "法律、行政法规以及有关的技术标准、设计文件和建筑工程承包合同、监理合同", "受建设单位委托"⟩
theorem rule_37664d9b87a1_17 (e : Evidence) :
    review check_37664d9b87a1_17 e = .met ↔ fulfilled check_37664d9b87a1_17 e :=
  met_iff check_37664d9b87a1_17 e
example : tests check_37664d9b87a1_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第二十一条（节选）　开发旅游资源应当与城乡建设、产业发展、扶贫开发相结合，
结合关系核对
-/
def check_6b7d01b36648_21 : Rule := ⟨"开发旅游资源", .relation, "与", "城乡建设、产业发展、扶贫开发", "相结合"⟩
theorem rule_6b7d01b36648_21 (e : Evidence) :
    review check_6b7d01b36648_21 e = .met ↔ fulfilled check_6b7d01b36648_21 e :=
  met_iff check_6b7d01b36648_21 e
example : tests check_6b7d01b36648_21 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第十八条（节选）　各级教育行政部门、残疾人联合会和残疾人特殊教育机构，应当根据残疾人的身心特点和需要制定教育计划。
遵照依据核对
-/
def check_73df013f4bfe_18 : Rule := ⟨"各级教育行政部门、残疾人联合会和残疾人特殊教育机构，", .source, "根据", "残疾人的身心特点和需要", "制定教育计划"⟩
theorem rule_73df013f4bfe_18 (e : Evidence) :
    review check_73df013f4bfe_18 e = .met ↔ fulfilled check_73df013f4bfe_18 e :=
  met_iff check_73df013f4bfe_18 e
example : tests check_73df013f4bfe_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第十三条（节选）　民兵应急分队和专业技术分队的编组，应当按照规模适当、重点突出、科技含量高的要求进行。
遵照依据核对
-/
def check_36f94840e319_13 : Rule := ⟨"民兵应急分队和专业技术分队的编组，", .source, "按照", "规模适当、重点突出、科技含量高的要求", "进行"⟩
theorem rule_36f94840e319_13 (e : Evidence) :
    review check_36f94840e319_13 e = .met ↔ fulfilled check_36f94840e319_13 e :=
  met_iff check_36f94840e319_13 e
example : tests check_36f94840e319_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第十三条（节选）　新建气象台站、新增大型气象设备和引进国外的气象装备等，应当按照国家有关规定执行。
遵照依据核对
-/
def check_88d50fc3e043_13 : Rule := ⟨"新建气象台站、新增大型气象设备和引进国外的气象装备等，", .source, "按照", "国家有关规定", "执行"⟩
theorem rule_88d50fc3e043_13 (e : Evidence) :
    review check_88d50fc3e043_13 e = .met ↔ fulfilled check_88d50fc3e043_13 e :=
  met_iff check_88d50fc3e043_13 e
example : tests check_88d50fc3e043_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第十五条（节选）　经济管理部门、行业管理部门应当按照各自的职责，对企业经营管理人员和个体工商户进行法制宣传教育。
遵照依据核对
-/
def check_f407cb3cd8e6_15 : Rule := ⟨"经济管理部门、行业管理部门", .source, "按照", "各自的职责", "对企业经营管理人员和个体工商户进行法制宣传教育"⟩
theorem rule_f407cb3cd8e6_15 (e : Evidence) :
    review check_f407cb3cd8e6_15 e = .met ↔ fulfilled check_f407cb3cd8e6_15 e :=
  met_iff check_f407cb3cd8e6_15 e
example : tests check_f407cb3cd8e6_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第十七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会应当结合自身特点，对职工、青少年、妇女、残疾人进行法制宣传教育。
结合情形核对
-/
def check_f407cb3cd8e6_17 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会", .circumstance, "结合", "自身特点", "对职工、青少年、妇女、残疾人进行法制宣传教育"⟩
theorem rule_f407cb3cd8e6_17 (e : Evidence) :
    review check_f407cb3cd8e6_17 e = .met ↔ fulfilled check_f407cb3cd8e6_17 e :=
  met_iff check_f407cb3cd8e6_17 e
example : tests check_f407cb3cd8e6_17 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第三条（节选）　发展改革、教育、民政、财政、人力资源和社会保障、自然资源、生态环境、住房城乡建设、农业农村、卫生健康、应急管理、林草、市场监督管理、税务等部门应当按照各自职责，为法律援助工作提供支持和保障。
遵照依据核对
-/
def check_b5aace081283_3 : Rule := ⟨"发展改革、教育、民政、财政、人力资源和社会保障、自然资源、生态环境、住房城乡建设、农业农村、卫生健康、应急管理、林草、市场监督管理、税务等部门", .source, "按照", "各自职责", "为法律援助工作提供支持和保障"⟩
theorem rule_b5aace081283_3 (e : Evidence) :
    review check_b5aace081283_3 e = .met ↔ fulfilled check_b5aace081283_3 e :=
  met_iff check_b5aace081283_3 e
example : tests check_b5aace081283_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第九条（节选）　国家安全机关受理涉及国家安全事项的建设项目许可申请后，应当按照有关规范、标准，对建设项目的选址、用途、整体规划设计方案等是否符合国家安全要求进行审查。
遵照依据核对
-/
def check_74002ef5e9ea_9 : Rule := ⟨"国家安全机关受理涉及国家安全事项的建设项目许可申请后，", .source, "按照", "有关规范、标准", "对建设项目的选址、用途、整体规划设计方案等是否符合国家安全要求进行审查"⟩
theorem rule_74002ef5e9ea_9 (e : Evidence) :
    review check_74002ef5e9ea_9 e = .met ↔ fulfilled check_74002ef5e9ea_9 e :=
  met_iff check_74002ef5e9ea_9 e
example : tests check_74002ef5e9ea_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第三十二条（节选）　各级人民政府应当采取措施推进绿色矿山建设，
明示途径核对
-/
def check_d11045ed66cf_32 : Rule := ⟨"各级人民政府", .means, "采取", "措施", "推进绿色矿山建设"⟩
theorem rule_d11045ed66cf_32 (e : Evidence) :
    review check_d11045ed66cf_32 e = .met ↔ fulfilled check_d11045ed66cf_32 e :=
  met_iff check_d11045ed66cf_32 e
example : tests check_d11045ed66cf_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第二十五条（节选）　省人民政府发展改革、工业和信息化、科技等部门应当采取措施，引导企业和社会力量支持基础研究，
明示途径核对
-/
def check_39a728ffefc6_25 : Rule := ⟨"省人民政府发展改革、工业和信息化、科技等部门", .means, "采取", "措施", "引导企业和社会力量支持基础研究"⟩
theorem rule_39a728ffefc6_25 (e : Evidence) :
    review check_39a728ffefc6_25 e = .met ↔ fulfilled check_39a728ffefc6_25 e :=
  met_iff check_39a728ffefc6_25 e
example : tests check_39a728ffefc6_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第四条（节选）　在少数民族群众中开展科普活动，应当根据其特点和需要，尊重少数民族的风俗习惯，
遵照依据核对
-/
def check_1c0ae4883950_4 : Rule := ⟨"在少数民族群众中开展科普活动，", .source, "根据", "其特点和需要", "尊重少数民族的风俗习惯"⟩
theorem rule_1c0ae4883950_4 (e : Evidence) :
    review check_1c0ae4883950_4 e = .met ↔ fulfilled check_1c0ae4883950_4 e :=
  met_iff check_1c0ae4883950_4 e
example : tests check_1c0ae4883950_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第十九条（节选）　罚没收入应当按照国库集中收缴管理有关规定，全额上缴国库，
遵照依据核对
-/
def check_0ae117306670_19 : Rule := ⟨"罚没收入", .source, "按照", "国库集中收缴管理有关规定", "全额上缴国库"⟩
theorem rule_0ae117306670_19 (e : Evidence) :
    review check_0ae117306670_19 e = .met ↔ fulfilled check_0ae117306670_19 e :=
  met_iff check_0ae117306670_19 e
example : tests check_0ae117306670_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第十三条（节选）　对行政许可进行评价，应当采取调研、听证、论证、网络征询等方式，广泛听取公民、法人和其他组织的意见建议。
明示途径核对
-/
def check_3b67ee5ada2f_13 : Rule := ⟨"对行政许可进行评价，", .means, "采取", "调研、听证、论证、网络征询等方式", "广泛听取公民、法人和其他组织的意见建议"⟩
theorem rule_3b67ee5ada2f_13 (e : Evidence) :
    review check_3b67ee5ada2f_13 e = .met ↔ fulfilled check_3b67ee5ada2f_13 e :=
  met_iff check_3b67ee5ada2f_13 e
example : tests check_3b67ee5ada2f_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第十一条（节选）　火车站、机场、长途汽车站应当根据需要设置提供邮政普遍服务的邮政营业场所，
遵照依据核对
-/
def check_66dc5d6ff3a0_11 : Rule := ⟨"火车站、机场、长途汽车站", .source, "根据", "需要", "设置提供邮政普遍服务的邮政营业场所"⟩
theorem rule_66dc5d6ff3a0_11 (e : Evidence) :
    review check_66dc5d6ff3a0_11 e = .met ↔ fulfilled check_66dc5d6ff3a0_11 e :=
  met_iff check_66dc5d6ff3a0_11 e
example : tests check_66dc5d6ff3a0_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第十八条（节选）　邮政企业应当按照国家规定的普遍服务标准提供邮政普遍服务，
遵照依据核对
-/
def check_66dc5d6ff3a0_18 : Rule := ⟨"邮政企业", .source, "按照", "国家规定的普遍服务标准", "提供邮政普遍服务"⟩
theorem rule_66dc5d6ff3a0_18 (e : Evidence) :
    review check_66dc5d6ff3a0_18 e = .met ↔ fulfilled check_66dc5d6ff3a0_18 e :=
  met_iff check_66dc5d6ff3a0_18 e
example : tests check_66dc5d6ff3a0_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第七条（节选）　非税收入的设定和征收应当依据法律、法规、规章、国家及省人民政府的有关规定执行。
遵照依据核对
-/
def check_a90a90ede142_7 : Rule := ⟨"非税收入的设定和征收", .source, "依据", "法律、法规、规章、国家及省人民政府的有关规定", "执行"⟩
theorem rule_a90a90ede142_7 (e : Evidence) :
    review check_a90a90ede142_7 e = .met ↔ fulfilled check_a90a90ede142_7 e :=
  met_iff check_a90a90ede142_7 e
example : tests check_a90a90ede142_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第十条（节选）　各部门、各单位应当依照相关规定，对新出台重大政策、项目开展事前绩效评估。
遵照依据核对
-/
def check_90d2ae39de53_10 : Rule := ⟨"各部门、各单位", .source, "依照", "相关规定", "对新出台重大政策、项目开展事前绩效评估"⟩
theorem rule_90d2ae39de53_10 (e : Evidence) :
    review check_90d2ae39de53_10 e = .met ↔ fulfilled check_90d2ae39de53_10 e :=
  met_iff check_90d2ae39de53_10 e
example : tests check_90d2ae39de53_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第二十三条（节选）　各部门、各单位应当依据批复的绩效目标，对整体绩效目标和政策、项目绩效目标完成情况开展自评。
遵照依据核对
-/
def check_90d2ae39de53_23 : Rule := ⟨"各部门、各单位", .source, "依据", "批复的绩效目标", "对整体绩效目标和政策、项目绩效目标完成情况开展自评"⟩
theorem rule_90d2ae39de53_23 (e : Evidence) :
    review check_90d2ae39de53_23 e = .met ↔ fulfilled check_90d2ae39de53_23 e :=
  met_iff check_90d2ae39de53_23 e
example : tests check_90d2ae39de53_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第五条（节选）　高速公路网建设应当与城乡交通发展相协调，
协调关系核对
-/
def check_32250ed8d37c_5 : Rule := ⟨"高速公路网建设", .relation, "与", "城乡交通发展", "相协调"⟩
theorem rule_32250ed8d37c_5 (e : Evidence) :
    review check_32250ed8d37c_5 e = .met ↔ fulfilled check_32250ed8d37c_5 e :=
  met_iff check_32250ed8d37c_5 e
example : tests check_32250ed8d37c_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
