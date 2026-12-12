import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第八条（节选）　鼓励和支持示范区内的企业制定创新发展战略，提升创新能力和市场竞争力，形成一批具有全球影响力的创新型企业和国际知名品牌。
政策表述与事项
-/
def check_735b9808b856_8 : Rule := ⟨"", [.encourage, .support], .none, "示范区内的企业制定创新发展战略，提升创新能力和市场竞争力，形成一批具有全球影响力的创新型企业和国际知名品牌"⟩
theorem rule_735b9808b856_8 (e : Evidence) (cs : List Claim) :
    review check_735b9808b856_8 e cs = .matchesText ↔ applies check_735b9808b856_8 e cs :=
  matches_iff check_735b9808b856_8 e cs
example : tests check_735b9808b856_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第十五条（节选）　鼓励企业、高等院校、科研院所以及其他组织和个人，在示范区设立大学科技园、创业园、创业服务中心等各类创业孵化服务机构以及科技中介机构，利用社会资源，提升创新创业服务能力。
政策表述与事项
-/
def check_735b9808b856_15 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研院所以及其他组织和个人，在示范区设立大学科技园、创业园、创业服务中心等各类创业孵化服务机构以及科技中介机构，利用社会资源，提升创新创业服务能力"⟩
theorem rule_735b9808b856_15 (e : Evidence) (cs : List Claim) :
    review check_735b9808b856_15 e cs = .matchesText ↔ applies check_735b9808b856_15 e cs :=
  matches_iff check_735b9808b856_15 e cs
example : tests check_735b9808b856_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第四十条（节选）　鼓励协会等社会组织在示范区开展人才信用评价和管理，建立人才信用记录，推广使用人才信用报告等信用产品。
政策表述与事项
-/
def check_735b9808b856_40 : Rule := ⟨"", [.encourage], .none, "协会等社会组织在示范区开展人才信用评价和管理，建立人才信用记录，推广使用人才信用报告等信用产品"⟩
theorem rule_735b9808b856_40 (e : Evidence) (cs : List Claim) :
    review check_735b9808b856_40 e cs = .matchesText ↔ applies check_735b9808b856_40 e cs :=
  matches_iff check_735b9808b856_40 e cs
example : tests check_735b9808b856_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第二十三条（节选）　鼓励保护对象的所有人、管理人、使用人以及其他保护责任人开展北京中轴线的遗产价值发掘、阐释和传播活动，运用传统与现代展示手段，采取多种方式向公众提供北京中轴线的历史文化信息。
政策表述与事项
-/
def check_b7cac74d8305_23 : Rule := ⟨"", [.encourage], .none, "保护对象的所有人、管理人、使用人以及其他保护责任人开展北京中轴线的遗产价值发掘、阐释和传播活动，运用传统与现代展示手段，采取多种方式向公众提供北京中轴线的历史文化信息"⟩
theorem rule_b7cac74d8305_23 (e : Evidence) (cs : List Claim) :
    review check_b7cac74d8305_23 e cs = .matchesText ↔ applies check_b7cac74d8305_23 e cs :=
  matches_iff check_b7cac74d8305_23 e cs
example : tests check_b7cac74d8305_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第二十六条（节选）　鼓励、支持单位和个人设立博物馆等公共文化设施，开发和举办文化体验活动，通过研究阐释、宣传展示、捐助资金、提供场所和服务等方式，参与北京中轴线的保护、利用。
政策表述与事项
-/
def check_b7cac74d8305_26 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人设立博物馆等公共文化设施，开发和举办文化体验活动，通过研究阐释、宣传展示、捐助资金、提供场所和服务等方式，参与北京中轴线的保护、利用"⟩
theorem rule_b7cac74d8305_26 (e : Evidence) (cs : List Claim) :
    review check_b7cac74d8305_26 e cs = .matchesText ↔ applies check_b7cac74d8305_26 e cs :=
  matches_iff check_b7cac74d8305_26 e cs
example : tests check_b7cac74d8305_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第十条（节选）　鼓励单位和个人以捐赠、资助、志愿服务等方式，参与保护利用、名录认定、宣传教育、规划编制等北京历史文化名城保护工作。
政策表述与事项
-/
def check_dfbd274d6aa0_10 : Rule := ⟨"", [.encourage], .none, "单位和个人以捐赠、资助、志愿服务等方式，参与保护利用、名录认定、宣传教育、规划编制等北京历史文化名城保护工作"⟩
theorem rule_dfbd274d6aa0_10 (e : Evidence) (cs : List Claim) :
    review check_dfbd274d6aa0_10 e cs = .matchesText ↔ applies check_dfbd274d6aa0_10 e cs :=
  matches_iff check_dfbd274d6aa0_10 e cs
example : tests check_dfbd274d6aa0_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第六十三条（节选）　鼓励结合重大历史事件等，依托革命史迹组织开展纪念活动，注重发掘整理、宣传展陈史料和英烈史迹，弘扬爱国主义和革命传统精神。
政策表述与事项
-/
def check_dfbd274d6aa0_63 : Rule := ⟨"", [.encourage], .none, "结合重大历史事件等，依托革命史迹组织开展纪念活动，注重发掘整理、宣传展陈史料和英烈史迹，弘扬爱国主义和革命传统精神"⟩
theorem rule_dfbd274d6aa0_63 (e : Evidence) (cs : List Claim) :
    review check_dfbd274d6aa0_63 e cs = .matchesText ↔ applies check_dfbd274d6aa0_63 e cs :=
  matches_iff check_dfbd274d6aa0_63 e cs
example : tests check_dfbd274d6aa0_63 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第六十五条（节选）　鼓励历史建筑结合自身特点和周边区域的功能定位，引入图书馆、博物馆、美术馆、实体书店、非遗展示中心等文化和服务功能；
政策表述与事项
-/
def check_dfbd274d6aa0_65 : Rule := ⟨"", [.encourage], .none, "历史建筑结合自身特点和周边区域的功能定位，引入图书馆、博物馆、美术馆、实体书店、非遗展示中心等文化和服务功能"⟩
theorem rule_dfbd274d6aa0_65 (e : Evidence) (cs : List Claim) :
    review check_dfbd274d6aa0_65 e cs = .matchesText ↔ applies check_dfbd274d6aa0_65 e cs :=
  matches_iff check_dfbd274d6aa0_65 e cs
example : tests check_dfbd274d6aa0_65 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第五条（节选）　本市支持依法组建且机构住所地在本市的仲裁机构（以下简称在京仲裁机构）自主发展，发挥各自资源优势，提供特色化、高质量仲裁服务。
政策表述与事项
-/
def check_fa5052356a3c_5 : Rule := ⟨"本市", [.support], .none, "依法组建且机构住所地在本市的仲裁机构（以下简称在京仲裁机构）自主发展，发挥各自资源优势，提供特色化、高质量仲裁服务"⟩
theorem rule_fa5052356a3c_5 (e : Evidence) (cs : List Claim) :
    review check_fa5052356a3c_5 e cs = .matchesText ↔ applies check_fa5052356a3c_5 e cs :=
  matches_iff check_fa5052356a3c_5 e cs
example : tests check_fa5052356a3c_5 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第六条（节选）　鼓励境内外知名仲裁机构、商事调解组织等争议解决机构，律师事务所、公证处、司法鉴定机构、法律查明机构等法律服务机构，以及行业协会、商会、国际组织等入驻实体平台。
政策表述与事项
-/
def check_fa5052356a3c_6 : Rule := ⟨"", [.encourage], .none, "境内外知名仲裁机构、商事调解组织等争议解决机构，律师事务所、公证处、司法鉴定机构、法律查明机构等法律服务机构，以及行业协会、商会、国际组织等入驻实体平台"⟩
theorem rule_fa5052356a3c_6 (e : Evidence) (cs : List Claim) :
    review check_fa5052356a3c_6 e cs = .matchesText ↔ applies check_fa5052356a3c_6 e cs :=
  matches_iff check_fa5052356a3c_6 e cs
example : tests check_fa5052356a3c_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第七条（节选）　本市支持在京仲裁机构之间加强交往协作、信息共享，探索建立互相推荐境外仲裁员、共享庭审场地、共同培养人才等机制。
政策表述与事项
-/
def check_fa5052356a3c_7 : Rule := ⟨"本市", [.support], .none, "在京仲裁机构之间加强交往协作、信息共享，探索建立互相推荐境外仲裁员、共享庭审场地、共同培养人才等机制"⟩
theorem rule_fa5052356a3c_7 (e : Evidence) (cs : List Claim) :
    review check_fa5052356a3c_7 e cs = .matchesText ↔ applies check_fa5052356a3c_7 e cs :=
  matches_iff check_fa5052356a3c_7 e cs
example : tests check_fa5052356a3c_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第九条（节选）　本市支持在京仲裁机构聘用境外专业人士担任机构管理人员、仲裁员、仲裁秘书，提高仲裁机构和从业人员的国际化水平。
政策表述与事项
-/
def check_fa5052356a3c_9 : Rule := ⟨"本市", [.support], .none, "在京仲裁机构聘用境外专业人士担任机构管理人员、仲裁员、仲裁秘书，提高仲裁机构和从业人员的国际化水平"⟩
theorem rule_fa5052356a3c_9 (e : Evidence) (cs : List Claim) :
    review check_fa5052356a3c_9 e cs = .matchesText ↔ applies check_fa5052356a3c_9 e cs :=
  matches_iff check_fa5052356a3c_9 e cs
example : tests check_fa5052356a3c_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第十五条（节选）　本市支持境外知名仲裁机构及争议解决机构在京设立仲裁业务机构（以下简称境外仲裁业务机构），开展相关涉外仲裁业务。
政策表述与事项
-/
def check_fa5052356a3c_15 : Rule := ⟨"本市", [.support], .none, "境外知名仲裁机构及争议解决机构在京设立仲裁业务机构（以下简称境外仲裁业务机构），开展相关涉外仲裁业务"⟩
theorem rule_fa5052356a3c_15 (e : Evidence) (cs : List Claim) :
    review check_fa5052356a3c_15 e cs = .matchesText ↔ applies check_fa5052356a3c_15 e cs :=
  matches_iff check_fa5052356a3c_15 e cs
example : tests check_fa5052356a3c_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第十六条（节选）　本市支持在京仲裁机构在境外设立仲裁业务机构，拓展国际仲裁业务，提高涉外法律服务能力。
政策表述与事项
-/
def check_fa5052356a3c_16 : Rule := ⟨"本市", [.support], .none, "在京仲裁机构在境外设立仲裁业务机构，拓展国际仲裁业务，提高涉外法律服务能力"⟩
theorem rule_fa5052356a3c_16 (e : Evidence) (cs : List Claim) :
    review check_fa5052356a3c_16 e cs = .matchesText ↔ applies check_fa5052356a3c_16 e cs :=
  matches_iff check_fa5052356a3c_16 e cs
example : tests check_fa5052356a3c_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第三十条（节选）　本市支持有条件的仲裁机构开展商事调解，探索制定商事调解规则，建设商事调解专业队伍。
政策表述与资格
-/
def check_fa5052356a3c_30 : Rule := ⟨"本市", [.support], .qualification "有条件的", "仲裁机构开展商事调解，探索制定商事调解规则，建设商事调解专业队伍"⟩
theorem rule_fa5052356a3c_30 (e : Evidence) (cs : List Claim) :
    review check_fa5052356a3c_30 e cs = .matchesText ↔ applies check_fa5052356a3c_30 e cs :=
  matches_iff check_fa5052356a3c_30 e cs
example : tests check_fa5052356a3c_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第三十三条（节选）　本市支持在京仲裁机构探索运用仲裁等争端解决机制和国际实践，为防范化解我国企业国外投资争议提供相关服务。
政策表述与事项
-/
def check_fa5052356a3c_33 : Rule := ⟨"本市", [.support], .none, "在京仲裁机构探索运用仲裁等争端解决机制和国际实践，为防范化解我国企业国外投资争议提供相关服务"⟩
theorem rule_fa5052356a3c_33 (e : Evidence) (cs : List Claim) :
    review check_fa5052356a3c_33 e cs = .matchesText ↔ applies check_fa5052356a3c_33 e cs :=
  matches_iff check_fa5052356a3c_33 e cs
example : tests check_fa5052356a3c_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第五十三条（节选）　支持商业银行设立科技金融专营组织机构，建立风险控制和激励考核体系；
政策表述与事项
-/
def check_a06ed38236a5_53 : Rule := ⟨"", [.support], .none, "商业银行设立科技金融专营组织机构，建立风险控制和激励考核体系"⟩
theorem rule_a06ed38236a5_53 (e : Evidence) (cs : List Claim) :
    review check_a06ed38236a5_53 e cs = .matchesText ↔ applies check_a06ed38236a5_53 e cs :=
  matches_iff check_a06ed38236a5_53 e cs
