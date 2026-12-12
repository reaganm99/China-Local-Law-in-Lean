import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第九条（节选）　鼓励单位和个人通过捐赠、资助、投资等方式，参与扬州古城保护工作。
政策表述与事项
-/
def check_234192e19514_9 : Rule := ⟨"", [.encourage], .none, "单位和个人通过捐赠、资助、投资等方式，参与扬州古城保护工作"⟩
theorem rule_234192e19514_9 (e : Evidence) (cs : List Claim) :
    review check_234192e19514_9 e cs = .matchesText ↔ applies check_234192e19514_9 e cs :=
  matches_iff check_234192e19514_9 e cs
example : tests check_234192e19514_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第四十条（节选）　鼓励原住居民在明清历史城区居住，利用自有资产依法从事与扬州古城保护相适应的经营活动。
政策表述与事项
-/
def check_234192e19514_40 : Rule := ⟨"", [.encourage], .none, "原住居民在明清历史城区居住，利用自有资产依法从事与扬州古城保护相适应的经营活动"⟩
theorem rule_234192e19514_40 (e : Evidence) (cs : List Claim) :
    review check_234192e19514_40 e cs = .matchesText ↔ applies check_234192e19514_40 e cs :=
  matches_iff check_234192e19514_40 e cs
example : tests check_234192e19514_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第八条（节选）　支持技术产权交易市场完善服务功能，加强技术转移管理人员和技术经纪（经理）人队伍建设，畅通职业发展渠道。
政策表述与事项
-/
def check_a3dfeb309317_8 : Rule := ⟨"", [.support], .none, "技术产权交易市场完善服务功能，加强技术转移管理人员和技术经纪（经理）人队伍建设，畅通职业发展渠道"⟩
theorem rule_a3dfeb309317_8 (e : Evidence) (cs : List Claim) :
    review check_a3dfeb309317_8 e cs = .matchesText ↔ applies check_a3dfeb309317_8 e cs :=
  matches_iff check_a3dfeb309317_8 e cs
example : tests check_a3dfeb309317_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第十条（节选）　引导企业加强高价值专利储备，培养知识产权人才，提高企业知识产权管理能力和水平。
政策表述与事项
-/
def check_a3dfeb309317_10 : Rule := ⟨"", [.guide], .none, "企业加强高价值专利储备，培养知识产权人才，提高企业知识产权管理能力和水平"⟩
theorem rule_a3dfeb309317_10 (e : Evidence) (cs : List Claim) :
    review check_a3dfeb309317_10 e cs = .matchesText ↔ applies check_a3dfeb309317_10 e cs :=
  matches_iff check_a3dfeb309317_10 e cs
example : tests check_a3dfeb309317_10 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第十一条（节选）　支持企业、科研机构、高等学校和其他组织主导或者参与国际标准、国家标准、行业标准、地方标准和团体标准的制定和修订，推动科技成果形成相关标准，培育和保护自主品牌、驰名商标、地理标志等。
政策表述与事项
-/
def check_a3dfeb309317_11 : Rule := ⟨"", [.support], .none, "企业、科研机构、高等学校和其他组织主导或者参与国际标准、国家标准、行业标准、地方标准和团体标准的制定和修订，推动科技成果形成相关标准，培育和保护自主品牌、驰名商标、地理标志等"⟩
theorem rule_a3dfeb309317_11 (e : Evidence) (cs : List Claim) :
    review check_a3dfeb309317_11 e cs = .matchesText ↔ applies check_a3dfeb309317_11 e cs :=
  matches_iff check_a3dfeb309317_11 e cs
example : tests check_a3dfeb309317_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第十五条（节选）　鼓励行业协会、学会、商会等社会组织开展产业科创活动，参与相关规划编制、技术标准制定、科技成果转化等活动。
政策表述与事项
-/
def check_a3dfeb309317_15 : Rule := ⟨"", [.encourage], .none, "行业协会、学会、商会等社会组织开展产业科创活动，参与相关规划编制、技术标准制定、科技成果转化等活动"⟩
theorem rule_a3dfeb309317_15 (e : Evidence) (cs : List Claim) :
    review check_a3dfeb309317_15 e cs = .matchesText ↔ applies check_a3dfeb309317_15 e cs :=
  matches_iff check_a3dfeb309317_15 e cs
