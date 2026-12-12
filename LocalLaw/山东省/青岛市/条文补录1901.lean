import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第十五条（节选）　鼓励中小企业在符合规划的前提下，通过厂房加层、厂区改造、内部用地整理等途径提高土地利用率。
政策表述与事项
-/
def check_a7b60cb15b17_15 : Rule := ⟨"", [.encourage], .none, "中小企业在符合规划的前提下，通过厂房加层、厂区改造、内部用地整理等途径提高土地利用率"⟩
theorem rule_a7b60cb15b17_15 (e : Evidence) (cs : List Claim) :
    review check_a7b60cb15b17_15 e cs = .matchesText ↔ applies check_a7b60cb15b17_15 e cs :=
  matches_iff check_a7b60cb15b17_15 e cs
example : tests check_a7b60cb15b17_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第二十一条（节选）　鼓励中小企业自主创新，研发拥有自主知识产权的技术和产品。
政策表述与事项
-/
def check_a7b60cb15b17_21 : Rule := ⟨"", [.encourage], .none, "中小企业自主创新，研发拥有自主知识产权的技术和产品"⟩
theorem rule_a7b60cb15b17_21 (e : Evidence) (cs : List Claim) :
    review check_a7b60cb15b17_21 e cs = .matchesText ↔ applies check_a7b60cb15b17_21 e cs :=
  matches_iff check_a7b60cb15b17_21 e cs
example : tests check_a7b60cb15b17_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第三十三条（节选）　支持保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品，发挥保险增加信用、分散风险作用。
政策表述与事项
-/
def check_a7b60cb15b17_33 : Rule := ⟨"", [.support], .none, "保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品，发挥保险增加信用、分散风险作用"⟩
theorem rule_a7b60cb15b17_33 (e : Evidence) (cs : List Claim) :
    review check_a7b60cb15b17_33 e cs = .matchesText ↔ applies check_a7b60cb15b17_33 e cs :=
  matches_iff check_a7b60cb15b17_33 e cs
example : tests check_a7b60cb15b17_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第三十八条（节选）　鼓励大型企业通过协作配套、协同创新、共建载体、资源共享等形式，带动和促进中小企业发展。
政策表述与事项
-/
def check_a7b60cb15b17_38 : Rule := ⟨"", [.encourage], .none, "大型企业通过协作配套、协同创新、共建载体、资源共享等形式，带动和促进中小企业发展"⟩
theorem rule_a7b60cb15b17_38 (e : Evidence) (cs : List Claim) :
    review check_a7b60cb15b17_38 e cs = .matchesText ↔ applies check_a7b60cb15b17_38 e cs :=
  matches_iff check_a7b60cb15b17_38 e cs
example : tests check_a7b60cb15b17_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第三十九条（节选）　鼓励中小企业规范内部知识产权管理，提升保护和运用知识产权的能力。
政策表述与事项
-/
def check_a7b60cb15b17_39 : Rule := ⟨"", [.encourage], .none, "中小企业规范内部知识产权管理，提升保护和运用知识产权的能力"⟩
theorem rule_a7b60cb15b17_39 (e : Evidence) (cs : List Claim) :
    review check_a7b60cb15b17_39 e cs = .matchesText ↔ applies check_a7b60cb15b17_39 e cs :=
  matches_iff check_a7b60cb15b17_39 e cs
example : tests check_a7b60cb15b17_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第十一条（节选）　支持普通高等学校、职业学校（含技工院校，下同）根据国家战略和本地产业发展规划，优化学科建设和专业设置，完善产学研融合、多学科交叉的人才培养模式，系统培养高素质技术技能人才。
政策表述与事项
-/
def check_e801fdbc44eb_11 : Rule := ⟨"", [.support], .none, "普通高等学校、职业学校（含技工院校，下同）根据国家战略和本地产业发展规划，优化学科建设和专业设置，完善产学研融合、多学科交叉的人才培养模式，系统培养高素质技术技能人才"⟩
theorem rule_e801fdbc44eb_11 (e : Evidence) (cs : List Claim) :
    review check_e801fdbc44eb_11 e cs = .matchesText ↔ applies check_e801fdbc44eb_11 e cs :=
  matches_iff check_e801fdbc44eb_11 e cs
example : tests check_e801fdbc44eb_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第十九条（节选）　支持企业制定技能人才中长期发展规划、产业工人职业生涯指导计划，拓展完善产业工人职业发展通道。
政策表述与事项
-/
def check_e801fdbc44eb_19 : Rule := ⟨"", [.support], .none, "企业制定技能人才中长期发展规划、产业工人职业生涯指导计划，拓展完善产业工人职业发展通道"⟩
theorem rule_e801fdbc44eb_19 (e : Evidence) (cs : List Claim) :
    review check_e801fdbc44eb_19 e cs = .matchesText ↔ applies check_e801fdbc44eb_19 e cs :=
  matches_iff check_e801fdbc44eb_19 e cs
example : tests check_e801fdbc44eb_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第二十五条（节选）　鼓励企业对产业工人中的高技能人才，在学习进修、岗位聘任、职务职级晋升、评优评奖、科研项目申报等方面，比照相应层级专业技术人员给予同等待遇。
政策表述与事项
-/
def check_e801fdbc44eb_25 : Rule := ⟨"", [.encourage], .none, "企业对产业工人中的高技能人才，在学习进修、岗位聘任、职务职级晋升、评优评奖、科研项目申报等方面，比照相应层级专业技术人员给予同等待遇"⟩
theorem rule_e801fdbc44eb_25 (e : Evidence) (cs : List Claim) :
    review check_e801fdbc44eb_25 e cs = .matchesText ↔ applies check_e801fdbc44eb_25 e cs :=
  matches_iff check_e801fdbc44eb_25 e cs
