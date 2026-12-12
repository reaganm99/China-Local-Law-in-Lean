import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第三十条（节选）　鼓励国家机关、企业事业单位和其他组织评选、表彰、奖励其职工、成员的文明行为。
政策表述与事项
-/
def check_3ac8cd2d41a5_30 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位和其他组织评选、表彰、奖励其职工、成员的文明行为"⟩
theorem rule_3ac8cd2d41a5_30 (e : Evidence) (cs : List Claim) :
    review check_3ac8cd2d41a5_30 e cs = .matchesText ↔ applies check_3ac8cd2d41a5_30 e cs :=
  matches_iff check_3ac8cd2d41a5_30 e cs
example : tests check_3ac8cd2d41a5_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第十六条（节选）　鼓励将可回收物、大件垃圾交售至回收服务点，或者预约其上门收集。
政策表述与事项
-/
def check_e5618af11904_16 : Rule := ⟨"", [.encourage], .none, "将可回收物、大件垃圾交售至回收服务点，或者预约其上门收集"⟩
theorem rule_e5618af11904_16 (e : Evidence) (cs : List Claim) :
    review check_e5618af11904_16 e cs = .matchesText ↔ applies check_e5618af11904_16 e cs :=
  matches_iff check_e5618af11904_16 e cs
example : tests check_e5618af11904_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文节选
第八条（节选）　鼓励、引导社会力量参与建设和运营电动自行车停放、充电场所，推广设置符合标准的充电柜、换电柜和安装电梯智能阻止系统。
政策表述与事项
-/
def check_eac6d953b157_8 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量参与建设和运营电动自行车停放、充电场所，推广设置符合标准的充电柜、换电柜和安装电梯智能阻止系统"⟩
theorem rule_eac6d953b157_8 (e : Evidence) (cs : List Claim) :
    review check_eac6d953b157_8 e cs = .matchesText ↔ applies check_eac6d953b157_8 e cs :=
  matches_iff check_eac6d953b157_8 e cs
example : tests check_eac6d953b157_8 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
