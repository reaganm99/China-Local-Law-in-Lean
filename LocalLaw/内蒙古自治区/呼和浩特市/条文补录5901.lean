import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第三条（节选）　公路路政管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持统一管理、分级负责、依法行政的原则。
多项原则分项复核
-/
def check_36fb88c595ba_3 : Rule :=
  ⟨"公路路政管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "坚持", "统一管理", "分级负责", ["依法行政"]⟩
theorem rule_36fb88c595ba_3 (e : Evidence) :
    review check_36fb88c595ba_3 e = .met ↔ confirmed check_36fb88c595ba_3 e :=
  met_iff check_36fb88c595ba_3 e
example : tests check_36fb88c595ba_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第三条（节选）　古树名木保护管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持保护第一、科学监管、合理利用、分级管理的原则，
多项原则分项复核
-/
def check_0f193815e908_3 : Rule :=
  ⟨"古树名木保护管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "坚持", "保护第一", "科学监管", ["合理利用", "分级管理"]⟩
theorem rule_0f193815e908_3 (e : Evidence) :
    review check_0f193815e908_3 e = .met ↔ confirmed check_0f193815e908_3 e :=
  met_iff check_0f193815e908_3 e
example : tests check_0f193815e908_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第十五条（节选）　经市人民政府批准，因城市建设改造确需拆迁或者占用中小学、幼儿园校园校舍的，应当按照中小学、幼儿园布局规划和先建后拆的原则，
并列原则分项复核
-/
def check_c2c3829f3f39_15 : Rule :=
  ⟨"经市人民政府批准，因城市建设改造确需拆迁或者占用中小学、幼儿园校园校舍的，应当", "按照", "中小学", "幼儿园布局规划和先建后拆", []⟩
theorem rule_c2c3829f3f39_15 (e : Evidence) :
    review check_c2c3829f3f39_15 e = .met ↔ confirmed check_c2c3829f3f39_15 e :=
  met_iff check_c2c3829f3f39_15 e
example : tests check_c2c3829f3f39_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第三十四条（节选）　本市与包头市、鄂尔多斯市、乌兰察布市实施大气污染联防联控联治，按照统一规划、统一标准、统一监测、统一防治措施的原则，
多项原则分项复核
-/
def check_27e40f54ab2c_34 : Rule :=
  ⟨"本市与包头市、鄂尔多斯市、乌兰察布市实施大气污染联防联控联治，", "按照", "统一规划", "统一标准", ["统一监测", "统一防治措施"]⟩
theorem rule_27e40f54ab2c_34 (e : Evidence) :
    review check_27e40f54ab2c_34 e = .met ↔ confirmed check_27e40f54ab2c_34 e :=
  met_iff check_27e40f54ab2c_34 e
example : tests check_27e40f54ab2c_34 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第三条（节选）　出租汽车经营管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循科学规划、统筹发展、合法经营、优质服务、安全便民、节能环保的原则。
多项原则分项复核
-/
def check_36f1bc958b6e_3 : Rule :=
  ⟨"出租汽车经营管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "遵循", "科学规划", "统筹发展", ["合法经营", "优质服务", "安全便民", "节能环保"]⟩
theorem rule_36f1bc958b6e_3 (e : Evidence) :
    review check_36f1bc958b6e_3 e = .met ↔ confirmed check_36f1bc958b6e_3 e :=
  met_iff check_36f1bc958b6e_3 e
example : tests check_36f1bc958b6e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第四条（节选）　建设工程的招标投标管理工作，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持公开、公平、公正、诚实信用的原则。
多项原则分项复核
-/
def check_ec59706402f5_4 : Rule :=
  ⟨"建设工程的招标投标管理工作，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "坚持", "公开", "公平", ["公正", "诚实信用"]⟩
theorem rule_ec59706402f5_4 (e : Evidence) :
    review check_ec59706402f5_4 e = .met ↔ confirmed check_ec59706402f5_4 e :=
  met_iff check_ec59706402f5_4 e
example : tests check_ec59706402f5_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第三条（节选）　房屋使用安全管理遵循预防为主、防治结合、属地管理、共同治理的原则。
多项原则分项复核
-/
def check_c6254c05db57_3 : Rule :=
  ⟨"房屋使用安全管理", "遵循", "预防为主", "防治结合", ["属地管理", "共同治理"]⟩
theorem rule_c6254c05db57_3 (e : Evidence) :
    review check_c6254c05db57_3 e = .met ↔ confirmed check_c6254c05db57_3 e :=
  met_iff check_c6254c05db57_3 e
example : tests check_c6254c05db57_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第三条（节选）　水资源开发、利用、节约、保护和管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，实行水资源刚性约束制度，坚持以水定城、以水定地、以水定人、以水定产和以水定绿，遵循全面规划、统筹兼顾、标本兼治、综合利用、讲求效益的原则，
多项原则分项复核
-/
def check_254c8a2a0995_3 : Rule :=
  ⟨"水资源开发、利用、节约、保护和管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，实行水资源刚性约束制度，坚持以水定城、以水定地、以水定人、以水定产和以水定绿，", "遵循", "全面规划", "统筹兼顾", ["标本兼治", "综合利用", "讲求效益"]⟩
