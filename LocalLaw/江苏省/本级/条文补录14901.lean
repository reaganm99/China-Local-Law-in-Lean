import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第六条（节选）　设区的市、县（市、区）人民政府应当按照便民原则，集中办理房屋交易、不动产登记业务，实现房屋交易、纳税、登记一体化。
明示主体的整句履行义务
-/
def check_4b6702646b86_6 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "设区的市、县（市、区）人民政府", "", "按照便民原则，集中办理房屋交易、不动产登记业务，实现房屋交易、纳税、登记一体化", .duty⟩
theorem rule_4b6702646b86_6 (e : Evidence) :
    review check_4b6702646b86_6 e = outcome check_4b6702646b86_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_6.context = .yes ∧ e.party check_4b6702646b86_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_6.action = .yes ∧ qualification check_4b6702646b86_6 e = .yes :=
  review_iff check_4b6702646b86_6 e
example : tests check_4b6702646b86_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第八条（节选）　不动产登记机构应当加强不动产权籍调查成果确认工作，实时更新权籍调查数据库，确保不动产权籍调查数据的现势、有效、安全。
明示主体的整句履行义务
-/
def check_4b6702646b86_8 : Rule :=
  ⟨"不动产登记机构", "不动产登记机构", "", "加强不动产权籍调查成果确认工作，实时更新权籍调查数据库，确保不动产权籍调查数据的现势、有效、安全", .duty⟩
theorem rule_4b6702646b86_8 (e : Evidence) :
    review check_4b6702646b86_8 e = outcome check_4b6702646b86_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_8.context = .yes ∧ e.party check_4b6702646b86_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_8.action = .yes ∧ qualification check_4b6702646b86_8 e = .yes :=
  review_iff check_4b6702646b86_8 e
example : tests check_4b6702646b86_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第十四条（节选）　不动产登记机构应当在办公服务场所设立窗口，统一收取房屋交易、税收申报和不动产登记所需全部材料，实现一窗受理、集成办理。
明示主体的整句履行义务
-/
def check_4b6702646b86_14 : Rule :=
  ⟨"不动产登记机构", "不动产登记机构", "", "在办公服务场所设立窗口，统一收取房屋交易、税收申报和不动产登记所需全部材料，实现一窗受理、集成办理", .duty⟩
theorem rule_4b6702646b86_14 (e : Evidence) :
    review check_4b6702646b86_14 e = outcome check_4b6702646b86_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_14.context = .yes ∧ e.party check_4b6702646b86_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_14.action = .yes ∧ qualification check_4b6702646b86_14 e = .yes :=
  review_iff check_4b6702646b86_14 e
example : tests check_4b6702646b86_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第二十条（节选）　不动产登记机构应当在办公服务场所、门户网站或者网络平台公开各类登记申请所需材料目录和示范文本等信息。
明示主体的整句履行义务
-/
def check_4b6702646b86_20 : Rule :=
  ⟨"不动产登记机构", "不动产登记机构", "", "在办公服务场所、门户网站或者网络平台公开各类登记申请所需材料目录和示范文本等信息", .duty⟩
theorem rule_4b6702646b86_20 (e : Evidence) :
    review check_4b6702646b86_20 e = outcome check_4b6702646b86_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_20.context = .yes ∧ e.party check_4b6702646b86_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_20.action = .yes ∧ qualification check_4b6702646b86_20 e = .yes :=
  review_iff check_4b6702646b86_20 e
example : tests check_4b6702646b86_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第十三条（节选）　综合医院、妇幼保健机构、专科医院和基层医疗卫生机构应当规范开展中医医疗活动、提供健康服务。
明示主体的整句履行义务
-/
def check_ce5961234a58_13 : Rule :=
  ⟨"综合医院、妇幼保健机构、专科医院和基层医疗卫生机构", "综合医院、妇幼保健机构、专科医院和基层医疗卫生机构", "", "规范开展中医医疗活动、提供健康服务", .duty⟩
theorem rule_ce5961234a58_13 (e : Evidence) :
    review check_ce5961234a58_13 e = outcome check_ce5961234a58_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5961234a58_13.context = .yes ∧ e.party check_ce5961234a58_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5961234a58_13.action = .yes ∧ qualification check_ce5961234a58_13 e = .yes :=
  review_iff check_ce5961234a58_13 e
