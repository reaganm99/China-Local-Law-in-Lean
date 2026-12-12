import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第十四条（节选）　净月区管委会应当根据净月潭风景区规划，合理利用净月潭风景区资源，
遵照依据核对
-/
def check_af72032b615f_14 : Rule := ⟨"净月区管委会", .source, "根据", "净月潭风景区规划", "合理利用净月潭风景区资源"⟩
theorem rule_af72032b615f_14 (e : Evidence) :
    review check_af72032b615f_14 e = .met ↔ fulfilled check_af72032b615f_14 e :=
  met_iff check_af72032b615f_14 e
example : tests check_af72032b615f_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第十七条（节选）　净月区管委会应当根据国家相关规定，有计划地实施退耕（村、企）还林、还湿、还草和矿山复绿、林相改造工程，
遵照依据核对
-/
def check_af72032b615f_17 : Rule := ⟨"净月区管委会", .source, "根据", "国家相关规定", "有计划地实施退耕（村、企）还林、还湿、还草和矿山复绿、林相改造工程"⟩
theorem rule_af72032b615f_17 (e : Evidence) :
    review check_af72032b615f_17 e = .met ↔ fulfilled check_af72032b615f_17 e :=
  met_iff check_af72032b615f_17 e
example : tests check_af72032b615f_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第二十二条（节选）　市、县（市）区、乡（镇）人民政府应当按照政府引导、农民自愿、市场运作、政策支持的原则，培育壮大家庭农场、农民专业合作社、专业大户、农业企业等新型农业经营主体。
遵照依据核对
-/
def check_d99aee4c0f45_22 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", .source, "按照", "政府引导、农民自愿、市场运作、政策支持的原则", "培育壮大家庭农场、农民专业合作社、专业大户、农业企业等新型农业经营主体"⟩
theorem rule_d99aee4c0f45_22 (e : Evidence) :
    review check_d99aee4c0f45_22 e = .met ↔ fulfilled check_d99aee4c0f45_22 e :=
  met_iff check_d99aee4c0f45_22 e
example : tests check_d99aee4c0f45_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第八条（节选）　伊通河城区段沿岸两侧的城市建设，应当与伊通河城区段总体规划相协调。
协调关系核对
-/
def check_e9fe6c53d35b_8 : Rule := ⟨"伊通河城区段沿岸两侧的城市建设，", .relation, "与", "伊通河城区段总体规划", "相协调"⟩
theorem rule_e9fe6c53d35b_8 (e : Evidence) :
    review check_e9fe6c53d35b_8 e = .met ↔ fulfilled check_e9fe6c53d35b_8 e :=
  met_iff check_e9fe6c53d35b_8 e
example : tests check_e9fe6c53d35b_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第四十四条（节选）　不具备安装水表条件的，以及具备装表条件因用户原因未安装水表的，城市供水企业应当按照供用水合同约定执行。
遵照依据核对
-/
def check_7b8391d0e3f8_44 : Rule := ⟨"不具备安装水表条件的，以及具备装表条件因用户原因未安装水表的，城市供水企业", .source, "按照", "供用水合同约定", "执行"⟩
theorem rule_7b8391d0e3f8_44 (e : Evidence) :
    review check_7b8391d0e3f8_44 e = .met ↔ fulfilled check_7b8391d0e3f8_44 e :=
  met_iff check_7b8391d0e3f8_44 e
example : tests check_7b8391d0e3f8_44 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第六条（节选）　发展与改革、财政、规划、国土、建设、园林、劳动和社会保障、民政、教育、文化、广电、科技等有关部门，应当按照各自职能，履行全民健身工作的有关职责。
遵照依据核对
-/
def check_a12901c45cbf_6 : Rule := ⟨"发展与改革、财政、规划、国土、建设、园林、劳动和社会保障、民政、教育、文化、广电、科技等有关部门，", .source, "按照", "各自职能", "履行全民健身工作的有关职责"⟩
theorem rule_a12901c45cbf_6 (e : Evidence) :
    review check_a12901c45cbf_6 e = .met ↔ fulfilled check_a12901c45cbf_6 e :=
  met_iff check_a12901c45cbf_6 e
