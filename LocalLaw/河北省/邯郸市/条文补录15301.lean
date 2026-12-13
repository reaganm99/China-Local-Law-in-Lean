import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第三条（节选）　市公安部门应当设立专门机构具体负责养犬登记、犬只经营活动备案、犬只留滞场所管理、查处违法养犬行为、捕捉疫犬、流浪犬、无证犬等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4695495632b4_3 : Rule :=
  ⟨"市公安部门", "市公安部门", "", "设立专门机构具体负责养犬登记、犬只经营活动备案、犬只留滞场所管理、查处违法养犬行为、捕捉疫犬、流浪犬、无证犬等工作", .duty⟩
theorem rule_4695495632b4_3 (e : Evidence) :
    review check_4695495632b4_3 e = outcome check_4695495632b4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4695495632b4_3.context = .yes ∧ e.party check_4695495632b4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4695495632b4_3.action = .yes ∧ qualification check_4695495632b4_3 e = .yes :=
  review_iff check_4695495632b4_3 e
example : tests check_4695495632b4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第四条（节选）　乡（镇）人民政府以及街道办事处应当配合有关行政管理部门做好本辖区的犬只管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4695495632b4_4 : Rule :=
  ⟨"乡（镇）人民政府以及街道办事处", "乡（镇）人民政府以及街道办事处", "", "配合有关行政管理部门做好本辖区的犬只管理工作", .duty⟩
theorem rule_4695495632b4_4 (e : Evidence) :
    review check_4695495632b4_4 e = outcome check_4695495632b4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4695495632b4_4.context = .yes ∧ e.party check_4695495632b4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4695495632b4_4.action = .yes ∧ qualification check_4695495632b4_4 e = .yes :=
  review_iff check_4695495632b4_4 e
example : tests check_4695495632b4_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第九条（节选）　规定本市行政区域内特别重大事项的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_578ea3df8164_9 : Rule :=
  ⟨"规定本市行政区域内特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_578ea3df8164_9 (e : Evidence) :
    review check_578ea3df8164_9 e = outcome check_578ea3df8164_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_578ea3df8164_9.context = .yes ∧ e.party check_578ea3df8164_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_578ea3df8164_9.action = .yes ∧ qualification check_578ea3df8164_9 e = .yes :=
  review_iff check_578ea3df8164_9 e
example : tests check_578ea3df8164_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第十五条（节选）　园区开发、大型住宅小区建设以及新建、改建、扩建机场、火车站、长途汽车客运站、轨道交通、旅游景点、大型商业、娱乐、文化、教育、体育、医疗等公共设施，以及物流、仓储等物流集散场所时，应当进行交通影响评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff77a28c0f33_15 : Rule :=
  ⟨"园区开发、大型住宅小区建设以及新建、改建、扩建机场、火车站、长途汽车客运站、轨道交通、旅游景点、大型商业、娱乐、文化、教育、体育、医疗等公共设施，以及物流、仓储等物流集散场所时，", "本分句依上下文确定的适用主体", "", "进行交通影响评价", .duty⟩
theorem rule_ff77a28c0f33_15 (e : Evidence) :
    review check_ff77a28c0f33_15 e = outcome check_ff77a28c0f33_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff77a28c0f33_15.context = .yes ∧ e.party check_ff77a28c0f33_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff77a28c0f33_15.action = .yes ∧ qualification check_ff77a28c0f33_15 e = .yes :=
  review_iff check_ff77a28c0f33_15 e
example : tests check_ff77a28c0f33_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第十一条（节选）　对城市排水设施造成危害时，应当立即停止施工，采取补救措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b6fa0ff1c522_11 : Rule :=
  ⟨"对城市排水设施造成危害时，", "本分句依上下文确定的适用主体", "立即", "停止施工，采取补救措施", .duty⟩
