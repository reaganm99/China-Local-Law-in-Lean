import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第三条（节选）　个体劳动者协会、私营企业协会应当依照其章程维护个体工商户和私营企业的合法权益,做好服务工作。
遵照依据核对
-/
def check_f5bed2c6b44f_3 : Rule := ⟨"个体劳动者协会、私营企业协会", .source, "依照", "其章程", "维护个体工商户和私营企业的合法权益,做好服务工作"⟩
theorem rule_f5bed2c6b44f_3 (e : Evidence) :
    review check_f5bed2c6b44f_3 e = .met ↔ fulfilled check_f5bed2c6b44f_3 e :=
  met_iff check_f5bed2c6b44f_3 e
example : tests check_f5bed2c6b44f_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第八条（节选）　行业协会商会等社会组织应当依照法律、法规和章程，加强行业自律，
遵照依据核对
-/
def check_a7b60cb15b17_8 : Rule := ⟨"行业协会商会等社会组织", .source, "依照", "法律、法规和章程", "加强行业自律"⟩
theorem rule_a7b60cb15b17_8 (e : Evidence) :
    review check_a7b60cb15b17_8 e = .met ↔ fulfilled check_a7b60cb15b17_8 e :=
  met_iff check_a7b60cb15b17_8 e
example : tests check_a7b60cb15b17_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第四十九条（节选）　发生公共卫生事件、自然灾害等突发事件时，各级人民政府及其有关部门应当采取措施，做好应急援助工作。
明示途径核对
-/
def check_a7b60cb15b17_49 : Rule := ⟨"发生公共卫生事件、自然灾害等突发事件时，各级人民政府及其有关部门", .means, "采取", "措施", "做好应急援助工作"⟩
theorem rule_a7b60cb15b17_49 (e : Evidence) :
    review check_a7b60cb15b17_49 e = .met ↔ fulfilled check_a7b60cb15b17_49 e :=
  met_iff check_a7b60cb15b17_49 e
example : tests check_a7b60cb15b17_49 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第九条（节选）　联名提出的，领衔代表应当采取适当方式，使参加联名的代表了解所提建议、批评和意见的内容；
明示途径核对
-/
def check_7c242b95790f_9 : Rule := ⟨"联名提出的，领衔代表", .means, "采取", "适当方式", "使参加联名的代表了解所提建议、批评和意见的内容"⟩
theorem rule_7c242b95790f_9 (e : Evidence) :
    review check_7c242b95790f_9 e = .met ↔ fulfilled check_7c242b95790f_9 e :=
  met_iff check_7c242b95790f_9 e
example : tests check_7c242b95790f_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第三十四条（节选）　市、区（市）人民政府应当采取措施，推动各部门监管业务系统互联互通，
明示途径核对
-/
def check_b9ee649dd88f_34 : Rule := ⟨"市、区（市）人民政府", .means, "采取", "措施", "推动各部门监管业务系统互联互通"⟩
theorem rule_b9ee649dd88f_34 (e : Evidence) :
    review check_b9ee649dd88f_34 e = .met ↔ fulfilled check_b9ee649dd88f_34 e :=
  met_iff check_b9ee649dd88f_34 e
example : tests check_b9ee649dd88f_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第五十条（节选）　提供经营服务的停车场，其经营者应当按照联网管理规定，将停车数据信息接入停车场信息管理服务平台，
遵照依据核对
-/
def check_709e18a77cb9_50 : Rule := ⟨"提供经营服务的停车场，其经营者", .source, "按照", "联网管理规定", "将停车数据信息接入停车场信息管理服务平台"⟩
theorem rule_709e18a77cb9_50 (e : Evidence) :
    review check_709e18a77cb9_50 e = .met ↔ fulfilled check_709e18a77cb9_50 e :=
  met_iff check_709e18a77cb9_50 e
example : tests check_709e18a77cb9_50 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
原文节选
第七条（节选）　市、区(市)绿化委员会应当按照城乡发展总体规划组织编制全民义务植树规划，报同级人民政府批准。
遵照依据核对
-/
def check_b79f90264988_7 : Rule := ⟨"市、区(市)绿化委员会", .source, "按照", "城乡发展总体规划组织编制全民义务植树规划", "报同级人民政府批准"⟩
theorem rule_b79f90264988_7 (e : Evidence) :
    review check_b79f90264988_7 e = .met ↔ fulfilled check_b79f90264988_7 e :=
  met_iff check_b79f90264988_7 e
