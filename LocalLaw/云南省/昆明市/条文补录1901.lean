import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第十二条（节选）　鼓励学校结合实际开发体育校本课程，开展具有地方特色和民族传统的体育运动项目。
政策表述与事项
-/
def check_72f7661f52a4_12 : Rule := ⟨"", [.encourage], .none, "学校结合实际开发体育校本课程，开展具有地方特色和民族传统的体育运动项目"⟩
theorem rule_72f7661f52a4_12 (e : Evidence) (cs : List Claim) :
    review check_72f7661f52a4_12 e cs = .matchesText ↔ applies check_72f7661f52a4_12 e cs :=
  matches_iff check_72f7661f52a4_12 e cs
example : tests check_72f7661f52a4_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第六条（节选）　鼓励社会力量参与养老服务工作，采取政府和社会资本合作、公建民营等方式，推动养老服务业发展。
政策表述与事项
-/
def check_314241a8136c_6 : Rule := ⟨"", [.encourage], .none, "社会力量参与养老服务工作，采取政府和社会资本合作、公建民营等方式，推动养老服务业发展"⟩
theorem rule_314241a8136c_6 (e : Evidence) (cs : List Claim) :
    review check_314241a8136c_6 e cs = .matchesText ↔ applies check_314241a8136c_6 e cs :=
  matches_iff check_314241a8136c_6 e cs
example : tests check_314241a8136c_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第十一条（节选）　鼓励村民委员会、村民小组和集体经济组织利用闲置的厂房、学校、集体用房、公共设施等，改造设置为养老服务设施。
政策表述与事项
-/
def check_314241a8136c_11 : Rule := ⟨"", [.encourage], .none, "村民委员会、村民小组和集体经济组织利用闲置的厂房、学校、集体用房、公共设施等，改造设置为养老服务设施"⟩
theorem rule_314241a8136c_11 (e : Evidence) (cs : List Claim) :
    review check_314241a8136c_11 e cs = .matchesText ↔ applies check_314241a8136c_11 e cs :=
  matches_iff check_314241a8136c_11 e cs
example : tests check_314241a8136c_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第二十条（节选）　鼓励和支持社区（村）开展为老助餐服务，采取开办老年幸福食堂、集中配送餐等方式为老年人提供优质、低价的助餐服务，并接受民政、市场监管等部门的监督管理。
政策表述与事项
-/
def check_314241a8136c_20 : Rule := ⟨"", [.encourage, .support], .none, "社区（村）开展为老助餐服务，采取开办老年幸福食堂、集中配送餐等方式为老年人提供优质、低价的助餐服务，并接受民政、市场监管等部门的监督管理"⟩
theorem rule_314241a8136c_20 (e : Evidence) (cs : List Claim) :
    review check_314241a8136c_20 e cs = .matchesText ↔ applies check_314241a8136c_20 e cs :=
  matches_iff check_314241a8136c_20 e cs
example : tests check_314241a8136c_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第二十三条（节选）　鼓励和支持社会组织、企业和个人等社会力量兴办养老机构，承接运营政府投资举办的养老机构。
政策表述与事项
-/
def check_314241a8136c_23 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、企业和个人等社会力量兴办养老机构，承接运营政府投资举办的养老机构"⟩
theorem rule_314241a8136c_23 (e : Evidence) (cs : List Claim) :
    review check_314241a8136c_23 e cs = .matchesText ↔ applies check_314241a8136c_23 e cs :=
  matches_iff check_314241a8136c_23 e cs
example : tests check_314241a8136c_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第三十条（节选）　支持和鼓励护理型养老服务机构发展，加大养老护理型人才培养力度，扩大养老服务机构护理型床位供给，满足失能老年人的服务需求。
政策表述与事项
-/
def check_314241a8136c_30 : Rule := ⟨"", [.support, .encourage], .none, "护理型养老服务机构发展，加大养老护理型人才培养力度，扩大养老服务机构护理型床位供给，满足失能老年人的服务需求"⟩
theorem rule_314241a8136c_30 (e : Evidence) (cs : List Claim) :
    review check_314241a8136c_30 e cs = .matchesText ↔ applies check_314241a8136c_30 e cs :=
  matches_iff check_314241a8136c_30 e cs
