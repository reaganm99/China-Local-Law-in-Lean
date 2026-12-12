import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第九条（节选）　市、县级人民政府应当建立传统地方戏剧保护名录，实行动态管理并向社会公布。
并列两项任务
-/
def check_16727c12d46f_9 : Rule := ⟨"市、县级人民政府", "建立传统地方戏剧保护名录", "实行动态管理并向社会公布", []⟩
theorem rule_16727c12d46f_9 (x : Record) :
    review check_16727c12d46f_9 x = .missing ↔ gap check_16727c12d46f_9 x :=
  missing_iff check_16727c12d46f_9 x
example : tests check_16727c12d46f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第十五条（节选）　市、县级人民政府应当建立完善传统地方戏剧人才培养体系，加强传统地方戏剧编剧、导演、舞美、音乐、表演、经营管理等人才培育。
并列两项任务
-/
def check_16727c12d46f_15 : Rule := ⟨"市、县级人民政府", "建立完善传统地方戏剧人才培养体系", "加强传统地方戏剧编剧、导演、舞美、音乐、表演、经营管理等人才培育", []⟩
theorem rule_16727c12d46f_15 (x : Record) :
    review check_16727c12d46f_15 x = .missing ↔ gap check_16727c12d46f_15 x :=
  missing_iff check_16727c12d46f_15 x
example : tests check_16727c12d46f_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第二十六条（节选）　市、县级人民政府文化、市场监管、住房城乡建设、公安等部门应当加强对传统地方戏剧演出市场、演出场所的监督管理，保障传统地方戏剧演出市场健康发展。
并列两项任务
-/
def check_16727c12d46f_26 : Rule := ⟨"市、县级人民政府文化、市场监管、住房城乡建设、公安等部门", "加强对传统地方戏剧演出市场、演出场所的监督管理", "保障传统地方戏剧演出市场健康发展", []⟩
theorem rule_16727c12d46f_26 (x : Record) :
    review check_16727c12d46f_26 x = .missing ↔ gap check_16727c12d46f_26 x :=
  missing_iff check_16727c12d46f_26 x
example : tests check_16727c12d46f_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第五条（节选）　市、县级人民政府应当设立历史文化名城、名镇、名村和传统村落保护委员会，统筹负责本行政区域内历史文化名城、名镇、名村和传统村落保护工作的指导、协调、监督。
并列两项任务
-/
def check_35a9ae37604f_5 : Rule := ⟨"市、县级人民政府", "设立历史文化名城、名镇、名村和传统村落保护委员会", "统筹负责本行政区域内历史文化名城、名镇、名村和传统村落保护工作的指导、协调、监督", []⟩
theorem rule_35a9ae37604f_5 (x : Record) :
    review check_35a9ae37604f_5 x = .missing ↔ gap check_35a9ae37604f_5 x :=
  missing_iff check_35a9ae37604f_5 x
example : tests check_35a9ae37604f_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第三十四条（节选）　市、县级人民政府应当加强历史文化名村和传统村落的连片保护利用工作，统筹规划建设区域基础设施、公共服务设施和旅游接待设施，优化整合传统资源，提升整体保护和综合利用水平。
并列四项任务
-/
def check_35a9ae37604f_34 : Rule := ⟨"市、县级人民政府", "加强历史文化名村和传统村落的连片保护利用工作", "统筹规划建设区域基础设施、公共服务设施和旅游接待设施", ["优化整合传统资源", "提升整体保护和综合利用水平"]⟩
theorem rule_35a9ae37604f_34 (x : Record) :
    review check_35a9ae37604f_34 x = .missing ↔ gap check_35a9ae37604f_34 x :=
  missing_iff check_35a9ae37604f_34 x
