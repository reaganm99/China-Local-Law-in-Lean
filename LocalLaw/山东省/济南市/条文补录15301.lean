import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第二条（节选）　市人民代表大会常务委员会（以下简称市人大常委会）讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、根本性、长远性的事项，关系改革发展稳定大局、人民群众切身利益和社会普遍关注的重大事项，以及其他为履行法定职权应当作出决定的重大事项，适用本规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7862a613140_2 : Rule :=
  ⟨"市人民代表大会常务委员会（以下简称市人大常委会）讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、根本性、长远性的事项，关系改革发展稳定大局、人民群众切身利益和社会普遍关注的重大事项，以及其他为履行法定职权", "本分句依上下文确定的适用主体", "", "作出决定的重大事项，适用本规定", .duty⟩
theorem rule_a7862a613140_2 (e : Evidence) :
    review check_a7862a613140_2 e = outcome check_a7862a613140_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7862a613140_2.context = .yes ∧ e.party check_a7862a613140_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7862a613140_2.action = .yes ∧ qualification check_a7862a613140_2 e = .yes :=
  review_iff check_a7862a613140_2 e
example : tests check_a7862a613140_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第十六条（节选）　市人大常委会讨论、决定重大事项的重要分歧意见，或者涉及重大体制和重大政策调整的决议、决定草案，应当通过市人大常委会党组及时向市委请示报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7862a613140_16 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项的重要分歧意见，或者涉及重大体制和重大政策调整的决议、决定草案，", "本分句依上下文确定的适用主体", "", "通过市人大常委会党组及时向市委请示报告", .duty⟩
theorem rule_a7862a613140_16 (e : Evidence) :
    review check_a7862a613140_16 e = outcome check_a7862a613140_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7862a613140_16.context = .yes ∧ e.party check_a7862a613140_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7862a613140_16.action = .yes ∧ qualification check_a7862a613140_16 e = .yes :=
  review_iff check_a7862a613140_16 e
example : tests check_a7862a613140_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第二十四条（节选）　社区应当设立老年人需要的生活、文化、体育、医疗、护理和康复等服务项目，协助有关部门组织社区志愿者为老年人服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7c6648bb08a_24 : Rule :=
  ⟨"社区", "本分句依上下文确定的适用主体", "", "设立老年人需要的生活、文化、体育、医疗、护理和康复等服务项目，协助有关部门组织社区志愿者为老年人服务", .duty⟩
theorem rule_a7c6648bb08a_24 (e : Evidence) :
    review check_a7c6648bb08a_24 e = outcome check_a7c6648bb08a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7c6648bb08a_24.context = .yes ∧ e.party check_a7c6648bb08a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7c6648bb08a_24.action = .yes ∧ qualification check_a7c6648bb08a_24 e = .yes :=
  review_iff check_a7c6648bb08a_24 e
example : tests check_a7c6648bb08a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第七条（节选）　市、县自然资源和规划部门应当会同住房和城乡建设、公安机关交通管理等部门组织编制停车专项规划，报同级人民政府批准后实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_097c51d32d21_7 : Rule :=
  ⟨"市、县自然资源和规划部门", "市、县自然资源和规划部门", "", "会同住房和城乡建设、公安机关交通管理等部门组织编制停车专项规划，报同级人民政府批准后实施", .duty⟩
theorem rule_097c51d32d21_7 (e : Evidence) :
    review check_097c51d32d21_7 e = outcome check_097c51d32d21_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_097c51d32d21_7.context = .yes ∧ e.party check_097c51d32d21_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_097c51d32d21_7.action = .yes ∧ qualification check_097c51d32d21_7 e = .yes :=
  review_iff check_097c51d32d21_7 e
example : tests check_097c51d32d21_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第十二条（节选）　为保障依法举行的游行队伍的行进，负责维持交通秩序的人民警察可以临时变通执行交通规则的有关规定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e679374f2202_12 : Rule :=
  ⟨"为保障依法举行的游行队伍的行进，负责维持交通秩序的人民警察", "本分句依上下文确定的适用主体", "", "临时变通执行交通规则的有关规定", .choice⟩