example : tests check_a12901c45cbf_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第十五条（节选）　市、县（市）区有关主管部门应当按照职责分工，对农村环境治理基础设施建设、运行、管护进行技术指导和监督检查。
遵照依据核对
-/
def check_b66879de6dcf_15 : Rule := ⟨"市、县（市）区有关主管部门", .source, "按照", "职责分工", "对农村环境治理基础设施建设、运行、管护进行技术指导和监督检查"⟩
theorem rule_b66879de6dcf_15 (e : Evidence) :
    review check_b66879de6dcf_15 e = .met ↔ fulfilled check_b66879de6dcf_15 e :=
  met_iff check_b66879de6dcf_15 e
example : tests check_b66879de6dcf_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第十一条（节选）　历史文化名城保护应当与建立城乡历史文化保护传承体系相结合。
结合关系核对
-/
def check_f7ea3c4dc2b8_11 : Rule := ⟨"历史文化名城保护", .relation, "与", "建立城乡历史文化保护传承体系", "相结合"⟩
theorem rule_f7ea3c4dc2b8_11 (e : Evidence) :
    review check_f7ea3c4dc2b8_11 e = .met ↔ fulfilled check_f7ea3c4dc2b8_11 e :=
  met_iff check_f7ea3c4dc2b8_11 e
example : tests check_f7ea3c4dc2b8_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第二十三条（节选）　保护规划期限应当与国家、省规定的有关规划期限相一致。
一致关系核对
-/
def check_f7ea3c4dc2b8_23 : Rule := ⟨"保护规划期限", .relation, "与", "国家、省规定的有关规划期限", "相一致"⟩
theorem rule_f7ea3c4dc2b8_23 (e : Evidence) :
    review check_f7ea3c4dc2b8_23 e = .met ↔ fulfilled check_f7ea3c4dc2b8_23 e :=
  met_iff check_f7ea3c4dc2b8_23 e
example : tests check_f7ea3c4dc2b8_23 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第三十二条（节选）　上述外部设施的设置，应当与历史建筑的外立面相协调。
协调关系核对
-/
def check_f7ea3c4dc2b8_32 : Rule := ⟨"上述外部设施的设置，", .relation, "与", "历史建筑的外立面", "相协调"⟩
theorem rule_f7ea3c4dc2b8_32 (e : Evidence) :
    review check_f7ea3c4dc2b8_32 e = .met ↔ fulfilled check_f7ea3c4dc2b8_32 e :=
  met_iff check_f7ea3c4dc2b8_32 e
example : tests check_f7ea3c4dc2b8_32 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第五条（节选）　出租汽车行业发展应当与本市经济和社会发展总体水平相适应，
适应关系核对
-/
def check_8fad988accee_5 : Rule := ⟨"出租汽车行业发展", .relation, "与", "本市经济和社会发展总体水平", "相适应"⟩
theorem rule_8fad988accee_5 (e : Evidence) :
    review check_8fad988accee_5 e = .met ↔ fulfilled check_8fad988accee_5 e :=
  met_iff check_8fad988accee_5 e
example : tests check_8fad988accee_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第十条（节选）　城市生态绿地系统规划应当根据本地的特点，科学利用地形、地貌、水体、植被和历史文化遗址等自然、人文条件，
遵照依据核对
-/
def check_6bf7c35e6774_10 : Rule := ⟨"城市生态绿地系统规划", .source, "根据", "本地的特点", "科学利用地形、地貌、水体、植被和历史文化遗址等自然、人文条件"⟩
theorem rule_6bf7c35e6774_10 (e : Evidence) :
    review check_6bf7c35e6774_10 e = .met ↔ fulfilled check_6bf7c35e6774_10 e :=
  met_iff check_6bf7c35e6774_10 e