example : tests check_a06ed38236a5_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第六十七条（节选）　支持中关村论坛发挥全球科技创新交流合作国家级平台作用，共议前沿科技和未来产业发展趋势，共商创新规则和科技治理，共享创新思想和发展理念，开展国际科技交流和成果展示、发布、交易活动。
政策表述与事项
-/
def check_a06ed38236a5_67 : Rule := ⟨"", [.support], .none, "中关村论坛发挥全球科技创新交流合作国家级平台作用，共议前沿科技和未来产业发展趋势，共商创新规则和科技治理，共享创新思想和发展理念，开展国际科技交流和成果展示、发布、交易活动"⟩
theorem rule_a06ed38236a5_67 (e : Evidence) (cs : List Claim) :
    review check_a06ed38236a5_67 e cs = .matchesText ↔ applies check_a06ed38236a5_67 e cs :=
  matches_iff check_a06ed38236a5_67 e cs
example : tests check_a06ed38236a5_67 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第七条（节选）　本市支持城市副中心全面深化改革，赋予城市副中心更大的改革开放和创新发展自主权，推动重大改革事项和管理创新举措优先在城市副中心实施，培育创新生态。
政策表述与事项
-/
def check_a6bfe7439702_7 : Rule := ⟨"本市", [.support], .none, "城市副中心全面深化改革，赋予城市副中心更大的改革开放和创新发展自主权，推动重大改革事项和管理创新举措优先在城市副中心实施，培育创新生态"⟩
theorem rule_a6bfe7439702_7 (e : Evidence) (cs : List Claim) :
    review check_a6bfe7439702_7 e cs = .matchesText ↔ applies check_a6bfe7439702_7 e cs :=
  matches_iff check_a6bfe7439702_7 e cs
example : tests check_a6bfe7439702_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第十六条（节选）　本市支持城市副中心创新规划管理，探索优化建筑高度管控、滨水岸线贯通、绿地设置、首层架空等措施。
政策表述与事项
-/
def check_a6bfe7439702_16 : Rule := ⟨"本市", [.support], .none, "城市副中心创新规划管理，探索优化建筑高度管控、滨水岸线贯通、绿地设置、首层架空等措施"⟩
theorem rule_a6bfe7439702_16 (e : Evidence) (cs : List Claim) :
    review check_a6bfe7439702_16 e cs = .matchesText ↔ applies check_a6bfe7439702_16 e cs :=
  matches_iff check_a6bfe7439702_16 e cs
example : tests check_a6bfe7439702_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第三十三条（节选）　本市支持城市副中心创新人才引进、培养、激励政策，完善综合服务保障体系，培养吸引高层次、高技能、紧缺急需专业性人才；
政策表述与事项
-/
def check_a6bfe7439702_33 : Rule := ⟨"本市", [.support], .none, "城市副中心创新人才引进、培养、激励政策，完善综合服务保障体系，培养吸引高层次、高技能、紧缺急需专业性人才"⟩
theorem rule_a6bfe7439702_33 (e : Evidence) (cs : List Claim) :
    review check_a6bfe7439702_33 e cs = .matchesText ↔ applies check_a6bfe7439702_33 e cs :=
  matches_iff check_a6bfe7439702_33 e cs
example : tests check_a6bfe7439702_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第三十四条（节选）　本市支持城市副中心在优化营商环境中发挥示范引领作用，建立公平开放透明的市场规则。
政策表述与事项
-/
def check_a6bfe7439702_34 : Rule := ⟨"本市", [.support], .none, "城市副中心在优化营商环境中发挥示范引领作用，建立公平开放透明的市场规则"⟩
theorem rule_a6bfe7439702_34 (e : Evidence) (cs : List Claim) :
    review check_a6bfe7439702_34 e cs = .matchesText ↔ applies check_a6bfe7439702_34 e cs :=
  matches_iff check_a6bfe7439702_34 e cs
example : tests check_a6bfe7439702_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第二十三条（节选）　本市鼓励企业、科研院所、高等院校制定专利战略，加强科学技术的研究开发和专利创造、运用、保护、管理工作；
政策表述与事项
-/
def check_a8bf81800eda_23 : Rule := ⟨"本市", [.encourage], .none, "企业、科研院所、高等院校制定专利战略，加强科学技术的研究开发和专利创造、运用、保护、管理工作"⟩
theorem rule_a8bf81800eda_23 (e : Evidence) (cs : List Claim) :
    review check_a8bf81800eda_23 e cs = .matchesText ↔ applies check_a8bf81800eda_23 e cs :=
  matches_iff check_a8bf81800eda_23 e cs
example : tests check_a8bf81800eda_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第二十五条（节选）　本市鼓励高等院校和科研院所依法申请专利，实施专利；
政策表述与事项
-/
def check_a8bf81800eda_25 : Rule := ⟨"本市", [.encourage], .none, "高等院校和科研院所依法申请专利，实施专利"⟩
theorem rule_a8bf81800eda_25 (e : Evidence) (cs : List Claim) :
    review check_a8bf81800eda_25 e cs = .matchesText ↔ applies check_a8bf81800eda_25 e cs :=
  matches_iff check_a8bf81800eda_25 e cs
example : tests check_a8bf81800eda_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第四十六条（节选）　本市支持科研机构、高等学校、医疗机构和企业运用现代科学技术和传统中医药研究方法，开展中医药理论和技术方法等方面的科学研究。
政策表述与事项
-/
def check_45fd5cbb52ca_46 : Rule := ⟨"本市", [.support], .none, "科研机构、高等学校、医疗机构和企业运用现代科学技术和传统中医药研究方法，开展中医药理论和技术方法等方面的科学研究"⟩
theorem rule_45fd5cbb52ca_46 (e : Evidence) (cs : List Claim) :
    review check_45fd5cbb52ca_46 e cs = .matchesText ↔ applies check_45fd5cbb52ca_46 e cs :=
  matches_iff check_45fd5cbb52ca_46 e cs
example : tests check_45fd5cbb52ca_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第二十八条（节选）　支持农业产业化龙头企业、农民专业合作社、家庭农场等新型农业经营主体完善与农户的利益联结机制，带动农户开展农业生产和农产品加工、流通、销售等活动，发展适度规模经营，促进农民增收致富。
政策表述与事项
-/
def check_9233738b5baf_28 : Rule := ⟨"", [.support], .none, "农业产业化龙头企业、农民专业合作社、家庭农场等新型农业经营主体完善与农户的利益联结机制，带动农户开展农业生产和农产品加工、流通、销售等活动，发展适度规模经营，促进农民增收致富"⟩
theorem rule_9233738b5baf_28 (e : Evidence) (cs : List Claim) :
    review check_9233738b5baf_28 e cs = .matchesText ↔ applies check_9233738b5baf_28 e cs :=
  matches_iff check_9233738b5baf_28 e cs
example : tests check_9233738b5baf_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第十八条（节选）　本市鼓励金融机构在风险可控的前提下，为中小企业提供信用贷款，开展无还本续贷、循环贷等业务，提高对中小企业的信贷规模和比重。
政策表述与事项
-/
def check_00d0640f5c72_18 : Rule := ⟨"本市", [.encourage], .none, "金融机构在风险可控的前提下，为中小企业提供信用贷款，开展无还本续贷、循环贷等业务，提高对中小企业的信贷规模和比重"⟩
theorem rule_00d0640f5c72_18 (e : Evidence) (cs : List Claim) :
    review check_00d0640f5c72_18 e cs = .matchesText ↔ applies check_00d0640f5c72_18 e cs :=
  matches_iff check_00d0640f5c72_18 e cs
example : tests check_00d0640f5c72_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第二十二条（节选）　本市鼓励金融机构定期发布环境信息披露报告，将投融资相关业务的环境信息向社会公布。
政策表述与事项
-/
def check_00d0640f5c72_22 : Rule := ⟨"本市", [.encourage], .none, "金融机构定期发布环境信息披露报告，将投融资相关业务的环境信息向社会公布"⟩
theorem rule_00d0640f5c72_22 (e : Evidence) (cs : List Claim) :
    review check_00d0640f5c72_22 e cs = .matchesText ↔ applies check_00d0640f5c72_22 e cs :=
  matches_iff check_00d0640f5c72_22 e cs
example : tests check_00d0640f5c72_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第二十九条（节选）　本市鼓励和支持行业协会商会依法自主发展会员，代表会员反映诉求，服务会员发展；
政策表述与事项
-/
def check_00d0640f5c72_29 : Rule := ⟨"本市", [.encourage, .support], .none, "行业协会商会依法自主发展会员，代表会员反映诉求，服务会员发展"⟩
theorem rule_00d0640f5c72_29 (e : Evidence) (cs : List Claim) :
    review check_00d0640f5c72_29 e cs = .matchesText ↔ applies check_00d0640f5c72_29 e cs :=
  matches_iff check_00d0640f5c72_29 e cs
example : tests check_00d0640f5c72_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第五十一条（节选）　鼓励企业提前申报通关，提前办理单证审核，对于提前申报通关存在差错的，按照有关容错机制处理。
政策表述与事项
-/
def check_00d0640f5c72_51 : Rule := ⟨"", [.encourage], .none, "企业提前申报通关，提前办理单证审核，对于提前申报通关存在差错的，按照有关容错机制处理"⟩
theorem rule_00d0640f5c72_51 (e : Evidence) (cs : List Claim) :
    review check_00d0640f5c72_51 e cs = .matchesText ↔ applies check_00d0640f5c72_51 e cs :=
  matches_iff check_00d0640f5c72_51 e cs
example : tests check_00d0640f5c72_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第七十九条（节选）　本市支持人民法院完善网上诉讼服务平台功能，推进全流程网上办案。
政策表述与事项
-/
def check_00d0640f5c72_79 : Rule := ⟨"本市", [.support], .none, "人民法院完善网上诉讼服务平台功能，推进全流程网上办案"⟩
theorem rule_00d0640f5c72_79 (e : Evidence) (cs : List Claim) :
    review check_00d0640f5c72_79 e cs = .matchesText ↔ applies check_00d0640f5c72_79 e cs :=
  matches_iff check_00d0640f5c72_79 e cs
example : tests check_00d0640f5c72_79 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第四条（节选）　本市鼓励保障性租赁住房建设，扩大保障性租赁住房供给。
政策表述与事项
-/
def check_22d355d9b812_4 : Rule := ⟨"本市", [.encourage], .none, "保障性租赁住房建设，扩大保障性租赁住房供给"⟩
theorem rule_22d355d9b812_4 (e : Evidence) (cs : List Claim) :
    review check_22d355d9b812_4 e cs = .matchesText ↔ applies check_22d355d9b812_4 e cs :=
  matches_iff check_22d355d9b812_4 e cs
example : tests check_22d355d9b812_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第十七条（节选）　鼓励各类金融机构加大中小企业融资供给，创新普惠金融产品，提高中小企业融资规模和比例。
政策表述与事项
-/
def check_6c2c6488da41_17 : Rule := ⟨"", [.encourage], .none, "各类金融机构加大中小企业融资供给，创新普惠金融产品，提高中小企业融资规模和比例"⟩
theorem rule_6c2c6488da41_17 (e : Evidence) (cs : List Claim) :
    review check_6c2c6488da41_17 e cs = .matchesText ↔ applies check_6c2c6488da41_17 e cs :=
  matches_iff check_6c2c6488da41_17 e cs
example : tests check_6c2c6488da41_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第二十一条（节选）　支持保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品；
政策表述与事项
-/
def check_6c2c6488da41_21 : Rule := ⟨"", [.support], .none, "保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品"⟩
theorem rule_6c2c6488da41_21 (e : Evidence) (cs : List Claim) :
    review check_6c2c6488da41_21 e cs = .matchesText ↔ applies check_6c2c6488da41_21 e cs :=
  matches_iff check_6c2c6488da41_21 e cs
example : tests check_6c2c6488da41_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第二十七条（节选）　支持大中小企业融通发展，培育、推广融通发展特色载体。
政策表述与事项
-/
def check_6c2c6488da41_27 : Rule := ⟨"", [.support], .none, "大中小企业融通发展，培育、推广融通发展特色载体"⟩
theorem rule_6c2c6488da41_27 (e : Evidence) (cs : List Claim) :
    review check_6c2c6488da41_27 e cs = .matchesText ↔ applies check_6c2c6488da41_27 e cs :=
  matches_iff check_6c2c6488da41_27 e cs
