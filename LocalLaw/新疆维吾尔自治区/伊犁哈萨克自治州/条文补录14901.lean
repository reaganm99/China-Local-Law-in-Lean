import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第十六条（节选）　县级以上人民政府生态环境、住房和城乡建设（含规划）、农业农村、畜牧兽医、水利、卫生健康等行政部门和乡（镇）人民政府应当建立联合督查机制，对乡村环境保护和治理情况进行监督检查。
明示主体的整句履行义务
-/
def check_d069bc92b48a_16 : Rule :=
  ⟨"县级以上人民政府生态环境、住房和城乡建设（含规划）、农业农村、畜牧兽医、水利、卫生健康等行政部门和乡（镇）人民政府", "县级以上人民政府生态环境、住房和城乡建设（含规划）、农业农村、畜牧兽医、水利、卫生健康等行政部门和乡（镇）人民政府", "", "建立联合督查机制，对乡村环境保护和治理情况进行监督检查", .duty⟩
theorem rule_d069bc92b48a_16 (e : Evidence) :
    review check_d069bc92b48a_16 e = outcome check_d069bc92b48a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069bc92b48a_16.context = .yes ∧ e.party check_d069bc92b48a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069bc92b48a_16.action = .yes ∧ qualification check_d069bc92b48a_16 e = .yes :=
  review_iff check_d069bc92b48a_16 e
example : tests check_d069bc92b48a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第五十二条（节选）　旅游经营者、行业协会应当加强对讲解员、导游人才的培养培训，提高旅游服务能力。
明示主体的整句履行义务
-/
def check_9fa4ed44f19b_52 : Rule :=
  ⟨"旅游经营者、行业协会", "旅游经营者、行业协会", "", "加强对讲解员、导游人才的培养培训，提高旅游服务能力", .duty⟩
theorem rule_9fa4ed44f19b_52 (e : Evidence) :
    review check_9fa4ed44f19b_52 e = outcome check_9fa4ed44f19b_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_52.context = .yes ∧ e.party check_9fa4ed44f19b_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_52.action = .yes ∧ qualification check_9fa4ed44f19b_52 e = .yes :=
  review_iff check_9fa4ed44f19b_52 e
example : tests check_9fa4ed44f19b_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第十九条（节选）　县级以上人民政府应当制定民宿专业人才引进和培养政策，扶持高等学校、中等职业学校相关专业与民宿经营者合作设立民宿人才培训、创业基地，加强民宿从业人员教育培训，提高民宿从业人员综合素质。
明示主体的整句履行义务
-/
def check_524ed0691548_19 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "制定民宿专业人才引进和培养政策，扶持高等学校、中等职业学校相关专业与民宿经营者合作设立民宿人才培训、创业基地，加强民宿从业人员教育培训，提高民宿从业人员综合素质", .duty⟩
theorem rule_524ed0691548_19 (e : Evidence) :
    review check_524ed0691548_19 e = outcome check_524ed0691548_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_524ed0691548_19.context = .yes ∧ e.party check_524ed0691548_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_524ed0691548_19.action = .yes ∧ qualification check_524ed0691548_19 e = .yes :=
  review_iff check_524ed0691548_19 e
example : tests check_524ed0691548_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第十一条（节选）　县级以上渔业行政主管部门应当在伊犁河、额敏河、额尔齐斯河、乌伦古湖等天然渔业水域建立渔业资源监测点，对渔业资源状况进行监测，定期公告监测结果。
明示主体的整句履行义务
-/
def check_44a28eeead2a_11 : Rule :=
  ⟨"县级以上渔业行政主管部门", "县级以上渔业行政主管部门", "", "在伊犁河、额敏河、额尔齐斯河、乌伦古湖等天然渔业水域建立渔业资源监测点，对渔业资源状况进行监测，定期公告监测结果", .duty⟩
theorem rule_44a28eeead2a_11 (e : Evidence) :
    review check_44a28eeead2a_11 e = outcome check_44a28eeead2a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_44a28eeead2a_11.context = .yes ∧ e.party check_44a28eeead2a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44a28eeead2a_11.action = .yes ∧ qualification check_44a28eeead2a_11 e = .yes :=
  review_iff check_44a28eeead2a_11 e
example : tests check_44a28eeead2a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第十五条（节选）　县（市）人民政府应当在国家和自治区确定的水产种质资源保护区设立标示牌。
明示主体的整句履行义务
-/
def check_44a28eeead2a_15 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "在国家和自治区确定的水产种质资源保护区设立标示牌", .duty⟩
theorem rule_44a28eeead2a_15 (e : Evidence) :
    review check_44a28eeead2a_15 e = outcome check_44a28eeead2a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_44a28eeead2a_15.context = .yes ∧ e.party check_44a28eeead2a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44a28eeead2a_15.action = .yes ∧ qualification check_44a28eeead2a_15 e = .yes :=
  review_iff check_44a28eeead2a_15 e
example : tests check_44a28eeead2a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第十二条（节选）　县级以上人民政府应当加强饮用水应急水源或者备用水源建设，并保证水量、水质符合国家相关标准。
明示主体的整句履行义务
-/
def check_89277aa35227_12 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强饮用水应急水源或者备用水源建设，并保证水量、水质符合国家相关标准", .duty⟩
theorem rule_89277aa35227_12 (e : Evidence) :
    review check_89277aa35227_12 e = outcome check_89277aa35227_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_89277aa35227_12.context = .yes ∧ e.party check_89277aa35227_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89277aa35227_12.action = .yes ∧ qualification check_89277aa35227_12 e = .yes :=
  review_iff check_89277aa35227_12 e
example : tests check_89277aa35227_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
