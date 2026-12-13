import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第五十六条（节选）　县级以上人民政府应当统筹规划、建设、管护城乡公共基础设施和新型基础设施，有序推动农村公路建设、养护和安全保障能力提升，实施农村供水保障工程和农村电网巩固提升工程，推进农村分布式光伏、生物质能等清洁能源建设，推动农村千兆光网、新一代移动通信、移动物联网建设满足发展需要，完善偏远农村、农场、林场、边防地带等区域网络覆盖，加快推进农村应急广播主动发布终端建设，有序推进城乡基础设施互联互通，普惠共享。
同一主体整组行为的履行义务
-/
def check_2774f6746c99_56 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "统筹规划、建设、管护城乡公共基础设施和新型基础设施，有序推动农村公路建设、养护和安全保障能力提升，实施农村供水保障工程和农村电网巩固提升工程，推进农村分布式光伏、生物质能等清洁能源建设，推动农村千兆光网、新一代移动通信、移动物联网建设满足发展需要，完善偏远农村、农场、林场、边防地带等区域网络覆盖，加快推进农村应急广播主动发布终端建设，有序推进城乡基础设施互联互通，普惠共享", .duty⟩
theorem rule_2774f6746c99_56 (e : Evidence) :
    review check_2774f6746c99_56 e = outcome check_2774f6746c99_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_2774f6746c99_56.context = .yes ∧ e.party check_2774f6746c99_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2774f6746c99_56.action = .yes ∧ qualification check_2774f6746c99_56 e = .yes :=
  review_iff check_2774f6746c99_56 e
example : tests check_2774f6746c99_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第二十条（节选）　森林防火期内，进入森林防火区进行生产、建设、勘探的单位和个人，应当与当地林业主管部门签订森林防火责任书，确定责任人和责任区，配备森林防火设施，加强森林防火安全防范，并接受当地林业主管部门的监督管理。
同一主体整组行为的履行义务
-/
def check_ca5fde6b4452_20 : Rule :=
  ⟨"森林防火期内", "进入森林防火区进行生产、建设、勘探的单位和个人", "", "与当地林业主管部门签订森林防火责任书，确定责任人和责任区，配备森林防火设施，加强森林防火安全防范，并接受当地林业主管部门的监督管理", .duty⟩
theorem rule_ca5fde6b4452_20 (e : Evidence) :
    review check_ca5fde6b4452_20 e = outcome check_ca5fde6b4452_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca5fde6b4452_20.context = .yes ∧ e.party check_ca5fde6b4452_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca5fde6b4452_20.action = .yes ∧ qualification check_ca5fde6b4452_20 e = .yes :=
  review_iff check_ca5fde6b4452_20 e
example : tests check_ca5fde6b4452_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第六条（节选）　根据中国和俄罗斯两国政府签定的双边协议，并经公安部批准，省及边境地区市、县公安机关可以同俄罗斯远东地区禁毒执法机关开展边境禁毒查缉、协查、协作，定期交流情报信息。
同一主体整组行为的选择办理
-/
def check_f2c9fc2b78f2_6 : Rule :=
  ⟨"根据中国和俄罗斯两国政府签定的双边协议，并经公安部批准", "省及边境地区市、县公安机关", "", "同俄罗斯远东地区禁毒执法机关开展边境禁毒查缉、协查、协作，定期交流情报信息", .choice⟩
theorem rule_f2c9fc2b78f2_6 (e : Evidence) :
    review check_f2c9fc2b78f2_6 e = outcome check_f2c9fc2b78f2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2c9fc2b78f2_6.context = .yes ∧ e.party check_f2c9fc2b78f2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2c9fc2b78f2_6.action = .yes ∧ qualification check_f2c9fc2b78f2_6 e = .yes :=
  review_iff check_f2c9fc2b78f2_6 e
example : tests check_f2c9fc2b78f2_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第十三条（节选）　机场、车站、影剧院、商业街区、广场、公园、风景名胜区等公共场所的经营者、管理者，应当配合公安机关和禁毒公益组织开展禁毒宣传活动。
同一主体整组行为的履行义务
-/
def check_f2c9fc2b78f2_13 : Rule :=
  ⟨"本条适用范围与共同条件", "机场、车站、影剧院、商业街区、广场、公园、风景名胜区等公共场所的经营者、管理者", "", "配合公安机关和禁毒公益组织开展禁毒宣传活动", .duty⟩
theorem rule_f2c9fc2b78f2_13 (e : Evidence) :
    review check_f2c9fc2b78f2_13 e = outcome check_f2c9fc2b78f2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2c9fc2b78f2_13.context = .yes ∧ e.party check_f2c9fc2b78f2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2c9fc2b78f2_13.action = .yes ∧ qualification check_f2c9fc2b78f2_13 e = .yes :=
  review_iff check_f2c9fc2b78f2_13 e
example : tests check_f2c9fc2b78f2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第十四条（节选）　居民委员会、村民委员会应当加强对涉毒人员家庭中未成年人的关心和帮助。
同一主体整组行为的履行义务
-/
def check_f2c9fc2b78f2_14 : Rule :=
  ⟨"本条适用范围与共同条件", "居民委员会、村民委员会", "", "加强对涉毒人员家庭中未成年人的关心和帮助", .duty⟩