example : tests check_6c2c6488da41_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第三十四条（节选）　支持公共科技服务平台建设，为中小企业创新发展提供产品研制、技术开发、设计、咨询、检测等服务。
政策表述与事项
-/
def check_6c2c6488da41_34 : Rule := ⟨"", [.support], .none, "公共科技服务平台建设，为中小企业创新发展提供产品研制、技术开发、设计、咨询、检测等服务"⟩
theorem rule_6c2c6488da41_34 (e : Evidence) (cs : List Claim) :
    review check_6c2c6488da41_34 e cs = .matchesText ↔ applies check_6c2c6488da41_34 e cs :=
  matches_iff check_6c2c6488da41_34 e cs
example : tests check_6c2c6488da41_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第三十五条（节选）　支持中小企业及中小企业有关行业组织参与国际标准、国家标准、团体标准等标准制定，提高产品质量，增强应对技术性贸易壁垒能力。
政策表述与事项
-/
def check_6c2c6488da41_35 : Rule := ⟨"", [.support], .none, "中小企业及中小企业有关行业组织参与国际标准、国家标准、团体标准等标准制定，提高产品质量，增强应对技术性贸易壁垒能力"⟩
theorem rule_6c2c6488da41_35 (e : Evidence) (cs : List Claim) :
    review check_6c2c6488da41_35 e cs = .matchesText ↔ applies check_6c2c6488da41_35 e cs :=
  matches_iff check_6c2c6488da41_35 e cs
example : tests check_6c2c6488da41_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第四十五条（节选）　鼓励高等院校和中小企业共建实习实践基地，创新中小企业人才培养模式。
政策表述与事项
-/
def check_6c2c6488da41_45 : Rule := ⟨"", [.encourage], .none, "高等院校和中小企业共建实习实践基地，创新中小企业人才培养模式"⟩
theorem rule_6c2c6488da41_45 (e : Evidence) (cs : List Claim) :
    review check_6c2c6488da41_45 e cs = .matchesText ↔ applies check_6c2c6488da41_45 e cs :=
  matches_iff check_6c2c6488da41_45 e cs
example : tests check_6c2c6488da41_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第十七条（节选）　鼓励私营企业生产出口创汇产品，从境外引进资金、先进技术和先进管理方法，开展国际交流与合作，或者境外开办企业，参与国际竞争。
政策表述与事项
-/
def check_30c186e41709_17 : Rule := ⟨"", [.encourage], .none, "私营企业生产出口创汇产品，从境外引进资金、先进技术和先进管理方法，开展国际交流与合作，或者境外开办企业，参与国际竞争"⟩
theorem rule_30c186e41709_17 (e : Evidence) (cs : List Claim) :
    review check_30c186e41709_17 e cs = .matchesText ↔ applies check_30c186e41709_17 e cs :=
  matches_iff check_30c186e41709_17 e cs
example : tests check_30c186e41709_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第二十四条（节选）　本市支持研发机构开展体制机制创新，允许其在财政资金使用、职称评审、人员聘用、运行管理等方面享有更大自主权，开展基础前沿研究、产业关键共性技术研究开发、应用开发等创新活动，推动重大科技成果转化和产业化。
政策表述与事项
-/
def check_832c2986d018_24 : Rule := ⟨"本市", [.support], .none, "研发机构开展体制机制创新，允许其在财政资金使用、职称评审、人员聘用、运行管理等方面享有更大自主权，开展基础前沿研究、产业关键共性技术研究开发、应用开发等创新活动，推动重大科技成果转化和产业化"⟩
theorem rule_832c2986d018_24 (e : Evidence) (cs : List Claim) :
    review check_832c2986d018_24 e cs = .matchesText ↔ applies check_832c2986d018_24 e cs :=
  matches_iff check_832c2986d018_24 e cs
example : tests check_832c2986d018_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第二十五条（节选）　本市支持建设公共研究开发平台，为科技成果转化提供技术集成、共性技术研究开发、中间试验和工业性试验、系统化和工程化开发、技术推广与示范等服务；
政策表述与事项
-/
def check_832c2986d018_25 : Rule := ⟨"本市", [.support], .none, "建设公共研究开发平台，为科技成果转化提供技术集成、共性技术研究开发、中间试验和工业性试验、系统化和工程化开发、技术推广与示范等服务"⟩
theorem rule_832c2986d018_25 (e : Evidence) (cs : List Claim) :
    review check_832c2986d018_25 e cs = .matchesText ↔ applies check_832c2986d018_25 e cs :=
  matches_iff check_832c2986d018_25 e cs
example : tests check_832c2986d018_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第二十七条（节选）　本市支持科技成果转化服务机构开展跨境、跨区域的科技成果转化服务，在不涉及国家安全、不损害国家利益和社会公共利益的前提下开展技术合作、技术贸易。
政策表述与事项
-/
def check_832c2986d018_27 : Rule := ⟨"本市", [.support], .none, "科技成果转化服务机构开展跨境、跨区域的科技成果转化服务，在不涉及国家安全、不损害国家利益和社会公共利益的前提下开展技术合作、技术贸易"⟩
theorem rule_832c2986d018_27 (e : Evidence) (cs : List Claim) :
    review check_832c2986d018_27 e cs = .matchesText ↔ applies check_832c2986d018_27 e cs :=
  matches_iff check_832c2986d018_27 e cs
example : tests check_832c2986d018_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第三十五条（节选）　本市鼓励、支持、引导市场主体、社会力量发展多种项目、多种形式的体育健身俱乐部，依据规划建设健身休闲产业园区，提供与全民健身相关的产品和服务，促进健身服务业发展。
政策表述与事项
-/
def check_a0ef8dd9b933_35 : Rule := ⟨"本市", [.encourage, .support, .guide], .none, "市场主体、社会力量发展多种项目、多种形式的体育健身俱乐部，依据规划建设健身休闲产业园区，提供与全民健身相关的产品和服务，促进健身服务业发展"⟩
theorem rule_a0ef8dd9b933_35 (e : Evidence) (cs : List Claim) :
    review check_a0ef8dd9b933_35 e cs = .matchesText ↔ applies check_a0ef8dd9b933_35 e cs :=
  matches_iff check_a0ef8dd9b933_35 e cs
example : tests check_a0ef8dd9b933_35 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第三十六条（节选）　本市支持社会资本投资各类面向市场提供体育产品和服务的企业，在体育场馆设施建设及运营、公益健身服务、群众性健身赛事和活动等领域推行公私合作模式。
政策表述与事项
-/
def check_a0ef8dd9b933_36 : Rule := ⟨"本市", [.support], .none, "社会资本投资各类面向市场提供体育产品和服务的企业，在体育场馆设施建设及运营、公益健身服务、群众性健身赛事和活动等领域推行公私合作模式"⟩
theorem rule_a0ef8dd9b933_36 (e : Evidence) (cs : List Claim) :
    review check_a0ef8dd9b933_36 e cs = .matchesText ↔ applies check_a0ef8dd9b933_36 e cs :=
  matches_iff check_a0ef8dd9b933_36 e cs
example : tests check_a0ef8dd9b933_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第三十七条（节选）　本市鼓励社会力量投资组建体育赛事公司，举办各类商业性、群众性健身赛事和活动，创建自主品牌赛事。
政策表述与事项
-/
def check_a0ef8dd9b933_37 : Rule := ⟨"本市", [.encourage], .none, "社会力量投资组建体育赛事公司，举办各类商业性、群众性健身赛事和活动，创建自主品牌赛事"⟩
theorem rule_a0ef8dd9b933_37 (e : Evidence) (cs : List Claim) :
    review check_a0ef8dd9b933_37 e cs = .matchesText ↔ applies check_a0ef8dd9b933_37 e cs :=
  matches_iff check_a0ef8dd9b933_37 e cs
example : tests check_a0ef8dd9b933_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第三十九条（节选）　本市鼓励和引导保险机构创新保险产品和服务方式，拓展政府体育公共服务险、学校体育险、社区体育险、运动伤害险等险种业务。
政策表述与事项
-/
def check_a0ef8dd9b933_39 : Rule := ⟨"本市", [.encourage, .guide], .none, "保险机构创新保险产品和服务方式，拓展政府体育公共服务险、学校体育险、社区体育险、运动伤害险等险种业务"⟩
theorem rule_a0ef8dd9b933_39 (e : Evidence) (cs : List Claim) :
    review check_a0ef8dd9b933_39 e cs = .matchesText ↔ applies check_a0ef8dd9b933_39 e cs :=
  matches_iff check_a0ef8dd9b933_39 e cs
example : tests check_a0ef8dd9b933_39 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第十一条（节选）　鼓励和支持公民、法人和其他组织参与公共文化服务，对作出突出贡献的，依法给予表彰和奖励。
政策表述与事项
-/
def check_70b7445c1a91_11 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织参与公共文化服务，对作出突出贡献的，依法给予表彰和奖励"⟩
theorem rule_70b7445c1a91_11 (e : Evidence) (cs : List Claim) :
    review check_70b7445c1a91_11 e cs = .matchesText ↔ applies check_70b7445c1a91_11 e cs :=
  matches_iff check_70b7445c1a91_11 e cs
example : tests check_70b7445c1a91_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第十八条（节选）　鼓励具备条件的学校、科研机构、企业等的图书馆（室）、职工书屋、文化室加入总分馆制服务体系，提供公共文化服务。
政策表述与资格
-/
def check_70b7445c1a91_18 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "学校、科研机构、企业等的图书馆（室）、职工书屋、文化室加入总分馆制服务体系，提供公共文化服务"⟩
theorem rule_70b7445c1a91_18 (e : Evidence) (cs : List Claim) :
    review check_70b7445c1a91_18 e cs = .matchesText ↔ applies check_70b7445c1a91_18 e cs :=
  matches_iff check_70b7445c1a91_18 e cs
example : tests check_70b7445c1a91_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第二十六条（节选）　鼓励和支持公共文化设施管理单位加强数字化建设，丰富公共数字文化资源供给；
政策表述与事项
-/
def check_70b7445c1a91_26 : Rule := ⟨"", [.encourage, .support], .none, "公共文化设施管理单位加强数字化建设，丰富公共数字文化资源供给"⟩
theorem rule_70b7445c1a91_26 (e : Evidence) (cs : List Claim) :
    review check_70b7445c1a91_26 e cs = .matchesText ↔ applies check_70b7445c1a91_26 e cs :=
  matches_iff check_70b7445c1a91_26 e cs
example : tests check_70b7445c1a91_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第四十一条（节选）　鼓励公益性文化单位、专业文艺院团与景区、景点等旅游场所合作，推出精品演出剧目。
政策表述与事项
-/
def check_70b7445c1a91_41 : Rule := ⟨"", [.encourage], .none, "公益性文化单位、专业文艺院团与景区、景点等旅游场所合作，推出精品演出剧目"⟩
theorem rule_70b7445c1a91_41 (e : Evidence) (cs : List Claim) :
    review check_70b7445c1a91_41 e cs = .matchesText ↔ applies check_70b7445c1a91_41 e cs :=
  matches_iff check_70b7445c1a91_41 e cs
example : tests check_70b7445c1a91_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第四十二条（节选）　鼓励科技企业、科研机构、高等院校以及科技园区、产业园区等发挥科技创新优势，参与提供科技创新成果宣传、展示等公共文化服务，促进科学技术普及推广；
政策表述与事项
-/
def check_70b7445c1a91_42 : Rule := ⟨"", [.encourage], .none, "科技企业、科研机构、高等院校以及科技园区、产业园区等发挥科技创新优势，参与提供科技创新成果宣传、展示等公共文化服务，促进科学技术普及推广"⟩
theorem rule_70b7445c1a91_42 (e : Evidence) (cs : List Claim) :
    review check_70b7445c1a91_42 e cs = .matchesText ↔ applies check_70b7445c1a91_42 e cs :=
  matches_iff check_70b7445c1a91_42 e cs
example : tests check_70b7445c1a91_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第四十四条（节选）　鼓励和支持广播电视等各级各类媒体加大健康科学知识宣传力度，建设和规范健康栏目，创作和播出卫生健康题材视听精品。
政策表述与事项
-/
def check_70b7445c1a91_44 : Rule := ⟨"", [.encourage, .support], .none, "广播电视等各级各类媒体加大健康科学知识宣传力度，建设和规范健康栏目，创作和播出卫生健康题材视听精品"⟩
theorem rule_70b7445c1a91_44 (e : Evidence) (cs : List Claim) :
    review check_70b7445c1a91_44 e cs = .matchesText ↔ applies check_70b7445c1a91_44 e cs :=
  matches_iff check_70b7445c1a91_44 e cs