example : tests check_35a9ae37604f_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第八条（节选）　市、县级人民政府应当统筹管网工程建设资金来源，支持通过政府和社会资本合作、混合经营等方式，引导社会资本有序参与供热经营活动。
并列三项任务
-/
def check_f0c5a083d1f8_8 : Rule := ⟨"市、县级人民政府", "统筹管网工程建设资金来源", "支持通过政府和社会资本合作、混合经营等方式", ["引导社会资本有序参与供热经营活动"]⟩
theorem rule_f0c5a083d1f8_8 (x : Record) :
    review check_f0c5a083d1f8_8 x = .missing ↔ gap check_f0c5a083d1f8_8 x :=
  missing_iff check_f0c5a083d1f8_8 x
example : tests check_f0c5a083d1f8_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第七条（节选）　市、县（市、区）城市排水主管部门应当加强城市排水雨污分流制度宣传，普及城市排水的法律、法规知识，提高公众保护城市水环境的意识，推动公众参与城市排水设施保护。
并列四项任务
-/
def check_b6fa0ff1c522_7 : Rule := ⟨"市、县（市、区）城市排水主管部门", "加强城市排水雨污分流制度宣传", "普及城市排水的法律、法规知识", ["提高公众保护城市水环境的意识", "推动公众参与城市排水设施保护"]⟩
theorem rule_b6fa0ff1c522_7 (x : Record) :
    review check_b6fa0ff1c522_7 x = .missing ↔ gap check_b6fa0ff1c522_7 x :=
  missing_iff check_b6fa0ff1c522_7 x
example : tests check_b6fa0ff1c522_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当组织规划、城管、水利、气象、公安交警、建设、电力等部门、单位采取相应的预防治理措施，建立城市内涝防治、会商、联动机制。
并列两项任务
-/
def check_b6fa0ff1c522_24 : Rule := ⟨"市、县（市、区）人民政府", "组织规划、城管、水利、气象、公安交警、建设、电力等部门、单位采取相应的预防治理措施", "建立城市内涝防治、会商、联动机制", []⟩
theorem rule_b6fa0ff1c522_24 (x : Record) :
    review check_b6fa0ff1c522_24 x = .missing ↔ gap check_b6fa0ff1c522_24 x :=
  missing_iff check_b6fa0ff1c522_24 x
example : tests check_b6fa0ff1c522_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第三十三条（节选）　行政审批、住房城乡建设、自然资源和规划等部门应当优化项目实施审批流程，建立科学合理的并联审批工作机制，提高项目审批效率。
并列三项任务
-/
def check_6e7ba13f4f1d_33 : Rule := ⟨"行政审批、住房城乡建设、自然资源和规划等部门", "优化项目实施审批流程", "建立科学合理的并联审批工作机制", ["提高项目审批效率"]⟩
theorem rule_6e7ba13f4f1d_33 (x : Record) :
    review check_6e7ba13f4f1d_33 x = .missing ↔ gap check_6e7ba13f4f1d_33 x :=
  missing_iff check_6e7ba13f4f1d_33 x
example : tests check_6e7ba13f4f1d_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当采取有效措施，促进妇女接受继续教育、职业教育和实用技术培训，提高妇女的劳动能力、综合素质和就业创业能力。
并列三项任务
-/
def check_b5fa0ed35a9c_10 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "采取有效措施", "促进妇女接受继续教育、职业教育和实用技术培训", ["提高妇女的劳动能力、综合素质和就业创业能力"]⟩
theorem rule_b5fa0ed35a9c_10 (x : Record) :
    review check_b5fa0ed35a9c_10 x = .missing ↔ gap check_b5fa0ed35a9c_10 x :=
  missing_iff check_b5fa0ed35a9c_10 x
example : tests check_b5fa0ed35a9c_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第十二条（节选）　市、县（市、区）人民政府及其有关部门应当优化社会环境，支持女企业家发展。
并列两项任务
-/
def check_b5fa0ed35a9c_12 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "优化社会环境", "支持女企业家发展", []⟩
theorem rule_b5fa0ed35a9c_12 (x : Record) :
    review check_b5fa0ed35a9c_12 x = .missing ↔ gap check_b5fa0ed35a9c_12 x :=
  missing_iff check_b5fa0ed35a9c_12 x
