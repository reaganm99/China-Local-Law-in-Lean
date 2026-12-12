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

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第二十四条（节选）　任何单位和个人不得擅自改变永久保护绿地的范围和用途，不得擅自砍伐树木或者变更主要树种。
两项禁止
-/
def check_95a3f9332520_24 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变永久保护绿地的范围和用途", "擅自砍伐树木或者变更主要树种"⟩
theorem rule_95a3f9332520_24 (e) :
    evaluate check_95a3f9332520_24 e = .opposed ↔ Violated check_95a3f9332520_24 e :=
  conflict_iff _ _
example : tests check_95a3f9332520_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第四十四条（节选）　不能拆除的，建设单位应当在城市规划区内补足绿地。
分句条件义务
-/
def check_95a3f9332520_44 : Branch := ⟨.d, "不能拆除的", "建设单位", "在城市规划区内补足绿地", ""⟩
theorem rule_95a3f9332520_44 (e) :
    evaluate check_95a3f9332520_44 e = .opposed ↔ Violated check_95a3f9332520_44 e :=
  conflict_iff _ _
example : tests check_95a3f9332520_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第二十三条（节选）　暂不能入地的，应当采取套管、捆扎等措施进行规范。
分句条件义务
-/
def check_74345f4028a3_23 : Branch := ⟨.d, "暂不能入地的", "", "采取套管、捆扎等措施进行规范", ""⟩
theorem rule_74345f4028a3_23 (e) :
    evaluate check_74345f4028a3_23 e = .opposed ↔ Violated check_74345f4028a3_23 e :=
  conflict_iff _ _
example : tests check_74345f4028a3_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第三十四条（节选）　在公共场所或者公共交通工具内实施不文明行为的，管理、经营单位应当劝阻、制止；
分句条件义务
-/
def check_f7999c9f8478_34 : Branch := ⟨.d, "在公共场所或者公共交通工具内实施不文明行为的", "管理、经营单位", "劝阻、制止", ""⟩
theorem rule_f7999c9f8478_34 (e) :
    evaluate check_f7999c9f8478_34 e = .opposed ↔ Violated check_f7999c9f8478_34 e :=
  conflict_iff _ _
example : tests check_f7999c9f8478_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第二十一条（节选）　确需临时挖掘、拆除、改动、占用海绵城市设施的，应当经主管部门批准；
分句条件义务
-/
def check_5e4999fb96d6_21 : Branch := ⟨.d, "确需临时挖掘、拆除、改动、占用海绵城市设施的", "", "经主管部门批准", ""⟩
theorem rule_5e4999fb96d6_21 (e) :
    evaluate check_5e4999fb96d6_21 e = .opposed ↔ Violated check_5e4999fb96d6_21 e :=
  conflict_iff _ _
example : tests check_5e4999fb96d6_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第十八条（节选）　发生突发事件造成或者可能造成红色资源重大损失时，保护责任人应当立即采取抢救保护措施，并及时向所在地红色资源主管部门报告。
条件下的两项义务
-/
def check_f9e301db3516_18 : Branch := ⟨.dd, "发生突发事件造成或者可能造成红色资源重大损失时", "保护责任人", "立即采取抢救保护措施", "及时向所在地红色资源主管部门报告"⟩
theorem rule_f9e301db3516_18 (e) :
    evaluate check_f9e301db3516_18 e = .opposed ↔ Violated check_f9e301db3516_18 e :=
  conflict_iff _ _
example : tests check_f9e301db3516_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第二十三条（节选）　有关单位和个人应当协助、配合，不得拒绝、阻碍执法人员依法执法。
义务与禁止
-/
def check_35c5acb87b53_23 : Branch := ⟨.db, "", "有关单位和个人", "协助、配合", "拒绝、阻碍执法人员依法执法"⟩
theorem rule_35c5acb87b53_23 (e) :
    evaluate check_35c5acb87b53_23 e = .opposed ↔ Violated check_35c5acb87b53_23 e :=
  conflict_iff _ _
example : tests check_35c5acb87b53_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第十条（节选）　涉及国土空间规划强制性内容的，应当同步修改国土空间规划。
分句条件义务
-/
def check_23d23624f703_10 : Branch := ⟨.d, "涉及国土空间规划强制性内容的", "", "同步修改国土空间规划", ""⟩
theorem rule_23d23624f703_10 (e) :
    evaluate check_23d23624f703_10 e = .opposed ↔ Violated check_23d23624f703_10 e :=
  conflict_iff _ _
example : tests check_23d23624f703_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第十二条（节选）　未经依法批准，不得在保护范围内进行各类建设活动。
分句条件禁止
-/
def check_23d23624f703_12 : Branch := ⟨.b, "未经依法批准", "", "在保护范围内进行各类建设活动", ""⟩
theorem rule_23d23624f703_12 (e) :
    evaluate check_23d23624f703_12 e = .opposed ↔ Violated check_23d23624f703_12 e :=
  conflict_iff _ _
example : tests check_23d23624f703_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第四十五条（节选）　任何组织和个人不得损坏、挪用或者擅自拆除、停用消防设施、器材，不得占用、堵塞消防专用通道。
两项禁止
-/
def check_23d23624f703_45 : Branch := ⟨.bb, "", "任何组织和个人", "损坏、挪用或者擅自拆除、停用消防设施、器材", "占用、堵塞消防专用通道"⟩
theorem rule_23d23624f703_45 (e) :
    evaluate check_23d23624f703_45 e = .opposed ↔ Violated check_23d23624f703_45 e :=
  conflict_iff _ _
example : tests check_23d23624f703_45 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
