import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第三十三条（节选）　司法行政部门应当合理统筹行政检查工作，推行多个行政机关同一时间、针对同一执法对象开展联合检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d487ee24f5d7_33 : Rule :=
  ⟨"司法行政部门", "司法行政部门", "", "合理统筹行政检查工作，推行多个行政机关同一时间、针对同一执法对象开展联合检查", .duty⟩
theorem rule_d487ee24f5d7_33 (e : Evidence) :
    review check_d487ee24f5d7_33 e = outcome check_d487ee24f5d7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d487ee24f5d7_33.context = .yes ∧ e.party check_d487ee24f5d7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d487ee24f5d7_33.action = .yes ∧ qualification check_d487ee24f5d7_33 e = .yes :=
  review_iff check_d487ee24f5d7_33 e
example : tests check_d487ee24f5d7_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第九条（节选）　公安机关、城市管理、农业农村等部门应当公布举报电话，及时处理投诉和举报，将处理情况告知投诉人或者举报人，并对投诉人或者举报人的信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d62ee5de5ed7_9 : Rule :=
  ⟨"公安机关、城市管理、农业农村等部门", "公安机关、城市管理、农业农村等部门", "", "公布举报电话，及时处理投诉和举报，将处理情况告知投诉人或者举报人，并对投诉人或者举报人的信息予以保密", .duty⟩
theorem rule_d62ee5de5ed7_9 (e : Evidence) :
    review check_d62ee5de5ed7_9 e = outcome check_d62ee5de5ed7_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d62ee5de5ed7_9.context = .yes ∧ e.party check_d62ee5de5ed7_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d62ee5de5ed7_9.action = .yes ∧ qualification check_d62ee5de5ed7_9 e = .yes :=
  review_iff check_d62ee5de5ed7_9 e
example : tests check_d62ee5de5ed7_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第三十二条（节选）　任何组织和个人发现流浪犬，可以将其送至犬只收容场所或者向公安机关报告。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d62ee5de5ed7_32 : Rule :=
  ⟨"任何组织和个人发现流浪犬，", "本分句依上下文确定的适用主体", "", "将其送至犬只收容场所或者向公安机关报告", .choice⟩
theorem rule_d62ee5de5ed7_32 (e : Evidence) :
    review check_d62ee5de5ed7_32 e = outcome check_d62ee5de5ed7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d62ee5de5ed7_32.context = .yes ∧ e.party check_d62ee5de5ed7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d62ee5de5ed7_32.action = .yes ∧ qualification check_d62ee5de5ed7_32 e = .yes :=
  review_iff check_d62ee5de5ed7_32 e
example : tests check_d62ee5de5ed7_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第五十八条（节选）　经市人民代表大会及其常务委员会通过的地方性法规，应当自通过之日起及时将地方性法规文本及说明报请自治区人民代表大会常务委员会批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44fe35306cd6_58 : Rule :=
  ⟨"经市人民代表大会及其常务委员会通过的地方性法规，", "本分句依上下文确定的适用主体", "", "自通过之日起及时将地方性法规文本及说明报请自治区人民代表大会常务委员会批准", .duty⟩
theorem rule_44fe35306cd6_58 (e : Evidence) :
    review check_44fe35306cd6_58 e = outcome check_44fe35306cd6_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_44fe35306cd6_58.context = .yes ∧ e.party check_44fe35306cd6_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44fe35306cd6_58.action = .yes ∧ qualification check_44fe35306cd6_58 e = .yes :=
  review_iff check_44fe35306cd6_58 e
example : tests check_44fe35306cd6_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第十九条（节选）　已经坍塌、散落的历史建筑的构件及非古村落内尚存的零星古建筑，经文化、文物行政主管部门同意，可以迁移到古村落中实施保护。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_726544264685_19 : Rule :=
  ⟨"已经坍塌、散落的历史建筑的构件及非古村落内尚存的零星古建筑，经文化、文物行政主管部门同意，", "本分句依上下文确定的适用主体", "", "迁移到古村落中实施保护", .choice⟩
theorem rule_726544264685_19 (e : Evidence) :
    review check_726544264685_19 e = outcome check_726544264685_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_726544264685_19.context = .yes ∧ e.party check_726544264685_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_726544264685_19.action = .yes ∧ qualification check_726544264685_19 e = .yes :=
  review_iff check_726544264685_19 e
example : tests check_726544264685_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第三十五条（节选）　对位于城市历史城区、主次干道交叉口和城市广场周边的建筑物、构筑物，自然资源行政主管部门在建设工程规划设计条件及其附图中，应当根据周边环境和建筑风格一并对其外立面造型、色彩和灯饰、户外广告、牌匾的设置等提出明确规划要求，并按规划要求予以审批。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7117aa80d4e_35 : Rule :=
  ⟨"对位于城市历史城区、主次干道交叉口和城市广场周边的建筑物、构筑物，自然资源行政主管部门在建设工程规划设计条件及其附图中，", "本分句依上下文确定的适用主体", "", "根据周边环境和建筑风格一并对其外立面造型、色彩和灯饰、户外广告、牌匾的设置等提出明确规划要求，并按规划要求予以审批", .duty⟩
theorem rule_e7117aa80d4e_35 (e : Evidence) :
    review check_e7117aa80d4e_35 e = outcome check_e7117aa80d4e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7117aa80d4e_35.context = .yes ∧ e.party check_e7117aa80d4e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7117aa80d4e_35.action = .yes ∧ qualification check_e7117aa80d4e_35 e = .yes :=
  review_iff check_e7117aa80d4e_35 e