example : tests check_70b7445c1a91_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第四十七条（节选）　鼓励和支持公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施，依法参与公共文化设施的运营和管理。
政策表述与事项
-/
def check_70b7445c1a91_47 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施，依法参与公共文化设施的运营和管理"⟩
theorem rule_70b7445c1a91_47 (e : Evidence) (cs : List Claim) :
    review check_70b7445c1a91_47 e cs = .matchesText ↔ applies check_70b7445c1a91_47 e cs :=
  matches_iff check_70b7445c1a91_47 e cs
example : tests check_70b7445c1a91_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第四十九条（节选）　鼓励公民、法人和其他组织创作、生产符合社会主义核心价值观的公共文化产品，创新贴近群众的公共文化传播方式，丰富优质公共文化产品供给。
政策表述与事项
-/
def check_70b7445c1a91_49 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织创作、生产符合社会主义核心价值观的公共文化产品，创新贴近群众的公共文化传播方式，丰富优质公共文化产品供给"⟩
theorem rule_70b7445c1a91_49 (e : Evidence) (cs : List Claim) :
    review check_70b7445c1a91_49 e cs = .matchesText ↔ applies check_70b7445c1a91_49 e cs :=
  matches_iff check_70b7445c1a91_49 e cs
example : tests check_70b7445c1a91_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第五十一条（节选）　鼓励和支持国家机关、学校以及其他企业事业单位在确保正常工作、教学、生产秩序的前提下，将其文化体育设施向公众开放，并向社会公布服务内容、开放时间、开放区域、咨询电话。
政策表述与事项
-/
def check_70b7445c1a91_51 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、学校以及其他企业事业单位在确保正常工作、教学、生产秩序的前提下，将其文化体育设施向公众开放，并向社会公布服务内容、开放时间、开放区域、咨询电话"⟩
theorem rule_70b7445c1a91_51 (e : Evidence) (cs : List Claim) :
    review check_70b7445c1a91_51 e cs = .matchesText ↔ applies check_70b7445c1a91_51 e cs :=
  matches_iff check_70b7445c1a91_51 e cs
example : tests check_70b7445c1a91_51 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第十四条（节选）　鼓励自然人、法人和非法人组织通过设立慈善信托、公益捐赠、志愿服务等方式开展公益性养老服务，开展各种形式的敬老、爱老和助老服务。
政策表述与事项
-/
def check_a5d1e412c3da_14 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织通过设立慈善信托、公益捐赠、志愿服务等方式开展公益性养老服务，开展各种形式的敬老、爱老和助老服务"⟩
theorem rule_a5d1e412c3da_14 (e : Evidence) (cs : List Claim) :
    review check_a5d1e412c3da_14 e cs = .matchesText ↔ applies check_a5d1e412c3da_14 e cs :=
  matches_iff check_a5d1e412c3da_14 e cs
example : tests check_a5d1e412c3da_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第三十二条（节选）　鼓励养老机构发挥自身专业优势，积极参与居家社区养老服务。
政策表述与事项
-/
def check_a5d1e412c3da_32 : Rule := ⟨"", [.encourage], .none, "养老机构发挥自身专业优势，积极参与居家社区养老服务"⟩
theorem rule_a5d1e412c3da_32 (e : Evidence) (cs : List Claim) :
    review check_a5d1e412c3da_32 e cs = .matchesText ↔ applies check_a5d1e412c3da_32 e cs :=
  matches_iff check_a5d1e412c3da_32 e cs
example : tests check_a5d1e412c3da_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第四十条（节选）　支持有条件的养老机构依法设置诊所、医务室等内设医疗机构，或者设立其他医疗卫生机构；
政策表述与资格
-/
def check_a5d1e412c3da_40 : Rule := ⟨"", [.support], .qualification "有条件的", "养老机构依法设置诊所、医务室等内设医疗机构，或者设立其他医疗卫生机构"⟩
theorem rule_a5d1e412c3da_40 (e : Evidence) (cs : List Claim) :
    review check_a5d1e412c3da_40 e cs = .matchesText ↔ applies check_a5d1e412c3da_40 e cs :=
  matches_iff check_a5d1e412c3da_40 e cs
example : tests check_a5d1e412c3da_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第四十二条（节选）　鼓励养老机构、养老服务中心、养老服务站与医院以及康复、护理、安宁疗护机构等签订合作协议，拓展医养结合功能，实现资源共享、服务衔接。
政策表述与事项
-/
def check_a5d1e412c3da_42 : Rule := ⟨"", [.encourage], .none, "养老机构、养老服务中心、养老服务站与医院以及康复、护理、安宁疗护机构等签订合作协议，拓展医养结合功能，实现资源共享、服务衔接"⟩
theorem rule_a5d1e412c3da_42 (e : Evidence) (cs : List Claim) :
    review check_a5d1e412c3da_42 e cs = .matchesText ↔ applies check_a5d1e412c3da_42 e cs :=
  matches_iff check_a5d1e412c3da_42 e cs
example : tests check_a5d1e412c3da_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第五十二条（节选）　支持高等学校、中等职业学校和职业培训机构开设养老服务相关专业或者培训项目，完善教学培训内容和标准规范，深化产教融合、校企合作，通过多种形式开展养老服务人才培养。
政策表述与事项
-/
def check_a5d1e412c3da_52 : Rule := ⟨"", [.support], .none, "高等学校、中等职业学校和职业培训机构开设养老服务相关专业或者培训项目，完善教学培训内容和标准规范，深化产教融合、校企合作，通过多种形式开展养老服务人才培养"⟩
theorem rule_a5d1e412c3da_52 (e : Evidence) (cs : List Claim) :
    review check_a5d1e412c3da_52 e cs = .matchesText ↔ applies check_a5d1e412c3da_52 e cs :=
  matches_iff check_a5d1e412c3da_52 e cs
example : tests check_a5d1e412c3da_52 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第五十三条（节选）　引导提供养老服务的机构根据岗位价值、能力素质、业绩贡献、社会评价、职业年限等建立薪酬制度，完善职工关爱制度；
政策表述与事项
-/
def check_a5d1e412c3da_53 : Rule := ⟨"", [.guide], .none, "提供养老服务的机构根据岗位价值、能力素质、业绩贡献、社会评价、职业年限等建立薪酬制度，完善职工关爱制度"⟩
theorem rule_a5d1e412c3da_53 (e : Evidence) (cs : List Claim) :
    review check_a5d1e412c3da_53 e cs = .matchesText ↔ applies check_a5d1e412c3da_53 e cs :=
  matches_iff check_a5d1e412c3da_53 e cs
example : tests check_a5d1e412c3da_53 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第五十六条（节选）　引导公共法律服务向养老机构、养老服务中心、养老服务站延伸。
政策表述与事项
-/
def check_a5d1e412c3da_56 : Rule := ⟨"", [.guide], .none, "公共法律服务向养老机构、养老服务中心、养老服务站延伸"⟩
theorem rule_a5d1e412c3da_56 (e : Evidence) (cs : List Claim) :
    review check_a5d1e412c3da_56 e cs = .matchesText ↔ applies check_a5d1e412c3da_56 e cs :=
  matches_iff check_a5d1e412c3da_56 e cs
example : tests check_a5d1e412c3da_56 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第五十七条（节选）　本市鼓励各类社会资本投资养老服务产业，促进养老服务产业规模化、集群化、品牌化发展，推动医养康养相结合，为老年人提供多样化的养老服务和产品。
政策表述与事项
-/
def check_a5d1e412c3da_57 : Rule := ⟨"本市", [.encourage], .none, "各类社会资本投资养老服务产业，促进养老服务产业规模化、集群化、品牌化发展，推动医养康养相结合，为老年人提供多样化的养老服务和产品"⟩
theorem rule_a5d1e412c3da_57 (e : Evidence) (cs : List Claim) :
    review check_a5d1e412c3da_57 e cs = .matchesText ↔ applies check_a5d1e412c3da_57 e cs :=
  matches_iff check_a5d1e412c3da_57 e cs
example : tests check_a5d1e412c3da_57 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第八条（节选）　鼓励农业机械技术人员和使用者根据农业生产实际需要，开展技术改进和技术革新活动，提高农业机械化水平和农业生产效率。
政策表述与事项
-/
def check_7a1870422274_8 : Rule := ⟨"", [.encourage], .none, "农业机械技术人员和使用者根据农业生产实际需要，开展技术改进和技术革新活动，提高农业机械化水平和农业生产效率"⟩
theorem rule_7a1870422274_8 (e : Evidence) (cs : List Claim) :
    review check_7a1870422274_8 e cs = .matchesText ↔ applies check_7a1870422274_8 e cs :=
  matches_iff check_7a1870422274_8 e cs
example : tests check_7a1870422274_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第二十二条（节选）　鼓励农民共同使用、合作经营农业机械，扩大作业规模，提高农业机械利用率和作业效率。
政策表述与事项
-/
def check_7a1870422274_22 : Rule := ⟨"", [.encourage], .none, "农民共同使用、合作经营农业机械，扩大作业规模，提高农业机械利用率和作业效率"⟩
theorem rule_7a1870422274_22 (e : Evidence) (cs : List Claim) :
    review check_7a1870422274_22 e cs = .matchesText ↔ applies check_7a1870422274_22 e cs :=
  matches_iff check_7a1870422274_22 e cs
example : tests check_7a1870422274_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第二十六条（节选）　鼓励有关高等院校、中等职业学校和培训机构通过远程教育、现场观摩、广播网络等多种形式，开展农业机械化专业人才和农业机械作业、维修、管理等高技术人员培养工作。
政策表述与事项
-/
def check_7a1870422274_26 : Rule := ⟨"", [.encourage], .none, "有关高等院校、中等职业学校和培训机构通过远程教育、现场观摩、广播网络等多种形式，开展农业机械化专业人才和农业机械作业、维修、管理等高技术人员培养工作"⟩
theorem rule_7a1870422274_26 (e : Evidence) (cs : List Claim) :
    review check_7a1870422274_26 e cs = .matchesText ↔ applies check_7a1870422274_26 e cs :=
  matches_iff check_7a1870422274_26 e cs
example : tests check_7a1870422274_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第六条（节选）　本市鼓励和支持出租汽车管理的科学技术研究，积极推广先进技术和设备的使用，提高出租汽车科学管理水平。
政策表述与事项
-/
def check_c78ade3f8e20_6 : Rule := ⟨"本市", [.encourage, .support], .none, "出租汽车管理的科学技术研究，积极推广先进技术和设备的使用，提高出租汽车科学管理水平"⟩
theorem rule_c78ade3f8e20_6 (e : Evidence) (cs : List Claim) :
    review check_c78ade3f8e20_6 e cs = .matchesText ↔ applies check_c78ade3f8e20_6 e cs :=
  matches_iff check_c78ade3f8e20_6 e cs
example : tests check_c78ade3f8e20_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第十七条（节选）　本市鼓励综合利用可再生能源发电项目、新型储能设施和新能源汽车等灵活负荷，探索建设智能微电网，发展智慧能源项目。
政策表述与事项
-/
def check_b70f2588d1a3_17 : Rule := ⟨"本市", [.encourage], .none, "综合利用可再生能源发电项目、新型储能设施和新能源汽车等灵活负荷，探索建设智能微电网，发展智慧能源项目"⟩
theorem rule_b70f2588d1a3_17 (e : Evidence) (cs : List Claim) :
    review check_b70f2588d1a3_17 e cs = .matchesText ↔ applies check_b70f2588d1a3_17 e cs :=
  matches_iff check_b70f2588d1a3_17 e cs
example : tests check_b70f2588d1a3_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第六条（节选）　鼓励单位和个人开展国际交往语言环境建设领域的科学技术研究、产品开发和应用，借助科技手段提升外语服务水平。
政策表述与事项
-/
def check_e7e0c051a5c6_6 : Rule := ⟨"", [.encourage], .none, "单位和个人开展国际交往语言环境建设领域的科学技术研究、产品开发和应用，借助科技手段提升外语服务水平"⟩
theorem rule_e7e0c051a5c6_6 (e : Evidence) (cs : List Claim) :
    review check_e7e0c051a5c6_6 e cs = .matchesText ↔ applies check_e7e0c051a5c6_6 e cs :=
  matches_iff check_e7e0c051a5c6_6 e cs
