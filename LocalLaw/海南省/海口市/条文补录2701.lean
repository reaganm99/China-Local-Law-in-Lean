import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第三条（节选）　农村人居环境整治应当与现代产业发展和精神文明建设相结合，
结合关系核对
-/
def check_11d69a996a9d_3 : Rule := ⟨"农村人居环境整治", .relation, "与", "现代产业发展和精神文明建设", "相结合"⟩
theorem rule_11d69a996a9d_3 (e : Evidence) :
    review check_11d69a996a9d_3 e = .met ↔ fulfilled check_11d69a996a9d_3 e :=
  met_iff check_11d69a996a9d_3 e
example : tests check_11d69a996a9d_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第五条（节选）　制定地方性法规应当结合本市的具体情况和实际需要，突出地方特色，
结合情形核对
-/
def check_8857ef91bd5b_5 : Rule := ⟨"制定地方性法规", .circumstance, "结合", "本市的具体情况和实际需要", "突出地方特色"⟩
theorem rule_8857ef91bd5b_5 (e : Evidence) :
    review check_8857ef91bd5b_5 e = .met ↔ fulfilled check_8857ef91bd5b_5 e :=
  met_iff check_8857ef91bd5b_5 e
example : tests check_8857ef91bd5b_5 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第二十八条（节选）　历史建筑的保护责任人应当按照保护规划的要求和维护修缮标准，负责对历史建筑进行维护和修缮。
遵照依据核对
-/
def check_606fdc3be4c2_28 : Rule := ⟨"历史建筑的保护责任人", .source, "按照", "保护规划的要求和维护修缮标准", "负责对历史建筑进行维护和修缮"⟩
theorem rule_606fdc3be4c2_28 (e : Evidence) :
    review check_606fdc3be4c2_28 e = .met ↔ fulfilled check_606fdc3be4c2_28 e :=
  met_iff check_606fdc3be4c2_28 e
example : tests check_606fdc3be4c2_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第三十九条（节选）　开辟为参观旅游场所的文物保护单位，应当采取有效的保护措施，保证文物的完整和安全。
明示途径核对
-/
def check_606fdc3be4c2_39 : Rule := ⟨"开辟为参观旅游场所的文物保护单位，", .means, "采取", "有效的保护措施", "保证文物的完整和安全"⟩
theorem rule_606fdc3be4c2_39 (e : Evidence) :
    review check_606fdc3be4c2_39 e = .met ↔ fulfilled check_606fdc3be4c2_39 e :=
  met_iff check_606fdc3be4c2_39 e
example : tests check_606fdc3be4c2_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第二十条（节选）　生产、生活设施等产生的废水、废气、废渣等影响、危害古树名木及古树后续资源生长的，有关单位和个人必须按照市古树名木行政主管部门和市环境保护行政主管部门的要求，
遵照依据核对
-/
def check_d1ddec3364b8_20 : Rule := ⟨"生产、生活设施等产生的废水、废气、废渣等影响、危害古树名木及古树后续资源生长的，有关单位和个人", .source, "按照", "市古树名木行政主管部门和市环境", "保护行政主管部门的要求"⟩
theorem rule_d1ddec3364b8_20 (e : Evidence) :
    review check_d1ddec3364b8_20 e = .met ↔ fulfilled check_d1ddec3364b8_20 e :=
  met_iff check_d1ddec3364b8_20 e
example : tests check_d1ddec3364b8_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第十三条（节选）　文化娱乐、体育、餐饮等场所的经营管理者应当采取有效措施，防止、减轻噪声污染。
明示途径核对
-/
def check_c6b1965e2153_13 : Rule := ⟨"文化娱乐、体育、餐饮等场所的经营管理者", .means, "采取", "有效措施", "防止、减轻噪声污染"⟩
theorem rule_c6b1965e2153_13 (e : Evidence) :
    review check_c6b1965e2153_13 e = .met ↔ fulfilled check_c6b1965e2153_13 e :=
  met_iff check_c6b1965e2153_13 e
example : tests check_c6b1965e2153_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第二十九条（节选）　经营者应当按照公交客运线路特许经营协议确定的运营线路、站点、班次（车数）、车型和时间组织运营。
遵照依据核对
-/
def check_11d0d8697cc2_29 : Rule := ⟨"经营者", .source, "按照", "公交客运线路特许经营协议", "确定的运营线路、站点、班次（车数）、车型和时间组织运营"⟩
theorem rule_11d0d8697cc2_29 (e : Evidence) :
    review check_11d0d8697cc2_29 e = .met ↔ fulfilled check_11d0d8697cc2_29 e :=
  met_iff check_11d0d8697cc2_29 e