example : tests check_6bf7c35e6774_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第十五条（节选）　各用水单位必须按规定安装水表。
遵照依据核对
-/
def check_fcab172d4a99_15 : Rule := ⟨"各用水单位", .source, "按", "规定", "安装水表"⟩
theorem rule_fcab172d4a99_15 (e : Evidence) :
    review check_fcab172d4a99_15 e = .met ↔ fulfilled check_fcab172d4a99_15 e :=
  met_iff check_fcab172d4a99_15 e
example : tests check_fcab172d4a99_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第三十一条（节选）　市、县（市）区人民政府和有关部门应当采取必要措施，确保低收入、留守、单亲、失去独生子女、老龄、生活不能自理、残疾以及患精神疾病、重大疾病等困难妇女享有相应的权益保障，
明示途径核对
-/
def check_9f45e7c83c59_31 : Rule := ⟨"市、县（市）区人民政府和有关部门", .means, "采取", "必要措施", "确保低收入、留守、单亲、失去独生子女、老龄、生活不能自理、残疾以及患精神疾病、重大疾病等困难妇女享有相应的权益保障"⟩
theorem rule_9f45e7c83c59_31 (e : Evidence) :
    review check_9f45e7c83c59_31 e = .met ↔ fulfilled check_9f45e7c83c59_31 e :=
  met_iff check_9f45e7c83c59_31 e
example : tests check_9f45e7c83c59_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第四条（节选）　出租汽车行业发展应当与本市经济社会发展相适应，
适应关系核对
-/
def check_b03e8c085231_4 : Rule := ⟨"出租汽车行业发展", .relation, "与", "本市经济社会发展", "相适应"⟩
theorem rule_b03e8c085231_4 (e : Evidence) :
    review check_b03e8c085231_4 e = .met ↔ fulfilled check_b03e8c085231_4 e :=
  met_iff check_b03e8c085231_4 e
example : tests check_b03e8c085231_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第三十三条（节选）　按照城市照明专项规划设置景观照明的建筑物、构筑物、道路、桥梁、广场、绿地，其责任人应当按照规划要求安装景观照明设施。
遵照依据核对
-/
def check_19bd959a2791_33 : Rule := ⟨"按照城市照明专项规划设置景观照明的建筑物、构筑物、道路、桥梁、广场、绿地，其责任人", .source, "按照", "规划要求", "安装景观照明设施"⟩
theorem rule_19bd959a2791_33 (e : Evidence) :
    review check_19bd959a2791_33 e = .met ↔ fulfilled check_19bd959a2791_33 e :=
  met_iff check_19bd959a2791_33 e
example : tests check_19bd959a2791_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第十五条（节选）　城市公交、供水、排水、供气、供热、供电、通信、广播电视、消防、广告、市容环卫等依附于城市道路、桥涵的各种管线、杆线等设施的建设计划，应当与市政设施专项规划和年度实施计划相协调，
协调关系核对
-/
def check_232aed0c9b24_15 : Rule := ⟨"城市公交、供水、排水、供气、供热、供电、通信、广播电视、消防、广告、市容环卫等依附于城市道路、桥涵的各种管线、杆线等设施的建设计划，", .relation, "与", "市政设施专项规划和年度实施计划", "相协调"⟩
theorem rule_232aed0c9b24_15 (e : Evidence) :
    review check_232aed0c9b24_15 e = .met ↔ fulfilled check_232aed0c9b24_15 e :=
  met_iff check_232aed0c9b24_15 e
example : tests check_232aed0c9b24_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第二十六条（节选）　迁移、改建城市地下管线设施应当采取措施，保证其他地下管线设施安全。
明示途径核对
-/
def check_232aed0c9b24_26 : Rule := ⟨"迁移、改建城市地下管线设施", .means, "采取", "措施", "保证其他地下管线设施安全"⟩
theorem rule_232aed0c9b24_26 (e : Evidence) :
    review check_232aed0c9b24_26 e = .met ↔ fulfilled check_232aed0c9b24_26 e :=
  met_iff check_232aed0c9b24_26 e
