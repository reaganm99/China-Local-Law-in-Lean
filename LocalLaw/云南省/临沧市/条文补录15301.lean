import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第十四条（节选）　市、县区人民政府应当依托南汀河流域特有资源，发展农业、林业和农产品加工业，建设南汀河生物产业经济带，合理开发具有地域、民族特色和市场潜力的旅游文化产业，保护和展示南汀河流域自然和人文风光。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48c4a5102875_14 : Rule :=
  ⟨"市、县区人民政府", "市、县区人民政府", "", "依托南汀河流域特有资源，发展农业、林业和农产品加工业，建设南汀河生物产业经济带，合理开发具有地域、民族特色和市场潜力的旅游文化产业，保护和展示南汀河流域自然和人文风光", .duty⟩
theorem rule_48c4a5102875_14 (e : Evidence) :
    review check_48c4a5102875_14 e = outcome check_48c4a5102875_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_48c4a5102875_14.context = .yes ∧ e.party check_48c4a5102875_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48c4a5102875_14.action = .yes ∧ qualification check_48c4a5102875_14 e = .yes :=
  review_iff check_48c4a5102875_14 e
example : tests check_48c4a5102875_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第二十七条（节选）　卫生健康主管部门应当组织专业机构对病媒生物预防控制的社会服务机构、政府购买的预防控制服务进行监管和效果评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4811a425e0f0_27 : Rule :=
  ⟨"卫生健康主管部门", "卫生健康主管部门", "", "组织专业机构对病媒生物预防控制的社会服务机构、政府购买的预防控制服务进行监管和效果评价", .duty⟩
theorem rule_4811a425e0f0_27 (e : Evidence) :
    review check_4811a425e0f0_27 e = outcome check_4811a425e0f0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4811a425e0f0_27.context = .yes ∧ e.party check_4811a425e0f0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4811a425e0f0_27.action = .yes ∧ qualification check_4811a425e0f0_27 e = .yes :=
  review_iff check_4811a425e0f0_27 e
example : tests check_4811a425e0f0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第二十八条（节选）　医疗卫生机构、学校等人员聚集场所，物流货运、建筑工地、管道井、公共厕所、废品收购站点、垃圾收集处理点、机械维修场所等易孳生病媒生物的重点场所，其经营者、管理者或者开办者应当设置并规范使用病媒生物预防控制设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4811a425e0f0_28 : Rule :=
  ⟨"医疗卫生机构、学校等人员聚集场所，物流货运、建筑工地、管道井、公共厕所、废品收购站点、垃圾收集处理点、机械维修场所等易孳生病媒生物的重点场所，其经营者、管理者或者开办者", "本分句依上下文确定的适用主体", "", "设置并规范使用病媒生物预防控制设施", .duty⟩
theorem rule_4811a425e0f0_28 (e : Evidence) :
    review check_4811a425e0f0_28 e = outcome check_4811a425e0f0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4811a425e0f0_28.context = .yes ∧ e.party check_4811a425e0f0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4811a425e0f0_28.action = .yes ∧ qualification check_4811a425e0f0_28 e = .yes :=
  review_iff check_4811a425e0f0_28 e
example : tests check_4811a425e0f0_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
