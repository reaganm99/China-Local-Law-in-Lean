import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第十五条（节选）　支持优质普惠性幼儿园采取合作办园、集团化管理等方式，扩大优质学前教育公共服务资源。
政策表述与事项
-/
def check_fc7537a5f477_15 : Rule := ⟨"", [.support], .none, "优质普惠性幼儿园采取合作办园、集团化管理等方式，扩大优质学前教育公共服务资源"⟩
theorem rule_fc7537a5f477_15 (e : Evidence) (cs : List Claim) :
    review check_fc7537a5f477_15 e cs = .matchesText ↔ applies check_fc7537a5f477_15 e cs :=
  matches_iff check_fc7537a5f477_15 e cs
example : tests check_fc7537a5f477_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第十二条（节选）　鼓励见义勇为，依法奖励和表彰见义勇为人员，保护其合法权益。
政策表述与事项
-/
def check_94b247d91894_12 : Rule := ⟨"", [.encourage], .none, "见义勇为，依法奖励和表彰见义勇为人员，保护其合法权益"⟩
theorem rule_94b247d91894_12 (e : Evidence) (cs : List Claim) :
    review check_94b247d91894_12 e cs = .matchesText ↔ applies check_94b247d91894_12 e cs :=
  matches_iff check_94b247d91894_12 e cs
example : tests check_94b247d91894_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第十三条（节选）　鼓励公民以适当的方式对需要救助的人员提供帮助，并保护其合法权益。
政策表述与事项
-/
def check_94b247d91894_13 : Rule := ⟨"", [.encourage], .none, "公民以适当的方式对需要救助的人员提供帮助，并保护其合法权益"⟩
theorem rule_94b247d91894_13 (e : Evidence) (cs : List Claim) :
    review check_94b247d91894_13 e cs = .matchesText ↔ applies check_94b247d91894_13 e cs :=
  matches_iff check_94b247d91894_13 e cs
example : tests check_94b247d91894_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第十四条（节选）　鼓励和支持扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善公益活动当事人的合法权益。
政策表述与事项
-/
def check_94b247d91894_14 : Rule := ⟨"", [.encourage, .support], .none, "扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善公益活动当事人的合法权益"⟩
theorem rule_94b247d91894_14 (e : Evidence) (cs : List Claim) :
    review check_94b247d91894_14 e cs = .matchesText ↔ applies check_94b247d91894_14 e cs :=
  matches_iff check_94b247d91894_14 e cs
example : tests check_94b247d91894_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第十八条（节选）　鼓励和支持国家机关、基层自治组织、企业事业单位和社会组织利用本单位场所设立爱心服务点，为环卫工人、户外工作人员等需要帮助的人员提供饮水、加热饭菜、遮风避雨等便利。
政策表述与事项
-/
def check_94b247d91894_18 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、基层自治组织、企业事业单位和社会组织利用本单位场所设立爱心服务点，为环卫工人、户外工作人员等需要帮助的人员提供饮水、加热饭菜、遮风避雨等便利"⟩
theorem rule_94b247d91894_18 (e : Evidence) (cs : List Claim) :
    review check_94b247d91894_18 e cs = .matchesText ↔ applies check_94b247d91894_18 e cs :=
  matches_iff check_94b247d91894_18 e cs
example : tests check_94b247d91894_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第十八条（节选）　鼓励校企合作，为旅游院校和旅游专业在校学生提供社会实践岗位，培养实用型旅游专业人才。
政策表述与事项
-/
def check_a1555adecda5_18 : Rule := ⟨"", [.encourage], .none, "校企合作，为旅游院校和旅游专业在校学生提供社会实践岗位，培养实用型旅游专业人才"⟩
theorem rule_a1555adecda5_18 (e : Evidence) (cs : List Claim) :
    review check_a1555adecda5_18 e cs = .matchesText ↔ applies check_a1555adecda5_18 e cs :=
  matches_iff check_a1555adecda5_18 e cs
example : tests check_a1555adecda5_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第十九条（节选）　鼓励旅游经营主体利用互联网平台开展旅游电子商务，提供信息查询、预订、支付和评价等在线服务，提升便利化服务水平。
政策表述与事项
-/
def check_a1555adecda5_19 : Rule := ⟨"", [.encourage], .none, "旅游经营主体利用互联网平台开展旅游电子商务，提供信息查询、预订、支付和评价等在线服务，提升便利化服务水平"⟩
theorem rule_a1555adecda5_19 (e : Evidence) (cs : List Claim) :
    review check_a1555adecda5_19 e cs = .matchesText ↔ applies check_a1555adecda5_19 e cs :=
  matches_iff check_a1555adecda5_19 e cs
example : tests check_a1555adecda5_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
