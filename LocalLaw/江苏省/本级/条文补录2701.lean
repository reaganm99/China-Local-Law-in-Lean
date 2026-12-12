import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第七条（节选）　自贸试验区应当按照权责明确、管理高效、公开透明、运转协调的原则，建立适应开放型经济和制度创新的管理体制，
遵照依据核对
-/
def check_3add263d9e0c_7 : Rule := ⟨"自贸试验区", .source, "按照", "权责明确、管理高效、公开透明、运转协调的原则", "建立适应开放型经济和制度创新的管理体制"⟩
theorem rule_3add263d9e0c_7 (e : Evidence) :
    review check_3add263d9e0c_7 e = .met ↔ fulfilled check_3add263d9e0c_7 e :=
  met_iff check_3add263d9e0c_7 e
example : tests check_3add263d9e0c_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第二十九条（节选）　广播、电视、报刊、互联网等媒体应当采取多种形式，加强12345热线功能作用、典型案例等宣传，
明示途径核对
-/
def check_aa13687ab1fb_29 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .means, "采取", "多种形式", "加强12345热线功能作用、典型案例等宣传"⟩
theorem rule_aa13687ab1fb_29 (e : Evidence) :
    review check_aa13687ab1fb_29 e = .met ↔ fulfilled check_aa13687ab1fb_29 e :=
  met_iff check_aa13687ab1fb_29 e
example : tests check_aa13687ab1fb_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第三十五条（节选）　科技部门应当按照有关规定，对符合条件的开放共享提供单位给予奖励。
遵照依据核对
-/
def check_9d2013bf8d66_35 : Rule := ⟨"科技部门", .source, "按照", "有关规定", "对符合条件的开放共享提供单位给予奖励"⟩
theorem rule_9d2013bf8d66_35 (e : Evidence) :
    review check_9d2013bf8d66_35 e = .met ↔ fulfilled check_9d2013bf8d66_35 e :=
  met_iff check_9d2013bf8d66_35 e
example : tests check_9d2013bf8d66_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第五十六条（节选）　教育、人力资源社会保障等有关部门应当根据产业发展需求，指导相关高等学校、职业（技工）院校和职业技能培训机构及时调整专业、培训职业（工种）设置，
遵照依据核对
-/
def check_9d2013bf8d66_56 : Rule := ⟨"教育、人力资源社会保障等有关部门", .source, "根据", "产业发展需求", "指导相关高等学校、职业（技工）院校和职业技能培训机构及时调整专业、培训职业（工种）设置"⟩
theorem rule_9d2013bf8d66_56 (e : Evidence) :
    review check_9d2013bf8d66_56 e = .met ↔ fulfilled check_9d2013bf8d66_56 e :=
  met_iff check_9d2013bf8d66_56 e
example : tests check_9d2013bf8d66_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第八十五条（节选）　发展改革、财政、农业农村、审计等部门应当按照各自职责，对农业农村投入优先保障机制落实情况、乡村振兴资金使用情况和绩效等进行监督检查，
遵照依据核对
-/
def check_5137605e8517_85 : Rule := ⟨"发展改革、财政、农业农村、审计等部门", .source, "按照", "各自职责", "对农业农村投入优先保障机制落实情况、乡村振兴资金使用情况和绩效等进行监督检查"⟩
theorem rule_5137605e8517_85 (e : Evidence) :
    review check_5137605e8517_85 e = .met ↔ fulfilled check_5137605e8517_85 e :=
  met_iff check_5137605e8517_85 e
example : tests check_5137605e8517_85 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第二十三条（节选）　安全风险高的交通建设工程应当按照省有关规定提高安全生产费用计提标准。
遵照依据核对
-/
def check_9b3bd28c1598_23 : Rule := ⟨"安全风险高的交通建设工程", .source, "按照", "省有关规定", "提高安全生产费用计提标准"⟩
theorem rule_9b3bd28c1598_23 (e : Evidence) :
    review check_9b3bd28c1598_23 e = .met ↔ fulfilled check_9b3bd28c1598_23 e :=
  met_iff check_9b3bd28c1598_23 e
example : tests check_9b3bd28c1598_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第五条（节选）　地方各级人民政府应当采取综合措施，调控人口数量，
明示途径核对
-/
def check_eb2e8e50a99c_5 : Rule := ⟨"地方各级人民政府", .means, "采取", "综合措施", "调控人口数量"⟩
theorem rule_eb2e8e50a99c_5 (e : Evidence) :
    review check_eb2e8e50a99c_5 e = .met ↔ fulfilled check_eb2e8e50a99c_5 e :=
  met_iff check_eb2e8e50a99c_5 e
example : tests check_eb2e8e50a99c_5 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第九条（节选）　代表数人联名提出的，领衔代表应当采取个别征求意见、召开座谈会等方式，使参加联名的代表了解建议、批评和意见的内容。
明示途径核对
-/
def check_dc69ed600c13_9 : Rule := ⟨"代表数人联名提出的，领衔代表", .means, "采取", "个别征求意见、召开座谈会等方式", "使参加联名的代表了解建议、批评和意见的内容"⟩
theorem rule_dc69ed600c13_9 (e : Evidence) :
    review check_dc69ed600c13_9 e = .met ↔ fulfilled check_dc69ed600c13_9 e :=
  met_iff check_dc69ed600c13_9 e
example : tests check_dc69ed600c13_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第三十三条（节选）　经人民调解委员会调解达成的调解协议，对当事人具有法律约束力，当事人应当按照协议履行义务。
遵照依据核对
-/
def check_1ea037ef26d3_33 : Rule := ⟨"经人民调解委员会调解达成的调解协议，对当事人具有法律约束力，当事人", .source, "按照", "协议", "履行义务"⟩
theorem rule_1ea037ef26d3_33 (e : Evidence) :
    review check_1ea037ef26d3_33 e = .met ↔ fulfilled check_1ea037ef26d3_33 e :=
  met_iff check_1ea037ef26d3_33 e