example : tests check_a3dfeb309317_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第十八条（节选）　鼓励科研机构、高等学校和其他组织与企业建立产业科创人才双向流动机制，为产业科创人才合理流动创造条件和环境。
政策表述与事项
-/
def check_a3dfeb309317_18 : Rule := ⟨"", [.encourage], .none, "科研机构、高等学校和其他组织与企业建立产业科创人才双向流动机制，为产业科创人才合理流动创造条件和环境"⟩
theorem rule_a3dfeb309317_18 (e : Evidence) (cs : List Claim) :
    review check_a3dfeb309317_18 e cs = .matchesText ↔ applies check_a3dfeb309317_18 e cs :=
  matches_iff check_a3dfeb309317_18 e cs
example : tests check_a3dfeb309317_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第十九条（节选）　鼓励科研机构、高等学校和其他组织将科学技术人员承担企业科技研发、成果转化等活动的实绩，作为专业技术考核评价和职称、职务评聘的重要条件。
政策表述与事项
-/
def check_a3dfeb309317_19 : Rule := ⟨"", [.encourage], .none, "科研机构、高等学校和其他组织将科学技术人员承担企业科技研发、成果转化等活动的实绩，作为专业技术考核评价和职称、职务评聘的重要条件"⟩
theorem rule_a3dfeb309317_19 (e : Evidence) (cs : List Claim) :
    review check_a3dfeb309317_19 e cs = .matchesText ↔ applies check_a3dfeb309317_19 e cs :=
  matches_iff check_a3dfeb309317_19 e cs
example : tests check_a3dfeb309317_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第十五条（节选）　支持企业建立职业教育兼职教师资源库，选派人员到职业学校兼职任教；
政策表述与事项
-/
def check_ff80da77009e_15 : Rule := ⟨"", [.support], .none, "企业建立职业教育兼职教师资源库，选派人员到职业学校兼职任教"⟩
theorem rule_ff80da77009e_15 (e : Evidence) (cs : List Claim) :
    review check_ff80da77009e_15 e cs = .matchesText ↔ applies check_ff80da77009e_15 e cs :=
  matches_iff check_ff80da77009e_15 e cs
example : tests check_ff80da77009e_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第十七条（节选）　支持企业、行业组织等社会力量以资本、技术、管理等要素，依法举办或者参与举办股份制、混合所有制职业学校及职业培训机构。
政策表述与事项
-/
def check_ff80da77009e_17 : Rule := ⟨"", [.support], .none, "企业、行业组织等社会力量以资本、技术、管理等要素，依法举办或者参与举办股份制、混合所有制职业学校及职业培训机构"⟩
theorem rule_ff80da77009e_17 (e : Evidence) (cs : List Claim) :
    review check_ff80da77009e_17 e cs = .matchesText ↔ applies check_ff80da77009e_17 e cs :=
  matches_iff check_ff80da77009e_17 e cs
example : tests check_ff80da77009e_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第十八条（节选）　支持职业学校按照生产实际和岗位需求设计课程体系，开发模块化、系统化、数字化的实训课程，提升学生实践能力。
政策表述与事项
-/
def check_ff80da77009e_18 : Rule := ⟨"", [.support], .none, "职业学校按照生产实际和岗位需求设计课程体系，开发模块化、系统化、数字化的实训课程，提升学生实践能力"⟩
theorem rule_ff80da77009e_18 (e : Evidence) (cs : List Claim) :
    review check_ff80da77009e_18 e cs = .matchesText ↔ applies check_ff80da77009e_18 e cs :=
  matches_iff check_ff80da77009e_18 e cs
