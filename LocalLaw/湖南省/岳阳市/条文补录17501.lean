import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文节选
第十二条（节选）　从事犬只销售、运输、诊疗、展览、美容、寄养、训练等经营活动的机构，应当依法办理相关手续，接受公安、市场监督管理、农业农村、城市管理等部门的监督管理，并遵守下列规定：（一）建立犬只品种、来源、流向、诊疗记录等台账；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_76c4aca612f7_12 : Rule :=
  ⟨"从事犬只销售、运输、诊疗、展览、美容、寄养、训练等经营活动的机构，应当依法办理相关手续，接受公安、市场监督管理、农业农村、城市管理等部门的监督管理，并遵守下列规定", .duty, ["建立犬只品种、来源、流向、诊疗记录等台账"]⟩
theorem rule_76c4aca612f7_12 (e : Evidence) :
    review check_76c4aca612f7_12 1 e = positive check_76c4aca612f7_12.mode ↔
    e.scope check_76c4aca612f7_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76c4aca612f7_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_76c4aca612f7_12 1 e
set_option maxRecDepth 4096 in
example : tests check_76c4aca612f7_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_76c4aca612f7_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第十五条（节选）　卫生健康部门应当做好以下居家养老服务工作：（一）健全家庭医生签约制度，优化家庭医生签约服务模式，落实签约居民在就医、用药、转诊等方面的政策；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aa3aadd37932_15 : Rule :=
  ⟨"卫生健康部门应当做好以下居家养老服务工作", .duty, ["健全家庭医生签约制度，优化家庭医生签约服务模式，落实签约居民在就医、用药、转诊等方面的政策"]⟩
theorem rule_aa3aadd37932_15 (e : Evidence) :
    review check_aa3aadd37932_15 1 e = positive check_aa3aadd37932_15.mode ↔
    e.scope check_aa3aadd37932_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aa3aadd37932_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aa3aadd37932_15 1 e
set_option maxRecDepth 4096 in
example : tests check_aa3aadd37932_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aa3aadd37932_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第十六条（节选）　维护网络文明，遵守下列文明行为规范：（一）网络运营者不得泄露、篡改、毁损其收集的个人信息，未经被收集者同意，不得非法向他人提供个人信息；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b11a3c6d4e53_16 : Rule :=
  ⟨"维护网络文明，遵守下列文明行为规范", .standard, ["网络运营者不得泄露、篡改、毁损其收集的个人信息，未经被收集者同意，不得非法向他人提供个人信息"]⟩
theorem rule_b11a3c6d4e53_16 (e : Evidence) :
    review check_b11a3c6d4e53_16 1 e = positive check_b11a3c6d4e53_16.mode ↔
    e.scope check_b11a3c6d4e53_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b11a3c6d4e53_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b11a3c6d4e53_16 1 e
set_option maxRecDepth 4096 in
example : tests check_b11a3c6d4e53_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b11a3c6d4e53_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第三十八条（节选）　有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：（一）违反本条例规定，拒不配合行政执法工作，拒不履行行政处罚决定；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b11a3c6d4e53_38 : Rule :=
  ⟨"有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任", .includeItem, ["违反本条例规定，拒不配合行政执法工作，拒不履行行政处罚决定"]⟩
theorem rule_b11a3c6d4e53_38 (e : Evidence) :
    review check_b11a3c6d4e53_38 1 e = positive check_b11a3c6d4e53_38.mode ↔
    e.scope check_b11a3c6d4e53_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b11a3c6d4e53_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b11a3c6d4e53_38 1 e
set_option maxRecDepth 4096 in
example : tests check_b11a3c6d4e53_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b11a3c6d4e53_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
