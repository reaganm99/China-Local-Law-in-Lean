import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第十条（节选）　经营主体已经提供专项信用报告的，有关单位不得再要求其重复提供相关证明。
适用语境与禁止行为
-/
def check_e0e297951f33_10 : Rule :=
  ⟨"经营主体已经提供专项信用报告的", "有关单位", "", "再要求其重复提供相关证明", .ban⟩
theorem rule_e0e297951f33_10 (e : Evidence) :
    review check_e0e297951f33_10 e = outcome check_e0e297951f33_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0e297951f33_10.context = .yes ∧ e.party check_e0e297951f33_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0e297951f33_10.action = .yes ∧ qualification check_e0e297951f33_10 e = .yes :=
  review_iff check_e0e297951f33_10 e
example : tests check_e0e297951f33_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第五条（节选）　根据行政管理改革需要，市人民政府可以调整市、区出租汽车管理职责并向社会公布。
适用语境与选择办理
-/
def check_339beb2e424b_5 : Rule :=
  ⟨"根据行政管理改革需要", "市人民政府", "", "调整市、区出租汽车管理职责并向社会公布", .choice⟩
theorem rule_339beb2e424b_5 (e : Evidence) :
    review check_339beb2e424b_5 e = outcome check_339beb2e424b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_339beb2e424b_5.context = .yes ∧ e.party check_339beb2e424b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_339beb2e424b_5.action = .yes ∧ qualification check_339beb2e424b_5 e = .yes :=
  review_iff check_339beb2e424b_5 e
example : tests check_339beb2e424b_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第四十七条（节选）　出租汽车驾驶员因违法被吊销从业资格证的，五年内不得申请从事出租汽车客运服务。
适用语境与禁止行为
-/
def check_339beb2e424b_47 : Rule :=
  ⟨"出租汽车驾驶员因违法被吊销从业资格证的", "五年内", "", "申请从事出租汽车客运服务", .ban⟩
theorem rule_339beb2e424b_47 (e : Evidence) :
    review check_339beb2e424b_47 e = outcome check_339beb2e424b_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_339beb2e424b_47.context = .yes ∧ e.party check_339beb2e424b_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_339beb2e424b_47.action = .yes ∧ qualification check_339beb2e424b_47 e = .yes :=
  review_iff check_339beb2e424b_47 e
example : tests check_339beb2e424b_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第十六条（节选）　工业遗产发生权属变更等情形的，变更后的工业遗产所有权人应当将变更等情况书面报告工业和信息化主管部门。
适用语境与履行义务
-/
def check_ea45c1d5c9d0_16 : Rule :=
  ⟨"工业遗产发生权属变更等情形的", "变更后的工业遗产所有权人", "", "将变更等情况书面报告工业和信息化主管部门", .duty⟩
theorem rule_ea45c1d5c9d0_16 (e : Evidence) :
    review check_ea45c1d5c9d0_16 e = outcome check_ea45c1d5c9d0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea45c1d5c9d0_16.context = .yes ∧ e.party check_ea45c1d5c9d0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea45c1d5c9d0_16.action = .yes ∧ qualification check_ea45c1d5c9d0_16 e = .yes :=
  review_iff check_ea45c1d5c9d0_16 e
example : tests check_ea45c1d5c9d0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第二十八条（节选）　对表现突出的献血者和捐献者，市、县级人民政府应当依法给予褒奖。
限定方式与履行义务
-/
def check_0630051f09c8_28 : Rule :=
  ⟨"对表现突出的献血者和捐献者", "市、县级人民政府", "依法", "给予褒奖", .duty⟩
theorem rule_0630051f09c8_28 (e : Evidence) :
    review check_0630051f09c8_28 e = outcome check_0630051f09c8_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0630051f09c8_28.context = .yes ∧ e.party check_0630051f09c8_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0630051f09c8_28.action = .yes ∧ qualification check_0630051f09c8_28 e = .yes :=
  review_iff check_0630051f09c8_28 e