theorem rule_b6fa0ff1c522_11 (e : Evidence) :
    review check_b6fa0ff1c522_11 e = outcome check_b6fa0ff1c522_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6fa0ff1c522_11.context = .yes ∧ e.party check_b6fa0ff1c522_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6fa0ff1c522_11.action = .yes ∧ qualification check_b6fa0ff1c522_11 e = .yes :=
  review_iff check_b6fa0ff1c522_11 e
example : tests check_b6fa0ff1c522_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第二十九条（节选）　实施开放空间更新的，应当有机串联城市绿地、水系与慢行交通系统，鼓励统筹沿线文化、产业、生态资源，协同城市生态修复、环境治理、防洪建设等工程，综合考虑市民休闲与生物栖息需求，完善生态服务功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6e7ba13f4f1d_29 : Rule :=
  ⟨"实施开放空间更新的，", "本分句依上下文确定的适用主体", "", "有机串联城市绿地、水系与慢行交通系统，鼓励统筹沿线文化、产业、生态资源，协同城市生态修复、环境治理、防洪建设等工程，综合考虑市民休闲与生物栖息需求，完善生态服务功能", .duty⟩
theorem rule_6e7ba13f4f1d_29 (e : Evidence) :
    review check_6e7ba13f4f1d_29 e = outcome check_6e7ba13f4f1d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e7ba13f4f1d_29.context = .yes ∧ e.party check_6e7ba13f4f1d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e7ba13f4f1d_29.action = .yes ∧ qualification check_6e7ba13f4f1d_29 e = .yes :=
  review_iff check_6e7ba13f4f1d_29 e
example : tests check_6e7ba13f4f1d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第十一条（节选）　市、县（市、区）人民政府应当保障妇女享有平等的就业机会和劳动权利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5fa0ed35a9c_11 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "保障妇女享有平等的就业机会和劳动权利", .duty⟩
theorem rule_b5fa0ed35a9c_11 (e : Evidence) :
    review check_b5fa0ed35a9c_11 e = outcome check_b5fa0ed35a9c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5fa0ed35a9c_11.context = .yes ∧ e.party check_b5fa0ed35a9c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5fa0ed35a9c_11.action = .yes ∧ qualification check_b5fa0ed35a9c_11 e = .yes :=
  review_iff check_b5fa0ed35a9c_11 e
example : tests check_b5fa0ed35a9c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第十六条（节选）　市、县（市、区）人民政府应当采取措施预防人口出生缺陷，逐步实现免费提供婚前医学检查服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5fa0ed35a9c_16 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "采取措施预防人口出生缺陷，逐步实现免费提供婚前医学检查服务", .duty⟩
theorem rule_b5fa0ed35a9c_16 (e : Evidence) :
    review check_b5fa0ed35a9c_16 e = outcome check_b5fa0ed35a9c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5fa0ed35a9c_16.context = .yes ∧ e.party check_b5fa0ed35a9c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5fa0ed35a9c_16.action = .yes ∧ qualification check_b5fa0ed35a9c_16 e = .yes :=
  review_iff check_b5fa0ed35a9c_16 e
example : tests check_b5fa0ed35a9c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第十八条（节选）　村民自治章程、村规民约，村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定，不得以妇女未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5fa0ed35a9c_18 : Rule :=
  ⟨"村民自治章程、村规民约，村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定，", "本分句依上下文确定的适用主体", "", "以妇女未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益", .ban⟩
theorem rule_b5fa0ed35a9c_18 (e : Evidence) :
    review check_b5fa0ed35a9c_18 e = outcome check_b5fa0ed35a9c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5fa0ed35a9c_18.context = .yes ∧ e.party check_b5fa0ed35a9c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5fa0ed35a9c_18.action = .yes ∧ qualification check_b5fa0ed35a9c_18 e = .yes :=
  review_iff check_b5fa0ed35a9c_18 e