example : tests check_e801fdbc44eb_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第十二条（节选）　支持企业建设各类工业互联网平台和供应链数字化平台，加强与产业供应链上下游的协同合作。
政策表述与事项
-/
def check_b9ee649dd88f_12 : Rule := ⟨"", [.support], .none, "企业建设各类工业互联网平台和供应链数字化平台，加强与产业供应链上下游的协同合作"⟩
theorem rule_b9ee649dd88f_12 (e : Evidence) (cs : List Claim) :
    review check_b9ee649dd88f_12 e cs = .matchesText ↔ applies check_b9ee649dd88f_12 e cs :=
  matches_iff check_b9ee649dd88f_12 e cs
example : tests check_b9ee649dd88f_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第二十条（节选）　鼓励和支持科研院校、法律服务机构及行业协会商会共建法律查明机制，建立域外法律数据库、专家库和案例库等,为市场主体提供域外法律查明服务。
政策表述与事项
-/
def check_b9ee649dd88f_20 : Rule := ⟨"", [.encourage, .support], .none, "科研院校、法律服务机构及行业协会商会共建法律查明机制，建立域外法律数据库、专家库和案例库等,为市场主体提供域外法律查明服务"⟩
theorem rule_b9ee649dd88f_20 (e : Evidence) (cs : List Claim) :
    review check_b9ee649dd88f_20 e cs = .matchesText ↔ applies check_b9ee649dd88f_20 e cs :=
  matches_iff check_b9ee649dd88f_20 e cs
example : tests check_b9ee649dd88f_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第六条（节选）　鼓励国内外投资者按照国家有关法律、法规的规定，投资建设供热设施和从事供热生产经营活动。
政策表述与事项
-/
def check_9ebeece0cf03_6 : Rule := ⟨"", [.encourage], .none, "国内外投资者按照国家有关法律、法规的规定，投资建设供热设施和从事供热生产经营活动"⟩
theorem rule_9ebeece0cf03_6 (e : Evidence) (cs : List Claim) :
    review check_9ebeece0cf03_6 e cs = .matchesText ↔ applies check_9ebeece0cf03_6 e cs :=
  matches_iff check_9ebeece0cf03_6 e cs
example : tests check_9ebeece0cf03_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第八条（节选）　倡导合理用车、绿色低碳出行。
政策表述与事项
-/
def check_709e18a77cb9_8 : Rule := ⟨"", [.advocate], .none, "合理用车、绿色低碳出行"⟩
theorem rule_709e18a77cb9_8 (e : Evidence) (cs : List Claim) :
    review check_709e18a77cb9_8 e cs = .matchesText ↔ applies check_709e18a77cb9_8 e cs :=
  matches_iff check_709e18a77cb9_8 e cs
example : tests check_709e18a77cb9_8 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第八条（节选）　鼓励社会力量参与建设和管理全民健身场地设施，组织全民健身活动，为全民健身提供产品和服务，对全民健身事业进行捐赠或者赞助。
政策表述与事项
-/
def check_ee8c890a4a03_8 : Rule := ⟨"", [.encourage], .none, "社会力量参与建设和管理全民健身场地设施，组织全民健身活动，为全民健身提供产品和服务，对全民健身事业进行捐赠或者赞助"⟩
theorem rule_ee8c890a4a03_8 (e : Evidence) (cs : List Claim) :
    review check_ee8c890a4a03_8 e cs = .matchesText ↔ applies check_ee8c890a4a03_8 e cs :=
  matches_iff check_ee8c890a4a03_8 e cs
example : tests check_ee8c890a4a03_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第三十条（节选）　鼓励发掘、收集、整理、宣传和利用与建筑有关的历史事件、典故和传统艺术、民俗等非物质文化遗产，促进文旅商相融合。
政策表述与事项
-/
def check_be1e75f810e4_30 : Rule := ⟨"", [.encourage], .none, "发掘、收集、整理、宣传和利用与建筑有关的历史事件、典故和传统艺术、民俗等非物质文化遗产，促进文旅商相融合"⟩
theorem rule_be1e75f810e4_30 (e : Evidence) (cs : List Claim) :
    review check_be1e75f810e4_30 e cs = .matchesText ↔ applies check_be1e75f810e4_30 e cs :=
  matches_iff check_be1e75f810e4_30 e cs
example : tests check_be1e75f810e4_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第三十六条（节选）　鼓励、引导社会资本参与历史建筑和传统风貌建筑的保护利用，按照市场化原则拓展资金渠道。
政策表述与事项
-/
def check_be1e75f810e4_36 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与历史建筑和传统风貌建筑的保护利用，按照市场化原则拓展资金渠道"⟩
theorem rule_be1e75f810e4_36 (e : Evidence) (cs : List Claim) :
    review check_be1e75f810e4_36 e cs = .matchesText ↔ applies check_be1e75f810e4_36 e cs :=
  matches_iff check_be1e75f810e4_36 e cs
example : tests check_be1e75f810e4_36 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第七条（节选）　鼓励经营主体发挥品牌建设主体作用，制定品牌战略规划，加大品牌建设投入，建立品牌培育管理体系，培育具有市场竞争优势的产品（服务）品牌、企业品牌。
政策表述与事项
-/
def check_c76aa3e69189_7 : Rule := ⟨"", [.encourage], .none, "经营主体发挥品牌建设主体作用，制定品牌战略规划，加大品牌建设投入，建立品牌培育管理体系，培育具有市场竞争优势的产品（服务）品牌、企业品牌"⟩
theorem rule_c76aa3e69189_7 (e : Evidence) (cs : List Claim) :
    review check_c76aa3e69189_7 e cs = .matchesText ↔ applies check_c76aa3e69189_7 e cs :=
  matches_iff check_c76aa3e69189_7 e cs