example : tests check_1ea037ef26d3_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第十七条（节选）　工业和信息化、文化和旅游、教育部门以及其他有关部门应当结合各自职责，加强传统工艺美术的宣传推广，
结合情形核对
-/
def check_3a6dba065945_17 : Rule := ⟨"工业和信息化、文化和旅游、教育部门以及其他有关部门", .circumstance, "结合", "各自职责", "加强传统工艺美术的宣传推广"⟩
theorem rule_3a6dba065945_17 (e : Evidence) :
    review check_3a6dba065945_17 e = .met ↔ fulfilled check_3a6dba065945_17 e :=
  met_iff check_3a6dba065945_17 e
example : tests check_3a6dba065945_17 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第四十三条（节选）　按照国家有关规定对工程建设项目开展施工图设计文件审查的，应当依据有关法律、法规，对施工图涉及公共利益、公众安全、工程建设强制性标准的内容进行联合审查，
遵照依据核对
-/
def check_7f9882335c0b_43 : Rule := ⟨"按照国家有关规定对工程建设项目开展施工图设计文件审查的，", .source, "依据", "有关法律、法规", "对施工图涉及公共利益、公众安全、工程建设强制性标准的内容进行联合审查"⟩
theorem rule_7f9882335c0b_43 (e : Evidence) :
    review check_7f9882335c0b_43 e = .met ↔ fulfilled check_7f9882335c0b_43 e :=
  met_iff check_7f9882335c0b_43 e
example : tests check_7f9882335c0b_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第七条（节选）　华侨投资者应当依照法律、法规规定的形式和范围进行投资。
遵照依据核对
-/
def check_1787c6279cac_7 : Rule := ⟨"华侨投资者", .source, "依照", "法律、法规规定的形式和范围", "进行投资"⟩
theorem rule_1787c6279cac_7 (e : Evidence) :
    review check_1787c6279cac_7 e = .met ↔ fulfilled check_1787c6279cac_7 e :=
  met_iff check_1787c6279cac_7 e
example : tests check_1787c6279cac_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第六条（节选）　港澳投资者应当依照法律、法规规定的形式和范围进行投资，
遵照依据核对
-/
def check_9387840c209b_6 : Rule := ⟨"港澳投资者", .source, "依照", "法律、法规规定的形式和范围", "进行投资"⟩
theorem rule_9387840c209b_6 (e : Evidence) :
    review check_9387840c209b_6 e = .met ↔ fulfilled check_9387840c209b_6 e :=
  met_iff check_9387840c209b_6 e
example : tests check_9387840c209b_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第七条（节选）　相关行业组织应当依照法律、法规、规章和章程，加强行业自律和行业诚信建设，
遵照依据核对
-/
def check_31fb58e69907_7 : Rule := ⟨"相关行业组织", .source, "依照", "法律、法规、规章和章程", "加强行业自律和行业诚信建设"⟩
theorem rule_31fb58e69907_7 (e : Evidence) :
    review check_31fb58e69907_7 e = .met ↔ fulfilled check_31fb58e69907_7 e :=
  met_iff check_31fb58e69907_7 e
example : tests check_31fb58e69907_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第十七条（节选）　进行作业时，应当采取预防措施，防止油类、油性混合物和其他废弃物污染水体。
明示途径核对
-/
def check_7881c7da7e2e_17 : Rule := ⟨"进行作业时，", .means, "采取", "预防措施", "防止油类、油性混合物和其他废弃物污染水体"⟩
theorem rule_7881c7da7e2e_17 (e : Evidence) :
    review check_7881c7da7e2e_17 e = .met ↔ fulfilled check_7881c7da7e2e_17 e :=
  met_iff check_7881c7da7e2e_17 e
example : tests check_7881c7da7e2e_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第十六条（节选）　发展改革、经济和信息化、交通运输、住房城乡建设、国土资源、水利、广电、电力、通信等部门和单位应当结合各自职责，将改善农村扶贫开发地区发展环境和条件列入相关专项规划，
结合情形核对
-/
def check_bd0e0ea9d2b9_16 : Rule := ⟨"发展改革、经济和信息化、交通运输、住房城乡建设、国土资源、水利、广电、电力、通信等部门和单位", .circumstance, "结合", "各自职责", "将改善农村扶贫开发地区发展环境和条件列入相关专项规划"⟩
theorem rule_bd0e0ea9d2b9_16 (e : Evidence) :
    review check_bd0e0ea9d2b9_16 e = .met ↔ fulfilled check_bd0e0ea9d2b9_16 e :=
  met_iff check_bd0e0ea9d2b9_16 e
example : tests check_bd0e0ea9d2b9_16 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第三十五条（节选）　供水单位应当按照国家有关标准和规范的要求，负责最终用水户结算水表前供水设施的维护和管理，
遵照依据核对
-/
def check_f9e081984c0b_35 : Rule := ⟨"供水单位", .source, "按照", "国家有关标准和规范的要求", "负责最终用水户结算水表前供水设施的维护和管理"⟩
theorem rule_f9e081984c0b_35 (e : Evidence) :
    review check_f9e081984c0b_35 e = .met ↔ fulfilled check_f9e081984c0b_35 e :=
  met_iff check_f9e081984c0b_35 e
example : tests check_f9e081984c0b_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第四十八条（节选）　县（市、区）人民政府应当通过引导农民筹资筹劳、鼓励社会投资等方式，建立多主体、多渠道的农田水利建设投入机制。
明示途径核对
-/
def check_f9e081984c0b_48 : Rule := ⟨"县（市、区）人民政府", .means, "通过", "引导农民筹资筹劳、鼓励社会投资等方式", "建立多主体、多渠道的农田水利建设投入机制"⟩
theorem rule_f9e081984c0b_48 (e : Evidence) :
    review check_f9e081984c0b_48 e = .met ↔ fulfilled check_f9e081984c0b_48 e :=
  met_iff check_f9e081984c0b_48 e
example : tests check_f9e081984c0b_48 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第三十条（节选）　文物保护单位的管理部门应当采取有效的保护措施，保证文物的安全。
明示途径核对
-/
def check_2890a8c09f0c_30 : Rule := ⟨"文物保护单位的管理部门", .means, "采取", "有效的保护措施", "保证文物的安全"⟩
theorem rule_2890a8c09f0c_30 (e : Evidence) :
    review check_2890a8c09f0c_30 e = .met ↔ fulfilled check_2890a8c09f0c_30 e :=
  met_iff check_2890a8c09f0c_30 e