example : tests check_11d0d8697cc2_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第二十二条（节选）　管道燃气经营企业应当按照供气、用气合同的约定，对单位燃气用户的燃气设施承担相应的管理责任。
遵照依据核对
-/
def check_a85441047056_22 : Rule := ⟨"管道燃气经营企业", .source, "按照", "供气、用气合同的约定", "对单位燃气用户的燃气设施承担相应的管理责任"⟩
theorem rule_a85441047056_22 (e : Evidence) :
    review check_a85441047056_22 e = .met ↔ fulfilled check_a85441047056_22 e :=
  met_iff check_a85441047056_22 e
example : tests check_a85441047056_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第六条（节选）　市、区人民政府应当通过卫生创建、卫生评比等多种形式，组织发动全社会广泛参与爱国卫生活动。
明示途径核对
-/
def check_6b5b02c7cf71_6 : Rule := ⟨"市、区人民政府", .means, "通过", "卫生创建、卫生评比等多种形式", "组织发动全社会广泛参与爱国卫生活动"⟩
theorem rule_6b5b02c7cf71_6 (e : Evidence) :
    review check_6b5b02c7cf71_6 e = .met ↔ fulfilled check_6b5b02c7cf71_6 e :=
  met_iff check_6b5b02c7cf71_6 e
example : tests check_6b5b02c7cf71_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第十四条（节选）　新建、改建、扩建建设项目应当按照规划和相关设计规范配套建设生活垃圾分类设施，
遵照依据核对
-/
def check_3275fa3ccb9d_14 : Rule := ⟨"新建、改建、扩建建设项目", .source, "按照", "规划和相关设计", "规范配套建设生活垃圾分类设施"⟩
theorem rule_3275fa3ccb9d_14 (e : Evidence) :
    review check_3275fa3ccb9d_14 e = .met ↔ fulfilled check_3275fa3ccb9d_14 e :=
  met_iff check_3275fa3ccb9d_14 e
example : tests check_3275fa3ccb9d_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第十一条（节选）　医疗卫生、人口计生、环保、国土、水务、园林、安监、工业、文化、体育、旅游、消防、气象、地震、新闻传媒等行政主管部门或机构应当根据各自职能特点，利用其资源和设施，
遵照依据核对
-/
def check_beea3571e9a6_11 : Rule := ⟨"医疗卫生、人口计生、环保、国土、水务、园林、安监、工业、文化、体育、旅游、消防、气象、地震、新闻传媒等行政主管部门或机构", .source, "根据", "各自职能特点", "利用其资源和设施"⟩
theorem rule_beea3571e9a6_11 (e : Evidence) :
    review check_beea3571e9a6_11 e = .met ↔ fulfilled check_beea3571e9a6_11 e :=
  met_iff check_beea3571e9a6_11 e
example : tests check_beea3571e9a6_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第十七条（节选）　市社会科学界联合会应当通过举办学术论坛、组织科普讲座、扶持科普作品创作等形式，传播社会科学知识。
明示途径核对
-/
def check_beea3571e9a6_17 : Rule := ⟨"市社会科学界联合会", .means, "通过", "举办学术论坛、组织科普讲座、扶持科普作品创作等形式", "传播社会科学知识"⟩
theorem rule_beea3571e9a6_17 (e : Evidence) :
    review check_beea3571e9a6_17 e = .met ↔ fulfilled check_beea3571e9a6_17 e :=
  met_iff check_beea3571e9a6_17 e
example : tests check_beea3571e9a6_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第二十三条（节选）　广播、电视、报刊、网络等媒体应当通过专题展示、专栏介绍、公益广告等形式，广泛宣传非物质文化遗产保护工作，
明示途径核对
-/
def check_52658ddc8f99_23 : Rule := ⟨"广播、电视、报刊、网络等媒体", .means, "通过", "专题展示、专栏介绍、公益广告等形式", "广泛宣传非物质文化遗产保护工作"⟩
theorem rule_52658ddc8f99_23 (e : Evidence) :
    review check_52658ddc8f99_23 e = .met ↔ fulfilled check_52658ddc8f99_23 e :=
  met_iff check_52658ddc8f99_23 e
example : tests check_52658ddc8f99_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