example : tests check_b79f90264988_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第二条（节选）　养老服务发展应当与本市经济社会发展水平相适应，
适应关系核对
-/
def check_ad080f2d3d6f_2 : Rule := ⟨"养老服务发展", .relation, "与", "本市经济社会发展水平", "相适应"⟩
theorem rule_ad080f2d3d6f_2 (e : Evidence) :
    review check_ad080f2d3d6f_2 e = .met ↔ fulfilled check_ad080f2d3d6f_2 e :=
  met_iff check_ad080f2d3d6f_2 e
example : tests check_ad080f2d3d6f_2 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第十八条（节选）　区（市）、镇人民政府应当根据养老服务发展专项规划，综合考虑社区老年人数量、服务半径等因素，
遵照依据核对
-/
def check_ad080f2d3d6f_18 : Rule := ⟨"区（市）、镇人民政府", .source, "根据", "养老服务发展专项规划", "综合考虑社区老年人数量、服务半径等因素"⟩
theorem rule_ad080f2d3d6f_18 (e : Evidence) :
    review check_ad080f2d3d6f_18 e = .met ↔ fulfilled check_ad080f2d3d6f_18 e :=
  met_iff check_ad080f2d3d6f_18 e
example : tests check_ad080f2d3d6f_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第十一条（节选）　配建商业服务设施应当按照规划设计用途使用，
遵照依据核对
-/
def check_6334d38d8d0a_11 : Rule := ⟨"配建商业服务设施", .source, "按照", "规划设计用途", "使用"⟩
theorem rule_6334d38d8d0a_11 (e : Evidence) :
    review check_6334d38d8d0a_11 e = .met ↔ fulfilled check_6334d38d8d0a_11 e :=
  met_iff check_6334d38d8d0a_11 e
example : tests check_6334d38d8d0a_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第二十一条（节选）　市人民政府应当根据本市居民人均住房面积增加的实际，适时提高最低补偿面积标准。
遵照依据核对
-/
def check_a5073362bb07_21 : Rule := ⟨"市人民政府", .source, "根据", "本市居民人均住房面积增加的实际", "适时提高最低补偿面积标准"⟩
theorem rule_a5073362bb07_21 (e : Evidence) :
    review check_a5073362bb07_21 e = .met ↔ fulfilled check_a5073362bb07_21 e :=
  met_iff check_a5073362bb07_21 e
example : tests check_a5073362bb07_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第十一条（节选）　编制地下空间开发利用专项规划，应当依据国民经济和社会发展规划，符合国土空间总体规划。
遵照依据核对
-/
def check_6ec6308781b3_11 : Rule := ⟨"编制地下空间开发利用专项规划，", .source, "依据", "国民经济和社会发展规划", "符合国土空间总体规划"⟩
theorem rule_6ec6308781b3_11 (e : Evidence) :
    review check_6ec6308781b3_11 e = .met ↔ fulfilled check_6ec6308781b3_11 e :=
  met_iff check_6ec6308781b3_11 e
example : tests check_6ec6308781b3_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第十条（节选）　建筑物名称应当与建筑物的使用性质、规模、风格相适应。
适应关系核对
-/
def check_757790bf5f3e_10 : Rule := ⟨"建筑物名称", .relation, "与", "建筑物的使用性质、规模、风格", "相适应"⟩
theorem rule_757790bf5f3e_10 (e : Evidence) :
    review check_757790bf5f3e_10 e = .met ↔ fulfilled check_757790bf5f3e_10 e :=
  met_iff check_757790bf5f3e_10 e
example : tests check_757790bf5f3e_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第五十四条（节选）　历史文化街区内的建筑物、构筑物外装修材质、色彩以及室外广告、雕塑、夜景观照明和户外环境设施等，应当与街区的总体环境相协调。
协调关系核对
-/
def check_01de1bcc0d36_54 : Rule := ⟨"历史文化街区内的建筑物、构筑物外装修材质、色彩以及室外广告、雕塑、夜景观照明和户外环境设施等，", .relation, "与", "街区的总体环境", "相协调"⟩
theorem rule_01de1bcc0d36_54 (e : Evidence) :
    review check_01de1bcc0d36_54 e = .met ↔ fulfilled check_01de1bcc0d36_54 e :=
  met_iff check_01de1bcc0d36_54 e
