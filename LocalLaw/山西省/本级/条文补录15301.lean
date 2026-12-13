import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第三条（节选）　发展中医药事业应当遵循中医药发展规律，传承精华，守正创新，坚持中西医并重和优势互补。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcead7c4429f_3 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，传承精华，守正创新，坚持中西医并重和优势互补", .duty⟩
theorem rule_bcead7c4429f_3 (e : Evidence) :
    review check_bcead7c4429f_3 e = outcome check_bcead7c4429f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcead7c4429f_3.context = .yes ∧ e.party check_bcead7c4429f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcead7c4429f_3.action = .yes ∧ qualification check_bcead7c4429f_3 e = .yes :=
  review_iff check_bcead7c4429f_3 e
example : tests check_bcead7c4429f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第十五条（节选）　中医医疗机构从事诊疗活动和健康管理服务应当坚持中医药特色，结合现代技术，发挥中医药在疾病治疗、康复和治未病等方面的优势，为社会提供多元化服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcead7c4429f_15 : Rule :=
  ⟨"中医医疗机构从事诊疗活动和健康管理服务", "中医医疗机构从事诊疗活动和健康管理服务", "", "坚持中医药特色，结合现代技术，发挥中医药在疾病治疗、康复和治未病等方面的优势，为社会提供多元化服务", .duty⟩
theorem rule_bcead7c4429f_15 (e : Evidence) :
    review check_bcead7c4429f_15 e = outcome check_bcead7c4429f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcead7c4429f_15.context = .yes ∧ e.party check_bcead7c4429f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcead7c4429f_15.action = .yes ∧ qualification check_bcead7c4429f_15 e = .yes :=
  review_iff check_bcead7c4429f_15 e
example : tests check_bcead7c4429f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第三十三条（节选）　县级以上人民政府应当支持中医药科学研究；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcead7c4429f_33 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "支持中医药科学研究", .duty⟩
theorem rule_bcead7c4429f_33 (e : Evidence) :
    review check_bcead7c4429f_33 e = outcome check_bcead7c4429f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcead7c4429f_33.context = .yes ∧ e.party check_bcead7c4429f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcead7c4429f_33.action = .yes ∧ qualification check_bcead7c4429f_33 e = .yes :=
  review_iff check_bcead7c4429f_33 e
example : tests check_bcead7c4429f_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第二十一条（节选）　五台县人民政府、繁峙县人民政府、五台山管委会应当依法对古树名木进行调查、鉴定、认定，建立图文档案和电子信息库，设置保护标志，落实保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92055c2e7f47_21 : Rule :=
  ⟨"五台县人民政府、繁峙县人民政府、五台山管委会", "本分句依上下文确定的适用主体", "依法", "对古树名木进行调查、鉴定、认定，建立图文档案和电子信息库，设置保护标志，落实保护措施", .duty⟩
theorem rule_92055c2e7f47_21 (e : Evidence) :
    review check_92055c2e7f47_21 e = outcome check_92055c2e7f47_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_92055c2e7f47_21.context = .yes ∧ e.party check_92055c2e7f47_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92055c2e7f47_21.action = .yes ∧ qualification check_92055c2e7f47_21 e = .yes :=
  review_iff check_92055c2e7f47_21 e
example : tests check_92055c2e7f47_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第十八条（节选）　作业结束后，应当立即报告气象主管机构和飞行管制部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_996a88de39fe_18 : Rule :=
  ⟨"作业结束后，", "本分句依上下文确定的适用主体", "立即", "报告气象主管机构和飞行管制部门", .duty⟩
theorem rule_996a88de39fe_18 (e : Evidence) :
    review check_996a88de39fe_18 e = outcome check_996a88de39fe_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_996a88de39fe_18.context = .yes ∧ e.party check_996a88de39fe_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_996a88de39fe_18.action = .yes ∧ qualification check_996a88de39fe_18 e = .yes :=
  review_iff check_996a88de39fe_18 e
example : tests check_996a88de39fe_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第十五条（节选）　大会秘书处应当对代表提出的建议、批评和意见进行复核；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cdd77cc9c63_15 : Rule :=
  ⟨"大会秘书处", "本分句依上下文确定的适用主体", "", "对代表提出的建议、批评和意见进行复核", .duty⟩
theorem rule_3cdd77cc9c63_15 (e : Evidence) :
    review check_3cdd77cc9c63_15 e = outcome check_3cdd77cc9c63_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cdd77cc9c63_15.context = .yes ∧ e.party check_3cdd77cc9c63_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cdd77cc9c63_15.action = .yes ∧ qualification check_3cdd77cc9c63_15 e = .yes :=
  review_iff check_3cdd77cc9c63_15 e
example : tests check_3cdd77cc9c63_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第十五条（节选）　常务委员会会议审议人事任免案前，被提请任命的个别副省长和省人民政府秘书长、厅长、委员会主任等，省高级人民法院副院长，省人民检察院副检察长的人选，应当在全体会议上作供职发言。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8e9e37f1adf5_15 : Rule :=
  ⟨"常务委员会会议审议人事任免案前，被提请任命的个别副省长和省人民政府秘书长、厅长、委员会主任等，省高级人民法院副院长，省人民检察院副检察长的人选，", "本分句依上下文确定的适用主体", "", "在全体会议上作供职发言", .duty⟩
theorem rule_8e9e37f1adf5_15 (e : Evidence) :
    review check_8e9e37f1adf5_15 e = outcome check_8e9e37f1adf5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e9e37f1adf5_15.context = .yes ∧ e.party check_8e9e37f1adf5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e9e37f1adf5_15.action = .yes ∧ qualification check_8e9e37f1adf5_15 e = .yes :=
  review_iff check_8e9e37f1adf5_15 e
example : tests check_8e9e37f1adf5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第三条（节选）　县域医疗卫生一体化应当坚持以人民为中心，坚持新时代卫生与健康工作方针，遵循政府主导、部门协同、三医联动、因地制宜和公益性原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f56b77b9fd0_3 : Rule :=
  ⟨"县域医疗卫生一体化", "本分句依上下文确定的适用主体", "", "坚持以人民为中心，坚持新时代卫生与健康工作方针，遵循政府主导、部门协同、三医联动、因地制宜和公益性原则", .duty⟩
theorem rule_1f56b77b9fd0_3 (e : Evidence) :
    review check_1f56b77b9fd0_3 e = outcome check_1f56b77b9fd0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f56b77b9fd0_3.context = .yes ∧ e.party check_1f56b77b9fd0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f56b77b9fd0_3.action = .yes ∧ qualification check_1f56b77b9fd0_3 e = .yes :=
  review_iff check_1f56b77b9fd0_3 e
example : tests check_1f56b77b9fd0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第十一条（节选）　县级医疗集团应当提升医疗服务、公共卫生服务等综合服务能力，加强突发公共卫生事件应对能力建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f56b77b9fd0_11 : Rule :=
  ⟨"县级医疗集团", "本分句依上下文确定的适用主体", "", "提升医疗服务、公共卫生服务等综合服务能力，加强突发公共卫生事件应对能力建设", .duty⟩
theorem rule_1f56b77b9fd0_11 (e : Evidence) :
    review check_1f56b77b9fd0_11 e = outcome check_1f56b77b9fd0_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f56b77b9fd0_11.context = .yes ∧ e.party check_1f56b77b9fd0_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f56b77b9fd0_11.action = .yes ∧ qualification check_1f56b77b9fd0_11 e = .yes :=
  review_iff check_1f56b77b9fd0_11 e
example : tests check_1f56b77b9fd0_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第十六条（节选）　县级医疗集团所属县级医院中级以上职称的医疗卫生人员，应当每月到乡镇卫生院、社区卫生服务中心或者村卫生室至少开展一次业务指导或者技术培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f56b77b9fd0_16 : Rule :=
  ⟨"县级医疗集团所属县级医院中级以上职称的医疗卫生人员，", "本分句依上下文确定的适用主体", "", "每月到乡镇卫生院、社区卫生服务中心或者村卫生室至少开展一次业务指导或者技术培训", .duty⟩
theorem rule_1f56b77b9fd0_16 (e : Evidence) :
    review check_1f56b77b9fd0_16 e = outcome check_1f56b77b9fd0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f56b77b9fd0_16.context = .yes ∧ e.party check_1f56b77b9fd0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f56b77b9fd0_16.action = .yes ∧ qualification check_1f56b77b9fd0_16 e = .yes :=
  review_iff check_1f56b77b9fd0_16 e