example : tests check_2890a8c09f0c_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第三十一条（节选）　历史文化名城、名镇和历史文化保护区所在地人民政府，应当采取措施支持历史街区的保护和改造，
明示途径核对
-/
def check_2890a8c09f0c_31 : Rule := ⟨"历史文化名城、名镇和历史文化保护区所在地人民政府，", .means, "采取", "措施", "支持历史街区的保护和改造"⟩
theorem rule_2890a8c09f0c_31 (e : Evidence) :
    review check_2890a8c09f0c_31 e = .met ↔ fulfilled check_2890a8c09f0c_31 e :=
  met_iff check_2890a8c09f0c_31 e
example : tests check_2890a8c09f0c_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第三十四条（节选）　历史文化名城、名镇和历史文化保护区所在地人民政府应当采取措施，有效治理废水、废气、固体废弃物的污染以及噪声、振动等公害改善环境质量。
明示途径核对
-/
def check_2890a8c09f0c_34 : Rule := ⟨"历史文化名城、名镇和历史文化保护区所在地人民政府", .means, "采取", "措施", "有效治理废水、废气、固体废弃物的污染以及噪声、振动等公害改善环境质量"⟩
theorem rule_2890a8c09f0c_34 (e : Evidence) :
    review check_2890a8c09f0c_34 e = .met ↔ fulfilled check_2890a8c09f0c_34 e :=
  met_iff check_2890a8c09f0c_34 e
example : tests check_2890a8c09f0c_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第四条（节选）　土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，应当采取有效措施，防止、减少土壤污染，
明示途径核对
-/
def check_0a2b1f5bf235_4 : Rule := ⟨"土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，", .means, "采取", "有效措施", "防止、减少土壤污染"⟩
theorem rule_0a2b1f5bf235_4 (e : Evidence) :
    review check_0a2b1f5bf235_4 e = .met ↔ fulfilled check_0a2b1f5bf235_4 e :=
  met_iff check_0a2b1f5bf235_4 e
example : tests check_0a2b1f5bf235_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第十一条（节选）　编制国民经济和社会发展规划、国土空间规划，布局重大建设项目，应当与本地区地下水资源条件和地下水保护要求相适应，
适应关系核对
-/
def check_3aa230e66e8c_11 : Rule := ⟨"编制国民经济和社会发展规划、国土空间规划，布局重大建设项目，", .relation, "与", "本地区地下水资源条件和地下水保护要求", "相适应"⟩
theorem rule_3aa230e66e8c_11 (e : Evidence) :
    review check_3aa230e66e8c_11 e = .met ↔ fulfilled check_3aa230e66e8c_11 e :=
  met_iff check_3aa230e66e8c_11 e
example : tests check_3aa230e66e8c_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第三十九条（节选）　矿产资源开采、地下工程建设，应当采取预防和保护措施，防止地下水污染。
明示途径核对
-/
def check_3aa230e66e8c_39 : Rule := ⟨"矿产资源开采、地下工程建设，", .means, "采取", "预防和保护措施", "防止地下水污染"⟩
theorem rule_3aa230e66e8c_39 (e : Evidence) :
    review check_3aa230e66e8c_39 e = .met ↔ fulfilled check_3aa230e66e8c_39 e :=
  met_iff check_3aa230e66e8c_39 e
example : tests check_3aa230e66e8c_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第三十五条（节选）　在工程建设过程中，建设单位应当采取防治措施，防止地质灾害的发生。
明示途径核对
-/
def check_e47db444bd04_35 : Rule := ⟨"在工程建设过程中，建设单位", .means, "采取", "防治措施", "防止地质灾害的发生"⟩
theorem rule_e47db444bd04_35 (e : Evidence) :
    review check_e47db444bd04_35 e = .met ↔ fulfilled check_e47db444bd04_35 e :=
  met_iff check_e47db444bd04_35 e
example : tests check_e47db444bd04_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第九条（节选）　省住房城乡建设主管部门、水行政主管部门应当依据各自职责，对相关供水规划实施情况进行监督检查。
遵照依据核对
-/
def check_447d787a3cf1_9 : Rule := ⟨"省住房城乡建设主管部门、水行政主管部门", .source, "依据", "各自职责", "对相关供水规划实施情况进行监督检查"⟩
theorem rule_447d787a3cf1_9 (e : Evidence) :
    review check_447d787a3cf1_9 e = .met ↔ fulfilled check_447d787a3cf1_9 e :=
  met_iff check_447d787a3cf1_9 e
example : tests check_447d787a3cf1_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第十九条（节选）　房地产权属证书上载明的面积应当与实际交付的面积相一致。
一致关系核对
-/
def check_6f9de4c4238f_19 : Rule := ⟨"房地产权属证书上载明的面积", .relation, "与", "实际交付的面积", "相一致"⟩
theorem rule_6f9de4c4238f_19 (e : Evidence) :
    review check_6f9de4c4238f_19 e = .met ↔ fulfilled check_6f9de4c4238f_19 e :=
  met_iff check_6f9de4c4238f_19 e
example : tests check_6f9de4c4238f_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第十条（节选）　城市绿地系统规划应当根据当地的特点，充分利用自然、人文条件，
遵照依据核对
-/
def check_bb839f39828d_10 : Rule := ⟨"城市绿地系统规划", .source, "根据", "当地的特点", "充分利用自然、人文条件"⟩
theorem rule_bb839f39828d_10 (e : Evidence) :
    review check_bb839f39828d_10 e = .met ↔ fulfilled check_bb839f39828d_10 e :=
  met_iff check_bb839f39828d_10 e
example : tests check_bb839f39828d_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第八条（节选）　划定基本农田保护区应当根据当地的自然和社会经济条件，合理布局，
遵照依据核对
-/
def check_34af40edb745_8 : Rule := ⟨"划定基本农田保护区", .source, "根据", "当地的自然和社会经济条件", "合理布局"⟩
theorem rule_34af40edb745_8 (e : Evidence) :
    review check_34af40edb745_8 e = .met ↔ fulfilled check_34af40edb745_8 e :=
  met_iff check_34af40edb745_8 e