example : tests check_01de1bcc0d36_54 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第十五条（节选）　城市公共汽车客运线路经营权的招标应当依照《中华人民共和国招标投标法》等法律、法规的规定执行。
遵照依据核对
-/
def check_aad1d9883f2f_15 : Rule := ⟨"城市公共汽车客运线路经营权的招标", .source, "依照", "《中华人民共和国招标投标法》等法律、法规的规定", "执行"⟩
theorem rule_aad1d9883f2f_15 (e : Evidence) :
    review check_aad1d9883f2f_15 e = .met ↔ fulfilled check_aad1d9883f2f_15 e :=
  met_iff check_aad1d9883f2f_15 e
example : tests check_aad1d9883f2f_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第二条（节选）　国家机关、社会团体、企业事业单位和其他组织，应当采取措施，完善制度，
明示途径核对
-/
def check_aecad8dee743_2 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织，", .means, "采取", "措施", "完善制度"⟩
theorem rule_aecad8dee743_2 (e : Evidence) :
    review check_aecad8dee743_2 e = .met ↔ fulfilled check_aecad8dee743_2 e :=
  met_iff check_aecad8dee743_2 e
example : tests check_aecad8dee743_2 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第九条（节选）　民办学校的举办者应当按照学校章程履行出资义务，
遵照依据核对
-/
def check_05729b110018_9 : Rule := ⟨"民办学校的举办者", .source, "按照", "学校章程", "履行出资义务"⟩
theorem rule_05729b110018_9 (e : Evidence) :
    review check_05729b110018_9 e = .met ↔ fulfilled check_05729b110018_9 e :=
  met_iff check_05729b110018_9 e
example : tests check_05729b110018_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第十五条（节选）　实施学历教育的民办学校，应当依据办学能力和生源规模确定年度招生计划，
遵照依据核对
-/
def check_05729b110018_15 : Rule := ⟨"实施学历教育的民办学校，", .source, "依据", "办学能力和生源规模", "确定年度招生计划"⟩
theorem rule_05729b110018_15 (e : Evidence) :
    review check_05729b110018_15 e = .met ↔ fulfilled check_05729b110018_15 e :=
  met_iff check_05729b110018_15 e
example : tests check_05729b110018_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第二十条（节选）　风景区内建筑物和构筑物的布局、高度、体量、造型、风格、色调以及环境小品、标志标牌等，应当与周围景观、环境相协调。
协调关系核对
-/
def check_2825c2053589_20 : Rule := ⟨"风景区内建筑物和构筑物的布局、高度、体量、造型、风格、色调以及环境小品、标志标牌等，", .relation, "与", "周围景观、环境", "相协调"⟩
theorem rule_2825c2053589_20 (e : Evidence) :
    review check_2825c2053589_20 e = .met ↔ fulfilled check_2825c2053589_20 e :=
  met_iff check_2825c2053589_20 e
example : tests check_2825c2053589_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第三十一条（节选）　经批准进行的建设活动，建设规划、建筑物的设计应当与风景区的景观相协调，
协调关系核对
-/
def check_2825c2053589_31 : Rule := ⟨"经批准进行的建设活动，建设规划、建筑物的设计", .relation, "与", "风景区的景观", "相协调"⟩
theorem rule_2825c2053589_31 (e : Evidence) :
    review check_2825c2053589_31 e = .met ↔ fulfilled check_2825c2053589_31 e :=
  met_iff check_2825c2053589_31 e
example : tests check_2825c2053589_31 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第十八条（节选）　志愿服务组织开展志愿服务活动,应当与本组织和志愿者的能力相适应。
适应关系核对
-/
def check_7c01f934b1eb_18 : Rule := ⟨"志愿服务组织开展志愿服务活动,", .relation, "与", "本组织和志愿者的能力", "相适应"⟩
theorem rule_7c01f934b1eb_18 (e : Evidence) :
    review check_7c01f934b1eb_18 e = .met ↔ fulfilled check_7c01f934b1eb_18 e :=
  met_iff check_7c01f934b1eb_18 e
example : tests check_7c01f934b1eb_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第六条（节选）　房屋承租人、借用人等使用人应当按照法律法规的规定以及合同约定，承担相应的房屋安全责任。
遵照依据核对
-/
def check_967f3f687f43_6 : Rule := ⟨"房屋承租人、借用人等使用人", .source, "按照", "法律法规的规定以及合同约定", "承担相应的房屋安全责任"⟩
theorem rule_967f3f687f43_6 (e : Evidence) :
    review check_967f3f687f43_6 e = .met ↔ fulfilled check_967f3f687f43_6 e :=
  met_iff check_967f3f687f43_6 e