example : tests check_1f56b77b9fd0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第三十九条（节选）　公路管理机构、公安机关交通管理部门应当在公路超限检测站内派驻路政管理、交通警察等执法人员，对超限运输车辆实施联合执法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42190a381f1e_39 : Rule :=
  ⟨"公路管理机构、公安机关交通管理部门", "公路管理机构、公安机关交通管理部门", "", "在公路超限检测站内派驻路政管理、交通警察等执法人员，对超限运输车辆实施联合执法", .duty⟩
theorem rule_42190a381f1e_39 (e : Evidence) :
    review check_42190a381f1e_39 e = outcome check_42190a381f1e_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_42190a381f1e_39.context = .yes ∧ e.party check_42190a381f1e_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42190a381f1e_39.action = .yes ∧ qualification check_42190a381f1e_39 e = .yes :=
  review_iff check_42190a381f1e_39 e
example : tests check_42190a381f1e_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第十八条（节选）　审定通过的主要农作物品种，可以在审定公告的适宜种植区域推广。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b896986ddf7_18 : Rule :=
  ⟨"审定通过的主要农作物品种，", "本分句依上下文确定的适用主体", "", "在审定公告的适宜种植区域推广", .choice⟩
theorem rule_9b896986ddf7_18 (e : Evidence) :
    review check_9b896986ddf7_18 e = outcome check_9b896986ddf7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b896986ddf7_18.context = .yes ∧ e.party check_9b896986ddf7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b896986ddf7_18.action = .yes ∧ qualification check_9b896986ddf7_18 e = .yes :=
  review_iff check_9b896986ddf7_18 e
example : tests check_9b896986ddf7_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第二十九条（节选）　招用农民工的用人单位，职工代表大会或者集体协商代表中应当有适当比例的农民工代表。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18d161dd8ce5_29 : Rule :=
  ⟨"招用农民工的用人单位，职工代表大会或者集体协商代表中", "本分句依上下文确定的适用主体", "", "有适当比例的农民工代表", .duty⟩
theorem rule_18d161dd8ce5_29 (e : Evidence) :
    review check_18d161dd8ce5_29 e = outcome check_18d161dd8ce5_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_18d161dd8ce5_29.context = .yes ∧ e.party check_18d161dd8ce5_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18d161dd8ce5_29.action = .yes ∧ qualification check_18d161dd8ce5_29 e = .yes :=
  review_iff check_18d161dd8ce5_29 e
example : tests check_18d161dd8ce5_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第二十五条（节选）　设区的市、县（市、区）人民政府应当根据省人民政府动物和动物产品集中无害化处理场所建设规划，组织建设集中无害化处理场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3a8f10ad27ae_25 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "设区的市、县（市、区）人民政府", "", "根据省人民政府动物和动物产品集中无害化处理场所建设规划，组织建设集中无害化处理场所", .duty⟩
theorem rule_3a8f10ad27ae_25 (e : Evidence) :
    review check_3a8f10ad27ae_25 e = outcome check_3a8f10ad27ae_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8f10ad27ae_25.context = .yes ∧ e.party check_3a8f10ad27ae_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8f10ad27ae_25.action = .yes ∧ qualification check_3a8f10ad27ae_25 e = .yes :=
  review_iff check_3a8f10ad27ae_25 e
example : tests check_3a8f10ad27ae_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第三十二条（节选）　由政党、人民团体推荐的县、不设区的市、市辖区、乡、镇人民代表大会的代表候选人，应当经选举委员会介绍到选区，列入选区选民名单，参加选区的选举活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d4f4eb0ccae_32 : Rule :=
  ⟨"由政党、人民团体推荐的县、不设区的市、市辖区、乡、镇人民代表大会的代表候选人，", "本分句依上下文确定的适用主体", "", "经选举委员会介绍到选区，列入选区选民名单，参加选区的选举活动", .duty⟩
theorem rule_4d4f4eb0ccae_32 (e : Evidence) :
    review check_4d4f4eb0ccae_32 e = outcome check_4d4f4eb0ccae_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d4f4eb0ccae_32.context = .yes ∧ e.party check_4d4f4eb0ccae_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d4f4eb0ccae_32.action = .yes ∧ qualification check_4d4f4eb0ccae_32 e = .yes :=
  review_iff check_4d4f4eb0ccae_32 e
example : tests check_4d4f4eb0ccae_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第三十四条（节选）　世界遗产地、风景名胜区、广场、文化体育场馆、娱乐场所、公园、机场、车站、港口、渡口、码头、商场、医院、宾馆、酒店等公共场所，应当注重风貌设计，体现历史文化和地域特色。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a364033d690_34 : Rule :=
  ⟨"世界遗产地、风景名胜区、广场、文化体育场馆、娱乐场所、公园、机场、车站、港口、渡口、码头、商场、医院、宾馆、酒店等公共场所，", "本分句依上下文确定的适用主体", "", "注重风貌设计，体现历史文化和地域特色", .duty⟩
theorem rule_6a364033d690_34 (e : Evidence) :
    review check_6a364033d690_34 e = outcome check_6a364033d690_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a364033d690_34.context = .yes ∧ e.party check_6a364033d690_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a364033d690_34.action = .yes ∧ qualification check_6a364033d690_34 e = .yes :=
  review_iff check_6a364033d690_34 e
example : tests check_6a364033d690_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第二十六条（节选）　县级以上人民政府应当制定大数据人才引进培养计划，对标国内大数据产业发展先进地区的薪酬待遇等激励政策，引进领军人才和高层次人才，加强本土人才培养。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_353f3def5c6e_26 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "制定大数据人才引进培养计划，对标国内大数据产业发展先进地区的薪酬待遇等激励政策，引进领军人才和高层次人才，加强本土人才培养", .duty⟩
theorem rule_353f3def5c6e_26 (e : Evidence) :
    review check_353f3def5c6e_26 e = outcome check_353f3def5c6e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_353f3def5c6e_26.context = .yes ∧ e.party check_353f3def5c6e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_353f3def5c6e_26.action = .yes ∧ qualification check_353f3def5c6e_26 e = .yes :=
  review_iff check_353f3def5c6e_26 e
example : tests check_353f3def5c6e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第十四条（节选）　女职工生育享受产假九十八日，其中产前可以休假十五日；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3dd6d638f74d_14 : Rule :=
  ⟨"女职工生育享受产假九十八日，其中产前", "本分句依上下文确定的适用主体", "", "休假十五日", .choice⟩
theorem rule_3dd6d638f74d_14 (e : Evidence) :
    review check_3dd6d638f74d_14 e = outcome check_3dd6d638f74d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dd6d638f74d_14.context = .yes ∧ e.party check_3dd6d638f74d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dd6d638f74d_14.action = .yes ∧ qualification check_3dd6d638f74d_14 e = .yes :=
  review_iff check_3dd6d638f74d_14 e
example : tests check_3dd6d638f74d_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第二十五条（节选）　学校不得将场地出租给他人从事危险物品的贮存、生产和经营活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e27fb7a7b4a1_25 : Rule :=
  ⟨"学校", "学校", "", "将场地出租给他人从事危险物品的贮存、生产和经营活动", .ban⟩
theorem rule_e27fb7a7b4a1_25 (e : Evidence) :
    review check_e27fb7a7b4a1_25 e = outcome check_e27fb7a7b4a1_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e27fb7a7b4a1_25.context = .yes ∧ e.party check_e27fb7a7b4a1_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e27fb7a7b4a1_25.action = .yes ∧ qualification check_e27fb7a7b4a1_25 e = .yes :=
  review_iff check_e27fb7a7b4a1_25 e
example : tests check_e27fb7a7b4a1_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第五十条（节选）　学校发生安全事故，学生及其家长、其他有关人员应当配合公安机关、有关部门及学校依法进行调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e27fb7a7b4a1_50 : Rule :=
  ⟨"学校发生安全事故", "学生及其家长、其他有关人员", "", "配合公安机关、有关部门及学校依法进行调查处理", .duty⟩
theorem rule_e27fb7a7b4a1_50 (e : Evidence) :
    review check_e27fb7a7b4a1_50 e = outcome check_e27fb7a7b4a1_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_e27fb7a7b4a1_50.context = .yes ∧ e.party check_e27fb7a7b4a1_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e27fb7a7b4a1_50.action = .yes ∧ qualification check_e27fb7a7b4a1_50 e = .yes :=
  review_iff check_e27fb7a7b4a1_50 e
