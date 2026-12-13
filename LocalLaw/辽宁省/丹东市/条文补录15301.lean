import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第三十八条（节选）　在编制卫生规划、养老服务设施专项规划时，应当统筹考虑医疗卫生设施和养老服务设施的布局，将两者同址或者邻近设置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76b65bc62918_38 : Rule :=
  ⟨"在编制卫生规划、养老服务设施专项规划时，", "本分句依上下文确定的适用主体", "", "统筹考虑医疗卫生设施和养老服务设施的布局，将两者同址或者邻近设置", .duty⟩
theorem rule_76b65bc62918_38 (e : Evidence) :
    review check_76b65bc62918_38 e = outcome check_76b65bc62918_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_76b65bc62918_38.context = .yes ∧ e.party check_76b65bc62918_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76b65bc62918_38.action = .yes ∧ qualification check_76b65bc62918_38 e = .yes :=
  review_iff check_76b65bc62918_38 e
example : tests check_76b65bc62918_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第四十三条（节选）　中心城区规划建设应当注重提升综合服务能力，完善交通、教育、医疗、养老、文化、体育、无障碍保障等公共服务设施，改善人居环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afed4ad3c930_43 : Rule :=
  ⟨"中心城区规划建设", "中心城区规划建设", "", "注重提升综合服务能力，完善交通、教育、医疗、养老、文化、体育、无障碍保障等公共服务设施，改善人居环境", .duty⟩
theorem rule_afed4ad3c930_43 (e : Evidence) :
    review check_afed4ad3c930_43 e = outcome check_afed4ad3c930_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_afed4ad3c930_43.context = .yes ∧ e.party check_afed4ad3c930_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afed4ad3c930_43.action = .yes ∧ qualification check_afed4ad3c930_43 e = .yes :=
  review_iff check_afed4ad3c930_43 e
example : tests check_afed4ad3c930_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第五十四条（节选）　城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地县级以上地方人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afed4ad3c930_54 : Rule :=
  ⟨"城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的", "建设工程所在地县级以上地方人民政府", "", "责成有关部门采取查封施工现场、强制拆除等措施", .choice⟩
theorem rule_afed4ad3c930_54 (e : Evidence) :
    review check_afed4ad3c930_54 e = outcome check_afed4ad3c930_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_afed4ad3c930_54.context = .yes ∧ e.party check_afed4ad3c930_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afed4ad3c930_54.action = .yes ∧ qualification check_afed4ad3c930_54 e = .yes :=
  review_iff check_afed4ad3c930_54 e
example : tests check_afed4ad3c930_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第十七条（节选）　造成供热设施损坏的，应当及时通知供热单位修复，并承担修复费用，赔偿相应损失。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_428261599381_17 : Rule :=
  ⟨"造成供热设施损坏的，", "本分句依上下文确定的适用主体", "及时", "通知供热单位修复，并承担修复费用，赔偿相应损失", .duty⟩
theorem rule_428261599381_17 (e : Evidence) :
    review check_428261599381_17 e = outcome check_428261599381_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_428261599381_17.context = .yes ∧ e.party check_428261599381_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_428261599381_17.action = .yes ∧ qualification check_428261599381_17 e = .yes :=
  review_iff check_428261599381_17 e
example : tests check_428261599381_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第二十三条（节选）　从事水域和滩涂养殖生产应当保护水域生态环境和天然渔业资源，按照规划和控制指标，确定养殖规模和措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_094012389146_23 : Rule :=
  ⟨"从事水域和滩涂养殖生产", "本分句依上下文确定的适用主体", "", "保护水域生态环境和天然渔业资源，按照规划和控制指标，确定养殖规模和措施", .duty⟩
theorem rule_094012389146_23 (e : Evidence) :
    review check_094012389146_23 e = outcome check_094012389146_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_094012389146_23.context = .yes ∧ e.party check_094012389146_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_094012389146_23.action = .yes ∧ qualification check_094012389146_23 e = .yes :=
  review_iff check_094012389146_23 e
example : tests check_094012389146_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第二十二条（节选）　丹东草莓种植记录应当至少保存二年。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7136f5f1f43_22 : Rule :=
  ⟨"丹东草莓种植记录", "丹东草莓种植记录", "", "至少保存二年", .duty⟩
theorem rule_b7136f5f1f43_22 (e : Evidence) :
    review check_b7136f5f1f43_22 e = outcome check_b7136f5f1f43_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7136f5f1f43_22.context = .yes ∧ e.party check_b7136f5f1f43_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7136f5f1f43_22.action = .yes ∧ qualification check_b7136f5f1f43_22 e = .yes :=
  review_iff check_b7136f5f1f43_22 e
example : tests check_b7136f5f1f43_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