example : tests check_232aed0c9b24_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第十条（节选）　散装水泥和预拌混凝土、预拌砂浆生产、经营、运输、使用单位和个人，必须采取措施，确保生产、装卸、运输、储存、使用的设施和场所符合安全和环境保护的要求。
明示途径核对
-/
def check_5123af847c24_10 : Rule := ⟨"散装水泥和预拌混凝土、预拌砂浆生产、经营、运输、使用单位和个人，", .means, "采取", "措施", "确保生产、装卸、运输、储存、使用的设施和场所符合安全和环境保护的要求"⟩
theorem rule_5123af847c24_10 (e : Evidence) :
    review check_5123af847c24_10 e = .met ↔ fulfilled check_5123af847c24_10 e :=
  met_iff check_5123af847c24_10 e
example : tests check_5123af847c24_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第九条（节选）　旅游发展规划应当与国土空间规划、生态环境保护规划以及其他自然资源和文物等人文资源的保护和利用规划相衔接。
衔接关系核对
-/
def check_a355a167776d_9 : Rule := ⟨"旅游发展规划", .relation, "与", "国土空间规划、生态环境保护规划以及其他自然资源和文物等人文资源的保护和利用规划", "相衔接"⟩
theorem rule_a355a167776d_9 (e : Evidence) :
    review check_a355a167776d_9 e = .met ↔ fulfilled check_a355a167776d_9 e :=
  met_iff check_a355a167776d_9 e
example : tests check_a355a167776d_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第三十六条（节选）　市、县（市）区人民政府应当结合区位布局、夜间景观、标志建筑、商业设施、特色餐饮、演艺娱乐、文博场馆等综合要素，加强规划引领和产业扶持力度，
结合情形核对
-/
def check_a355a167776d_36 : Rule := ⟨"市、县（市）区人民政府", .circumstance, "结合", "区位布局、夜间景观、标志建筑、商业设施、特色餐饮、演艺娱乐、文博场馆等综合要素", "加强规划引领和产业扶持力度"⟩
theorem rule_a355a167776d_36 (e : Evidence) :
    review check_a355a167776d_36 e = .met ↔ fulfilled check_a355a167776d_36 e :=
  met_iff check_a355a167776d_36 e
example : tests check_a355a167776d_36 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第四十四条（节选）　市、县（市）区人民政府应当结合当地实际，开发旅游风景道等特色交通旅游产品，
结合情形核对
-/
def check_a355a167776d_44 : Rule := ⟨"市、县（市）区人民政府", .circumstance, "结合", "当地实际", "开发旅游风景道等特色交通旅游产品"⟩
theorem rule_a355a167776d_44 (e : Evidence) :
    review check_a355a167776d_44 e = .met ↔ fulfilled check_a355a167776d_44 e :=
  met_iff check_a355a167776d_44 e
example : tests check_a355a167776d_44 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第九条（节选）　停车场专项规划应当与机动车停放需求相适应，
适应关系核对
-/
def check_a13915b9f595_9 : Rule := ⟨"停车场专项规划", .relation, "与", "机动车停放需求", "相适应"⟩
theorem rule_a13915b9f595_9 (e : Evidence) :
    review check_a13915b9f595_9 e = .met ↔ fulfilled check_a13915b9f595_9 e :=
  met_iff check_a13915b9f595_9 e
example : tests check_a13915b9f595_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第十七条（节选）　在风力侵蚀地区，应当采取开发水源、植树种草、设置人工沙障和网格林带等措施，建立防风固沙防护体系和林草田生态循环系统，
明示途径核对
-/
def check_1bdda1a1df97_17 : Rule := ⟨"在风力侵蚀地区，", .means, "采取", "开发水源、植树种草、设置人工沙障和网格林带等措施", "建立防风固沙防护体系和林草田生态循环系统"⟩
theorem rule_1bdda1a1df97_17 (e : Evidence) :
    review check_1bdda1a1df97_17 e = .met ↔ fulfilled check_1bdda1a1df97_17 e :=
  met_iff check_1bdda1a1df97_17 e