example : tests check_b5fa0ed35a9c_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第三十五条（节选）　学生的监护人应当依法履行监护义务，配合学校对学生进行安全教育、管理和保护。
并列两项任务
-/
def check_a968ed3179a0_35 : Rule := ⟨"学生的监护人", "依法履行监护义务", "配合学校对学生进行安全教育、管理和保护", []⟩
theorem rule_a968ed3179a0_35 (x : Record) :
    review check_a968ed3179a0_35 x = .missing ↔ gap check_a968ed3179a0_35 x :=
  missing_iff check_a968ed3179a0_35 x
example : tests check_a968ed3179a0_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第二十八条（节选）　市、县级人民政府应当组织住房城乡建设等相关部门积极推广建筑垃圾再生产品，鼓励各类建设项目优先选用符合技术标准和设计、质量要求的建筑垃圾再生产品。
并列两项任务
-/
def check_72e9a35c3025_28 : Rule := ⟨"市、县级人民政府", "组织住房城乡建设等相关部门积极推广建筑垃圾再生产品", "鼓励各类建设项目优先选用符合技术标准和设计、质量要求的建筑垃圾再生产品", []⟩
theorem rule_72e9a35c3025_28 (x : Record) :
    review check_72e9a35c3025_28 x = .missing ↔ gap check_72e9a35c3025_28 x :=
  missing_iff check_72e9a35c3025_28 x
example : tests check_72e9a35c3025_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第十二条（节选）　市、县（市）、峰峰矿区、冀南新区、邯郸经济技术开发区建设行政主管部门应当制定本辖区内具体方案，推广使用建筑保温与结构一体化技术。
并列两项任务
-/
def check_7c5832d1aa36_12 : Rule := ⟨"市、县（市）、峰峰矿区、冀南新区、邯郸经济技术开发区建设行政主管部门", "制定本辖区内具体方案", "推广使用建筑保温与结构一体化技术", []⟩
theorem rule_7c5832d1aa36_12 (x : Record) :
    review check_7c5832d1aa36_12 x = .missing ↔ gap check_7c5832d1aa36_12 x :=
  missing_iff check_7c5832d1aa36_12 x
example : tests check_7c5832d1aa36_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第八条（节选）　县（市、区）人民政府应当编制具有地方特色的县域镇村体系规划和县域乡村建设规划，促进城乡经济社会一体化发展，确定中心村、撤并村和保留村。
并列三项任务
-/
def check_77217e2e99d3_8 : Rule := ⟨"县（市、区）人民政府", "编制具有地方特色的县域镇村体系规划和县域乡村建设规划", "促进城乡经济社会一体化发展", ["确定中心村、撤并村和保留村"]⟩
theorem rule_77217e2e99d3_8 (x : Record) :
    review check_77217e2e99d3_8 x = .missing ↔ gap check_77217e2e99d3_8 x :=
  missing_iff check_77217e2e99d3_8 x
example : tests check_77217e2e99d3_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第十四条（节选）　县（市、区）建设行政主管部门应当建立村庄建设质量安全流动抽查与定点督查制度，加强对村庄基础设施、公共设施、企业生产经营性设施建设项目施工质量的监督检查。
并列两项任务
-/
def check_77217e2e99d3_14 : Rule := ⟨"县（市、区）建设行政主管部门", "建立村庄建设质量安全流动抽查与定点督查制度", "加强对村庄基础设施、公共设施、企业生产经营性设施建设项目施工质量的监督检查", []⟩
theorem rule_77217e2e99d3_14 (x : Record) :
    review check_77217e2e99d3_14 x = .missing ↔ gap check_77217e2e99d3_14 x :=
  missing_iff check_77217e2e99d3_14 x
example : tests check_77217e2e99d3_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第十四条（节选）　市、县级人民政府应当建立健全燃气应急储备制度，组织编制燃气供应应急预案。
并列两项任务
-/
def check_d2e797ab5d2c_14 : Rule := ⟨"市、县级人民政府", "建立健全燃气应急储备制度", "组织编制燃气供应应急预案", []⟩
theorem rule_d2e797ab5d2c_14 (x : Record) :
    review check_d2e797ab5d2c_14 x = .missing ↔ gap check_d2e797ab5d2c_14 x :=
  missing_iff check_d2e797ab5d2c_14 x