theorem rule_e679374f2202_12 (e : Evidence) :
    review check_e679374f2202_12 e = outcome check_e679374f2202_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e679374f2202_12.context = .yes ∧ e.party check_e679374f2202_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e679374f2202_12.action = .yes ∧ qualification check_e679374f2202_12 e = .yes :=
  review_iff check_e679374f2202_12 e
example : tests check_e679374f2202_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第十三条（节选）　农村公路应当由具有相应资质的设计单位进行设计；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52e8080f99df_13 : Rule :=
  ⟨"农村公路", "本分句依上下文确定的适用主体", "", "由具有相应资质的设计单位进行设计", .duty⟩
theorem rule_52e8080f99df_13 (e : Evidence) :
    review check_52e8080f99df_13 e = outcome check_52e8080f99df_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_52e8080f99df_13.context = .yes ∧ e.party check_52e8080f99df_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52e8080f99df_13.action = .yes ∧ qualification check_52e8080f99df_13 e = .yes :=
  review_iff check_52e8080f99df_13 e
example : tests check_52e8080f99df_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第三十六条（节选）　规划条件应当包括出让地块位置、范围、面积、坐标和标高；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e171b07aa5df_36 : Rule :=
  ⟨"规划条件", "本分句依上下文确定的适用主体", "", "包括出让地块位置、范围、面积、坐标和标高", .duty⟩
theorem rule_e171b07aa5df_36 (e : Evidence) :
    review check_e171b07aa5df_36 e = outcome check_e171b07aa5df_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e171b07aa5df_36.context = .yes ∧ e.party check_e171b07aa5df_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e171b07aa5df_36.action = .yes ∧ qualification check_e171b07aa5df_36 e = .yes :=
  review_iff check_e171b07aa5df_36 e
example : tests check_e171b07aa5df_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第三十六条（节选）　消防供水设施应当专用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9af1d8333214_36 : Rule :=
  ⟨"消防供水设施", "消防供水设施", "", "专用", .duty⟩
theorem rule_9af1d8333214_36 (e : Evidence) :
    review check_9af1d8333214_36 e = outcome check_9af1d8333214_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9af1d8333214_36.context = .yes ∧ e.party check_9af1d8333214_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9af1d8333214_36.action = .yes ∧ qualification check_9af1d8333214_36 e = .yes :=
  review_iff check_9af1d8333214_36 e
example : tests check_9af1d8333214_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第二十三条（节选）　实施公共服务设施更新改造的，应当完善公共医疗、全民健身、公共文化、绿地广场等设施，推进公共场所适老化、适儿化改造，加快无障碍设施建设改造，实施公共服务设施数字化、网络化、智能化改造与管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee104240cedd_23 : Rule :=
  ⟨"实施公共服务设施更新改造的，", "本分句依上下文确定的适用主体", "", "完善公共医疗、全民健身、公共文化、绿地广场等设施，推进公共场所适老化、适儿化改造，加快无障碍设施建设改造，实施公共服务设施数字化、网络化、智能化改造与管理", .duty⟩
theorem rule_ee104240cedd_23 (e : Evidence) :
    review check_ee104240cedd_23 e = outcome check_ee104240cedd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee104240cedd_23.context = .yes ∧ e.party check_ee104240cedd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee104240cedd_23.action = .yes ∧ qualification check_ee104240cedd_23 e = .yes :=
  review_iff check_ee104240cedd_23 e
example : tests check_ee104240cedd_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第二十一条（节选）　城市轨道交通建设大范围施工影响道路通行，需要采取限制交通的措施，或者作出与公众的道路交通活动直接有关的决定，公安机关交通管理部门应当提前向社会公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43b306a64e48_21 : Rule :=
  ⟨"城市轨道交通建设大范围施工影响道路通行，需要采取限制交通的措施，或者作出与公众的道路交通活动直接有关的决定", "公安机关交通管理部门", "", "提前向社会公告", .duty⟩