example : tests check_314241a8136c_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第三十五条（节选）　鼓励和支持高等院校、职业院校和职业培训机构，设置健康养老、老年医学、康复、护理等养老服务相关专业或者培训项目，在养老服务机构、医疗卫生机构设立教学实践基地，培养养老服务专业人才。
政策表述与事项
-/
def check_314241a8136c_35 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、职业院校和职业培训机构，设置健康养老、老年医学、康复、护理等养老服务相关专业或者培训项目，在养老服务机构、医疗卫生机构设立教学实践基地，培养养老服务专业人才"⟩
theorem rule_314241a8136c_35 (e : Evidence) (cs : List Claim) :
    review check_314241a8136c_35 e cs = .matchesText ↔ applies check_314241a8136c_35 e cs :=
  matches_iff check_314241a8136c_35 e cs
example : tests check_314241a8136c_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第八条（节选）　鼓励开展再生资源回收处理的科学研究、技术开发，推广应用新技术、新设备、新工艺，以环境无害化方式回收处理再生资源。
政策表述与事项
-/
def check_95439ec4bd5f_8 : Rule := ⟨"", [.encourage], .none, "开展再生资源回收处理的科学研究、技术开发，推广应用新技术、新设备、新工艺，以环境无害化方式回收处理再生资源"⟩
theorem rule_95439ec4bd5f_8 (e : Evidence) (cs : List Claim) :
    review check_95439ec4bd5f_8 e cs = .matchesText ↔ applies check_95439ec4bd5f_8 e cs :=
  matches_iff check_95439ec4bd5f_8 e cs
example : tests check_95439ec4bd5f_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第六条（节选）　鼓励和支持在城市地下管线的建设和管理中，推广应用新技术、新工艺、新设备和新材料。
政策表述与事项
-/
def check_7ada2b8e38d2_6 : Rule := ⟨"", [.encourage, .support], .none, "在城市地下管线的建设和管理中，推广应用新技术、新工艺、新设备和新材料"⟩
theorem rule_7ada2b8e38d2_6 (e : Evidence) (cs : List Claim) :
    review check_7ada2b8e38d2_6 e cs = .matchesText ↔ applies check_7ada2b8e38d2_6 e cs :=
  matches_iff check_7ada2b8e38d2_6 e cs
example : tests check_7ada2b8e38d2_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第八条（节选）　鼓励国内外企业和其他组织按照城市道路规划和建设计划，投资建设城市道路。
政策表述与事项
-/
def check_683f3652a228_8 : Rule := ⟨"", [.encourage], .none, "国内外企业和其他组织按照城市道路规划和建设计划，投资建设城市道路"⟩
theorem rule_683f3652a228_8 (e : Evidence) (cs : List Claim) :
    review check_683f3652a228_8 e cs = .matchesText ↔ applies check_683f3652a228_8 e cs :=
  matches_iff check_683f3652a228_8 e cs
example : tests check_683f3652a228_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第六条（节选）　鼓励社会资本以多种合作形式，依法参与城镇排水与污水处理设施的投资、建设和维护运营。
政策表述与事项
-/
def check_b731d81dfe0d_6 : Rule := ⟨"", [.encourage], .none, "社会资本以多种合作形式，依法参与城镇排水与污水处理设施的投资、建设和维护运营"⟩
theorem rule_b731d81dfe0d_6 (e : Evidence) (cs : List Claim) :
    review check_b731d81dfe0d_6 e cs = .matchesText ↔ applies check_b731d81dfe0d_6 e cs :=
  matches_iff check_b731d81dfe0d_6 e cs
example : tests check_b731d81dfe0d_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第十二条（节选）　支持打造网络化、智能化、精准化现代农业新模式，推动农业农村新业态发展，提升高原特色都市现代农业发展水平。
政策表述与事项
-/
def check_fde551179e24_12 : Rule := ⟨"", [.support], .none, "打造网络化、智能化、精准化现代农业新模式，推动农业农村新业态发展，提升高原特色都市现代农业发展水平"⟩
theorem rule_fde551179e24_12 (e : Evidence) (cs : List Claim) :
    review check_fde551179e24_12 e cs = .matchesText ↔ applies check_fde551179e24_12 e cs :=
  matches_iff check_fde551179e24_12 e cs
