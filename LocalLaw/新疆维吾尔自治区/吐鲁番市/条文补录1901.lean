import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031
原文节选
第六条（节选）　鼓励、引导社会资本参与电动车集中停放充电场所的建设、运营和维护；
政策表述与事项
-/
def check_0e5ddd85cdab_6 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与电动车集中停放充电场所的建设、运营和维护"⟩
theorem rule_0e5ddd85cdab_6 (e : Evidence) (cs : List Claim) :
    review check_0e5ddd85cdab_6 e cs = .matchesText ↔ applies check_0e5ddd85cdab_6 e cs :=
  matches_iff check_0e5ddd85cdab_6 e cs
example : tests check_0e5ddd85cdab_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第二十一条（节选）　鼓励和支持见义勇为行为。
政策表述与事项
-/
def check_830dcdfbbb1d_21 : Rule := ⟨"", [.encourage, .support], .none, "见义勇为行为"⟩
theorem rule_830dcdfbbb1d_21 (e : Evidence) (cs : List Claim) :
    review check_830dcdfbbb1d_21 e cs = .matchesText ↔ applies check_830dcdfbbb1d_21 e cs :=
  matches_iff check_830dcdfbbb1d_21 e cs
example : tests check_830dcdfbbb1d_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第二十四条（节选）　鼓励为需要急救的人员拨打急救电话呼救，并提供必要帮助。
政策表述与事项
-/
def check_830dcdfbbb1d_24 : Rule := ⟨"", [.encourage], .none, "为需要急救的人员拨打急救电话呼救，并提供必要帮助"⟩
theorem rule_830dcdfbbb1d_24 (e : Evidence) (cs : List Claim) :
    review check_830dcdfbbb1d_24 e cs = .matchesText ↔ applies check_830dcdfbbb1d_24 e cs :=
  matches_iff check_830dcdfbbb1d_24 e cs
example : tests check_830dcdfbbb1d_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第十条（节选）　鼓励、支持社会力量以认种、认管等方式参与林木管护，创新机制，推行社会化管理。
政策表述与事项
-/
def check_25ff0a544b86_10 : Rule := ⟨"", [.encourage, .support], .none, "社会力量以认种、认管等方式参与林木管护，创新机制，推行社会化管理"⟩
theorem rule_25ff0a544b86_10 (e : Evidence) (cs : List Claim) :
    review check_25ff0a544b86_10 e cs = .matchesText ↔ applies check_25ff0a544b86_10 e cs :=
  matches_iff check_25ff0a544b86_10 e cs
example : tests check_25ff0a544b86_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第十三条（节选）　鼓励葡萄干加工企业建立在线监控网络，实现对产品质量安全的控制与管理。
政策表述与事项
-/
def check_c22d4a6dd07b_13 : Rule := ⟨"", [.encourage], .none, "葡萄干加工企业建立在线监控网络，实现对产品质量安全的控制与管理"⟩
theorem rule_c22d4a6dd07b_13 (e : Evidence) (cs : List Claim) :
    review check_c22d4a6dd07b_13 e cs = .matchesText ↔ applies check_c22d4a6dd07b_13 e cs :=
  matches_iff check_c22d4a6dd07b_13 e cs
example : tests check_c22d4a6dd07b_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第二十八条（节选）　鼓励葡萄干集中交易市场开办者和生产经营者建立安全追溯体系，利用信息化手段采集和记录交易葡萄干的相关信息。
政策表述与事项
-/
def check_c22d4a6dd07b_28 : Rule := ⟨"", [.encourage], .none, "葡萄干集中交易市场开办者和生产经营者建立安全追溯体系，利用信息化手段采集和记录交易葡萄干的相关信息"⟩
theorem rule_c22d4a6dd07b_28 (e : Evidence) (cs : List Claim) :
    review check_c22d4a6dd07b_28 e cs = .matchesText ↔ applies check_c22d4a6dd07b_28 e cs :=
  matches_iff check_c22d4a6dd07b_28 e cs
example : tests check_c22d4a6dd07b_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