example : tests check_1bdda1a1df97_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第三十八条（节选）　管道燃气经营企业应当按照供用气合同的约定，对单位燃气用户的燃气设施承担相应的管理责任。
遵照依据核对
-/
def check_efdbfeede6b7_38 : Rule := ⟨"管道燃气经营企业", .source, "按照", "供用气合同的约定", "对单位燃气用户的燃气设施承担相应的管理责任"⟩
theorem rule_efdbfeede6b7_38 (e : Evidence) :
    review check_efdbfeede6b7_38 e = .met ↔ fulfilled check_efdbfeede6b7_38 e :=
  met_iff check_efdbfeede6b7_38 e
example : tests check_efdbfeede6b7_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第五十三条（节选）　市、县（市）区人民政府及其有关部门应当按照国家、省及本市有关规定，为科技人才在居住、落户、出入境、社会保障、配偶安置、住房、医疗健康、子女就学等方面提供便利条件和服务。
遵照依据核对
-/
def check_61cff7ee9619_53 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .source, "按照", "国家、省及本市有关规定", "为科技人才在居住、落户、出入境、社会保障、配偶安置、住房、医疗健康、子女就学等方面提供便利条件和服务"⟩
theorem rule_61cff7ee9619_53 (e : Evidence) :
    review check_61cff7ee9619_53 e = .met ↔ fulfilled check_61cff7ee9619_53 e :=
  met_iff check_61cff7ee9619_53 e
example : tests check_61cff7ee9619_53 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第六十六条（节选）　市、县（市）区人民政府及其有关部门和各类社会组织应当通过多种方式，广泛开展社会动员，
明示途径核对
-/
def check_61cff7ee9619_66 : Rule := ⟨"市、县（市）区人民政府及其有关部门和各类社会组织", .means, "通过", "多种方式", "广泛开展社会动员"⟩
theorem rule_61cff7ee9619_66 (e : Evidence) :
    review check_61cff7ee9619_66 e = .met ↔ fulfilled check_61cff7ee9619_66 e :=
  met_iff check_61cff7ee9619_66 e
example : tests check_61cff7ee9619_66 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第九条（节选）　市、县（市）区人民政府和有关部门应当采取措施，鼓励和支持组织、个人提供精神卫生志愿服务，
明示途径核对
-/
def check_8107e6000256_9 : Rule := ⟨"市、县（市）区人民政府和有关部门", .means, "采取", "措施", "鼓励和支持组织、个人提供精神卫生志愿服务"⟩
theorem rule_8107e6000256_9 (e : Evidence) :
    review check_8107e6000256_9 e = .met ↔ fulfilled check_8107e6000256_9 e :=
  met_iff check_8107e6000256_9 e
example : tests check_8107e6000256_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第六条（节选）　广播、电视、报刊、网络等传播媒介应当通过新闻报道、公益广告、开展公益性媒体活动等多种方式，宣传孝亲敬老、老有所为等先进典型，
明示途径核对
-/
def check_9463d9cc8fa7_6 : Rule := ⟨"广播、电视、报刊、网络等传播媒介", .means, "通过", "新闻报道、公益广告、开展公益性媒体活动等多种方式", "宣传孝亲敬老、老有所为等先进典型"⟩
theorem rule_9463d9cc8fa7_6 (e : Evidence) :
    review check_9463d9cc8fa7_6 e = .met ↔ fulfilled check_9463d9cc8fa7_6 e :=
  met_iff check_9463d9cc8fa7_6 e
example : tests check_9463d9cc8fa7_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第二十八条（节选）　市、县（市）区人民政府应当通过购买服务、委托运营、政策扶持等方式，支持民间资本兴办养老服务设施，
明示途径核对
-/
def check_9463d9cc8fa7_28 : Rule := ⟨"市、县（市）区人民政府", .means, "通过", "购买服务、委托运营、政策扶持等方式", "支持民间资本兴办养老服务设施"⟩
theorem rule_9463d9cc8fa7_28 (e : Evidence) :
    review check_9463d9cc8fa7_28 e = .met ↔ fulfilled check_9463d9cc8fa7_28 e :=
  met_iff check_9463d9cc8fa7_28 e
