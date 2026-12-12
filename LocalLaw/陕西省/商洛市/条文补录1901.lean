import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第八条（节选）　鼓励业主、业主自治组织、建设单位、物业服务企业委托物业服务第三方评估机构，开展物业服务区域划分、物业项目交接和查验、物业服务标准和费用测算、公共收益和物业管理费用审计、物业服务质量评估等活动。
政策表述与事项
-/
def check_fce4f4cb8ec2_8 : Rule := ⟨"", [.encourage], .none, "业主、业主自治组织、建设单位、物业服务企业委托物业服务第三方评估机构，开展物业服务区域划分、物业项目交接和查验、物业服务标准和费用测算、公共收益和物业管理费用审计、物业服务质量评估等活动"⟩
theorem rule_fce4f4cb8ec2_8 (e : Evidence) (cs : List Claim) :
    review check_fce4f4cb8ec2_8 e cs = .matchesText ↔ applies check_fce4f4cb8ec2_8 e cs :=
  matches_iff check_fce4f4cb8ec2_8 e cs
example : tests check_fce4f4cb8ec2_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第二十八条（节选）　鼓励供水单位使用自动化控制系统、信息管理系统和节水的技术、产品和设备，降低工程运行成本，提高供水的安全保障程度。
政策表述与事项
-/
def check_fa45f9e20bd7_28 : Rule := ⟨"", [.encourage], .none, "供水单位使用自动化控制系统、信息管理系统和节水的技术、产品和设备，降低工程运行成本，提高供水的安全保障程度"⟩
theorem rule_fa45f9e20bd7_28 (e : Evidence) (cs : List Claim) :
    review check_fa45f9e20bd7_28 e cs = .matchesText ↔ applies check_fa45f9e20bd7_28 e cs :=
  matches_iff check_fa45f9e20bd7_28 e cs
example : tests check_fa45f9e20bd7_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织通过文艺创作、学术研究、人才培养、捐赠捐助、提供设施等方式，参与陕南民歌保护传承发展工作。
政策表述与事项
-/
def check_b5ce8fb7e257_7 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过文艺创作、学术研究、人才培养、捐赠捐助、提供设施等方式，参与陕南民歌保护传承发展工作"⟩
theorem rule_b5ce8fb7e257_7 (e : Evidence) (cs : List Claim) :
    review check_b5ce8fb7e257_7 e cs = .matchesText ↔ applies check_b5ce8fb7e257_7 e cs :=
  matches_iff check_b5ce8fb7e257_7 e cs
example : tests check_b5ce8fb7e257_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第二十二条（节选）　鼓励公民、法人和其他组织在有效保护的基础上，利用科技手段，将陕南民歌与旅游、动漫、网游、文创等产业融合，开发具有陕南民歌特色的文化艺术产品和旅游服务项目。
政策表述与事项
-/
def check_b5ce8fb7e257_22 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织在有效保护的基础上，利用科技手段，将陕南民歌与旅游、动漫、网游、文创等产业融合，开发具有陕南民歌特色的文化艺术产品和旅游服务项目"⟩
theorem rule_b5ce8fb7e257_22 (e : Evidence) (cs : List Claim) :
    review check_b5ce8fb7e257_22 e cs = .matchesText ↔ applies check_b5ce8fb7e257_22 e cs :=
  matches_iff check_b5ce8fb7e257_22 e cs
example : tests check_b5ce8fb7e257_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第二十三条（节选）　鼓励陕南民歌演出团体、代表性传承人、热爱陕南民歌的文艺工作者和文艺爱好者与互联网平台加强合作，建设在线剧院、数字剧场，培育发展线上演播展演等传播形式，加快发展新型文化业态。
政策表述与事项
-/
def check_b5ce8fb7e257_23 : Rule := ⟨"", [.encourage], .none, "陕南民歌演出团体、代表性传承人、热爱陕南民歌的文艺工作者和文艺爱好者与互联网平台加强合作，建设在线剧院、数字剧场，培育发展线上演播展演等传播形式，加快发展新型文化业态"⟩
theorem rule_b5ce8fb7e257_23 (e : Evidence) (cs : List Claim) :
    review check_b5ce8fb7e257_23 e cs = .matchesText ↔ applies check_b5ce8fb7e257_23 e cs :=
  matches_iff check_b5ce8fb7e257_23 e cs
example : tests check_b5ce8fb7e257_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