theorem rule_43b306a64e48_21 (e : Evidence) :
    review check_43b306a64e48_21 e = outcome check_43b306a64e48_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_43b306a64e48_21.context = .yes ∧ e.party check_43b306a64e48_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43b306a64e48_21.action = .yes ∧ qualification check_43b306a64e48_21 e = .yes :=
  review_iff check_43b306a64e48_21 e
example : tests check_43b306a64e48_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第四十三条（节选）　乘客应当遵守乘客守则，文明乘车。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43b306a64e48_43 : Rule :=
  ⟨"乘客", "本分句依上下文确定的适用主体", "", "遵守乘客守则，文明乘车", .duty⟩
theorem rule_43b306a64e48_43 (e : Evidence) :
    review check_43b306a64e48_43 e = outcome check_43b306a64e48_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_43b306a64e48_43.context = .yes ∧ e.party check_43b306a64e48_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43b306a64e48_43.action = .yes ∧ qualification check_43b306a64e48_43 e = .yes :=
  review_iff check_43b306a64e48_43 e
example : tests check_43b306a64e48_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第四十九条（节选）　城市轨道交通经营单位应当按照规定在车站醒目位置予以公示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43b306a64e48_49 : Rule :=
  ⟨"城市轨道交通经营单位", "城市轨道交通经营单位", "", "按照规定在车站醒目位置予以公示", .duty⟩
theorem rule_43b306a64e48_49 (e : Evidence) :
    review check_43b306a64e48_49 e = outcome check_43b306a64e48_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_43b306a64e48_49.context = .yes ∧ e.party check_43b306a64e48_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43b306a64e48_49.action = .yes ∧ qualification check_43b306a64e48_49 e = .yes :=
  review_iff check_43b306a64e48_49 e
example : tests check_43b306a64e48_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第十六条（节选）　在重点保护名录的山体范围内，市、县、区人民政府应当对已有的采矿企业逐步关停，对不符合山体保护规划的原有建（构）筑物逐步搬迁，对违法违规项目予以清理整治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1add642c296_16 : Rule :=
  ⟨"在重点保护名录的山体范围内", "市、县、区人民政府", "", "对已有的采矿企业逐步关停，对不符合山体保护规划的原有建（构）筑物逐步搬迁，对违法违规项目予以清理整治", .duty⟩
theorem rule_f1add642c296_16 (e : Evidence) :
    review check_f1add642c296_16 e = outcome check_f1add642c296_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1add642c296_16.context = .yes ∧ e.party check_f1add642c296_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1add642c296_16.action = .yes ∧ qualification check_f1add642c296_16 e = .yes :=
  review_iff check_f1add642c296_16 e
example : tests check_f1add642c296_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第二十九条（节选）　在设置许可期限内因城市规划调整、公共基础设施建设等公共利益需要拆除户外广告设施的，由行政审批服务部门撤回设置许可，户外广告设置人应当按照要求拆除户外广告设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3dd15d4afca7_29 : Rule :=
  ⟨"在设置许可期限内因城市规划调整、公共基础设施建设等公共利益需要拆除户外广告设施的，由行政审批服务部门撤回设置许可，户外广告设置人", "本分句依上下文确定的适用主体", "", "按照要求拆除户外广告设施", .duty⟩
theorem rule_3dd15d4afca7_29 (e : Evidence) :
    review check_3dd15d4afca7_29 e = outcome check_3dd15d4afca7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dd15d4afca7_29.context = .yes ∧ e.party check_3dd15d4afca7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dd15d4afca7_29.action = .yes ∧ qualification check_3dd15d4afca7_29 e = .yes :=
  review_iff check_3dd15d4afca7_29 e
example : tests check_3dd15d4afca7_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第三十八条（节选）　达到设计工作年限的，应当予以拆除；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3dd15d4afca7_38 : Rule :=
  ⟨"达到设计工作年限的，", "本分句依上下文确定的适用主体", "", "予以拆除", .duty⟩
theorem rule_3dd15d4afca7_38 (e : Evidence) :
    review check_3dd15d4afca7_38 e = outcome check_3dd15d4afca7_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dd15d4afca7_38.context = .yes ∧ e.party check_3dd15d4afca7_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dd15d4afca7_38.action = .yes ∧ qualification check_3dd15d4afca7_38 e = .yes :=
  review_iff check_3dd15d4afca7_38 e