example : tests check_e27fb7a7b4a1_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第十八条（节选）　生产经营单位应当将重大危险源数据、评估报告等资料报主管的负有安全生产监督管理职责的部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5ea0dcba52e_18 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "将重大危险源数据、评估报告等资料报主管的负有安全生产监督管理职责的部门备案", .duty⟩
theorem rule_d5ea0dcba52e_18 (e : Evidence) :
    review check_d5ea0dcba52e_18 e = outcome check_d5ea0dcba52e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5ea0dcba52e_18.context = .yes ∧ e.party check_d5ea0dcba52e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5ea0dcba52e_18.action = .yes ∧ qualification check_d5ea0dcba52e_18 e = .yes :=
  review_iff check_d5ea0dcba52e_18 e
example : tests check_d5ea0dcba52e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第四十五条（节选）　涉及液氨制冷的冷库以及制冷系统应当由具备冷库工程设计、压力管道设计资质的设计单位设计。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5ea0dcba52e_45 : Rule :=
  ⟨"涉及液氨制冷的冷库以及制冷系统", "本分句依上下文确定的适用主体", "", "由具备冷库工程设计、压力管道设计资质的设计单位设计", .duty⟩
theorem rule_d5ea0dcba52e_45 (e : Evidence) :
    review check_d5ea0dcba52e_45 e = outcome check_d5ea0dcba52e_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5ea0dcba52e_45.context = .yes ∧ e.party check_d5ea0dcba52e_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5ea0dcba52e_45.action = .yes ∧ qualification check_d5ea0dcba52e_45 e = .yes :=
  review_iff check_d5ea0dcba52e_45 e
example : tests check_d5ea0dcba52e_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第三十八条（节选）　各级人民政府及教育、公安、卫生、市场监督管理等有关部门应当按照各自职责依法维护学校周边秩序，为学校提供安全保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a9cad52974b_38 : Rule :=
  ⟨"各级人民政府及教育、公安、卫生、市场监督管理等有关部门", "各级人民政府及教育、公安、卫生、市场监督管理等有关部门", "", "按照各自职责依法维护学校周边秩序，为学校提供安全保障", .duty⟩
theorem rule_2a9cad52974b_38 (e : Evidence) :
    review check_2a9cad52974b_38 e = outcome check_2a9cad52974b_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a9cad52974b_38.context = .yes ∧ e.party check_2a9cad52974b_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a9cad52974b_38.action = .yes ∧ qualification check_2a9cad52974b_38 e = .yes :=
  review_iff check_2a9cad52974b_38 e
example : tests check_2a9cad52974b_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第十五条（节选）　永久基本农田经依法划定后，任何单位和个人不得擅自占用或者改变其用途。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2a70db78af1_15 : Rule :=
  ⟨"永久基本农田经依法划定后", "任何单位和个人", "擅自", "占用或者改变其用途", .ban⟩
theorem rule_d2a70db78af1_15 (e : Evidence) :
    review check_d2a70db78af1_15 e = outcome check_d2a70db78af1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2a70db78af1_15.context = .yes ∧ e.party check_d2a70db78af1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2a70db78af1_15.action = .yes ∧ qualification check_d2a70db78af1_15 e = .yes :=
  review_iff check_d2a70db78af1_15 e
example : tests check_d2a70db78af1_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第八条（节选）　工会应当动员和组织职工弘扬劳模精神、劳动精神、工匠精神，积极参加经济建设，开展群众性的合理化建议、技术革新、劳动和技能竞赛活动，努力完成生产任务和工作任务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d71271ee31c6_8 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "动员和组织职工弘扬劳模精神、劳动精神、工匠精神，积极参加经济建设，开展群众性的合理化建议、技术革新、劳动和技能竞赛活动，努力完成生产任务和工作任务", .duty⟩
theorem rule_d71271ee31c6_8 (e : Evidence) :
    review check_d71271ee31c6_8 e = outcome check_d71271ee31c6_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d71271ee31c6_8.context = .yes ∧ e.party check_d71271ee31c6_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d71271ee31c6_8.action = .yes ∧ qualification check_d71271ee31c6_8 e = .yes :=
  review_iff check_d71271ee31c6_8 e
example : tests check_d71271ee31c6_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第十七条（节选）　县级人民政府和森林经营单位应当加强森林防火基础设施建设，建立预测预报网络，建立森林防火组织，划定森林防火责任区，落实森林防火责任制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06e6f8ea9e51_17 : Rule :=
  ⟨"县级人民政府和森林经营单位", "县级人民政府和森林经营单位", "", "加强森林防火基础设施建设，建立预测预报网络，建立森林防火组织，划定森林防火责任区，落实森林防火责任制", .duty⟩
theorem rule_06e6f8ea9e51_17 (e : Evidence) :
    review check_06e6f8ea9e51_17 e = outcome check_06e6f8ea9e51_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_06e6f8ea9e51_17.context = .yes ∧ e.party check_06e6f8ea9e51_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06e6f8ea9e51_17.action = .yes ∧ qualification check_06e6f8ea9e51_17 e = .yes :=
  review_iff check_06e6f8ea9e51_17 e
example : tests check_06e6f8ea9e51_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第六条（节选）　县级以上人民政府渔业行政主管部门应当与公安、财政、自然资源、生态环境、交通运输、水行政、市场监督管理、林业和草原等主管部门相互协作，监督检查本办法的施行；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5926530a6f55_6 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门", "县级以上人民政府渔业行政主管部门", "", "与公安、财政、自然资源、生态环境、交通运输、水行政、市场监督管理、林业和草原等主管部门相互协作，监督检查本办法的施行", .duty⟩
theorem rule_5926530a6f55_6 (e : Evidence) :
    review check_5926530a6f55_6 e = outcome check_5926530a6f55_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5926530a6f55_6.context = .yes ∧ e.party check_5926530a6f55_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5926530a6f55_6.action = .yes ∧ qualification check_5926530a6f55_6 e = .yes :=
  review_iff check_5926530a6f55_6 e
example : tests check_5926530a6f55_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第二十九条（节选）　造成渔业资源损失的，建设单位应当予以补偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5926530a6f55_29 : Rule :=
  ⟨"造成渔业资源损失的", "建设单位", "", "予以补偿", .duty⟩
theorem rule_5926530a6f55_29 (e : Evidence) :
    review check_5926530a6f55_29 e = outcome check_5926530a6f55_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5926530a6f55_29.context = .yes ∧ e.party check_5926530a6f55_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5926530a6f55_29.action = .yes ∧ qualification check_5926530a6f55_29 e = .yes :=
  review_iff check_5926530a6f55_29 e
example : tests check_5926530a6f55_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第十三条（节选）　政府举办的科研机构、高等院校应当定期举办面向公众的公益性科普讲座。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af2c12cd3728_13 : Rule :=
  ⟨"政府举办的科研机构、高等院校", "本分句依上下文确定的适用主体", "定期", "举办面向公众的公益性科普讲座", .duty⟩
theorem rule_af2c12cd3728_13 (e : Evidence) :
    review check_af2c12cd3728_13 e = outcome check_af2c12cd3728_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_af2c12cd3728_13.context = .yes ∧ e.party check_af2c12cd3728_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af2c12cd3728_13.action = .yes ∧ qualification check_af2c12cd3728_13 e = .yes :=
  review_iff check_af2c12cd3728_13 e
example : tests check_af2c12cd3728_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第十九条（节选）　公园、医院、动物园、旅游景点、影剧院、体育场馆、商场、车站、机场等公共场所的公共宣传栏，应当有一定比例的科普内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af2c12cd3728_19 : Rule :=
  ⟨"公园、医院、动物园、旅游景点、影剧院、体育场馆、商场、车站、机场等公共场所的公共宣传栏，", "本分句依上下文确定的适用主体", "", "有一定比例的科普内容", .duty⟩
theorem rule_af2c12cd3728_19 (e : Evidence) :
    review check_af2c12cd3728_19 e = outcome check_af2c12cd3728_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_af2c12cd3728_19.context = .yes ∧ e.party check_af2c12cd3728_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af2c12cd3728_19.action = .yes ∧ qualification check_af2c12cd3728_19 e = .yes :=
  review_iff check_af2c12cd3728_19 e