example : tests check_ce5961234a58_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第二十二条（节选）　基层人民法院、人民检察院、公安机关等矛盾纠纷集中受理、处理的单位与人民调解委员会应当在调解组织建设、调解力量配备、信息资源共享等方面建立对接联动机制，各司其职，相互配合，有效化解矛盾纠纷。
明示主体的整句履行义务
-/
def check_1ea037ef26d3_22 : Rule :=
  ⟨"基层人民法院、人民检察院、公安机关等矛盾纠纷集中受理、处理的单位与人民调解委员会", "基层人民法院、人民检察院、公安机关等矛盾纠纷集中受理、处理的单位与人民调解委员会", "", "在调解组织建设、调解力量配备、信息资源共享等方面建立对接联动机制，各司其职，相互配合，有效化解矛盾纠纷", .duty⟩
theorem rule_1ea037ef26d3_22 (e : Evidence) :
    review check_1ea037ef26d3_22 e = outcome check_1ea037ef26d3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ea037ef26d3_22.context = .yes ∧ e.party check_1ea037ef26d3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ea037ef26d3_22.action = .yes ∧ qualification check_1ea037ef26d3_22 e = .yes :=
  review_iff check_1ea037ef26d3_22 e
example : tests check_1ea037ef26d3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第三十二条（节选）　无锡市、宜兴市人民政府及其有关部门应当制定和完善培养、引进宜兴陶瓷产业创新型、复合型、应用型人才的政策措施，将宜兴陶瓷产业高层次、高技能、急需紧缺人才纳入相关人才计划，为人才在创新创业、住房、医疗保障等方面提供便利。
明示主体的整句履行义务
-/
def check_31fb58e69907_32 : Rule :=
  ⟨"无锡市、宜兴市人民政府及其有关部门", "无锡市、宜兴市人民政府及其有关部门", "", "制定和完善培养、引进宜兴陶瓷产业创新型、复合型、应用型人才的政策措施，将宜兴陶瓷产业高层次、高技能、急需紧缺人才纳入相关人才计划，为人才在创新创业、住房、医疗保障等方面提供便利", .duty⟩
theorem rule_31fb58e69907_32 (e : Evidence) :
    review check_31fb58e69907_32 e = outcome check_31fb58e69907_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_31fb58e69907_32.context = .yes ∧ e.party check_31fb58e69907_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31fb58e69907_32.action = .yes ∧ qualification check_31fb58e69907_32 e = .yes :=
  review_iff check_31fb58e69907_32 e
example : tests check_31fb58e69907_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第三十四条（节选）　设区的市、县级人民政府应当加大财政扶持力度，统筹考虑公共交通可持续安全运营需求，建立与城市轨道交通、公共汽电车、汽车客运站运营安全和服务质量、治安管理挂钩的财政补贴机制，科学确定财政补贴额度。
明示主体的整句履行义务
-/
def check_fc8eb89f6135_34 : Rule :=
  ⟨"设区的市、县级人民政府", "设区的市、县级人民政府", "", "加大财政扶持力度，统筹考虑公共交通可持续安全运营需求，建立与城市轨道交通、公共汽电车、汽车客运站运营安全和服务质量、治安管理挂钩的财政补贴机制，科学确定财政补贴额度", .duty⟩
theorem rule_fc8eb89f6135_34 (e : Evidence) :
    review check_fc8eb89f6135_34 e = outcome check_fc8eb89f6135_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc8eb89f6135_34.context = .yes ∧ e.party check_fc8eb89f6135_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc8eb89f6135_34.action = .yes ∧ qualification check_fc8eb89f6135_34 e = .yes :=
  review_iff check_fc8eb89f6135_34 e
example : tests check_fc8eb89f6135_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第五十条（节选）　卫生健康、民政、医疗保障等部门应当扶持同时具备医疗卫生资质和养老服务能力的医疗卫生机构或者养老机构发展，促进养老服务与医疗、护理、康复等服务相融合。
明示主体的整句履行义务
-/
def check_56e31841522b_50 : Rule :=
  ⟨"卫生健康、民政、医疗保障等部门", "卫生健康、民政、医疗保障等部门", "", "扶持同时具备医疗卫生资质和养老服务能力的医疗卫生机构或者养老机构发展，促进养老服务与医疗、护理、康复等服务相融合", .duty⟩