example : tests check_34af40edb745_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第三十三条（节选）　工业园区（工业集中区）应当按照生态环境主管部门的要求安装大气污染监测监控系统，
遵照依据核对
-/
def check_30fd59594ff7_33 : Rule := ⟨"工业园区（工业集中区）", .source, "按照", "生态环境主管部门的要求", "安装大气污染监测监控系统"⟩
theorem rule_30fd59594ff7_33 (e : Evidence) :
    review check_30fd59594ff7_33 e = .met ↔ fulfilled check_30fd59594ff7_33 e :=
  met_iff check_30fd59594ff7_33 e
example : tests check_30fd59594ff7_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第三十四条（节选）　太湖流域市、县（市、区）人民政府应当采取有效措施，加快调整产业结构，
明示途径核对
-/
def check_f5c26ac4078e_34 : Rule := ⟨"太湖流域市、县（市、区）人民政府", .means, "采取", "有效措施", "加快调整产业结构"⟩
theorem rule_f5c26ac4078e_34 (e : Evidence) :
    review check_f5c26ac4078e_34 e = .met ↔ fulfilled check_f5c26ac4078e_34 e :=
  met_iff check_f5c26ac4078e_34 e
example : tests check_f5c26ac4078e_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第十一条（节选）　学校应当根据不同年龄学生的身心特点开展体育教学活动，
遵照依据核对
-/
def check_13606added3b_11 : Rule := ⟨"学校", .source, "根据", "不同年龄学生的身心特点", "开展体育教学活动"⟩
theorem rule_13606added3b_11 (e : Evidence) :
    review check_13606added3b_11 e = .met ↔ fulfilled check_13606added3b_11 e :=
  met_iff check_13606added3b_11 e
example : tests check_13606added3b_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第二十条（节选）　有关生产经营单位应当按照国家规定提取和使用安全生产费用，专项用于保障和改善安全生产条件。
遵照依据核对
-/
def check_003a0d56f5bc_20 : Rule := ⟨"有关生产经营单位", .source, "按照", "国家规定提取和使用安全生产费用", "专项用于保障和改善安全生产条件"⟩
theorem rule_003a0d56f5bc_20 (e : Evidence) :
    review check_003a0d56f5bc_20 e = .met ↔ fulfilled check_003a0d56f5bc_20 e :=
  met_iff check_003a0d56f5bc_20 e
example : tests check_003a0d56f5bc_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第二十三条（节选）　建设工程设计应当与周边城乡环境相协调，
协调关系核对
-/
def check_35d9f85b351c_23 : Rule := ⟨"建设工程设计", .relation, "与", "周边城乡环境", "相协调"⟩
theorem rule_35d9f85b351c_23 (e : Evidence) :
    review check_35d9f85b351c_23 e = .met ↔ fulfilled check_35d9f85b351c_23 e :=
  met_iff check_35d9f85b351c_23 e
example : tests check_35d9f85b351c_23 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第四十五条（节选）　县级以上的地方各级人民代表大会常务委员会和乡级人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_082aca1a2496_45 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会和乡级人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_082aca1a2496_45 (e : Evidence) :
    review check_082aca1a2496_45 e = .met ↔ fulfilled check_082aca1a2496_45 e :=
  met_iff check_082aca1a2496_45 e
example : tests check_082aca1a2496_45 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第三十二条（节选）　各地应当采取有效措施推进妇幼保健计划生育服务机构标准化建设。
明示途径核对
-/
def check_74545fd0383b_32 : Rule := ⟨"各地", .means, "采取", "有效措施", "推进妇幼保健计划生育服务机构标准化建设"⟩
theorem rule_74545fd0383b_32 (e : Evidence) :
    review check_74545fd0383b_32 e = .met ↔ fulfilled check_74545fd0383b_32 e :=
  met_iff check_74545fd0383b_32 e
example : tests check_74545fd0383b_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第二十条（节选）　高等学校、职业院校（含技工院校）应当根据市场需求状况调整专业和课程设置，
遵照依据核对
-/
def check_496d2491ef89_20 : Rule := ⟨"高等学校、职业院校（含技工院校）", .source, "根据", "市场需求状况", "调整专业和课程设置"⟩
theorem rule_496d2491ef89_20 (e : Evidence) :
    review check_496d2491ef89_20 e = .met ↔ fulfilled check_496d2491ef89_20 e :=
  met_iff check_496d2491ef89_20 e
example : tests check_496d2491ef89_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第二十三条（节选）　工程建设中介服务机构收取中介服务费用应当按国家和省人民政府有关规定执行。
遵照依据核对
-/
def check_1c8035c2d78a_23 : Rule := ⟨"工程建设中介服务机构收取中介服务费用", .source, "按", "国家和省人民政府有关规定", "执行"⟩
theorem rule_1c8035c2d78a_23 (e : Evidence) :
    review check_1c8035c2d78a_23 e = .met ↔ fulfilled check_1c8035c2d78a_23 e :=
  met_iff check_1c8035c2d78a_23 e
example : tests check_1c8035c2d78a_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第九条（节选）　国家级和省级各类产业园区应当根据所在地的循环经济发展规划制定实施方案，报所在地设区的市、县（市）人民政府批准。
遵照依据核对
-/
def check_e3de8dab7a2d_9 : Rule := ⟨"国家级和省级各类产业园区", .source, "根据", "所在地的循环经济发展规划制定实施方案", "报所在地设区的市、县（市）人民政府批准"⟩
theorem rule_e3de8dab7a2d_9 (e : Evidence) :
    review check_e3de8dab7a2d_9 e = .met ↔ fulfilled check_e3de8dab7a2d_9 e :=
  met_iff check_e3de8dab7a2d_9 e
example : tests check_e3de8dab7a2d_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第三十条（节选）　县级以上地方人民政府以及有关部门应当结合本地区实际，培育云计算、大数据、区块链、人工智能等新兴数字产业，
结合情形核对
-/
def check_fbaa91550a49_30 : Rule := ⟨"县级以上地方人民政府以及有关部门", .circumstance, "结合", "本地区实际", "培育云计算、大数据、区块链、人工智能等新兴数字产业"⟩
theorem rule_fbaa91550a49_30 (e : Evidence) :
    review check_fbaa91550a49_30 e = .met ↔ fulfilled check_fbaa91550a49_30 e :=
  met_iff check_fbaa91550a49_30 e