example : tests check_fde551179e24_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第十三条（节选）　市人民政府鼓励发展进出口、保税加工、保税物流、融资租赁、跨境电商等业务，推动建设国际保税物流园区；
政策表述与事项
-/
def check_fde551179e24_13 : Rule := ⟨"市人民政府", [.encourage], .none, "发展进出口、保税加工、保税物流、融资租赁、跨境电商等业务，推动建设国际保税物流园区"⟩
theorem rule_fde551179e24_13 (e : Evidence) (cs : List Claim) :
    review check_fde551179e24_13 e cs = .matchesText ↔ applies check_fde551179e24_13 e cs :=
  matches_iff check_fde551179e24_13 e cs
example : tests check_fde551179e24_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第十四条（节选）　本市鼓励发展对外贸易，推动对外贸易转型升级；
政策表述与事项
-/
def check_fde551179e24_14 : Rule := ⟨"本市", [.encourage], .none, "发展对外贸易，推动对外贸易转型升级"⟩
theorem rule_fde551179e24_14 (e : Evidence) (cs : List Claim) :
    review check_fde551179e24_14 e cs = .matchesText ↔ applies check_fde551179e24_14 e cs :=
  matches_iff check_fde551179e24_14 e cs
example : tests check_fde551179e24_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第十五条（节选）　本市鼓励金融行业扩大对内对外开放，推进建设金融产业园区，组建地方金融机构，完善金融专业服务和中介服务体系，建设区域性国际金融服务中心。
政策表述与事项
-/
def check_fde551179e24_15 : Rule := ⟨"本市", [.encourage], .none, "金融行业扩大对内对外开放，推进建设金融产业园区，组建地方金融机构，完善金融专业服务和中介服务体系，建设区域性国际金融服务中心"⟩
theorem rule_fde551179e24_15 (e : Evidence) (cs : List Claim) :
    review check_fde551179e24_15 e cs = .matchesText ↔ applies check_fde551179e24_15 e cs :=
  matches_iff check_fde551179e24_15 e cs
example : tests check_fde551179e24_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第三十一条（节选）　鼓励机关和企事业单位，在同等条件下优先录取和聘用志愿服务表现突出的志愿者。
政策表述与事项
-/
def check_1c29325dfb70_31 : Rule := ⟨"", [.encourage], .none, "机关和企事业单位，在同等条件下优先录取和聘用志愿服务表现突出的志愿者"⟩
theorem rule_1c29325dfb70_31 (e : Evidence) (cs : List Claim) :
    review check_1c29325dfb70_31 e cs = .matchesText ↔ applies check_1c29325dfb70_31 e cs :=
  matches_iff check_1c29325dfb70_31 e cs
example : tests check_1c29325dfb70_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第十六条（节选）　鼓励用人单位在签订劳动合同时，同等条件下优先聘用道德模范、身边好人、文明市民、见义勇为人员、优秀志愿者等先进人物。
政策表述与事项
-/
def check_7299504fe63b_16 : Rule := ⟨"", [.encourage], .none, "用人单位在签订劳动合同时，同等条件下优先聘用道德模范、身边好人、文明市民、见义勇为人员、优秀志愿者等先进人物"⟩
theorem rule_7299504fe63b_16 (e : Evidence) (cs : List Claim) :
    review check_7299504fe63b_16 e cs = .matchesText ↔ applies check_7299504fe63b_16 e cs :=
  matches_iff check_7299504fe63b_16 e cs
example : tests check_7299504fe63b_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第十二条（节选）　鼓励教师在公办学校与民办学校之间合理流动，在公办和民办学校任教期间的工龄和教龄连续计算。
政策表述与事项
-/
def check_21dfa473474e_12 : Rule := ⟨"", [.encourage], .none, "教师在公办学校与民办学校之间合理流动，在公办和民办学校任教期间的工龄和教龄连续计算"⟩
theorem rule_21dfa473474e_12 (e : Evidence) (cs : List Claim) :
    review check_21dfa473474e_12 e cs = .matchesText ↔ applies check_21dfa473474e_12 e cs :=
  matches_iff check_21dfa473474e_12 e cs