theorem rule_56e31841522b_50 (e : Evidence) :
    review check_56e31841522b_50 e = outcome check_56e31841522b_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_56e31841522b_50.context = .yes ∧ e.party check_56e31841522b_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56e31841522b_50.action = .yes ∧ qualification check_56e31841522b_50 e = .yes :=
  review_iff check_56e31841522b_50 e
example : tests check_56e31841522b_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第五十四条（节选）　基层医疗卫生机构应当与有意愿的老年人家庭建立家庭医生签约服务关系，建立老年人健康档案，提供就医、保健咨询、康复护理、健康体检、健康管理等医疗卫生服务，对高龄、残疾、失能等行动不便或者确有困难的居家老年人提供家庭病床、上门巡诊等服务。
明示主体的整句履行义务
-/
def check_56e31841522b_54 : Rule :=
  ⟨"基层医疗卫生机构", "基层医疗卫生机构", "", "与有意愿的老年人家庭建立家庭医生签约服务关系，建立老年人健康档案，提供就医、保健咨询、康复护理、健康体检、健康管理等医疗卫生服务，对高龄、残疾、失能等行动不便或者确有困难的居家老年人提供家庭病床、上门巡诊等服务", .duty⟩
theorem rule_56e31841522b_54 (e : Evidence) :
    review check_56e31841522b_54 e = outcome check_56e31841522b_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_56e31841522b_54.context = .yes ∧ e.party check_56e31841522b_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56e31841522b_54.action = .yes ∧ qualification check_56e31841522b_54 e = .yes :=
  review_iff check_56e31841522b_54 e
example : tests check_56e31841522b_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第五十三条（节选）　医疗保障行政部门、医疗保障经办机构与人力资源社会保障行政部门、社会保险经办机构应当加强协作，通过信息互通、数据共享等方式，实现基本医疗保险、社会保险参保登记等服务事项一站办理、联合办理。
明示主体的整句履行义务
-/
def check_270edf5e71bd_53 : Rule :=
  ⟨"医疗保障行政部门、医疗保障经办机构与人力资源社会保障行政部门、社会保险经办机构", "医疗保障行政部门、医疗保障经办机构与人力资源社会保障行政部门、社会保险经办机构", "", "加强协作，通过信息互通、数据共享等方式，实现基本医疗保险、社会保险参保登记等服务事项一站办理、联合办理", .duty⟩
theorem rule_270edf5e71bd_53 (e : Evidence) :
    review check_270edf5e71bd_53 e = outcome check_270edf5e71bd_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_270edf5e71bd_53.context = .yes ∧ e.party check_270edf5e71bd_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270edf5e71bd_53.action = .yes ∧ qualification check_270edf5e71bd_53 e = .yes :=
  review_iff check_270edf5e71bd_53 e
example : tests check_270edf5e71bd_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第五十七条（节选）　财政部门和医疗保障行政部门、医疗保障经办机构应当按照规定，及时预付和清算异地就医结算资金。
明示主体的整句履行义务
-/
def check_270edf5e71bd_57 : Rule :=
  ⟨"财政部门和医疗保障行政部门、医疗保障经办机构", "财政部门和医疗保障行政部门、医疗保障经办机构", "", "按照规定，及时预付和清算异地就医结算资金", .duty⟩
theorem rule_270edf5e71bd_57 (e : Evidence) :
    review check_270edf5e71bd_57 e = outcome check_270edf5e71bd_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_270edf5e71bd_57.context = .yes ∧ e.party check_270edf5e71bd_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270edf5e71bd_57.action = .yes ∧ qualification check_270edf5e71bd_57 e = .yes :=
  review_iff check_270edf5e71bd_57 e
example : tests check_270edf5e71bd_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第三十二条（节选）　患者及其近亲属所在单位以及户籍所在地或者经常居住地乡镇人民政府、街道办事处、村（居）民委员会应当配合做好医疗纠纷的处理工作。
明示主体的整句履行义务
-/
def check_140d761491b5_32 : Rule :=
  ⟨"患者及其近亲属所在单位以及户籍所在地或者经常居住地乡镇人民政府、街道办事处、村（居）民委员会", "患者及其近亲属所在单位以及户籍所在地或者经常居住地乡镇人民政府、街道办事处、村（居）民委员会", "", "配合做好医疗纠纷的处理工作", .duty⟩