example : tests check_b5fa0ed35a9c_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第十九条（节选）　中小学校、幼儿园应当在学生上学、放学、课间以及遇紧急情况需要疏散学生的时段，安排教职工引导学生有序通过校内易发生人群拥挤的通道，避免拥挤踩踏事故的发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a968ed3179a0_19 : Rule :=
  ⟨"中小学校、幼儿园", "本分句依上下文确定的适用主体", "", "在学生上学、放学、课间以及遇紧急情况需要疏散学生的时段，安排教职工引导学生有序通过校内易发生人群拥挤的通道，避免拥挤踩踏事故的发生", .duty⟩
theorem rule_a968ed3179a0_19 (e : Evidence) :
    review check_a968ed3179a0_19 e = outcome check_a968ed3179a0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a968ed3179a0_19.context = .yes ∧ e.party check_a968ed3179a0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a968ed3179a0_19.action = .yes ∧ qualification check_a968ed3179a0_19 e = .yes :=
  review_iff check_a968ed3179a0_19 e
example : tests check_a968ed3179a0_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第二十七条（节选）　城镇交通复杂路段的中小学校、幼儿园上学、放学期间，公安交通管理部门应当安排交警或者交通协管员，维护学校校门附近道路的交通秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a968ed3179a0_27 : Rule :=
  ⟨"城镇交通复杂路段的中小学校、幼儿园上学、放学期间", "公安交通管理部门", "", "安排交警或者交通协管员，维护学校校门附近道路的交通秩序", .duty⟩
theorem rule_a968ed3179a0_27 (e : Evidence) :
    review check_a968ed3179a0_27 e = outcome check_a968ed3179a0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a968ed3179a0_27.context = .yes ∧ e.party check_a968ed3179a0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a968ed3179a0_27.action = .yes ∧ qualification check_a968ed3179a0_27 e = .yes :=
  review_iff check_a968ed3179a0_27 e
example : tests check_a968ed3179a0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第十五条（节选）　居住证持有人在本市市区、本县（市）范围内居住地址发生变更的，应当持居住证和变动后的合法住所证明，到现居住地公安派出所或者受公安机关委托的社区服务机构办理变更手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a37607592b5_15 : Rule :=
  ⟨"居住证持有人在本市市区、本县（市）范围内居住地址发生变更的，", "本分句依上下文确定的适用主体", "", "持居住证和变动后的合法住所证明，到现居住地公安派出所或者受公安机关委托的社区服务机构办理变更手续", .duty⟩
theorem rule_6a37607592b5_15 (e : Evidence) :
    review check_6a37607592b5_15 e = outcome check_6a37607592b5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a37607592b5_15.context = .yes ∧ e.party check_6a37607592b5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a37607592b5_15.action = .yes ∧ qualification check_6a37607592b5_15 e = .yes :=
  review_iff check_6a37607592b5_15 e
example : tests check_6a37607592b5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第二十五条（节选）　依照本条例负责居住证持有人权益保障和服务管理工作的相关部门及其工作人员对在工作过程中获得的个人信息，应当予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a37607592b5_25 : Rule :=
  ⟨"依照本条例负责居住证持有人权益保障和服务管理工作的相关部门及其工作人员对在工作过程中获得的个人信息，", "本分句依上下文确定的适用主体", "", "予以保密", .duty⟩
theorem rule_6a37607592b5_25 (e : Evidence) :
    review check_6a37607592b5_25 e = outcome check_6a37607592b5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a37607592b5_25.context = .yes ∧ e.party check_6a37607592b5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a37607592b5_25.action = .yes ∧ qualification check_6a37607592b5_25 e = .yes :=
  review_iff check_6a37607592b5_25 e
example : tests check_6a37607592b5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第二十条（节选）　用于市政设施养护维修的专用车辆和机具应当按照规定喷涂公安机关交通管理部门备案的统一标志图案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5357dddde63f_20 : Rule :=
  ⟨"用于市政设施养护维修的专用车辆和机具", "本分句依上下文确定的适用主体", "", "按照规定喷涂公安机关交通管理部门备案的统一标志图案", .duty⟩