example : tests check_21dfa473474e_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第十九条（节选）　支持和鼓励行业协会等社会组织，为民办学校提供服务，接受委托，组织开展民办学校办学水平评估，并将评估结果向社会公布。
政策表述与事项
-/
def check_21dfa473474e_19 : Rule := ⟨"", [.support, .encourage], .none, "行业协会等社会组织，为民办学校提供服务，接受委托，组织开展民办学校办学水平评估，并将评估结果向社会公布"⟩
theorem rule_21dfa473474e_19 (e : Evidence) (cs : List Claim) :
    review check_21dfa473474e_19 e cs = .matchesText ↔ applies check_21dfa473474e_19 e cs :=
  matches_iff check_21dfa473474e_19 e cs
example : tests check_21dfa473474e_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第十三条（节选）　鼓励采取长期租赁、先租后让、弹性年期出让等方式供应、使用工业用地，允许民营中小企业在国家规定期限内按照合同约定分期缴纳土地出让价款。
政策表述与事项
-/
def check_f4e1f81339bd_13 : Rule := ⟨"", [.encourage], .none, "采取长期租赁、先租后让、弹性年期出让等方式供应、使用工业用地，允许民营中小企业在国家规定期限内按照合同约定分期缴纳土地出让价款"⟩
theorem rule_f4e1f81339bd_13 (e : Evidence) (cs : List Claim) :
    review check_f4e1f81339bd_13 e cs = .matchesText ↔ applies check_f4e1f81339bd_13 e cs :=
  matches_iff check_f4e1f81339bd_13 e cs
example : tests check_f4e1f81339bd_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第五条（节选）　鼓励单位和个人捐助消防公益事业，参与消防公益活动，参加消防志愿服务活动。
政策表述与事项
-/
def check_30b2145e9465_5 : Rule := ⟨"", [.encourage], .none, "单位和个人捐助消防公益事业，参与消防公益活动，参加消防志愿服务活动"⟩
theorem rule_30b2145e9465_5 (e : Evidence) (cs : List Claim) :
    review check_30b2145e9465_5 e cs = .matchesText ↔ applies check_30b2145e9465_5 e cs :=
  matches_iff check_30b2145e9465_5 e cs
example : tests check_30b2145e9465_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第五条（节选）　鼓励和支持燃气科学技术的研究，推广安全、节能、环保的新技术应用。
政策表述与事项
-/
def check_e1db376a4822_5 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术的研究，推广安全、节能、环保的新技术应用"⟩
theorem rule_e1db376a4822_5 (e : Evidence) (cs : List Claim) :
    review check_e1db376a4822_5 e cs = .matchesText ↔ applies check_e1db376a4822_5 e cs :=
  matches_iff check_e1db376a4822_5 e cs
example : tests check_e1db376a4822_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第十六条（节选）　倡导厉行节约、反对餐饮浪费，推行合理膳食、适量点餐、分餐公筷、剩餐带走、不滥食野生动物等文明餐饮消费方式，坚决制止餐饮浪费行为。
政策表述与事项
-/
def check_52a38d29d67c_16 : Rule := ⟨"", [.advocate], .none, "厉行节约、反对餐饮浪费，推行合理膳食、适量点餐、分餐公筷、剩餐带走、不滥食野生动物等文明餐饮消费方式，坚决制止餐饮浪费行为"⟩
theorem rule_52a38d29d67c_16 (e : Evidence) (cs : List Claim) :
    review check_52a38d29d67c_16 e cs = .matchesText ↔ applies check_52a38d29d67c_16 e cs :=
  matches_iff check_52a38d29d67c_16 e cs
example : tests check_52a38d29d67c_16 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第五条（节选）　鼓励采用新技术、新方法，促进智能化建设与物业管理深度融合，提升物业管理质量和服务水平，推动物业服务向智能、绿色方向发展。
政策表述与事项
-/
def check_d9b6de488bcc_5 : Rule := ⟨"", [.encourage], .none, "采用新技术、新方法，促进智能化建设与物业管理深度融合，提升物业管理质量和服务水平，推动物业服务向智能、绿色方向发展"⟩
theorem rule_d9b6de488bcc_5 (e : Evidence) (cs : List Claim) :
    review check_d9b6de488bcc_5 e cs = .matchesText ↔ applies check_d9b6de488bcc_5 e cs :=
  matches_iff check_d9b6de488bcc_5 e cs