example : tests check_3dd15d4afca7_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第二十五条（节选）　考古发掘结束后，考古发掘单位除按有关规定向国务院和省文物行政主管部门提交结项报告和考古发掘报告以外，应当同时向市及所在县级文物行政管理部门提交报告副本。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c4074b13540_25 : Rule :=
  ⟨"考古发掘结束后，考古发掘单位除按有关规定向国务院和省文物行政主管部门提交结项报告和考古发掘报告以外，", "本分句依上下文确定的适用主体", "", "同时向市及所在县级文物行政管理部门提交报告副本", .duty⟩
theorem rule_6c4074b13540_25 (e : Evidence) :
    review check_6c4074b13540_25 e = outcome check_6c4074b13540_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c4074b13540_25.context = .yes ∧ e.party check_6c4074b13540_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c4074b13540_25.action = .yes ∧ qualification check_6c4074b13540_25 e = .yes :=
  review_iff check_6c4074b13540_25 e
example : tests check_6c4074b13540_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第十五条（节选）　村民委员会对应付款项应当按期支付；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3bbc6e4d1fc_15 : Rule :=
  ⟨"村民委员会对应付款项", "本分句依上下文确定的适用主体", "", "按期支付", .duty⟩
theorem rule_d3bbc6e4d1fc_15 (e : Evidence) :
    review check_d3bbc6e4d1fc_15 e = outcome check_d3bbc6e4d1fc_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3bbc6e4d1fc_15.context = .yes ∧ e.party check_d3bbc6e4d1fc_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3bbc6e4d1fc_15.action = .yes ∧ qualification check_d3bbc6e4d1fc_15 e = .yes :=
  review_iff check_d3bbc6e4d1fc_15 e
example : tests check_d3bbc6e4d1fc_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第十四条（节选）　市、县（市、区）人民政府应当组织划定森林防火责任区，确定森林防火责任单位和责任人，建立森林防火责任制度，定期检查，并编制森林火灾扑救预案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_600cb1eb0c98_14 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "组织划定森林防火责任区，确定森林防火责任单位和责任人，建立森林防火责任制度，定期检查，并编制森林火灾扑救预案", .duty⟩
theorem rule_600cb1eb0c98_14 (e : Evidence) :
    review check_600cb1eb0c98_14 e = outcome check_600cb1eb0c98_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_600cb1eb0c98_14.context = .yes ∧ e.party check_600cb1eb0c98_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_600cb1eb0c98_14.action = .yes ∧ qualification check_600cb1eb0c98_14 e = .yes :=
  review_iff check_600cb1eb0c98_14 e
example : tests check_600cb1eb0c98_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第二十三条（节选）　山区、丘陵区水土流失治理，应当以天然沟壑及其两侧山坡地形成的小流域为单元，实行山水田林路全面规划，综合治理，通过封山育林，植树造林，兴修水利，修建梯田等措施，建立水土流失综合防护体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c9b7394c1ce_23 : Rule :=
  ⟨"山区、丘陵区水土流失治理，", "本分句依上下文确定的适用主体", "", "以天然沟壑及其两侧山坡地形成的小流域为单元，实行山水田林路全面规划，综合治理，通过封山育林，植树造林，兴修水利，修建梯田等措施，建立水土流失综合防护体系", .duty⟩
theorem rule_3c9b7394c1ce_23 (e : Evidence) :
    review check_3c9b7394c1ce_23 e = outcome check_3c9b7394c1ce_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c9b7394c1ce_23.context = .yes ∧ e.party check_3c9b7394c1ce_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c9b7394c1ce_23.action = .yes ∧ qualification check_3c9b7394c1ce_23 e = .yes :=
  review_iff check_3c9b7394c1ce_23 e