example : tests check_fbaa91550a49_30 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第六十三条（节选）　各地区、各部门应当按照数据分类分级保护制度，对本地区、本部门以及相关行业、领域的数据开展分类分级管理，
遵照依据核对
-/
def check_fbaa91550a49_63 : Rule := ⟨"各地区、各部门", .source, "按照", "数据分类分级保护制度", "对本地区、本部门以及相关行业、领域的数据开展分类分级管理"⟩
theorem rule_fbaa91550a49_63 (e : Evidence) :
    review check_fbaa91550a49_63 e = .met ↔ fulfilled check_fbaa91550a49_63 e :=
  met_iff check_fbaa91550a49_63 e
example : tests check_fbaa91550a49_63 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第二十三条（节选）　上级政府部门通过垂直管理业务信息系统收集的公共数据，应当按照本行业管理要求和属地原则，完整、准确、及时地向下级政府部门回流。
遵照依据核对
-/
def check_6b8312be9606_23 : Rule := ⟨"上级政府部门通过垂直管理业务信息系统收集的公共数据，", .source, "按照", "本行业管理要求和属地原则", "完整、准确、及时地向下级政府部门回流"⟩
theorem rule_6b8312be9606_23 (e : Evidence) :
    review check_6b8312be9606_23 e = .met ↔ fulfilled check_6b8312be9606_23 e :=
  met_iff check_6b8312be9606_23 e
example : tests check_6b8312be9606_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第十二条（节选）　在文物保护单位的建设控制地带内进行建设工程，建设工程项目应当与文物保护单位的周边环境、历史风貌相协调，
协调关系核对
-/
def check_42e7901bd425_12 : Rule := ⟨"在文物保护单位的建设控制地带内进行建设工程，建设工程项目", .relation, "与", "文物保护单位的周边环境、历史风貌", "相协调"⟩
theorem rule_42e7901bd425_12 (e : Evidence) :
    review check_42e7901bd425_12 e = .met ↔ fulfilled check_42e7901bd425_12 e :=
  met_iff check_42e7901bd425_12 e
example : tests check_42e7901bd425_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第十七条（节选）　文物保护工程施工应当按照文物行政部门批准的修缮计划和工程设计方案进行。
遵照依据核对
-/
def check_42e7901bd425_17 : Rule := ⟨"文物保护工程施工", .source, "按照", "文物行政部门批准的修缮计划和工程设计方案", "进行"⟩
theorem rule_42e7901bd425_17 (e : Evidence) :
    review check_42e7901bd425_17 e = .met ↔ fulfilled check_42e7901bd425_17 e :=
  met_iff check_42e7901bd425_17 e
example : tests check_42e7901bd425_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第四十四条（节选）　旅游景区应当按照国家和地方标准设置供水、供电、供气、停车场、厕所、通讯设施、无障碍设施等旅游配套服务和辅助设施，
遵照依据核对
-/
def check_744ed1c0d3b9_44 : Rule := ⟨"旅游景区", .source, "按照", "国家和地方标准", "设置供水、供电、供气、停车场、厕所、通讯设施、无障碍设施等旅游配套服务和辅助设施"⟩
theorem rule_744ed1c0d3b9_44 (e : Evidence) :
    review check_744ed1c0d3b9_44 e = .met ↔ fulfilled check_744ed1c0d3b9_44 e :=
  met_iff check_744ed1c0d3b9_44 e
example : tests check_744ed1c0d3b9_44 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第三十六条（节选）　无线电有关行业组织应当按照章程，加强行业自律和诚信建设，
遵照依据核对
-/
def check_e2af60b177f9_36 : Rule := ⟨"无线电有关行业组织", .source, "按照", "章程", "加强行业自律和诚信建设"⟩
theorem rule_e2af60b177f9_36 (e : Evidence) :
    review check_e2af60b177f9_36 e = .met ↔ fulfilled check_e2af60b177f9_36 e :=
  met_iff check_e2af60b177f9_36 e
example : tests check_e2af60b177f9_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第七条（节选）　家庭、学校、国家机关和社会应当采取多种形式，教育和帮助未成年人维护自己的合法权益，
明示途径核对
-/
def check_46d6ebc11c89_7 : Rule := ⟨"家庭、学校、国家机关和社会", .means, "采取", "多种形式", "教育和帮助未成年人维护自己的合法权益"⟩
theorem rule_46d6ebc11c89_7 (e : Evidence) :
    review check_46d6ebc11c89_7 e = .met ↔ fulfilled check_46d6ebc11c89_7 e :=
  met_iff check_46d6ebc11c89_7 e
example : tests check_46d6ebc11c89_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第二十一条（节选）　检验检测机构通过采样、抽样等方式获取样品的，应当按照相关规定与委托人约定采样、抽样、保存、运输的具体要求，对样品的代表性、真实性和有效性负责。
遵照依据核对
-/
def check_b8e7e3acf88d_21 : Rule := ⟨"检验检测机构通过采样、抽样等方式获取样品的，", .source, "按照", "相关规定与委托人约定采样、抽样、保存、运输的具体要求", "对样品的代表性、真实性和有效性负责"⟩
theorem rule_b8e7e3acf88d_21 (e : Evidence) :
    review check_b8e7e3acf88d_21 e = .met ↔ fulfilled check_b8e7e3acf88d_21 e :=
  met_iff check_b8e7e3acf88d_21 e
example : tests check_b8e7e3acf88d_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第二十七条（节选）　运输机场突发事件应急预案应当按照国家有关规定制定，
遵照依据核对
-/
def check_7995fee0d640_27 : Rule := ⟨"运输机场突发事件应急预案", .source, "按照", "国家有关规定", "制定"⟩
theorem rule_7995fee0d640_27 (e : Evidence) :
    review check_7995fee0d640_27 e = .met ↔ fulfilled check_7995fee0d640_27 e :=
  met_iff check_7995fee0d640_27 e
