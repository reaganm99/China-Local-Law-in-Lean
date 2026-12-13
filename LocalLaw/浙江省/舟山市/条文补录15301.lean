import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第十三条（节选）　养犬的个人应当具有完全民事行为能力，在本市有固定住所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_771c48d5516c_13 : Rule :=
  ⟨"养犬的个人", "养犬的个人", "", "具有完全民事行为能力，在本市有固定住所", .duty⟩
theorem rule_771c48d5516c_13 (e : Evidence) :
    review check_771c48d5516c_13 e = outcome check_771c48d5516c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_771c48d5516c_13.context = .yes ∧ e.party check_771c48d5516c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_771c48d5516c_13.action = .yes ∧ qualification check_771c48d5516c_13 e = .yes :=
  review_iff check_771c48d5516c_13 e
example : tests check_771c48d5516c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第三十三条（节选）　市、县人民政府应当设立犬只收容场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_771c48d5516c_33 : Rule :=
  ⟨"市、县人民政府", "市、县人民政府", "", "设立犬只收容场所", .duty⟩
theorem rule_771c48d5516c_33 (e : Evidence) :
    review check_771c48d5516c_33 e = outcome check_771c48d5516c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_771c48d5516c_33.context = .yes ∧ e.party check_771c48d5516c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_771c48d5516c_33.action = .yes ∧ qualification check_771c48d5516c_33 e = .yes :=
  review_iff check_771c48d5516c_33 e
example : tests check_771c48d5516c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f406f8e72cc4_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_f406f8e72cc4_6 (e : Evidence) :
    review check_f406f8e72cc4_6 e = outcome check_f406f8e72cc4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f406f8e72cc4_6.context = .yes ∧ e.party check_f406f8e72cc4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f406f8e72cc4_6.action = .yes ∧ qualification check_f406f8e72cc4_6 e = .yes :=
  review_iff check_f406f8e72cc4_6 e
example : tests check_f406f8e72cc4_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第十条（节选）　保护区所在地县(区)人民政府及其保护区管理机构应当采取措施，按照生物多样性保护要求，严格保护典型海洋生态系统分布区、海洋珍稀濒危动植物物种和自然岸线、自然景观、水下文物、历史遗迹，以及重要海洋渔业资源种类的洄游通道、产卵场、索饵场、越冬场等各类重要海洋生态区域。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ea69aa23dd1_10 : Rule :=
  ⟨"保护区所在地县(区)人民政府及其保护区管理机构", "保护区所在地县(区)人民政府及其保护区管理机构", "", "采取措施，按照生物多样性保护要求，严格保护典型海洋生态系统分布区、海洋珍稀濒危动植物物种和自然岸线、自然景观、水下文物、历史遗迹，以及重要海洋渔业资源种类的洄游通道、产卵场、索饵场、越冬场等各类重要海洋生态区域", .duty⟩
theorem rule_8ea69aa23dd1_10 (e : Evidence) :
    review check_8ea69aa23dd1_10 e = outcome check_8ea69aa23dd1_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ea69aa23dd1_10.context = .yes ∧ e.party check_8ea69aa23dd1_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ea69aa23dd1_10.action = .yes ∧ qualification check_8ea69aa23dd1_10 e = .yes :=
  review_iff check_8ea69aa23dd1_10 e
example : tests check_8ea69aa23dd1_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第二十七条（节选）　各级行政管理部门、提供公共服务的机构和企业在老年人出行、就医、消费、文娱、办事等各类日常生活场景中应当保留传统服务方式,保障老年人的基本服务需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85b183fcd6e9_27 : Rule :=
  ⟨"各级行政管理部门、提供公共服务的机构和企业在老年人出行、就医、消费、文娱、办事等各类日常生活场景中", "本分句依上下文确定的适用主体", "", "保留传统服务方式,保障老年人的基本服务需求", .duty⟩
theorem rule_85b183fcd6e9_27 (e : Evidence) :
    review check_85b183fcd6e9_27 e = outcome check_85b183fcd6e9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_85b183fcd6e9_27.context = .yes ∧ e.party check_85b183fcd6e9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85b183fcd6e9_27.action = .yes ∧ qualification check_85b183fcd6e9_27 e = .yes :=
  review_iff check_85b183fcd6e9_27 e
example : tests check_85b183fcd6e9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第三十二条（节选）　市、县(区)人民政府应当完善计划生育特殊家庭综合保险制度,提升老年人抵抗意外伤害和疾病风险的能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85b183fcd6e9_32 : Rule :=
  ⟨"市、县(区)人民政府", "市、县(区)人民政府", "", "完善计划生育特殊家庭综合保险制度,提升老年人抵抗意外伤害和疾病风险的能力", .duty⟩