theorem rule_140d761491b5_32 (e : Evidence) :
    review check_140d761491b5_32 e = outcome check_140d761491b5_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_140d761491b5_32.context = .yes ∧ e.party check_140d761491b5_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_140d761491b5_32.action = .yes ∧ qualification check_140d761491b5_32 e = .yes :=
  review_iff check_140d761491b5_32 e
example : tests check_140d761491b5_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第五十条（节选）　设区的市、县（市）人民政府应当在征求公立医疗机构意见后，选择推行医疗责任保险制度或者医疗风险互助金制度，建立适应本地区实际需要的统一的公立医疗机构医疗责任风险分担制度。
明示主体的整句履行义务
-/
def check_140d761491b5_50 : Rule :=
  ⟨"设区的市、县（市）人民政府", "设区的市、县（市）人民政府", "", "在征求公立医疗机构意见后，选择推行医疗责任保险制度或者医疗风险互助金制度，建立适应本地区实际需要的统一的公立医疗机构医疗责任风险分担制度", .duty⟩
theorem rule_140d761491b5_50 (e : Evidence) :
    review check_140d761491b5_50 e = outcome check_140d761491b5_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_140d761491b5_50.context = .yes ∧ e.party check_140d761491b5_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_140d761491b5_50.action = .yes ∧ qualification check_140d761491b5_50 e = .yes :=
  review_iff check_140d761491b5_50 e
example : tests check_140d761491b5_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第四十条（节选）　卫生健康部门应当支持二级、三级医院在职骨干医师到基层医疗卫生机构执业或者开设医生工作室，医师专业技术职称晋升前在基层医疗卫生机构的执业经历视为晋升条件中的基层服务经历。
明示主体的整句履行义务
-/
def check_cbe0ac9e59a3_40 : Rule :=
  ⟨"卫生健康部门", "卫生健康部门", "", "支持二级、三级医院在职骨干医师到基层医疗卫生机构执业或者开设医生工作室，医师专业技术职称晋升前在基层医疗卫生机构的执业经历视为晋升条件中的基层服务经历", .duty⟩
theorem rule_cbe0ac9e59a3_40 (e : Evidence) :
    review check_cbe0ac9e59a3_40 e = outcome check_cbe0ac9e59a3_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbe0ac9e59a3_40.context = .yes ∧ e.party check_cbe0ac9e59a3_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbe0ac9e59a3_40.action = .yes ∧ qualification check_cbe0ac9e59a3_40 e = .yes :=
  review_iff check_cbe0ac9e59a3_40 e
example : tests check_cbe0ac9e59a3_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第五十条（节选）　人力资源社会保障、财政部门应当统筹平衡政府举办的基层医疗卫生机构与当地县级公立医院绩效工资水平的关系，允许基层医疗卫生机构突破现行事业单位工资调控水平，允许医疗服务收入扣除成本并按照规定提取各项基金后主要用于人员奖励，合理核定并动态调整基层医疗卫生机构绩效工资总量水平，核增绩效工资总量不计入当年绩效工资总量核定基数。
明示主体的整句履行义务
-/
def check_cbe0ac9e59a3_50 : Rule :=
  ⟨"人力资源社会保障、财政部门", "人力资源社会保障、财政部门", "", "统筹平衡政府举办的基层医疗卫生机构与当地县级公立医院绩效工资水平的关系，允许基层医疗卫生机构突破现行事业单位工资调控水平，允许医疗服务收入扣除成本并按照规定提取各项基金后主要用于人员奖励，合理核定并动态调整基层医疗卫生机构绩效工资总量水平，核增绩效工资总量不计入当年绩效工资总量核定基数", .duty⟩
theorem rule_cbe0ac9e59a3_50 (e : Evidence) :
    review check_cbe0ac9e59a3_50 e = outcome check_cbe0ac9e59a3_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbe0ac9e59a3_50.context = .yes ∧ e.party check_cbe0ac9e59a3_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbe0ac9e59a3_50.action = .yes ∧ qualification check_cbe0ac9e59a3_50 e = .yes :=
  review_iff check_cbe0ac9e59a3_50 e