example : tests check_e7e0c051a5c6_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第二十八条（节选）　鼓励相关单位加强从业人员外语培训，借助智能翻译辅助设备等科技手段，提升外语交流能力和服务水平。
政策表述与事项
-/
def check_e7e0c051a5c6_28 : Rule := ⟨"", [.encourage], .none, "相关单位加强从业人员外语培训，借助智能翻译辅助设备等科技手段，提升外语交流能力和服务水平"⟩
theorem rule_e7e0c051a5c6_28 (e : Evidence) (cs : List Claim) :
    review check_e7e0c051a5c6_28 e cs = .matchesText ↔ applies check_e7e0c051a5c6_28 e cs :=
  matches_iff check_e7e0c051a5c6_28 e cs
example : tests check_e7e0c051a5c6_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第十条（节选）　本市支持深化、扩大金融领域开放创新，推动落实国家服务业扩大开放综合示范区和自由贸易试验区金融领域先行先试政策，提升科创金融、文化金融、绿色金融、普惠金融、数字金融和金融专业服务发展质量。
政策表述与事项
-/
def check_29dd9e4fd8af_10 : Rule := ⟨"本市", [.support], .none, "深化、扩大金融领域开放创新，推动落实国家服务业扩大开放综合示范区和自由贸易试验区金融领域先行先试政策，提升科创金融、文化金融、绿色金融、普惠金融、数字金融和金融专业服务发展质量"⟩
theorem rule_29dd9e4fd8af_10 (e : Evidence) (cs : List Claim) :
    review check_29dd9e4fd8af_10 e cs = .matchesText ↔ applies check_29dd9e4fd8af_10 e cs :=
  matches_iff check_29dd9e4fd8af_10 e cs
example : tests check_29dd9e4fd8af_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第三十七条（节选）　本市鼓励地方金融组织的内部人员举报金融业务活动违法行为和重大金融风险隐患，提高地方金融监督管理的针对性和有效性。
政策表述与事项
-/
def check_29dd9e4fd8af_37 : Rule := ⟨"本市", [.encourage], .none, "地方金融组织的内部人员举报金融业务活动违法行为和重大金融风险隐患，提高地方金融监督管理的针对性和有效性"⟩
theorem rule_29dd9e4fd8af_37 (e : Evidence) (cs : List Claim) :
    review check_29dd9e4fd8af_37 e cs = .matchesText ↔ applies check_29dd9e4fd8af_37 e cs :=
  matches_iff check_29dd9e4fd8af_37 e cs
example : tests check_29dd9e4fd8af_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第九条（节选）　本市鼓励开展城乡规划科学研究，采用先进技术，增强城乡规划的科学性。
政策表述与事项
-/
def check_6265f046b122_9 : Rule := ⟨"本市", [.encourage], .none, "开展城乡规划科学研究，采用先进技术，增强城乡规划的科学性"⟩
theorem rule_6265f046b122_9 (e : Evidence) (cs : List Claim) :
    review check_6265f046b122_9 e cs = .matchesText ↔ applies check_6265f046b122_9 e cs :=
  matches_iff check_6265f046b122_9 e cs
example : tests check_6265f046b122_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第五十三条（节选）　本市鼓励在符合控制性详细规划的前提下，采取分层开发的方式，合理利用地上、地下空间补充建设城市公共服务设施，并依法办理不动产登记。
政策表述与事项
-/
def check_491eeed24ef3_53 : Rule := ⟨"本市", [.encourage], .none, "在符合控制性详细规划的前提下，采取分层开发的方式，合理利用地上、地下空间补充建设城市公共服务设施，并依法办理不动产登记"⟩
theorem rule_491eeed24ef3_53 (e : Evidence) (cs : List Claim) :
    review check_491eeed24ef3_53 e cs = .matchesText ↔ applies check_491eeed24ef3_53 e cs :=
  matches_iff check_491eeed24ef3_53 e cs
example : tests check_491eeed24ef3_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第二十一条（节选）　鼓励基本农田经营者增施有机肥，培肥地力。
政策表述与事项
-/
def check_afff081e271e_21 : Rule := ⟨"", [.encourage], .none, "基本农田经营者增施有机肥，培肥地力"⟩
theorem rule_afff081e271e_21 (e : Evidence) (cs : List Claim) :
    review check_afff081e271e_21 e cs = .matchesText ↔ applies check_afff081e271e_21 e cs :=
  matches_iff check_afff081e271e_21 e cs
example : tests check_afff081e271e_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第十四条（节选）　本市鼓励外国投资者、外商投资企业参与贯彻实施碳达峰碳中和战略相关活动，推进绿色低碳发展。
政策表述与事项
-/
def check_2139762f0f55_14 : Rule := ⟨"本市", [.encourage], .none, "外国投资者、外商投资企业参与贯彻实施碳达峰碳中和战略相关活动，推进绿色低碳发展"⟩
theorem rule_2139762f0f55_14 (e : Evidence) (cs : List Claim) :
    review check_2139762f0f55_14 e cs = .matchesText ↔ applies check_2139762f0f55_14 e cs :=
  matches_iff check_2139762f0f55_14 e cs
example : tests check_2139762f0f55_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第十七条（节选）　本市支持外商投资企业依法和内资企业以相同条件参与标准制定、修订工作，参加本市标准化技术委员会或者标准化组织机构。
政策表述与事项
-/
def check_2139762f0f55_17 : Rule := ⟨"本市", [.support], .none, "外商投资企业依法和内资企业以相同条件参与标准制定、修订工作，参加本市标准化技术委员会或者标准化组织机构"⟩
theorem rule_2139762f0f55_17 (e : Evidence) (cs : List Claim) :
    review check_2139762f0f55_17 e cs = .matchesText ↔ applies check_2139762f0f55_17 e cs :=
  matches_iff check_2139762f0f55_17 e cs
example : tests check_2139762f0f55_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第十九条（节选）　本市鼓励外商投资企业利润再投资，实行再投资与新增外资相同的配套政策。
政策表述与事项
-/
def check_2139762f0f55_19 : Rule := ⟨"本市", [.encourage], .none, "外商投资企业利润再投资，实行再投资与新增外资相同的配套政策"⟩
theorem rule_2139762f0f55_19 (e : Evidence) (cs : List Claim) :
    review check_2139762f0f55_19 e cs = .matchesText ↔ applies check_2139762f0f55_19 e cs :=
  matches_iff check_2139762f0f55_19 e cs
example : tests check_2139762f0f55_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第二十八条（节选）　本市支持北京国际商事法庭建设，完善涉外商事审判体制机制，发挥涉外商事案件审判职能。
政策表述与事项
-/
def check_2139762f0f55_28 : Rule := ⟨"本市", [.support], .none, "北京国际商事法庭建设，完善涉外商事审判体制机制，发挥涉外商事案件审判职能"⟩
theorem rule_2139762f0f55_28 (e : Evidence) (cs : List Claim) :
    review check_2139762f0f55_28 e cs = .matchesText ↔ applies check_2139762f0f55_28 e cs :=
  matches_iff check_2139762f0f55_28 e cs
example : tests check_2139762f0f55_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第三条（节选）　本市倡导和支持开展3周岁以下婴幼儿的早期教育。
政策表述与事项
-/
def check_6d5ae69b36cc_3 : Rule := ⟨"本市", [.advocate, .support], .none, "开展3周岁以下婴幼儿的早期教育"⟩
theorem rule_6d5ae69b36cc_3 (e : Evidence) (cs : List Claim) :
    review check_6d5ae69b36cc_3 e cs = .matchesText ↔ applies check_6d5ae69b36cc_3 e cs :=
  matches_iff check_6d5ae69b36cc_3 e cs
