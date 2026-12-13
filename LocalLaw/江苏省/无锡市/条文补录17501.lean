import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第十七条（节选）　在下列场所周边距离十米至三百米内，未经市人民政府同意并报省人民政府批准，不得举行集会、游行、示威：（一）国宾下榻处；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f5dd9a29fb18_17 : Rule :=
  ⟨"在下列场所周边距离十米至三百米内，未经市人民政府同意并报省人民政府批准，不得举行集会、游行、示威", .includeItem, ["国宾下榻处"]⟩
theorem rule_f5dd9a29fb18_17 (e : Evidence) :
    review check_f5dd9a29fb18_17 1 e = positive check_f5dd9a29fb18_17.mode ↔
    e.scope check_f5dd9a29fb18_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f5dd9a29fb18_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f5dd9a29fb18_17 1 e
set_option maxRecDepth 4096 in
example : tests check_f5dd9a29fb18_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f5dd9a29fb18_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第三十五条（节选）　卫生健康部门应当会同民政、医疗保障等部门推进医疗和康养服务进入社区和家庭，为居家老年人提供下列服务：（一）完善老年人健康管理体系，建立个人健康档案，开展健康咨询、疾病防治、自救和自我保健等健康指导；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_61d4f2868fa2_35 : Rule :=
  ⟨"卫生健康部门应当会同民政、医疗保障等部门推进医疗和康养服务进入社区和家庭，为居家老年人提供下列服务", .duty, ["完善老年人健康管理体系，建立个人健康档案，开展健康咨询、疾病防治、自救和自我保健等健康指导"]⟩
theorem rule_61d4f2868fa2_35 (e : Evidence) :
    review check_61d4f2868fa2_35 1 e = positive check_61d4f2868fa2_35.mode ↔
    e.scope check_61d4f2868fa2_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61d4f2868fa2_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_61d4f2868fa2_35 1 e
set_option maxRecDepth 4096 in
example : tests check_61d4f2868fa2_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_61d4f2868fa2_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第二十条（节选）　对打击报复举报人的控告，检察机关应当认真受理，及时调查，情况属实的，分别作出处理：（一）国家机关工作人员滥用职权，假公济私，对举报人实行报复陷害，构成犯罪的，应当依法追究其刑事责任；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_814abf84965b_20 : Rule :=
  ⟨"对打击报复举报人的控告，检察机关应当认真受理，及时调查，情况属实的，分别作出处理", .includeItem, ["国家机关工作人员滥用职权，假公济私，对举报人实行报复陷害，构成犯罪的，应当依法追究其刑事责任"]⟩
theorem rule_814abf84965b_20 (e : Evidence) :
    review check_814abf84965b_20 1 e = positive check_814abf84965b_20.mode ↔
    e.scope check_814abf84965b_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_814abf84965b_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_814abf84965b_20 1 e
set_option maxRecDepth 4096 in
example : tests check_814abf84965b_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_814abf84965b_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第三十条（节选）　在河道管理范围内禁止下列活动：（一）倾倒、排放、堆放、填埋矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5aba2b9d4b26_30 : Rule :=
  ⟨"在河道管理范围内禁止下列活动", .ban, ["倾倒、排放、堆放、填埋矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物"]⟩
theorem rule_5aba2b9d4b26_30 (e : Evidence) :
    review check_5aba2b9d4b26_30 1 e = positive check_5aba2b9d4b26_30.mode ↔
    e.scope check_5aba2b9d4b26_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5aba2b9d4b26_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5aba2b9d4b26_30 1 e
set_option maxRecDepth 4096 in
example : tests check_5aba2b9d4b26_30 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5aba2b9d4b26_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第十六条（节选）　村民委员会、居民委员会应当履行下列消防工作职责：（一）建立健全消防安全制度，组织制定防火安全公约，督促村（居）民遵守；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_93335003cc38_16 : Rule :=
  ⟨"村民委员会、居民委员会应当履行下列消防工作职责", .duty, ["建立健全消防安全制度，组织制定防火安全公约，督促村（居）民遵守"]⟩
theorem rule_93335003cc38_16 (e : Evidence) :
    review check_93335003cc38_16 1 e = positive check_93335003cc38_16.mode ↔
    e.scope check_93335003cc38_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93335003cc38_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_93335003cc38_16 1 e
set_option maxRecDepth 4096 in
example : tests check_93335003cc38_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_93335003cc38_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
