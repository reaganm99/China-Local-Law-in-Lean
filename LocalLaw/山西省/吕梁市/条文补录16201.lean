import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第十条（节选）　市、县（市、区）住房和城乡建设主管部门监督管理房屋建筑及其附属设施建造、建（构）筑物拆除工程、市政公用设施、绿化工程、建筑垃圾堆场、建筑土方和工程渣土堆场、资源综合利用处理场、已供应但暂时未开工的建设用地的裸露地面等扬尘污染防治工作。
分句明示机构与承办事项
-/
def check_c3575f281dbf_10 : Rule :=
  ⟨"市、县（市、区）住房和城乡建设主管部门", "监督管理房屋建筑及其附属设施建造、建（构）筑物拆除工程、市政公用设施、绿化工程、建筑垃圾堆场、建筑土方和工程渣土堆场、资源综合利用处理场、已供应但暂时未开工的建设用地的裸露地面等扬尘污染防治工作", .responsible⟩
theorem rule_c3575f281dbf_10 (e : Evidence) :
    review check_c3575f281dbf_10 e = finding check_c3575f281dbf_10.role true ↔ e.sameCase = true ∧
    e.identity check_c3575f281dbf_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c3575f281dbf_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c3575f281dbf_10.office check_c3575f281dbf_10.remit = .yes :=
  seen_iff check_c3575f281dbf_10 e
example : tests check_c3575f281dbf_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
