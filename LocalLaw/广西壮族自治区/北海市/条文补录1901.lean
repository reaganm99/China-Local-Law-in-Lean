import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第二十五条（节选）　鼓励利用合浦汉墓群及其研究成果，宣传和展示其独特的历史文化价值。
政策表述与事项
-/
def check_8db319d20e08_25 : Rule := ⟨"", [.encourage], .none, "利用合浦汉墓群及其研究成果，宣传和展示其独特的历史文化价值"⟩
theorem rule_8db319d20e08_25 (e : Evidence) (cs : List Claim) :
    review check_8db319d20e08_25 e cs = .matchesText ↔ applies check_8db319d20e08_25 e cs :=
  matches_iff check_8db319d20e08_25 e cs
example : tests check_8db319d20e08_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第九条（节选）　鼓励村（居）民委员会组织村（居）民制定维护市容和环境卫生的公约，动员村（居）民积极参加市容和环境卫生治理工作，创建整洁、优美、文明的环境。
政策表述与事项
-/
def check_1a2c3b94b74e_9 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会组织村（居）民制定维护市容和环境卫生的公约，动员村（居）民积极参加市容和环境卫生治理工作，创建整洁、优美、文明的环境"⟩
theorem rule_1a2c3b94b74e_9 (e : Evidence) (cs : List Claim) :
    review check_1a2c3b94b74e_9 e cs = .matchesText ↔ applies check_1a2c3b94b74e_9 e cs :=
  matches_iff check_1a2c3b94b74e_9 e cs
example : tests check_1a2c3b94b74e_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第三条（节选）　鼓励和支持城市绿化的科学研究，促进海绵型城市技术、智能灌溉系统等先进管理养护技术的应用，推广彩化绿化、立体绿化、开放式绿化等绿化形式，突出本市滨海园林城市的风貌与特点。
政策表述与事项
-/
def check_5beb8b9688e2_3 : Rule := ⟨"", [.encourage, .support], .none, "城市绿化的科学研究，促进海绵型城市技术、智能灌溉系统等先进管理养护技术的应用，推广彩化绿化、立体绿化、开放式绿化等绿化形式，突出本市滨海园林城市的风貌与特点"⟩
theorem rule_5beb8b9688e2_3 (e : Evidence) (cs : List Claim) :
    review check_5beb8b9688e2_3 e cs = .matchesText ↔ applies check_5beb8b9688e2_3 e cs :=
  matches_iff check_5beb8b9688e2_3 e cs
example : tests check_5beb8b9688e2_3 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第八条（节选）　支持和引导民宿行业协会发挥行业自律和专业服务功能。
政策表述与事项
-/
def check_81b656b923e3_8 : Rule := ⟨"", [.support, .guide], .none, "民宿行业协会发挥行业自律和专业服务功能"⟩
theorem rule_81b656b923e3_8 (e : Evidence) (cs : List Claim) :
    review check_81b656b923e3_8 e cs = .matchesText ↔ applies check_81b656b923e3_8 e cs :=
  matches_iff check_81b656b923e3_8 e cs
example : tests check_81b656b923e3_8 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第十九条（节选）　鼓励民宿经营者投保公众责任险、火灾事故险、雇佣人员人身伤害意外险等商业保险，防范经营风险。
政策表述与事项
-/
def check_81b656b923e3_19 : Rule := ⟨"", [.encourage], .none, "民宿经营者投保公众责任险、火灾事故险、雇佣人员人身伤害意外险等商业保险，防范经营风险"⟩
theorem rule_81b656b923e3_19 (e : Evidence) (cs : List Claim) :
    review check_81b656b923e3_19 e cs = .matchesText ↔ applies check_81b656b923e3_19 e cs :=
  matches_iff check_81b656b923e3_19 e cs
example : tests check_81b656b923e3_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第二十条（节选）　引导民宿向精品化、品牌化、集群化、特色化方向发展。
政策表述与事项
-/
def check_81b656b923e3_20 : Rule := ⟨"", [.guide], .none, "民宿向精品化、品牌化、集群化、特色化方向发展"⟩
theorem rule_81b656b923e3_20 (e : Evidence) (cs : List Claim) :
    review check_81b656b923e3_20 e cs = .matchesText ↔ applies check_81b656b923e3_20 e cs :=
  matches_iff check_81b656b923e3_20 e cs
example : tests check_81b656b923e3_20 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第二十一条（节选）　鼓励和支持采取自筹资金、政府补贴、专项资金投资等方式，建设村庄道路、停车场、公共厕所、管线地埋、垃圾转运、污水处理等配套设施。
政策表述与事项
-/
def check_81b656b923e3_21 : Rule := ⟨"", [.encourage, .support], .none, "采取自筹资金、政府补贴、专项资金投资等方式，建设村庄道路、停车场、公共厕所、管线地埋、垃圾转运、污水处理等配套设施"⟩
theorem rule_81b656b923e3_21 (e : Evidence) (cs : List Claim) :
    review check_81b656b923e3_21 e cs = .matchesText ↔ applies check_81b656b923e3_21 e cs :=
  matches_iff check_81b656b923e3_21 e cs
example : tests check_81b656b923e3_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第二十五条（节选）　鼓励生态安葬和文明祭祀，逐步改革土葬，保护涠洲岛生态环境。
政策表述与事项
-/
def check_f3bf2095b7ad_25 : Rule := ⟨"", [.encourage], .none, "生态安葬和文明祭祀，逐步改革土葬，保护涠洲岛生态环境"⟩
theorem rule_f3bf2095b7ad_25 (e : Evidence) (cs : List Claim) :
    review check_f3bf2095b7ad_25 e cs = .matchesText ↔ applies check_f3bf2095b7ad_25 e cs :=
  matches_iff check_f3bf2095b7ad_25 e cs
example : tests check_f3bf2095b7ad_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第九条（节选）　鼓励单位和个人通过捐赠、资助、投资、技术服务等方式，参与重点历史文化街区保护工作。
政策表述与事项
-/
def check_8ac48433caf4_9 : Rule := ⟨"", [.encourage], .none, "单位和个人通过捐赠、资助、投资、技术服务等方式，参与重点历史文化街区保护工作"⟩
theorem rule_8ac48433caf4_9 (e : Evidence) (cs : List Claim) :
    review check_8ac48433caf4_9 e cs = .matchesText ↔ applies check_8ac48433caf4_9 e cs :=
  matches_iff check_8ac48433caf4_9 e cs
example : tests check_8ac48433caf4_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