example : tests check_ff80da77009e_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第二十三条（节选）　支持人民法院探索建立濒临破产企业识别保护制度，对具有发展前景和挽救价值的危困企业，运用重组、预重整等制度帮助企业脱困重生；
政策表述与事项
-/
def check_e58a39aaac9d_23 : Rule := ⟨"", [.support], .none, "人民法院探索建立濒临破产企业识别保护制度，对具有发展前景和挽救价值的危困企业，运用重组、预重整等制度帮助企业脱困重生"⟩
theorem rule_e58a39aaac9d_23 (e : Evidence) (cs : List Claim) :
    review check_e58a39aaac9d_23 e cs = .matchesText ↔ applies check_e58a39aaac9d_23 e cs :=
  matches_iff check_e58a39aaac9d_23 e cs
example : tests check_e58a39aaac9d_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市住宅小区电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a
原文节选
第八条（节选）　鼓励采取财政补贴、延长签约运营期等方式，降低充电服务费。
政策表述与事项
-/
def check_66d0d0cc69d0_8 : Rule := ⟨"", [.encourage], .none, "采取财政补贴、延长签约运营期等方式，降低充电服务费"⟩
theorem rule_66d0d0cc69d0_8 (e : Evidence) (cs : List Claim) :
    review check_66d0d0cc69d0_8 e cs = .matchesText ↔ applies check_66d0d0cc69d0_8 e cs :=
  matches_iff check_66d0d0cc69d0_8 e cs
example : tests check_66d0d0cc69d0_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第三十二条（节选）　鼓励电梯维护保养单位向规模化、专业化发展，提供差别化服务，提升维护保养服务能力。
政策表述与事项
-/
def check_a3a0b2eb69ac_32 : Rule := ⟨"", [.encourage], .none, "电梯维护保养单位向规模化、专业化发展，提供差别化服务，提升维护保养服务能力"⟩
theorem rule_a3a0b2eb69ac_32 (e : Evidence) (cs : List Claim) :
    review check_a3a0b2eb69ac_32 e cs = .matchesText ↔ applies check_a3a0b2eb69ac_32 e cs :=
  matches_iff check_a3a0b2eb69ac_32 e cs
example : tests check_a3a0b2eb69ac_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第二十一条（节选）　鼓励爱国主义教育基地、博物馆、图书馆（城市书房）、科技馆、美术馆、体育场馆等公共场馆为儿童提供有针对性的服务，结合场馆特点与学校共同开展活动。
政策表述与事项
-/
def check_f52c6c48e12c_21 : Rule := ⟨"", [.encourage], .none, "爱国主义教育基地、博物馆、图书馆（城市书房）、科技馆、美术馆、体育场馆等公共场馆为儿童提供有针对性的服务，结合场馆特点与学校共同开展活动"⟩
theorem rule_f52c6c48e12c_21 (e : Evidence) (cs : List Claim) :
    review check_f52c6c48e12c_21 e cs = .matchesText ↔ applies check_f52c6c48e12c_21 e cs :=
  matches_iff check_f52c6c48e12c_21 e cs
example : tests check_f52c6c48e12c_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第三十一条（节选）　鼓励公园管护单位根据公园规模、游客容量等，依法组织民间交流、文化体育等活动，提高公园使用效率。
政策表述与事项
-/
def check_8f2a63b7cb35_31 : Rule := ⟨"", [.encourage], .none, "公园管护单位根据公园规模、游客容量等，依法组织民间交流、文化体育等活动，提高公园使用效率"⟩
theorem rule_8f2a63b7cb35_31 (e : Evidence) (cs : List Claim) :
    review check_8f2a63b7cb35_31 e cs = .matchesText ↔ applies check_8f2a63b7cb35_31 e cs :=
  matches_iff check_8f2a63b7cb35_31 e cs
