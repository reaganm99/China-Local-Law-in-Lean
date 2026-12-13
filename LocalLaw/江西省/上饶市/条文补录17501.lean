import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第十二条（节选）　新建物业符合下列条件后，建设单位方可办理物业交付手续：（一）建设工程竣工验收合格，取得自然资源、城市管理、住房和城乡建设、生态环境、人防等主管部门出具的认可或者准许使用文件，并经住房和城乡建设主管部门备案；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_59faf37ad97a_12 : Rule :=
  ⟨"新建物业符合下列条件后，建设单位方可办理物业交付手续", .includeItem, ["建设工程竣工验收合格，取得自然资源、城市管理、住房和城乡建设、生态环境、人防等主管部门出具的认可或者准许使用文件，并经住房和城乡建设主管部门备案"]⟩
theorem rule_59faf37ad97a_12 (e : Evidence) :
    review check_59faf37ad97a_12 1 e = positive check_59faf37ad97a_12.mode ↔
    e.scope check_59faf37ad97a_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_59faf37ad97a_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_59faf37ad97a_12 1 e
set_option maxRecDepth 4096 in
example : tests check_59faf37ad97a_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_59faf37ad97a_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第四十五条（节选）　建设工程施工应当符合下列要求：（一）按照城市容貌标准设置硬质围挡；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b173d151d448_45 : Rule :=
  ⟨"建设工程施工应当符合下列要求", .duty, ["按照城市容貌标准设置硬质围挡"]⟩
theorem rule_b173d151d448_45 (e : Evidence) :
    review check_b173d151d448_45 1 e = positive check_b173d151d448_45.mode ↔
    e.scope check_b173d151d448_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b173d151d448_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b173d151d448_45 1 e
set_option maxRecDepth 4096 in
example : tests check_b173d151d448_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b173d151d448_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
