import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第二十八条（节选）　鼓励居民住宅区、企业、个人专用停车场在满足自身停车需求的前提下向社会开放，实行错时共享，有偿使用；
政策表述与事项
-/
def check_5464e99e9e12_28 : Rule := ⟨"", [.encourage], .none, "居民住宅区、企业、个人专用停车场在满足自身停车需求的前提下向社会开放，实行错时共享，有偿使用"⟩
theorem rule_5464e99e9e12_28 (e : Evidence) (cs : List Claim) :
    review check_5464e99e9e12_28 e cs = .matchesText ↔ applies check_5464e99e9e12_28 e cs :=
  matches_iff check_5464e99e9e12_28 e cs
example : tests check_5464e99e9e12_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第十六条（节选）　鼓励单位和个人使用可循环利用的产品，促进闲置物品再使用。
政策表述与事项
-/
def check_56f412c2b1ac_16 : Rule := ⟨"", [.encourage], .none, "单位和个人使用可循环利用的产品，促进闲置物品再使用"⟩
theorem rule_56f412c2b1ac_16 (e : Evidence) (cs : List Claim) :
    review check_56f412c2b1ac_16 e cs = .matchesText ↔ applies check_56f412c2b1ac_16 e cs :=
  matches_iff check_56f412c2b1ac_16 e cs
example : tests check_56f412c2b1ac_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第十五条（节选）　鼓励将守信情况融入乡村（社区）治理评价体系，弘扬诚信家风、村风。
政策表述与事项
-/
def check_a432044acb04_15 : Rule := ⟨"", [.encourage], .none, "将守信情况融入乡村（社区）治理评价体系，弘扬诚信家风、村风"⟩
theorem rule_a432044acb04_15 (e : Evidence) (cs : List Claim) :
    review check_a432044acb04_15 e cs = .matchesText ↔ applies check_a432044acb04_15 e cs :=
  matches_iff check_a432044acb04_15 e cs
example : tests check_a432044acb04_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第十九条（节选）　鼓励市场信用信息采集单位按照约定向市公共信用信息共享平台提供市场信用信息，并对其提供的信用信息的合法性、真实性、准确性负责。
政策表述与事项
-/
def check_a432044acb04_19 : Rule := ⟨"", [.encourage], .none, "市场信用信息采集单位按照约定向市公共信用信息共享平台提供市场信用信息，并对其提供的信用信息的合法性、真实性、准确性负责"⟩
theorem rule_a432044acb04_19 (e : Evidence) (cs : List Claim) :
    review check_a432044acb04_19 e cs = .matchesText ↔ applies check_a432044acb04_19 e cs :=
  matches_iff check_a432044acb04_19 e cs
example : tests check_a432044acb04_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