theorem rule_5357dddde63f_20 (e : Evidence) :
    review check_5357dddde63f_20 e = outcome check_5357dddde63f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5357dddde63f_20.context = .yes ∧ e.party check_5357dddde63f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5357dddde63f_20.action = .yes ∧ qualification check_5357dddde63f_20 e = .yes :=
  review_iff check_5357dddde63f_20 e
example : tests check_5357dddde63f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第四十条（节选）　城市道路范围内的地下管线突发事故，需要紧急抢修的，管线产权单位可以先行破路抢修，并且同时通知市政设施行政主管部门和公安交通管理部门，在二十四小时内按照规定补办城市道路挖掘手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5357dddde63f_40 : Rule :=
  ⟨"城市道路范围内的地下管线突发事故，需要紧急抢修的", "管线产权单位", "", "先行破路抢修，并且同时通知市政设施行政主管部门和公安交通管理部门，在二十四小时内按照规定补办城市道路挖掘手续", .choice⟩
theorem rule_5357dddde63f_40 (e : Evidence) :
    review check_5357dddde63f_40 e = outcome check_5357dddde63f_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_5357dddde63f_40.context = .yes ∧ e.party check_5357dddde63f_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5357dddde63f_40.action = .yes ∧ qualification check_5357dddde63f_40 e = .yes :=
  review_iff check_5357dddde63f_40 e
example : tests check_5357dddde63f_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第二十条（节选）　市、县级公安机关、人民检察院、人民法院等可以根据各自职责组织开展志愿服务活动，向未成年人开展法制宣传，培养未成年人自我保护的法律意识。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4b6f1ff7d0c_20 : Rule :=
  ⟨"市、县级公安机关、人民检察院、人民法院等", "本分句依上下文确定的适用主体", "", "根据各自职责组织开展志愿服务活动，向未成年人开展法制宣传，培养未成年人自我保护的法律意识", .choice⟩
theorem rule_b4b6f1ff7d0c_20 (e : Evidence) :
    review check_b4b6f1ff7d0c_20 e = outcome check_b4b6f1ff7d0c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4b6f1ff7d0c_20.context = .yes ∧ e.party check_b4b6f1ff7d0c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4b6f1ff7d0c_20.action = .yes ∧ qualification check_b4b6f1ff7d0c_20 e = .yes :=
  review_iff check_b4b6f1ff7d0c_20 e
example : tests check_b4b6f1ff7d0c_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第七条（节选）　对于可暂时保留的建筑物，使用单位要维持现状，不得擅自改造或者扩建。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57bc783eebab_7 : Rule :=
  ⟨"对于可暂时保留的建筑物，使用单位要维持现状，", "本分句依上下文确定的适用主体", "擅自", "改造或者扩建", .ban⟩
theorem rule_57bc783eebab_7 (e : Evidence) :
    review check_57bc783eebab_7 e = outcome check_57bc783eebab_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_57bc783eebab_7.context = .yes ∧ e.party check_57bc783eebab_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57bc783eebab_7.action = .yes ∧ qualification check_57bc783eebab_7 e = .yes :=
  review_iff check_57bc783eebab_7 e
example : tests check_57bc783eebab_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第十三条（节选）　市、县级气象主管机构应当加强对雷电灾害防御工作的管理，提高雷电灾害监测、预报以及风险评估能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1b305a135e4_13 : Rule :=
  ⟨"市、县级气象主管机构", "市、县级气象主管机构", "", "加强对雷电灾害防御工作的管理，提高雷电灾害监测、预报以及风险评估能力", .duty⟩
