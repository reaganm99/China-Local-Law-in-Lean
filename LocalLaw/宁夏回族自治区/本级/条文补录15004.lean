import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第二十条（节选）　各级人民政府及农业农村、林业和草原等部门应当加强种质资源保护和利用，推进良种繁育基地建设，支持育种基础性、前沿性和应用技术研究，推动种业科技成果转化和新品种推广，加强种业领域知识产权保护，选育具有自主知识产权的地方特色新品种，提升良种供应能力，推进现代化种业发展。
明示主体的整句履行义务
-/
def check_c19e42ea53c4_20 : Rule :=
  ⟨"各级人民政府及农业农村、林业和草原等部门", "各级人民政府及农业农村、林业和草原等部门", "", "加强种质资源保护和利用，推进良种繁育基地建设，支持育种基础性、前沿性和应用技术研究，推动种业科技成果转化和新品种推广，加强种业领域知识产权保护，选育具有自主知识产权的地方特色新品种，提升良种供应能力，推进现代化种业发展", .duty⟩
theorem rule_c19e42ea53c4_20 (e : Evidence) :
    review check_c19e42ea53c4_20 e = outcome check_c19e42ea53c4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19e42ea53c4_20.context = .yes ∧ e.party check_c19e42ea53c4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19e42ea53c4_20.action = .yes ∧ qualification check_c19e42ea53c4_20 e = .yes :=
  review_iff check_c19e42ea53c4_20 e
example : tests check_c19e42ea53c4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第四条（节选）　公民应当依法履行兵役义务，自觉按照法律法规的规定接受征集。
明示主体的整句履行义务
-/
def check_2e6d9f9fe35d_4 : Rule :=
  ⟨"公民", "公民", "", "依法履行兵役义务，自觉按照法律法规的规定接受征集", .duty⟩
theorem rule_2e6d9f9fe35d_4 (e : Evidence) :
    review check_2e6d9f9fe35d_4 e = outcome check_2e6d9f9fe35d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e6d9f9fe35d_4.context = .yes ∧ e.party check_2e6d9f9fe35d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e6d9f9fe35d_4.action = .yes ∧ qualification check_2e6d9f9fe35d_4 e = .yes :=
  review_iff check_2e6d9f9fe35d_4 e
example : tests check_2e6d9f9fe35d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第十三条（节选）　县级人民政府兵役机关应当于每年一月份发布兵役登记公告，组织机关、团体、企业事业组织和乡（镇）人民政府以及街道办事处，对本单位和本行政区域当年12月31日以前年满18周岁的男性公民进行初次兵役登记，依法作出兵役登记结论，并对参加过初次兵役登记的适龄男性公民进行信息核验更新。
明示主体的整句履行义务
-/
def check_2e6d9f9fe35d_13 : Rule :=
  ⟨"县级人民政府兵役机关", "县级人民政府兵役机关", "", "于每年一月份发布兵役登记公告，组织机关、团体、企业事业组织和乡（镇）人民政府以及街道办事处，对本单位和本行政区域当年12月31日以前年满18周岁的男性公民进行初次兵役登记，依法作出兵役登记结论，并对参加过初次兵役登记的适龄男性公民进行信息核验更新", .duty⟩
theorem rule_2e6d9f9fe35d_13 (e : Evidence) :
    review check_2e6d9f9fe35d_13 e = outcome check_2e6d9f9fe35d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e6d9f9fe35d_13.context = .yes ∧ e.party check_2e6d9f9fe35d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e6d9f9fe35d_13.action = .yes ∧ qualification check_2e6d9f9fe35d_13 e = .yes :=
  review_iff check_2e6d9f9fe35d_13 e
example : tests check_2e6d9f9fe35d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第三十六条（节选）　县级以上人民政府应当制定并实施科学技术人才发展规划，建立和完善人才培养、发现、引进、使用、保障、评价制度。
明示主体的整句履行义务
-/
def check_898d4aa30c8c_36 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "制定并实施科学技术人才发展规划，建立和完善人才培养、发现、引进、使用、保障、评价制度", .duty⟩
theorem rule_898d4aa30c8c_36 (e : Evidence) :
    review check_898d4aa30c8c_36 e = outcome check_898d4aa30c8c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_898d4aa30c8c_36.context = .yes ∧ e.party check_898d4aa30c8c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_898d4aa30c8c_36.action = .yes ∧ qualification check_898d4aa30c8c_36 e = .yes :=
  review_iff check_898d4aa30c8c_36 e
example : tests check_898d4aa30c8c_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第二十九条（节选）　公安机关可以对运营、使用单位采取二十四小时内停机检查、暂停联网、备份数据等应急措施。
明示主体的整句选择办理
-/
def check_9eda0f7342eb_29 : Rule :=
  ⟨"公安机关", "公安机关", "", "对运营、使用单位采取二十四小时内停机检查、暂停联网、备份数据等应急措施", .choice⟩
theorem rule_9eda0f7342eb_29 (e : Evidence) :
    review check_9eda0f7342eb_29 e = outcome check_9eda0f7342eb_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_29.context = .yes ∧ e.party check_9eda0f7342eb_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_29.action = .yes ∧ qualification check_9eda0f7342eb_29 e = .yes :=
  review_iff check_9eda0f7342eb_29 e
example : tests check_9eda0f7342eb_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第二十八条（节选）　县级以上人民政府应当完善应急物资储备保障体系，统筹安排应急避难场所所需的交通、供水、供电、环保、物资储备等设备设施，引导社会力量开展应急物资储备。
明示主体的整句履行义务
-/
def check_32d46db29ecb_28 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "完善应急物资储备保障体系，统筹安排应急避难场所所需的交通、供水、供电、环保、物资储备等设备设施，引导社会力量开展应急物资储备", .duty⟩
theorem rule_32d46db29ecb_28 (e : Evidence) :
    review check_32d46db29ecb_28 e = outcome check_32d46db29ecb_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_28.context = .yes ∧ e.party check_32d46db29ecb_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_28.action = .yes ∧ qualification check_32d46db29ecb_28 e = .yes :=
  review_iff check_32d46db29ecb_28 e
example : tests check_32d46db29ecb_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