example : tests check_c76aa3e69189_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第十四条（节选）　鼓励大型企业通过协作配套、协同创新、共建载体、资源共享等方式，带动和促进中小企业品牌建设。
政策表述与事项
-/
def check_c76aa3e69189_14 : Rule := ⟨"", [.encourage], .none, "大型企业通过协作配套、协同创新、共建载体、资源共享等方式，带动和促进中小企业品牌建设"⟩
theorem rule_c76aa3e69189_14 (e : Evidence) (cs : List Claim) :
    review check_c76aa3e69189_14 e cs = .matchesText ↔ applies check_c76aa3e69189_14 e cs :=
  matches_iff check_c76aa3e69189_14 e cs
example : tests check_c76aa3e69189_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第十六条（节选）　支持产业基地、重点园区、专业市场等联合开展品牌创建，培育形成技术质量优势突出、产业链融通发展的产业集群品牌。
政策表述与事项
-/
def check_c76aa3e69189_16 : Rule := ⟨"", [.support], .none, "产业基地、重点园区、专业市场等联合开展品牌创建，培育形成技术质量优势突出、产业链融通发展的产业集群品牌"⟩
theorem rule_c76aa3e69189_16 (e : Evidence) (cs : List Claim) :
    review check_c76aa3e69189_16 e cs = .matchesText ↔ applies check_c76aa3e69189_16 e cs :=
  matches_iff check_c76aa3e69189_16 e cs
example : tests check_c76aa3e69189_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第二十条（节选）　鼓励经营主体加强科技创新，掌握核心技术，拥有自主可控知识产权，推动科技创新与品牌建设融合发展，提升品牌科技含量。
政策表述与事项
-/
def check_c76aa3e69189_20 : Rule := ⟨"", [.encourage], .none, "经营主体加强科技创新，掌握核心技术，拥有自主可控知识产权，推动科技创新与品牌建设融合发展，提升品牌科技含量"⟩
theorem rule_c76aa3e69189_20 (e : Evidence) (cs : List Claim) :
    review check_c76aa3e69189_20 e cs = .matchesText ↔ applies check_c76aa3e69189_20 e cs :=
  matches_iff check_c76aa3e69189_20 e cs
example : tests check_c76aa3e69189_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第二十二条（节选）　鼓励经营主体挖掘中华优秀传统文化、非物质文化遗产、节庆文化、地域文化价值内涵，将其融入品牌建设，持续增加品牌文化价值。
政策表述与事项
-/
def check_c76aa3e69189_22 : Rule := ⟨"", [.encourage], .none, "经营主体挖掘中华优秀传统文化、非物质文化遗产、节庆文化、地域文化价值内涵，将其融入品牌建设，持续增加品牌文化价值"⟩
theorem rule_c76aa3e69189_22 (e : Evidence) (cs : List Claim) :
    review check_c76aa3e69189_22 e cs = .matchesText ↔ applies check_c76aa3e69189_22 e cs :=
  matches_iff check_c76aa3e69189_22 e cs
example : tests check_c76aa3e69189_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第二十三条（节选）　鼓励经营主体创新品牌营销业态，拓展品牌体验场景，参加国内外品牌展览展销、合作交流等活动，加大品牌宣传和推广力度。
政策表述与事项
-/
def check_c76aa3e69189_23 : Rule := ⟨"", [.encourage], .none, "经营主体创新品牌营销业态，拓展品牌体验场景，参加国内外品牌展览展销、合作交流等活动，加大品牌宣传和推广力度"⟩
theorem rule_c76aa3e69189_23 (e : Evidence) (cs : List Claim) :
    review check_c76aa3e69189_23 e cs = .matchesText ↔ applies check_c76aa3e69189_23 e cs :=
  matches_iff check_c76aa3e69189_23 e cs
example : tests check_c76aa3e69189_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第三十二条（节选）　鼓励高等学校、科研机构、行业协会商会等加强品牌理论、价值评价研究，建立健全品牌价值评价标准，推动品牌价值评价和结果应用。
政策表述与事项
-/
def check_c76aa3e69189_32 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构、行业协会商会等加强品牌理论、价值评价研究，建立健全品牌价值评价标准，推动品牌价值评价和结果应用"⟩
theorem rule_c76aa3e69189_32 (e : Evidence) (cs : List Claim) :
    review check_c76aa3e69189_32 e cs = .matchesText ↔ applies check_c76aa3e69189_32 e cs :=
  matches_iff check_c76aa3e69189_32 e cs
example : tests check_c76aa3e69189_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第二十一条（节选）　鼓励和支持经营者通过直营、特许等方式发展连锁经营，实现商品流通的规模化、规范化经营。
政策表述与事项
-/
def check_6334d38d8d0a_21 : Rule := ⟨"", [.encourage, .support], .none, "经营者通过直营、特许等方式发展连锁经营，实现商品流通的规模化、规范化经营"⟩
theorem rule_6334d38d8d0a_21 (e : Evidence) (cs : List Claim) :
    review check_6334d38d8d0a_21 e cs = .matchesText ↔ applies check_6334d38d8d0a_21 e cs :=
  matches_iff check_6334d38d8d0a_21 e cs
example : tests check_6334d38d8d0a_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第七条（节选）　鼓励、支持地下管线科学技术研究和创新，推广应用地下管线新技术、新材料和新工艺,推进地下管线数字化、智能化管理和应用。
政策表述与事项
-/
def check_73108cbece54_7 : Rule := ⟨"", [.encourage, .support], .none, "地下管线科学技术研究和创新，推广应用地下管线新技术、新材料和新工艺,推进地下管线数字化、智能化管理和应用"⟩
theorem rule_73108cbece54_7 (e : Evidence) (cs : List Claim) :
    review check_73108cbece54_7 e cs = .matchesText ↔ applies check_73108cbece54_7 e cs :=
  matches_iff check_73108cbece54_7 e cs
