import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第二十二条（节选）　医患双方应当共同维护良好医疗环境，遵守下列规定：（一）医务人员应当尊重患者，恪守医德，尊重患者的知情权、同意权和隐私权，为患者保守医疗秘密和健康隐私，维护患者合法权益；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bc072e6bf9dd_22 : Rule :=
  ⟨"医患双方应当共同维护良好医疗环境，遵守下列规定", .duty, ["医务人员应当尊重患者，恪守医德，尊重患者的知情权、同意权和隐私权，为患者保守医疗秘密和健康隐私，维护患者合法权益"]⟩
theorem rule_bc072e6bf9dd_22 (e : Evidence) :
    review check_bc072e6bf9dd_22 1 e = positive check_bc072e6bf9dd_22.mode ↔
    e.scope check_bc072e6bf9dd_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc072e6bf9dd_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bc072e6bf9dd_22 1 e
set_option maxRecDepth 4096 in
example : tests check_bc072e6bf9dd_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bc072e6bf9dd_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第三十六条（节选）　在河道管理范围内进行下列活动，应当经市、县(市、区)人民政府审批部门批准：（一）采砂、采石、取土、弃置砂石或者泥土；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_18b4a453138b_36 : Rule :=
  ⟨"在河道管理范围内进行下列活动，应当经市、县(市、区)人民政府审批部门批准", .duty, ["采砂、采石、取土、弃置砂石或者泥土"]⟩
theorem rule_18b4a453138b_36 (e : Evidence) :
    review check_18b4a453138b_36 1 e = positive check_18b4a453138b_36.mode ↔
    e.scope check_18b4a453138b_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_18b4a453138b_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_18b4a453138b_36 1 e
set_option maxRecDepth 4096 in
example : tests check_18b4a453138b_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_18b4a453138b_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第十六条（节选）　电梯使用单位应当履行下列安全管理义务：（一）制定并组织实施电梯安全管理制度、应急救援预案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b33ce7ed29b7_16 : Rule :=
  ⟨"电梯使用单位应当履行下列安全管理义务", .duty, ["制定并组织实施电梯安全管理制度、应急救援预案"]⟩
theorem rule_b33ce7ed29b7_16 (e : Evidence) :
    review check_b33ce7ed29b7_16 1 e = positive check_b33ce7ed29b7_16.mode ↔
    e.scope check_b33ce7ed29b7_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b33ce7ed29b7_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b33ce7ed29b7_16 1 e
set_option maxRecDepth 4096 in
example : tests check_b33ce7ed29b7_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b33ce7ed29b7_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
