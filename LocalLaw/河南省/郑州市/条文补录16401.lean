import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当注重家庭文化建设，知晓监护人法定权利和义务，学习家庭教育知识，掌握家庭教育理念和方法，提升科学实施家庭教育的能力。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b447e5185fd3_10 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "注重家庭文化建设，知晓监护人法定权利和义务，学习家庭教育知识，掌握家庭教育理念和方法，提升科学实施家庭教育的能力", .duty⟩
theorem rule_b447e5185fd3_10 (e : Evidence) :
    review check_b447e5185fd3_10 e = outcome check_b447e5185fd3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b447e5185fd3_10.context = .yes ∧ e.party check_b447e5185fd3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b447e5185fd3_10.action = .yes ∧ qualification check_b447e5185fd3_10 e = .yes :=
  review_iff check_b447e5185fd3_10 e
example : tests check_b447e5185fd3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第三十八条（节选）　在河道堤防安全保护区内，禁止挖坑取土、开荒种地、擅自堆放物料、违法施工和建筑等有碍河堤安全和功能的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dacd27a390c5_38 : Rule :=
  ⟨"在河道堤防安全保护区内，", "本分句依上下文确定的适用主体", "", "挖坑取土、开荒种地、擅自堆放物料、违法施工和建筑等有碍河堤安全和功能的行为", .ban⟩
theorem rule_dacd27a390c5_38 (e : Evidence) :
    review check_dacd27a390c5_38 e = outcome check_dacd27a390c5_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_dacd27a390c5_38.context = .yes ∧ e.party check_dacd27a390c5_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dacd27a390c5_38.action = .yes ∧ qualification check_dacd27a390c5_38 e = .yes :=
  review_iff check_dacd27a390c5_38 e
example : tests check_dacd27a390c5_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第二十一条（节选）　场所内的住宿部分应当设置在靠近门窗、便于逃生的位置，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7c90de807578_21 : Rule :=
  ⟨"场所内的住宿部分", "本分句依上下文确定的适用主体", "", "设置在靠近门窗、便于逃生的位置", .duty⟩
theorem rule_7c90de807578_21 (e : Evidence) :
    review check_7c90de807578_21 e = outcome check_7c90de807578_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c90de807578_21.context = .yes ∧ e.party check_7c90de807578_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c90de807578_21.action = .yes ∧ qualification check_7c90de807578_21 e = .yes :=
  review_iff check_7c90de807578_21 e
example : tests check_7c90de807578_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第十七条（节选）　具有自然湿地特征，但面积较小不适宜建立湿地自然保护区或者湿地公园的湿地，县（市、区）人民政府可以采取设立湿地保护小区和湿地多用途管理区的方式，保持湿地的自然特性和生态特征。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2f7b9219ebfa_17 : Rule :=
  ⟨"具有自然湿地特征，但面积较小不适宜建立湿地自然保护区或者湿地公园的湿地", "县（市、区）人民政府", "", "采取设立湿地保护小区和湿地多用途管理区的方式，保持湿地的自然特性和生态特征", .choice⟩
theorem rule_2f7b9219ebfa_17 (e : Evidence) :
    review check_2f7b9219ebfa_17 e = outcome check_2f7b9219ebfa_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f7b9219ebfa_17.context = .yes ∧ e.party check_2f7b9219ebfa_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f7b9219ebfa_17.action = .yes ∧ qualification check_2f7b9219ebfa_17 e = .yes :=
  review_iff check_2f7b9219ebfa_17 e
example : tests check_2f7b9219ebfa_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第三十四条（节选）　矿产品经营者、矿产品加工企业应遵守法律、法规规定，禁止收购无证采矿者的矿产品，并接受矿产资源主管部门的监督检查。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6360480652f7_34 : Rule :=
  ⟨"矿产品经营者、矿产品加工企业应遵守法律、法规规定，", "本分句依上下文确定的适用主体", "", "收购无证采矿者的矿产品，并接受矿产资源主管部门的监督检查", .ban⟩
theorem rule_6360480652f7_34 (e : Evidence) :
    review check_6360480652f7_34 e = outcome check_6360480652f7_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_6360480652f7_34.context = .yes ∧ e.party check_6360480652f7_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6360480652f7_34.action = .yes ∧ qualification check_6360480652f7_34 e = .yes :=
  review_iff check_6360480652f7_34 e
example : tests check_6360480652f7_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第四十五条（节选）　本条例规定的行政处罚权，市、县（市、区）水行政主管部门可以委托节约用水管理机构行使。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_93431f97273a_45 : Rule :=
  ⟨"本条例规定的行政处罚权", "市、县（市、区）水行政主管部门", "", "委托节约用水管理机构行使", .choice⟩
theorem rule_93431f97273a_45 (e : Evidence) :
    review check_93431f97273a_45 e = outcome check_93431f97273a_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_93431f97273a_45.context = .yes ∧ e.party check_93431f97273a_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93431f97273a_45.action = .yes ∧ qualification check_93431f97273a_45 e = .yes :=
  review_iff check_93431f97273a_45 e
example : tests check_93431f97273a_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第十二条（节选）　因特殊情况确需进行作业的，应当依法履行报批手续。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bfe2488d6c84_12 : Rule :=
  ⟨"因特殊情况确需进行作业的，", "本分句依上下文确定的适用主体", "", "依法履行报批手续", .duty⟩
theorem rule_bfe2488d6c84_12 (e : Evidence) :
    review check_bfe2488d6c84_12 e = outcome check_bfe2488d6c84_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfe2488d6c84_12.context = .yes ∧ e.party check_bfe2488d6c84_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfe2488d6c84_12.action = .yes ∧ qualification check_bfe2488d6c84_12 e = .yes :=
  review_iff check_bfe2488d6c84_12 e
example : tests check_bfe2488d6c84_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
