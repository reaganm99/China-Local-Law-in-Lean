import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第十八条（节选）　鼓励采用电气、燃气监控技术，提升对电气线路、燃气管路和设备运行状态的监测、预警和处置能力。
政策表述与事项
-/
def check_edf68f6de4a6_18 : Rule := ⟨"", [.encourage], .none, "采用电气、燃气监控技术，提升对电气线路、燃气管路和设备运行状态的监测、预警和处置能力"⟩
theorem rule_edf68f6de4a6_18 (e : Evidence) (cs : List Claim) :
    review check_edf68f6de4a6_18 e cs = .matchesText ↔ applies check_edf68f6de4a6_18 e cs :=
  matches_iff check_edf68f6de4a6_18 e cs
example : tests check_edf68f6de4a6_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第三十条（节选）　鼓励具有地方特色和民族特色的文艺团体、文化活动、非物质文化遗产和文化创意产品进景区，丰富生态旅游产品内涵。
政策表述与事项
-/
def check_4c63a627c2ee_30 : Rule := ⟨"", [.encourage], .none, "具有地方特色和民族特色的文艺团体、文化活动、非物质文化遗产和文化创意产品进景区，丰富生态旅游产品内涵"⟩
theorem rule_4c63a627c2ee_30 (e : Evidence) (cs : List Claim) :
    review check_4c63a627c2ee_30 e cs = .matchesText ↔ applies check_4c63a627c2ee_30 e cs :=
  matches_iff check_4c63a627c2ee_30 e cs
example : tests check_4c63a627c2ee_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
