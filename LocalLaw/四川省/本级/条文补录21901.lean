import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第十二条（节选）　归侨学生、归侨子女、华侨在国内的子女在四川升学、就业方面享受照顾：（一）报考负责侨务工作的机构主管的学校及华侨捐资兴办的学校的，应当优先录取；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_140b3322df49_12 : Rule :=
  ⟨"归侨学生、归侨子女、华侨在国内的子女在四川升学、就业方面享受照顾", .includeItem, ["报考负责侨务工作的机构主管的学校及华侨捐资兴办的学校的，应当优先录取"]⟩
theorem rule_140b3322df49_12 (e : Evidence) :
    review check_140b3322df49_12 1 e = positive check_140b3322df49_12.mode ↔
    e.scope check_140b3322df49_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_140b3322df49_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_140b3322df49_12 1 e
set_option maxRecDepth 4096 in
example : tests check_140b3322df49_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_140b3322df49_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第七条（节选）　县级以上地方人民政府应当合理规划和配置中医医疗机构，建立健全中医医疗服务体系：（一）县级以上行政区域应当设置相应规模的中医医疗机构；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_269e820c5cf3_7 : Rule :=
  ⟨"县级以上地方人民政府应当合理规划和配置中医医疗机构，建立健全中医医疗服务体系", .duty, ["县级以上行政区域应当设置相应规模的中医医疗机构"]⟩
theorem rule_269e820c5cf3_7 (e : Evidence) :
    review check_269e820c5cf3_7 1 e = positive check_269e820c5cf3_7.mode ↔
    e.scope check_269e820c5cf3_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_269e820c5cf3_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_269e820c5cf3_7 1 e
set_option maxRecDepth 4096 in
example : tests check_269e820c5cf3_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_269e820c5cf3_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