example : tests check_9463d9cc8fa7_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第十五条（节选）　畜禽屠宰厂（场）应当按照国家和省规定的检验规程和标准进行肉品品质检验，
遵照依据核对
-/
def check_d77b6c85b624_15 : Rule := ⟨"畜禽屠宰厂（场）", .source, "按照", "国家和省规定的检验规程和标准", "进行肉品品质检验"⟩
theorem rule_d77b6c85b624_15 (e : Evidence) :
    review check_d77b6c85b624_15 e = .met ↔ fulfilled check_d77b6c85b624_15 e :=
  met_iff check_d77b6c85b624_15 e
example : tests check_d77b6c85b624_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第十九条（节选）　建筑物的设计和建造应当依照有关法律、法规规定，采用节能型的建筑结构、材料、器具和产品，
遵照依据核对
-/
def check_a3affde58831_19 : Rule := ⟨"建筑物的设计和建造", .source, "依照", "有关法律、法规规定", "采用节能型的建筑结构、材料、器具和产品"⟩
theorem rule_a3affde58831_19 (e : Evidence) :
    review check_a3affde58831_19 e = .met ↔ fulfilled check_a3affde58831_19 e :=
  met_iff check_a3affde58831_19 e
example : tests check_a3affde58831_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第二十二条（节选）　市、县（市）区人民政府以及野生动物保护主管部门应当采取措施，预防、控制野生动物可能造成的危害，
明示途径核对
-/
def check_0c94c44f86b9_22 : Rule := ⟨"市、县（市）区人民政府以及野生动物保护主管部门", .means, "采取", "措施", "预防、控制野生动物可能造成的危害"⟩
theorem rule_0c94c44f86b9_22 (e : Evidence) :
    review check_0c94c44f86b9_22 e = .met ↔ fulfilled check_0c94c44f86b9_22 e :=
  met_iff check_0c94c44f86b9_22 e
example : tests check_0c94c44f86b9_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第十六条（节选）　度假区管委会应当按照国家有关规定，有计划实施退耕还林、还湿地和矿山（坑）复绿、小流域综合治理等措施，
遵照依据核对
-/
def check_1be11c7ab170_16 : Rule := ⟨"度假区管委会", .source, "按照", "国家有关规定", "有计划实施退耕还林、还湿地和矿山（坑）复绿、小流域综合治理等措施"⟩
theorem rule_1be11c7ab170_16 (e : Evidence) :
    review check_1be11c7ab170_16 e = .met ↔ fulfilled check_1be11c7ab170_16 e :=
  met_iff check_1be11c7ab170_16 e
example : tests check_1be11c7ab170_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第二十条（节选）　其他与度假区接壤区域的产业布局应当与度假区的产业发展相协调。
协调关系核对
-/
def check_1be11c7ab170_20 : Rule := ⟨"其他与度假区接壤区域的产业布局", .relation, "与", "度假区的产业发展", "相协调"⟩
theorem rule_1be11c7ab170_20 (e : Evidence) :
    review check_1be11c7ab170_20 e = .met ↔ fulfilled check_1be11c7ab170_20 e :=
  met_iff check_1be11c7ab170_20 e
example : tests check_1be11c7ab170_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第四十七条（节选）　高新区内企业和其他市场主体在高新区新建区内设置的户外广告、牌匾和标识应当按高新区管委会统一规划设置。
遵照依据核对
-/
def check_4604e8b75234_47 : Rule := ⟨"高新区内企业和其他市场主体在高新区新建区内设置的户外广告、牌匾和标识", .source, "按", "高新区管委会统一规划", "设置"⟩
theorem rule_4604e8b75234_47 (e : Evidence) :
    review check_4604e8b75234_47 e = .met ↔ fulfilled check_4604e8b75234_47 e :=
  met_iff check_4604e8b75234_47 e
example : tests check_4604e8b75234_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