example : tests check_e7117aa80d4e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第十三条（节选）　建设供水工程应当同步建设消火栓、消防控制阀门等消防供水设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dca7e863091_13 : Rule :=
  ⟨"建设供水工程", "本分句依上下文确定的适用主体", "同步", "建设消火栓、消防控制阀门等消防供水设施", .duty⟩
theorem rule_5dca7e863091_13 (e : Evidence) :
    review check_5dca7e863091_13 e = outcome check_5dca7e863091_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dca7e863091_13.context = .yes ∧ e.party check_5dca7e863091_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dca7e863091_13.action = .yes ∧ qualification check_5dca7e863091_13 e = .yes :=
  review_iff check_5dca7e863091_13 e
example : tests check_5dca7e863091_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第十七条（节选）　对依法举行的集会、游行、示威，主管机关应当派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ea976024e74_17 : Rule :=
  ⟨"对依法举行的集会、游行、示威", "主管机关", "", "派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行", .duty⟩
theorem rule_4ea976024e74_17 (e : Evidence) :
    review check_4ea976024e74_17 e = outcome check_4ea976024e74_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ea976024e74_17.context = .yes ∧ e.party check_4ea976024e74_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ea976024e74_17.action = .yes ∧ qualification check_4ea976024e74_17 e = .yes :=
  review_iff check_4ea976024e74_17 e
example : tests check_4ea976024e74_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第二十七条（节选）　机关、团体、部队、院校、企事业单位、其他组织及个体工商户的名称、字号、标志等牌匾标识，应当按照本市牌匾标识设置规范规定的位置、体量、数量等要求设置，与周围景观相协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd5b83cfad63_27 : Rule :=
  ⟨"机关、团体、部队、院校、企事业单位、其他组织及个体工商户的名称、字号、标志等牌匾标识，", "本分句依上下文确定的适用主体", "", "按照本市牌匾标识设置规范规定的位置、体量、数量等要求设置，与周围景观相协调", .duty⟩
theorem rule_bd5b83cfad63_27 (e : Evidence) :
    review check_bd5b83cfad63_27 e = outcome check_bd5b83cfad63_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd5b83cfad63_27.context = .yes ∧ e.party check_bd5b83cfad63_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd5b83cfad63_27.action = .yes ∧ qualification check_bd5b83cfad63_27 e = .yes :=
  review_iff check_bd5b83cfad63_27 e
example : tests check_bd5b83cfad63_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第三十二条（节选）　政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等应当发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f8c9b50beff_32 : Rule :=
  ⟨"政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等", "本分句依上下文确定的适用主体", "", "发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务", .duty⟩
theorem rule_4f8c9b50beff_32 (e : Evidence) :
    review check_4f8c9b50beff_32 e = outcome check_4f8c9b50beff_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f8c9b50beff_32.context = .yes ∧ e.party check_4f8c9b50beff_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f8c9b50beff_32.action = .yes ∧ qualification check_4f8c9b50beff_32 e = .yes :=
  review_iff check_4f8c9b50beff_32 e
example : tests check_4f8c9b50beff_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第二十四条（节选）　海绵设施运行维护责任人应当在城市雨水行泄通道、易发内涝路段、下穿隧道等已建海绵设施的公共区域设置警示标识、监测预警装置，制定应急处理预案，对海绵设施和配套监测设施采取相应保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4b7430b8971_24 : Rule :=
  ⟨"海绵设施运行维护责任人", "海绵设施运行维护责任人", "", "在城市雨水行泄通道、易发内涝路段、下穿隧道等已建海绵设施的公共区域设置警示标识、监测预警装置，制定应急处理预案，对海绵设施和配套监测设施采取相应保护措施", .duty⟩
theorem rule_f4b7430b8971_24 (e : Evidence) :
    review check_f4b7430b8971_24 e = outcome check_f4b7430b8971_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4b7430b8971_24.context = .yes ∧ e.party check_f4b7430b8971_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4b7430b8971_24.action = .yes ∧ qualification check_f4b7430b8971_24 e = .yes :=
  review_iff check_f4b7430b8971_24 e
example : tests check_f4b7430b8971_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第二十三条（节选）　市、县（区）人民政府应当坚持生态效益、经济效益与社会效益相结合，科学发展特色林果、沙生药材等经济林木，促进乡村增绿，农牧民增收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4e2300e5ea0_23 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "坚持生态效益、经济效益与社会效益相结合，科学发展特色林果、沙生药材等经济林木，促进乡村增绿，农牧民增收", .duty⟩
theorem rule_e4e2300e5ea0_23 (e : Evidence) :
    review check_e4e2300e5ea0_23 e = outcome check_e4e2300e5ea0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4e2300e5ea0_23.context = .yes ∧ e.party check_e4e2300e5ea0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4e2300e5ea0_23.action = .yes ∧ qualification check_e4e2300e5ea0_23 e = .yes :=
  review_iff check_e4e2300e5ea0_23 e
example : tests check_e4e2300e5ea0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第十六条（节选）　老城区核心保护区内，除执行公务的公安、消防车辆以及救护、环卫、殡葬等车辆外，其他机动车辆未经老城区保护机构批准不得进入；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f03be32c6508_16 : Rule :=
  ⟨"老城区核心保护区内，除执行公务的公安、消防车辆以及救护、环卫、殡葬等车辆外，其他机动车辆未经老城区保护机构批准", "本分句依上下文确定的适用主体", "", "进入", .ban⟩
theorem rule_f03be32c6508_16 (e : Evidence) :
    review check_f03be32c6508_16 e = outcome check_f03be32c6508_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f03be32c6508_16.context = .yes ∧ e.party check_f03be32c6508_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f03be32c6508_16.action = .yes ∧ qualification check_f03be32c6508_16 e = .yes :=
  review_iff check_f03be32c6508_16 e
example : tests check_f03be32c6508_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
