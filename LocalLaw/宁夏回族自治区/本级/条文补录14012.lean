import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第二条（节选）　本条例适用于自治区行政区域内的企业。
直接适用与事项核对
-/
def check_aa984d44aca1_2 : Rule :=
  ⟨some "自治区行政区域内", "的企业", .direct, "本条例", false⟩
theorem rule_aa984d44aca1_2 (e : Evidence) :
    review check_aa984d44aca1_2 e = expected check_aa984d44aca1_2 ↔ applies check_aa984d44aca1_2 e :=
  conclusion_iff check_aa984d44aca1_2 e
example : tests check_aa984d44aca1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第二条（节选）　本条例适用于本自治区行政区域城镇开发边界内的城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_b31bf001f97b_2 : Rule :=
  ⟨none, "本自治区行政区域城镇开发边界内的城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_b31bf001f97b_2 (e : Evidence) :
    review check_b31bf001f97b_2 e = expected check_b31bf001f97b_2 ↔ applies check_b31bf001f97b_2 e :=
  conclusion_iff check_b31bf001f97b_2 e
example : tests check_b31bf001f97b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第六十六条（节选）　抢险、救灾及其他临时性建筑设施和农村农民自建底层住宅的建筑活动，不适用本条例。
排除适用与事项核对
-/
def check_270a545e5fe5_66 : Rule :=
  ⟨none, "抢险、救灾及其他临时性建筑设施和农村农民自建底层住宅的建筑活动", .exclude, "本条例", false⟩
theorem rule_270a545e5fe5_66 (e : Evidence) :
    review check_270a545e5fe5_66 e = expected check_270a545e5fe5_66 ↔ applies check_270a545e5fe5_66 e :=
  conclusion_iff check_270a545e5fe5_66 e
example : tests check_270a545e5fe5_66 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第二条（节选）　自然人、法人和非法人组织在自治区行政区域内开展慈善活动以及与慈善有关的活动，适用本条例。
直接适用与事项核对
-/
def check_7d1cdf90eea6_2 : Rule :=
  ⟨none, "自然人、法人和非法人组织在自治区行政区域内开展慈善活动以及与慈善有关的活动", .direct, "本条例", false⟩
theorem rule_7d1cdf90eea6_2 (e : Evidence) :
    review check_7d1cdf90eea6_2 e = expected check_7d1cdf90eea6_2 ↔ applies check_7d1cdf90eea6_2 e :=
  conclusion_iff check_7d1cdf90eea6_2 e
example : tests check_7d1cdf90eea6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第二条（节选）　在自治区行政区域内为经济困难的公民和符合法定条件的其他当事人无偿提供法律咨询、代理、刑事辩护等法律服务的，适用本条例。
直接适用与事项核对
-/
def check_35eb53f3edd1_2 : Rule :=
  ⟨some "在自治区行政区域内", "为经济困难的公民和符合法定条件的其他当事人无偿提供法律咨询、代理、刑事辩护等法律服务的", .direct, "本条例", false⟩
theorem rule_35eb53f3edd1_2 (e : Evidence) :
    review check_35eb53f3edd1_2 e = expected check_35eb53f3edd1_2 ↔ applies check_35eb53f3edd1_2 e :=
  conclusion_iff check_35eb53f3edd1_2 e
example : tests check_35eb53f3edd1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第四十一条（节选）　见义勇为群体的表彰奖励适用本条例。
直接适用与事项核对
-/
def check_d13b2347e786_41 : Rule :=
  ⟨none, "见义勇为群体的表彰奖励", .direct, "本条例", false⟩
theorem rule_d13b2347e786_41 (e : Evidence) :
    review check_d13b2347e786_41 e = expected check_d13b2347e786_41 ↔ applies check_d13b2347e786_41 e :=
  conclusion_iff check_d13b2347e786_41 e
example : tests check_d13b2347e786_41 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第二条（节选）　本条例适用于贺兰山东麓葡萄酒产区保护及相关管理活动。
直接适用与事项核对
-/
def check_c53e3c463fea_2 : Rule :=
  ⟨none, "贺兰山东麓葡萄酒产区保护及相关管理活动", .direct, "本条例", false⟩
theorem rule_c53e3c463fea_2 (e : Evidence) :
    review check_c53e3c463fea_2 e = expected check_c53e3c463fea_2 ↔ applies check_c53e3c463fea_2 e :=
  conclusion_iff check_c53e3c463fea_2 e
example : tests check_c53e3c463fea_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
