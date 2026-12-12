import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第三条（节选）　发展城市供热应当遵循统一规划、公众利益优先、节能环保、保障安全、规范服务的原则。
并列原则核对
-/
def check_8bd86154a2e1_3 : Rule := ⟨.principles, "发展城市供热", "遵循", "统一规划", ["公众利益优先", "节能环保", "保障安全", "规范服务"]⟩
theorem rule_8bd86154a2e1_3 (e : Evidence) :
    review check_8bd86154a2e1_3 e = .unmet ↔ gap check_8bd86154a2e1_3 e :=
  gap_iff check_8bd86154a2e1_3 e
example : tests check_8bd86154a2e1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第八条（节选）　新建、改建、扩建供热工程,应当符合供热专项规划，
规划方案核对
-/
def check_8bd86154a2e1_8 : Rule := ⟨.planning, "新建、改建、扩建供热工程,", "符合", "供热专项规划", []⟩
theorem rule_8bd86154a2e1_8 (e : Evidence) :
    review check_8bd86154a2e1_8 e = .unmet ↔ gap check_8bd86154a2e1_8 e :=
  gap_iff check_8bd86154a2e1_8 e
example : tests check_8bd86154a2e1_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第十四条（节选）　临时经营摊点的经营者应当遵守有关经营时间、地点等管理规定，
规定要求核对
-/
def check_08bf0beaa2b4_14 : Rule := ⟨.provisions, "临时经营摊点的经营者", "遵守", "有关经营时间、地点等管理规定", []⟩
theorem rule_08bf0beaa2b4_14 (e : Evidence) :
    review check_08bf0beaa2b4_14 e = .unmet ↔ gap check_08bf0beaa2b4_14 e :=
  gap_iff check_08bf0beaa2b4_14 e
example : tests check_08bf0beaa2b4_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第十八条（节选）　前期物业服务合同期限、物业服务用房、物业保修责任应当遵循相关法律法规的规定。
规定要求核对
-/
def check_cde8c0d8a177_18 : Rule := ⟨.provisions, "前期物业服务合同期限、物业服务用房、物业保修责任", "遵循", "相关法律法规的规定", []⟩
theorem rule_cde8c0d8a177_18 (e : Evidence) :
    review check_cde8c0d8a177_18 e = .unmet ↔ gap check_cde8c0d8a177_18 e :=
  gap_iff check_cde8c0d8a177_18 e
example : tests check_cde8c0d8a177_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第二十二条（节选）　在工业遗产保护范围内，新建、改建、扩建建（构）筑物的，其设计方案应当符合工业遗产保护专项规划，
规划方案核对
-/
def check_0e2179c0ff4c_22 : Rule := ⟨.planning, "在工业遗产保护范围内，新建、改建、扩建建（构）筑物的，其设计方案", "符合", "工业遗产保护专项规划", []⟩
theorem rule_0e2179c0ff4c_22 (e : Evidence) :
    review check_0e2179c0ff4c_22 e = .unmet ↔ gap check_0e2179c0ff4c_22 e :=
  gap_iff check_0e2179c0ff4c_22 e
example : tests check_0e2179c0ff4c_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第二十五条（节选）　工业遗产的修缮应当符合工业遗产保护与利用专项规划和相关规范要求，
规定要求核对
-/
def check_0e2179c0ff4c_25 : Rule := ⟨.provisions, "工业遗产的修缮", "符合", "工业遗产保护与利用专项规划和相关规范要求", []⟩
theorem rule_0e2179c0ff4c_25 (e : Evidence) :
    review check_0e2179c0ff4c_25 e = .unmet ↔ gap check_0e2179c0ff4c_25 e :=
  gap_iff check_0e2179c0ff4c_25 e
example : tests check_0e2179c0ff4c_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第十六条（节选）　投诉、举报应当遵守法律、法规和有关规定，
规定要求核对
-/
def check_ac6330a8d3fd_16 : Rule := ⟨.provisions, "投诉、举报", "遵守", "法律、法规和有关规定", []⟩
theorem rule_ac6330a8d3fd_16 (e : Evidence) :
    review check_ac6330a8d3fd_16 e = .unmet ↔ gap check_ac6330a8d3fd_16 e :=
  gap_iff check_ac6330a8d3fd_16 e
example : tests check_ac6330a8d3fd_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第三条（节选）　文明行为促进工作应当坚持个人自律、社会共治、奖惩结合、系统推进的原则，
并列原则核对
-/
def check_f63ef00251ed_3 : Rule := ⟨.principles, "文明行为促进工作", "坚持", "个人自律", ["社会共治", "奖惩结合", "系统推进"]⟩
theorem rule_f63ef00251ed_3 (e : Evidence) :
    review check_f63ef00251ed_3 e = .unmet ↔ gap check_f63ef00251ed_3 e :=
  gap_iff check_f63ef00251ed_3 e
