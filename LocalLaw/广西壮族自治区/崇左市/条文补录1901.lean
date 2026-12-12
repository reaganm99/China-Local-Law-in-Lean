import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第十七条（节选）　鼓励法律服务机构加强与境外商事调解机构开展交流合作，为协同解决跨境民商事纠纷提供法律服务。
政策表述与事项
-/
def check_cca7a7a95ac1_17 : Rule := ⟨"", [.encourage], .none, "法律服务机构加强与境外商事调解机构开展交流合作，为协同解决跨境民商事纠纷提供法律服务"⟩
theorem rule_cca7a7a95ac1_17 (e : Evidence) (cs : List Claim) :
    review check_cca7a7a95ac1_17 e cs = .matchesText ↔ applies check_cca7a7a95ac1_17 e cs :=
  matches_iff check_cca7a7a95ac1_17 e cs
example : tests check_cca7a7a95ac1_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第十三条（节选）　支持学校、村（居）民委员会、群团组织等采取建立家长学校等方式，组织公益性家庭教育指导服务和实践活动；
政策表述与事项
-/
def check_7e40c4a6a930_13 : Rule := ⟨"", [.support], .none, "学校、村（居）民委员会、群团组织等采取建立家长学校等方式，组织公益性家庭教育指导服务和实践活动"⟩
theorem rule_7e40c4a6a930_13 (e : Evidence) (cs : List Claim) :
    review check_7e40c4a6a930_13 e cs = .matchesText ↔ applies check_7e40c4a6a930_13 e cs :=
  matches_iff check_7e40c4a6a930_13 e cs
example : tests check_7e40c4a6a930_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第二十四条（节选）　鼓励、支持企业通过开发社会工作岗位、购买社会工作服务等形式，引入专业社会工作者，为农村留守儿童及其父母提供心理疏导、能力提升、社会融入等服务；
政策表述与事项
-/
def check_7e40c4a6a930_24 : Rule := ⟨"", [.encourage, .support], .none, "企业通过开发社会工作岗位、购买社会工作服务等形式，引入专业社会工作者，为农村留守儿童及其父母提供心理疏导、能力提升、社会融入等服务"⟩
theorem rule_7e40c4a6a930_24 (e : Evidence) (cs : List Claim) :
    review check_7e40c4a6a930_24 e cs = .matchesText ↔ applies check_7e40c4a6a930_24 e cs :=
  matches_iff check_7e40c4a6a930_24 e cs
example : tests check_7e40c4a6a930_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第二十五条（节选）　鼓励大中专院校发挥专业特长，开展农村留守儿童关爱保护专项业务培训。
政策表述与事项
-/
def check_7e40c4a6a930_25 : Rule := ⟨"", [.encourage], .none, "大中专院校发挥专业特长，开展农村留守儿童关爱保护专项业务培训"⟩
theorem rule_7e40c4a6a930_25 (e : Evidence) (cs : List Claim) :
    review check_7e40c4a6a930_25 e cs = .matchesText ↔ applies check_7e40c4a6a930_25 e cs :=
  matches_iff check_7e40c4a6a930_25 e cs
example : tests check_7e40c4a6a930_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第十八条（节选）　鼓励和支持农贸市场开办者和场内经营者依法运用现代信息技术，实现交易溯源、计量监管、价格监测、食品安全检验检测等智慧经营和管理。
政策表述与事项
-/
def check_c26643a69b90_18 : Rule := ⟨"", [.encourage, .support], .none, "农贸市场开办者和场内经营者依法运用现代信息技术，实现交易溯源、计量监管、价格监测、食品安全检验检测等智慧经营和管理"⟩
theorem rule_c26643a69b90_18 (e : Evidence) (cs : List Claim) :
    review check_c26643a69b90_18 e cs = .matchesText ↔ applies check_c26643a69b90_18 e cs :=
  matches_iff check_c26643a69b90_18 e cs
example : tests check_c26643a69b90_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第九条（节选）　鼓励公共图书馆、博物馆、文化馆（站）等公共文化服务单位以展览、展示、展演、互动体验等方式，宣传壮族天琴艺术。
政策表述与事项
-/
def check_5f4d92354701_9 : Rule := ⟨"", [.encourage], .none, "公共图书馆、博物馆、文化馆（站）等公共文化服务单位以展览、展示、展演、互动体验等方式，宣传壮族天琴艺术"⟩
theorem rule_5f4d92354701_9 (e : Evidence) (cs : List Claim) :
    review check_5f4d92354701_9 e cs = .matchesText ↔ applies check_5f4d92354701_9 e cs :=
  matches_iff check_5f4d92354701_9 e cs
