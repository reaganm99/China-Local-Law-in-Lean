import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第二十五条（节选）　高压电线、长输天然气管道、输油管道或者市政道路等不得穿越或者跨越中小学校、幼儿园；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66a9bb86ca12_25 : Rule :=
  ⟨"高压电线、长输天然气管道、输油管道或者市政道路等", "本分句依上下文确定的适用主体", "", "穿越或者跨越中小学校、幼儿园", .ban⟩
theorem rule_66a9bb86ca12_25 (e : Evidence) :
    review check_66a9bb86ca12_25 e = outcome check_66a9bb86ca12_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_66a9bb86ca12_25.context = .yes ∧ e.party check_66a9bb86ca12_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66a9bb86ca12_25.action = .yes ∧ qualification check_66a9bb86ca12_25 e = .yes :=
  review_iff check_66a9bb86ca12_25 e
example : tests check_66a9bb86ca12_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第二十七条（节选）　监察机关、审判机关、检察机关、公安机关应当依法保障市场主体人身安全和财产安全，惩治侵害市场主体人身安全、财产安全的违法行为；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fb1d9cc573bc_27 : Rule :=
  ⟨"监察机关、审判机关、检察机关、公安机关", "监察机关、审判机关、检察机关、公安机关", "依法", "保障市场主体人身安全和财产安全，惩治侵害市场主体人身安全、财产安全的违法行为", .duty⟩
theorem rule_fb1d9cc573bc_27 (e : Evidence) :
    review check_fb1d9cc573bc_27 e = outcome check_fb1d9cc573bc_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb1d9cc573bc_27.context = .yes ∧ e.party check_fb1d9cc573bc_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb1d9cc573bc_27.action = .yes ∧ qualification check_fb1d9cc573bc_27 e = .yes :=
  review_iff check_fb1d9cc573bc_27 e
example : tests check_fb1d9cc573bc_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第三十四条（节选）　对有关单位和部门处理的同时，应当依据有关规定追究负有领导责任人员的责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fb1d9cc573bc_34 : Rule :=
  ⟨"对有关单位和部门处理的同时，", "本分句依上下文确定的适用主体", "", "依据有关规定追究负有领导责任人员的责任", .duty⟩
theorem rule_fb1d9cc573bc_34 (e : Evidence) :
    review check_fb1d9cc573bc_34 e = outcome check_fb1d9cc573bc_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb1d9cc573bc_34.context = .yes ∧ e.party check_fb1d9cc573bc_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb1d9cc573bc_34.action = .yes ∧ qualification check_fb1d9cc573bc_34 e = .yes :=
  review_iff check_fb1d9cc573bc_34 e
example : tests check_fb1d9cc573bc_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第二十条（节选）　高层居民住宅区应当按照规定建立微型消防站，建立消防档案，确定消防安全重点部位，实行每日防火巡查，建立巡查记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8c97fc4fc55_20 : Rule :=
  ⟨"高层居民住宅区", "本分句依上下文确定的适用主体", "", "按照规定建立微型消防站，建立消防档案，确定消防安全重点部位，实行每日防火巡查，建立巡查记录", .duty⟩
theorem rule_a8c97fc4fc55_20 (e : Evidence) :
    review check_a8c97fc4fc55_20 e = outcome check_a8c97fc4fc55_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8c97fc4fc55_20.context = .yes ∧ e.party check_a8c97fc4fc55_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8c97fc4fc55_20.action = .yes ∧ qualification check_a8c97fc4fc55_20 e = .yes :=
  review_iff check_a8c97fc4fc55_20 e
example : tests check_a8c97fc4fc55_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第十三条（节选）　现有的畜禽养殖、网箱（坑塘、围堰）养殖、围堰（坑塘）种植等活动应当由市区饮用水水源所在地县（区）人民政府责令停止。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da10778a139f_13 : Rule :=
  ⟨"现有的畜禽养殖、网箱（坑塘、围堰）养殖、围堰（坑塘）种植等活动", "现有的畜禽养殖、网箱（坑塘、围堰）养殖、围堰（坑塘）种植等活动", "", "由市区饮用水水源所在地县（区）人民政府责令停止", .duty⟩
theorem rule_da10778a139f_13 (e : Evidence) :
    review check_da10778a139f_13 e = outcome check_da10778a139f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_da10778a139f_13.context = .yes ∧ e.party check_da10778a139f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da10778a139f_13.action = .yes ∧ qualification check_da10778a139f_13 e = .yes :=
  review_iff check_da10778a139f_13 e
example : tests check_da10778a139f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第二十五条（节选）　公民在家庭中应当传承中华民族传统美德，尊老爱幼，和睦相处，自觉承担家庭责任，弘扬良好家风，建设文明家庭。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_441ce5c388cc_25 : Rule :=
  ⟨"公民在家庭中", "本分句依上下文确定的适用主体", "", "传承中华民族传统美德，尊老爱幼，和睦相处，自觉承担家庭责任，弘扬良好家风，建设文明家庭", .duty⟩
theorem rule_441ce5c388cc_25 (e : Evidence) :
    review check_441ce5c388cc_25 e = outcome check_441ce5c388cc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_441ce5c388cc_25.context = .yes ∧ e.party check_441ce5c388cc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_441ce5c388cc_25.action = .yes ∧ qualification check_441ce5c388cc_25 e = .yes :=
  review_iff check_441ce5c388cc_25 e
example : tests check_441ce5c388cc_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
