import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第二十三条（节选）　鼓励将革命文物与其他保护对象协调展示，拓展展示线路和内容；
政策表述与事项
-/
def check_31bb5a12b321_23 : Rule := ⟨"", [.encourage], .none, "将革命文物与其他保护对象协调展示，拓展展示线路和内容"⟩
theorem rule_31bb5a12b321_23 (e : Evidence) (cs : List Claim) :
    review check_31bb5a12b321_23 e cs = .matchesText ↔ applies check_31bb5a12b321_23 e cs :=
  matches_iff check_31bb5a12b321_23 e cs
example : tests check_31bb5a12b321_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第十条（节选）　鼓励各类医疗卫生机构设立戒烟服务门诊，为吸烟者提供戒烟指导和帮助。
政策表述与事项
-/
def check_f76cb9b8cb10_10 : Rule := ⟨"", [.encourage], .none, "各类医疗卫生机构设立戒烟服务门诊，为吸烟者提供戒烟指导和帮助"⟩
theorem rule_f76cb9b8cb10_10 (e : Evidence) (cs : List Claim) :
    review check_f76cb9b8cb10_10 e cs = .matchesText ↔ applies check_f76cb9b8cb10_10 e cs :=
  matches_iff check_f76cb9b8cb10_10 e cs
example : tests check_f76cb9b8cb10_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第十五条（节选）　鼓励机械式立体停车场、停车楼建设，做好临街停车设施立面美化，与周边环境相协调。
政策表述与事项
-/
def check_7ffe1730425c_15 : Rule := ⟨"", [.encourage], .none, "机械式立体停车场、停车楼建设，做好临街停车设施立面美化，与周边环境相协调"⟩
theorem rule_7ffe1730425c_15 (e : Evidence) (cs : List Claim) :
    review check_7ffe1730425c_15 e cs = .matchesText ↔ applies check_7ffe1730425c_15 e cs :=
  matches_iff check_7ffe1730425c_15 e cs
example : tests check_7ffe1730425c_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第二十八条（节选）　鼓励专用停车场在满足本单位、本住宅区停车需求的前提下，向社会开放，实行错时共享、有偿使用。
政策表述与事项
-/
def check_7ffe1730425c_28 : Rule := ⟨"", [.encourage], .none, "专用停车场在满足本单位、本住宅区停车需求的前提下，向社会开放，实行错时共享、有偿使用"⟩
theorem rule_7ffe1730425c_28 (e : Evidence) (cs : List Claim) :
    review check_7ffe1730425c_28 e cs = .matchesText ↔ applies check_7ffe1730425c_28 e cs :=
  matches_iff check_7ffe1730425c_28 e cs
example : tests check_7ffe1730425c_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第十八条（节选）　鼓励推动特色优质农牧产品申请农产品气候品质认证，打造区域品牌。
政策表述与事项
-/
def check_cdee6ecf3ff7_18 : Rule := ⟨"", [.encourage], .none, "推动特色优质农牧产品申请农产品气候品质认证，打造区域品牌"⟩
theorem rule_cdee6ecf3ff7_18 (e : Evidence) (cs : List Claim) :
    review check_cdee6ecf3ff7_18 e cs = .matchesText ↔ applies check_cdee6ecf3ff7_18 e cs :=
  matches_iff check_cdee6ecf3ff7_18 e cs
example : tests check_cdee6ecf3ff7_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第二十二条（节选）　鼓励支持保险机构开发与气象相关的保险产品和服务，提升气象灾害救助和抗风险能力。
政策表述与事项
-/
def check_cdee6ecf3ff7_22 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发与气象相关的保险产品和服务，提升气象灾害救助和抗风险能力"⟩
theorem rule_cdee6ecf3ff7_22 (e : Evidence) (cs : List Claim) :
    review check_cdee6ecf3ff7_22 e cs = .matchesText ↔ applies check_cdee6ecf3ff7_22 e cs :=
  matches_iff check_cdee6ecf3ff7_22 e cs
example : tests check_cdee6ecf3ff7_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第九条（节选）　鼓励物业服务人优化组合、集团化规范运作,深化科技支撑，优化市场环境。
政策表述与事项
-/
def check_499e39475d2a_9 : Rule := ⟨"", [.encourage], .none, "物业服务人优化组合、集团化规范运作,深化科技支撑，优化市场环境"⟩
theorem rule_499e39475d2a_9 (e : Evidence) (cs : List Claim) :
    review check_499e39475d2a_9 e cs = .matchesText ↔ applies check_499e39475d2a_9 e cs :=
  matches_iff check_499e39475d2a_9 e cs
example : tests check_499e39475d2a_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第八条（节选）　鼓励公民、法人和其他组织依法通过捐赠、设立基金、成立研究机构、开展志愿服务等方式，参与蔚县历史文化名城保护工作。
政策表述与事项
-/
def check_87f7cfd59687_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依法通过捐赠、设立基金、成立研究机构、开展志愿服务等方式，参与蔚县历史文化名城保护工作"⟩
theorem rule_87f7cfd59687_8 (e : Evidence) (cs : List Claim) :
    review check_87f7cfd59687_8 e cs = .matchesText ↔ applies check_87f7cfd59687_8 e cs :=
  matches_iff check_87f7cfd59687_8 e cs
example : tests check_87f7cfd59687_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第三十一条（节选）　鼓励、支持、引导单位和个人在符合相关保护要求的基础上，合理利用历史建筑进行文化遗产展示，发展文化旅游产业、地方文化研究，开设博物馆、陈列馆、纪念馆、传统作坊以及开展商业、民宿等活动。
政策表述与事项
-/
def check_87f7cfd59687_31 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人在符合相关保护要求的基础上，合理利用历史建筑进行文化遗产展示，发展文化旅游产业、地方文化研究，开设博物馆、陈列馆、纪念馆、传统作坊以及开展商业、民宿等活动"⟩
theorem rule_87f7cfd59687_31 (e : Evidence) (cs : List Claim) :
    review check_87f7cfd59687_31 e cs = .matchesText ↔ applies check_87f7cfd59687_31 e cs :=
  matches_iff check_87f7cfd59687_31 e cs
example : tests check_87f7cfd59687_31 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