example : tests check_af2c12cd3728_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第三十九条（节选）　旅游景区、医疗卫生机构、车站、机场和不实行对号入座的公共交通工具等为老年人提供优待服务的场所，应当设置老年人优待窗口、等候专区、老年人专座等助老设施，设置明显的优待服务标识，公示优待服务内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d192356ce639_39 : Rule :=
  ⟨"旅游景区、医疗卫生机构、车站、机场和不实行对号入座的公共交通工具等为老年人提供优待服务的场所，", "本分句依上下文确定的适用主体", "", "设置老年人优待窗口、等候专区、老年人专座等助老设施，设置明显的优待服务标识，公示优待服务内容", .duty⟩
theorem rule_d192356ce639_39 (e : Evidence) :
    review check_d192356ce639_39 e = outcome check_d192356ce639_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_d192356ce639_39.context = .yes ∧ e.party check_d192356ce639_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d192356ce639_39.action = .yes ∧ qualification check_d192356ce639_39 e = .yes :=
  review_iff check_d192356ce639_39 e
example : tests check_d192356ce639_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第七条（节选）　公安机关交通管理部门及其交通警察执行职务时，应当严格遵守和积极宣传道路交通安全法律、法规，公正、文明执法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4729a5747ba5_7 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察执行职务时，", "本分句依上下文确定的适用主体", "", "严格遵守和积极宣传道路交通安全法律、法规，公正、文明执法", .duty⟩
theorem rule_4729a5747ba5_7 (e : Evidence) :
    review check_4729a5747ba5_7 e = outcome check_4729a5747ba5_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4729a5747ba5_7.context = .yes ∧ e.party check_4729a5747ba5_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4729a5747ba5_7.action = .yes ∧ qualification check_4729a5747ba5_7 e = .yes :=
  review_iff check_4729a5747ba5_7 e
example : tests check_4729a5747ba5_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第四十条（节选）　举办大型群众性活动或者进行大范围施工，需要采取交通管制措施的，公安机关交通管理部门应当在5日前向社会公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4729a5747ba5_40 : Rule :=
  ⟨"举办大型群众性活动或者进行大范围施工，需要采取交通管制措施的", "公安机关交通管理部门", "", "在5日前向社会公告", .duty⟩
theorem rule_4729a5747ba5_40 (e : Evidence) :
    review check_4729a5747ba5_40 e = outcome check_4729a5747ba5_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_4729a5747ba5_40.context = .yes ∧ e.party check_4729a5747ba5_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4729a5747ba5_40.action = .yes ∧ qualification check_4729a5747ba5_40 e = .yes :=
  review_iff check_4729a5747ba5_40 e
example : tests check_4729a5747ba5_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第十四条（节选）　重点保护野生动物栖息地等需要特别保护的区域，任何组织和个人不得超过规定的排放标准排放污染物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9f667b498b0_14 : Rule :=
  ⟨"重点保护野生动物栖息地等需要特别保护的区域", "任何组织和个人", "", "超过规定的排放标准排放污染物", .ban⟩
theorem rule_d9f667b498b0_14 (e : Evidence) :
    review check_d9f667b498b0_14 e = outcome check_d9f667b498b0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9f667b498b0_14.context = .yes ∧ e.party check_d9f667b498b0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9f667b498b0_14.action = .yes ∧ qualification check_d9f667b498b0_14 e = .yes :=
  review_iff check_d9f667b498b0_14 e
example : tests check_d9f667b498b0_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第十六条（节选）　对于依法举行的集会、游行、示威，公安机关应当派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e4272cdcfeb_16 : Rule :=
  ⟨"对于依法举行的集会、游行、示威", "公安机关", "", "派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行", .duty⟩
theorem rule_0e4272cdcfeb_16 (e : Evidence) :
    review check_0e4272cdcfeb_16 e = outcome check_0e4272cdcfeb_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e4272cdcfeb_16.context = .yes ∧ e.party check_0e4272cdcfeb_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e4272cdcfeb_16.action = .yes ∧ qualification check_0e4272cdcfeb_16 e = .yes :=
  review_iff check_0e4272cdcfeb_16 e
example : tests check_0e4272cdcfeb_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第十七条（节选）　集会、游行、示威应当按照许可的目的、方式、标语、口号、起止时间、地点、路线、人数及其他事项和平地进行；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e4272cdcfeb_17 : Rule :=
  ⟨"集会、游行、示威", "本分句依上下文确定的适用主体", "", "按照许可的目的、方式、标语、口号、起止时间、地点、路线、人数及其他事项和平地进行", .duty⟩
theorem rule_0e4272cdcfeb_17 (e : Evidence) :
    review check_0e4272cdcfeb_17 e = outcome check_0e4272cdcfeb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e4272cdcfeb_17.context = .yes ∧ e.party check_0e4272cdcfeb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e4272cdcfeb_17.action = .yes ∧ qualification check_0e4272cdcfeb_17 e = .yes :=
  review_iff check_0e4272cdcfeb_17 e
example : tests check_0e4272cdcfeb_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第十九条（节选）　集会、游行、示威的负责人和其他维持秩序的人员应当分别佩带明显标志，听从现场维持秩序的人民警察指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e4272cdcfeb_19 : Rule :=
  ⟨"集会、游行、示威的负责人和其他维持秩序的人员", "集会、游行、示威的负责人和其他维持秩序的人员", "分别", "佩带明显标志，听从现场维持秩序的人民警察指挥", .duty⟩
theorem rule_0e4272cdcfeb_19 (e : Evidence) :
    review check_0e4272cdcfeb_19 e = outcome check_0e4272cdcfeb_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e4272cdcfeb_19.context = .yes ∧ e.party check_0e4272cdcfeb_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e4272cdcfeb_19.action = .yes ∧ qualification check_0e4272cdcfeb_19 e = .yes :=
  review_iff check_0e4272cdcfeb_19 e
example : tests check_0e4272cdcfeb_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第四条（节选）　高等教育应当以立德树人为根本任务，加强理想信念教育，将社会主义核心价值观融入教育教学全过程，与生产劳动和社会实践相结合，培养具有社会责任感、创新精神和实践能力的高级专门人才，使受教育者成为德、智、体、美、劳全面发展的社会主义建设者和接班人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebe976809862_4 : Rule :=
  ⟨"高等教育", "本分句依上下文确定的适用主体", "", "以立德树人为根本任务，加强理想信念教育，将社会主义核心价值观融入教育教学全过程，与生产劳动和社会实践相结合，培养具有社会责任感、创新精神和实践能力的高级专门人才，使受教育者成为德、智、体、美、劳全面发展的社会主义建设者和接班人", .duty⟩
theorem rule_ebe976809862_4 (e : Evidence) :
    review check_ebe976809862_4 e = outcome check_ebe976809862_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebe976809862_4.context = .yes ∧ e.party check_ebe976809862_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebe976809862_4.action = .yes ∧ qualification check_ebe976809862_4 e = .yes :=
  review_iff check_ebe976809862_4 e
example : tests check_ebe976809862_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第十三条（节选）　提交投标文件的投标人少于3个，或者经资格预审符合条件的投标人少于3个，应当依法重新组织招标。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18b91f7b3923_13 : Rule :=
  ⟨"提交投标文件的投标人少于3个，或者经资格预审符合条件的投标人少于3个，", "本分句依上下文确定的适用主体", "依法", "重新组织招标", .duty⟩
theorem rule_18b91f7b3923_13 (e : Evidence) :
    review check_18b91f7b3923_13 e = outcome check_18b91f7b3923_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b91f7b3923_13.context = .yes ∧ e.party check_18b91f7b3923_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b91f7b3923_13.action = .yes ∧ qualification check_18b91f7b3923_13 e = .yes :=
  review_iff check_18b91f7b3923_13 e
example : tests check_18b91f7b3923_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第十条（节选）　各级社会治安综合治理中心应当组织开展网格化服务管理工作，了解社情民意，排查各类治安隐患、矛盾纠纷和安全隐患，推动平安建设基础工作信息化、规范化、精细化，为平安建设工作提供支撑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2398f0b83a2f_10 : Rule :=
  ⟨"各级社会治安综合治理中心", "本分句依上下文确定的适用主体", "", "组织开展网格化服务管理工作，了解社情民意，排查各类治安隐患、矛盾纠纷和安全隐患，推动平安建设基础工作信息化、规范化、精细化，为平安建设工作提供支撑", .duty⟩
