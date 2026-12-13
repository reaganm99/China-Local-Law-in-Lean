import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第二十八条（节选）　单位和个人发现禁养犬、无主犬，可以送交犬只留检场所或者报告公安机关处理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d12b3eb342e_28 : Rule :=
  ⟨"单位和个人发现禁养犬、无主犬，", "本分句依上下文确定的适用主体", "", "送交犬只留检场所或者报告公安机关处理", .choice⟩
theorem rule_3d12b3eb342e_28 (e : Evidence) :
    review check_3d12b3eb342e_28 e = outcome check_3d12b3eb342e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d12b3eb342e_28.context = .yes ∧ e.party check_3d12b3eb342e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d12b3eb342e_28.action = .yes ∧ qualification check_3d12b3eb342e_28 e = .yes :=
  review_iff check_3d12b3eb342e_28 e
example : tests check_3d12b3eb342e_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第十九条（节选）　厕所粪污、畜禽养殖废弃物可以一并处理，采取粪肥还田等方式，实现资源化利用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3804afb5945_19 : Rule :=
  ⟨"厕所粪污、畜禽养殖废弃物", "本分句依上下文确定的适用主体", "", "一并处理，采取粪肥还田等方式，实现资源化利用", .choice⟩
theorem rule_b3804afb5945_19 (e : Evidence) :
    review check_b3804afb5945_19 e = outcome check_b3804afb5945_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3804afb5945_19.context = .yes ∧ e.party check_b3804afb5945_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3804afb5945_19.action = .yes ∧ qualification check_b3804afb5945_19 e = .yes :=
  review_iff check_b3804afb5945_19 e
example : tests check_b3804afb5945_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第二十六条（节选）　发生突发事件时，居（村）民委员会应当按照人民政府的决定，进行宣传动员，组织居（村）民开展防治、救助活动，协助维护社会秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81363e7a7b78_26 : Rule :=
  ⟨"发生突发事件时", "居（村）民委员会", "", "按照人民政府的决定，进行宣传动员，组织居（村）民开展防治、救助活动，协助维护社会秩序", .duty⟩
theorem rule_81363e7a7b78_26 (e : Evidence) :
    review check_81363e7a7b78_26 e = outcome check_81363e7a7b78_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_81363e7a7b78_26.context = .yes ∧ e.party check_81363e7a7b78_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81363e7a7b78_26.action = .yes ∧ qualification check_81363e7a7b78_26 e = .yes :=
  review_iff check_81363e7a7b78_26 e
example : tests check_81363e7a7b78_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第十八条（节选）　市、县（区）人民政府应当建设符合危险废物贮存污染控制要求的有害垃圾暂存点，暂存收集到的有害垃圾，并使用专业运输车辆运至有相应资质的危险废物处置单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b2583f55ed4_18 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "建设符合危险废物贮存污染控制要求的有害垃圾暂存点，暂存收集到的有害垃圾，并使用专业运输车辆运至有相应资质的危险废物处置单位", .duty⟩
theorem rule_1b2583f55ed4_18 (e : Evidence) :
    review check_1b2583f55ed4_18 e = outcome check_1b2583f55ed4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b2583f55ed4_18.context = .yes ∧ e.party check_1b2583f55ed4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b2583f55ed4_18.action = .yes ∧ qualification check_1b2583f55ed4_18 e = .yes :=
  review_iff check_1b2583f55ed4_18 e
example : tests check_1b2583f55ed4_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第十九条（节选）　使用室外公共体育设施进行体育健身活动应当注意安全，以免造成自身伤害，或者给他人造成人身财产损害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb748823ec89_19 : Rule :=
  ⟨"使用室外公共体育设施进行体育健身活动", "使用室外公共体育设施进行体育健身活动", "", "注意安全，以免造成自身伤害，或者给他人造成人身财产损害", .duty⟩
theorem rule_bb748823ec89_19 (e : Evidence) :
    review check_bb748823ec89_19 e = outcome check_bb748823ec89_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb748823ec89_19.context = .yes ∧ e.party check_bb748823ec89_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb748823ec89_19.action = .yes ∧ qualification check_bb748823ec89_19 e = .yes :=
  review_iff check_bb748823ec89_19 e
example : tests check_bb748823ec89_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第十三条（节选）　市、县、区人民政府及其农业部门应当在保护区推进耕地向实施农业有机种植的组织和个人流转，支持发展规模化生态农业，引导农作物种植者施用非化学合成的肥料、农药和作物生长调节剂；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84ac870ae1df_13 : Rule :=
  ⟨"市、县、区人民政府及其农业部门", "市、县、区人民政府及其农业部门", "", "在保护区推进耕地向实施农业有机种植的组织和个人流转，支持发展规模化生态农业，引导农作物种植者施用非化学合成的肥料、农药和作物生长调节剂", .duty⟩
theorem rule_84ac870ae1df_13 (e : Evidence) :
    review check_84ac870ae1df_13 e = outcome check_84ac870ae1df_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_84ac870ae1df_13.context = .yes ∧ e.party check_84ac870ae1df_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84ac870ae1df_13.action = .yes ∧ qualification check_84ac870ae1df_13 e = .yes :=
  review_iff check_84ac870ae1df_13 e
example : tests check_84ac870ae1df_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
