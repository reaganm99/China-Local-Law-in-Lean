import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第二十三条（节选）　高压电线、长输天然气管道、输油管道等不得穿越或者跨越中小学校、幼儿园。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27540e950a77_23 : Rule :=
  ⟨"高压电线、长输天然气管道、输油管道等", "本分句依上下文确定的适用主体", "", "穿越或者跨越中小学校、幼儿园", .ban⟩
theorem rule_27540e950a77_23 (e : Evidence) :
    review check_27540e950a77_23 e = outcome check_27540e950a77_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_27540e950a77_23.context = .yes ∧ e.party check_27540e950a77_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27540e950a77_23.action = .yes ∧ qualification check_27540e950a77_23 e = .yes :=
  review_iff check_27540e950a77_23 e
example : tests check_27540e950a77_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第十六条（节选）　评标评审专家名单在中标结果确认前应当保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93f837e9c1b0_16 : Rule :=
  ⟨"评标评审专家名单在中标结果确认前", "本分句依上下文确定的适用主体", "", "保密", .duty⟩
theorem rule_93f837e9c1b0_16 (e : Evidence) :
    review check_93f837e9c1b0_16 e = outcome check_93f837e9c1b0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_93f837e9c1b0_16.context = .yes ∧ e.party check_93f837e9c1b0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93f837e9c1b0_16.action = .yes ∧ qualification check_93f837e9c1b0_16 e = .yes :=
  review_iff check_93f837e9c1b0_16 e
example : tests check_93f837e9c1b0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第十一条（节选）　符合历史建筑确定条件的建筑物、构筑物所有权人可以向市、县、区人民政府住房城乡建设主管部门申报历史建筑；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_453af2a7422d_11 : Rule :=
  ⟨"符合历史建筑确定条件的建筑物、构筑物所有权人", "符合历史建筑确定条件的建筑物、构筑物所有权人", "", "向市、县、区人民政府住房城乡建设主管部门申报历史建筑", .choice⟩
theorem rule_453af2a7422d_11 (e : Evidence) :
    review check_453af2a7422d_11 e = outcome check_453af2a7422d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_453af2a7422d_11.context = .yes ∧ e.party check_453af2a7422d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_453af2a7422d_11.action = .yes ∧ qualification check_453af2a7422d_11 e = .yes :=
  review_iff check_453af2a7422d_11 e
example : tests check_453af2a7422d_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第二十六条（节选）　确因保护需要，无法按照标准、规范设置的，应当由市、县、区消防救援机构会同相关部门制定相应的防火安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_453af2a7422d_26 : Rule :=
  ⟨"确因保护需要，无法按照标准、规范设置的，", "本分句依上下文确定的适用主体", "", "由市、县、区消防救援机构会同相关部门制定相应的防火安全措施", .duty⟩
theorem rule_453af2a7422d_26 (e : Evidence) :
    review check_453af2a7422d_26 e = outcome check_453af2a7422d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_453af2a7422d_26.context = .yes ∧ e.party check_453af2a7422d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_453af2a7422d_26.action = .yes ∧ qualification check_453af2a7422d_26 e = .yes :=
  review_iff check_453af2a7422d_26 e
example : tests check_453af2a7422d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第三十七条（节选）　市、县（区）人民政府及其农业、林业等部门应当制定农药、化肥减量计划和措施，积极推广缓控释肥等技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，降低大气污染物排放量，防止农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a5cc839d0b2_37 : Rule :=
  ⟨"市、县（区）人民政府及其农业、林业等部门", "市、县（区）人民政府及其农业、林业等部门", "", "制定农药、化肥减量计划和措施，积极推广缓控释肥等技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，降低大气污染物排放量，防止农业面源污染", .duty⟩
theorem rule_2a5cc839d0b2_37 (e : Evidence) :
    review check_2a5cc839d0b2_37 e = outcome check_2a5cc839d0b2_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a5cc839d0b2_37.context = .yes ∧ e.party check_2a5cc839d0b2_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a5cc839d0b2_37.action = .yes ∧ qualification check_2a5cc839d0b2_37 e = .yes :=
  review_iff check_2a5cc839d0b2_37 e
example : tests check_2a5cc839d0b2_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