theorem rule_254c8a2a0995_3 (e : Evidence) :
    review check_254c8a2a0995_3 e = .met ↔ confirmed check_254c8a2a0995_3 e :=
  met_iff check_254c8a2a0995_3 e
example : tests check_254c8a2a0995_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第六条（节选）　本市燃气管理实行安全第一、预防为主、规范经营、保障供应、诚信服务和节能高效的原则。
多项原则分项复核
-/
def check_88d370355f8e_6 : Rule :=
  ⟨"本市燃气管理", "实行", "安全第一", "预防为主", ["规范经营", "保障供应", "诚信服务和节能高效"]⟩
theorem rule_88d370355f8e_6 (e : Evidence) :
    review check_88d370355f8e_6 e = .met ↔ confirmed check_88d370355f8e_6 e :=
  met_iff check_88d370355f8e_6 e
example : tests check_88d370355f8e_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第二十一条（节选）　劳改劳教部门要按照改造第一、生产第二的原则，
并列原则分项复核
-/
def check_6763d18b9d4d_21 : Rule :=
  ⟨"劳改劳教部门要", "按照", "改造第一", "生产第二", []⟩
theorem rule_6763d18b9d4d_21 (e : Evidence) :
    review check_6763d18b9d4d_21 e = .met ↔ confirmed check_6763d18b9d4d_21 e :=
  met_iff check_6763d18b9d4d_21 e
example : tests check_6763d18b9d4d_21 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第三条（节选）　节约用水工作应当贯彻新发展理念，遵循统筹规划、节水优先、合理配置、总量控制、定额管理、高效利用的原则。
多项原则分项复核
-/
def check_f1a076bad943_3 : Rule :=
  ⟨"节约用水工作应当贯彻新发展理念，", "遵循", "统筹规划", "节水优先", ["合理配置", "总量控制", "定额管理", "高效利用"]⟩
theorem rule_f1a076bad943_3 (e : Evidence) :
    review check_f1a076bad943_3 e = .met ↔ confirmed check_f1a076bad943_3 e :=
  met_iff check_f1a076bad943_3 e
example : tests check_f1a076bad943_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第八条（节选）　街道办事处的设立、变更或者撤销，应当遵循规模适度、管理科学、服务高效的原则，
多项原则分项复核
-/
def check_f0d140b1bfe4_8 : Rule :=
  ⟨"街道办事处的设立、变更或者撤销，应当", "遵循", "规模适度", "管理科学", ["服务高效"]⟩
theorem rule_f0d140b1bfe4_8 (e : Evidence) :
    review check_f0d140b1bfe4_8 e = .met ↔ confirmed check_f0d140b1bfe4_8 e :=
  met_iff check_f0d140b1bfe4_8 e
example : tests check_f0d140b1bfe4_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第三条（节选）　长城保护坚持保护第一、加强管理、挖掘价值、合理利用的原则，
多项原则分项复核
-/
def check_c3a324e72b22_3 : Rule :=
  ⟨"长城保护", "坚持", "保护第一", "加强管理", ["挖掘价值", "合理利用"]⟩
theorem rule_c3a324e72b22_3 (e : Evidence) :
    review check_c3a324e72b22_3 e = .met ↔ confirmed check_c3a324e72b22_3 e :=
  met_iff check_c3a324e72b22_3 e
example : tests check_c3a324e72b22_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第三条（节选）　开发区工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，完整准确全面贯彻新发展理念，遵循改革创新、规划引领、产业集聚、资源集约、绿色低碳、科技支撑的原则，
多项原则分项复核
-/
def check_0cf026b22bab_3 : Rule :=
  ⟨"开发区工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，完整准确全面贯彻新发展理念，", "遵循", "改革创新", "规划引领", ["产业集聚", "资源集约", "绿色低碳", "科技支撑"]⟩
theorem rule_0cf026b22bab_3 (e : Evidence) :
    review check_0cf026b22bab_3 e = .met ↔ confirmed check_0cf026b22bab_3 e :=
  met_iff check_0cf026b22bab_3 e
example : tests check_0cf026b22bab_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第十一条（节选）　管委会应当按照优化协同、精简高效的原则，
并列原则分项复核
-/
def check_0cf026b22bab_11 : Rule :=
  ⟨"管委会应当", "按照", "优化协同", "精简高效", []⟩
theorem rule_0cf026b22bab_11 (e : Evidence) :
    review check_0cf026b22bab_11 e = .met ↔ confirmed check_0cf026b22bab_11 e :=
  met_iff check_0cf026b22bab_11 e
example : tests check_0cf026b22bab_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