theorem rule_f1b305a135e4_13 (e : Evidence) :
    review check_f1b305a135e4_13 e = outcome check_f1b305a135e4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1b305a135e4_13.context = .yes ∧ e.party check_f1b305a135e4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1b305a135e4_13.action = .yes ∧ qualification check_f1b305a135e4_13 e = .yes :=
  review_iff check_f1b305a135e4_13 e
example : tests check_f1b305a135e4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第三十五条（节选）　用水单位应当按照水行政主管部门下达的年度用水指标用水；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0d16e0372f3_35 : Rule :=
  ⟨"用水单位", "用水单位", "", "按照水行政主管部门下达的年度用水指标用水", .duty⟩
theorem rule_f0d16e0372f3_35 (e : Evidence) :
    review check_f0d16e0372f3_35 e = outcome check_f0d16e0372f3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d16e0372f3_35.context = .yes ∧ e.party check_f0d16e0372f3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d16e0372f3_35.action = .yes ∧ qualification check_f0d16e0372f3_35 e = .yes :=
  review_iff check_f0d16e0372f3_35 e
example : tests check_f0d16e0372f3_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第十一条（节选）　公安派出所按照国务院公安部门相关规定，可以负责日常消防监督检查、消防宣传教育。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27c0784fdc5b_11 : Rule :=
  ⟨"公安派出所按照国务院公安部门相关规定，", "本分句依上下文确定的适用主体", "", "负责日常消防监督检查、消防宣传教育", .choice⟩
theorem rule_27c0784fdc5b_11 (e : Evidence) :
    review check_27c0784fdc5b_11 e = outcome check_27c0784fdc5b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_27c0784fdc5b_11.context = .yes ∧ e.party check_27c0784fdc5b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27c0784fdc5b_11.action = .yes ∧ qualification check_27c0784fdc5b_11 e = .yes :=
  review_iff check_27c0784fdc5b_11 e
example : tests check_27c0784fdc5b_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第四十三条（节选）　市、县级人民政府燃气行政主管部门应当会同自然资源和规划等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2e797ab5d2c_43 : Rule :=
  ⟨"市、县级人民政府燃气行政主管部门", "市、县级人民政府燃气行政主管部门", "", "会同自然资源和规划等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布", .duty⟩
theorem rule_d2e797ab5d2c_43 (e : Evidence) :
    review check_d2e797ab5d2c_43 e = outcome check_d2e797ab5d2c_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2e797ab5d2c_43.context = .yes ∧ e.party check_d2e797ab5d2c_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2e797ab5d2c_43.action = .yes ∧ qualification check_d2e797ab5d2c_43 e = .yes :=
  review_iff check_d2e797ab5d2c_43 e
example : tests check_d2e797ab5d2c_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第四十八条（节选）　燃气经营者在处理燃气安全紧急事故时，可以先进行抢险、抢修作业，后办理相关手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2e797ab5d2c_48 : Rule :=
  ⟨"燃气经营者在处理燃气安全紧急事故时，", "本分句依上下文确定的适用主体", "", "先进行抢险、抢修作业，后办理相关手续", .choice⟩
theorem rule_d2e797ab5d2c_48 (e : Evidence) :
    review check_d2e797ab5d2c_48 e = outcome check_d2e797ab5d2c_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2e797ab5d2c_48.context = .yes ∧ e.party check_d2e797ab5d2c_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2e797ab5d2c_48.action = .yes ∧ qualification check_d2e797ab5d2c_48 e = .yes :=
  review_iff check_d2e797ab5d2c_48 e
example : tests check_d2e797ab5d2c_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第十条（节选）　市、县、乡级人民政府及相关部门应当组织制定、实施健康教育与健康促进规划，建立健全健康教育与健康促进工作机制和网络，加强人才队伍建设，组织开展多种形式的健康教育活动，普及健康知识和技能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6106e8ddad70_10 : Rule :=
  ⟨"市、县、乡级人民政府及相关部门", "市、县、乡级人民政府及相关部门", "", "组织制定、实施健康教育与健康促进规划，建立健全健康教育与健康促进工作机制和网络，加强人才队伍建设，组织开展多种形式的健康教育活动，普及健康知识和技能", .duty⟩