example : tests check_73108cbece54_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第四条（节选）　鼓励开发绿色建筑和装配式建筑，突出建筑使用功能以及节能、节水、节地、节材和环保。
政策表述与事项
-/
def check_3758a3a7b6e2_4 : Rule := ⟨"", [.encourage], .none, "开发绿色建筑和装配式建筑，突出建筑使用功能以及节能、节水、节地、节材和环保"⟩
theorem rule_3758a3a7b6e2_4 (e : Evidence) (cs : List Claim) :
    review check_3758a3a7b6e2_4 e cs = .matchesText ↔ applies check_3758a3a7b6e2_4 e cs :=
  matches_iff check_3758a3a7b6e2_4 e cs
example : tests check_3758a3a7b6e2_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第七条（节选）　鼓励组织和个人以捐助、志愿服务或者提出意见、建议等方式，参与、监督城市风貌保护。
政策表述与事项
-/
def check_f8e0212388ad_7 : Rule := ⟨"", [.encourage], .none, "组织和个人以捐助、志愿服务或者提出意见、建议等方式，参与、监督城市风貌保护"⟩
theorem rule_f8e0212388ad_7 (e : Evidence) (cs : List Claim) :
    review check_f8e0212388ad_7 e cs = .matchesText ↔ applies check_f8e0212388ad_7 e cs :=
  matches_iff check_f8e0212388ad_7 e cs
example : tests check_f8e0212388ad_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第五条（节选）　鼓励采取特许经营、政府购买服务等多种形式，吸引社会资金参与投资、建设和运营排水设施。
政策表述与事项
-/
def check_4b3429cc2146_5 : Rule := ⟨"", [.encourage], .none, "采取特许经营、政府购买服务等多种形式，吸引社会资金参与投资、建设和运营排水设施"⟩
theorem rule_4b3429cc2146_5 (e : Evidence) (cs : List Claim) :
    review check_4b3429cc2146_5 e cs = .matchesText ↔ applies check_4b3429cc2146_5 e cs :=
  matches_iff check_4b3429cc2146_5 e cs
example : tests check_4b3429cc2146_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第三十六条（节选）　鼓励大型企业集团、连锁经营企业在遴选供应商和合作方时，综合考核供应商和合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况，带动上下游生产经营单位提升安全生产管理水平。
政策表述与事项
-/
def check_95956739203e_36 : Rule := ⟨"", [.encourage], .none, "大型企业集团、连锁经营企业在遴选供应商和合作方时，综合考核供应商和合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况，带动上下游生产经营单位提升安全生产管理水平"⟩
theorem rule_95956739203e_36 (e : Evidence) (cs : List Claim) :
    review check_95956739203e_36 e cs = .matchesText ↔ applies check_95956739203e_36 e cs :=
  matches_iff check_95956739203e_36 e cs
example : tests check_95956739203e_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第三十四条（节选）　鼓励和支持非公有制企业、集体经济组织等单位建立健全内部审计制度，开展内部审计工作。
政策表述与事项
-/
def check_f4da8b1917eb_34 : Rule := ⟨"", [.encourage, .support], .none, "非公有制企业、集体经济组织等单位建立健全内部审计制度，开展内部审计工作"⟩
theorem rule_f4da8b1917eb_34 (e : Evidence) (cs : List Claim) :
    review check_f4da8b1917eb_34 e cs = .matchesText ↔ applies check_f4da8b1917eb_34 e cs :=
  matches_iff check_f4da8b1917eb_34 e cs
example : tests check_f4da8b1917eb_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第二十一条（节选）　鼓励高等院校、科研机构、建筑废弃物资源化利用企业开展建筑废弃物资源化利用科学研究和技术合作，参与相关行业标准、国家标准的制定，推广建筑废弃物资源化利用新技术、新工艺、新材料、新设备。
政策表述与事项
-/
def check_47a0a6bebe7d_21 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构、建筑废弃物资源化利用企业开展建筑废弃物资源化利用科学研究和技术合作，参与相关行业标准、国家标准的制定，推广建筑废弃物资源化利用新技术、新工艺、新材料、新设备"⟩
theorem rule_47a0a6bebe7d_21 (e : Evidence) (cs : List Claim) :
    review check_47a0a6bebe7d_21 e cs = .matchesText ↔ applies check_47a0a6bebe7d_21 e cs :=
  matches_iff check_47a0a6bebe7d_21 e cs
example : tests check_47a0a6bebe7d_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第二十二条（节选）　鼓励和支持行业协会在建筑废弃物资源化利用中发挥技术指导和服务作用，推动和规范建筑废弃物资源化利用工作的发展。
政策表述与事项
-/
def check_47a0a6bebe7d_22 : Rule := ⟨"", [.encourage, .support], .none, "行业协会在建筑废弃物资源化利用中发挥技术指导和服务作用，推动和规范建筑废弃物资源化利用工作的发展"⟩
theorem rule_47a0a6bebe7d_22 (e : Evidence) (cs : List Claim) :
    review check_47a0a6bebe7d_22 e cs = .matchesText ↔ applies check_47a0a6bebe7d_22 e cs :=
  matches_iff check_47a0a6bebe7d_22 e cs
example : tests check_47a0a6bebe7d_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第二十六条（节选）　鼓励、支持、引导单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为宣传。
政策表述与事项
-/
def check_4d9f38e8a458_26 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为宣传"⟩
theorem rule_4d9f38e8a458_26 (e : Evidence) (cs : List Claim) :
    review check_4d9f38e8a458_26 e cs = .matchesText ↔ applies check_4d9f38e8a458_26 e cs :=
  matches_iff check_4d9f38e8a458_26 e cs
