import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第十二条（节选）　开展生产经营活动的单位应当符合下列安全生产要求：（一）生产经营场所和设备、设施、工艺符合有关安全生产法律、法规的规定，符合国家标准、行业标准或者地方标准的要求；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e7605cb52c4c_12 : Rule :=
  ⟨"开展生产经营活动的单位应当符合下列安全生产要求", .duty, ["生产经营场所和设备、设施、工艺符合有关安全生产法律、法规的规定，符合国家标准、行业标准或者地方标准的要求"]⟩
theorem rule_e7605cb52c4c_12 (e : Evidence) :
    review check_e7605cb52c4c_12 1 e = positive check_e7605cb52c4c_12.mode ↔
    e.scope check_e7605cb52c4c_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7605cb52c4c_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e7605cb52c4c_12 1 e
set_option maxRecDepth 4096 in
example : tests check_e7605cb52c4c_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e7605cb52c4c_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第十三条（节选）　生产经营单位的生产经营场所规划、布局、设计应当符合相关法律、法规规定，并符合以下要求：（一）安全出口、疏散通道、应急避难场所等符合国家标准或者行业标准的规定；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e7605cb52c4c_13 : Rule :=
  ⟨"生产经营单位的生产经营场所规划、布局、设计应当符合相关法律、法规规定，并符合以下要求", .duty, ["安全出口、疏散通道、应急避难场所等符合国家标准或者行业标准的规定"]⟩
theorem rule_e7605cb52c4c_13 (e : Evidence) :
    review check_e7605cb52c4c_13 1 e = positive check_e7605cb52c4c_13.mode ↔
    e.scope check_e7605cb52c4c_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7605cb52c4c_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e7605cb52c4c_13 1 e
set_option maxRecDepth 4096 in
example : tests check_e7605cb52c4c_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e7605cb52c4c_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第四十条（节选）　对下列生产经营单位应当进行重点检查：（一）存在重大危险源、重大事故隐患以及事故风险较高的生产经营单位；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e7605cb52c4c_40 : Rule :=
  ⟨"对下列生产经营单位应当进行重点检查", .duty, ["存在重大危险源、重大事故隐患以及事故风险较高的生产经营单位"]⟩
theorem rule_e7605cb52c4c_40 (e : Evidence) :
    review check_e7605cb52c4c_40 1 e = positive check_e7605cb52c4c_40.mode ↔
    e.scope check_e7605cb52c4c_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7605cb52c4c_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e7605cb52c4c_40 1 e
set_option maxRecDepth 4096 in
example : tests check_e7605cb52c4c_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e7605cb52c4c_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第十九条（节选）　对老旧街区、老旧住宅小区等区域实施更新改造的，应当同步落实下列消防安全措施：（一）开辟并保持消防车通道畅通，设置明显标识，严禁占用、堵塞；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f98c956b8467_19 : Rule :=
  ⟨"对老旧街区、老旧住宅小区等区域实施更新改造的，应当同步落实下列消防安全措施", .duty, ["开辟并保持消防车通道畅通，设置明显标识，严禁占用、堵塞"]⟩
theorem rule_f98c956b8467_19 (e : Evidence) :
    review check_f98c956b8467_19 1 e = positive check_f98c956b8467_19.mode ↔
    e.scope check_f98c956b8467_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f98c956b8467_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f98c956b8467_19 1 e
set_option maxRecDepth 4096 in
example : tests check_f98c956b8467_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f98c956b8467_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第二十条（节选）　消防安全重点单位应当采取下列保障本单位消防安全的措施：（一）每半年至少组织一次灭火和应急疏散演练；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f98c956b8467_20 : Rule :=
  ⟨"消防安全重点单位应当采取下列保障本单位消防安全的措施", .duty, ["每半年至少组织一次灭火和应急疏散演练"]⟩
theorem rule_f98c956b8467_20 (e : Evidence) :
    review check_f98c956b8467_20 1 e = positive check_f98c956b8467_20.mode ↔
    e.scope check_f98c956b8467_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f98c956b8467_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f98c956b8467_20 1 e
set_option maxRecDepth 4096 in
example : tests check_f98c956b8467_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f98c956b8467_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第二十二条（节选）　高层建筑的管理人应当采取下列保障高层建筑消防安全的措施：（一）按照国家和省相关标准配备自救呼吸器、逃生缓降器、逃生绳等逃生疏散设施器材；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f98c956b8467_22 : Rule :=
  ⟨"高层建筑的管理人应当采取下列保障高层建筑消防安全的措施", .duty, ["按照国家和省相关标准配备自救呼吸器、逃生缓降器、逃生绳等逃生疏散设施器材"]⟩
theorem rule_f98c956b8467_22 (e : Evidence) :
    review check_f98c956b8467_22 1 e = positive check_f98c956b8467_22.mode ↔
    e.scope check_f98c956b8467_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f98c956b8467_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f98c956b8467_22 1 e
set_option maxRecDepth 4096 in
example : tests check_f98c956b8467_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f98c956b8467_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第二十五条（节选）　本条例第二十四条规定以外的其他生产、经营、储存场所确需值守居住的，应当符合下列消防安全规定：（一）住宿区域应当靠近安全出口，并与非住宿区域采用防火隔墙、防火门进行防火分隔；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f98c956b8467_25 : Rule :=
  ⟨"本条例第二十四条规定以外的其他生产、经营、储存场所确需值守居住的，应当符合下列消防安全规定", .includeItem, ["住宿区域应当靠近安全出口，并与非住宿区域采用防火隔墙、防火门进行防火分隔"]⟩
theorem rule_f98c956b8467_25 (e : Evidence) :
    review check_f98c956b8467_25 1 e = positive check_f98c956b8467_25.mode ↔
    e.scope check_f98c956b8467_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f98c956b8467_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f98c956b8467_25 1 e
set_option maxRecDepth 4096 in
example : tests check_f98c956b8467_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f98c956b8467_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