theorem rule_f2c9fc2b78f2_14 (e : Evidence) :
    review check_f2c9fc2b78f2_14 e = outcome check_f2c9fc2b78f2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2c9fc2b78f2_14.context = .yes ∧ e.party check_f2c9fc2b78f2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2c9fc2b78f2_14.action = .yes ∧ qualification check_f2c9fc2b78f2_14 e = .yes :=
  review_iff check_f2c9fc2b78f2_14 e
example : tests check_f2c9fc2b78f2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第三十二条（节选）　对于吸毒成瘾严重，通过社区戒毒难以戒除毒瘾的人员，市、县级人民政府公安机关可以直接作出强制隔离戒毒决定。
同一主体整组行为的选择办理
-/
def check_f2c9fc2b78f2_32 : Rule :=
  ⟨"对于吸毒成瘾严重，通过社区戒毒难以戒除毒瘾的人员", "市、县级人民政府公安机关", "", "直接作出强制隔离戒毒决定", .choice⟩
theorem rule_f2c9fc2b78f2_32 (e : Evidence) :
    review check_f2c9fc2b78f2_32 e = outcome check_f2c9fc2b78f2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2c9fc2b78f2_32.context = .yes ∧ e.party check_f2c9fc2b78f2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2c9fc2b78f2_32.action = .yes ∧ qualification check_f2c9fc2b78f2_32 e = .yes :=
  review_iff check_f2c9fc2b78f2_32 e
example : tests check_f2c9fc2b78f2_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第四十一条（节选）　有关单位和个人应当服从县级以上人民政府的统一指挥和调度，配合采取应急处置措施，协助维护粮食市场秩序，落实应急任务。
同一主体整组行为的履行义务
-/
def check_7a7488f3677f_41 : Rule :=
  ⟨"本条适用范围与共同条件", "有关单位和个人", "", "服从县级以上人民政府的统一指挥和调度，配合采取应急处置措施，协助维护粮食市场秩序，落实应急任务", .duty⟩
theorem rule_7a7488f3677f_41 (e : Evidence) :
    review check_7a7488f3677f_41 e = outcome check_7a7488f3677f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a7488f3677f_41.context = .yes ∧ e.party check_7a7488f3677f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a7488f3677f_41.action = .yes ∧ qualification check_7a7488f3677f_41 e = .yes :=
  review_iff check_7a7488f3677f_41 e
example : tests check_7a7488f3677f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第十条（节选）　交通运输、住房和城乡建设、公安机关交通管理等部门应当依据各自职责保证交通标志、标线、信号灯、照明及其他交通安全设施符合相关技术标准。
同一主体整组行为的履行义务
-/
def check_d3f68cd1e21b_10 : Rule :=
  ⟨"本条适用范围与共同条件", "交通运输、住房和城乡建设、公安机关交通管理等部门", "", "依据各自职责保证交通标志、标线、信号灯、照明及其他交通安全设施符合相关技术标准", .duty⟩
theorem rule_d3f68cd1e21b_10 (e : Evidence) :
    review check_d3f68cd1e21b_10 e = outcome check_d3f68cd1e21b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_10.context = .yes ∧ e.party check_d3f68cd1e21b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_10.action = .yes ∧ qualification check_d3f68cd1e21b_10 e = .yes :=
  review_iff check_d3f68cd1e21b_10 e
example : tests check_d3f68cd1e21b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第四十八条（节选）　道路或者交通设施养护部门、管理部门应当在交通事故频发或者存在交通安全隐患的路段，完善交通标志、标线、信号灯等安全防护设施。
同一主体整组行为的履行义务
-/
def check_d3f68cd1e21b_48 : Rule :=
  ⟨"本条适用范围与共同条件", "道路或者交通设施养护部门、管理部门", "", "在交通事故频发或者存在交通安全隐患的路段，完善交通标志、标线、信号灯等安全防护设施", .duty⟩
theorem rule_d3f68cd1e21b_48 (e : Evidence) :
    review check_d3f68cd1e21b_48 e = outcome check_d3f68cd1e21b_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_48.context = .yes ∧ e.party check_d3f68cd1e21b_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_48.action = .yes ∧ qualification check_d3f68cd1e21b_48 e = .yes :=
  review_iff check_d3f68cd1e21b_48 e
example : tests check_d3f68cd1e21b_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第十九条（节选）　县级以上人民政府及其有关主管部门应当采取政策和资金扶持、科研立项等多种形式，支持有关科学研究机构因物种保护目的人工繁育省重点保护野生动物。
同一主体整组行为的履行义务
-/
def check_1ee7c0d77968_19 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关主管部门", "", "采取政策和资金扶持、科研立项等多种形式，支持有关科学研究机构因物种保护目的人工繁育省重点保护野生动物", .duty⟩
theorem rule_1ee7c0d77968_19 (e : Evidence) :
    review check_1ee7c0d77968_19 e = outcome check_1ee7c0d77968_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee7c0d77968_19.context = .yes ∧ e.party check_1ee7c0d77968_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee7c0d77968_19.action = .yes ∧ qualification check_1ee7c0d77968_19 e = .yes :=
  review_iff check_1ee7c0d77968_19 e
example : tests check_1ee7c0d77968_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