example : tests check_4d9f38e8a458_26 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第十九条（节选）　鼓励在符合国土空间规划、依法严格保护的前提下，合理利用自然保护区、风景名胜区、森林公园等自然生态资源，开发森林康养、生态观光、自然教育等生态旅游项目和产品。
政策表述与事项
-/
def check_bf7935d78eee_19 : Rule := ⟨"", [.encourage], .none, "在符合国土空间规划、依法严格保护的前提下，合理利用自然保护区、风景名胜区、森林公园等自然生态资源，开发森林康养、生态观光、自然教育等生态旅游项目和产品"⟩
theorem rule_bf7935d78eee_19 (e : Evidence) (cs : List Claim) :
    review check_bf7935d78eee_19 e cs = .matchesText ↔ applies check_bf7935d78eee_19 e cs :=
  matches_iff check_bf7935d78eee_19 e cs
example : tests check_bf7935d78eee_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第二十一条（节选）　鼓励发展旅游演艺、庭院演艺、海洋主题演出等，培育具有地域文化特色的演艺品牌。
政策表述与事项
-/
def check_bf7935d78eee_21 : Rule := ⟨"", [.encourage], .none, "发展旅游演艺、庭院演艺、海洋主题演出等，培育具有地域文化特色的演艺品牌"⟩
theorem rule_bf7935d78eee_21 (e : Evidence) (cs : List Claim) :
    review check_bf7935d78eee_21 e cs = .matchesText ↔ applies check_bf7935d78eee_21 e cs :=
  matches_iff check_bf7935d78eee_21 e cs
example : tests check_bf7935d78eee_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第五十一条（节选）　鼓励海上旅游经营者集约化联合运营，开发串联海岸、海域、海岛和沿海主要景点的海上旅游线路，推动海上旅游统一码头、统一航线、统一售票、统一结算、统一运营。
政策表述与事项
-/
def check_bf7935d78eee_51 : Rule := ⟨"", [.encourage], .none, "海上旅游经营者集约化联合运营，开发串联海岸、海域、海岛和沿海主要景点的海上旅游线路，推动海上旅游统一码头、统一航线、统一售票、统一结算、统一运营"⟩
theorem rule_bf7935d78eee_51 (e : Evidence) (cs : List Claim) :
    review check_bf7935d78eee_51 e cs = .matchesText ↔ applies check_bf7935d78eee_51 e cs :=
  matches_iff check_bf7935d78eee_51 e cs
example : tests check_bf7935d78eee_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第四十五条（节选）　支持客运经营单位按照一定比例配备无障碍出租车，市、区（市）人民政府给予补贴。
政策表述与事项
-/
def check_99d386e0fb91_45 : Rule := ⟨"", [.support], .none, "客运经营单位按照一定比例配备无障碍出租车，市、区（市）人民政府给予补贴"⟩
theorem rule_99d386e0fb91_45 (e : Evidence) (cs : List Claim) :
    review check_99d386e0fb91_45 e cs = .matchesText ↔ applies check_99d386e0fb91_45 e cs :=
  matches_iff check_99d386e0fb91_45 e cs
example : tests check_99d386e0fb91_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第三十五条（节选）　鼓励对民用建筑的屋顶、墙面等部位实施绿化，降低建筑能耗。
政策表述与事项
-/
def check_f571ba7bf12b_35 : Rule := ⟨"", [.encourage], .none, "对民用建筑的屋顶、墙面等部位实施绿化，降低建筑能耗"⟩
theorem rule_f571ba7bf12b_35 (e : Evidence) (cs : List Claim) :
    review check_f571ba7bf12b_35 e cs = .matchesText ↔ applies check_f571ba7bf12b_35 e cs :=
  matches_iff check_f571ba7bf12b_35 e cs
example : tests check_f571ba7bf12b_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第三十五条（节选）　支持通过退围还海、退养还滩、退耕还湿等方式，保护与修复滨海湿地。
政策表述与方式
-/
def check_c4af96de9cfd_35 : Rule := ⟨"", [.support], .method "通过退围还海、退养还滩、退耕还湿等方式", "保护与修复滨海湿地"⟩
theorem rule_c4af96de9cfd_35 (e : Evidence) (cs : List Claim) :
    review check_c4af96de9cfd_35 e cs = .matchesText ↔ applies check_c4af96de9cfd_35 e cs :=
  matches_iff check_c4af96de9cfd_35 e cs
example : tests check_c4af96de9cfd_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第二十九条（节选）　鼓励海洋牧场经营者在海洋牧场内开展多营养层级综合生态养殖，充分利用海洋牧场空间，提升绿色发展水平。
政策表述与事项
-/
def check_639bd327ba7c_29 : Rule := ⟨"", [.encourage], .none, "海洋牧场经营者在海洋牧场内开展多营养层级综合生态养殖，充分利用海洋牧场空间，提升绿色发展水平"⟩
theorem rule_639bd327ba7c_29 (e : Evidence) (cs : List Claim) :
    review check_639bd327ba7c_29 e cs = .matchesText ↔ applies check_639bd327ba7c_29 e cs :=
  matches_iff check_639bd327ba7c_29 e cs
example : tests check_639bd327ba7c_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第二十七条（节选）　支持高等学校、科研机构、企业开展海洋领域基础性、前沿性、颠覆性科学研究和技术攻关，取得原创科技成果和自主知识产权。
政策表述与事项
-/
def check_911482436ee2_27 : Rule := ⟨"", [.support], .none, "高等学校、科研机构、企业开展海洋领域基础性、前沿性、颠覆性科学研究和技术攻关，取得原创科技成果和自主知识产权"⟩
theorem rule_911482436ee2_27 (e : Evidence) (cs : List Claim) :
    review check_911482436ee2_27 e cs = .matchesText ↔ applies check_911482436ee2_27 e cs :=
  matches_iff check_911482436ee2_27 e cs
