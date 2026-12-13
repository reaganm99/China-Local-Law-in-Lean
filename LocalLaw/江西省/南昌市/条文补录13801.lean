import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第二十三条（节选）　夫妻双方及房屋产权共有人提取总额不得超过实际发生的住房支出。
适用语境与禁止行为
-/
def check_f9e05c0efb2a_23 : Rule :=
  ⟨"夫妻双方及房屋产权共有人提取总额", "夫妻双方及房屋产权共有人提取总额", "", "超过实际发生的住房支出", .ban⟩
theorem rule_f9e05c0efb2a_23 (e : Evidence) :
    review check_f9e05c0efb2a_23 e = outcome check_f9e05c0efb2a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9e05c0efb2a_23.context = .yes ∧ e.party check_f9e05c0efb2a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9e05c0efb2a_23.action = .yes ∧ qualification check_f9e05c0efb2a_23 e = .yes :=
  review_iff check_f9e05c0efb2a_23 e
example : tests check_f9e05c0efb2a_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第四十四条（节选）　管委会依据本条例第二十二条第六项、第七项，第二十六条第二项、第四项，第二十七条第三项的规定，制定有关具体规定时，应当事先征求公民意见，向社会公布后执行。
适用语境与履行义务
-/
def check_f9e05c0efb2a_44 : Rule :=
  ⟨"管委会依据本条例第二十二条第六项、第七项，第二十六条第二项、第四项，第二十七条第三项的规定，制定有关具体规定时", "管委会依据本条例第二十二条第六项、第七项，第二十六条第二项、第四项，第二十七条第三项的规定，制定有关具体规定时", "", "事先征求公民意见，向社会公布后执行", .duty⟩
theorem rule_f9e05c0efb2a_44 (e : Evidence) :
    review check_f9e05c0efb2a_44 e = outcome check_f9e05c0efb2a_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9e05c0efb2a_44.context = .yes ∧ e.party check_f9e05c0efb2a_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9e05c0efb2a_44.action = .yes ∧ qualification check_f9e05c0efb2a_44 e = .yes :=
  review_iff check_f9e05c0efb2a_44 e
example : tests check_f9e05c0efb2a_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3
原文节选
第二十一条（节选）　向城建档案馆移交、捐赠、寄存档案的单位和个人，对其档案享有优先利用权，并可对其档案中不宜向社会开放的部分提出限制利用的意见，城建档案馆应当维护他们的合法权益。
适用语境与履行义务
-/
def check_0749bcf5a78d_21 : Rule :=
  ⟨"向城建档案馆移交、捐赠、寄存档案的单位和个人，对其档案享有优先利用权，并可对其档案中不宜向社会开放的部分提出限制利用的意见", "城建档案馆", "", "维护他们的合法权益", .duty⟩
theorem rule_0749bcf5a78d_21 (e : Evidence) :
    review check_0749bcf5a78d_21 e = outcome check_0749bcf5a78d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0749bcf5a78d_21.context = .yes ∧ e.party check_0749bcf5a78d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0749bcf5a78d_21.action = .yes ∧ qualification check_0749bcf5a78d_21 e = .yes :=
  review_iff check_0749bcf5a78d_21 e
example : tests check_0749bcf5a78d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第三十九条（节选）　管线单位应当对架设的管线进行定期检查，确保安全。
适用语境与履行义务
-/
def check_40c423ded152_39 : Rule :=
  ⟨"管线单位", "管线单位", "", "对架设的管线进行定期检查，确保安全", .duty⟩
theorem rule_40c423ded152_39 (e : Evidence) :
    review check_40c423ded152_39 e = outcome check_40c423ded152_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_40c423ded152_39.context = .yes ∧ e.party check_40c423ded152_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40c423ded152_39.action = .yes ∧ qualification check_40c423ded152_39 e = .yes :=
  review_iff check_40c423ded152_39 e
example : tests check_40c423ded152_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第二条（节选）　本市行政区域内从事娱乐场所经营的单位及其从业人员和其他进入娱乐场所的人员应当遵守本条例。
适用语境与履行义务
-/
def check_5a1376be7a81_2 : Rule :=
  ⟨"本市行政区域内从事娱乐场所经营的单位及其从业人员和其他进入娱乐场所的人员", "本市行政区域内从事娱乐场所经营的单位及其从业人员和其他进入娱乐场所的人员", "", "遵守本条例", .duty⟩
