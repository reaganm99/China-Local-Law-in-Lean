import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第十条（节选）　市规划和自然资源主管部门会同林业、水行政、生态环境、城乡建设、城市绿化、农业农村等部门定期开展湿地资源调查评价工作，对本市湿地类型、分布、面积、生物多样性、保护和利用情况进行调查，建立湿地资源信息数据库，发布相关信息，实现数据共享。
分句明示机构与承办事项
-/
def check_c2bb5514f5c1_10 : Rule :=
  ⟨"市规划和自然资源主管部门", "会同林业、水行政、生态环境、城乡建设、城市绿化、农业农村等部门定期开展湿地资源调查评价工作，对本市湿地类型、分布、面积、生物多样性、保护和利用情况进行调查，建立湿地资源信息数据库，发布相关信息，实现数据共享", .responsible⟩
theorem rule_c2bb5514f5c1_10 (e : Evidence) :
    review check_c2bb5514f5c1_10 e = finding check_c2bb5514f5c1_10.role true ↔ e.sameCase = true ∧
    e.identity check_c2bb5514f5c1_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c2bb5514f5c1_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c2bb5514f5c1_10.office check_c2bb5514f5c1_10.remit = .yes :=
  seen_iff check_c2bb5514f5c1_10 e
example : tests check_c2bb5514f5c1_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第九条（节选）　市和区、县（市）人民政府根据国家声环境质量标准和国土空间规划以及用地现状划定本行政区域各类声环境质量标准的适用区域；
分句明示机构与承办事项
-/
def check_3c3f403e91cb_9 : Rule :=
  ⟨"市和区、县（市）人民政府", "根据国家声环境质量标准和国土空间规划以及用地现状划定本行政区域各类声环境质量标准的适用区域", .responsible⟩
theorem rule_3c3f403e91cb_9 (e : Evidence) :
    review check_3c3f403e91cb_9 e = finding check_3c3f403e91cb_9.role true ↔ e.sameCase = true ∧
    e.identity check_3c3f403e91cb_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c3f403e91cb_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c3f403e91cb_9.office check_3c3f403e91cb_9.remit = .yes :=
  seen_iff check_3c3f403e91cb_9 e
example : tests check_3c3f403e91cb_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第四条（节选）　工商行政管理部门负责犬类经营活动的管理。
分句明示机构与承办事项
-/
def check_f08faaa45063_4 : Rule :=
  ⟨"工商行政管理部门", "负责犬类经营活动的管理", .responsible⟩
theorem rule_f08faaa45063_4 (e : Evidence) :
    review check_f08faaa45063_4 e = finding check_f08faaa45063_4.role true ↔ e.sameCase = true ∧
    e.identity check_f08faaa45063_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f08faaa45063_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f08faaa45063_4.office check_f08faaa45063_4.remit = .yes :=
  seen_iff check_f08faaa45063_4 e
example : tests check_f08faaa45063_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