example : tests check_8f2a63b7cb35_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第二十八条（节选）　支持扬州中国大运河博物馆以多样化的形式，展现大运河的历史、文化、生态和科技面貌。
政策表述与事项
-/
def check_cf5176a3d232_28 : Rule := ⟨"", [.support], .none, "扬州中国大运河博物馆以多样化的形式，展现大运河的历史、文化、生态和科技面貌"⟩
theorem rule_cf5176a3d232_28 (e : Evidence) (cs : List Claim) :
    review check_cf5176a3d232_28 e cs = .matchesText ↔ applies check_cf5176a3d232_28 e cs :=
  matches_iff check_cf5176a3d232_28 e cs
example : tests check_cf5176a3d232_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第三十三条（节选）　鼓励依法利用大运河历史遗留的工业设施，发展文化创意、科技研发等新型产业，推动工业遗产的活化利用。
政策表述与事项
-/
def check_cf5176a3d232_33 : Rule := ⟨"", [.encourage], .none, "依法利用大运河历史遗留的工业设施，发展文化创意、科技研发等新型产业，推动工业遗产的活化利用"⟩
theorem rule_cf5176a3d232_33 (e : Evidence) (cs : List Claim) :
    review check_cf5176a3d232_33 e cs = .matchesText ↔ applies check_cf5176a3d232_33 e cs :=
  matches_iff check_cf5176a3d232_33 e cs
example : tests check_cf5176a3d232_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第三十六条（节选）　鼓励和支持大运河文化研究和艺术创作，发展与大运河文化遗产密切相关的新型文化产业。
政策表述与事项
-/
def check_cf5176a3d232_36 : Rule := ⟨"", [.encourage, .support], .none, "大运河文化研究和艺术创作，发展与大运河文化遗产密切相关的新型文化产业"⟩
theorem rule_cf5176a3d232_36 (e : Evidence) (cs : List Claim) :
    review check_cf5176a3d232_36 e cs = .matchesText ↔ applies check_cf5176a3d232_36 e cs :=
  matches_iff check_cf5176a3d232_36 e cs
example : tests check_cf5176a3d232_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第四条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_4c8ef561e37f_4 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_4c8ef561e37f_4 (e : Evidence) (cs : List Claim) :
    review check_4c8ef561e37f_4 e cs = .matchesText ↔ applies check_4c8ef561e37f_4 e cs :=
  matches_iff check_4c8ef561e37f_4 e cs
example : tests check_4c8ef561e37f_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第十七条（节选）　鼓励和支持养服务老机构按照服务内容和标准，在失能、失智以及有需求的老年人家中设置家庭照护床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供规范化、专业化养老服务。
政策表述与事项
-/
def check_4c8ef561e37f_17 : Rule := ⟨"", [.encourage, .support], .none, "养服务老机构按照服务内容和标准，在失能、失智以及有需求的老年人家中设置家庭照护床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供规范化、专业化养老服务"⟩
theorem rule_4c8ef561e37f_17 (e : Evidence) (cs : List Claim) :
    review check_4c8ef561e37f_17 e cs = .matchesText ↔ applies check_4c8ef561e37f_17 e cs :=
  matches_iff check_4c8ef561e37f_17 e cs
example : tests check_4c8ef561e37f_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第八条（节选）　鼓励和支持扬尘污染防治的科学研究和技术开发，推广应用扬尘污染防治的新技术、新装备和易回收、易拆解、易降解、少污染的新材料。
政策表述与事项
-/
def check_6a78c034ec17_8 : Rule := ⟨"", [.encourage, .support], .none, "扬尘污染防治的科学研究和技术开发，推广应用扬尘污染防治的新技术、新装备和易回收、易拆解、易降解、少污染的新材料"⟩
theorem rule_6a78c034ec17_8 (e : Evidence) (cs : List Claim) :
    review check_6a78c034ec17_8 e cs = .matchesText ↔ applies check_6a78c034ec17_8 e cs :=
  matches_iff check_6a78c034ec17_8 e cs