theorem rule_5a1376be7a81_2 (e : Evidence) :
    review check_5a1376be7a81_2 e = outcome check_5a1376be7a81_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1376be7a81_2.context = .yes ∧ e.party check_5a1376be7a81_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1376be7a81_2.action = .yes ∧ qualification check_5a1376be7a81_2 e = .yes :=
  review_iff check_5a1376be7a81_2 e
example : tests check_5a1376be7a81_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第十三条（节选）　娱乐场所实际容纳消费者人数不得超过文化部门核定的数量。
适用语境与禁止行为
-/
def check_5a1376be7a81_13 : Rule :=
  ⟨"娱乐场所实际容纳消费者人数", "娱乐场所实际容纳消费者人数", "", "超过文化部门核定的数量", .ban⟩
theorem rule_5a1376be7a81_13 (e : Evidence) :
    review check_5a1376be7a81_13 e = outcome check_5a1376be7a81_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1376be7a81_13.context = .yes ∧ e.party check_5a1376be7a81_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1376be7a81_13.action = .yes ∧ qualification check_5a1376be7a81_13 e = .yes :=
  review_iff check_5a1376be7a81_13 e
example : tests check_5a1376be7a81_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第二十五条（节选）　市、县（区）人民政府民政主管部门应当建立居家养老服务综合信息平台，完善本辖区内居家老年人的信息库，整合各类养老资源，实现养老服务需求和供给的对接，并以失能、独居、空巢老年人为重点服务对象。
适用语境与履行义务
-/
def check_4883b5fc2504_25 : Rule :=
  ⟨"市、县（区）人民政府民政主管部门", "市、县（区）人民政府民政主管部门", "", "建立居家养老服务综合信息平台，完善本辖区内居家老年人的信息库，整合各类养老资源，实现养老服务需求和供给的对接，并以失能、独居、空巢老年人为重点服务对象", .duty⟩
theorem rule_4883b5fc2504_25 (e : Evidence) :
    review check_4883b5fc2504_25 e = outcome check_4883b5fc2504_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4883b5fc2504_25.context = .yes ∧ e.party check_4883b5fc2504_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4883b5fc2504_25.action = .yes ∧ qualification check_4883b5fc2504_25 e = .yes :=
  review_iff check_4883b5fc2504_25 e
example : tests check_4883b5fc2504_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第十三条（节选）　工业园区应当逐步实施集中供热、供气。
适用语境与履行义务
-/
def check_6c695ef1562d_13 : Rule :=
  ⟨"工业园区", "工业园区", "", "逐步实施集中供热、供气", .duty⟩
theorem rule_6c695ef1562d_13 (e : Evidence) :
    review check_6c695ef1562d_13 e = outcome check_6c695ef1562d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c695ef1562d_13.context = .yes ∧ e.party check_6c695ef1562d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c695ef1562d_13.action = .yes ∧ qualification check_6c695ef1562d_13 e = .yes :=
  review_iff check_6c695ef1562d_13 e
example : tests check_6c695ef1562d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第十九条（节选）　工会劳动法律监督委员会或者基层工会应当通过接待来访、设置信箱、公布电话和电子邮箱等方式受理举报投诉。
适用语境与履行义务
-/
def check_e02a24ca1f51_19 : Rule :=
  ⟨"工会劳动法律监督委员会或者基层工会", "工会劳动法律监督委员会或者基层工会", "", "通过接待来访、设置信箱、公布电话和电子邮箱等方式受理举报投诉", .duty⟩
theorem rule_e02a24ca1f51_19 (e : Evidence) :
    review check_e02a24ca1f51_19 e = outcome check_e02a24ca1f51_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e02a24ca1f51_19.context = .yes ∧ e.party check_e02a24ca1f51_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e02a24ca1f51_19.action = .yes ∧ qualification check_e02a24ca1f51_19 e = .yes :=
  review_iff check_e02a24ca1f51_19 e
example : tests check_e02a24ca1f51_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第二十一条（节选）　建设主管部门应当对建设单位提交的资料进行审查，对建设单位或者监理单位审查施工现场安全生产条件的结果进行复查。
适用语境与履行义务
-/
def check_dd59a274bea0_21 : Rule :=
  ⟨"建设主管部门", "建设主管部门", "", "对建设单位提交的资料进行审查，对建设单位或者监理单位审查施工现场安全生产条件的结果进行复查", .duty⟩
