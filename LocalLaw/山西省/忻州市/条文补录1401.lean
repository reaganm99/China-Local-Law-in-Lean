import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第十一条（节选）　乡村人居环境治理基础设施建设应当符合国家、省相关标准和技术规范。
标准规范核对
-/
def check_e42f7b6b9aee_11 : Rule := ⟨.technical, "乡村人居环境治理基础设施建设", "符合", "国家、省相关标准和技术规范", []⟩
theorem rule_e42f7b6b9aee_11 (e : Evidence) :
    review check_e42f7b6b9aee_11 e = .unmet ↔ gap check_e42f7b6b9aee_11 e :=
  gap_iff check_e42f7b6b9aee_11 e
example : tests check_e42f7b6b9aee_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第三十一条（节选）　五台山风景名胜区内的户外广告设施、牌匾标识和标语宣传品应当遵守法律、法规、规章以及相关规划、技术标准和规范，
规定要求核对
-/
def check_0862ef7bf1b2_31 : Rule := ⟨.provisions, "五台山风景名胜区内的户外广告设施、牌匾标识和标语宣传品", "遵守", "法律、法规、规章以及相关规划、技术标准和规范", []⟩
theorem rule_0862ef7bf1b2_31 (e : Evidence) :
    review check_0862ef7bf1b2_31 e = .unmet ↔ gap check_0862ef7bf1b2_31 e :=
  gap_iff check_0862ef7bf1b2_31 e
example : tests check_0862ef7bf1b2_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第三条（节选）　亚高山草甸保护应当遵循生态优先、科学规划、严格保护、合理利用的原则。
并列原则核对
-/
def check_a749ce24d6e2_3 : Rule := ⟨.principles, "亚高山草甸保护", "遵循", "生态优先", ["科学规划", "严格保护", "合理利用"]⟩
theorem rule_a749ce24d6e2_3 (e : Evidence) :
    review check_a749ce24d6e2_3 e = .unmet ↔ gap check_a749ce24d6e2_3 e :=
  gap_iff check_a749ce24d6e2_3 e
example : tests check_a749ce24d6e2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第十七条（节选）　在亚高山草甸开展经营性旅游活动，应当符合亚高山草甸保护、利用规划，
规划方案核对
-/
def check_a749ce24d6e2_17 : Rule := ⟨.planning, "在亚高山草甸开展经营性旅游活动，", "符合", "亚高山草甸保护、利用规划", []⟩
theorem rule_a749ce24d6e2_17 (e : Evidence) :
    review check_a749ce24d6e2_17 e = .unmet ↔ gap check_a749ce24d6e2_17 e :=
  gap_iff check_a749ce24d6e2_17 e
example : tests check_a749ce24d6e2_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第三条（节选）　代县历史文化名城的保护应当坚持统筹规划、严格管理、保护优先、科学利用的原则，
并列原则核对
-/
def check_726f3aaf580b_3 : Rule := ⟨.principles, "代县历史文化名城的保护", "坚持", "统筹规划", ["严格管理", "保护优先", "科学利用"]⟩
theorem rule_726f3aaf580b_3 (e : Evidence) :
    review check_726f3aaf580b_3 e = .unmet ↔ gap check_726f3aaf580b_3 e :=
  gap_iff check_726f3aaf580b_3 e
example : tests check_726f3aaf580b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第十五条（节选）　在代县历史文化名城保护范围内从事建设活动，应当符合保护规划的要求，
规划方案核对
-/
def check_726f3aaf580b_15 : Rule := ⟨.planning, "在代县历史文化名城保护范围内从事建设活动，", "符合", "保护规划的要求", []⟩
theorem rule_726f3aaf580b_15 (e : Evidence) :
    review check_726f3aaf580b_15 e = .unmet ↔ gap check_726f3aaf580b_15 e :=
  gap_iff check_726f3aaf580b_15 e
example : tests check_726f3aaf580b_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第十七条（节选）　在建设控制地带内，新建、改建、扩建建筑物、构筑物应当符合保护规划确定的建设控制要求，
规定要求核对
-/
def check_726f3aaf580b_17 : Rule := ⟨.provisions, "在建设控制地带内，新建、改建、扩建建筑物、构筑物", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_726f3aaf580b_17 (e : Evidence) :
    review check_726f3aaf580b_17 e = .unmet ↔ gap check_726f3aaf580b_17 e :=
  gap_iff check_726f3aaf580b_17 e
example : tests check_726f3aaf580b_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第三条（节选）　农村自建房屋的建设应当遵循规划先行、安全第一、功能完善、绿色环保的原则。
并列原则核对
-/
def check_43854c23a3e5_3 : Rule := ⟨.principles, "农村自建房屋的建设", "遵循", "规划先行", ["安全第一", "功能完善", "绿色环保"]⟩
theorem rule_43854c23a3e5_3 (e : Evidence) :
    review check_43854c23a3e5_3 e = .unmet ↔ gap check_43854c23a3e5_3 e :=
  gap_iff check_43854c23a3e5_3 e