example : tests check_cbe0ac9e59a3_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第十四条（节选）　医疗保健机构应当为孕产妇提供分娩期保健，包括对产妇和胎儿进行全产程监护、安全助产以及对新生儿进行评估和处理，降低孕产妇和婴儿死亡率，保障母婴安全，并做好孕产妇和婴儿死亡监测工作。
明示主体的整句履行义务
-/
def check_74545fd0383b_14 : Rule :=
  ⟨"医疗保健机构", "医疗保健机构", "", "为孕产妇提供分娩期保健，包括对产妇和胎儿进行全产程监护、安全助产以及对新生儿进行评估和处理，降低孕产妇和婴儿死亡率，保障母婴安全，并做好孕产妇和婴儿死亡监测工作", .duty⟩
theorem rule_74545fd0383b_14 (e : Evidence) :
    review check_74545fd0383b_14 e = outcome check_74545fd0383b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_74545fd0383b_14.context = .yes ∧ e.party check_74545fd0383b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74545fd0383b_14.action = .yes ∧ qualification check_74545fd0383b_14 e = .yes :=
  review_iff check_74545fd0383b_14 e
example : tests check_74545fd0383b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第二十六条（节选）　医疗保健机构应当广泛开展母乳喂养的宣传，为实行母乳喂养提供技术指导和必要的母乳喂养条件，提高母乳喂养率。
明示主体的整句履行义务
-/
def check_74545fd0383b_26 : Rule :=
  ⟨"医疗保健机构", "医疗保健机构", "", "广泛开展母乳喂养的宣传，为实行母乳喂养提供技术指导和必要的母乳喂养条件，提高母乳喂养率", .duty⟩
theorem rule_74545fd0383b_26 (e : Evidence) :
    review check_74545fd0383b_26 e = outcome check_74545fd0383b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_74545fd0383b_26.context = .yes ∧ e.party check_74545fd0383b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74545fd0383b_26.action = .yes ∧ qualification check_74545fd0383b_26 e = .yes :=
  review_iff check_74545fd0383b_26 e
example : tests check_74545fd0383b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第七条（节选）　无线电管理部门及其派出机构和有关部门应当加强无线电相关技术知识、法律知识的宣传和普及，增强公众依法使用无线电频谱资源和保护电磁环境的意识。
明示主体的整句履行义务
-/
def check_e2af60b177f9_7 : Rule :=
  ⟨"无线电管理部门及其派出机构和有关部门", "无线电管理部门及其派出机构和有关部门", "", "加强无线电相关技术知识、法律知识的宣传和普及，增强公众依法使用无线电频谱资源和保护电磁环境的意识", .duty⟩
theorem rule_e2af60b177f9_7 (e : Evidence) :
    review check_e2af60b177f9_7 e = outcome check_e2af60b177f9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2af60b177f9_7.context = .yes ∧ e.party check_e2af60b177f9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2af60b177f9_7.action = .yes ∧ qualification check_e2af60b177f9_7 e = .yes :=
  review_iff check_e2af60b177f9_7 e
example : tests check_e2af60b177f9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第四十七条（节选）　省、设区的市生态环境主管部门应当会同公安、工业和信息化、住房城乡建设、交通运输、水利、农业农村、市场监督管理等部门，依托公共数据平台建立机动车和非道路移动机械排气污染防治数据信息传输系统及动态共享数据库，及时传送数据信息，实现数据共享。
明示主体的整句履行义务
-/
def check_8efdf5b0b9d4_47 : Rule :=
  ⟨"省、设区的市生态环境主管部门", "省、设区的市生态环境主管部门", "", "会同公安、工业和信息化、住房城乡建设、交通运输、水利、农业农村、市场监督管理等部门，依托公共数据平台建立机动车和非道路移动机械排气污染防治数据信息传输系统及动态共享数据库，及时传送数据信息，实现数据共享", .duty⟩
theorem rule_8efdf5b0b9d4_47 (e : Evidence) :
    review check_8efdf5b0b9d4_47 e = outcome check_8efdf5b0b9d4_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_8efdf5b0b9d4_47.context = .yes ∧ e.party check_8efdf5b0b9d4_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8efdf5b0b9d4_47.action = .yes ∧ qualification check_8efdf5b0b9d4_47 e = .yes :=
  review_iff check_8efdf5b0b9d4_47 e
