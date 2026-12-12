import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第二十条（节选）　鼓励村民住房建设使用绿色节能新技术和装配式建筑，推广应用绿色建材产品。
政策表述与事项
-/
def check_381442d90b91_20 : Rule := ⟨"", [.encourage], .none, "村民住房建设使用绿色节能新技术和装配式建筑，推广应用绿色建材产品"⟩
theorem rule_381442d90b91_20 (e : Evidence) (cs : List Claim) :
    review check_381442d90b91_20 e cs = .matchesText ↔ applies check_381442d90b91_20 e cs :=
  matches_iff check_381442d90b91_20 e cs
example : tests check_381442d90b91_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第六条（节选）　鼓励和支持地下管线数字化、可视化、智能化管理，推广使用新技术、新材料和新工艺，提高地下管线管理水平。
政策表述与事项
-/
def check_3e4fb5724ef6_6 : Rule := ⟨"", [.encourage, .support], .none, "地下管线数字化、可视化、智能化管理，推广使用新技术、新材料和新工艺，提高地下管线管理水平"⟩
theorem rule_3e4fb5724ef6_6 (e : Evidence) (cs : List Claim) :
    review check_3e4fb5724ef6_6 e cs = .matchesText ↔ applies check_3e4fb5724ef6_6 e cs :=
  matches_iff check_3e4fb5724ef6_6 e cs
example : tests check_3e4fb5724ef6_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第十七条（节选）　鼓励国家机关、人民团体和企业事业单位开放所属的食堂、老年人活动中心等场所，为老年人提供助餐、文化、健身、娱乐等服务。
政策表述与事项
-/
def check_aa3aadd37932_17 : Rule := ⟨"", [.encourage], .none, "国家机关、人民团体和企业事业单位开放所属的食堂、老年人活动中心等场所，为老年人提供助餐、文化、健身、娱乐等服务"⟩
theorem rule_aa3aadd37932_17 (e : Evidence) (cs : List Claim) :
    review check_aa3aadd37932_17 e cs = .matchesText ↔ applies check_aa3aadd37932_17 e cs :=
  matches_iff check_aa3aadd37932_17 e cs
example : tests check_aa3aadd37932_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第十四条（节选）　引导和鼓励居民使用无磷洗涤用品，施用有机肥料。
政策表述与事项
-/
def check_827314f744c9_14 : Rule := ⟨"", [.guide, .encourage], .none, "居民使用无磷洗涤用品，施用有机肥料"⟩
theorem rule_827314f744c9_14 (e : Evidence) (cs : List Claim) :
    review check_827314f744c9_14 e cs = .matchesText ↔ applies check_827314f744c9_14 e cs :=
  matches_iff check_827314f744c9_14 e cs
example : tests check_827314f744c9_14 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
