import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第二十五条（节选）　报名但未被确定参加听证会的公民、法人和其他组织，可以通过书信、电话、传真、电子邮件等方式向听证机构反映其意见。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_159bd244cdb1_25 : Rule :=
  ⟨"报名但未被确定参加听证会的公民、法人和其他组织，", "本分句依上下文确定的适用主体", "", "通过书信、电话、传真、电子邮件等方式向听证机构反映其意见", .choice⟩
theorem rule_159bd244cdb1_25 (e : Evidence) :
    review check_159bd244cdb1_25 e = outcome check_159bd244cdb1_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_159bd244cdb1_25.context = .yes ∧ e.party check_159bd244cdb1_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_159bd244cdb1_25.action = .yes ∧ qualification check_159bd244cdb1_25 e = .yes :=
  review_iff check_159bd244cdb1_25 e
example : tests check_159bd244cdb1_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第三十六条（节选）　禁止占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只养殖、销售、诊疗、美容、训练、展览、表演等经营活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ec363f4c69fb_36 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只养殖、销售、诊疗、美容、训练、展览、表演等经营活动", .ban⟩
theorem rule_ec363f4c69fb_36 (e : Evidence) :
    review check_ec363f4c69fb_36 e = outcome check_ec363f4c69fb_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec363f4c69fb_36.context = .yes ∧ e.party check_ec363f4c69fb_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec363f4c69fb_36.action = .yes ∧ qualification check_ec363f4c69fb_36 e = .yes :=
  review_iff check_ec363f4c69fb_36 e
example : tests check_ec363f4c69fb_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第五条（节选）　市、区、县（市）人民政府应当严格水资源管理，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_93c037c72ffe_5 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区、县（市）人民政府", "", "严格水资源管理", .duty⟩
theorem rule_93c037c72ffe_5 (e : Evidence) :
    review check_93c037c72ffe_5 e = outcome check_93c037c72ffe_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_93c037c72ffe_5.context = .yes ∧ e.party check_93c037c72ffe_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93c037c72ffe_5.action = .yes ∧ qualification check_93c037c72ffe_5 e = .yes :=
  review_iff check_93c037c72ffe_5 e
example : tests check_93c037c72ffe_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第五十一条（节选）　学龄前儿童以及不能辨认或者不能控制自己行为的精神疾病患者、智力障碍者应当在其监护人、监护人委托的人或者对其负有管理、保护职责的人的陪护下乘车。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_22e2bec29548_51 : Rule :=
  ⟨"学龄前儿童以及不能辨认或者不能控制自己行为的精神疾病患者、智力障碍者", "本分句依上下文确定的适用主体", "", "在其监护人、监护人委托的人或者对其负有管理、保护职责的人的陪护下乘车", .duty⟩
theorem rule_22e2bec29548_51 (e : Evidence) :
    review check_22e2bec29548_51 e = outcome check_22e2bec29548_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_22e2bec29548_51.context = .yes ∧ e.party check_22e2bec29548_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22e2bec29548_51.action = .yes ∧ qualification check_22e2bec29548_51 e = .yes :=
  review_iff check_22e2bec29548_51 e
example : tests check_22e2bec29548_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第六十二条（节选）　涉及行政许可的，有关行政主管部门应当与轨道交通运营单位健全信息共享和工作协同机制。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_22e2bec29548_62 : Rule :=
  ⟨"涉及行政许可的", "有关行政主管部门", "", "与轨道交通运营单位健全信息共享和工作协同机制", .duty⟩
theorem rule_22e2bec29548_62 (e : Evidence) :
    review check_22e2bec29548_62 e = outcome check_22e2bec29548_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_22e2bec29548_62.context = .yes ∧ e.party check_22e2bec29548_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22e2bec29548_62.action = .yes ∧ qualification check_22e2bec29548_62 e = .yes :=
  review_iff check_22e2bec29548_62 e
example : tests check_22e2bec29548_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第二十三条（节选）　医院应当接收120救护车送至的伤病员，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_83b81b3316f7_23 : Rule :=
  ⟨"医院", "本分句依上下文确定的适用主体", "", "接收120救护车送至的伤病员", .duty⟩
theorem rule_83b81b3316f7_23 (e : Evidence) :
    review check_83b81b3316f7_23 e = outcome check_83b81b3316f7_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_83b81b3316f7_23.context = .yes ∧ e.party check_83b81b3316f7_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83b81b3316f7_23.action = .yes ∧ qualification check_83b81b3316f7_23 e = .yes :=
  review_iff check_83b81b3316f7_23 e
example : tests check_83b81b3316f7_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