theorem rule_6106e8ddad70_10 (e : Evidence) :
    review check_6106e8ddad70_10 e = outcome check_6106e8ddad70_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6106e8ddad70_10.context = .yes ∧ e.party check_6106e8ddad70_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6106e8ddad70_10.action = .yes ∧ qualification check_6106e8ddad70_10 e = .yes :=
  review_iff check_6106e8ddad70_10 e
example : tests check_6106e8ddad70_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第四条（节选）　磁州窑文化保护传承利用应当坚持政府主导、社会参与；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3dc80683c58_4 : Rule :=
  ⟨"磁州窑文化保护传承利用", "本分句依上下文确定的适用主体", "", "坚持政府主导、社会参与", .duty⟩
theorem rule_d3dc80683c58_4 (e : Evidence) :
    review check_d3dc80683c58_4 e = outcome check_d3dc80683c58_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3dc80683c58_4.context = .yes ∧ e.party check_d3dc80683c58_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3dc80683c58_4.action = .yes ∧ qualification check_d3dc80683c58_4 e = .yes :=
  review_iff check_d3dc80683c58_4 e
example : tests check_d3dc80683c58_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第十五条（节选）　市和县（市、区）人民政府应当设立职业教育校企合作发展专项资金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68c7473b2872_15 : Rule :=
  ⟨"市和县（市、区）人民政府", "市和县（市、区）人民政府", "", "设立职业教育校企合作发展专项资金", .duty⟩
theorem rule_68c7473b2872_15 (e : Evidence) :
    review check_68c7473b2872_15 e = outcome check_68c7473b2872_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_68c7473b2872_15.context = .yes ∧ e.party check_68c7473b2872_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68c7473b2872_15.action = .yes ∧ qualification check_68c7473b2872_15 e = .yes :=
  review_iff check_68c7473b2872_15 e
example : tests check_68c7473b2872_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第五条（节选）　市和县（市）、区防汛指挥机构应当根据防汛抗洪需要，结合本行政区域和流域范围划分防汛抗洪责任区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2870ed6439a8_5 : Rule :=
  ⟨"市和县（市）、区防汛指挥机构", "市和县（市）、区防汛指挥机构", "", "根据防汛抗洪需要，结合本行政区域和流域范围划分防汛抗洪责任区", .duty⟩
theorem rule_2870ed6439a8_5 (e : Evidence) :
    review check_2870ed6439a8_5 e = outcome check_2870ed6439a8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2870ed6439a8_5.context = .yes ∧ e.party check_2870ed6439a8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2870ed6439a8_5.action = .yes ∧ qualification check_2870ed6439a8_5 e = .yes :=
  review_iff check_2870ed6439a8_5 e
example : tests check_2870ed6439a8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第十五条（节选）　金融、建筑、税务、司法、工商、医药等行业和领域应当以本行业和领域的执法人员为职务犯罪的重点预防对象，做到严格要求、严格教育、严格管理、严格监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6cfcb8bb40d_15 : Rule :=
  ⟨"金融、建筑、税务、司法、工商、医药等行业和领域", "本分句依上下文确定的适用主体", "", "以本行业和领域的执法人员为职务犯罪的重点预防对象，做到严格要求、严格教育、严格管理、严格监督", .duty⟩
theorem rule_a6cfcb8bb40d_15 (e : Evidence) :
    review check_a6cfcb8bb40d_15 e = outcome check_a6cfcb8bb40d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6cfcb8bb40d_15.context = .yes ∧ e.party check_a6cfcb8bb40d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6cfcb8bb40d_15.action = .yes ∧ qualification check_a6cfcb8bb40d_15 e = .yes :=
  review_iff check_a6cfcb8bb40d_15 e
example : tests check_a6cfcb8bb40d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
