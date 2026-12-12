import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第八条（节选）　鼓励外商投资，建立健全外商投资服务体系。
政策表述与事项
-/
def check_5888c4d61225_8 : Rule := ⟨"", [.encourage], .none, "外商投资，建立健全外商投资服务体系"⟩
theorem rule_5888c4d61225_8 (e : Evidence) (cs : List Claim) :
    review check_5888c4d61225_8 e cs = .matchesText ↔ applies check_5888c4d61225_8 e cs :=
  matches_iff check_5888c4d61225_8 e cs
example : tests check_5888c4d61225_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第四十五条（节选）　引导建设单位、业主大会选聘物业服务企业时将物业服务企业信用状况纳入选聘条件。
政策表述与事项
-/
def check_95f0f617c283_45 : Rule := ⟨"", [.guide], .none, "建设单位、业主大会选聘物业服务企业时将物业服务企业信用状况纳入选聘条件"⟩
theorem rule_95f0f617c283_45 (e : Evidence) (cs : List Claim) :
    review check_95f0f617c283_45 e cs = .matchesText ↔ applies check_95f0f617c283_45 e cs :=
  matches_iff check_95f0f617c283_45 e cs
example : tests check_95f0f617c283_45 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第十条（节选）　支持和鼓励各类创新主体围绕多模态感知、异构集成等前沿技术和国产化替代开展关键核心技术攻关，承担和参与国家、省、市重大科技项目，突破芯片、器件、模组等技术瓶颈，主导或者参与智能传感产业相关标准的制定和修订，引领产业发展。
政策表述与事项
-/
def check_7617de8bee8e_10 : Rule := ⟨"", [.support, .encourage], .none, "各类创新主体围绕多模态感知、异构集成等前沿技术和国产化替代开展关键核心技术攻关，承担和参与国家、省、市重大科技项目，突破芯片、器件、模组等技术瓶颈，主导或者参与智能传感产业相关标准的制定和修订，引领产业发展"⟩
theorem rule_7617de8bee8e_10 (e : Evidence) (cs : List Claim) :
    review check_7617de8bee8e_10 e cs = .matchesText ↔ applies check_7617de8bee8e_10 e cs :=
  matches_iff check_7617de8bee8e_10 e cs
example : tests check_7617de8bee8e_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第十五条（节选）　鼓励具备条件的国家机关、事业组织、企业、社会团体的停车设施，在非工作时间向社会开放。
政策表述与资格
-/
def check_ee42c72bc1f9_15 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "国家机关、事业组织、企业、社会团体的停车设施，在非工作时间向社会开放"⟩
theorem rule_ee42c72bc1f9_15 (e : Evidence) (cs : List Claim) :
    review check_ee42c72bc1f9_15 e cs = .matchesText ↔ applies check_ee42c72bc1f9_15 e cs :=
  matches_iff check_ee42c72bc1f9_15 e cs
example : tests check_ee42c72bc1f9_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d
原文节选
第九条（节选）　鼓励县、区人民政府按照有关标准组织建设暂时集中贮存点，为村卫生室、社区卫生服务站、诊所等配置贮存柜（箱）和专用包装袋。
政策表述与事项
-/
def check_9a7985cd02ea_9 : Rule := ⟨"", [.encourage], .none, "县、区人民政府按照有关标准组织建设暂时集中贮存点，为村卫生室、社区卫生服务站、诊所等配置贮存柜（箱）和专用包装袋"⟩
theorem rule_9a7985cd02ea_9 (e : Evidence) (cs : List Claim) :
    review check_9a7985cd02ea_9 e cs = .matchesText ↔ applies check_9a7985cd02ea_9 e cs :=
  matches_iff check_9a7985cd02ea_9 e cs
example : tests check_9a7985cd02ea_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第十五条（节选）　鼓励企业、社会团体节约使用和重复利用办公用品，减少使用一次性杯具。
政策表述与事项
-/
def check_d3ef94b8b963_15 : Rule := ⟨"", [.encourage], .none, "企业、社会团体节约使用和重复利用办公用品，减少使用一次性杯具"⟩
theorem rule_d3ef94b8b963_15 (e : Evidence) (cs : List Claim) :
    review check_d3ef94b8b963_15 e cs = .matchesText ↔ applies check_d3ef94b8b963_15 e cs :=
  matches_iff check_d3ef94b8b963_15 e cs
example : tests check_d3ef94b8b963_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第十七条（节选）　鼓励餐饮经营者选择环保纸袋或者易于降解的包装材料，逐步减少使用不可降解塑料包装和一次性餐具。
政策表述与事项
-/
def check_d3ef94b8b963_17 : Rule := ⟨"", [.encourage], .none, "餐饮经营者选择环保纸袋或者易于降解的包装材料，逐步减少使用不可降解塑料包装和一次性餐具"⟩
theorem rule_d3ef94b8b963_17 (e : Evidence) (cs : List Claim) :
    review check_d3ef94b8b963_17 e cs = .matchesText ↔ applies check_d3ef94b8b963_17 e cs :=
  matches_iff check_d3ef94b8b963_17 e cs
