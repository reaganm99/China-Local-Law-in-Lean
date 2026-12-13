import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第四十四条（节选）　公安、城市管理、农业农村、市场监管等部门及其工作人员有下列行为之一的，由有关机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反本条例规定办理养犬登记或者故意拖延不办的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1d38b14489e8_44 : Rule :=
  ⟨"公安、城市管理、农业农村、市场监管等部门及其工作人员有下列行为之一的，由有关机关依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["违反本条例规定办理养犬登记或者故意拖延不办的"]⟩
theorem rule_1d38b14489e8_44 (e : Evidence) :
    review check_1d38b14489e8_44 1 e = positive check_1d38b14489e8_44.mode ↔
    e.scope check_1d38b14489e8_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d38b14489e8_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1d38b14489e8_44 1 e
set_option maxRecDepth 4096 in
example : tests check_1d38b14489e8_44 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1d38b14489e8_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第二十四条（节选）　特种设备安全监督管理部门对下列电梯实施重点监督检查：（一）公众聚集场所的电梯；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a42c22527636_24 : Rule :=
  ⟨"特种设备安全监督管理部门对下列电梯实施重点监督检查", .includeItem, ["公众聚集场所的电梯"]⟩
theorem rule_a42c22527636_24 (e : Evidence) :
    review check_a42c22527636_24 1 e = positive check_a42c22527636_24.mode ↔
    e.scope check_a42c22527636_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a42c22527636_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a42c22527636_24 1 e
set_option maxRecDepth 4096 in
example : tests check_a42c22527636_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a42c22527636_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