example : tests check_d9b6de488bcc_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第十一条（节选）　鼓励通过表彰、奖励、积分兑换等方式，促进单位和个人按照规定分类投放生活垃圾。
政策表述与方式
-/
def check_8e05d4791ce3_11 : Rule := ⟨"", [.encourage], .method "通过表彰、奖励、积分兑换等方式", "促进单位和个人按照规定分类投放生活垃圾"⟩
theorem rule_8e05d4791ce3_11 (e : Evidence) (cs : List Claim) :
    review check_8e05d4791ce3_11 e cs = .matchesText ↔ applies check_8e05d4791ce3_11 e cs :=
  matches_iff check_8e05d4791ce3_11 e cs
example : tests check_8e05d4791ce3_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第十七条（节选）　倡导减少使用、积极回收一次性塑料制品，推广应用可循环、易回收、可降解的替代品。
政策表述与事项
-/
def check_8e05d4791ce3_17 : Rule := ⟨"", [.advocate], .none, "减少使用、积极回收一次性塑料制品，推广应用可循环、易回收、可降解的替代品"⟩
theorem rule_8e05d4791ce3_17 (e : Evidence) (cs : List Claim) :
    review check_8e05d4791ce3_17 e cs = .matchesText ↔ applies check_8e05d4791ce3_17 e cs :=
  matches_iff check_8e05d4791ce3_17 e cs
example : tests check_8e05d4791ce3_17 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第十九条（节选）　倡导家庭和个人使用可循环利用的物品，通过买卖、租赁、互换、赠与、出借等方式，促进闲置物品再利用，减少生活垃圾的产生。
政策表述与事项
-/
def check_8e05d4791ce3_19 : Rule := ⟨"", [.advocate], .none, "家庭和个人使用可循环利用的物品，通过买卖、租赁、互换、赠与、出借等方式，促进闲置物品再利用，减少生活垃圾的产生"⟩
theorem rule_8e05d4791ce3_19 (e : Evidence) (cs : List Claim) :
    review check_8e05d4791ce3_19 e cs = .matchesText ↔ applies check_8e05d4791ce3_19 e cs :=
  matches_iff check_8e05d4791ce3_19 e cs
example : tests check_8e05d4791ce3_19 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第十二条（节选）　鼓励本行政区域内单位和个人以知识产权出资设立创新型企业，其知识产权认缴出资比例经全体股东约定认可，可提高为100%。
政策表述与事项
-/
def check_6932ab7639aa_12 : Rule := ⟨"", [.encourage], .none, "本行政区域内单位和个人以知识产权出资设立创新型企业，其知识产权认缴出资比例经全体股东约定认可，可提高为100%"⟩
theorem rule_6932ab7639aa_12 (e : Evidence) (cs : List Claim) :
    review check_6932ab7639aa_12 e cs = .matchesText ↔ applies check_6932ab7639aa_12 e cs :=
  matches_iff check_6932ab7639aa_12 e cs
example : tests check_6932ab7639aa_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第二十一条（节选）　鼓励高等院校、中小学校将石寨山大遗址保护常识纳入教育内容，利用石寨山国家考古遗址公园开展各类研学实践教育活动。
政策表述与事项
-/
def check_f78206499c73_21 : Rule := ⟨"", [.encourage], .none, "高等院校、中小学校将石寨山大遗址保护常识纳入教育内容，利用石寨山国家考古遗址公园开展各类研学实践教育活动"⟩
theorem rule_f78206499c73_21 (e : Evidence) (cs : List Claim) :
    review check_f78206499c73_21 e cs = .matchesText ↔ applies check_f78206499c73_21 e cs :=
  matches_iff check_f78206499c73_21 e cs
example : tests check_f78206499c73_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第八条（节选）　鼓励科学技术研究开发机构、高等学校、企业事业单位、社会组织和科学技术人员等各类创新主体开展创新创业活动，依法保障各类主体平等获取创新资源、公平参与市场竞争。
政策表述与事项
-/
def check_9a320f1e1525_8 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构、高等学校、企业事业单位、社会组织和科学技术人员等各类创新主体开展创新创业活动，依法保障各类主体平等获取创新资源、公平参与市场竞争"⟩
theorem rule_9a320f1e1525_8 (e : Evidence) (cs : List Claim) :
    review check_9a320f1e1525_8 e cs = .matchesText ↔ applies check_9a320f1e1525_8 e cs :=
  matches_iff check_9a320f1e1525_8 e cs