example : tests check_7995fee0d640_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第二十四条（节选）　地方金融管理部门应当采取措施引导银行业金融机构和地方金融组织完善监管考核和激励机制，
明示途径核对
-/
def check_4db926376db4_24 : Rule := ⟨"地方金融管理部门", .means, "采取", "措施", "引导银行业金融机构和地方金融组织完善监管考核和激励机制"⟩
theorem rule_4db926376db4_24 (e : Evidence) :
    review check_4db926376db4_24 e = .met ↔ fulfilled check_4db926376db4_24 e :=
  met_iff check_4db926376db4_24 e
example : tests check_4db926376db4_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第六十五条（节选）　有关部门应当通过宣传解读、工作指引等方式，指导、帮助民营经济组织在适应调整期内符合政策要求。
明示途径核对
-/
def check_4db926376db4_65 : Rule := ⟨"有关部门", .means, "通过", "宣传解读、工作指引等方式", "指导、帮助民营经济组织在适应调整期内符合政策要求"⟩
theorem rule_4db926376db4_65 (e : Evidence) :
    review check_4db926376db4_65 e = .met ↔ fulfilled check_4db926376db4_65 e :=
  met_iff check_4db926376db4_65 e
example : tests check_4db926376db4_65 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第十四条（节选）　县级以上地方人民政府负责保护气候资源，应当采取节能减排、湿地保护、城乡绿化等生态环境保护措施，减少影响气候环境的废弃物的产生和排放，
明示途径核对
-/
def check_e79c9ce463b2_14 : Rule := ⟨"县级以上地方人民政府负责保护气候资源，", .means, "采取", "节能减排、湿地保护、城乡绿化等生态环境保护措施", "减少影响气候环境的废弃物的产生和排放"⟩
theorem rule_e79c9ce463b2_14 (e : Evidence) :
    review check_e79c9ce463b2_14 e = .met ↔ fulfilled check_e79c9ce463b2_14 e :=
  met_iff check_e79c9ce463b2_14 e
example : tests check_e79c9ce463b2_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第二十五条（节选）　遇险船舶、设施、航空器及其人员应当采取措施进行自救。
明示途径核对
-/
def check_87c1b1e47fd8_25 : Rule := ⟨"遇险船舶、设施、航空器及其人员", .means, "采取", "措施", "进行自救"⟩
theorem rule_87c1b1e47fd8_25 (e : Evidence) :
    review check_87c1b1e47fd8_25 e = .met ↔ fulfilled check_87c1b1e47fd8_25 e :=
  met_iff check_87c1b1e47fd8_25 e
example : tests check_87c1b1e47fd8_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第二十五条（节选）　防汛期间，在超过警戒水位的河道、湖泊内行驶的船舶和在堤防上行驶的车辆及生产、施工作业等活动，都必须按照防洪安全的要求，服从防汛部门的统一指挥。
遵照依据核对
-/
def check_09d692cefa33_25 : Rule := ⟨"防汛期间，在超过警戒水位的河道、湖泊内行驶的船舶和在堤防上行驶的车辆及生产、施工作业等活动，都", .source, "按照", "防洪安全的要求", "服从防汛部门的统一指挥"⟩
theorem rule_09d692cefa33_25 (e : Evidence) :
    review check_09d692cefa33_25 e = .met ↔ fulfilled check_09d692cefa33_25 e :=
  met_iff check_09d692cefa33_25 e
example : tests check_09d692cefa33_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第十八条（节选）　地方各级人民政府应当采取措施，推广节水工艺和节水设备、产品，
明示途径核对
-/
def check_2ec49ccdef84_18 : Rule := ⟨"地方各级人民政府", .means, "采取", "措施", "推广节水工艺和节水设备、产品"⟩
theorem rule_2ec49ccdef84_18 (e : Evidence) :
    review check_2ec49ccdef84_18 e = .met ↔ fulfilled check_2ec49ccdef84_18 e :=
  met_iff check_2ec49ccdef84_18 e
example : tests check_2ec49ccdef84_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第十五条（节选）　从事地理国情监测的单位应当按照国家统一的规范和标准，定期监测、统计和分析地理国情，
遵照依据核对
-/
def check_c6c452e0011e_15 : Rule := ⟨"从事地理国情监测的单位", .source, "按照", "国家统一的规范和标准", "定期监测、统计和分析地理国情"⟩
theorem rule_c6c452e0011e_15 (e : Evidence) :
    review check_c6c452e0011e_15 e = .met ↔ fulfilled check_c6c452e0011e_15 e :=
  met_iff check_c6c452e0011e_15 e
example : tests check_c6c452e0011e_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第四十二条（节选）　建设卫星导航定位基准站的，建设单位应当按照国家有关规定，报测绘地理信息主管部门备案，
遵照依据核对
-/
def check_c6c452e0011e_42 : Rule := ⟨"建设卫星导航定位基准站的，建设单位", .source, "按照", "国家有关规定", "报测绘地理信息主管部门备案"⟩
theorem rule_c6c452e0011e_42 (e : Evidence) :
    review check_c6c452e0011e_42 e = .met ↔ fulfilled check_c6c452e0011e_42 e :=
  met_iff check_c6c452e0011e_42 e
example : tests check_c6c452e0011e_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第二十九条（节选）　制造、改造渔业船舶，应当按照渔业船网工具指标核定的内容进行。
遵照依据核对
-/
def check_8b440ac3f355_29 : Rule := ⟨"制造、改造渔业船舶，", .source, "按照", "渔业船网工具指标", "核定的内容进行"⟩
theorem rule_8b440ac3f355_29 (e : Evidence) :
    review check_8b440ac3f355_29 e = .met ↔ fulfilled check_8b440ac3f355_29 e :=
  met_iff check_8b440ac3f355_29 e