theorem rule_85b183fcd6e9_32 (e : Evidence) :
    review check_85b183fcd6e9_32 e = outcome check_85b183fcd6e9_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_85b183fcd6e9_32.context = .yes ∧ e.party check_85b183fcd6e9_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85b183fcd6e9_32.action = .yes ∧ qualification check_85b183fcd6e9_32 e = .yes :=
  review_iff check_85b183fcd6e9_32 e
example : tests check_85b183fcd6e9_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第二十三条（节选）　贮存危险废物，应当采取符合国家环保标准的防护措施，在规定的场所或者设备中贮存。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_490b523c692c_23 : Rule :=
  ⟨"贮存危险废物，", "本分句依上下文确定的适用主体", "", "采取符合国家环保标准的防护措施，在规定的场所或者设备中贮存", .duty⟩
theorem rule_490b523c692c_23 (e : Evidence) :
    review check_490b523c692c_23 e = outcome check_490b523c692c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_490b523c692c_23.context = .yes ∧ e.party check_490b523c692c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_490b523c692c_23.action = .yes ∧ qualification check_490b523c692c_23 e = .yes :=
  review_iff check_490b523c692c_23 e
example : tests check_490b523c692c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第五十九条（节选）　建筑物及其附属设施的维修资金应当按照首期交存总额的百分之五设立应急备用金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74c4a0b62f43_59 : Rule :=
  ⟨"建筑物及其附属设施的维修资金", "建筑物及其附属设施的维修资金", "", "按照首期交存总额的百分之五设立应急备用金", .duty⟩
theorem rule_74c4a0b62f43_59 (e : Evidence) :
    review check_74c4a0b62f43_59 e = outcome check_74c4a0b62f43_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_74c4a0b62f43_59.context = .yes ∧ e.party check_74c4a0b62f43_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74c4a0b62f43_59.action = .yes ∧ qualification check_74c4a0b62f43_59 e = .yes :=
  review_iff check_74c4a0b62f43_59 e
example : tests check_74c4a0b62f43_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第十三条（节选）　科技创新公共服务平台应当实现资源开放共享、有效整合、合理利用，为科技研究开发、创新成果产业化提供技术服务和支撑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f721f1f9ba54_13 : Rule :=
  ⟨"科技创新公共服务平台", "本分句依上下文确定的适用主体", "", "实现资源开放共享、有效整合、合理利用，为科技研究开发、创新成果产业化提供技术服务和支撑", .duty⟩
theorem rule_f721f1f9ba54_13 (e : Evidence) :
    review check_f721f1f9ba54_13 e = outcome check_f721f1f9ba54_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f721f1f9ba54_13.context = .yes ∧ e.party check_f721f1f9ba54_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f721f1f9ba54_13.action = .yes ∧ qualification check_f721f1f9ba54_13 e = .yes :=
  review_iff check_f721f1f9ba54_13 e
example : tests check_f721f1f9ba54_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第八条（节选）　根据海上网格化服务管理实际,可以组建海上专属网格,以船只编组、水产养殖海域或者相对固定的海上生产作业区域为基本单元划分。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17ccaf099dbb_8 : Rule :=
  ⟨"根据海上网格化服务管理实际,", "本分句依上下文确定的适用主体", "", "组建海上专属网格,以船只编组、水产养殖海域或者相对固定的海上生产作业区域为基本单元划分", .choice⟩
theorem rule_17ccaf099dbb_8 (e : Evidence) :
    review check_17ccaf099dbb_8 e = outcome check_17ccaf099dbb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_17ccaf099dbb_8.context = .yes ∧ e.party check_17ccaf099dbb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17ccaf099dbb_8.action = .yes ∧ qualification check_17ccaf099dbb_8 e = .yes :=
  review_iff check_17ccaf099dbb_8 e
example : tests check_17ccaf099dbb_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第十九条（节选）　网格化服务管理人员在履职过程中应当举止得体,语言文明,规范佩戴工作标识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17ccaf099dbb_19 : Rule :=
  ⟨"网格化服务管理人员在履职过程中", "本分句依上下文确定的适用主体", "", "举止得体,语言文明,规范佩戴工作标识", .duty⟩
theorem rule_17ccaf099dbb_19 (e : Evidence) :
    review check_17ccaf099dbb_19 e = outcome check_17ccaf099dbb_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_17ccaf099dbb_19.context = .yes ∧ e.party check_17ccaf099dbb_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17ccaf099dbb_19.action = .yes ∧ qualification check_17ccaf099dbb_19 e = .yes :=
  review_iff check_17ccaf099dbb_19 e
example : tests check_17ccaf099dbb_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
