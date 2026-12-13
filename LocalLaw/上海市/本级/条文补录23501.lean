import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第二十四条（节选）　对有危害社会治安行为、涉嫌违法犯罪或者依法需要提供保护性措施的患者，院前急救人员应当在提供急救医疗服务时，及时通知当地公安机关或者有关专业机构，由公安机关或者有关专业机构依法采取相应措施。
同一事项的主体范围与履行义务
-/
def check_28c4a859cadc_24 : Rule :=
  ⟨"对有危害社会治安行为、涉嫌违法犯罪或者依法需要提供保护性措施的患者", "院前急救人员", "", "在提供急救医疗服务时，及时通知当地公安机关或者有关专业机构，由公安机关或者有关专业机构依法采取相应措施", .duty⟩
theorem rule_28c4a859cadc_24 (e : Evidence) :
    review check_28c4a859cadc_24 e = outcome check_28c4a859cadc_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c4a859cadc_24.context = .yes ∧ e.party check_28c4a859cadc_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c4a859cadc_24.action = .yes ∧ qualification check_28c4a859cadc_24 e = .yes :=
  review_iff check_28c4a859cadc_24 e
example : tests check_28c4a859cadc_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第二十一条（节选）　对不可移动文物实施保养维护、抢险加固、修缮、保护性设施建设、迁移等保护工程的，应当按照国家规定的原则和要求，根据文物保护单位的级别报相应的文物行政管理部门批准，由取得文物保护工程资质证书的单位承担。
同一事项的主体范围与履行义务
-/
def check_016c7267f7f9_21 : Rule :=
  ⟨"对不可移动文物实施保养维护、抢险加固、修缮、保护性设施建设、迁移等保护工程的", "依原条核实的行为主体或事项", "", "按照国家规定的原则和要求，根据文物保护单位的级别报相应的文物行政管理部门批准，由取得文物保护工程资质证书的单位承担", .duty⟩
theorem rule_016c7267f7f9_21 (e : Evidence) :
    review check_016c7267f7f9_21 e = outcome check_016c7267f7f9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_016c7267f7f9_21.context = .yes ∧ e.party check_016c7267f7f9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_016c7267f7f9_21.action = .yes ∧ qualification check_016c7267f7f9_21 e = .yes :=
  review_iff check_016c7267f7f9_21 e
example : tests check_016c7267f7f9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市新建住宅交付使用许可规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1
原文节选
第七条（节选）　新建住宅交付使用许可证是办理房屋所有权首次登记的凭证，由市房屋行政管理部门统一印制。
同一事项的主体范围与行使权利
-/
def check_9f837567d3ad_7 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "新建住宅交付使用许可证是办理房屋所", "", "首次登记的凭证，由市房屋行政管理部门统一印制", .right⟩
theorem rule_9f837567d3ad_7 (e : Evidence) :
    review check_9f837567d3ad_7 e = outcome check_9f837567d3ad_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f837567d3ad_7.context = .yes ∧ e.party check_9f837567d3ad_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f837567d3ad_7.action = .yes ∧ qualification check_9f837567d3ad_7 e = .yes :=
  review_iff check_9f837567d3ad_7 e
example : tests check_9f837567d3ad_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第十二条（节选）　民防重点防护目标单位或者其上级管理部门，必须采取有效防护措施，拟定本单位或者本部门的应急抢险抢修方案，报市有关主管部门批准后组织实施。
同一事项的主体范围与履行义务
-/
def check_aca421d320bd_12 : Rule :=
  ⟨"民防重点防护目标单位或者其上级管理部门", "依原条核实的行为主体或事项", "", "采取有效防护措施，拟定本单位或者本部门的应急抢险抢修方案，报市有关主管部门批准后组织实施", .duty⟩
theorem rule_aca421d320bd_12 (e : Evidence) :
    review check_aca421d320bd_12 e = outcome check_aca421d320bd_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_aca421d320bd_12.context = .yes ∧ e.party check_aca421d320bd_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aca421d320bd_12.action = .yes ∧ qualification check_aca421d320bd_12 e = .yes :=
  review_iff check_aca421d320bd_12 e
example : tests check_aca421d320bd_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第二十二条（节选）　纳入规划的公共消防设施建设用地，任何单位和个人不得侵占或者擅自改变使用性质。
同一事项的主体范围与禁止行为
-/
def check_7fa2c991aff9_22 : Rule :=
  ⟨"纳入规划的公共消防设施建设用地", "任何单位和个人", "", "侵占或者擅自改变使用性质", .ban⟩
theorem rule_7fa2c991aff9_22 (e : Evidence) :
    review check_7fa2c991aff9_22 e = outcome check_7fa2c991aff9_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fa2c991aff9_22.context = .yes ∧ e.party check_7fa2c991aff9_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fa2c991aff9_22.action = .yes ∧ qualification check_7fa2c991aff9_22 e = .yes :=
  review_iff check_7fa2c991aff9_22 e
example : tests check_7fa2c991aff9_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第二十三条（节选）　（四）不得影响道路交通安全；
同一事项的主体范围与禁止行为
-/
def check_0ff6f9b14ffd_23 : Rule :=
  ⟨"（四）", "依原条核实的行为主体或事项", "", "影响道路交通安全", .ban⟩
theorem rule_0ff6f9b14ffd_23 (e : Evidence) :
    review check_0ff6f9b14ffd_23 e = outcome check_0ff6f9b14ffd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff6f9b14ffd_23.context = .yes ∧ e.party check_0ff6f9b14ffd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff6f9b14ffd_23.action = .yes ∧ qualification check_0ff6f9b14ffd_23 e = .yes :=
  review_iff check_0ff6f9b14ffd_23 e
example : tests check_0ff6f9b14ffd_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第二十三条（节选）　已建场所、仓库不符合规定的安全防护距离的，应当予以整改，或者依法转产、停产、搬迁、关闭。
同一事项的主体范围与履行义务
-/
def check_3e5067337c17_23 : Rule :=
  ⟨"已建场所、仓库不符合规定的安全防护距离的", "依原条核实的行为主体或事项", "", "予以整改，或者依法转产、停产、搬迁、关闭", .duty⟩
theorem rule_3e5067337c17_23 (e : Evidence) :
    review check_3e5067337c17_23 e = outcome check_3e5067337c17_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e5067337c17_23.context = .yes ∧ e.party check_3e5067337c17_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e5067337c17_23.action = .yes ∧ qualification check_3e5067337c17_23 e = .yes :=
  review_iff check_3e5067337c17_23 e
example : tests check_3e5067337c17_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第三十八条（节选）　在汛期，执行防汛任务的防汛指挥和抢险救灾车辆、船舶，可以凭公安、海事、交通行政主管部门制作的，市防汛指挥机构统一核发的通行标志优先通行。
同一事项的主体范围与选择办理
-/
def check_80cb2a349fed_38 : Rule :=
  ⟨"在汛期，执行防汛任务的防汛指挥和抢险救灾车辆、船舶", "依原条核实的行为主体或事项", "", "凭公安、海事、交通行政主管部门制作的，市防汛指挥机构统一核发的通行标志优先通行", .choice⟩
theorem rule_80cb2a349fed_38 (e : Evidence) :
    review check_80cb2a349fed_38 e = outcome check_80cb2a349fed_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_80cb2a349fed_38.context = .yes ∧ e.party check_80cb2a349fed_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80cb2a349fed_38.action = .yes ∧ qualification check_80cb2a349fed_38 e = .yes :=
  review_iff check_80cb2a349fed_38 e
example : tests check_80cb2a349fed_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
