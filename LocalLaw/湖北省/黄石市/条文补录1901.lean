import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第二十五条（节选）　鼓励有条件的国家机关、社会团体、企事业单位向社会开放专用停车场，实现停车资源共享。
政策表述与资格
-/
def check_526414e6e088_25 : Rule := ⟨"", [.encourage], .qualification "有条件的", "国家机关、社会团体、企事业单位向社会开放专用停车场，实现停车资源共享"⟩
theorem rule_526414e6e088_25 (e : Evidence) (cs : List Claim) :
    review check_526414e6e088_25 e cs = .matchesText ↔ applies check_526414e6e088_25 e cs :=
  matches_iff check_526414e6e088_25 e cs
example : tests check_526414e6e088_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第六条（节选）　鼓励和支持商业网点利用互联网、物联网、云计算等现代信息技术，采取线下体验、网订店送、网上会展等多种形式，在营销、支付、售后服务等方面，实现线下与线上交易、有形与无形市场融合发展。
政策表述与事项
-/
def check_0b16ab7dc0c1_6 : Rule := ⟨"", [.encourage, .support], .none, "商业网点利用互联网、物联网、云计算等现代信息技术，采取线下体验、网订店送、网上会展等多种形式，在营销、支付、售后服务等方面，实现线下与线上交易、有形与无形市场融合发展"⟩
theorem rule_0b16ab7dc0c1_6 (e : Evidence) (cs : List Claim) :
    review check_0b16ab7dc0c1_6 e cs = .matchesText ↔ applies check_0b16ab7dc0c1_6 e cs :=
  matches_iff check_0b16ab7dc0c1_6 e cs
example : tests check_0b16ab7dc0c1_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第三十条（节选）　鼓励采用新技术、新工艺，提高污泥的资源化利用水平。
政策表述与事项
-/
def check_81ad4ce469b3_30 : Rule := ⟨"", [.encourage], .none, "采用新技术、新工艺，提高污泥的资源化利用水平"⟩
theorem rule_81ad4ce469b3_30 (e : Evidence) (cs : List Claim) :
    review check_81ad4ce469b3_30 e cs = .matchesText ↔ applies check_81ad4ce469b3_30 e cs :=
  matches_iff check_81ad4ce469b3_30 e cs
example : tests check_81ad4ce469b3_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第二十五条（节选）　鼓励工业遗产在妥善保护的前提下，与文化创意产业、博览科学教育、旅游生态环境等相结合，建设创意产业园、主题博物馆、主题文化广场、遗址公园等，促进工业遗产的集中展示和合理利用。
政策表述与事项
-/
def check_50efdab57984_25 : Rule := ⟨"", [.encourage], .none, "工业遗产在妥善保护的前提下，与文化创意产业、博览科学教育、旅游生态环境等相结合，建设创意产业园、主题博物馆、主题文化广场、遗址公园等，促进工业遗产的集中展示和合理利用"⟩
theorem rule_50efdab57984_25 (e : Evidence) (cs : List Claim) :
    review check_50efdab57984_25 e cs = .matchesText ↔ applies check_50efdab57984_25 e cs :=
  matches_iff check_50efdab57984_25 e cs
example : tests check_50efdab57984_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第二十七条（节选）　鼓励开展工业遗产的学术研究和交流，挖掘工业遗产价值，推动工业遗产再利用。
政策表述与事项
-/
def check_50efdab57984_27 : Rule := ⟨"", [.encourage], .none, "开展工业遗产的学术研究和交流，挖掘工业遗产价值，推动工业遗产再利用"⟩
theorem rule_50efdab57984_27 (e : Evidence) (cs : List Claim) :
    review check_50efdab57984_27 e cs = .matchesText ↔ applies check_50efdab57984_27 e cs :=
  matches_iff check_50efdab57984_27 e cs
example : tests check_50efdab57984_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第二十八条（节选）　鼓励社会资本参与既有住宅加装电梯项目，建立投资主体多元的加装电梯工作模式。
政策表述与事项
-/
def check_5f2d3d3fe0f5_28 : Rule := ⟨"", [.encourage], .none, "社会资本参与既有住宅加装电梯项目，建立投资主体多元的加装电梯工作模式"⟩
theorem rule_5f2d3d3fe0f5_28 (e : Evidence) (cs : List Claim) :
    review check_5f2d3d3fe0f5_28 e cs = .matchesText ↔ applies check_5f2d3d3fe0f5_28 e cs :=
  matches_iff check_5f2d3d3fe0f5_28 e cs
example : tests check_5f2d3d3fe0f5_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第二十条（节选）　倡导生产者、销售者为所售电动自行车投保第三者责任险、人身意外伤害险等险种。
政策表述与事项
-/
def check_0f57e5f208ac_20 : Rule := ⟨"", [.advocate], .none, "生产者、销售者为所售电动自行车投保第三者责任险、人身意外伤害险等险种"⟩
theorem rule_0f57e5f208ac_20 (e : Evidence) (cs : List Claim) :
    review check_0f57e5f208ac_20 e cs = .matchesText ↔ applies check_0f57e5f208ac_20 e cs :=
  matches_iff check_0f57e5f208ac_20 e cs
example : tests check_0f57e5f208ac_20 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第七条（节选）　鼓励和支持高等院校、科研单位以及其他相关企业事业单位开展尾矿资源综合利用等技术研究，推广使用新技术、新工艺、新材料和新产品，提高矿山生态修复的科学技术水平。
政策表述与事项
-/
def check_8b5312fe23c7_7 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研单位以及其他相关企业事业单位开展尾矿资源综合利用等技术研究，推广使用新技术、新工艺、新材料和新产品，提高矿山生态修复的科学技术水平"⟩
theorem rule_8b5312fe23c7_7 (e : Evidence) (cs : List Claim) :
    review check_8b5312fe23c7_7 e cs = .matchesText ↔ applies check_8b5312fe23c7_7 e cs :=
  matches_iff check_8b5312fe23c7_7 e cs
example : tests check_8b5312fe23c7_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