example : tests check_8efdf5b0b9d4_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第六条（节选）　人民法院、人民检察院、公安机关应当在各自职责范围内保障当事人依法获得法律援助，为法律援助机构和法律援助人员开展工作提供便利。
明示主体的整句履行义务
-/
def check_32614bfcebe5_6 : Rule :=
  ⟨"人民法院、人民检察院、公安机关", "人民法院、人民检察院、公安机关", "", "在各自职责范围内保障当事人依法获得法律援助，为法律援助机构和法律援助人员开展工作提供便利", .duty⟩
theorem rule_32614bfcebe5_6 (e : Evidence) :
    review check_32614bfcebe5_6 e = outcome check_32614bfcebe5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_32614bfcebe5_6.context = .yes ∧ e.party check_32614bfcebe5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32614bfcebe5_6.action = .yes ∧ qualification check_32614bfcebe5_6 e = .yes :=
  review_iff check_32614bfcebe5_6 e
example : tests check_32614bfcebe5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第九条（节选）　开发区、工业园区、旅游度假区等各类园区的管理机构应当按照本级人民政府赋予的职责，做好管理区域内的有关消防工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责。
明示主体的整句履行义务
-/
def check_01a9c73ee46d_9 : Rule :=
  ⟨"开发区、工业园区、旅游度假区等各类园区的管理机构", "开发区、工业园区、旅游度假区等各类园区的管理机构", "", "按照本级人民政府赋予的职责，做好管理区域内的有关消防工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责", .duty⟩
theorem rule_01a9c73ee46d_9 (e : Evidence) :
    review check_01a9c73ee46d_9 e = outcome check_01a9c73ee46d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a9c73ee46d_9.context = .yes ∧ e.party check_01a9c73ee46d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a9c73ee46d_9.action = .yes ∧ qualification check_01a9c73ee46d_9 e = .yes :=
  review_iff check_01a9c73ee46d_9 e
example : tests check_01a9c73ee46d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第十五条（节选）　有关部门可以将消防安全职责履行情况作为本行业、本系统单位评先评优、评级评星的条件。
明示主体的整句选择办理
-/
def check_01a9c73ee46d_15 : Rule :=
  ⟨"有关部门", "有关部门", "", "将消防安全职责履行情况作为本行业、本系统单位评先评优、评级评星的条件", .choice⟩
theorem rule_01a9c73ee46d_15 (e : Evidence) :
    review check_01a9c73ee46d_15 e = outcome check_01a9c73ee46d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a9c73ee46d_15.context = .yes ∧ e.party check_01a9c73ee46d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a9c73ee46d_15.action = .yes ∧ qualification check_01a9c73ee46d_15 e = .yes :=
  review_iff check_01a9c73ee46d_15 e
example : tests check_01a9c73ee46d_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第七十五条（节选）　消防救援机构、住房和城乡建设主管部门应当会同有关部门，建立资源共享、信息互通、线索移送、协作配合的工作机制，提高消防监督管理和灭火救援工作效能。
明示主体的整句履行义务
-/
def check_01a9c73ee46d_75 : Rule :=
  ⟨"消防救援机构、住房和城乡建设主管部门", "消防救援机构、住房和城乡建设主管部门", "", "会同有关部门，建立资源共享、信息互通、线索移送、协作配合的工作机制，提高消防监督管理和灭火救援工作效能", .duty⟩
theorem rule_01a9c73ee46d_75 (e : Evidence) :
    review check_01a9c73ee46d_75 e = outcome check_01a9c73ee46d_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a9c73ee46d_75.context = .yes ∧ e.party check_01a9c73ee46d_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a9c73ee46d_75.action = .yes ∧ qualification check_01a9c73ee46d_75 e = .yes :=
  review_iff check_01a9c73ee46d_75 e
example : tests check_01a9c73ee46d_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第三十九条（节选）　设区的市、县级人民政府应当组织有关部门加强对叉车安全的监督管理，依法明确市场监督管理、公安、城市管理等部门的安全监督管理职责，建立职责清晰、规范有序的叉车安全监督管理工作机制。
明示主体的整句履行义务
-/
def check_0f7841316b79_39 : Rule :=
  ⟨"设区的市、县级人民政府", "设区的市、县级人民政府", "", "组织有关部门加强对叉车安全的监督管理，依法明确市场监督管理、公安、城市管理等部门的安全监督管理职责，建立职责清晰、规范有序的叉车安全监督管理工作机制", .duty⟩