example : tests check_9a320f1e1525_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第二十条（节选）　鼓励建立研究开发、概念验证、中试验证、检验检测等科技服务机构和科技公共服务平台，培育和壮大科技服务业主体。
政策表述与事项
-/
def check_9a320f1e1525_20 : Rule := ⟨"", [.encourage], .none, "建立研究开发、概念验证、中试验证、检验检测等科技服务机构和科技公共服务平台，培育和壮大科技服务业主体"⟩
theorem rule_9a320f1e1525_20 (e : Evidence) (cs : List Claim) :
    review check_9a320f1e1525_20 e cs = .matchesText ↔ applies check_9a320f1e1525_20 e cs :=
  matches_iff check_9a320f1e1525_20 e cs
example : tests check_9a320f1e1525_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第二十一条（节选）　支持企业牵头承担科技攻关任务，推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体，促进各类创新要素向企业集聚，提高企业技术创新能力。
政策表述与事项
-/
def check_9a320f1e1525_21 : Rule := ⟨"", [.support], .none, "企业牵头承担科技攻关任务，推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体，促进各类创新要素向企业集聚，提高企业技术创新能力"⟩
theorem rule_9a320f1e1525_21 (e : Evidence) (cs : List Claim) :
    review check_9a320f1e1525_21 e cs = .matchesText ↔ applies check_9a320f1e1525_21 e cs :=
  matches_iff check_9a320f1e1525_21 e cs
example : tests check_9a320f1e1525_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第三十四条（节选）　支持各类园区加大科技创新力度，统筹优化科技创新资源配置，提升自主创新能力，培育壮大高新技术产业集群。
政策表述与事项
-/
def check_9a320f1e1525_34 : Rule := ⟨"", [.support], .none, "各类园区加大科技创新力度，统筹优化科技创新资源配置，提升自主创新能力，培育壮大高新技术产业集群"⟩
theorem rule_9a320f1e1525_34 (e : Evidence) (cs : List Claim) :
    review check_9a320f1e1525_34 e cs = .matchesText ↔ applies check_9a320f1e1525_34 e cs :=
  matches_iff check_9a320f1e1525_34 e cs
example : tests check_9a320f1e1525_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第七条（节选）　鼓励企业事业单位、社会组织和其他组织及个人参与发展老龄事业，开展敬老慈善活动和志愿服务。
政策表述与事项
-/
def check_5e3c948f57b0_7 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会组织和其他组织及个人参与发展老龄事业，开展敬老慈善活动和志愿服务"⟩
theorem rule_5e3c948f57b0_7 (e : Evidence) (cs : List Claim) :
    review check_5e3c948f57b0_7 e cs = .matchesText ↔ applies check_5e3c948f57b0_7 e cs :=
  matches_iff check_5e3c948f57b0_7 e cs
example : tests check_5e3c948f57b0_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第三十条（节选）　倡导老年人非交通高峰时段出行。
政策表述与事项
-/
def check_5e3c948f57b0_30 : Rule := ⟨"", [.advocate], .none, "老年人非交通高峰时段出行"⟩
theorem rule_5e3c948f57b0_30 (e : Evidence) (cs : List Claim) :
    review check_5e3c948f57b0_30 e cs = .matchesText ↔ applies check_5e3c948f57b0_30 e cs :=
  matches_iff check_5e3c948f57b0_30 e cs
example : tests check_5e3c948f57b0_30 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织通过收藏、展示、捐赠、资助、志愿服务以及开发文化产品等方式，依法参与非物质文化遗产保护。
政策表述与事项
-/
def check_7574ffbe1e09_9 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过收藏、展示、捐赠、资助、志愿服务以及开发文化产品等方式，依法参与非物质文化遗产保护"⟩
theorem rule_7574ffbe1e09_9 (e : Evidence) (cs : List Claim) :
    review check_7574ffbe1e09_9 e cs = .matchesText ↔ applies check_7574ffbe1e09_9 e cs :=
  matches_iff check_7574ffbe1e09_9 e cs