example : tests check_967f3f687f43_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第十六条（节选）　区（市）人民政府应当根据居民点的分布情况，统一规划，
遵照依据核对
-/
def check_2dab0be2905e_16 : Rule := ⟨"区（市）人民政府", .source, "根据", "居民点的分布情况", "统一规划"⟩
theorem rule_2dab0be2905e_16 (e : Evidence) :
    review check_2dab0be2905e_16 e = .met ↔ fulfilled check_2dab0be2905e_16 e :=
  met_iff check_2dab0be2905e_16 e
example : tests check_2dab0be2905e_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第三十一条（节选）　文物主管部门、浮山和太平山公园管理机构应当按照各自职责，对康有为墓、王献唐墓、荒草庵、朝阳庵、太平山北炮台及东炮台旧址、中山公园石桥及石碑等文物保护单位，
遵照依据核对
-/
def check_a10912f5ae98_31 : Rule := ⟨"文物主管部门、浮山和太平山公园管理机构", .source, "按照", "各自职责", "对康有为墓、王献唐墓、荒草庵、朝阳庵、太平山北炮台及东炮台旧址、中山公园石桥及石碑等文物保护单位"⟩
theorem rule_a10912f5ae98_31 (e : Evidence) :
    review check_a10912f5ae98_31 e = .met ↔ fulfilled check_a10912f5ae98_31 e :=
  met_iff check_a10912f5ae98_31 e
example : tests check_a10912f5ae98_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第二十五条（节选）　海岸带范围及其背景区域内的建筑物，应当与自然环境、整体风貌相协调。
协调关系核对
-/
def check_c4af96de9cfd_25 : Rule := ⟨"海岸带范围及其背景区域内的建筑物，", .relation, "与", "自然环境、整体风貌", "相协调"⟩
theorem rule_c4af96de9cfd_25 (e : Evidence) :
    review check_c4af96de9cfd_25 e = .met ↔ fulfilled check_c4af96de9cfd_25 e :=
  met_iff check_c4af96de9cfd_25 e
example : tests check_c4af96de9cfd_25 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第三十八条（节选）　市、沿海区（市）人民政府应当按照陆海统筹、生态间隔的原则，主导海岸带开发利用，
遵照依据核对
-/
def check_c4af96de9cfd_38 : Rule := ⟨"市、沿海区（市）人民政府", .source, "按照", "陆海统筹、生态间隔的原则", "主导海岸带开发利用"⟩
theorem rule_c4af96de9cfd_38 (e : Evidence) :
    review check_c4af96de9cfd_38 e = .met ↔ fulfilled check_c4af96de9cfd_38 e :=
  met_iff check_c4af96de9cfd_38 e
example : tests check_c4af96de9cfd_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第十九条（节选）　海洋牧场平台应当按照规定的用途使用，
遵照依据核对
-/
def check_639bd327ba7c_19 : Rule := ⟨"海洋牧场平台", .source, "按照", "规定的用途", "使用"⟩
theorem rule_639bd327ba7c_19 (e : Evidence) :
    review check_639bd327ba7c_19 e = .met ↔ fulfilled check_639bd327ba7c_19 e :=
  met_iff check_639bd327ba7c_19 e
example : tests check_639bd327ba7c_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第六条（节选）　市、区(市)人民政府应当根据需要设立突发事件专项应急指挥部，
遵照依据核对
-/
def check_4cd48f082797_6 : Rule := ⟨"市、区(市)人民政府", .source, "根据", "需要", "设立突发事件专项应急指挥部"⟩
theorem rule_4cd48f082797_6 (e : Evidence) :
    review check_4cd48f082797_6 e = .met ↔ fulfilled check_4cd48f082797_6 e :=
  met_iff check_4cd48f082797_6 e
example : tests check_4cd48f082797_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第七条（节选）　其他机关、团体、企业事业单位应当根据实际确定突发事件应急管理人员，
遵照依据核对
-/
def check_4cd48f082797_7 : Rule := ⟨"其他机关、团体、企业事业单位", .source, "根据", "实际", "确定突发事件应急管理人员"⟩
theorem rule_4cd48f082797_7 (e : Evidence) :
    review check_4cd48f082797_7 e = .met ↔ fulfilled check_4cd48f082797_7 e :=
  met_iff check_4cd48f082797_7 e