example : tests check_911482436ee2_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第三十六条（节选）　支持中国—上海合作组织地方经贸合作示范区、中国（山东）自由贸易试验区青岛片区等重大开放平台发挥示范引领作用，先行先试促进海洋经济发展的改革措施。
政策表述与事项
-/
def check_911482436ee2_36 : Rule := ⟨"", [.support], .none, "中国—上海合作组织地方经贸合作示范区、中国（山东）自由贸易试验区青岛片区等重大开放平台发挥示范引领作用，先行先试促进海洋经济发展的改革措施"⟩
theorem rule_911482436ee2_36 (e : Evidence) (cs : List Claim) :
    review check_911482436ee2_36 e cs = .matchesText ↔ applies check_911482436ee2_36 e cs :=
  matches_iff check_911482436ee2_36 e cs
example : tests check_911482436ee2_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第四十条（节选）　鼓励企业、高等学校、科研机构开展海洋领域国际和区域交流合作，对接全球海洋产业链、价值链、创新链。
政策表述与事项
-/
def check_911482436ee2_40 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研机构开展海洋领域国际和区域交流合作，对接全球海洋产业链、价值链、创新链"⟩
theorem rule_911482436ee2_40 (e : Evidence) (cs : List Claim) :
    review check_911482436ee2_40 e cs = .matchesText ↔ applies check_911482436ee2_40 e cs :=
  matches_iff check_911482436ee2_40 e cs
example : tests check_911482436ee2_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第五十二条（节选）　支持青岛海事法院、青岛国际商事法庭、青岛国际仲裁中心等发挥职能作用，依法化解涉外商事海事纠纷，打造国际商事海事纠纷解决优选地。
政策表述与事项
-/
def check_911482436ee2_52 : Rule := ⟨"", [.support], .none, "青岛海事法院、青岛国际商事法庭、青岛国际仲裁中心等发挥职能作用，依法化解涉外商事海事纠纷，打造国际商事海事纠纷解决优选地"⟩
theorem rule_911482436ee2_52 (e : Evidence) (cs : List Claim) :
    review check_911482436ee2_52 e cs = .matchesText ↔ applies check_911482436ee2_52 e cs :=
  matches_iff check_911482436ee2_52 e cs
example : tests check_911482436ee2_52 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第八条（节选）　支持市、区（市）物业管理行业协会依法制定和组织实施自律性规范，实行自律管理，调解行业纠纷，维护企业合法权益，推动行业健康有序发展。
政策表述与事项
-/
def check_8eaa158c8689_8 : Rule := ⟨"", [.support], .none, "市、区（市）物业管理行业协会依法制定和组织实施自律性规范，实行自律管理，调解行业纠纷，维护企业合法权益，推动行业健康有序发展"⟩
theorem rule_8eaa158c8689_8 (e : Evidence) (cs : List Claim) :
    review check_8eaa158c8689_8 e cs = .matchesText ↔ applies check_8eaa158c8689_8 e cs :=
  matches_iff check_8eaa158c8689_8 e cs
example : tests check_8eaa158c8689_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第九条（节选）　鼓励采用新技术、新方法，促进互联网与物业管理深度融合，提升物业管理质量和服务水平，推动物业服务向智能、绿色方向发展。
政策表述与事项
-/
def check_8eaa158c8689_9 : Rule := ⟨"", [.encourage], .none, "采用新技术、新方法，促进互联网与物业管理深度融合，提升物业管理质量和服务水平，推动物业服务向智能、绿色方向发展"⟩
theorem rule_8eaa158c8689_9 (e : Evidence) (cs : List Claim) :
    review check_8eaa158c8689_9 e cs = .matchesText ↔ applies check_8eaa158c8689_9 e cs :=
  matches_iff check_8eaa158c8689_9 e cs
example : tests check_8eaa158c8689_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第三十三条（节选）　引导和支持业主中的党员积极参选业主委员会成员，通过法定程序担任业主委员会成员。
政策表述与事项
-/
def check_8eaa158c8689_33 : Rule := ⟨"", [.guide, .support], .none, "业主中的党员积极参选业主委员会成员，通过法定程序担任业主委员会成员"⟩
theorem rule_8eaa158c8689_33 (e : Evidence) (cs : List Claim) :
    review check_8eaa158c8689_33 e cs = .matchesText ↔ applies check_8eaa158c8689_33 e cs :=
  matches_iff check_8eaa158c8689_33 e cs
example : tests check_8eaa158c8689_33 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第十八条（节选）　鼓励种业企业依托中国（山东）自由贸易试验区青岛片区、上合组织地方经贸合作示范区等重大开放平台，开展种业国际合作和交流。
政策表述与事项
-/
def check_1136f1144e33_18 : Rule := ⟨"", [.encourage], .none, "种业企业依托中国（山东）自由贸易试验区青岛片区、上合组织地方经贸合作示范区等重大开放平台，开展种业国际合作和交流"⟩
theorem rule_1136f1144e33_18 (e : Evidence) (cs : List Claim) :
    review check_1136f1144e33_18 e cs = .matchesText ↔ applies check_1136f1144e33_18 e cs :=
  matches_iff check_1136f1144e33_18 e cs
example : tests check_1136f1144e33_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第二十二条（节选）　支持种业企业依法自愿成立行业协会，加强行业自律管理，维护成员合法权益，为成员和行业发展提供信息咨询、信用建设、市场营销等服务。
政策表述与事项
-/
def check_1136f1144e33_22 : Rule := ⟨"", [.support], .none, "种业企业依法自愿成立行业协会，加强行业自律管理，维护成员合法权益，为成员和行业发展提供信息咨询、信用建设、市场营销等服务"⟩
theorem rule_1136f1144e33_22 (e : Evidence) (cs : List Claim) :
    review check_1136f1144e33_22 e cs = .matchesText ↔ applies check_1136f1144e33_22 e cs :=
  matches_iff check_1136f1144e33_22 e cs