example : tests check_3c9b7394c1ce_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第二十三条（节选）　根据堤防的重要程度、堤基土质条件，市、区县水行政主管部门报经县级以上人民政府批准，可以在河道管理范围的相连地域划定五十至二百米的堤防安全保护区。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6699a2a37f4b_23 : Rule :=
  ⟨"根据堤防的重要程度、堤基土质条件，市、区县水行政主管部门报经县级以上人民政府批准，", "本分句依上下文确定的适用主体", "", "在河道管理范围的相连地域划定五十至二百米的堤防安全保护区", .choice⟩
theorem rule_6699a2a37f4b_23 (e : Evidence) :
    review check_6699a2a37f4b_23 e = outcome check_6699a2a37f4b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6699a2a37f4b_23.context = .yes ∧ e.party check_6699a2a37f4b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6699a2a37f4b_23.action = .yes ∧ qualification check_6699a2a37f4b_23 e = .yes :=
  review_iff check_6699a2a37f4b_23 e
example : tests check_6699a2a37f4b_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南市献血管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
原文节选
第六条（节选）　本市行政区域内的国家机关、社会团体、企事业单位、居（村）民委员会（以下统称单位），应当动员和组织本单位的适龄公民参加献血，完成年度献血计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f680082836e5_6 : Rule :=
  ⟨"本市行政区域内的国家机关、社会团体、企事业单位、居（村）民委员会（以下统称单位），", "本分句依上下文确定的适用主体", "", "动员和组织本单位的适龄公民参加献血，完成年度献血计划", .duty⟩
theorem rule_f680082836e5_6 (e : Evidence) :
    review check_f680082836e5_6 e = outcome check_f680082836e5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f680082836e5_6.context = .yes ∧ e.party check_f680082836e5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f680082836e5_6.action = .yes ∧ qualification check_f680082836e5_6 e = .yes :=
  review_iff check_f680082836e5_6 e
example : tests check_f680082836e5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市献血管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
原文节选
第七条（节选）　采供血机构应当向社会公布献血地址、联系方法，并采取多种形式为公民献血、用血提供方便和服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f680082836e5_7 : Rule :=
  ⟨"采供血机构", "采供血机构", "", "向社会公布献血地址、联系方法，并采取多种形式为公民献血、用血提供方便和服务", .duty⟩
theorem rule_f680082836e5_7 (e : Evidence) :
    review check_f680082836e5_7 e = outcome check_f680082836e5_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f680082836e5_7.context = .yes ∧ e.party check_f680082836e5_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f680082836e5_7.action = .yes ∧ qualification check_f680082836e5_7 e = .yes :=
  review_iff check_f680082836e5_7 e
example : tests check_f680082836e5_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第二十八条（节选）　在公共用电供电设施未到达的地区，电力供应企业可以委托有供电能力的用户就近供电，并签订协议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65a54c721f6f_28 : Rule :=
  ⟨"在公共用电供电设施未到达的地区", "电力供应企业", "", "委托有供电能力的用户就近供电，并签订协议", .choice⟩
theorem rule_65a54c721f6f_28 (e : Evidence) :
    review check_65a54c721f6f_28 e = outcome check_65a54c721f6f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_65a54c721f6f_28.context = .yes ∧ e.party check_65a54c721f6f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65a54c721f6f_28.action = .yes ∧ qualification check_65a54c721f6f_28 e = .yes :=
  review_iff check_65a54c721f6f_28 e
example : tests check_65a54c721f6f_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第二十七条（节选）　行政机关以及法律、法规授权的具有管理公共事务职能的组织应当依法开展行政调解，协调处理与行使行政职权相关的治安管理、道路交通安全管理、社会保障、医疗卫生、市场监督管理、自然资源、知识产权、环境保护等领域的民事商事纠纷或者行政争议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dab875d950e5_27 : Rule :=
  ⟨"行政机关以及法律、法规授权的具有管理公共事务职能的组织", "行政机关以及法律、法规授权的具有管理公共事务职能的组织", "依法", "开展行政调解，协调处理与行使行政职权相关的治安管理、道路交通安全管理、社会保障、医疗卫生、市场监督管理、自然资源、知识产权、环境保护等领域的民事商事纠纷或者行政争议", .duty⟩
