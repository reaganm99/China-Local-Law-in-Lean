import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第二十条（节选）　鼓励具备条件的单位或者个人依法建设分布式光伏等新能源项目，开发利用清洁低碳能源。
政策表述与资格
-/
def check_8f5ab9f310b9_20 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "单位或者个人依法建设分布式光伏等新能源项目，开发利用清洁低碳能源"⟩
theorem rule_8f5ab9f310b9_20 (e : Evidence) (cs : List Claim) :
    review check_8f5ab9f310b9_20 e cs = .matchesText ↔ applies check_8f5ab9f310b9_20 e cs :=
  matches_iff check_8f5ab9f310b9_20 e cs
example : tests check_8f5ab9f310b9_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文节选
第七条（节选）　本市倡导和鼓励居（村）民委员会组织制定维护市容和环境卫生公约，动员居（村）民积极参与市容和环境卫生治理工作。
政策表述与事项
-/
def check_7ad360d7d3af_7 : Rule := ⟨"本市", [.advocate, .encourage], .none, "居（村）民委员会组织制定维护市容和环境卫生公约，动员居（村）民积极参与市容和环境卫生治理工作"⟩
theorem rule_7ad360d7d3af_7 (e : Evidence) (cs : List Claim) :
    review check_7ad360d7d3af_7 e cs = .matchesText ↔ applies check_7ad360d7d3af_7 e cs :=
  matches_iff check_7ad360d7d3af_7 e cs
example : tests check_7ad360d7d3af_7 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第五条（节选）　鼓励单位和个人创作、传播有益于文明行为促进的作品，参与文明行为公益宣传。
政策表述与事项
-/
def check_43dc1652ebf3_5 : Rule := ⟨"", [.encourage], .none, "单位和个人创作、传播有益于文明行为促进的作品，参与文明行为公益宣传"⟩
theorem rule_43dc1652ebf3_5 (e : Evidence) (cs : List Claim) :
    review check_43dc1652ebf3_5 e cs = .matchesText ↔ applies check_43dc1652ebf3_5 e cs :=
  matches_iff check_43dc1652ebf3_5 e cs
example : tests check_43dc1652ebf3_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第二十二条（节选）　鼓励国家机关、企业事业单位、社会团体和其他组织，对本单位在促进文明行为方面作出突出贡献或者示范表率的人员进行表彰和奖励。
政策表述与事项
-/
def check_43dc1652ebf3_22 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、社会团体和其他组织，对本单位在促进文明行为方面作出突出贡献或者示范表率的人员进行表彰和奖励"⟩
theorem rule_43dc1652ebf3_22 (e : Evidence) (cs : List Claim) :
    review check_43dc1652ebf3_22 e cs = .matchesText ↔ applies check_43dc1652ebf3_22 e cs :=
  matches_iff check_43dc1652ebf3_22 e cs
example : tests check_43dc1652ebf3_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第七条（节选）　鼓励和支持志愿服务组织等社会力量积极开展暴雨灾害预警与响应知识宣传，在有关部门组织下有序参与应急演练、灾害救援等活动。
政策表述与事项
-/
def check_827649f3ef20_7 : Rule := ⟨"", [.encourage, .support], .none, "志愿服务组织等社会力量积极开展暴雨灾害预警与响应知识宣传，在有关部门组织下有序参与应急演练、灾害救援等活动"⟩
theorem rule_827649f3ef20_7 (e : Evidence) (cs : List Claim) :
    review check_827649f3ef20_7 e cs = .matchesText ↔ applies check_827649f3ef20_7 e cs :=
  matches_iff check_827649f3ef20_7 e cs
example : tests check_827649f3ef20_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
