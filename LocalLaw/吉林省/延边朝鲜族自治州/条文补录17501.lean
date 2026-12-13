import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第四十四条（节选）　生产经营单位有下列行为之一的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款：（一）未按照规定设置安全生产管理机构或者配备安全生产管理人员、注册安全工程师的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_485532ed9ccc_44 : Rule :=
  ⟨"生产经营单位有下列行为之一的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款", .includeItem, ["未按照规定设置安全生产管理机构或者配备安全生产管理人员、注册安全工程师的"]⟩
theorem rule_485532ed9ccc_44 (e : Evidence) :
    review check_485532ed9ccc_44 1 e = positive check_485532ed9ccc_44.mode ↔
    e.scope check_485532ed9ccc_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_485532ed9ccc_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_485532ed9ccc_44 1 e
set_option maxRecDepth 4096 in
example : tests check_485532ed9ccc_44 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_485532ed9ccc_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第十四条（节选）　公民应当爱护公共环境卫生，自觉遵守下列规定：（一）不随意在建筑物、构筑物墙面、地面和其他公共设施上涂写、刻画、喷涂、粘贴；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_79ab1049284c_14 : Rule :=
  ⟨"公民应当爱护公共环境卫生，自觉遵守下列规定", .duty, ["不随意在建筑物、构筑物墙面、地面和其他公共设施上涂写、刻画、喷涂、粘贴"]⟩
theorem rule_79ab1049284c_14 (e : Evidence) :
    review check_79ab1049284c_14 1 e = positive check_79ab1049284c_14.mode ↔
    e.scope check_79ab1049284c_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_79ab1049284c_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_79ab1049284c_14 1 e
set_option maxRecDepth 4096 in
example : tests check_79ab1049284c_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_79ab1049284c_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