example : tests check_f63ef00251ed_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第三条（节选）　旅游市场监督管理应当坚持政府主导、属地管理、部门联动、行业自律、各司其职、齐抓共管的原则，
并列原则核对
-/
def check_6c421be4ed2c_3 : Rule := ⟨.principles, "旅游市场监督管理", "坚持", "政府主导", ["属地管理", "部门联动", "行业自律", "各司其职", "齐抓共管"]⟩
theorem rule_6c421be4ed2c_3 (e : Evidence) :
    review check_6c421be4ed2c_3 e = .unmet ↔ gap check_6c421be4ed2c_3 e :=
  gap_iff check_6c421be4ed2c_3 e
example : tests check_6c421be4ed2c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第八条（节选）　保护、利用旅游资源和建设旅游项目应当坚持生态优先、文化引领的原则。
并列原则核对
-/
def check_6c421be4ed2c_8 : Rule := ⟨.principles, "保护、利用旅游资源和建设旅游项目", "坚持", "生态优先", ["文化引领"]⟩
theorem rule_6c421be4ed2c_8 (e : Evidence) :
    review check_6c421be4ed2c_8 e = .unmet ↔ gap check_6c421be4ed2c_8 e :=
  gap_iff check_6c421be4ed2c_8 e
example : tests check_6c421be4ed2c_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第二十条（节选）　从事民宿经营的，应当遵循行业管理规范，
标准规范核对
-/
def check_6c421be4ed2c_20 : Rule := ⟨.technical, "从事民宿经营的，", "遵循", "行业管理规范", []⟩
theorem rule_6c421be4ed2c_20 (e : Evidence) :
    review check_6c421be4ed2c_20 e = .unmet ↔ gap check_6c421be4ed2c_20 e :=
  gap_iff check_6c421be4ed2c_20 e
example : tests check_6c421be4ed2c_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第二十三条（节选）　旅游客运车辆、船舶应当符合安全运营要求，
规定要求核对
-/
def check_6c421be4ed2c_23 : Rule := ⟨.provisions, "旅游客运车辆、船舶", "符合", "安全运营要求", []⟩
theorem rule_6c421be4ed2c_23 (e : Evidence) :
    review check_6c421be4ed2c_23 e = .unmet ↔ gap check_6c421be4ed2c_23 e :=
  gap_iff check_6c421be4ed2c_23 e
example : tests check_6c421be4ed2c_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第二十四条（节选）　旅游者应当遵守国家、省、市有关旅游管理、交通管理、生态保护、城市市容、文明行为等方面的规定，
规定要求核对
-/
def check_6c421be4ed2c_24 : Rule := ⟨.provisions, "旅游者", "遵守", "国家、省、市有关旅游管理、交通管理、生态保护、城市市容、文明行为等方面的规定", []⟩
theorem rule_6c421be4ed2c_24 (e : Evidence) :
    review check_6c421be4ed2c_24 e = .unmet ↔ gap check_6c421be4ed2c_24 e :=
  gap_iff check_6c421be4ed2c_24 e
example : tests check_6c421be4ed2c_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第三条（节选）　水源涵养功能区保护，应当遵循统筹规划、保护优先、因地制宜、综合治理的原则，
并列原则核对
-/
def check_29d50d881d55_3 : Rule := ⟨.principles, "水源涵养功能区保护，", "遵循", "统筹规划", ["保护优先", "因地制宜", "综合治理"]⟩
theorem rule_29d50d881d55_3 (e : Evidence) :
    review check_29d50d881d55_3 e = .unmet ↔ gap check_29d50d881d55_3 e :=
  gap_iff check_29d50d881d55_3 e
example : tests check_29d50d881d55_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第四条（节选）　社会信用体系建设应当遵循政府推动、社会共建、依法依规、保护权益、强化应用、维护安全的原则。
并列原则核对
-/
def check_c9bfc578c8ab_4 : Rule := ⟨.principles, "社会信用体系建设", "遵循", "政府推动", ["社会共建", "依法依规", "保护权益", "强化应用", "维护安全"]⟩
theorem rule_c9bfc578c8ab_4 (e : Evidence) :
    review check_c9bfc578c8ab_4 e = .unmet ↔ gap check_c9bfc578c8ab_4 e :=
  gap_iff check_c9bfc578c8ab_4 e
example : tests check_c9bfc578c8ab_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第十五条（节选）　社会信用信息平台和其他各类信用信息服务系统应当符合国家计算机信息系统安全等级保护要求，
规定要求核对
-/
def check_c9bfc578c8ab_15 : Rule := ⟨.provisions, "社会信用信息平台和其他各类信用信息服务系统", "符合", "国家计算机信息系统安全等级保护要求", []⟩
theorem rule_c9bfc578c8ab_15 (e : Evidence) :
    review check_c9bfc578c8ab_15 e = .unmet ↔ gap check_c9bfc578c8ab_15 e :=
  gap_iff check_c9bfc578c8ab_15 e
example : tests check_c9bfc578c8ab_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