theorem rule_dab875d950e5_27 (e : Evidence) :
    review check_dab875d950e5_27 e = outcome check_dab875d950e5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_dab875d950e5_27.context = .yes ∧ e.party check_dab875d950e5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dab875d950e5_27.action = .yes ∧ qualification check_dab875d950e5_27 e = .yes :=
  review_iff check_dab875d950e5_27 e
example : tests check_dab875d950e5_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第三十九条（节选）　承担平安建设日常工作的机构，应当推动“一站式”矛盾纠纷化解平台规范化建设，整合各方工作力量，结合多种化解方式，建立登记受理、分流交办、会商研判、监测预警、协同联动等工作制度，及时化解各类矛盾纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dab875d950e5_39 : Rule :=
  ⟨"承担平安建设日常工作的机构，", "本分句依上下文确定的适用主体", "", "推动“一站式”矛盾纠纷化解平台规范化建设，整合各方工作力量，结合多种化解方式，建立登记受理、分流交办、会商研判、监测预警、协同联动等工作制度，及时化解各类矛盾纠纷", .duty⟩
theorem rule_dab875d950e5_39 (e : Evidence) :
    review check_dab875d950e5_39 e = outcome check_dab875d950e5_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_dab875d950e5_39.context = .yes ∧ e.party check_dab875d950e5_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dab875d950e5_39.action = .yes ∧ qualification check_dab875d950e5_39 e = .yes :=
  review_iff check_dab875d950e5_39 e
example : tests check_dab875d950e5_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第四条（节选）　社会治安综合治理应当坚持打击和防范并举，治标和治本兼顾，重在治本的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fae13ab59e26_4 : Rule :=
  ⟨"社会治安综合治理", "社会治安综合治理", "", "坚持打击和防范并举，治标和治本兼顾，重在治本的方针", .duty⟩
theorem rule_fae13ab59e26_4 (e : Evidence) :
    review check_fae13ab59e26_4 e = outcome check_fae13ab59e26_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_fae13ab59e26_4.context = .yes ∧ e.party check_fae13ab59e26_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fae13ab59e26_4.action = .yes ∧ qualification check_fae13ab59e26_4 e = .yes :=
  review_iff check_fae13ab59e26_4 e
example : tests check_fae13ab59e26_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第十四条（节选）　工会、共青团、妇联、治安保卫组织及其家庭应当配合，公安机关负责统一协调并检查指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fae13ab59e26_14 : Rule :=
  ⟨"工会、共青团、妇联、治安保卫组织及其家庭", "本分句依上下文确定的适用主体", "", "配合，公安机关负责统一协调并检查指导", .duty⟩
theorem rule_fae13ab59e26_14 (e : Evidence) :
    review check_fae13ab59e26_14 e = outcome check_fae13ab59e26_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fae13ab59e26_14.context = .yes ∧ e.party check_fae13ab59e26_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fae13ab59e26_14.action = .yes ∧ qualification check_fae13ab59e26_14 e = .yes :=
  review_iff check_fae13ab59e26_14 e
example : tests check_fae13ab59e26_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第三十三条（节选）　凡没有达到本单位规定的社会治安综合治理目标的机关、团体、企业事业单位及其他组织，当年不得评选为精神文明单位；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fae13ab59e26_33 : Rule :=
  ⟨"凡没有达到本单位规定的社会治安综合治理目标的机关、团体、企业事业单位及其他组织，当年", "本分句依上下文确定的适用主体", "", "评选为精神文明单位", .ban⟩
theorem rule_fae13ab59e26_33 (e : Evidence) :
    review check_fae13ab59e26_33 e = outcome check_fae13ab59e26_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_fae13ab59e26_33.context = .yes ∧ e.party check_fae13ab59e26_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fae13ab59e26_33.action = .yes ∧ qualification check_fae13ab59e26_33 e = .yes :=
  review_iff check_fae13ab59e26_33 e