theorem rule_2398f0b83a2f_10 (e : Evidence) :
    review check_2398f0b83a2f_10 e = outcome check_2398f0b83a2f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2398f0b83a2f_10.context = .yes ∧ e.party check_2398f0b83a2f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2398f0b83a2f_10.action = .yes ∧ qualification check_2398f0b83a2f_10 e = .yes :=
  review_iff check_2398f0b83a2f_10 e
example : tests check_2398f0b83a2f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第十八条（节选）　相关企业应当健全安全管理制度，做好内部安全管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2398f0b83a2f_18 : Rule :=
  ⟨"相关企业", "相关企业", "", "健全安全管理制度，做好内部安全管理工作", .duty⟩
theorem rule_2398f0b83a2f_18 (e : Evidence) :
    review check_2398f0b83a2f_18 e = outcome check_2398f0b83a2f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2398f0b83a2f_18.context = .yes ∧ e.party check_2398f0b83a2f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2398f0b83a2f_18.action = .yes ∧ qualification check_2398f0b83a2f_18 e = .yes :=
  review_iff check_2398f0b83a2f_18 e
example : tests check_2398f0b83a2f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第三十六条（节选）　建设工程勘察、设计质量事故必须经取得鉴定资格的机构进行鉴定后确认。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b38087747f40_36 : Rule :=
  ⟨"建设工程勘察、设计质量事故", "本分句依上下文确定的适用主体", "", "经取得鉴定资格的机构进行鉴定后确认", .duty⟩
theorem rule_b38087747f40_36 (e : Evidence) :
    review check_b38087747f40_36 e = outcome check_b38087747f40_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b38087747f40_36.context = .yes ∧ e.party check_b38087747f40_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b38087747f40_36.action = .yes ∧ qualification check_b38087747f40_36 e = .yes :=
  review_iff check_b38087747f40_36 e
example : tests check_b38087747f40_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第八条（节选）　开发区应当整体建设基础设施项目，配套供电、供气、供热、供水、通信、交通、消防、防汛、人防、治污等设施，并同步建设公共信息、技术、物流等服务平台和必要的社会事业项目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce976d69f611_8 : Rule :=
  ⟨"开发区", "本分句依上下文确定的适用主体", "", "整体建设基础设施项目，配套供电、供气、供热、供水、通信、交通、消防、防汛、人防、治污等设施，并同步建设公共信息、技术、物流等服务平台和必要的社会事业项目", .duty⟩
theorem rule_ce976d69f611_8 (e : Evidence) :
    review check_ce976d69f611_8 e = outcome check_ce976d69f611_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce976d69f611_8.context = .yes ∧ e.party check_ce976d69f611_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce976d69f611_8.action = .yes ∧ qualification check_ce976d69f611_8 e = .yes :=
  review_iff check_ce976d69f611_8 e
example : tests check_ce976d69f611_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第三十一条（节选）　开发区应当培育和引进高新技术企业、科技型中小企业等创新主体，引导企业加大研发投入，与高等院校、科研机构建立长期合作机制，加强企业主导的产学研深度融合，推动科技成果转化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce976d69f611_31 : Rule :=
  ⟨"开发区", "本分句依上下文确定的适用主体", "", "培育和引进高新技术企业、科技型中小企业等创新主体，引导企业加大研发投入，与高等院校、科研机构建立长期合作机制，加强企业主导的产学研深度融合，推动科技成果转化", .duty⟩
theorem rule_ce976d69f611_31 (e : Evidence) :
    review check_ce976d69f611_31 e = outcome check_ce976d69f611_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce976d69f611_31.context = .yes ∧ e.party check_ce976d69f611_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce976d69f611_31.action = .yes ∧ qualification check_ce976d69f611_31 e = .yes :=
  review_iff check_ce976d69f611_31 e
example : tests check_ce976d69f611_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第六条（节选）　普通高等学校、技师学院、高级技工学校应当成立征兵工作领导小组，设立征兵工作站（以下统称院校征兵工作站），协助兵役机关办理征兵工作有关事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a825328a09d5_6 : Rule :=
  ⟨"普通高等学校、技师学院、高级技工学校", "普通高等学校、技师学院、高级技工学校", "", "成立征兵工作领导小组，设立征兵工作站（以下统称院校征兵工作站），协助兵役机关办理征兵工作有关事项", .duty⟩
theorem rule_a825328a09d5_6 (e : Evidence) :
    review check_a825328a09d5_6 e = outcome check_a825328a09d5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a825328a09d5_6.context = .yes ∧ e.party check_a825328a09d5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a825328a09d5_6.action = .yes ∧ qualification check_a825328a09d5_6 e = .yes :=
  review_iff check_a825328a09d5_6 e
example : tests check_a825328a09d5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第七条（节选）　县级以上人民政府兵役机关应当会同宣传部门组织网信、教育、文化和旅游等部门开展征兵宣传工作，鼓励公民积极应征，营造服役光荣的社会氛围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a825328a09d5_7 : Rule :=
  ⟨"县级以上人民政府兵役机关", "县级以上人民政府兵役机关", "", "会同宣传部门组织网信、教育、文化和旅游等部门开展征兵宣传工作，鼓励公民积极应征，营造服役光荣的社会氛围", .duty⟩
theorem rule_a825328a09d5_7 (e : Evidence) :
    review check_a825328a09d5_7 e = outcome check_a825328a09d5_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a825328a09d5_7.context = .yes ∧ e.party check_a825328a09d5_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a825328a09d5_7.action = .yes ∧ qualification check_a825328a09d5_7 e = .yes :=
  review_iff check_a825328a09d5_7 e
example : tests check_a825328a09d5_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第十三条（节选）　在审查起诉和审判阶段，律师会见在押的犯罪嫌疑人、被告人，羁押机关应当及时安排。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_772230c88c82_13 : Rule :=
  ⟨"在审查起诉和审判阶段，律师会见在押的犯罪嫌疑人、被告人", "羁押机关", "", "及时安排", .duty⟩
theorem rule_772230c88c82_13 (e : Evidence) :
    review check_772230c88c82_13 e = outcome check_772230c88c82_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_772230c88c82_13.context = .yes ∧ e.party check_772230c88c82_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_772230c88c82_13.action = .yes ∧ qualification check_772230c88c82_13 e = .yes :=
  review_iff check_772230c88c82_13 e
example : tests check_772230c88c82_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第十二条（节选）　整沟治理涉及矿山生态修复的，应当因地制宜对开采活动造成的岩坑、采空区、裸露山体采取消除地质灾害隐患、土地复垦、恢复植被等措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fc4d16f0a1f_12 : Rule :=
  ⟨"整沟治理涉及矿山生态修复的，", "本分句依上下文确定的适用主体", "", "因地制宜对开采活动造成的岩坑、采空区、裸露山体采取消除地质灾害隐患、土地复垦、恢复植被等措施", .duty⟩
theorem rule_7fc4d16f0a1f_12 (e : Evidence) :
    review check_7fc4d16f0a1f_12 e = outcome check_7fc4d16f0a1f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fc4d16f0a1f_12.context = .yes ∧ e.party check_7fc4d16f0a1f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fc4d16f0a1f_12.action = .yes ∧ qualification check_7fc4d16f0a1f_12 e = .yes :=
  review_iff check_7fc4d16f0a1f_12 e
example : tests check_7fc4d16f0a1f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第二十条（节选）　开采矿产资源涉及文物保护单位的保护范围和建设控制地带的，应当按照国家有关规定采取保护措施，确保文物安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8ccdbd0218a_20 : Rule :=
  ⟨"开采矿产资源涉及文物保护单位的保护范围和建设控制地带的，", "本分句依上下文确定的适用主体", "", "按照国家有关规定采取保护措施，确保文物安全", .duty⟩
theorem rule_b8ccdbd0218a_20 (e : Evidence) :
    review check_b8ccdbd0218a_20 e = outcome check_b8ccdbd0218a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8ccdbd0218a_20.context = .yes ∧ e.party check_b8ccdbd0218a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8ccdbd0218a_20.action = .yes ∧ qualification check_b8ccdbd0218a_20 e = .yes :=
  review_iff check_b8ccdbd0218a_20 e