example : tests check_8b440ac3f355_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第十八条（节选）　生产经营单位将其生产经营场所分割出租给其他生产经营单位从事生产、储存活动的，出租方应当按照规定进行统一协调、管理，
遵照依据核对
-/
def check_b926d136596c_18 : Rule := ⟨"生产经营单位将其生产经营场所分割出租给其他生产经营单位从事生产、储存活动的，出租方", .source, "按照", "规定", "进行统一协调、管理"⟩
theorem rule_b926d136596c_18 (e : Evidence) :
    review check_b926d136596c_18 e = .met ↔ fulfilled check_b926d136596c_18 e :=
  met_iff check_b926d136596c_18 e
example : tests check_b926d136596c_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第八条（节选）　生态公益林规划应当与土地利用总体规划、林业长远规划、水土保持规划、城市总体规划、村镇规划、风景名胜区规划以及其他有关规划相协调。
协调关系核对
-/
def check_d0f5e6a79d4f_8 : Rule := ⟨"生态公益林规划", .relation, "与", "土地利用总体规划、林业长远规划、水土保持规划、城市总体规划、村镇规划、风景名胜区规划以及其他有关规划", "相协调"⟩
theorem rule_d0f5e6a79d4f_8 (e : Evidence) :
    review check_d0f5e6a79d4f_8 e = .met ↔ fulfilled check_d0f5e6a79d4f_8 e :=
  met_iff check_d0f5e6a79d4f_8 e
example : tests check_d0f5e6a79d4f_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第四十条（节选）　生态修复应当采取自然恢复为主、自然恢复与人工修复相结合的方式，提升生态系统自我恢复能力，
明示途径核对
-/
def check_494db03361b4_40 : Rule := ⟨"生态修复", .means, "采取", "自然恢复为主、自然恢复与人工修复相结合的方式", "提升生态系统自我恢复能力"⟩
theorem rule_494db03361b4_40 (e : Evidence) :
    review check_494db03361b4_40 e = .met ↔ fulfilled check_494db03361b4_40 e :=
  met_iff check_494db03361b4_40 e
example : tests check_494db03361b4_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第三十四条（节选）　电力企业和电力设施所有人、管理人，应当根据国家和省的规定设立并维护安全警示标志。
遵照依据核对
-/
def check_f19cabe5c762_34 : Rule := ⟨"电力企业和电力设施所有人、管理人，", .source, "根据", "国家和省的规定", "设立并维护安全警示标志"⟩
theorem rule_f19cabe5c762_34 (e : Evidence) :
    review check_f19cabe5c762_34 e = .met ↔ fulfilled check_f19cabe5c762_34 e :=
  met_iff check_f19cabe5c762_34 e
example : tests check_f19cabe5c762_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第四十二条（节选）　电力市场主体应当按照电力市场信息披露要求提供有关信息，
遵照依据核对
-/
def check_f19cabe5c762_42 : Rule := ⟨"电力市场主体", .source, "按照", "电力市场信息披露要求", "提供有关信息"⟩
theorem rule_f19cabe5c762_42 (e : Evidence) :
    review check_f19cabe5c762_42 e = .met ↔ fulfilled check_f19cabe5c762_42 e :=
  met_iff check_f19cabe5c762_42 e
example : tests check_f19cabe5c762_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第二十一条（节选）　社会保险行政部门、税务机关、财政部门应当按照各自的职责分工，相互配合和支持，
遵照依据核对
-/
def check_5503d16dbad6_21 : Rule := ⟨"社会保险行政部门、税务机关、财政部门", .source, "按照", "各自的职责分工", "相互配合和支持"⟩
theorem rule_5503d16dbad6_21 (e : Evidence) :
    review check_5503d16dbad6_21 e = .met ↔ fulfilled check_5503d16dbad6_21 e :=
  met_iff check_5503d16dbad6_21 e
example : tests check_5503d16dbad6_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第六十三条（节选）　社会信用综合管理部门、行业领域信用管理部门、公共信用信息提供单位、公共信用信息工作机构、市场信用信息采集单位，应当采取提供查询服务等措施，保障信用主体的知情权。
明示途径核对
-/
def check_1e7b9c7ee0a1_63 : Rule := ⟨"社会信用综合管理部门、行业领域信用管理部门、公共信用信息提供单位、公共信用信息工作机构、市场信用信息采集单位，", .means, "采取", "提供查询服务等措施", "保障信用主体的知情权"⟩
theorem rule_1e7b9c7ee0a1_63 (e : Evidence) :
    review check_1e7b9c7ee0a1_63 e = .met ↔ fulfilled check_1e7b9c7ee0a1_63 e :=
  met_iff check_1e7b9c7ee0a1_63 e
example : tests check_1e7b9c7ee0a1_63 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第二十五条（节选）　省、设区的市、县（市、区）社科联应当通过数字化、信息化等技术手段，建设社会科学普及信息化网络平台，
明示途径核对
-/
def check_7c737ddaa256_25 : Rule := ⟨"省、设区的市、县（市、区）社科联", .means, "通过", "数字化、信息化等技术手段", "建设社会科学普及信息化网络平台"⟩
theorem rule_7c737ddaa256_25 (e : Evidence) :
    review check_7c737ddaa256_25 e = .met ↔ fulfilled check_7c737ddaa256_25 e :=
  met_iff check_7c737ddaa256_25 e
example : tests check_7c737ddaa256_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第八条（节选）　财政部门、有关部门应当通过政策解读、咨询解答、人员培训等方式，为中小微企业提供指导和服务，
明示途径核对
-/
def check_4f7a9ca15ba2_8 : Rule := ⟨"财政部门、有关部门", .means, "通过", "政策解读、咨询解答、人员培训等方式", "为中小微企业提供指导和服务"⟩
theorem rule_4f7a9ca15ba2_8 (e : Evidence) :
    review check_4f7a9ca15ba2_8 e = .met ↔ fulfilled check_4f7a9ca15ba2_8 e :=
  met_iff check_4f7a9ca15ba2_8 e
example : tests check_4f7a9ca15ba2_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第十七条（节选）　注册会计师协会、资产评估协会、注册税务师协会、代理记账协会等协会（以下统称行业协会），应当依照法律、法规和章程加强会员管理，
遵照依据核对
-/
def check_4f7a9ca15ba2_17 : Rule := ⟨"注册会计师协会、资产评估协会、注册税务师协会、代理记账协会等协会（以下统称行业协会），", .source, "依照", "法律、法规和章程", "加强会员管理"⟩
theorem rule_4f7a9ca15ba2_17 (e : Evidence) :
    review check_4f7a9ca15ba2_17 e = .met ↔ fulfilled check_4f7a9ca15ba2_17 e :=
  met_iff check_4f7a9ca15ba2_17 e