example : tests check_6a78c034ec17_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第九条（节选）　鼓励、支持有关行业协会和企业制定、实施扬尘污染防治规范，加强自律管理。
政策表述与事项
-/
def check_6a78c034ec17_9 : Rule := ⟨"", [.encourage, .support], .none, "有关行业协会和企业制定、实施扬尘污染防治规范，加强自律管理"⟩
theorem rule_6a78c034ec17_9 (e : Evidence) (cs : List Claim) :
    review check_6a78c034ec17_9 e cs = .matchesText ↔ applies check_6a78c034ec17_9 e cs :=
  matches_iff check_6a78c034ec17_9 e cs
example : tests check_6a78c034ec17_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第三十四条（节选）　鼓励居民会议、村民会议制定居民公约、村规民约，对文明行为相关内容进行约定。
政策表述与事项
-/
def check_8833c3937c2f_34 : Rule := ⟨"", [.encourage], .none, "居民会议、村民会议制定居民公约、村规民约，对文明行为相关内容进行约定"⟩
theorem rule_8833c3937c2f_34 (e : Evidence) (cs : List Claim) :
    review check_8833c3937c2f_34 e cs = .matchesText ↔ applies check_8833c3937c2f_34 e cs :=
  matches_iff check_8833c3937c2f_34 e cs
example : tests check_8833c3937c2f_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第十七条（节选）　鼓励和支持各类餐饮业态融合发展，丰富扬州美食内涵。
政策表述与事项
-/
def check_b96a6069c042_17 : Rule := ⟨"", [.encourage, .support], .none, "各类餐饮业态融合发展，丰富扬州美食内涵"⟩
theorem rule_b96a6069c042_17 (e : Evidence) (cs : List Claim) :
    review check_b96a6069c042_17 e cs = .matchesText ↔ applies check_b96a6069c042_17 e cs :=
  matches_iff check_b96a6069c042_17 e cs
example : tests check_b96a6069c042_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第十九条（节选）　鼓励和支持发展工业旅游，突出扬州工业历史文化底蕴、特色工艺流程展示，满足旅游者对工业产品生产源头的体验消费需求，开发工业旅游特色项目和产品。
政策表述与事项
-/
def check_b96a6069c042_19 : Rule := ⟨"", [.encourage, .support], .none, "发展工业旅游，突出扬州工业历史文化底蕴、特色工艺流程展示，满足旅游者对工业产品生产源头的体验消费需求，开发工业旅游特色项目和产品"⟩
theorem rule_b96a6069c042_19 (e : Evidence) (cs : List Claim) :
    review check_b96a6069c042_19 e cs = .matchesText ↔ applies check_b96a6069c042_19 e cs :=
  matches_iff check_b96a6069c042_19 e cs
example : tests check_b96a6069c042_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第二十条（节选）　鼓励和支持利用周恩来少年读书处、抗日战争最后一役纪念馆、郭村保卫战纪念馆等革命遗址和纪念设施发展红色旅游，弘扬社会主义核心价值观。
政策表述与事项
-/
def check_b96a6069c042_20 : Rule := ⟨"", [.encourage, .support], .none, "利用周恩来少年读书处、抗日战争最后一役纪念馆、郭村保卫战纪念馆等革命遗址和纪念设施发展红色旅游，弘扬社会主义核心价值观"⟩
theorem rule_b96a6069c042_20 (e : Evidence) (cs : List Claim) :
    review check_b96a6069c042_20 e cs = .matchesText ↔ applies check_b96a6069c042_20 e cs :=
  matches_iff check_b96a6069c042_20 e cs
example : tests check_b96a6069c042_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第二十一条（节选）　鼓励和支持建设参与式、互动式、体验式大型综合性娱乐旅游项目，开发相关旅游产品。
政策表述与事项
-/
def check_b96a6069c042_21 : Rule := ⟨"", [.encourage, .support], .none, "建设参与式、互动式、体验式大型综合性娱乐旅游项目，开发相关旅游产品"⟩
theorem rule_b96a6069c042_21 (e : Evidence) (cs : List Claim) :
    review check_b96a6069c042_21 e cs = .matchesText ↔ applies check_b96a6069c042_21 e cs :=
  matches_iff check_b96a6069c042_21 e cs
