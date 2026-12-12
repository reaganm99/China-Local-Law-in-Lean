import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第二十条（节选）　各级人民政府和有关部门、单位、开发区管理机构应当全面兑现政策、履行合同或者协议，不得以行政区划调整、政府换届、机构或者职能调整、相关责任人更替等为由拒绝履行、不完全履行或者迟延履行。
义务与禁止
-/
def check_be9b4bb2d1ff_20 : Branch := ⟨.db, "", "各级人民政府和有关部门、单位、开发区管理机构", "全面兑现政策、履行合同或者协议", "以行政区划调整、政府换届、机构或者职能调整、相关责任人更替等为由拒绝履行、不完全履行或者迟延履行"⟩
theorem rule_be9b4bb2d1ff_20 (e) :
    evaluate check_be9b4bb2d1ff_20 e = .opposed ↔ Violated check_be9b4bb2d1ff_20 e :=
  conflict_iff _ _
example : tests check_be9b4bb2d1ff_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第十条（节选）　有破损、脱落、锈蚀、变色、污浊的，维护管理责任人应当及时修复、清洗、粉刷；
分句条件义务
-/
def check_7e4537d1923e_10 : Branch := ⟨.d, "有破损、脱落、锈蚀、变色、污浊的", "维护管理责任人", "及时修复、清洗、粉刷", ""⟩
theorem rule_7e4537d1923e_10 (e) :
    evaluate check_7e4537d1923e_10 e = .opposed ↔ Violated check_7e4537d1923e_10 e :=
  conflict_iff _ _
example : tests check_7e4537d1923e_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第十五条（节选）　出现空置、缺失的，应当及时补植。
分句条件义务
-/
def check_7e4537d1923e_15 : Branch := ⟨.d, "出现空置、缺失的", "", "及时补植", ""⟩
theorem rule_7e4537d1923e_15 (e) :
    evaluate check_7e4537d1923e_15 e = .opposed ↔ Violated check_7e4537d1923e_15 e :=
  conflict_iff _ _
example : tests check_7e4537d1923e_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第十二条（节选）　需要限时停车的，应当在显著位置明示允许停车时段。
分句条件义务
-/
def check_51a6279df315_12 : Branch := ⟨.d, "需要限时停车的", "", "在显著位置明示允许停车时段", ""⟩
theorem rule_51a6279df315_12 (e) :
    evaluate check_51a6279df315_12 e = .opposed ↔ Violated check_51a6279df315_12 e :=
  conflict_iff _ _
example : tests check_51a6279df315_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第十条（节选）　符合文物、历史建筑、非物质文化遗产条件的，应当会同文物、住房城乡建设、文化旅游等部门按照规定程序积极申请或者推荐。
分句条件义务
-/
def check_4ce0517cf3b1_10 : Branch := ⟨.d, "符合文物、历史建筑、非物质文化遗产条件的", "", "会同文物、住房城乡建设、文化旅游等部门按照规定程序积极申请或者推荐", ""⟩
theorem rule_4ce0517cf3b1_10 (e) :
    evaluate check_4ce0517cf3b1_10 e = .opposed ↔ Violated check_4ce0517cf3b1_10 e :=
  conflict_iff _ _
example : tests check_4ce0517cf3b1_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文节选
第十一条（节选）　开展广场舞、健步走、露天展演等群众性文体活动时，不得妨碍车辆和行人通行；
分句条件禁止
-/
def check_a14bdb803209_11 : Branch := ⟨.b, "开展广场舞、健步走、露天展演等群众性文体活动时", "", "妨碍车辆和行人通行", ""⟩
theorem rule_a14bdb803209_11 (e) :
    evaluate check_a14bdb803209_11 e = .opposed ↔ Violated check_a14bdb803209_11 e :=
  conflict_iff _ _
example : tests check_a14bdb803209_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文节选
第十二条（节选）　驾驶人应当有序规范停放车辆，不得影响正常交通秩序。
义务与禁止
-/
def check_a14bdb803209_12 : Branch := ⟨.db, "", "驾驶人", "有序规范停放车辆", "影响正常交通秩序"⟩
theorem rule_a14bdb803209_12 (e) :
    evaluate check_a14bdb803209_12 e = .opposed ↔ Violated check_a14bdb803209_12 e :=
  conflict_iff _ _
example : tests check_a14bdb803209_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第十七条（节选）　考古发掘单位对查海文化遗址开展考古调查、勘探、发掘活动前，应当依法履行报批手续，并报市文物行政主管部门备案。
条件下的两项义务
-/
def check_f1358fea9ff0_17 : Branch := ⟨.dd, "考古发掘单位对查海文化遗址开展考古调查、勘探、发掘活动前", "", "依法履行报批手续", "报市文物行政主管部门备案"⟩
theorem rule_f1358fea9ff0_17 (e) :
    evaluate check_f1358fea9ff0_17 e = .opposed ↔ Violated check_f1358fea9ff0_17 e :=
  conflict_iff _ _
example : tests check_f1358fea9ff0_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第十五条（节选）　考古发掘单位对辽代城址、塔、墓葬开展考古调查、勘探、发掘前，应当依法履行审批手续，并告知市文物行政部门；
条件下的两项义务
-/
def check_4552e5af0e39_15 : Branch := ⟨.dd, "考古发掘单位对辽代城址、塔、墓葬开展考古调查、勘探、发掘前", "", "依法履行审批手续", "告知市文物行政部门"⟩
theorem rule_4552e5af0e39_15 (e) :
    evaluate check_4552e5af0e39_15 e = .opposed ↔ Violated check_4552e5af0e39_15 e :=
  conflict_iff _ _
example : tests check_4552e5af0e39_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第十七条（节选）　已造成沙化、盐碱化、石漠化的，应当限期治理。
分句条件义务
-/
def check_b8d03d69c54a_17 : Branch := ⟨.d, "已造成沙化、盐碱化、石漠化的", "", "限期治理", ""⟩
theorem rule_b8d03d69c54a_17 (e) :
    evaluate check_b8d03d69c54a_17 e = .opposed ↔ Violated check_b8d03d69c54a_17 e :=
  conflict_iff _ _
example : tests check_b8d03d69c54a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