example : tests check_b8ccdbd0218a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第二十条（节选）　任何单位和个人未经气象主管部门批准，不得进行增雨（雪）、防雹作业。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01531b6967f5_20 : Rule :=
  ⟨"任何单位和个人未经气象主管部门批准，", "本分句依上下文确定的适用主体", "", "进行增雨（雪）、防雹作业", .ban⟩
theorem rule_01531b6967f5_20 (e : Evidence) :
    review check_01531b6967f5_20 e = outcome check_01531b6967f5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_01531b6967f5_20.context = .yes ∧ e.party check_01531b6967f5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01531b6967f5_20.action = .yes ∧ qualification check_01531b6967f5_20 e = .yes :=
  review_iff check_01531b6967f5_20 e
example : tests check_01531b6967f5_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第二十条（节选）　在汾河流域内排放工业废水，应当执行国家或者地方规定的排放标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65a5093646bd_20 : Rule :=
  ⟨"在汾河流域内排放工业废水，", "本分句依上下文确定的适用主体", "", "执行国家或者地方规定的排放标准", .duty⟩
theorem rule_65a5093646bd_20 (e : Evidence) :
    review check_65a5093646bd_20 e = outcome check_65a5093646bd_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_65a5093646bd_20.context = .yes ∧ e.party check_65a5093646bd_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65a5093646bd_20.action = .yes ∧ qualification check_65a5093646bd_20 e = .yes :=
  review_iff check_65a5093646bd_20 e
example : tests check_65a5093646bd_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第二十七条（节选）　办理法律援助案件的律师自案件审查起诉之日起，可以依法对案卷材料进行查阅、摘抄、复制，并遵守相关保密规定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b0efa5aada2_27 : Rule :=
  ⟨"办理法律援助案件的律师自案件审查起诉之日起，", "本分句依上下文确定的适用主体", "依法", "对案卷材料进行查阅、摘抄、复制，并遵守相关保密规定", .choice⟩
theorem rule_5b0efa5aada2_27 (e : Evidence) :
    review check_5b0efa5aada2_27 e = outcome check_5b0efa5aada2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b0efa5aada2_27.context = .yes ∧ e.party check_5b0efa5aada2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b0efa5aada2_27.action = .yes ∧ qualification check_5b0efa5aada2_27 e = .yes :=
  review_iff check_5b0efa5aada2_27 e
example : tests check_5b0efa5aada2_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第二十二条（节选）　消防技术服务机构从事消防技术服务活动应当签订消防技术服务合同，并自签订合同一个月内建立消防技术服务档案，客观、真实、完整记录消防技术服务活动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_926a84e4ae54_22 : Rule :=
  ⟨"消防技术服务机构从事消防技术服务活动", "消防技术服务机构从事消防技术服务活动", "", "签订消防技术服务合同，并自签订合同一个月内建立消防技术服务档案，客观、真实、完整记录消防技术服务活动", .duty⟩
theorem rule_926a84e4ae54_22 (e : Evidence) :
    review check_926a84e4ae54_22 e = outcome check_926a84e4ae54_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_926a84e4ae54_22.context = .yes ∧ e.party check_926a84e4ae54_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_926a84e4ae54_22.action = .yes ∧ qualification check_926a84e4ae54_22 e = .yes :=
  review_iff check_926a84e4ae54_22 e
example : tests check_926a84e4ae54_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第四十五条（节选）　城市轨道交通、高速公路特长隧道的运营管理单位根据消防安全工作的需要，可以建立单位专职消防队。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_926a84e4ae54_45 : Rule :=
  ⟨"城市轨道交通、高速公路特长隧道的运营管理单位根据消防安全工作的需要，", "本分句依上下文确定的适用主体", "", "建立单位专职消防队", .choice⟩
theorem rule_926a84e4ae54_45 (e : Evidence) :
    review check_926a84e4ae54_45 e = outcome check_926a84e4ae54_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_926a84e4ae54_45.context = .yes ∧ e.party check_926a84e4ae54_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_926a84e4ae54_45.action = .yes ∧ qualification check_926a84e4ae54_45 e = .yes :=
  review_iff check_926a84e4ae54_45 e
example : tests check_926a84e4ae54_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第四十九条（节选）　公安、自然资源、生态环境、住房和城乡建设、交通运输、卫生健康、文化和旅游、应急管理、气象等部门和供水、供电、供气、通信、医疗救护等单位，应当按照职责做好灭火救援有关工作，并与消防救援机构建立信息共享机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_926a84e4ae54_49 : Rule :=
  ⟨"公安、自然资源、生态环境、住房和城乡建设、交通运输、卫生健康、文化和旅游、应急管理、气象等部门和供水、供电、供气、通信、医疗救护等单位，", "本分句依上下文确定的适用主体", "", "按照职责做好灭火救援有关工作，并与消防救援机构建立信息共享机制", .duty⟩
theorem rule_926a84e4ae54_49 (e : Evidence) :
    review check_926a84e4ae54_49 e = outcome check_926a84e4ae54_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_926a84e4ae54_49.context = .yes ∧ e.party check_926a84e4ae54_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_926a84e4ae54_49.action = .yes ∧ qualification check_926a84e4ae54_49 e = .yes :=
  review_iff check_926a84e4ae54_49 e
example : tests check_926a84e4ae54_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第五十六条（节选）　市场监督管理部门应当对不合格或者国家明令淘汰的消防产品的生产者、销售者依法查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_926a84e4ae54_56 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "", "对不合格或者国家明令淘汰的消防产品的生产者、销售者依法查处", .duty⟩
theorem rule_926a84e4ae54_56 (e : Evidence) :
    review check_926a84e4ae54_56 e = outcome check_926a84e4ae54_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_926a84e4ae54_56.context = .yes ∧ e.party check_926a84e4ae54_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_926a84e4ae54_56.action = .yes ∧ qualification check_926a84e4ae54_56 e = .yes :=
  review_iff check_926a84e4ae54_56 e
example : tests check_926a84e4ae54_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第十条（节选）　城镇燃气发展专项规划应当覆盖具备燃气发展条件的乡（镇）、村。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4af4c06e380b_10 : Rule :=
  ⟨"城镇燃气发展专项规划", "城镇燃气发展专项规划", "", "覆盖具备燃气发展条件的乡（镇）、村", .duty⟩
theorem rule_4af4c06e380b_10 (e : Evidence) :
    review check_4af4c06e380b_10 e = outcome check_4af4c06e380b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4af4c06e380b_10.context = .yes ∧ e.party check_4af4c06e380b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4af4c06e380b_10.action = .yes ∧ qualification check_4af4c06e380b_10 e = .yes :=
  review_iff check_4af4c06e380b_10 e
example : tests check_4af4c06e380b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第五十一条（节选）　运行电磁辐射设施、设备的企业事业单位，应当采取有效措施，确保电磁辐射设施、设备的管理、运行符合国家有关规定和要求，防止、减轻电磁辐射污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56943767deaf_51 : Rule :=
  ⟨"运行电磁辐射设施、设备的企业事业单位，", "本分句依上下文确定的适用主体", "", "采取有效措施，确保电磁辐射设施、设备的管理、运行符合国家有关规定和要求，防止、减轻电磁辐射污染", .duty⟩
theorem rule_56943767deaf_51 (e : Evidence) :
    review check_56943767deaf_51 e = outcome check_56943767deaf_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_56943767deaf_51.context = .yes ∧ e.party check_56943767deaf_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56943767deaf_51.action = .yes ∧ qualification check_56943767deaf_51 e = .yes :=
  review_iff check_56943767deaf_51 e
example : tests check_56943767deaf_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第六条（节选）　电力设施所有权人应当建立健全安全管理和保卫制度，开展电力设施治安风险等级评估，保证相关资金投入，落实技术、设备、人员等防范措施，按照有关规范对电力设施进行巡视、维护、检修，消除隐患，保障电力设施安全运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4992678c1e0e_6 : Rule :=
  ⟨"电力设施所有权人", "电力设施所有权人", "", "建立健全安全管理和保卫制度，开展电力设施治安风险等级评估，保证相关资金投入，落实技术、设备、人员等防范措施，按照有关规范对电力设施进行巡视、维护、检修，消除隐患，保障电力设施安全运行", .duty⟩
theorem rule_4992678c1e0e_6 (e : Evidence) :
    review check_4992678c1e0e_6 e = outcome check_4992678c1e0e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4992678c1e0e_6.context = .yes ∧ e.party check_4992678c1e0e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4992678c1e0e_6.action = .yes ∧ qualification check_4992678c1e0e_6 e = .yes :=
  review_iff check_4992678c1e0e_6 e