example : tests check_1136f1144e33_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第十三条（节选）　鼓励科研机构、高等学校、企业以及科学技术人员加强基础研究和应用研究，提升科学技术的源头供给能力。
政策表述与事项
-/
def check_ab0717cf7995_13 : Rule := ⟨"", [.encourage], .none, "科研机构、高等学校、企业以及科学技术人员加强基础研究和应用研究，提升科学技术的源头供给能力"⟩
theorem rule_ab0717cf7995_13 (e : Evidence) (cs : List Claim) :
    review check_ab0717cf7995_13 e cs = .matchesText ↔ applies check_ab0717cf7995_13 e cs :=
  matches_iff check_ab0717cf7995_13 e cs
example : tests check_ab0717cf7995_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第十四条（节选）　鼓励科研机构、高等学校、企业以及科学技术人员面向国家战略和经济发展需求开展技术攻关，以及协同开展重大共性、关键核心技术攻关，推动科学技术研究与产业技术创新融通发展。
政策表述与事项
-/
def check_ab0717cf7995_14 : Rule := ⟨"", [.encourage], .none, "科研机构、高等学校、企业以及科学技术人员面向国家战略和经济发展需求开展技术攻关，以及协同开展重大共性、关键核心技术攻关，推动科学技术研究与产业技术创新融通发展"⟩
theorem rule_ab0717cf7995_14 (e : Evidence) (cs : List Claim) :
    review check_ab0717cf7995_14 e cs = .matchesText ↔ applies check_ab0717cf7995_14 e cs :=
  matches_iff check_ab0717cf7995_14 e cs
example : tests check_ab0717cf7995_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第十五条（节选）　支持围绕数字城市、生命健康、绿色低碳、乡村振兴、公共安全等重点领域，开展重点技术研究和转化应用，促进科技利民惠民。
政策表述与事项
-/
def check_ab0717cf7995_15 : Rule := ⟨"", [.support], .none, "围绕数字城市、生命健康、绿色低碳、乡村振兴、公共安全等重点领域，开展重点技术研究和转化应用，促进科技利民惠民"⟩
theorem rule_ab0717cf7995_15 (e : Evidence) (cs : List Claim) :
    review check_ab0717cf7995_15 e cs = .matchesText ↔ applies check_ab0717cf7995_15 e cs :=
  matches_iff check_ab0717cf7995_15 e cs
example : tests check_ab0717cf7995_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第十七条（节选）　鼓励设置综合性科研实验服务单位，为科研机构、高等学校、企业以及科学技术人员提供科技实验服务。
政策表述与事项
-/
def check_ab0717cf7995_17 : Rule := ⟨"", [.encourage], .none, "设置综合性科研实验服务单位，为科研机构、高等学校、企业以及科学技术人员提供科技实验服务"⟩
theorem rule_ab0717cf7995_17 (e : Evidence) (cs : List Claim) :
    review check_ab0717cf7995_17 e cs = .matchesText ↔ applies check_ab0717cf7995_17 e cs :=
  matches_iff check_ab0717cf7995_17 e cs
example : tests check_ab0717cf7995_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第二十七条（节选）　鼓励企业设立研究院、研发中心、院士工作站等科研机构，牵头组建或者联合建立创新联合体、产学研平台，承担国家、省、市重大科技项目，开展产业共性技术、关键技术攻关，实现创新成果产业化。
政策表述与事项
-/
def check_ab0717cf7995_27 : Rule := ⟨"", [.encourage], .none, "企业设立研究院、研发中心、院士工作站等科研机构，牵头组建或者联合建立创新联合体、产学研平台，承担国家、省、市重大科技项目，开展产业共性技术、关键技术攻关，实现创新成果产业化"⟩
theorem rule_ab0717cf7995_27 (e : Evidence) (cs : List Claim) :
    review check_ab0717cf7995_27 e cs = .matchesText ↔ applies check_ab0717cf7995_27 e cs :=
  matches_iff check_ab0717cf7995_27 e cs
example : tests check_ab0717cf7995_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第三十九条（节选）　鼓励科研机构、高等学校、企业等建立健全人才培养机制，培养具有创新精神和实践能力的高水平科技创新人才。
政策表述与事项
-/
def check_ab0717cf7995_39 : Rule := ⟨"", [.encourage], .none, "科研机构、高等学校、企业等建立健全人才培养机制，培养具有创新精神和实践能力的高水平科技创新人才"⟩
theorem rule_ab0717cf7995_39 (e : Evidence) (cs : List Claim) :
    review check_ab0717cf7995_39 e cs = .matchesText ↔ applies check_ab0717cf7995_39 e cs :=
  matches_iff check_ab0717cf7995_39 e cs
example : tests check_ab0717cf7995_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第四十七条（节选）　鼓励社会资本依法设立企业投资基金、并购投资基金、产业投资基金等股权投资基金，开展创业、产业投资。
政策表述与事项
-/
def check_ab0717cf7995_47 : Rule := ⟨"", [.encourage], .none, "社会资本依法设立企业投资基金、并购投资基金、产业投资基金等股权投资基金，开展创业、产业投资"⟩
theorem rule_ab0717cf7995_47 (e : Evidence) (cs : List Claim) :
    review check_ab0717cf7995_47 e cs = .matchesText ↔ applies check_ab0717cf7995_47 e cs :=
  matches_iff check_ab0717cf7995_47 e cs