example : tests check_b96a6069c042_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第二十三条（节选）　鼓励和支持发展夜间旅游经济，合理利用城市夜间景观、商业设施、剧院书场、特色餐饮等优势要素，规划建设夜间旅游消费集聚区。
政策表述与事项
-/
def check_b96a6069c042_23 : Rule := ⟨"", [.encourage, .support], .none, "发展夜间旅游经济，合理利用城市夜间景观、商业设施、剧院书场、特色餐饮等优势要素，规划建设夜间旅游消费集聚区"⟩
theorem rule_b96a6069c042_23 (e : Evidence) (cs : List Claim) :
    review check_b96a6069c042_23 e cs = .matchesText ↔ applies check_b96a6069c042_23 e cs :=
  matches_iff check_b96a6069c042_23 e cs
example : tests check_b96a6069c042_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第三十四条（节选）　鼓励旅游经营者建立和利用电子商务平台，实现宣传、查询、预订、支付、评价等在线服务功能。
政策表述与事项
-/
def check_b96a6069c042_34 : Rule := ⟨"", [.encourage], .none, "旅游经营者建立和利用电子商务平台，实现宣传、查询、预订、支付、评价等在线服务功能"⟩
theorem rule_b96a6069c042_34 (e : Evidence) (cs : List Claim) :
    review check_b96a6069c042_34 e cs = .matchesText ↔ applies check_b96a6069c042_34 e cs :=
  matches_iff check_b96a6069c042_34 e cs
example : tests check_b96a6069c042_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第四十一条（节选）　鼓励和支持旅游行业协会依法为会员提供协调性、技术性和专业性较强的服务，加强会员间信息共享和交流发展。
政策表述与事项
-/
def check_b96a6069c042_41 : Rule := ⟨"", [.encourage, .support], .none, "旅游行业协会依法为会员提供协调性、技术性和专业性较强的服务，加强会员间信息共享和交流发展"⟩
theorem rule_b96a6069c042_41 (e : Evidence) (cs : List Claim) :
    review check_b96a6069c042_41 e cs = .matchesText ↔ applies check_b96a6069c042_41 e cs :=
  matches_iff check_b96a6069c042_41 e cs
example : tests check_b96a6069c042_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第九条（节选）　鼓励采用瓦砾渗井、青砖明沟、庭院池塘等古法蓄排设施，提升古城的排水安全韧性。
政策表述与事项
-/
def check_1085ac98ba93_9 : Rule := ⟨"", [.encourage], .none, "采用瓦砾渗井、青砖明沟、庭院池塘等古法蓄排设施，提升古城的排水安全韧性"⟩
theorem rule_1085ac98ba93_9 (e : Evidence) (cs : List Claim) :
    review check_1085ac98ba93_9 e cs = .matchesText ↔ applies check_1085ac98ba93_9 e cs :=
  matches_iff check_1085ac98ba93_9 e cs
example : tests check_1085ac98ba93_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第二十条（节选）　鼓励市民使用可循环利用的产品，促进闲置物品再利用，减少生活垃圾产生。
政策表述与事项
-/
def check_de53272b50a8_20 : Rule := ⟨"", [.encourage], .none, "市民使用可循环利用的产品，促进闲置物品再利用，减少生活垃圾产生"⟩
theorem rule_de53272b50a8_20 (e : Evidence) (cs : List Claim) :
    review check_de53272b50a8_20 e cs = .matchesText ↔ applies check_de53272b50a8_20 e cs :=
  matches_iff check_de53272b50a8_20 e cs
example : tests check_de53272b50a8_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第四十条（节选）　鼓励和支持生活垃圾分类管理的科技创新，推动源头减量、分类投放、无害化处置以及再生资源利用等方面新技术、新工艺、新材料的引进、研发与应用。
政策表述与事项
-/
def check_de53272b50a8_40 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾分类管理的科技创新，推动源头减量、分类投放、无害化处置以及再生资源利用等方面新技术、新工艺、新材料的引进、研发与应用"⟩
theorem rule_de53272b50a8_40 (e : Evidence) (cs : List Claim) :
    review check_de53272b50a8_40 e cs = .matchesText ↔ applies check_de53272b50a8_40 e cs :=
  matches_iff check_de53272b50a8_40 e cs