example : tests check_6d5ae69b36cc_3 =
    [.notStated, .matchesText, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第十二条（节选）　鼓励和支持农业集体经济组织、企业、事业单位和其他社会力量，在农业技术推广中发挥作用。
政策表述与事项
-/
def check_d0c79d6bb059_12 : Rule := ⟨"", [.encourage, .support], .none, "农业集体经济组织、企业、事业单位和其他社会力量，在农业技术推广中发挥作用"⟩
theorem rule_d0c79d6bb059_12 (e : Evidence) (cs : List Claim) :
    review check_d0c79d6bb059_12 e cs = .matchesText ↔ applies check_d0c79d6bb059_12 e cs :=
  matches_iff check_d0c79d6bb059_12 e cs
example : tests check_d0c79d6bb059_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第三十六条（节选）　鼓励创新社区综合服务设施运营机制，开展社区养老、托育、助残、未成年人保护等便民利民服务。
政策表述与事项
-/
def check_d951e40849cc_36 : Rule := ⟨"", [.encourage], .none, "创新社区综合服务设施运营机制，开展社区养老、托育、助残、未成年人保护等便民利民服务"⟩
theorem rule_d951e40849cc_36 (e : Evidence) (cs : List Claim) :
    review check_d951e40849cc_36 e cs = .matchesText ↔ applies check_d951e40849cc_36 e cs :=
  matches_iff check_d951e40849cc_36 e cs
example : tests check_d951e40849cc_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第四条（节选）　本市鼓励妇女自尊、自信、自立、自强，运用法律维护自身权益。
政策表述与事项
-/
def check_608c67bfe4b5_4 : Rule := ⟨"本市", [.encourage], .none, "妇女自尊、自信、自立、自强，运用法律维护自身权益"⟩
theorem rule_608c67bfe4b5_4 (e : Evidence) (cs : List Claim) :
    review check_608c67bfe4b5_4 e cs = .matchesText ↔ applies check_608c67bfe4b5_4 e cs :=
  matches_iff check_608c67bfe4b5_4 e cs
example : tests check_608c67bfe4b5_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第二十九条（节选）　支持区或者乡镇人民政府统筹指导成立的集体所有制林业企业做好集体公益林的建设、管理、保护和可持续利用，健全内部治理结构和集体决策机制，提高经营管理水平和专业化管护能力，促进农民就业，实现集体公益林的规模化、专业化经营。
政策表述与事项
-/
def check_663cc1b16af1_29 : Rule := ⟨"", [.support], .none, "区或者乡镇人民政府统筹指导成立的集体所有制林业企业做好集体公益林的建设、管理、保护和可持续利用，健全内部治理结构和集体决策机制，提高经营管理水平和专业化管护能力，促进农民就业，实现集体公益林的规模化、专业化经营"⟩
theorem rule_663cc1b16af1_29 (e : Evidence) (cs : List Claim) :
    review check_663cc1b16af1_29 e cs = .matchesText ↔ applies check_663cc1b16af1_29 e cs :=
  matches_iff check_663cc1b16af1_29 e cs
example : tests check_663cc1b16af1_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第八条（节选）　鼓励社会组织和个人以向残疾人福利基金会等慈善机构捐赠等形式参与残疾人事业，开展社会公益活动，为残疾人提供便利和服务。
政策表述与事项
-/
def check_d4c0b22ca88a_8 : Rule := ⟨"", [.encourage], .none, "社会组织和个人以向残疾人福利基金会等慈善机构捐赠等形式参与残疾人事业，开展社会公益活动，为残疾人提供便利和服务"⟩
theorem rule_d4c0b22ca88a_8 (e : Evidence) (cs : List Claim) :
    review check_d4c0b22ca88a_8 e cs = .matchesText ↔ applies check_d4c0b22ca88a_8 e cs :=
  matches_iff check_d4c0b22ca88a_8 e cs
example : tests check_d4c0b22ca88a_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第九条（节选）　鼓励残疾人自尊、自信、自强、自立，为社会主义建设贡献力量。
政策表述与事项
-/
def check_d4c0b22ca88a_9 : Rule := ⟨"", [.encourage], .none, "残疾人自尊、自信、自强、自立，为社会主义建设贡献力量"⟩
theorem rule_d4c0b22ca88a_9 (e : Evidence) (cs : List Claim) :
    review check_d4c0b22ca88a_9 e cs = .matchesText ↔ applies check_d4c0b22ca88a_9 e cs :=
  matches_iff check_d4c0b22ca88a_9 e cs
example : tests check_d4c0b22ca88a_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第三十五条（节选）　鼓励有条件的经济实体或者农村经济合作组织，采取建设助残基地等多种形式，扶持农村残疾人开展生产劳动。
政策表述与资格
-/
def check_d4c0b22ca88a_35 : Rule := ⟨"", [.encourage], .qualification "有条件的", "经济实体或者农村经济合作组织，采取建设助残基地等多种形式，扶持农村残疾人开展生产劳动"⟩
theorem rule_d4c0b22ca88a_35 (e : Evidence) (cs : List Claim) :
    review check_d4c0b22ca88a_35 e cs = .matchesText ↔ applies check_d4c0b22ca88a_35 e cs :=
  matches_iff check_d4c0b22ca88a_35 e cs
example : tests check_d4c0b22ca88a_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第四十二条（节选）　鼓励和支持残疾人进行文化、艺术、科技等方面的创作、发明，扶持残疾人文化艺术产品生产。
政策表述与事项
-/
def check_d4c0b22ca88a_42 : Rule := ⟨"", [.encourage, .support], .none, "残疾人进行文化、艺术、科技等方面的创作、发明，扶持残疾人文化艺术产品生产"⟩
theorem rule_d4c0b22ca88a_42 (e : Evidence) (cs : List Claim) :
    review check_d4c0b22ca88a_42 e cs = .matchesText ↔ applies check_d4c0b22ca88a_42 e cs :=
  matches_iff check_d4c0b22ca88a_42 e cs
example : tests check_d4c0b22ca88a_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第六条（节选）　本市鼓励社会组织和个人依法以多种形式举办符合本市经济社会发展需要和人民群众日益增长的教育需求的民办教育，提供多样化的服务。
政策表述与事项
-/
def check_637859406bb9_6 : Rule := ⟨"本市", [.encourage], .none, "社会组织和个人依法以多种形式举办符合本市经济社会发展需要和人民群众日益增长的教育需求的民办教育，提供多样化的服务"⟩
theorem rule_637859406bb9_6 (e : Evidence) (cs : List Claim) :
    review check_637859406bb9_6 e cs = .matchesText ↔ applies check_637859406bb9_6 e cs :=
  matches_iff check_637859406bb9_6 e cs
example : tests check_637859406bb9_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第二十二条（节选）　鼓励、支持单位和个人因地制宜，采取雨水收集、入渗、储存等措施开发、利用雨水资源。
政策表述与事项
-/
def check_2799126a165f_22 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人因地制宜，采取雨水收集、入渗、储存等措施开发、利用雨水资源"⟩
theorem rule_2799126a165f_22 (e : Evidence) (cs : List Claim) :
    review check_2799126a165f_22 e cs = .matchesText ↔ applies check_2799126a165f_22 e cs :=
  matches_iff check_2799126a165f_22 e cs
example : tests check_2799126a165f_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第七条（节选）　本市鼓励利用适于养殖的水域发展生态渔业、休闲渔业、节水型渔业、籽种渔业和特色养殖，优化养殖品种结构，实行渔业标准化生产，并在资金、物资和技术等方面给予扶持。
政策表述与事项
-/
def check_a9d6f84a4a88_7 : Rule := ⟨"本市", [.encourage], .none, "利用适于养殖的水域发展生态渔业、休闲渔业、节水型渔业、籽种渔业和特色养殖，优化养殖品种结构，实行渔业标准化生产，并在资金、物资和技术等方面给予扶持"⟩
theorem rule_a9d6f84a4a88_7 (e : Evidence) (cs : List Claim) :
    review check_a9d6f84a4a88_7 e cs = .matchesText ↔ applies check_a9d6f84a4a88_7 e cs :=
  matches_iff check_a9d6f84a4a88_7 e cs
example : tests check_a9d6f84a4a88_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第二十一条（节选）　鼓励金融机构根据节能服务机构的融资需求特点，创新信贷产品，拓宽担保品范围，简化申请和审批手续，为节能服务机构提供项目融资、保理等金融服务。
政策表述与事项
-/
def check_5f0023bddd78_21 : Rule := ⟨"", [.encourage], .none, "金融机构根据节能服务机构的融资需求特点，创新信贷产品，拓宽担保品范围，简化申请和审批手续，为节能服务机构提供项目融资、保理等金融服务"⟩
theorem rule_5f0023bddd78_21 (e : Evidence) (cs : List Claim) :
    review check_5f0023bddd78_21 e cs = .matchesText ↔ applies check_5f0023bddd78_21 e cs :=
  matches_iff check_5f0023bddd78_21 e cs
example : tests check_5f0023bddd78_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第二十八条（节选）　本市鼓励用能单位与同行业的能源效率先进水平指标进行对比，强化节能管理，实施节能技术改造，优化用能结构，提高能源利用效率。
政策表述与事项
-/
def check_5f0023bddd78_28 : Rule := ⟨"本市", [.encourage], .none, "用能单位与同行业的能源效率先进水平指标进行对比，强化节能管理，实施节能技术改造，优化用能结构，提高能源利用效率"⟩
theorem rule_5f0023bddd78_28 (e : Evidence) (cs : List Claim) :
    review check_5f0023bddd78_28 e cs = .matchesText ↔ applies check_5f0023bddd78_28 e cs :=
  matches_iff check_5f0023bddd78_28 e cs
example : tests check_5f0023bddd78_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第二十九条（节选）　本市鼓励工业企业采用高效、节能的电动机、锅炉、窑炉、风机、泵类等设备，采用热电联产、余热余压利用、洁净煤以及先进的用能监测和控制等技术。
政策表述与事项
-/
def check_5f0023bddd78_29 : Rule := ⟨"本市", [.encourage], .none, "工业企业采用高效、节能的电动机、锅炉、窑炉、风机、泵类等设备，采用热电联产、余热余压利用、洁净煤以及先进的用能监测和控制等技术"⟩
theorem rule_5f0023bddd78_29 (e : Evidence) (cs : List Claim) :
    review check_5f0023bddd78_29 e cs = .matchesText ↔ applies check_5f0023bddd78_29 e cs :=
  matches_iff check_5f0023bddd78_29 e cs
example : tests check_5f0023bddd78_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第五十四条（节选）　本市鼓励和支持研究开发交通节能技术和产品，推广节油技术和新能源汽车。
政策表述与事项
-/
def check_5f0023bddd78_54 : Rule := ⟨"本市", [.encourage, .support], .none, "研究开发交通节能技术和产品，推广节油技术和新能源汽车"⟩
theorem rule_5f0023bddd78_54 (e : Evidence) (cs : List Claim) :
    review check_5f0023bddd78_54 e cs = .matchesText ↔ applies check_5f0023bddd78_54 e cs :=
  matches_iff check_5f0023bddd78_54 e cs
example : tests check_5f0023bddd78_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第六十一条（节选）　引导社会有关方面加大对节能的资金投入，加快节能技术改造；
政策表述与事项
-/
def check_5f0023bddd78_61 : Rule := ⟨"", [.guide], .none, "社会有关方面加大对节能的资金投入，加快节能技术改造"⟩
theorem rule_5f0023bddd78_61 (e : Evidence) (cs : List Claim) :
    review check_5f0023bddd78_61 e cs = .matchesText ↔ applies check_5f0023bddd78_61 e cs :=
  matches_iff check_5f0023bddd78_61 e cs
example : tests check_5f0023bddd78_61 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第九条（节选）　本市鼓励单位和个人在公安机关交通管理部门的统一组织下，提供志愿服务，协助维护道路交通秩序。
政策表述与事项
-/
def check_b63be49b9f98_9 : Rule := ⟨"本市", [.encourage], .none, "单位和个人在公安机关交通管理部门的统一组织下，提供志愿服务，协助维护道路交通秩序"⟩
theorem rule_b63be49b9f98_9 (e : Evidence) (cs : List Claim) :
    review check_b63be49b9f98_9 e cs = .matchesText ↔ applies check_b63be49b9f98_9 e cs :=
  matches_iff check_b63be49b9f98_9 e cs
example : tests check_b63be49b9f98_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第十七条（节选）　本市鼓励、引导农民进行住宅抗震加固。
政策表述与事项
-/
def check_a031177a6e8e_17 : Rule := ⟨"本市", [.encourage, .guide], .none, "农民进行住宅抗震加固"⟩
theorem rule_a031177a6e8e_17 (e : Evidence) (cs : List Claim) :
    review check_a031177a6e8e_17 e cs = .matchesText ↔ applies check_a031177a6e8e_17 e cs :=
  matches_iff check_a031177a6e8e_17 e cs
example : tests check_a031177a6e8e_17 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第二十三条（节选）　本市鼓励志愿者组织、机关、社会团体、企事业单位建立地震应急志愿者队伍，承担地震应急科普宣传、信息报告工作，接受地震应急先期处置、善后的知识培训和演练。
政策表述与事项
-/
def check_a031177a6e8e_23 : Rule := ⟨"本市", [.encourage], .none, "志愿者组织、机关、社会团体、企事业单位建立地震应急志愿者队伍，承担地震应急科普宣传、信息报告工作，接受地震应急先期处置、善后的知识培训和演练"⟩
theorem rule_a031177a6e8e_23 (e : Evidence) (cs : List Claim) :
    review check_a031177a6e8e_23 e cs = .matchesText ↔ applies check_a031177a6e8e_23 e cs :=
  matches_iff check_a031177a6e8e_23 e cs
example : tests check_a031177a6e8e_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第九条（节选）　鼓励根据经济、社会发展和技术进步情况，适应建筑绿色发展需要，制定和推广严于国家标准和行业标准的团体标准和企业标准。
政策表述与事项
-/
def check_869b4067cc8c_9 : Rule := ⟨"", [.encourage], .none, "根据经济、社会发展和技术进步情况，适应建筑绿色发展需要，制定和推广严于国家标准和行业标准的团体标准和企业标准"⟩
theorem rule_869b4067cc8c_9 (e : Evidence) (cs : List Claim) :
    review check_869b4067cc8c_9 e cs = .matchesText ↔ applies check_869b4067cc8c_9 e cs :=
  matches_iff check_869b4067cc8c_9 e cs
example : tests check_869b4067cc8c_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第三十一条（节选）　鼓励以合同能源管理等专业运行、维护管理方式，组织实施既有建筑节能绿色化改造和推广可再生能源应用。
政策表述与方式
-/
def check_869b4067cc8c_31 : Rule := ⟨"", [.encourage], .method "以合同能源管理等专业运行、维护管理方式", "组织实施既有建筑节能绿色化改造和推广可再生能源应用"⟩
theorem rule_869b4067cc8c_31 (e : Evidence) (cs : List Claim) :
    review check_869b4067cc8c_31 e cs = .matchesText ↔ applies check_869b4067cc8c_31 e cs :=
  matches_iff check_869b4067cc8c_31 e cs
example : tests check_869b4067cc8c_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第三十三条（节选）　本市支持建筑科学技术研究，构建符合绿色导向、适应市场需求的建筑技术创新体系，打造建筑绿色发展新技术应用场景。
政策表述与事项
-/
def check_869b4067cc8c_33 : Rule := ⟨"本市", [.support], .none, "建筑科学技术研究，构建符合绿色导向、适应市场需求的建筑技术创新体系，打造建筑绿色发展新技术应用场景"⟩
theorem rule_869b4067cc8c_33 (e : Evidence) (cs : List Claim) :
    review check_869b4067cc8c_33 e cs = .matchesText ↔ applies check_869b4067cc8c_33 e cs :=
  matches_iff check_869b4067cc8c_33 e cs
example : tests check_869b4067cc8c_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第三十五条（节选）　本市鼓励道路、桥梁、轨道交通、综合管廊等市政基础设施采用绿色建材和装配式建造方式，应用建筑信息模型技术。
政策表述与事项
-/
def check_869b4067cc8c_35 : Rule := ⟨"本市", [.encourage], .none, "道路、桥梁、轨道交通、综合管廊等市政基础设施采用绿色建材和装配式建造方式，应用建筑信息模型技术"⟩
theorem rule_869b4067cc8c_35 (e : Evidence) (cs : List Claim) :
    review check_869b4067cc8c_35 e cs = .matchesText ↔ applies check_869b4067cc8c_35 e cs :=
  matches_iff check_869b4067cc8c_35 e cs
example : tests check_869b4067cc8c_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第三十六条（节选）　本市鼓励引导研发和应用与装配式建筑相适应的技术和设备，提高预制构件和部品部件质量，提升建筑性能。
政策表述与事项
-/
def check_869b4067cc8c_36 : Rule := ⟨"本市", [.encourage, .guide], .none, "研发和应用与装配式建筑相适应的技术和设备，提高预制构件和部品部件质量，提升建筑性能"⟩
theorem rule_869b4067cc8c_36 (e : Evidence) (cs : List Claim) :
    review check_869b4067cc8c_36 e cs = .matchesText ↔ applies check_869b4067cc8c_36 e cs :=
  matches_iff check_869b4067cc8c_36 e cs
example : tests check_869b4067cc8c_36 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第四十七条（节选）　本市鼓励在道路、桥梁等市政基础设施建设中探索建立绿色评价标准，明确等级要求。
政策表述与事项
-/
def check_869b4067cc8c_47 : Rule := ⟨"本市", [.encourage], .none, "在道路、桥梁等市政基础设施建设中探索建立绿色评价标准，明确等级要求"⟩
theorem rule_869b4067cc8c_47 (e : Evidence) (cs : List Claim) :
    review check_869b4067cc8c_47 e cs = .matchesText ↔ applies check_869b4067cc8c_47 e cs :=
  matches_iff check_869b4067cc8c_47 e cs
example : tests check_869b4067cc8c_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第四十八条（节选）　本市鼓励在重点功能区、产业园区以及成片实施城市更新的区域开展成片示范建设，提升建筑绿色发展的规模效益和集聚效益。
政策表述与事项
-/
def check_869b4067cc8c_48 : Rule := ⟨"本市", [.encourage], .none, "在重点功能区、产业园区以及成片实施城市更新的区域开展成片示范建设，提升建筑绿色发展的规模效益和集聚效益"⟩
theorem rule_869b4067cc8c_48 (e : Evidence) (cs : List Claim) :
    review check_869b4067cc8c_48 e cs = .matchesText ↔ applies check_869b4067cc8c_48 e cs :=
  matches_iff check_869b4067cc8c_48 e cs
example : tests check_869b4067cc8c_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第五十条（节选）　本市鼓励金融机构围绕建筑绿色发展产业链提供绿色信贷、绿色保险、绿色债券、绿色基金等服务，加强绿色金融产品供给。
政策表述与事项
-/
def check_869b4067cc8c_50 : Rule := ⟨"本市", [.encourage], .none, "金融机构围绕建筑绿色发展产业链提供绿色信贷、绿色保险、绿色债券、绿色基金等服务，加强绿色金融产品供给"⟩
theorem rule_869b4067cc8c_50 (e : Evidence) (cs : List Claim) :
    review check_869b4067cc8c_50 e cs = .matchesText ↔ applies check_869b4067cc8c_50 e cs :=
  matches_iff check_869b4067cc8c_50 e cs
example : tests check_869b4067cc8c_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第十七条（节选）　本市鼓励志愿者加入志愿服务组织，以组织的方式开展志愿服务活动，提高志愿服务活动的组织化、规范化、专业化水平。
政策表述与事项
-/
def check_1c2eccfbe339_17 : Rule := ⟨"本市", [.encourage], .none, "志愿者加入志愿服务组织，以组织的方式开展志愿服务活动，提高志愿服务活动的组织化、规范化、专业化水平"⟩
theorem rule_1c2eccfbe339_17 (e : Evidence) (cs : List Claim) :
    review check_1c2eccfbe339_17 e cs = .matchesText ↔ applies check_1c2eccfbe339_17 e cs :=
  matches_iff check_1c2eccfbe339_17 e cs
example : tests check_1c2eccfbe339_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第三十四条（节选）　鼓励有关单位向志愿服务组织开放公共资源，为志愿服务组织提供必要的活动场所。
政策表述与事项
-/
def check_1c2eccfbe339_34 : Rule := ⟨"", [.encourage], .none, "有关单位向志愿服务组织开放公共资源，为志愿服务组织提供必要的活动场所"⟩
theorem rule_1c2eccfbe339_34 (e : Evidence) (cs : List Claim) :
    review check_1c2eccfbe339_34 e cs = .matchesText ↔ applies check_1c2eccfbe339_34 e cs :=
  matches_iff check_1c2eccfbe339_34 e cs
example : tests check_1c2eccfbe339_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第三十五条（节选）　本市鼓励、支持志愿者通过提供志愿服务的方式开展新时代文明实践活动，提升公民道德素质、法治观念，培育向上向善的社会风尚。
政策表述与事项
-/
def check_1c2eccfbe339_35 : Rule := ⟨"本市", [.encourage, .support], .none, "志愿者通过提供志愿服务的方式开展新时代文明实践活动，提升公民道德素质、法治观念，培育向上向善的社会风尚"⟩
theorem rule_1c2eccfbe339_35 (e : Evidence) (cs : List Claim) :
    review check_1c2eccfbe339_35 e cs = .matchesText ↔ applies check_1c2eccfbe339_35 e cs :=
  matches_iff check_1c2eccfbe339_35 e cs
example : tests check_1c2eccfbe339_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第四十五条（节选）　本市鼓励和支持开展志愿服务国际交流合作，设立国际志愿服务外派项目，培育志愿服务国际人才，推动志愿者队伍国际化建设，依法维护在境外开展志愿服务活动的志愿者、志愿服务组织的权益。
政策表述与事项
-/
def check_1c2eccfbe339_45 : Rule := ⟨"本市", [.encourage, .support], .none, "开展志愿服务国际交流合作，设立国际志愿服务外派项目，培育志愿服务国际人才，推动志愿者队伍国际化建设，依法维护在境外开展志愿服务活动的志愿者、志愿服务组织的权益"⟩
theorem rule_1c2eccfbe339_45 (e : Evidence) (cs : List Claim) :
    review check_1c2eccfbe339_45 e cs = .matchesText ↔ applies check_1c2eccfbe339_45 e cs :=
  matches_iff check_1c2eccfbe339_45 e cs
example : tests check_1c2eccfbe339_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第九条（节选）　本市鼓励运用新技术、新设备开展房屋建筑使用安全动态监测预警和防范治理，科学研判、高效管控房屋建筑使用安全风险。
政策表述与事项
-/
def check_0358d2cfdd3e_9 : Rule := ⟨"本市", [.encourage], .none, "运用新技术、新设备开展房屋建筑使用安全动态监测预警和防范治理，科学研判、高效管控房屋建筑使用安全风险"⟩
theorem rule_0358d2cfdd3e_9 (e : Evidence) (cs : List Claim) :
    review check_0358d2cfdd3e_9 e cs = .matchesText ↔ applies check_0358d2cfdd3e_9 e cs :=
  matches_iff check_0358d2cfdd3e_9 e cs
example : tests check_0358d2cfdd3e_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第十四条（节选）　鼓励兴办各类技术交易中介服务机构，为技术交易提供场所、技术信息、技术论证、技术评估、技术经纪、技术产权交易、技术招标代理等服务。
政策表述与事项
-/
def check_c045ca4c6261_14 : Rule := ⟨"", [.encourage], .none, "兴办各类技术交易中介服务机构，为技术交易提供场所、技术信息、技术论证、技术评估、技术经纪、技术产权交易、技术招标代理等服务"⟩
theorem rule_c045ca4c6261_14 (e : Evidence) (cs : List Claim) :
    review check_c045ca4c6261_14 e cs = .matchesText ↔ applies check_c045ca4c6261_14 e cs :=
  matches_iff check_c045ca4c6261_14 e cs
example : tests check_c045ca4c6261_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第十四条（节选）　鼓励社会保障卡合作金融机构依托社会保障卡的金融功能，为持卡人提供优惠和便利服务。
政策表述与事项
-/
def check_45d8995b8dcc_14 : Rule := ⟨"", [.encourage], .none, "社会保障卡合作金融机构依托社会保障卡的金融功能，为持卡人提供优惠和便利服务"⟩
theorem rule_45d8995b8dcc_14 (e : Evidence) (cs : List Claim) :
    review check_45d8995b8dcc_14 e cs = .matchesText ↔ applies check_45d8995b8dcc_14 e cs :=
  matches_iff check_45d8995b8dcc_14 e cs
example : tests check_45d8995b8dcc_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第六条（节选）　鼓励行业协会、产业联盟和龙头企业参与制定数字经济国际标准、国家标准、行业标准和地方标准，自主制定数字经济团体标准和企业标准。
政策表述与事项
-/
def check_38d40b066a52_6 : Rule := ⟨"", [.encourage], .none, "行业协会、产业联盟和龙头企业参与制定数字经济国际标准、国家标准、行业标准和地方标准，自主制定数字经济团体标准和企业标准"⟩
theorem rule_38d40b066a52_6 (e : Evidence) (cs : List Claim) :
    review check_38d40b066a52_6 e cs = .matchesText ↔ applies check_38d40b066a52_6 e cs :=
  matches_iff check_38d40b066a52_6 e cs
example : tests check_38d40b066a52_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第十一条（节选）　支持建设车路协同基础设施，推进道路基础设施、交通标志标识的数字化改造和建设，提高路侧单元与道路交通管控设施的融合接入能力。
政策表述与事项
-/
def check_38d40b066a52_11 : Rule := ⟨"", [.support], .none, "建设车路协同基础设施，推进道路基础设施、交通标志标识的数字化改造和建设，提高路侧单元与道路交通管控设施的融合接入能力"⟩
theorem rule_38d40b066a52_11 (e : Evidence) (cs : List Claim) :
    review check_38d40b066a52_11 e cs = .matchesText ↔ applies check_38d40b066a52_11 e cs :=
  matches_iff check_38d40b066a52_11 e cs
example : tests check_38d40b066a52_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第二十一条（节选）　支持市场主体探索数据资产定价机制，推动形成数据资产目录，激发企业在数字经济领域投资动力；
政策表述与事项
-/
def check_38d40b066a52_21 : Rule := ⟨"", [.support], .none, "市场主体探索数据资产定价机制，推动形成数据资产目录，激发企业在数字经济领域投资动力"⟩
theorem rule_38d40b066a52_21 (e : Evidence) (cs : List Claim) :
    review check_38d40b066a52_21 e cs = .matchesText ↔ applies check_38d40b066a52_21 e cs :=
  matches_iff check_38d40b066a52_21 e cs
example : tests check_38d40b066a52_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第二十三条（节选）　支持企业发展数字产业，培育多层次的企业梯队。
政策表述与事项
-/
def check_38d40b066a52_23 : Rule := ⟨"", [.support], .none, "企业发展数字产业，培育多层次的企业梯队"⟩
theorem rule_38d40b066a52_23 (e : Evidence) (cs : List Claim) :
    review check_38d40b066a52_23 e cs = .matchesText ↔ applies check_38d40b066a52_23 e cs :=
  matches_iff check_38d40b066a52_23 e cs
example : tests check_38d40b066a52_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第二十七条（节选）　支持开展自动驾驶全场景运营试验示范，培育推广智能网联汽车、智能公交、无人配送机器人、智能停车、智能车辆维护等新业态。
政策表述与事项
-/
def check_38d40b066a52_27 : Rule := ⟨"", [.support], .none, "开展自动驾驶全场景运营试验示范，培育推广智能网联汽车、智能公交、无人配送机器人、智能停车、智能车辆维护等新业态"⟩
theorem rule_38d40b066a52_27 (e : Evidence) (cs : List Claim) :
    review check_38d40b066a52_27 e cs = .matchesText ↔ applies check_38d40b066a52_27 e cs :=
  matches_iff check_38d40b066a52_27 e cs
example : tests check_38d40b066a52_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第二十八条（节选）　支持建设数字经济产业园区和创新基地，推动重点领域数字产业发展，推动数字产业向园区聚集，培育数字产业集群。
政策表述与事项
-/
def check_38d40b066a52_28 : Rule := ⟨"", [.support], .none, "建设数字经济产业园区和创新基地，推动重点领域数字产业发展，推动数字产业向园区聚集，培育数字产业集群"⟩
theorem rule_38d40b066a52_28 (e : Evidence) (cs : List Claim) :
    review check_38d40b066a52_28 e cs = .matchesText ↔ applies check_38d40b066a52_28 e cs :=
  matches_iff check_38d40b066a52_28 e cs
example : tests check_38d40b066a52_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第二十九条（节选）　支持发展跨境贸易、跨境物流和跨境支付，促进数字证书和电子签名国际互认，构建国际互联网数据专用通道、国际化数据信息专用通道和基于区块链等先进技术的应用支撑平台，推动数字贸易交付、结算便利化。
政策表述与事项
-/
def check_38d40b066a52_29 : Rule := ⟨"", [.support], .none, "发展跨境贸易、跨境物流和跨境支付，促进数字证书和电子签名国际互认，构建国际互联网数据专用通道、国际化数据信息专用通道和基于区块链等先进技术的应用支撑平台，推动数字贸易交付、结算便利化"⟩
theorem rule_38d40b066a52_29 (e : Evidence) (cs : List Claim) :
    review check_38d40b066a52_29 e cs = .matchesText ↔ applies check_38d40b066a52_29 e cs :=
  matches_iff check_38d40b066a52_29 e cs
example : tests check_38d40b066a52_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第三十六条（节选）　鼓励开发智慧博物馆、智慧体育场馆、智慧科技馆，提升数字生活品质。
政策表述与事项
-/
def check_38d40b066a52_36 : Rule := ⟨"", [.encourage], .none, "开发智慧博物馆、智慧体育场馆、智慧科技馆，提升数字生活品质"⟩
theorem rule_38d40b066a52_36 (e : Evidence) (cs : List Claim) :
    review check_38d40b066a52_36 e cs = .matchesText ↔ applies check_38d40b066a52_36 e cs :=
  matches_iff check_38d40b066a52_36 e cs
example : tests check_38d40b066a52_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第五十条（节选）　鼓励平台企业建立争议在线解决机制和渠道，制定并公示争议解决规则。
政策表述与事项
-/
def check_38d40b066a52_50 : Rule := ⟨"", [.encourage], .none, "平台企业建立争议在线解决机制和渠道，制定并公示争议解决规则"⟩
theorem rule_38d40b066a52_50 (e : Evidence) (cs : List Claim) :
    review check_38d40b066a52_50 e cs = .matchesText ↔ applies check_38d40b066a52_50 e cs :=
  matches_iff check_38d40b066a52_50 e cs
example : tests check_38d40b066a52_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第五十七条（节选）　鼓励政府及其有关部门结合实际情况，在法治框架内积极探索数字经济促进措施；
政策表述与事项
-/
def check_38d40b066a52_57 : Rule := ⟨"", [.encourage], .none, "政府及其有关部门结合实际情况，在法治框架内积极探索数字经济促进措施"⟩
theorem rule_38d40b066a52_57 (e : Evidence) (cs : List Claim) :
    review check_38d40b066a52_57 e cs = .matchesText ↔ applies check_38d40b066a52_57 e cs :=
  matches_iff check_38d40b066a52_57 e cs
example : tests check_38d40b066a52_57 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第四十七条（节选）　鼓励互联网信息服务提供者优化信息推荐机制，在重点位置板块积极呈现文明行为促进的相关信息。
政策表述与事项
-/
def check_f169fc7964b5_47 : Rule := ⟨"", [.encourage], .none, "互联网信息服务提供者优化信息推荐机制，在重点位置板块积极呈现文明行为促进的相关信息"⟩
theorem rule_f169fc7964b5_47 (e : Evidence) (cs : List Claim) :
    review check_f169fc7964b5_47 e cs = .matchesText ↔ applies check_f169fc7964b5_47 e cs :=
  matches_iff check_f169fc7964b5_47 e cs
example : tests check_f169fc7964b5_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第四十八条（节选）　鼓励在飞机、火车、长途客车等公共交通工具上采取播放音视频、发放宣传资料等方式，对文明行为规范进行宣传。
政策表述与事项
-/
def check_f169fc7964b5_48 : Rule := ⟨"", [.encourage], .none, "在飞机、火车、长途客车等公共交通工具上采取播放音视频、发放宣传资料等方式，对文明行为规范进行宣传"⟩
theorem rule_f169fc7964b5_48 (e : Evidence) (cs : List Claim) :
    review check_f169fc7964b5_48 e cs = .matchesText ↔ applies check_f169fc7964b5_48 e cs :=
  matches_iff check_f169fc7964b5_48 e cs
example : tests check_f169fc7964b5_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第十七条（节选）　鼓励保险机构完善和创新旅游保险产品和服务，开发面向旅游者和旅游经营者的旅游综合保险产品。
政策表述与事项
-/
def check_4c578a87a59e_17 : Rule := ⟨"", [.encourage], .none, "保险机构完善和创新旅游保险产品和服务，开发面向旅游者和旅游经营者的旅游综合保险产品"⟩
theorem rule_4c578a87a59e_17 (e : Evidence) (cs : List Claim) :
    review check_4c578a87a59e_17 e cs = .matchesText ↔ applies check_4c578a87a59e_17 e cs :=
  matches_iff check_4c578a87a59e_17 e cs
example : tests check_4c578a87a59e_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第三十二条（节选）　鼓励景区聘请专家学者和社会知名人士担任讲解员，开办专题讲座，提升景区文化品质。
政策表述与事项
-/
def check_4c578a87a59e_32 : Rule := ⟨"", [.encourage], .none, "景区聘请专家学者和社会知名人士担任讲解员，开办专题讲座，提升景区文化品质"⟩
theorem rule_4c578a87a59e_32 (e : Evidence) (cs : List Claim) :
    review check_4c578a87a59e_32 e cs = .matchesText ↔ applies check_4c578a87a59e_32 e cs :=
  matches_iff check_4c578a87a59e_32 e cs
example : tests check_4c578a87a59e_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第六十五条（节选）　支持消费者组织定期发布旅游者对本市旅游市场的投诉情况、旅游者体验报告和对旅游者的消费提示，对旅游经营者的经营行为进行点评、对违法行为进行曝光，发挥社会监督作用。
政策表述与事项
-/
def check_4c578a87a59e_65 : Rule := ⟨"", [.support], .none, "消费者组织定期发布旅游者对本市旅游市场的投诉情况、旅游者体验报告和对旅游者的消费提示，对旅游经营者的经营行为进行点评、对违法行为进行曝光，发挥社会监督作用"⟩
theorem rule_4c578a87a59e_65 (e : Evidence) (cs : List Claim) :
    review check_4c578a87a59e_65 e cs = .matchesText ↔ applies check_4c578a87a59e_65 e cs :=
  matches_iff check_4c578a87a59e_65 e cs
example : tests check_4c578a87a59e_65 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第三十四条（节选）　本市支持儿童读物、工具书以及医学、历史、音乐、技能等领域的盲文、有声出版物出版，满足视力障碍者的需要。
政策表述与事项
-/
def check_79c697495497_34 : Rule := ⟨"本市", [.support], .none, "儿童读物、工具书以及医学、历史、音乐、技能等领域的盲文、有声出版物出版，满足视力障碍者的需要"⟩
theorem rule_79c697495497_34 (e : Evidence) (cs : List Claim) :
    review check_79c697495497_34 e cs = .matchesText ↔ applies check_79c697495497_34 e cs :=
  matches_iff check_79c697495497_34 e cs
example : tests check_79c697495497_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第十条（节选）　鼓励共同生活的其他成年家庭成员学习家庭教育知识，参加家庭教育指导和实践活动，共同构建文明、和睦的家庭关系。
政策表述与事项
-/
def check_1885527c062b_10 : Rule := ⟨"", [.encourage], .none, "共同生活的其他成年家庭成员学习家庭教育知识，参加家庭教育指导和实践活动，共同构建文明、和睦的家庭关系"⟩
theorem rule_1885527c062b_10 (e : Evidence) (cs : List Claim) :
    review check_1885527c062b_10 e cs = .matchesText ↔ applies check_1885527c062b_10 e cs :=
  matches_iff check_1885527c062b_10 e cs
example : tests check_1885527c062b_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第五十条（节选）　鼓励有条件的儿童福利机构、未成年人救助保护机构拓展社会服务功能，发挥场地、资源等优势，为残疾未成年人、困境未成年人等提供康复训练、托养照料、家庭教育指导等社会化服务。
政策表述与资格
-/
def check_1885527c062b_50 : Rule := ⟨"", [.encourage], .qualification "有条件的", "儿童福利机构、未成年人救助保护机构拓展社会服务功能，发挥场地、资源等优势，为残疾未成年人、困境未成年人等提供康复训练、托养照料、家庭教育指导等社会化服务"⟩
theorem rule_1885527c062b_50 (e : Evidence) (cs : List Claim) :
    review check_1885527c062b_50 e cs = .matchesText ↔ applies check_1885527c062b_50 e cs :=
  matches_iff check_1885527c062b_50 e cs
example : tests check_1885527c062b_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第七条（节选）　本市鼓励用于保障城市运行的车辆、大型场站内的非道路移动机械使用新能源，采取措施逐步淘汰高排放机动车和非道路移动机械。
政策表述与事项
-/
def check_bb673a918136_7 : Rule := ⟨"本市", [.encourage], .none, "用于保障城市运行的车辆、大型场站内的非道路移动机械使用新能源，采取措施逐步淘汰高排放机动车和非道路移动机械"⟩
theorem rule_bb673a918136_7 (e : Evidence) (cs : List Claim) :
    review check_bb673a918136_7 e cs = .matchesText ↔ applies check_bb673a918136_7 e cs :=
  matches_iff check_bb673a918136_7 e cs
example : tests check_bb673a918136_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第三十一条（节选）　本市鼓励工业企业进行技术改造，推行清洁生产，采用先进的废水处理技术，减少水污染物排放量。
政策表述与事项
-/
def check_c07088b7d566_31 : Rule := ⟨"本市", [.encourage], .none, "工业企业进行技术改造，推行清洁生产，采用先进的废水处理技术，减少水污染物排放量"⟩
theorem rule_c07088b7d566_31 (e : Evidence) (cs : List Claim) :
    review check_c07088b7d566_31 e cs = .matchesText ↔ applies check_c07088b7d566_31 e cs :=
  matches_iff check_c07088b7d566_31 e cs
example : tests check_c07088b7d566_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第七条（节选）　本市鼓励利用社会资本，通过市场化运作等方式，推动多元主体参与流域治理。
政策表述与事项
-/
def check_a1d28a3cc3d7_7 : Rule := ⟨"本市", [.encourage], .none, "利用社会资本，通过市场化运作等方式，推动多元主体参与流域治理"⟩
theorem rule_a1d28a3cc3d7_7 (e : Evidence) (cs : List Claim) :
    review check_a1d28a3cc3d7_7 e cs = .matchesText ↔ applies check_a1d28a3cc3d7_7 e cs :=
  matches_iff check_a1d28a3cc3d7_7 e cs
example : tests check_a1d28a3cc3d7_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第四十二条（节选）　鼓励流域工业企业进行技术改造，推行清洁生产，采用先进的废水处理技术，减少污染物排放。
政策表述与事项
-/
def check_a1d28a3cc3d7_42 : Rule := ⟨"", [.encourage], .none, "流域工业企业进行技术改造，推行清洁生产，采用先进的废水处理技术，减少污染物排放"⟩
theorem rule_a1d28a3cc3d7_42 (e : Evidence) (cs : List Claim) :
    review check_a1d28a3cc3d7_42 e cs = .matchesText ↔ applies check_a1d28a3cc3d7_42 e cs :=
  matches_iff check_a1d28a3cc3d7_42 e cs
example : tests check_a1d28a3cc3d7_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第十条（节选）　本市鼓励和支持河湖保护管理领域科学技术的研究和应用，提高河湖保护管理的精细化、智能化水平。
政策表述与事项
-/
def check_67ba9cb96090_10 : Rule := ⟨"本市", [.encourage, .support], .none, "河湖保护管理领域科学技术的研究和应用，提高河湖保护管理的精细化、智能化水平"⟩
theorem rule_67ba9cb96090_10 (e : Evidence) (cs : List Claim) :
    review check_67ba9cb96090_10 e cs = .matchesText ↔ applies check_67ba9cb96090_10 e cs :=
  matches_iff check_67ba9cb96090_10 e cs
example : tests check_67ba9cb96090_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第六条（节选）　本市鼓励测绘科学技术的创新和进步，采用先进的技术和设备，提高测绘水平。
政策表述与事项
-/
def check_c48ba73bd3a9_6 : Rule := ⟨"本市", [.encourage], .none, "测绘科学技术的创新和进步，采用先进的技术和设备，提高测绘水平"⟩
theorem rule_c48ba73bd3a9_6 (e : Evidence) (cs : List Claim) :
    review check_c48ba73bd3a9_6 e cs = .matchesText ↔ applies check_c48ba73bd3a9_6 e cs :=
  matches_iff check_c48ba73bd3a9_6 e cs
example : tests check_c48ba73bd3a9_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第六十九条（节选）　鼓励单位和村民委员会、居民委员会建立志愿消防队等多种形式的消防组织，开展群众性自防自救工作。
政策表述与事项
-/
def check_e9ae54ac125c_69 : Rule := ⟨"", [.encourage], .none, "单位和村民委员会、居民委员会建立志愿消防队等多种形式的消防组织，开展群众性自防自救工作"⟩
theorem rule_e9ae54ac125c_69 (e : Evidence) (cs : List Claim) :
    review check_e9ae54ac125c_69 e cs = .matchesText ↔ applies check_e9ae54ac125c_69 e cs :=
  matches_iff check_e9ae54ac125c_69 e cs
example : tests check_e9ae54ac125c_69 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第六条（节选）　鼓励国家工作人员、现役军人和高等学校在校学生率先献血，为全社会做表率。
政策表述与事项
-/
def check_04091771d681_6 : Rule := ⟨"", [.encourage], .none, "国家工作人员、现役军人和高等学校在校学生率先献血，为全社会做表率"⟩
theorem rule_04091771d681_6 (e : Evidence) (cs : List Claim) :
    review check_04091771d681_6 e cs = .matchesText ↔ applies check_04091771d681_6 e cs :=
  matches_iff check_04091771d681_6 e cs
example : tests check_04091771d681_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
