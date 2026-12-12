import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第三十条（节选）　鼓励行业协会、商会搭建各类产业对接交流平台，举办具有影响力的行业活动，开展招商引资、人才引进等工作。
政策表述与事项
-/
def check_6712f5221ae7_30 : Rule := ⟨"", [.encourage], .none, "行业协会、商会搭建各类产业对接交流平台，举办具有影响力的行业活动，开展招商引资、人才引进等工作"⟩
theorem rule_6712f5221ae7_30 (e : Evidence) (cs : List Claim) :
    review check_6712f5221ae7_30 e cs = .matchesText ↔ applies check_6712f5221ae7_30 e cs :=
  matches_iff check_6712f5221ae7_30 e cs
example : tests check_6712f5221ae7_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第三十五条（节选）　鼓励市场主体通过主动履行义务、纠正失信行为、消除不利影响等方式，修复自身信用。
政策表述与事项
-/
def check_6712f5221ae7_35 : Rule := ⟨"", [.encourage], .none, "市场主体通过主动履行义务、纠正失信行为、消除不利影响等方式，修复自身信用"⟩
theorem rule_6712f5221ae7_35 (e : Evidence) (cs : List Claim) :
    review check_6712f5221ae7_35 e cs = .matchesText ↔ applies check_6712f5221ae7_35 e cs :=
  matches_iff check_6712f5221ae7_35 e cs
example : tests check_6712f5221ae7_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第三十六条（节选）　本市鼓励、支持市场主体建立健全管理制度，完善重大决策法律审核和风险识别预警机制。
政策表述与事项
-/
def check_6712f5221ae7_36 : Rule := ⟨"本市", [.encourage, .support], .none, "市场主体建立健全管理制度，完善重大决策法律审核和风险识别预警机制"⟩
theorem rule_6712f5221ae7_36 (e : Evidence) (cs : List Claim) :
    review check_6712f5221ae7_36 e cs = .matchesText ↔ applies check_6712f5221ae7_36 e cs :=
  matches_iff check_6712f5221ae7_36 e cs
example : tests check_6712f5221ae7_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第八条（节选）　鼓励对临近住宅区的养老服务设施进行资源整合、统筹利用，统一管理运营。
政策表述与事项
-/
def check_f491f052fffd_8 : Rule := ⟨"", [.encourage], .none, "对临近住宅区的养老服务设施进行资源整合、统筹利用，统一管理运营"⟩
theorem rule_f491f052fffd_8 (e : Evidence) (cs : List Claim) :
    review check_f491f052fffd_8 e cs = .matchesText ↔ applies check_f491f052fffd_8 e cs :=
  matches_iff check_f491f052fffd_8 e cs
example : tests check_f491f052fffd_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第二十五条（节选）　鼓励居家社区养老服务设施运营主体投保养老服务相关综合保险，有效降低运营风险。
政策表述与事项
-/
def check_f491f052fffd_25 : Rule := ⟨"", [.encourage], .none, "居家社区养老服务设施运营主体投保养老服务相关综合保险，有效降低运营风险"⟩
theorem rule_f491f052fffd_25 (e : Evidence) (cs : List Claim) :
    review check_f491f052fffd_25 e cs = .matchesText ↔ applies check_f491f052fffd_25 e cs :=
  matches_iff check_f491f052fffd_25 e cs
example : tests check_f491f052fffd_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第三十九条（节选）　鼓励老年人发挥优势和特长，在自愿和量力的情况下参与社会公益等活动。
政策表述与事项
-/
def check_f491f052fffd_39 : Rule := ⟨"", [.encourage], .none, "老年人发挥优势和特长，在自愿和量力的情况下参与社会公益等活动"⟩
theorem rule_f491f052fffd_39 (e : Evidence) (cs : List Claim) :
    review check_f491f052fffd_39 e cs = .matchesText ↔ applies check_f491f052fffd_39 e cs :=
  matches_iff check_f491f052fffd_39 e cs