example : tests check_4992678c1e0e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第二十九条（节选）　大型车辆通行频繁的道路，应当在机动车右转弯位置设置右转弯导向线和危险警示区，防止大型车辆右转弯时与电动自行车发生刮擦、碾压等交通事故。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dadaa28b07cc_29 : Rule :=
  ⟨"大型车辆通行频繁的道路，", "本分句依上下文确定的适用主体", "", "在机动车右转弯位置设置右转弯导向线和危险警示区，防止大型车辆右转弯时与电动自行车发生刮擦、碾压等交通事故", .duty⟩
theorem rule_dadaa28b07cc_29 (e : Evidence) :
    review check_dadaa28b07cc_29 e = outcome check_dadaa28b07cc_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_dadaa28b07cc_29.context = .yes ∧ e.party check_dadaa28b07cc_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dadaa28b07cc_29.action = .yes ∧ qualification check_dadaa28b07cc_29 e = .yes :=
  review_iff check_dadaa28b07cc_29 e
example : tests check_dadaa28b07cc_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第十四条（节选）　县级以上人民政府及有关部门和单位、乡（镇）人民政府、街道办事处、专业机构和专业监测网点，应当实行二十四小时值班制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b529a425401_14 : Rule :=
  ⟨"县级以上人民政府及有关部门和单位、乡（镇）人民政府、街道办事处、专业机构和专业监测网点，", "本分句依上下文确定的适用主体", "", "实行二十四小时值班制度", .duty⟩
theorem rule_3b529a425401_14 (e : Evidence) :
    review check_3b529a425401_14 e = outcome check_3b529a425401_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b529a425401_14.context = .yes ∧ e.party check_3b529a425401_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b529a425401_14.action = .yes ∧ qualification check_3b529a425401_14 e = .yes :=
  review_iff check_3b529a425401_14 e
example : tests check_3b529a425401_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第二十条（节选）　机关、团体、企业、事业单位应当建立应急管理培训制度，组织本单位人员进行突发事件应对相关法律、法规以及应急知识等方面的教育培训，定期开展应急演练，提高处置突发事件的能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b529a425401_20 : Rule :=
  ⟨"机关、团体、企业、事业单位", "机关、团体、企业、事业单位", "", "建立应急管理培训制度，组织本单位人员进行突发事件应对相关法律、法规以及应急知识等方面的教育培训，定期开展应急演练，提高处置突发事件的能力", .duty⟩
theorem rule_3b529a425401_20 (e : Evidence) :
    review check_3b529a425401_20 e = outcome check_3b529a425401_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b529a425401_20.context = .yes ∧ e.party check_3b529a425401_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b529a425401_20.action = .yes ∧ qualification check_3b529a425401_20 e = .yes :=
  review_iff check_3b529a425401_20 e
example : tests check_3b529a425401_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第十三条（节选）　县级以上人民政府应当健全农业自然灾害和生物灾害监测预警体系、防灾减灾救灾工作体系，加强干旱、洪涝、倒春寒、干热风、风雹等灾害防御技术应用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1921ee1cca1e_13 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "健全农业自然灾害和生物灾害监测预警体系、防灾减灾救灾工作体系，加强干旱、洪涝、倒春寒、干热风、风雹等灾害防御技术应用", .duty⟩
theorem rule_1921ee1cca1e_13 (e : Evidence) :
    review check_1921ee1cca1e_13 e = outcome check_1921ee1cca1e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1921ee1cca1e_13.context = .yes ∧ e.party check_1921ee1cca1e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1921ee1cca1e_13.action = .yes ∧ qualification check_1921ee1cca1e_13 e = .yes :=
  review_iff check_1921ee1cca1e_13 e
example : tests check_1921ee1cca1e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第十六条（节选）　县级以上红十字会应当参与、推动无偿献血的知识普及、宣传动员、志愿服务和奖励激励等工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff18f64d3188_16 : Rule :=
  ⟨"县级以上红十字会", "本分句依上下文确定的适用主体", "", "参与、推动无偿献血的知识普及、宣传动员、志愿服务和奖励激励等工作", .duty⟩
theorem rule_ff18f64d3188_16 (e : Evidence) :
    review check_ff18f64d3188_16 e = outcome check_ff18f64d3188_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff18f64d3188_16.context = .yes ∧ e.party check_ff18f64d3188_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff18f64d3188_16.action = .yes ∧ qualification check_ff18f64d3188_16 e = .yes :=
  review_iff check_ff18f64d3188_16 e
example : tests check_ff18f64d3188_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第三十三条（节选）　公安、交通运输、民航、铁路、税务、海关、邮政等部门和单位对红十字会接受境内外援助或者捐赠用于救助和公益事业的款物，应当按照有关规定优先办理有关手续、减免相关税费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff18f64d3188_33 : Rule :=
  ⟨"公安、交通运输、民航、铁路、税务、海关、邮政等部门和单位对红十字会接受境内外援助或者捐赠用于救助和公益事业的款物，", "本分句依上下文确定的适用主体", "", "按照有关规定优先办理有关手续、减免相关税费", .duty⟩
theorem rule_ff18f64d3188_33 (e : Evidence) :
    review check_ff18f64d3188_33 e = outcome check_ff18f64d3188_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff18f64d3188_33.context = .yes ∧ e.party check_ff18f64d3188_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff18f64d3188_33.action = .yes ∧ qualification check_ff18f64d3188_33 e = .yes :=
  review_iff check_ff18f64d3188_33 e
example : tests check_ff18f64d3188_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第三条（节选）　经济林发展应当体现生物多样性保护，统筹生态效益、经济效益、社会效益，坚持因地制宜、特色发展、政府引导、市场主导、社会参与的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ec36233b1da_3 : Rule :=
  ⟨"经济林发展", "本分句依上下文确定的适用主体", "", "体现生物多样性保护，统筹生态效益、经济效益、社会效益，坚持因地制宜、特色发展、政府引导、市场主导、社会参与的原则", .duty⟩
theorem rule_9ec36233b1da_3 (e : Evidence) :
    review check_9ec36233b1da_3 e = outcome check_9ec36233b1da_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ec36233b1da_3.context = .yes ∧ e.party check_9ec36233b1da_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ec36233b1da_3.action = .yes ∧ qualification check_9ec36233b1da_3 e = .yes :=
  review_iff check_9ec36233b1da_3 e
example : tests check_9ec36233b1da_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第十七条（节选）　因见义勇为致残、牺牲，其医疗费超过5万元的，超出部分应当由县（市、区）见义勇为专项资金（第十五条第一款规定的见义勇为人员所在单位）、设区的市见义勇为专项资金和省见义勇为基金共同支付，具体办法由省人民政府制定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc1593e02c5e_17 : Rule :=
  ⟨"因见义勇为致残、牺牲，其医疗费超过5万元的，超出部分", "本分句依上下文确定的适用主体", "", "由县（市、区）见义勇为专项资金（第十五条第一款规定的见义勇为人员所在单位）、设区的市见义勇为专项资金和省见义勇为基金共同支付，具体办法由省人民政府制定", .duty⟩
theorem rule_bc1593e02c5e_17 (e : Evidence) :
    review check_bc1593e02c5e_17 e = outcome check_bc1593e02c5e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc1593e02c5e_17.context = .yes ∧ e.party check_bc1593e02c5e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc1593e02c5e_17.action = .yes ∧ qualification check_bc1593e02c5e_17 e = .yes :=
  review_iff check_bc1593e02c5e_17 e
example : tests check_bc1593e02c5e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第三条（节选）　辅警应当严格按照国务院有关规定履行职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffd170fc038b_3 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "严格按照国务院有关规定履行职责", .duty⟩
theorem rule_ffd170fc038b_3 (e : Evidence) :
    review check_ffd170fc038b_3 e = outcome check_ffd170fc038b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffd170fc038b_3.context = .yes ∧ e.party check_ffd170fc038b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffd170fc038b_3.action = .yes ∧ qualification check_ffd170fc038b_3 e = .yes :=
  review_iff check_ffd170fc038b_3 e