example : tests check_ab0717cf7995_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第四十八条（节选）　鼓励商业银行、担保机构、保险机构、股权投资机构等创新金融产品，开展股权投资、债权融资、科技保险、知识产权质押等科技金融服务。
政策表述与事项
-/
def check_ab0717cf7995_48 : Rule := ⟨"", [.encourage], .none, "商业银行、担保机构、保险机构、股权投资机构等创新金融产品，开展股权投资、债权融资、科技保险、知识产权质押等科技金融服务"⟩
theorem rule_ab0717cf7995_48 (e : Evidence) (cs : List Claim) :
    review check_ab0717cf7995_48 e cs = .matchesText ↔ applies check_ab0717cf7995_48 e cs :=
  matches_iff check_ab0717cf7995_48 e cs
example : tests check_ab0717cf7995_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第五十七条（节选）　鼓励科研机构、高等学校、企业和其他组织参加国际科技组织，参与或者举办学术会议、科技培训等国际科技合作与交流活动，参与、发起组织实施国际大科学计划和大科学工程，承担政府间国际科技合作重点项目和国际援助项目等。
政策表述与事项
-/
def check_ab0717cf7995_57 : Rule := ⟨"", [.encourage], .none, "科研机构、高等学校、企业和其他组织参加国际科技组织，参与或者举办学术会议、科技培训等国际科技合作与交流活动，参与、发起组织实施国际大科学计划和大科学工程，承担政府间国际科技合作重点项目和国际援助项目等"⟩
theorem rule_ab0717cf7995_57 (e : Evidence) (cs : List Claim) :
    review check_ab0717cf7995_57 e cs = .matchesText ↔ applies check_ab0717cf7995_57 e cs :=
  matches_iff check_ab0717cf7995_57 e cs
example : tests check_ab0717cf7995_57 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第二十三条（节选）　鼓励会展场所、文化体育场馆、影剧院、商场等公共场所为红十字会公益活动提供便利，并减免相关费用。
政策表述与事项
-/
def check_f178e0000861_23 : Rule := ⟨"", [.encourage], .none, "会展场所、文化体育场馆、影剧院、商场等公共场所为红十字会公益活动提供便利，并减免相关费用"⟩
theorem rule_f178e0000861_23 (e : Evidence) (cs : List Claim) :
    review check_f178e0000861_23 e cs = .matchesText ↔ applies check_f178e0000861_23 e cs :=
  matches_iff check_f178e0000861_23 e cs
example : tests check_f178e0000861_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第三十七条（节选）　鼓励、支持和引导行业组织、企业事业单位、职业学校、社会组织等组建区域性、行业性职业教育集团。
政策表述与事项
-/
def check_7b4a8b7eb0a5_37 : Rule := ⟨"", [.encourage, .support, .guide], .none, "行业组织、企业事业单位、职业学校、社会组织等组建区域性、行业性职业教育集团"⟩
theorem rule_7b4a8b7eb0a5_37 (e : Evidence) (cs : List Claim) :
    review check_7b4a8b7eb0a5_37 e cs = .matchesText ↔ applies check_7b4a8b7eb0a5_37 e cs :=
  matches_iff check_7b4a8b7eb0a5_37 e cs
example : tests check_7b4a8b7eb0a5_37 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第十一条（节选）　引导股权投资者参与非上市股份公司股权场外交易市场交易。
政策表述与事项
-/
def check_c7aa265ed432_11 : Rule := ⟨"", [.guide], .none, "股权投资者参与非上市股份公司股权场外交易市场交易"⟩
theorem rule_c7aa265ed432_11 (e : Evidence) (cs : List Claim) :
    review check_c7aa265ed432_11 e cs = .matchesText ↔ applies check_c7aa265ed432_11 e cs :=
  matches_iff check_c7aa265ed432_11 e cs
example : tests check_c7aa265ed432_11 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第十四条（节选）　支持保险中介、资信评级、资产评估、金融咨询、会计审计、法律服务等与金融相关的中介服务机构发展，规范中介服务机构的执业行为。
政策表述与事项
-/
def check_c7aa265ed432_14 : Rule := ⟨"", [.support], .none, "保险中介、资信评级、资产评估、金融咨询、会计审计、法律服务等与金融相关的中介服务机构发展，规范中介服务机构的执业行为"⟩
theorem rule_c7aa265ed432_14 (e : Evidence) (cs : List Claim) :
    review check_c7aa265ed432_14 e cs = .matchesText ↔ applies check_c7aa265ed432_14 e cs :=
  matches_iff check_c7aa265ed432_14 e cs
example : tests check_c7aa265ed432_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第十九条（节选）　鼓励和支持企业利用企业债券、超短期融资券、短期融资券、中期票据、集合票据、融资租赁等融资工具，拓宽直接融资渠道。
政策表述与事项
-/
def check_c7aa265ed432_19 : Rule := ⟨"", [.encourage, .support], .none, "企业利用企业债券、超短期融资券、短期融资券、中期票据、集合票据、融资租赁等融资工具，拓宽直接融资渠道"⟩
theorem rule_c7aa265ed432_19 (e : Evidence) (cs : List Claim) :
    review check_c7aa265ed432_19 e cs = .matchesText ↔ applies check_c7aa265ed432_19 e cs :=
  matches_iff check_c7aa265ed432_19 e cs
example : tests check_c7aa265ed432_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第二十一条（节选）　鼓励、支持和引导行业协会、中介服务机构建立民间借贷登记服务平台，为民间借贷双方提供信息、登记、交易结算、评估和法律咨询等服务。
政策表述与事项
-/
def check_c7aa265ed432_21 : Rule := ⟨"", [.encourage, .support, .guide], .none, "行业协会、中介服务机构建立民间借贷登记服务平台，为民间借贷双方提供信息、登记、交易结算、评估和法律咨询等服务"⟩
theorem rule_c7aa265ed432_21 (e : Evidence) (cs : List Claim) :
    review check_c7aa265ed432_21 e cs = .matchesText ↔ applies check_c7aa265ed432_21 e cs :=
  matches_iff check_c7aa265ed432_21 e cs
example : tests check_c7aa265ed432_21 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