theorem rule_dd59a274bea0_21 (e : Evidence) :
    review check_dd59a274bea0_21 e = outcome check_dd59a274bea0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd59a274bea0_21.context = .yes ∧ e.party check_dd59a274bea0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd59a274bea0_21.action = .yes ∧ qualification check_dd59a274bea0_21 e = .yes :=
  review_iff check_dd59a274bea0_21 e
example : tests check_dd59a274bea0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第二十条（节选）　东湖区、西湖区、青云谱区、青山湖区、湾里区、南昌经济技术开发区、南昌高新技术产业开发区、江西桑海经济技术开发区、红谷滩新区的工程建设项目预缴的专项资金，由市散装水泥管理机构预收，其中交通、能源、港口、水利、市政等工程建设项目预缴的专项资金，市散装水泥管理机构可以委托有关单位代收。
适用语境与选择办理
-/
def check_1f655f44a267_20 : Rule :=
  ⟨"东湖区、西湖区、青云谱区、青山湖区、湾里区、南昌经济技术开发区、南昌高新技术产业开发区、江西桑海经济技术开发区、红谷滩新区的工程建设项目预缴的专项资金，由市散装水泥管理机构预收，其中交通、能源、港口、水利、市政等工程建设项目预缴的专项资金", "市散装水泥管理机构", "", "委托有关单位代收", .choice⟩
theorem rule_1f655f44a267_20 (e : Evidence) :
    review check_1f655f44a267_20 e = outcome check_1f655f44a267_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f655f44a267_20.context = .yes ∧ e.party check_1f655f44a267_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f655f44a267_20.action = .yes ∧ qualification check_1f655f44a267_20 e = .yes :=
  review_iff check_1f655f44a267_20 e
example : tests check_1f655f44a267_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第十九条（节选）　其他单位应当每季度至少进行一次全面防火检查，根据需要组织防火巡查。
适用语境与履行义务
-/
def check_41fd782ea5b0_19 : Rule :=
  ⟨"其他单位", "其他单位", "", "每季度至少进行一次全面防火检查，根据需要组织防火巡查", .duty⟩
theorem rule_41fd782ea5b0_19 (e : Evidence) :
    review check_41fd782ea5b0_19 e = outcome check_41fd782ea5b0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_41fd782ea5b0_19.context = .yes ∧ e.party check_41fd782ea5b0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41fd782ea5b0_19.action = .yes ∧ qualification check_41fd782ea5b0_19 e = .yes :=
  review_iff check_41fd782ea5b0_19 e
example : tests check_41fd782ea5b0_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第八条（节选）　县（区）人民政府应当建立健全爱国卫生工作议事协调机制。
适用语境与履行义务
-/
def check_467c592e8ec3_8 : Rule :=
  ⟨"县（区）人民政府", "县（区）人民政府", "", "建立健全爱国卫生工作议事协调机制", .duty⟩
theorem rule_467c592e8ec3_8 (e : Evidence) :
    review check_467c592e8ec3_8 e = outcome check_467c592e8ec3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_467c592e8ec3_8.context = .yes ∧ e.party check_467c592e8ec3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_467c592e8ec3_8.action = .yes ∧ qualification check_467c592e8ec3_8 e = .yes :=
  review_iff check_467c592e8ec3_8 e
example : tests check_467c592e8ec3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第三十五条（节选）　互联网租赁电动自行车未停放在规定停放场所，挤占人行道、车行道、公共绿地等道路、区域的，经营企业应当及时清理。
限定方式与履行义务
-/
def check_fc47150c1b83_35 : Rule :=
  ⟨"互联网租赁电动自行车未停放在规定停放场所，挤占人行道、车行道、公共绿地等道路、区域的", "经营企业", "及时", "清理", .duty⟩
theorem rule_fc47150c1b83_35 (e : Evidence) :
    review check_fc47150c1b83_35 e = outcome check_fc47150c1b83_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc47150c1b83_35.context = .yes ∧ e.party check_fc47150c1b83_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc47150c1b83_35.action = .yes ∧ qualification check_fc47150c1b83_35 e = .yes :=
  review_iff check_fc47150c1b83_35 e
example : tests check_fc47150c1b83_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