example : tests check_4cd48f082797_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第十五条（节选）　居(村)民住宅区、公共建筑应当按照规划设置突发事件预警声讯系统。
遵照依据核对
-/
def check_4cd48f082797_15 : Rule := ⟨"居(村)民住宅区、公共建筑", .source, "按照", "规划", "设置突发事件预警声讯系统"⟩
theorem rule_4cd48f082797_15 (e : Evidence) :
    review check_4cd48f082797_15 e = .met ↔ fulfilled check_4cd48f082797_15 e :=
  met_iff check_4cd48f082797_15 e
example : tests check_4cd48f082797_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第三十五条（节选）　市、区(市)人民政府应当根据突发事件应对工作需要设立现场指挥部，
遵照依据核对
-/
def check_4cd48f082797_35 : Rule := ⟨"市、区(市)人民政府", .source, "根据", "突发事件应对工作需要", "设立现场指挥部"⟩
theorem rule_4cd48f082797_35 (e : Evidence) :
    review check_4cd48f082797_35 e = .met ↔ fulfilled check_4cd48f082797_35 e :=
  met_iff check_4cd48f082797_35 e
example : tests check_4cd48f082797_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第六条（节选）　市、区（市）人民政府和有关部门应当按照有关规定，对在红十字事业发展中做出突出贡献的单位和个人，
遵照依据核对
-/
def check_f178e0000861_6 : Rule := ⟨"市、区（市）人民政府和有关部门", .source, "按照", "有关规定", "对在红十字事业发展中做出突出贡献的单位和个人"⟩
theorem rule_f178e0000861_6 (e : Evidence) :
    review check_f178e0000861_6 e = .met ↔ fulfilled check_f178e0000861_6 e :=
  met_iff check_f178e0000861_6 e
example : tests check_f178e0000861_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第二十六条（节选）　因采用海水降温技术向胶州湾海域排放含热废水，应当采取有效措施，保证所排放海域的水温符合海洋生态环境质量标准。
明示途径核对
-/
def check_d42550b1628a_26 : Rule := ⟨"因采用海水降温技术向胶州湾海域排放含热废水，", .means, "采取", "有效措施", "保证所排放海域的水温符合海洋生态环境质量标准"⟩
theorem rule_d42550b1628a_26 (e : Evidence) :
    review check_d42550b1628a_26 e = .met ↔ fulfilled check_d42550b1628a_26 e :=
  met_iff check_d42550b1628a_26 e
example : tests check_d42550b1628a_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第十六条（节选）　建设工程勘察、设计单位应当按照城乡规划和项目批准文件进行勘察、设计。
遵照依据核对
-/
def check_c24146af72c0_16 : Rule := ⟨"建设工程勘察、设计单位", .source, "按照", "城乡规划和项目批准文件", "进行勘察、设计"⟩
theorem rule_c24146af72c0_16 (e : Evidence) :
    review check_c24146af72c0_16 e = .met ↔ fulfilled check_c24146af72c0_16 e :=
  met_iff check_c24146af72c0_16 e
example : tests check_c24146af72c0_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第三十三条（节选）　市、区（市）人民政府有关部门应当通过新闻媒体和其他形式，宣传普及金融知识，
明示途径核对
-/
def check_c7aa265ed432_33 : Rule := ⟨"市、区（市）人民政府有关部门", .means, "通过", "新闻媒体和其他形式", "宣传普及金融知识"⟩
theorem rule_c7aa265ed432_33 (e : Evidence) :
    review check_c7aa265ed432_33 e = .met ↔ fulfilled check_c7aa265ed432_33 e :=
  met_iff check_c7aa265ed432_33 e
example : tests check_c7aa265ed432_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第三十三条（节选）　生态环境、水务、卫生健康等有关部门应当按照各自职责，对饮用水水源、供水单位供水和用户水龙头出水进行监测，
遵照依据核对
-/
def check_018cd44129b4_33 : Rule := ⟨"生态环境、水务、卫生健康等有关部门", .source, "按照", "各自职责", "对饮用水水源、供水单位供水和用户水龙头出水进行监测"⟩
theorem rule_018cd44129b4_33 (e : Evidence) :
    review check_018cd44129b4_33 e = .met ↔ fulfilled check_018cd44129b4_33 e :=
  met_iff check_018cd44129b4_33 e
example : tests check_018cd44129b4_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