example : tests check_5f4d92354701_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第十七条（节选）　鼓励和支持文艺团体、文艺专业人员等开展采风活动，挖掘、提炼壮族天琴音乐、舞蹈、文学等文艺资源核心要素，开展文艺作品编排、创作、展演等活动，推动壮族天琴艺术传承与创新。
政策表述与事项
-/
def check_5f4d92354701_17 : Rule := ⟨"", [.encourage, .support], .none, "文艺团体、文艺专业人员等开展采风活动，挖掘、提炼壮族天琴音乐、舞蹈、文学等文艺资源核心要素，开展文艺作品编排、创作、展演等活动，推动壮族天琴艺术传承与创新"⟩
theorem rule_5f4d92354701_17 (e : Evidence) (cs : List Claim) :
    review check_5f4d92354701_17 e cs = .matchesText ↔ applies check_5f4d92354701_17 e cs :=
  matches_iff check_5f4d92354701_17 e cs
example : tests check_5f4d92354701_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第十九条（节选）　鼓励支持组织和个人以兴办实体、资助项目等方式，合理利用壮族天琴艺术资源，开发具有地方特色、民族特色和市场潜力的文化创意产品，推动壮族天琴艺术与旅游业融合发展。
政策表述与事项
-/
def check_5f4d92354701_19 : Rule := ⟨"", [.encourage, .support], .none, "组织和个人以兴办实体、资助项目等方式，合理利用壮族天琴艺术资源，开发具有地方特色、民族特色和市场潜力的文化创意产品，推动壮族天琴艺术与旅游业融合发展"⟩
theorem rule_5f4d92354701_19 (e : Evidence) (cs : List Claim) :
    review check_5f4d92354701_19 e cs = .matchesText ↔ applies check_5f4d92354701_19 e cs :=
  matches_iff check_5f4d92354701_19 e cs
example : tests check_5f4d92354701_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第二十四条（节选）　鼓励和支持高等院校、科研机构、学术团体、专家学者开展壮族天琴艺术学术研究活动，推动壮族天琴艺术理论创新、实践创新、艺术创新。
政策表述与事项
-/
def check_5f4d92354701_24 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构、学术团体、专家学者开展壮族天琴艺术学术研究活动，推动壮族天琴艺术理论创新、实践创新、艺术创新"⟩
theorem rule_5f4d92354701_24 (e : Evidence) (cs : List Claim) :
    review check_5f4d92354701_24 e cs = .matchesText ↔ applies check_5f4d92354701_24 e cs :=
  matches_iff check_5f4d92354701_24 e cs
example : tests check_5f4d92354701_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第八条（节选）　支持旅游民宿经营者通过租赁、置换、联营等方式，依法盘活城乡闲置建设用地、房屋和其它相关设施，用于发展旅游民宿。
政策表述与事项
-/
def check_9d97705d184e_8 : Rule := ⟨"", [.support], .none, "旅游民宿经营者通过租赁、置换、联营等方式，依法盘活城乡闲置建设用地、房屋和其它相关设施，用于发展旅游民宿"⟩
theorem rule_9d97705d184e_8 (e : Evidence) (cs : List Claim) :
    review check_9d97705d184e_8 e cs = .matchesText ↔ applies check_9d97705d184e_8 e cs :=
  matches_iff check_9d97705d184e_8 e cs
example : tests check_9d97705d184e_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第十条（节选）　鼓励旅游民宿经营者投保公众责任险、人身意外伤害险、财产险、自然灾害险、火灾事故险、食品安全责任险等商业保险，防范经营风险。
政策表述与事项
-/
def check_9d97705d184e_10 : Rule := ⟨"", [.encourage], .none, "旅游民宿经营者投保公众责任险、人身意外伤害险、财产险、自然灾害险、火灾事故险、食品安全责任险等商业保险，防范经营风险"⟩
theorem rule_9d97705d184e_10 (e : Evidence) (cs : List Claim) :
    review check_9d97705d184e_10 e cs = .matchesText ↔ applies check_9d97705d184e_10 e cs :=
  matches_iff check_9d97705d184e_10 e cs
example : tests check_9d97705d184e_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第十一条（节选）　支持旅游民宿经营者在建筑设计、空间布局、装修装饰、景观营造等方面融入山水田园、左江花山、天琴艺术等特色文化元素，提供特色产品与服务。
政策表述与事项
-/
def check_9d97705d184e_11 : Rule := ⟨"", [.support], .none, "旅游民宿经营者在建筑设计、空间布局、装修装饰、景观营造等方面融入山水田园、左江花山、天琴艺术等特色文化元素，提供特色产品与服务"⟩
theorem rule_9d97705d184e_11 (e : Evidence) (cs : List Claim) :
    review check_9d97705d184e_11 e cs = .matchesText ↔ applies check_9d97705d184e_11 e cs :=
  matches_iff check_9d97705d184e_11 e cs
example : tests check_9d97705d184e_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