example : tests check_0630051f09c8_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第三十二条（节选）　海事管理机构应当加强船舶进出港口、靠离泊、在港停泊作业的监督管理。
适用语境与履行义务
-/
def check_931d96bd138a_32 : Rule :=
  ⟨"海事管理机构", "海事管理机构", "", "加强船舶进出港口、靠离泊、在港停泊作业的监督管理", .duty⟩
theorem rule_931d96bd138a_32 (e : Evidence) :
    review check_931d96bd138a_32 e = outcome check_931d96bd138a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_931d96bd138a_32.context = .yes ∧ e.party check_931d96bd138a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_931d96bd138a_32.action = .yes ∧ qualification check_931d96bd138a_32 e = .yes :=
  review_iff check_931d96bd138a_32 e
example : tests check_931d96bd138a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第三十五条（节选）　有关乡镇人民政府、街道办事处、村（居）民委员会、企事业单位等组织应当在县级以上人民政府及其有关部门的指导下，做好灾害防范和应对工作，组织公民开展自救互救，协助维护社会秩序。
适用语境与履行义务
-/
def check_bd806be771ec_35 : Rule :=
  ⟨"有关乡镇人民政府、街道办事处、村（居）民委员会、企事业单位等组织", "有关乡镇人民政府、街道办事处、村（居）民委员会、企事业单位等组织", "", "在县级以上人民政府及其有关部门的指导下，做好灾害防范和应对工作，组织公民开展自救互救，协助维护社会秩序", .duty⟩
theorem rule_bd806be771ec_35 (e : Evidence) :
    review check_bd806be771ec_35 e = outcome check_bd806be771ec_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd806be771ec_35.context = .yes ∧ e.party check_bd806be771ec_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd806be771ec_35.action = .yes ∧ qualification check_bd806be771ec_35 e = .yes :=
  review_iff check_bd806be771ec_35 e
example : tests check_bd806be771ec_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第二十七条（节选）　未成年人的父母或者其他监护人发现未成年人有严重不良行为的，应当及时制止，消除或者减轻违法后果，并采取措施严加管教。
适用语境与履行义务
-/
def check_81ba530044de_27 : Rule :=
  ⟨"未成年人的父母或者其他监护人发现未成年人有严重不良行为的", "未成年人的父母或者其他监护人发现未成年人有严重不良行为的", "", "及时制止，消除或者减轻违法后果，并采取措施严加管教", .duty⟩
theorem rule_81ba530044de_27 (e : Evidence) :
    review check_81ba530044de_27 e = outcome check_81ba530044de_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_81ba530044de_27.context = .yes ∧ e.party check_81ba530044de_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81ba530044de_27.action = .yes ∧ qualification check_81ba530044de_27 e = .yes :=
  review_iff check_81ba530044de_27 e
example : tests check_81ba530044de_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第三十五条（节选）　专门机构或者专门人员中，应当有女性工作人员。
适用语境与履行义务
-/
def check_81ba530044de_35 : Rule :=
  ⟨"专门机构或者专门人员中", "专门机构或者专门人员中", "", "有女性工作人员", .duty⟩
theorem rule_81ba530044de_35 (e : Evidence) :
    review check_81ba530044de_35 e = outcome check_81ba530044de_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_81ba530044de_35.context = .yes ∧ e.party check_81ba530044de_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81ba530044de_35.action = .yes ∧ qualification check_81ba530044de_35 e = .yes :=
  review_iff check_81ba530044de_35 e
example : tests check_81ba530044de_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第三十六条（节选）　社会调查和心理测评的报告可以作为办理案件和教育未成年人的参考。
适用语境与选择办理
-/
def check_81ba530044de_36 : Rule :=
  ⟨"社会调查和心理测评的报告", "社会调查和心理测评的报告", "", "作为办理案件和教育未成年人的参考", .choice⟩
theorem rule_81ba530044de_36 (e : Evidence) :
    review check_81ba530044de_36 e = outcome check_81ba530044de_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_81ba530044de_36.context = .yes ∧ e.party check_81ba530044de_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81ba530044de_36.action = .yes ∧ qualification check_81ba530044de_36 e = .yes :=
  review_iff check_81ba530044de_36 e
example : tests check_81ba530044de_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