example : tests check_fae13ab59e26_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第十二条（节选）　大中型企业和企业集团应当以市场为导向，逐步建立与科研机构、高等院校联合的多种形式的技术开发机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a73b39daba73_12 : Rule :=
  ⟨"大中型企业和企业集团", "本分句依上下文确定的适用主体", "", "以市场为导向，逐步建立与科研机构、高等院校联合的多种形式的技术开发机构", .duty⟩
theorem rule_a73b39daba73_12 (e : Evidence) :
    review check_a73b39daba73_12 e = outcome check_a73b39daba73_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a73b39daba73_12.context = .yes ∧ e.party check_a73b39daba73_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a73b39daba73_12.action = .yes ∧ qualification check_a73b39daba73_12 e = .yes :=
  review_iff check_a73b39daba73_12 e
example : tests check_a73b39daba73_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第三十一条（节选）　企业、事业单位对在高新技术产品开发、新产品研制、引进技术的消化吸收和科技成果商品化、产业化过程中做出重大贡献的科技人员和职工，除给予一定的物质奖励以外，可以向有关部门推荐破格晋升专业技术职务或推荐授予荣誉称号。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a73b39daba73_31 : Rule :=
  ⟨"企业、事业单位对在高新技术产品开发、新产品研制、引进技术的消化吸收和科技成果商品化、产业化过程中做出重大贡献的科技人员和职工，除给予一定的物质奖励以外，", "本分句依上下文确定的适用主体", "", "向有关部门推荐破格晋升专业技术职务或推荐授予荣誉称号", .choice⟩
theorem rule_a73b39daba73_31 (e : Evidence) :
    review check_a73b39daba73_31 e = outcome check_a73b39daba73_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a73b39daba73_31.context = .yes ∧ e.party check_a73b39daba73_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a73b39daba73_31.action = .yes ∧ qualification check_a73b39daba73_31 e = .yes :=
  review_iff check_a73b39daba73_31 e
example : tests check_a73b39daba73_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第十七条（节选）　在城市干道以外的居住区道路、小街、窄巷等容易引起交通拥堵的区域，县（市、区）人民政府应当组织公安机关交通管理、建设（市政）、城管等部门完善微循环道路交通系统，提高道路通行能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4e3e1f2a03cc_17 : Rule :=
  ⟨"在城市干道以外的居住区道路、小街、窄巷等容易引起交通拥堵的区域", "县（市、区）人民政府", "", "组织公安机关交通管理、建设（市政）、城管等部门完善微循环道路交通系统，提高道路通行能力", .duty⟩
theorem rule_4e3e1f2a03cc_17 (e : Evidence) :
    review check_4e3e1f2a03cc_17 e = outcome check_4e3e1f2a03cc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e3e1f2a03cc_17.context = .yes ∧ e.party check_4e3e1f2a03cc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e3e1f2a03cc_17.action = .yes ∧ qualification check_4e3e1f2a03cc_17 e = .yes :=
  review_iff check_4e3e1f2a03cc_17 e
example : tests check_4e3e1f2a03cc_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第二十八条（节选）　机动车上道路行驶，不得超过限速标志、标线标明的速度。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4e3e1f2a03cc_28 : Rule :=
  ⟨"机动车上道路行驶，", "本分句依上下文确定的适用主体", "", "超过限速标志、标线标明的速度", .ban⟩
theorem rule_4e3e1f2a03cc_28 (e : Evidence) :
    review check_4e3e1f2a03cc_28 e = outcome check_4e3e1f2a03cc_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e3e1f2a03cc_28.context = .yes ∧ e.party check_4e3e1f2a03cc_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e3e1f2a03cc_28.action = .yes ∧ qualification check_4e3e1f2a03cc_28 e = .yes :=
  review_iff check_4e3e1f2a03cc_28 e
example : tests check_4e3e1f2a03cc_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第五十三条（节选）　容易引发交通拥堵的车站、旅游景点、商场、医院、学校等场所，其经营或者管理单位应当在公安机关交通管理部门的指导下协助维护场所门口及周边的交通秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4e3e1f2a03cc_53 : Rule :=
  ⟨"容易引发交通拥堵的车站、旅游景点、商场、医院、学校等场所", "其经营或者管理单位", "", "在公安机关交通管理部门的指导下协助维护场所门口及周边的交通秩序", .duty⟩