example : tests check_de53272b50a8_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第六条（节选）　支持老年人组织、慈善组织、志愿服务组织等社会组织以及社会工作服务机构，在老年人优待工作中发挥积极作用。
政策表述与事项
-/
def check_cf29c02bb1a5_6 : Rule := ⟨"", [.support], .none, "老年人组织、慈善组织、志愿服务组织等社会组织以及社会工作服务机构，在老年人优待工作中发挥积极作用"⟩
theorem rule_cf29c02bb1a5_6 (e : Evidence) (cs : List Claim) :
    review check_cf29c02bb1a5_6 e cs = .matchesText ↔ applies check_cf29c02bb1a5_6 e cs :=
  matches_iff check_cf29c02bb1a5_6 e cs
example : tests check_cf29c02bb1a5_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第三十六条（节选）　鼓励律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务机构，为经济困难的老年人提供免费或者优惠服务。
政策表述与事项
-/
def check_cf29c02bb1a5_36 : Rule := ⟨"", [.encourage], .none, "律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务机构，为经济困难的老年人提供免费或者优惠服务"⟩
theorem rule_cf29c02bb1a5_36 (e : Evidence) (cs : List Claim) :
    review check_cf29c02bb1a5_36 e cs = .matchesText ↔ applies check_cf29c02bb1a5_36 e cs :=
  matches_iff check_cf29c02bb1a5_36 e cs
example : tests check_cf29c02bb1a5_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第十三条（节选）　鼓励和支持以本市先进制造业集群和新兴产业链为引领，以市场需求和产业发展为导向，培育和引进高技能人才，增强技能潜力和匹配度。
政策表述与事项
-/
def check_e68fea1272ce_13 : Rule := ⟨"", [.encourage, .support], .none, "以本市先进制造业集群和新兴产业链为引领，以市场需求和产业发展为导向，培育和引进高技能人才，增强技能潜力和匹配度"⟩
theorem rule_e68fea1272ce_13 (e : Evidence) (cs : List Claim) :
    review check_e68fea1272ce_13 e cs = .matchesText ↔ applies check_e68fea1272ce_13 e cs :=
  matches_iff check_e68fea1272ce_13 e cs
example : tests check_e68fea1272ce_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第十六条（节选）　支持企业对技艺高超、业绩突出的一线职工，直接认定高级工以上职业技能等级；
政策表述与事项
-/
def check_e68fea1272ce_16 : Rule := ⟨"", [.support], .none, "企业对技艺高超、业绩突出的一线职工，直接认定高级工以上职业技能等级"⟩
theorem rule_e68fea1272ce_16 (e : Evidence) (cs : List Claim) :
    review check_e68fea1272ce_16 e cs = .matchesText ↔ applies check_e68fea1272ce_16 e cs :=
  matches_iff check_e68fea1272ce_16 e cs
example : tests check_e68fea1272ce_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第十八条（节选）　鼓励和支持企业对引进的高级工、技师、高级技师和特级技师、首席技师，比照大专生、本科生、硕士研究生和博士研究生执行同等引才补助津贴政策；
政策表述与事项
-/
def check_e68fea1272ce_18 : Rule := ⟨"", [.encourage, .support], .none, "企业对引进的高级工、技师、高级技师和特级技师、首席技师，比照大专生、本科生、硕士研究生和博士研究生执行同等引才补助津贴政策"⟩
theorem rule_e68fea1272ce_18 (e : Evidence) (cs : List Claim) :
    review check_e68fea1272ce_18 e cs = .matchesText ↔ applies check_e68fea1272ce_18 e cs :=
  matches_iff check_e68fea1272ce_18 e cs
example : tests check_e68fea1272ce_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