example : tests check_43854c23a3e5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第六条（节选）　农村宅基地审批和自建房规划审批应当符合村庄规划，
规划方案核对
-/
def check_43854c23a3e5_6 : Rule := ⟨.planning, "农村宅基地审批和自建房规划审批", "符合", "村庄规划", []⟩
theorem rule_43854c23a3e5_6 (e : Evidence) :
    review check_43854c23a3e5_6 e = .unmet ↔ gap check_43854c23a3e5_6 e :=
  gap_iff check_43854c23a3e5_6 e
example : tests check_43854c23a3e5_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第五条（节选）　地热水资源的保护、开发和利用，应当坚持统一规划、保护优先、合理开采、总量控制、综合利用的原则。
并列原则核对
-/
def check_dd9d1d476297_5 : Rule := ⟨.principles, "地热水资源的保护、开发和利用，", "坚持", "统一规划", ["保护优先", "合理开采", "总量控制", "综合利用"]⟩
theorem rule_dd9d1d476297_5 (e : Evidence) :
    review check_dd9d1d476297_5 e = .unmet ↔ gap check_dd9d1d476297_5 e :=
  gap_iff check_dd9d1d476297_5 e
example : tests check_dd9d1d476297_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第四条（节选）　家政服务活动应当遵循平等自愿、诚实守信、安全便利的原则。
并列原则核对
-/
def check_bbe16b5affee_4 : Rule := ⟨.principles, "家政服务活动", "遵循", "平等自愿", ["诚实守信", "安全便利"]⟩
theorem rule_bbe16b5affee_4 (e : Evidence) :
    review check_bbe16b5affee_4 e = .unmet ↔ gap check_bbe16b5affee_4 e :=
  gap_iff check_bbe16b5affee_4 e
example : tests check_bbe16b5affee_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第四条（节选）　户外广告设施和招牌设置应当遵循统一规划、合理布局、节能环保、安全美观的原则，
并列原则核对
-/
def check_67704c2485db_4 : Rule := ⟨.principles, "户外广告设施和招牌设置", "遵循", "统一规划", ["合理布局", "节能环保", "安全美观"]⟩
theorem rule_67704c2485db_4 (e : Evidence) :
    review check_67704c2485db_4 e = .unmet ↔ gap check_67704c2485db_4 e :=
  gap_iff check_67704c2485db_4 e
example : tests check_67704c2485db_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第十九条（节选）　有机旱作农产品生产经营主体所生产、销售的农产品应当符合国家农产品质量安全标准。
标准规范核对
-/
def check_f9ee8a9e03da_19 : Rule := ⟨.technical, "有机旱作农产品生产经营主体所生产、销售的农产品", "符合", "国家农产品质量安全标准", []⟩
theorem rule_f9ee8a9e03da_19 (e : Evidence) :
    review check_f9ee8a9e03da_19 e = .unmet ↔ gap check_f9ee8a9e03da_19 e :=
  gap_iff check_f9ee8a9e03da_19 e
example : tests check_f9ee8a9e03da_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第二十二条（节选）　杂粮的加工、储存、运输以及使用的容器、设备、防腐剂、添加剂、包装材料等，应当符合国家食品安全法律法规的相关规定和有关强制性的技术规范。
标准规范核对
-/
def check_b000d7eace51_22 : Rule := ⟨.technical, "杂粮的加工、储存、运输以及使用的容器、设备、防腐剂、添加剂、包装材料等，", "符合", "国家食品安全法律法规的相关规定和有关强制性的技术规范", []⟩
theorem rule_b000d7eace51_22 (e : Evidence) :
    review check_b000d7eace51_22 e = .unmet ↔ gap check_b000d7eace51_22 e :=
  gap_iff check_b000d7eace51_22 e
example : tests check_b000d7eace51_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第四条（节选）　温泉康养产业发展应当遵循政府引导、市场主导、创新发展、合理利用的原则。
并列原则核对
-/
def check_f3026c79a05e_4 : Rule := ⟨.principles, "温泉康养产业发展", "遵循", "政府引导", ["市场主导", "创新发展", "合理利用"]⟩
theorem rule_f3026c79a05e_4 (e : Evidence) :
    review check_f3026c79a05e_4 e = .unmet ↔ gap check_f3026c79a05e_4 e :=
  gap_iff check_f3026c79a05e_4 e
