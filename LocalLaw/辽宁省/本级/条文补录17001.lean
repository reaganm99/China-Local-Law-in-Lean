import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第九条（节选）　因市政施工建设等公共利益需要，确需调整社会公共区域技防系统的，建设单位应当事先征求当地市或者县公安机关意见，并在恢复原状或者复建方案协商一致后施工。
同一主体整组行为的履行义务
-/
def check_e126017d3aba_9 : Rule :=
  ⟨"因市政施工建设等公共利益需要，确需调整社会公共区域技防系统的", "建设单位", "", "事先征求当地市或者县公安机关意见，并在恢复原状或者复建方案协商一致后施工", .duty⟩
theorem rule_e126017d3aba_9 (e : Evidence) :
    review check_e126017d3aba_9 e = outcome check_e126017d3aba_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e126017d3aba_9.context = .yes ∧ e.party check_e126017d3aba_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e126017d3aba_9.action = .yes ∧ qualification check_e126017d3aba_9 e = .yes :=
  review_iff check_e126017d3aba_9 e
example : tests check_e126017d3aba_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第八条（节选）　在养犬一般管理区内，畜牧兽医部门应当组织狂犬病免疫接种工作，发放免疫证明，并建立狂犬病免疫档案。
同一主体整组行为的履行义务
-/
def check_484b83c44705_8 : Rule :=
  ⟨"在养犬一般管理区内", "畜牧兽医部门", "", "组织狂犬病免疫接种工作，发放免疫证明，并建立狂犬病免疫档案", .duty⟩
theorem rule_484b83c44705_8 (e : Evidence) :
    review check_484b83c44705_8 e = outcome check_484b83c44705_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_484b83c44705_8.context = .yes ∧ e.party check_484b83c44705_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_484b83c44705_8.action = .yes ∧ qualification check_484b83c44705_8 e = .yes :=
  review_iff check_484b83c44705_8 e
example : tests check_484b83c44705_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文节选
第十五条（节选）　卫生健康、生态环境、交通运输等有关部门应当协同配合，完善应急处置协调机制，依法履行应急处置职责。
同一主体整组行为的履行义务
-/
def check_fe19e983ddc7_15 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、生态环境、交通运输等有关部门", "", "协同配合，完善应急处置协调机制，依法履行应急处置职责", .duty⟩
theorem rule_fe19e983ddc7_15 (e : Evidence) :
    review check_fe19e983ddc7_15 e = outcome check_fe19e983ddc7_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe19e983ddc7_15.context = .yes ∧ e.party check_fe19e983ddc7_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe19e983ddc7_15.action = .yes ∧ qualification check_fe19e983ddc7_15 e = .yes :=
  review_iff check_fe19e983ddc7_15 e
example : tests check_fe19e983ddc7_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第六条（节选）　在国际禁毒日等重要时间节点，省、市、县人民政府应当组织有关部门集中开展禁毒宣传教育活动；
同一主体整组行为的履行义务
-/
def check_cb6b65fc9be5_6 : Rule :=
  ⟨"在国际禁毒日等重要时间节点", "省、市、县人民政府", "", "组织有关部门集中开展禁毒宣传教育活动", .duty⟩
theorem rule_cb6b65fc9be5_6 (e : Evidence) :
    review check_cb6b65fc9be5_6 e = outcome check_cb6b65fc9be5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb6b65fc9be5_6.context = .yes ∧ e.party check_cb6b65fc9be5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb6b65fc9be5_6.action = .yes ∧ qualification check_cb6b65fc9be5_6 e = .yes :=
  review_iff check_cb6b65fc9be5_6 e
example : tests check_cb6b65fc9be5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第三十条（节选）　省公安机关、司法行政、卫生健康部门应当建立完善强制隔离戒毒诊断评估制度。
同一主体整组行为的履行义务
-/
def check_cb6b65fc9be5_30 : Rule :=
  ⟨"本条适用范围与共同条件", "省公安机关、司法行政、卫生健康部门", "", "建立完善强制隔离戒毒诊断评估制度", .duty⟩
theorem rule_cb6b65fc9be5_30 (e : Evidence) :
    review check_cb6b65fc9be5_30 e = outcome check_cb6b65fc9be5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb6b65fc9be5_30.context = .yes ∧ e.party check_cb6b65fc9be5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb6b65fc9be5_30.action = .yes ∧ qualification check_cb6b65fc9be5_30 e = .yes :=
  review_iff check_cb6b65fc9be5_30 e
example : tests check_cb6b65fc9be5_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第十四条（节选）　对于第二级以上信息系统，其信息系统运营、使用单位应当制定信息安全事件应急处置预案。
同一主体整组行为的履行义务
-/
def check_f66d40c6aacc_14 : Rule :=
  ⟨"对于第二级以上信息系统", "其信息系统运营、使用单位", "", "制定信息安全事件应急处置预案", .duty⟩
theorem rule_f66d40c6aacc_14 (e : Evidence) :
    review check_f66d40c6aacc_14 e = outcome check_f66d40c6aacc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f66d40c6aacc_14.context = .yes ∧ e.party check_f66d40c6aacc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f66d40c6aacc_14.action = .yes ∧ qualification check_f66d40c6aacc_14 e = .yes :=
  review_iff check_f66d40c6aacc_14 e
example : tests check_f66d40c6aacc_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
