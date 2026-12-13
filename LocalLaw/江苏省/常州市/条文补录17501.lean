import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第十二条（节选）　业主大会、业主委员会应当履行下列消防安全责任：（一）组织制定的管理规约应当包括居民住宅区消防安全管理方面的内容；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_245a87d91a38_12 : Rule :=
  ⟨"业主大会、业主委员会应当履行下列消防安全责任", .duty, ["组织制定的管理规约应当包括居民住宅区消防安全管理方面的内容"]⟩
theorem rule_245a87d91a38_12 (e : Evidence) :
    review check_245a87d91a38_12 1 e = positive check_245a87d91a38_12.mode ↔
    e.scope check_245a87d91a38_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_245a87d91a38_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_245a87d91a38_12 1 e
set_option maxRecDepth 4096 in
example : tests check_245a87d91a38_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_245a87d91a38_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第二十五条（节选）　超高层住宅的消防安全统一管理人，除遵守本条例第十一条规定外，还应当履行下列特别消防安全责任：（一）每季度至少组织一次对避难层（间）和避难走道的检查，确保避难层（间）和避难走道不被占用、不堆放杂物、出入口不被锁闭；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_245a87d91a38_25 : Rule :=
  ⟨"超高层住宅的消防安全统一管理人，除遵守本条例第十一条规定外，还应当履行下列特别消防安全责任", .duty, ["每季度至少组织一次对避难层（间）和避难走道的检查，确保避难层（间）和避难走道不被占用、不堆放杂物、出入口不被锁闭"]⟩
theorem rule_245a87d91a38_25 (e : Evidence) :
    review check_245a87d91a38_25 1 e = positive check_245a87d91a38_25.mode ↔
    e.scope check_245a87d91a38_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_245a87d91a38_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_245a87d91a38_25 1 e
set_option maxRecDepth 4096 in
example : tests check_245a87d91a38_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_245a87d91a38_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第三十三条（节选）　任何单位和个人不得在居民住宅区内实施下列行为：（一）搭建建筑物、构筑物或者改变建筑物、构筑物用途，不符合消防安全要求；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_245a87d91a38_33 : Rule :=
  ⟨"任何单位和个人不得在居民住宅区内实施下列行为", .ban, ["搭建建筑物、构筑物或者改变建筑物、构筑物用途，不符合消防安全要求"]⟩
theorem rule_245a87d91a38_33 (e : Evidence) :
    review check_245a87d91a38_33 1 e = positive check_245a87d91a38_33.mode ↔
    e.scope check_245a87d91a38_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_245a87d91a38_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_245a87d91a38_33 1 e
set_option maxRecDepth 4096 in
example : tests check_245a87d91a38_33 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_245a87d91a38_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第六十二条（节选）　在道路上驾驶非机动车，违反本条例第三十二条规定，由公安机关交通管理部门按照下列规定处罚：（一）在夜间或者雾、霾、雨、雪等低能见度情况下，设有照明灯未开启照明灯的，处警告或者二十元罚款；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_924585373bff_62 : Rule :=
  ⟨"在道路上驾驶非机动车，违反本条例第三十二条规定，由公安机关交通管理部门按照下列规定处罚", .includeItem, ["在夜间或者雾、霾、雨、雪等低能见度情况下，设有照明灯未开启照明灯的，处警告或者二十元罚款"]⟩
theorem rule_924585373bff_62 (e : Evidence) :
    review check_924585373bff_62 1 e = positive check_924585373bff_62.mode ↔
    e.scope check_924585373bff_62.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_924585373bff_62 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_924585373bff_62 1 e
set_option maxRecDepth 4096 in
example : tests check_924585373bff_62 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_924585373bff_62 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