example : tests check_d2e797ab5d2c_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第五条（节选）　市、县级人民政府及其有关部门应当组织开展电动自行车安全教育，宣传普及电动自行车安全管理相关法律法规知识，提高公民的安全意识。
并列三项任务
-/
def check_780e22bf05d0_5 : Rule := ⟨"市、县级人民政府及其有关部门", "组织开展电动自行车安全教育", "宣传普及电动自行车安全管理相关法律法规知识", ["提高公民的安全意识"]⟩
theorem rule_780e22bf05d0_5 (x : Record) :
    review check_780e22bf05d0_5 x = .missing ↔ gap check_780e22bf05d0_5 x :=
  missing_iff check_780e22bf05d0_5 x
example : tests check_780e22bf05d0_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第九条（节选）　使用电动自行车从事邮政、快递、外卖等工作的单位应当落实安全管理主体责任，建立健全内部安全制度和电动自行车及其驾驶人管理台账，加强对所属的电动自行车及其驾驶人的安全教育和管理。
并列三项任务
-/
def check_780e22bf05d0_9 : Rule := ⟨"使用电动自行车从事邮政、快递、外卖等工作的单位", "落实安全管理主体责任", "建立健全内部安全制度和电动自行车及其驾驶人管理台账", ["加强对所属的电动自行车及其驾驶人的安全教育和管理"]⟩
theorem rule_780e22bf05d0_9 (x : Record) :
    review check_780e22bf05d0_9 x = .missing ↔ gap check_780e22bf05d0_9 x :=
  missing_iff check_780e22bf05d0_9 x
example : tests check_780e22bf05d0_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第十一条（节选）　市、县级人民政府应当加大对电动自行车集中停放场所和充电设施建设的投入，推动新建、改建、扩建电动自行车集中停放场所和充电设施。
并列两项任务
-/
def check_780e22bf05d0_11 : Rule := ⟨"市、县级人民政府", "加大对电动自行车集中停放场所和充电设施建设的投入", "推动新建、改建、扩建电动自行车集中停放场所和充电设施", []⟩
theorem rule_780e22bf05d0_11 (x : Record) :
    review check_780e22bf05d0_11 x = .missing ↔ gap check_780e22bf05d0_11 x :=
  missing_iff check_780e22bf05d0_11 x
example : tests check_780e22bf05d0_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第二十九条（节选）　企业事业单位、人民团体和其他社会组织应当加强见义勇为宣传教育，普及见义勇为知识。
并列两项任务
-/
def check_4c1e339b97ca_29 : Rule := ⟨"企业事业单位、人民团体和其他社会组织", "加强见义勇为宣传教育", "普及见义勇为知识", []⟩
theorem rule_4c1e339b97ca_29 (x : Record) :
    review check_4c1e339b97ca_29 x = .missing ↔ gap check_4c1e339b97ca_29 x :=
  missing_iff check_4c1e339b97ca_29 x
example : tests check_4c1e339b97ca_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第九条（节选）　市和县（市）、区人民政府应当组织国土资源部门会同水行政主管部门、气象部门和其他有关部门对山洪可能诱发山体滑坡、崩塌和泥石流的区域制定相关防治规划，建设观测、预警预报设施，落实监测人员，制定和落实避险转移方案。
并列四项任务
-/
def check_2870ed6439a8_9 : Rule := ⟨"市和县（市）、区人民政府", "组织国土资源部门会同水行政主管部门、气象部门和其他有关部门对山洪可能诱发山体滑坡、崩塌和泥石流的区域制定相关防治规划", "建设观测、预警预报设施", ["落实监测人员", "制定和落实避险转移方案"]⟩
theorem rule_2870ed6439a8_9 (x : Record) :
    review check_2870ed6439a8_9 x = .missing ↔ gap check_2870ed6439a8_9 x :=
  missing_iff check_2870ed6439a8_9 x
example : tests check_2870ed6439a8_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