example : tests check_ffd170fc038b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第二十六条（节选）　辅警应当按照规定配发统一的工作证件，统一着装、统一标识，持证上岗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffd170fc038b_26 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "按照规定配发统一的工作证件，统一着装、统一标识，持证上岗", .duty⟩
theorem rule_ffd170fc038b_26 (e : Evidence) :
    review check_ffd170fc038b_26 e = outcome check_ffd170fc038b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffd170fc038b_26.context = .yes ∧ e.party check_ffd170fc038b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffd170fc038b_26.action = .yes ∧ qualification check_ffd170fc038b_26 e = .yes :=
  review_iff check_ffd170fc038b_26 e
example : tests check_ffd170fc038b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第十二条（节选）　为社会提供公证数据的产品质量检验机构和计量公证服务机构，必须经省技术监督行政部门计量认证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2127be64680_12 : Rule :=
  ⟨"为社会提供公证数据的产品质量检验机构和计量公证服务机构，", "本分句依上下文确定的适用主体", "", "经省技术监督行政部门计量认证", .duty⟩
theorem rule_e2127be64680_12 (e : Evidence) :
    review check_e2127be64680_12 e = outcome check_e2127be64680_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2127be64680_12.context = .yes ∧ e.party check_e2127be64680_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2127be64680_12.action = .yes ∧ qualification check_e2127be64680_12 e = .yes :=
  review_iff check_e2127be64680_12 e
example : tests check_e2127be64680_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第三十四条（节选）　道路运输经营者应当确保卫星定位装置正常使用，保持车辆运行实时在线。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_299b4f41a4cb_34 : Rule :=
  ⟨"道路运输经营者", "道路运输经营者", "", "确保卫星定位装置正常使用，保持车辆运行实时在线", .duty⟩
theorem rule_299b4f41a4cb_34 (e : Evidence) :
    review check_299b4f41a4cb_34 e = outcome check_299b4f41a4cb_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_299b4f41a4cb_34.context = .yes ∧ e.party check_299b4f41a4cb_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_299b4f41a4cb_34.action = .yes ∧ qualification check_299b4f41a4cb_34 e = .yes :=
  review_iff check_299b4f41a4cb_34 e
example : tests check_299b4f41a4cb_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第三条（节选）　非物质文化遗产保护工作应当坚持中国共产党的领导，贯彻保护为主、抢救第一、合理利用、传承发展的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44f8e6b58630_3 : Rule :=
  ⟨"非物质文化遗产保护工作", "非物质文化遗产保护工作", "", "坚持中国共产党的领导，贯彻保护为主、抢救第一、合理利用、传承发展的方针", .duty⟩
theorem rule_44f8e6b58630_3 (e : Evidence) :
    review check_44f8e6b58630_3 e = outcome check_44f8e6b58630_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_44f8e6b58630_3.context = .yes ∧ e.party check_44f8e6b58630_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44f8e6b58630_3.action = .yes ∧ qualification check_44f8e6b58630_3 e = .yes :=
  review_iff check_44f8e6b58630_3 e
example : tests check_44f8e6b58630_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第六条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及有关社会组织，应当通过搭建公益平台、组建志愿服务队、培养社会工作者等方式，为预防未成年人犯罪工作培育社会力量，提供支持服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2e5ce352c7f_6 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及有关社会组织，", "本分句依上下文确定的适用主体", "", "通过搭建公益平台、组建志愿服务队、培养社会工作者等方式，为预防未成年人犯罪工作培育社会力量，提供支持服务", .duty⟩
theorem rule_e2e5ce352c7f_6 (e : Evidence) :
    review check_e2e5ce352c7f_6 e = outcome check_e2e5ce352c7f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2e5ce352c7f_6.context = .yes ∧ e.party check_e2e5ce352c7f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2e5ce352c7f_6.action = .yes ∧ qualification check_e2e5ce352c7f_6 e = .yes :=
  review_iff check_e2e5ce352c7f_6 e
example : tests check_e2e5ce352c7f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第二十四条（节选）　公安机关、居民委员会、村民委员会发现本辖区内未成年人有不良行为的，应当及时制止，督促其父母或者其他监护人履行家庭教育责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2e5ce352c7f_24 : Rule :=
  ⟨"公安机关、居民委员会、村民委员会发现本辖区内未成年人有不良行为的，", "本分句依上下文确定的适用主体", "及时", "制止，督促其父母或者其他监护人履行家庭教育责任", .duty⟩
theorem rule_e2e5ce352c7f_24 (e : Evidence) :
    review check_e2e5ce352c7f_24 e = outcome check_e2e5ce352c7f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2e5ce352c7f_24.context = .yes ∧ e.party check_e2e5ce352c7f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2e5ce352c7f_24.action = .yes ∧ qualification check_e2e5ce352c7f_24 e = .yes :=
  review_iff check_e2e5ce352c7f_24 e
example : tests check_e2e5ce352c7f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第三十一条（节选）　公安机关对有严重不良行为的未成年人进行矫治教育，可以根据需要会同教育、民政、人力资源和社会保障、司法行政、人民检察院、人民法院、共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会等部门或者单位，以及学校、居民委员会、村民委员会、社会工作服务机构，对未成年人开展法治教育、心理疏导和生活救助。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2e5ce352c7f_31 : Rule :=
  ⟨"公安机关对有严重不良行为的未成年人进行矫治教育，", "本分句依上下文确定的适用主体", "", "根据需要会同教育、民政、人力资源和社会保障、司法行政、人民检察院、人民法院、共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会等部门或者单位，以及学校、居民委员会、村民委员会、社会工作服务机构，对未成年人开展法治教育、心理疏导和生活救助", .choice⟩
theorem rule_e2e5ce352c7f_31 (e : Evidence) :
    review check_e2e5ce352c7f_31 e = outcome check_e2e5ce352c7f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2e5ce352c7f_31.context = .yes ∧ e.party check_e2e5ce352c7f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2e5ce352c7f_31.action = .yes ∧ qualification check_e2e5ce352c7f_31 e = .yes :=
  review_iff check_e2e5ce352c7f_31 e
example : tests check_e2e5ce352c7f_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第四十九条（节选）　因塌方、山体滑坡、水毁等严重自然灾害或者其他紧急情况，影响高速公路正常通行的，高速公路经营者应当采取应急措施，设置明显标志，立即组织抢修，及时报告省人民政府交通运输主管部门和公安机关交通管理部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc3d1024eb4a_49 : Rule :=
  ⟨"因塌方、山体滑坡、水毁等严重自然灾害或者其他紧急情况，影响高速公路正常通行的", "高速公路经营者", "", "采取应急措施，设置明显标志，立即组织抢修，及时报告省人民政府交通运输主管部门和公安机关交通管理部门", .duty⟩
theorem rule_bc3d1024eb4a_49 (e : Evidence) :
    review check_bc3d1024eb4a_49 e = outcome check_bc3d1024eb4a_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc3d1024eb4a_49.context = .yes ∧ e.party check_bc3d1024eb4a_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc3d1024eb4a_49.action = .yes ∧ qualification check_bc3d1024eb4a_49 e = .yes :=
  review_iff check_bc3d1024eb4a_49 e
example : tests check_bc3d1024eb4a_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第七十三条（节选）　县级以上人民政府公安、自然资源、生态环境、住房和城乡建设、交通运输、水行政、农业农村、文化和旅游、文物、林业和草原等有关部门，应当按照职责分工对保护、开发、建设活动实施监督管理，依法查处破坏黄河流域生态保护和高质量发展活动的违法行为，对黄河流域跨行政区域、生态敏感区域、生态环境违法案件高发区域以及重大违法案件，依法开展联合执法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0ce3311300c_73 : Rule :=
  ⟨"县级以上人民政府公安、自然资源、生态环境、住房和城乡建设、交通运输、水行政、农业农村、文化和旅游、文物、林业和草原等有关部门，", "本分句依上下文确定的适用主体", "", "按照职责分工对保护、开发、建设活动实施监督管理，依法查处破坏黄河流域生态保护和高质量发展活动的违法行为，对黄河流域跨行政区域、生态敏感区域、生态环境违法案件高发区域以及重大违法案件，依法开展联合执法", .duty⟩
theorem rule_e0ce3311300c_73 (e : Evidence) :
    review check_e0ce3311300c_73 e = outcome check_e0ce3311300c_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0ce3311300c_73.context = .yes ∧ e.party check_e0ce3311300c_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0ce3311300c_73.action = .yes ∧ qualification check_e0ce3311300c_73 e = .yes :=
  review_iff check_e0ce3311300c_73 e
example : tests check_e0ce3311300c_73 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