example : tests check_f491f052fffd_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第四十六条（节选）　支持养老服务组织及其从业人员建立养老服务行业协会，开展服务行为监督，健全行业自律规范，推动行业诚信体系建设，提升养老服务质量。
政策表述与事项
-/
def check_f491f052fffd_46 : Rule := ⟨"", [.support], .none, "养老服务组织及其从业人员建立养老服务行业协会，开展服务行为监督，健全行业自律规范，推动行业诚信体系建设，提升养老服务质量"⟩
theorem rule_f491f052fffd_46 (e : Evidence) (cs : List Claim) :
    review check_f491f052fffd_46 e cs = .matchesText ↔ applies check_f491f052fffd_46 e cs :=
  matches_iff check_f491f052fffd_46 e cs
example : tests check_f491f052fffd_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第二十条（节选）　鼓励农村集体经济组织及其成员盘活利用闲置宅基地和闲置住房，通过自主经营、合作经营、委托经营等方式发展休闲农业、乡村文旅等。
政策表述与事项
-/
def check_2049b3595901_20 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织及其成员盘活利用闲置宅基地和闲置住房，通过自主经营、合作经营、委托经营等方式发展休闲农业、乡村文旅等"⟩
theorem rule_2049b3595901_20 (e : Evidence) (cs : List Claim) :
    review check_2049b3595901_20 e cs = .matchesText ↔ applies check_2049b3595901_20 e cs :=
  matches_iff check_2049b3595901_20 e cs
example : tests check_2049b3595901_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第四十六条（节选）　鼓励通过粉碎转化、坑塘回填、回收利用及村内道路、入户路、景观建设使用等就地就近消纳方式，提高建筑垃圾再利用水平。
政策表述与方式
-/
def check_2049b3595901_46 : Rule := ⟨"", [.encourage], .method "通过粉碎转化、坑塘回填、回收利用及村内道路、入户路、景观建设使用等就地就近消纳方式", "提高建筑垃圾再利用水平"⟩
theorem rule_2049b3595901_46 (e : Evidence) (cs : List Claim) :
    review check_2049b3595901_46 e cs = .matchesText ↔ applies check_2049b3595901_46 e cs :=
  matches_iff check_2049b3595901_46 e cs
example : tests check_2049b3595901_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第五十条（节选）　鼓励开展农村人居环境治理的科学技术研究，推广、应用先进技术，提高农村人居环境治理水平。
政策表述与事项
-/
def check_2049b3595901_50 : Rule := ⟨"", [.encourage], .none, "开展农村人居环境治理的科学技术研究，推广、应用先进技术，提高农村人居环境治理水平"⟩
theorem rule_2049b3595901_50 (e : Evidence) (cs : List Claim) :
    review check_2049b3595901_50 e cs = .matchesText ↔ applies check_2049b3595901_50 e cs :=
  matches_iff check_2049b3595901_50 e cs
example : tests check_2049b3595901_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第六条（节选）　鼓励支持居（村）民委员会组织居（村）民制定维护市容和环境卫生的公约，动员居（村）民积极参加市容和环境卫生维护工作，创建整洁、优美、文明、宜居的环境。
政策表述与事项
-/
def check_6d9a4a2ff15a_6 : Rule := ⟨"", [.encourage, .support], .none, "居（村）民委员会组织居（村）民制定维护市容和环境卫生的公约，动员居（村）民积极参加市容和环境卫生维护工作，创建整洁、优美、文明、宜居的环境"⟩
theorem rule_6d9a4a2ff15a_6 (e : Evidence) (cs : List Claim) :
    review check_6d9a4a2ff15a_6 e cs = .matchesText ↔ applies check_6d9a4a2ff15a_6 e cs :=
  matches_iff check_6d9a4a2ff15a_6 e cs