example : tests check_d3ef94b8b963_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第二十二条（节选）　鼓励国家机关、企事业单位、社会团体组织人员到大遗址参观学习，开展历史文化遗产科普教育活动。
政策表述与事项
-/
def check_6d5f6a366d15_22 : Rule := ⟨"", [.encourage], .none, "国家机关、企事业单位、社会团体组织人员到大遗址参观学习，开展历史文化遗产科普教育活动"⟩
theorem rule_6d5f6a366d15_22 (e : Evidence) (cs : List Claim) :
    review check_6d5f6a366d15_22 e cs = .matchesText ↔ applies check_6d5f6a366d15_22 e cs :=
  matches_iff check_6d5f6a366d15_22 e cs
example : tests check_6d5f6a366d15_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第三十条（节选）　鼓励、支持、引导单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为宣传。
政策表述与事项
-/
def check_21fdee3ac3dc_30 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为宣传"⟩
theorem rule_21fdee3ac3dc_30 (e : Evidence) (cs : List Claim) :
    review check_21fdee3ac3dc_30 e cs = .matchesText ↔ applies check_21fdee3ac3dc_30 e cs :=
  matches_iff check_21fdee3ac3dc_30 e cs
example : tests check_21fdee3ac3dc_30 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第十九条（节选）　鼓励职业院校、高等院校将本地非物质文化遗产代表性项目列入教育内容，通过成立专业学生社团，邀请代表性传承人传授技艺，举办专题讲座等形式，普及非物质文化遗产知识。
政策表述与事项
-/
def check_c1217b4f2188_19 : Rule := ⟨"", [.encourage], .none, "职业院校、高等院校将本地非物质文化遗产代表性项目列入教育内容，通过成立专业学生社团，邀请代表性传承人传授技艺，举办专题讲座等形式，普及非物质文化遗产知识"⟩
theorem rule_c1217b4f2188_19 (e : Evidence) (cs : List Claim) :
    review check_c1217b4f2188_19 e cs = .matchesText ↔ applies check_c1217b4f2188_19 e cs :=
  matches_iff check_c1217b4f2188_19 e cs
example : tests check_c1217b4f2188_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第二十条（节选）　鼓励公共交通工具及其等候区域、公园、绿地、广场、商业营业场所等具有展示空间和条件的公共场所，为宣传、展示非物质文化遗产代表性项目提供便利。
政策表述与事项
-/
def check_c1217b4f2188_20 : Rule := ⟨"", [.encourage], .none, "公共交通工具及其等候区域、公园、绿地、广场、商业营业场所等具有展示空间和条件的公共场所，为宣传、展示非物质文化遗产代表性项目提供便利"⟩
theorem rule_c1217b4f2188_20 (e : Evidence) (cs : List Claim) :
    review check_c1217b4f2188_20 e cs = .matchesText ↔ applies check_c1217b4f2188_20 e cs :=
  matches_iff check_c1217b4f2188_20 e cs
example : tests check_c1217b4f2188_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第二十三条（节选）　鼓励有条件的旅游景区设立非物质文化遗产传习基地，为非物质文化遗产代表性项目的展演、展示、展览和非物质文化遗产特色旅游产品销售提供场所等便利，促进非物质文化遗产和旅游经济共同发展。
政策表述与资格
-/
def check_c1217b4f2188_23 : Rule := ⟨"", [.encourage], .qualification "有条件的", "旅游景区设立非物质文化遗产传习基地，为非物质文化遗产代表性项目的展演、展示、展览和非物质文化遗产特色旅游产品销售提供场所等便利，促进非物质文化遗产和旅游经济共同发展"⟩
theorem rule_c1217b4f2188_23 (e : Evidence) (cs : List Claim) :
    review check_c1217b4f2188_23 e cs = .matchesText ↔ applies check_c1217b4f2188_23 e cs :=
  matches_iff check_c1217b4f2188_23 e cs
example : tests check_c1217b4f2188_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第二十五条（节选）　鼓励和支持以弘扬非物质文化遗产为目的的艺术创作、表演和展示，开展非物质文化遗产原始文献、典籍、资料的整理、翻译、出版和研究工作。
政策表述与事项
-/
def check_c1217b4f2188_25 : Rule := ⟨"", [.encourage, .support], .none, "以弘扬非物质文化遗产为目的的艺术创作、表演和展示，开展非物质文化遗产原始文献、典籍、资料的整理、翻译、出版和研究工作"⟩
theorem rule_c1217b4f2188_25 (e : Evidence) (cs : List Claim) :
    review check_c1217b4f2188_25 e cs = .matchesText ↔ applies check_c1217b4f2188_25 e cs :=
  matches_iff check_c1217b4f2188_25 e cs
example : tests check_c1217b4f2188_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
