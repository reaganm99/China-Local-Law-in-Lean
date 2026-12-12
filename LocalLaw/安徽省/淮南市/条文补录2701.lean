import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第六条（节选）　中小学校不动产的规模应当与办学规模相适应，
适应关系核对
-/
def check_e1c557807f48_6 : Rule := ⟨"中小学校不动产的规模", .relation, "与", "办学规模", "相适应"⟩
theorem rule_e1c557807f48_6 (e : Evidence) :
    review check_e1c557807f48_6 e = .met ↔ fulfilled check_e1c557807f48_6 e :=
  met_iff check_e1c557807f48_6 e
example : tests check_e1c557807f48_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第十七条（节选）　在学校周边施工的单位和个人，应当采取安全防护措施，保证学生通行安全。
明示途径核对
-/
def check_328fb01f80c8_17 : Rule := ⟨"在学校周边施工的单位和个人，", .means, "采取", "安全防护措施", "保证学生通行安全"⟩
theorem rule_328fb01f80c8_17 (e : Evidence) :
    review check_328fb01f80c8_17 e = .met ↔ fulfilled check_328fb01f80c8_17 e :=
  met_iff check_328fb01f80c8_17 e
example : tests check_328fb01f80c8_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第三条（节选）　发展改革、城乡规划、国土资源、建设、财政、房地产等行政主管部门应当按照各自职责，密切配合，
遵照依据核对
-/
def check_1ac784f9fbd1_3 : Rule := ⟨"发展改革、城乡规划、国土资源、建设、财政、房地产等行政主管部门", .source, "按照", "各自职责", "密切配合"⟩
theorem rule_1ac784f9fbd1_3 (e : Evidence) :
    review check_1ac784f9fbd1_3 e = .met ↔ fulfilled check_1ac784f9fbd1_3 e :=
  met_iff check_1ac784f9fbd1_3 e
example : tests check_1ac784f9fbd1_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第七条（节选）　行业协会应当按照章程建立健全行业经营自律规范、自律公约，
遵照依据核对
-/
def check_59c390957df4_7 : Rule := ⟨"行业协会", .source, "按照", "章程", "建立健全行业经营自律规范、自律公约"⟩
theorem rule_59c390957df4_7 (e : Evidence) :
    review check_59c390957df4_7 e = .met ↔ fulfilled check_59c390957df4_7 e :=
  met_iff check_59c390957df4_7 e
example : tests check_59c390957df4_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第十条（节选）　公园周围控制范围内建造的建筑物、构筑物，其形式、高度、体量、色彩应当与公园整体景观相协调，
协调关系核对
-/
def check_418d09fd4e43_10 : Rule := ⟨"公园周围控制范围内建造的建筑物、构筑物，其形式、高度、体量、色彩", .relation, "与", "公园整体景观", "相协调"⟩
theorem rule_418d09fd4e43_10 (e : Evidence) :
    review check_418d09fd4e43_10 e = .met ↔ fulfilled check_418d09fd4e43_10 e :=
  met_iff check_418d09fd4e43_10 e
example : tests check_418d09fd4e43_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第十七条（节选）　公园内的商业经营点应当按照统一规划、控制规模、限制数量、合理布局、方便游客的原则设置。
遵照依据核对
-/
def check_418d09fd4e43_17 : Rule := ⟨"公园内的商业经营点", .source, "按照", "统一规划、控制规模、限制数量、合理布局、方便游客的原则", "设置"⟩
theorem rule_418d09fd4e43_17 (e : Evidence) :
    review check_418d09fd4e43_17 e = .met ↔ fulfilled check_418d09fd4e43_17 e :=
  met_iff check_418d09fd4e43_17 e
example : tests check_418d09fd4e43_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第二十七条（节选）　建设工程设计方案的设计及修建性详细规划的编制应当按照规划条件进行，
遵照依据核对
-/
def check_52f23aa4c87d_27 : Rule := ⟨"建设工程设计方案的设计及修建性详细规划的编制", .source, "按照", "规划条件", "进行"⟩
theorem rule_52f23aa4c87d_27 (e : Evidence) :
    review check_52f23aa4c87d_27 e = .met ↔ fulfilled check_52f23aa4c87d_27 e :=
  met_iff check_52f23aa4c87d_27 e
example : tests check_52f23aa4c87d_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第三十条（节选）　商业集中区、景区、城市主要道路、重要地段两侧的建筑物、构筑物、广场、绿地等，应当按照规划设置景观灯光设施。
遵照依据核对
-/
def check_8c9f6a70c9f2_30 : Rule := ⟨"商业集中区、景区、城市主要道路、重要地段两侧的建筑物、构筑物、广场、绿地等，", .source, "按照", "规划", "设置景观灯光设施"⟩
theorem rule_8c9f6a70c9f2_30 (e : Evidence) :
    review check_8c9f6a70c9f2_30 e = .met ↔ fulfilled check_8c9f6a70c9f2_30 e :=
  met_iff check_8c9f6a70c9f2_30 e
example : tests check_8c9f6a70c9f2_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第二十九条（节选）　对涉密城市建设档案的保护利用、密级变更、解密和销毁应当按照国家有关法律、行政法规办理。
遵照依据核对
-/
def check_55060b2510ec_29 : Rule := ⟨"对涉密城市建设档案的保护利用、密级变更、解密和销毁", .source, "按照", "国家有关法律、行政法规", "办理"⟩
theorem rule_55060b2510ec_29 (e : Evidence) :
    review check_55060b2510ec_29 e = .met ↔ fulfilled check_55060b2510ec_29 e :=
  met_iff check_55060b2510ec_29 e
example : tests check_55060b2510ec_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第二十七条（节选）　市和县、区人民政府应当根据区域面积、人口数量、执法任务等因素，合理配置城市管理行政执法人员，
遵照依据核对
-/
def check_d5683fd7101c_27 : Rule := ⟨"市和县、区人民政府", .source, "根据", "区域面积、人口数量、执法任务等因素", "合理配置城市管理行政执法人员"⟩
theorem rule_d5683fd7101c_27 (e : Evidence) :
    review check_d5683fd7101c_27 e = .met ↔ fulfilled check_d5683fd7101c_27 e :=
  met_iff check_d5683fd7101c_27 e
example : tests check_d5683fd7101c_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第十九条（节选）　民办学前教育机构应当依据生均培养成本，合理确定保育教育费标准，
遵照依据核对
-/
def check_ce006ee71984_19 : Rule := ⟨"民办学前教育机构", .source, "依据", "生均培养成本", "合理确定保育教育费标准"⟩
theorem rule_ce006ee71984_19 (e : Evidence) :
    review check_ce006ee71984_19 e = .met ↔ fulfilled check_ce006ee71984_19 e :=
  met_iff check_ce006ee71984_19 e
example : tests check_ce006ee71984_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
