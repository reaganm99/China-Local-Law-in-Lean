import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第十条（节选）　市、县（市、区）人民政府应当根据城市功能定位、发展规划、国土空间规划以及生态环境保护、安全生产等规定，
遵照依据核对
-/
def check_2def7840c361_10 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "城市功能定位、发展规划、国土空间规划以及生态环境", "保护、安全生产等规定"⟩
theorem rule_2def7840c361_10 (e : Evidence) :
    review check_2def7840c361_10 e = .met ↔ fulfilled check_2def7840c361_10 e :=
  met_iff check_2def7840c361_10 e
example : tests check_2def7840c361_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第十二条（节选）　立法规划、立法计划应当与省人民代表大会常务委员会的立法规划、立法计划相协调，
协调关系核对
-/
def check_87603b381bc0_12 : Rule := ⟨"立法规划、立法计划", .relation, "与", "省人民代表大会常务委员会的立法规划、立法计划", "相协调"⟩
theorem rule_87603b381bc0_12 (e : Evidence) :
    review check_87603b381bc0_12 e = .met ↔ fulfilled check_87603b381bc0_12 e :=
  met_iff check_87603b381bc0_12 e
example : tests check_87603b381bc0_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第二十七条（节选）　装修垃圾集中收运点和临时堆放点应当采取必要的防尘、防溢等措施，减少对周边环境的影响。
明示途径核对
-/
def check_3024b1473153_27 : Rule := ⟨"装修垃圾集中收运点和临时堆放点", .means, "采取", "必要的防尘、防溢等措施", "减少对周边环境的影响"⟩
theorem rule_3024b1473153_27 (e : Evidence) :
    review check_3024b1473153_27 e = .met ↔ fulfilled check_3024b1473153_27 e :=
  met_iff check_3024b1473153_27 e
example : tests check_3024b1473153_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第十三条（节选）　风景区的建设应当按照规划进行，
遵照依据核对
-/
def check_a3db6795d574_13 : Rule := ⟨"风景区的建设", .source, "按照", "规划", "进行"⟩
theorem rule_a3db6795d574_13 (e : Evidence) :
    review check_a3db6795d574_13 e = .met ↔ fulfilled check_a3db6795d574_13 e :=
  met_iff check_a3db6795d574_13 e
example : tests check_a3db6795d574_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第八条（节选）　市、县级人民代表大会常务委员会应当通过听取和审议专项工作报告、开展执法检查等方式，加强对知识产权促进和保护工作的监督。
明示途径核对
-/
def check_6d630212b1b1_8 : Rule := ⟨"市、县级人民代表大会常务委员会", .means, "通过", "听取和审议专项工作报告、开展执法检查等方式", "加强对知识产权促进和保护工作的监督"⟩
theorem rule_6d630212b1b1_8 (e : Evidence) :
    review check_6d630212b1b1_8 e = .met ↔ fulfilled check_6d630212b1b1_8 e :=
  met_iff check_6d630212b1b1_8 e
example : tests check_6d630212b1b1_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第三十二条（节选）　负有知识产权管理职责的部门、人民法院、人民检察院应当通过发布年度典型案例、知识产权保护状况等方式，为政府部门、市场主体等健全制度、加强管理、消除隐患提供指引。
明示途径核对
-/
def check_6d630212b1b1_32 : Rule := ⟨"负有知识产权管理职责的部门、人民法院、人民检察院", .means, "通过", "发布年度典型案例、知识产权保护状况等方式", "为政府部门、市场主体等健全制度、加强管理、消除隐患提供指引"⟩
theorem rule_6d630212b1b1_32 (e : Evidence) :
    review check_6d630212b1b1_32 e = .met ↔ fulfilled check_6d630212b1b1_32 e :=
  met_iff check_6d630212b1b1_32 e
example : tests check_6d630212b1b1_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文节选
第五条（节选）　第三方平台提供者应当通过信息比对、实地核查等方式，对申请进入平台的餐饮服务经营者的身份、地址、联系方式、行政许可等信息进行核验、登记，
明示途径核对
-/
def check_c4a38278fade_5 : Rule := ⟨"第三方平台提供者", .means, "通过", "信息比对、实地核查等方式", "对申请进入平台的餐饮服务经营者的身份、地址、联系方式、行政许可等信息进行核验、登记"⟩
theorem rule_c4a38278fade_5 (e : Evidence) :
    review check_c4a38278fade_5 e = .met ↔ fulfilled check_c4a38278fade_5 e :=
  met_iff check_c4a38278fade_5 e
example : tests check_c4a38278fade_5 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