example : tests check_4f7a9ca15ba2_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第十七条（节选）　从事房产面积测绘的单位，应当根据国家规定，具备相应的资格。
遵照依据核对
-/
def check_cd12087beec2_17 : Rule := ⟨"从事房产面积测绘的单位，", .source, "根据", "国家规定", "具备相应的资格"⟩
theorem rule_cd12087beec2_17 (e : Evidence) :
    review check_cd12087beec2_17 e = .met ↔ fulfilled check_cd12087beec2_17 e :=
  met_iff check_cd12087beec2_17 e
example : tests check_cd12087beec2_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第十九条（节选）　沿线地区实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，
遵照依据核对
-/
def check_0da37261e464_19 : Rule := ⟨"沿线地区实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家规定", "安装、使用、维护污染物排放自动监测设备"⟩
theorem rule_0da37261e464_19 (e : Evidence) :
    review check_0da37261e464_19 e = .met ↔ fulfilled check_0da37261e464_19 e :=
  met_iff check_0da37261e464_19 e
example : tests check_0da37261e464_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第四十条（节选）　通榆河以及主要供水河道沿岸两侧应当采取人工湿地、水源涵养林、沿河沿湖植被缓冲带和隔离带等生态环境治理与保护措施，提高水环境承载能力。
明示途径核对
-/
def check_0da37261e464_40 : Rule := ⟨"通榆河以及主要供水河道沿岸两侧", .means, "采取", "人工湿地、水源涵养林、沿河沿湖植被缓冲带和隔离带等生态环境治理与保护措施", "提高水环境承载能力"⟩
theorem rule_0da37261e464_40 (e : Evidence) :
    review check_0da37261e464_40 e = .met ↔ fulfilled check_0da37261e464_40 e :=
  met_iff check_0da37261e464_40 e
example : tests check_0da37261e464_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第二十九条（节选）　设区的市、县（市、区）人民政府应当根据本行政区域道路运输发展规划和节能环保的要求，综合考虑人口规模、交通流量、交通结构、出行需求等因素，
遵照依据核对
-/
def check_11c787d5efb1_29 : Rule := ⟨"设区的市、县（市、区）人民政府", .source, "根据", "本行政区域道路运输发展规划和节能环保的要求", "综合考虑人口规模、交通流量、交通结构、出行需求等因素"⟩
theorem rule_11c787d5efb1_29 (e : Evidence) :
    review check_11c787d5efb1_29 e = .met ↔ fulfilled check_11c787d5efb1_29 e :=
  met_iff check_11c787d5efb1_29 e
example : tests check_11c787d5efb1_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第七条（节选）　邮政企业、快递企业应当按照国家和省有关规定，为用户提供迅速、准确、安全、方便的服务。
遵照依据核对
-/
def check_9bfbcb0f3f29_7 : Rule := ⟨"邮政企业、快递企业", .source, "按照", "国家和省有关规定", "为用户提供迅速、准确、安全、方便的服务"⟩
theorem rule_9bfbcb0f3f29_7 (e : Evidence) :
    review check_9bfbcb0f3f29_7 e = .met ↔ fulfilled check_9bfbcb0f3f29_7 e :=
  met_iff check_9bfbcb0f3f29_7 e
example : tests check_9bfbcb0f3f29_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第二十九条（节选）　邮政企业应当按照规定使用财政补贴资金和专项资金，
遵照依据核对
-/
def check_9bfbcb0f3f29_29 : Rule := ⟨"邮政企业", .source, "按照", "规定", "使用财政补贴资金和专项资金"⟩
theorem rule_9bfbcb0f3f29_29 (e : Evidence) :
    review check_9bfbcb0f3f29_29 e = .met ↔ fulfilled check_9bfbcb0f3f29_29 e :=
  met_iff check_9bfbcb0f3f29_29 e
example : tests check_9bfbcb0f3f29_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第三十七条（节选）　投递快件使用摩托车、电动自行车等车辆的，应当采取措施，保障快件安全。
明示途径核对
-/
def check_9bfbcb0f3f29_37 : Rule := ⟨"投递快件使用摩托车、电动自行车等车辆的，", .means, "采取", "措施", "保障快件安全"⟩
theorem rule_9bfbcb0f3f29_37 (e : Evidence) :
    review check_9bfbcb0f3f29_37 e = .met ↔ fulfilled check_9bfbcb0f3f29_37 e :=
  met_iff check_9bfbcb0f3f29_37 e
example : tests check_9bfbcb0f3f29_37 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第二十三条（节选）　沿江地区县级以上人民政府应当采取措施，确保实现省人民政府确定的重点水污染物排放总量控制目标。
明示途径核对
-/
def check_d9f6219c5c9a_23 : Rule := ⟨"沿江地区县级以上人民政府", .means, "采取", "措施", "确保实现省人民政府确定的重点水污染物排放总量控制目标"⟩
theorem rule_d9f6219c5c9a_23 (e : Evidence) :
    review check_d9f6219c5c9a_23 e = .met ↔ fulfilled check_d9f6219c5c9a_23 e :=
  met_iff check_d9f6219c5c9a_23 e
example : tests check_d9f6219c5c9a_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第三十条（节选）　沿江县级以上地方人民政府应当根据港口发展要求制定港口岸电设施、船舶受电设施建设和改造计划并组织实施，
遵照依据核对
-/
def check_f7c43b52ef60_30 : Rule := ⟨"沿江县级以上地方人民政府", .source, "根据", "港口发展要求", "制定港口岸电设施、船舶受电设施建设和改造计划并组织实施"⟩
theorem rule_f7c43b52ef60_30 (e : Evidence) :
    review check_f7c43b52ef60_30 e = .met ↔ fulfilled check_f7c43b52ef60_30 e :=
  met_iff check_f7c43b52ef60_30 e
example : tests check_f7c43b52ef60_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