example : tests check_f3026c79a05e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第三条（节选）　节约用水应当坚持统一规划、总量控制、合理调配、高效利用、因地制宜的原则。
并列原则核对
-/
def check_7661bf7ace8c_3 : Rule := ⟨.principles, "节约用水", "坚持", "统一规划", ["总量控制", "合理调配", "高效利用", "因地制宜"]⟩
theorem rule_7661bf7ace8c_3 (e : Evidence) :
    review check_7661bf7ace8c_3 e = .unmet ↔ gap check_7661bf7ace8c_3 e :=
  gap_iff check_7661bf7ace8c_3 e
example : tests check_7661bf7ace8c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第二十七条（节选）　长城利用应当遵循合理适度、公益优先、可持续的原则，
并列原则核对
-/
def check_b2f38f12b7e2_27 : Rule := ⟨.principles, "长城利用", "遵循", "合理适度", ["公益优先", "可持续"]⟩
theorem rule_b2f38f12b7e2_27 (e : Evidence) :
    review check_b2f38f12b7e2_27 e = .unmet ↔ gap check_b2f38f12b7e2_27 e :=
  gap_iff check_b2f38f12b7e2_27 e
example : tests check_b2f38f12b7e2_27 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第三条（节选）　湿地公园范围内的保护、修复、管理、利用等活动，应当遵循保护优先、系统治理、科学修复、合理利用的原则。
并列原则核对
-/
def check_f2c6e0804ee0_3 : Rule := ⟨.principles, "湿地公园范围内的保护、修复、管理、利用等活动，", "遵循", "保护优先", ["系统治理", "科学修复", "合理利用"]⟩
theorem rule_f2c6e0804ee0_3 (e : Evidence) :
    review check_f2c6e0804ee0_3 e = .unmet ↔ gap check_f2c6e0804ee0_3 e :=
  gap_iff check_f2c6e0804ee0_3 e
example : tests check_f2c6e0804ee0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第十二条（节选）　在湿地公园内从事建设活动，应当符合保护规划的要求，
规划方案核对
-/
def check_f2c6e0804ee0_12 : Rule := ⟨.planning, "在湿地公园内从事建设活动，", "符合", "保护规划的要求", []⟩
theorem rule_f2c6e0804ee0_12 (e : Evidence) :
    review check_f2c6e0804ee0_12 e = .unmet ↔ gap check_f2c6e0804ee0_12 e :=
  gap_iff check_f2c6e0804ee0_12 e
example : tests check_f2c6e0804ee0_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第二十条（节选）　利用湿地公园内的资源应当符合湿地公园保护规划，
规划方案核对
-/
def check_f2c6e0804ee0_20 : Rule := ⟨.planning, "利用湿地公园内的资源", "符合", "湿地公园保护规划", []⟩
theorem rule_f2c6e0804ee0_20 (e : Evidence) :
    review check_f2c6e0804ee0_20 e = .unmet ↔ gap check_f2c6e0804ee0_20 e :=
  gap_iff check_f2c6e0804ee0_20 e
example : tests check_f2c6e0804ee0_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第三条（节选）　食品小作坊、小经营店和小摊点的服务促进和发展，应当坚持服务引领、规范发展、确保安全、方便群众的原则。
并列原则核对
-/
def check_c120e6d173dc_3 : Rule := ⟨.principles, "食品小作坊、小经营店和小摊点的服务促进和发展，", "坚持", "服务引领", ["规范发展", "确保安全", "方便群众"]⟩
theorem rule_c120e6d173dc_3 (e : Evidence) :
    review check_c120e6d173dc_3 e = .unmet ↔ gap check_c120e6d173dc_3 e :=
  gap_iff check_c120e6d173dc_3 e
example : tests check_c120e6d173dc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第四条（节选）　忻州市黄酒产业发展应当遵循标准引领、品牌保护、传承发展、依法监管的原则。
并列原则核对
-/
def check_c7661b942355_4 : Rule := ⟨.principles, "忻州市黄酒产业发展", "遵循", "标准引领", ["品牌保护", "传承发展", "依法监管"]⟩
theorem rule_c7661b942355_4 (e : Evidence) :
    review check_c7661b942355_4 e = .unmet ↔ gap check_c7661b942355_4 e :=
  gap_iff check_c7661b942355_4 e
example : tests check_c7661b942355_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第二十一条（节选）　黄酒的生产、加工、贮存、运输、销售等活动应当符合国家食品安全法律法规相关规定和有关强制性的技术规范及标准。
标准规范核对
-/
def check_c7661b942355_21 : Rule := ⟨.technical, "黄酒的生产、加工、贮存、运输、销售等活动", "符合", "国家食品安全法律法规相关规定和有关强制性的技术规范及标准", []⟩
theorem rule_c7661b942355_21 (e : Evidence) :
    review check_c7661b942355_21 e = .unmet ↔ gap check_c7661b942355_21 e :=
  gap_iff check_c7661b942355_21 e
example : tests check_c7661b942355_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