theorem rule_4e3e1f2a03cc_53 (e : Evidence) :
    review check_4e3e1f2a03cc_53 e = outcome check_4e3e1f2a03cc_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e3e1f2a03cc_53.context = .yes ∧ e.party check_4e3e1f2a03cc_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e3e1f2a03cc_53.action = .yes ∧ qualification check_4e3e1f2a03cc_53 e = .yes :=
  review_iff check_4e3e1f2a03cc_53 e
example : tests check_4e3e1f2a03cc_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第三十九条（节选）　乡（镇）人民政府、街道办事处和居民委员会、村民委员会可以建立地震灾害救援志愿者队伍。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6130f85cc416_39 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和居民委员会、村民委员会", "乡（镇）人民政府、街道办事处和居民委员会、村民委员会", "", "建立地震灾害救援志愿者队伍", .choice⟩
theorem rule_6130f85cc416_39 (e : Evidence) :
    review check_6130f85cc416_39 e = outcome check_6130f85cc416_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_6130f85cc416_39.context = .yes ∧ e.party check_6130f85cc416_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6130f85cc416_39.action = .yes ∧ qualification check_6130f85cc416_39 e = .yes :=
  review_iff check_6130f85cc416_39 e
example : tests check_6130f85cc416_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第二十二条（节选）　高新区应当重点发展计算机与软件、生物医药、光机电一体化、新材料、新能源、环境保护等产业，推广对改造传统产业有明显效益的新工艺、新技术。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83f3af86cb9d_22 : Rule :=
  ⟨"高新区", "本分句依上下文确定的适用主体", "", "重点发展计算机与软件、生物医药、光机电一体化、新材料、新能源、环境保护等产业，推广对改造传统产业有明显效益的新工艺、新技术", .duty⟩
theorem rule_83f3af86cb9d_22 (e : Evidence) :
    review check_83f3af86cb9d_22 e = outcome check_83f3af86cb9d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_83f3af86cb9d_22.context = .yes ∧ e.party check_83f3af86cb9d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83f3af86cb9d_22.action = .yes ∧ qualification check_83f3af86cb9d_22 e = .yes :=
  review_iff check_83f3af86cb9d_22 e
example : tests check_83f3af86cb9d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第五十条（节选）　高新区管委会应当采取措施，对高新区的社会治安、道路交通、市容环境和垃圾、污水、噪音以及其他危害环境的因素进行治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83f3af86cb9d_50 : Rule :=
  ⟨"高新区管委会", "本分句依上下文确定的适用主体", "", "采取措施，对高新区的社会治安、道路交通、市容环境和垃圾、污水、噪音以及其他危害环境的因素进行治理", .duty⟩
theorem rule_83f3af86cb9d_50 (e : Evidence) :
    review check_83f3af86cb9d_50 e = outcome check_83f3af86cb9d_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_83f3af86cb9d_50.context = .yes ∧ e.party check_83f3af86cb9d_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83f3af86cb9d_50.action = .yes ∧ qualification check_83f3af86cb9d_50 e = .yes :=
  review_iff check_83f3af86cb9d_50 e
example : tests check_83f3af86cb9d_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第五十二条（节选）　市人民政府有关部门在高新区设立的派出机构应当接受高新区管委会的统一协调、监督和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83f3af86cb9d_52 : Rule :=
  ⟨"市人民政府有关部门在高新区设立的派出机构", "市人民政府有关部门在高新区设立的派出机构", "", "接受高新区管委会的统一协调、监督和管理", .duty⟩
theorem rule_83f3af86cb9d_52 (e : Evidence) :
    review check_83f3af86cb9d_52 e = outcome check_83f3af86cb9d_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_83f3af86cb9d_52.context = .yes ∧ e.party check_83f3af86cb9d_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83f3af86cb9d_52.action = .yes ∧ qualification check_83f3af86cb9d_52 e = .yes :=
  review_iff check_83f3af86cb9d_52 e
example : tests check_83f3af86cb9d_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