example : tests check_7574ffbe1e09_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第二十五条（节选）　鼓励和支持本市的非物质文化遗产代表性项目保护责任单位、代表性传承人跨区域设立传承场所，依法开展传承活动。
政策表述与事项
-/
def check_7574ffbe1e09_25 : Rule := ⟨"", [.encourage, .support], .none, "本市的非物质文化遗产代表性项目保护责任单位、代表性传承人跨区域设立传承场所，依法开展传承活动"⟩
theorem rule_7574ffbe1e09_25 (e : Evidence) (cs : List Claim) :
    review check_7574ffbe1e09_25 e cs = .matchesText ↔ applies check_7574ffbe1e09_25 e cs :=
  matches_iff check_7574ffbe1e09_25 e cs
example : tests check_7574ffbe1e09_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第二十六条（节选）　鼓励、支持依法开展非物质文化遗产代表性项目的国内外合作与交流，提高非物质文化遗产的影响力。
政策表述与事项
-/
def check_7574ffbe1e09_26 : Rule := ⟨"", [.encourage, .support], .none, "依法开展非物质文化遗产代表性项目的国内外合作与交流，提高非物质文化遗产的影响力"⟩
theorem rule_7574ffbe1e09_26 (e : Evidence) (cs : List Claim) :
    review check_7574ffbe1e09_26 e cs = .matchesText ↔ applies check_7574ffbe1e09_26 e cs :=
  matches_iff check_7574ffbe1e09_26 e cs
example : tests check_7574ffbe1e09_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第二十二条（节选）　鼓励企业、高等院校、科研机构以及其他组织和个人，在经开区投资兴办科技创新园区、科技研发机构，开展技术创新和科技服务。
政策表述与事项
-/
def check_757eb7f43d28_22 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构以及其他组织和个人，在经开区投资兴办科技创新园区、科技研发机构，开展技术创新和科技服务"⟩
theorem rule_757eb7f43d28_22 (e : Evidence) (cs : List Claim) :
    review check_757eb7f43d28_22 e cs = .matchesText ↔ applies check_757eb7f43d28_22 e cs :=
  matches_iff check_757eb7f43d28_22 e cs
example : tests check_757eb7f43d28_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第十四条（节选）　鼓励企业在区内设立总部，建立整合贸易、物流、结算等功能的营运中心。
政策表述与事项
-/
def check_6603e1f86389_14 : Rule := ⟨"", [.encourage], .none, "企业在区内设立总部，建立整合贸易、物流、结算等功能的营运中心"⟩
theorem rule_6603e1f86389_14 (e : Evidence) (cs : List Claim) :
    review check_6603e1f86389_14 e cs = .matchesText ↔ applies check_6603e1f86389_14 e cs :=
  matches_iff check_6603e1f86389_14 e cs
example : tests check_6603e1f86389_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第二十二条（节选）　鼓励高新区的企业和其他组织及科研人员进行自主创新，通过专利申请、商标注册、著作权登记等方式，取得自主知识产权。
政策表述与事项
-/
def check_6603e1f86389_22 : Rule := ⟨"", [.encourage], .none, "高新区的企业和其他组织及科研人员进行自主创新，通过专利申请、商标注册、著作权登记等方式，取得自主知识产权"⟩
theorem rule_6603e1f86389_22 (e : Evidence) (cs : List Claim) :
    review check_6603e1f86389_22 e cs = .matchesText ↔ applies check_6603e1f86389_22 e cs :=
  matches_iff check_6603e1f86389_22 e cs
example : tests check_6603e1f86389_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第二十三条（节选）　鼓励境内外的金融机构在高新区设立专营机构或者开展业务，提供科技金融服务。
政策表述与事项
-/
def check_6603e1f86389_23 : Rule := ⟨"", [.encourage], .none, "境内外的金融机构在高新区设立专营机构或者开展业务，提供科技金融服务"⟩
theorem rule_6603e1f86389_23 (e : Evidence) (cs : List Claim) :
    review check_6603e1f86389_23 e cs = .matchesText ↔ applies check_6603e1f86389_23 e cs :=
  matches_iff check_6603e1f86389_23 e cs
example : tests check_6603e1f86389_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