example : tests check_6d9a4a2ff15a_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第二十八条（节选）　鼓励和支持减少使用、积极回收不可降解的塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解的替代产品。
政策表述与事项
-/
def check_6b16d6615c3e_28 : Rule := ⟨"", [.encourage, .support], .none, "减少使用、积极回收不可降解的塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解的替代产品"⟩
theorem rule_6b16d6615c3e_28 (e : Evidence) (cs : List Claim) :
    review check_6b16d6615c3e_28 e cs = .matchesText ↔ applies check_6b16d6615c3e_28 e cs :=
  matches_iff check_6b16d6615c3e_28 e cs
example : tests check_6b16d6615c3e_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第三十一条（节选）　鼓励和支持生活垃圾分类处理的科技创新，促进生活垃圾分类处理新技术、新材料、新工艺应用、引进和研发。
政策表述与事项
-/
def check_6b16d6615c3e_31 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾分类处理的科技创新，促进生活垃圾分类处理新技术、新材料、新工艺应用、引进和研发"⟩
theorem rule_6b16d6615c3e_31 (e : Evidence) (cs : List Claim) :
    review check_6b16d6615c3e_31 e cs = .matchesText ↔ applies check_6b16d6615c3e_31 e cs :=
  matches_iff check_6b16d6615c3e_31 e cs
example : tests check_6b16d6615c3e_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第九条（节选）　鼓励、支持行业协会制定扬尘污染防治规范，加强行业自律管理。
政策表述与事项
-/
def check_7915c59f7f4d_9 : Rule := ⟨"", [.encourage, .support], .none, "行业协会制定扬尘污染防治规范，加强行业自律管理"⟩
theorem rule_7915c59f7f4d_9 (e : Evidence) (cs : List Claim) :
    review check_7915c59f7f4d_9 e cs = .matchesText ↔ applies check_7915c59f7f4d_9 e cs :=
  matches_iff check_7915c59f7f4d_9 e cs
example : tests check_7915c59f7f4d_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第二十四条（节选）　鼓励公民采取适当、有效方式实施见义勇为行为。
政策表述与事项
-/
def check_72aa8655c830_24 : Rule := ⟨"", [.encourage], .none, "公民采取适当、有效方式实施见义勇为行为"⟩
theorem rule_72aa8655c830_24 (e : Evidence) (cs : List Claim) :
    review check_72aa8655c830_24 e cs = .matchesText ↔ applies check_72aa8655c830_24 e cs :=
  matches_iff check_72aa8655c830_24 e cs
example : tests check_72aa8655c830_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第四十三条（节选）　鼓励餐饮经营单位购买燃气责任保险，提升燃气安全风险抵御能力。
政策表述与事项
-/
def check_bffdb70d1a41_43 : Rule := ⟨"", [.encourage], .none, "餐饮经营单位购买燃气责任保险，提升燃气安全风险抵御能力"⟩
theorem rule_bffdb70d1a41_43 (e : Evidence) (cs : List Claim) :
    review check_bffdb70d1a41_43 e cs = .matchesText ↔ applies check_bffdb70d1a41_43 e cs :=
  matches_iff check_bffdb70d1a41_43 e cs
example : tests check_bffdb70d1a41_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第四十四条（节选）　鼓励有条件的村民委员会、居民委员会设立燃气安全协管员，开展安全用气宣传和教育，配合相关职能部门、燃气经营企业做好安全监管、检查工作。
政策表述与资格
-/
def check_bffdb70d1a41_44 : Rule := ⟨"", [.encourage], .qualification "有条件的", "村民委员会、居民委员会设立燃气安全协管员，开展安全用气宣传和教育，配合相关职能部门、燃气经营企业做好安全监管、检查工作"⟩
theorem rule_bffdb70d1a41_44 (e : Evidence) (cs : List Claim) :
    review check_bffdb70d1a41_44 e cs = .matchesText ↔ applies check_bffdb70d1a41_44 e cs :=
  matches_iff check_bffdb70d1a41_44 e cs
example : tests check_bffdb70d1a41_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