theorem rule_0f7841316b79_39 (e : Evidence) :
    review check_0f7841316b79_39 e = outcome check_0f7841316b79_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f7841316b79_39.context = .yes ∧ e.party check_0f7841316b79_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f7841316b79_39.action = .yes ∧ qualification check_0f7841316b79_39 e = .yes :=
  review_iff check_0f7841316b79_39 e
example : tests check_0f7841316b79_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第十六条（节选）　文化、新闻出版和广播电视等部门应当为社会提供健康有益的精神产品，宣传社会主义法制和社会治安综合治理工作。
明示主体的整句履行义务
-/
def check_04dab6aed38c_16 : Rule :=
  ⟨"文化、新闻出版和广播电视等部门", "文化、新闻出版和广播电视等部门", "", "为社会提供健康有益的精神产品，宣传社会主义法制和社会治安综合治理工作", .duty⟩
theorem rule_04dab6aed38c_16 (e : Evidence) :
    review check_04dab6aed38c_16 e = outcome check_04dab6aed38c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_04dab6aed38c_16.context = .yes ∧ e.party check_04dab6aed38c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04dab6aed38c_16.action = .yes ∧ qualification check_04dab6aed38c_16 e = .yes :=
  review_iff check_04dab6aed38c_16 e
example : tests check_04dab6aed38c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第九条（节选）　乡镇（街道）、村（社区）和学校、医疗机构等企业事业单位以及其他组织可以建立红十字会，作为地方红十字会的基层组织。
明示主体的整句选择办理
-/
def check_b65dfe32da79_9 : Rule :=
  ⟨"乡镇（街道）、村（社区）和学校、医疗机构等企业事业单位以及其他组织", "乡镇（街道）、村（社区）和学校、医疗机构等企业事业单位以及其他组织", "", "建立红十字会，作为地方红十字会的基层组织", .choice⟩
theorem rule_b65dfe32da79_9 (e : Evidence) :
    review check_b65dfe32da79_9 e = outcome check_b65dfe32da79_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b65dfe32da79_9.context = .yes ∧ e.party check_b65dfe32da79_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b65dfe32da79_9.action = .yes ∧ qualification check_b65dfe32da79_9 e = .yes :=
  review_iff check_b65dfe32da79_9 e
example : tests check_b65dfe32da79_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第三十一条（节选）　承担职业病康复的医疗卫生机构应当根据职业病病人的病情，采取功能训练、心理干预、健康教育、合理营养等多学科综合干预措施，改善其机体功能，提高其生活质量。
明示主体的整句履行义务
-/
def check_c8722aaca1a0_31 : Rule :=
  ⟨"承担职业病康复的医疗卫生机构", "承担职业病康复的医疗卫生机构", "", "根据职业病病人的病情，采取功能训练、心理干预、健康教育、合理营养等多学科综合干预措施，改善其机体功能，提高其生活质量", .duty⟩
theorem rule_c8722aaca1a0_31 (e : Evidence) :
    review check_c8722aaca1a0_31 e = outcome check_c8722aaca1a0_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8722aaca1a0_31.context = .yes ∧ e.party check_c8722aaca1a0_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8722aaca1a0_31.action = .yes ∧ qualification check_c8722aaca1a0_31 e = .yes :=
  review_iff check_c8722aaca1a0_31 e
example : tests check_c8722aaca1a0_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第七条（节选）　省高速公路管理机构、高速交警机构应当加强巡查，保障高速公路的安全畅通。
明示主体的整句履行义务
-/
def check_c88e4faede7c_7 : Rule :=
  ⟨"省高速公路管理机构、高速交警机构", "省高速公路管理机构、高速交警机构", "", "加强巡查，保障高速公路的安全畅通", .duty⟩
theorem rule_c88e4faede7c_7 (e : Evidence) :
    review check_c88e4faede7c_7 e = outcome check_c88e4faede7c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c88e4faede7c_7.context = .yes ∧ e.party check_c88e4faede7c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c88e4faede7c_7.action = .yes ∧ qualification check_c88e4faede7c_7 e = .yes :=
  review_iff check_c88e4faede7c_7 e
example : tests check_c88e4faede7c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
