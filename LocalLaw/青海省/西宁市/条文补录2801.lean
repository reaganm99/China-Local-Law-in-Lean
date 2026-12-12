import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第七条（节选）　市、县（区）人民政府、园区管委会应当加强对本地区义务植树工作的领导，
加强工作力度核对
-/
def check_57a001b8b52d_7 : Rule := ⟨"市、县（区）人民政府、园区管委会", .strengthen, "加强", "对本地区义务植树工作的领导"⟩
theorem rule_57a001b8b52d_7 (e : Evidence) :
    review check_57a001b8b52d_7 e = .met ↔ fulfilled check_57a001b8b52d_7 e :=
  met_iff check_57a001b8b52d_7 e
example : tests check_57a001b8b52d_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第十三条（节选）　生态环境、城乡建设、水务、自然资源规划等主管部门在审批生态文化旅游开发建设项目前，应当征求南北山绿化主管部门的意见。
征求职责核对
-/
def check_313ea1f1c963_13 : Rule := ⟨"生态环境、城乡建设、水务、自然资源规划等主管部门在审批生态文化旅游开发建设项目前，", .procedure, "征求", "南北山绿化主管部门的意见"⟩
theorem rule_313ea1f1c963_13 (e : Evidence) :
    review check_313ea1f1c963_13 e = .met ↔ fulfilled check_313ea1f1c963_13 e :=
  met_iff check_313ea1f1c963_13 e
example : tests check_313ea1f1c963_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第十一条（节选）　机动车应当加强维修和保养，
加强工作力度核对
-/
def check_c2cb99ba4d3c_11 : Rule := ⟨"机动车", .strengthen, "加强", "维修和保养"⟩
theorem rule_c2cb99ba4d3c_11 (e : Evidence) :
    review check_c2cb99ba4d3c_11 e = .met ↔ fulfilled check_c2cb99ba4d3c_11 e :=
  met_iff check_c2cb99ba4d3c_11 e
example : tests check_c2cb99ba4d3c_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第十三条（节选）　总体规划、控制性详细规划的组织编制机关应当组织有关部门和专家对规划的实施情况定期进行评估。
组织职责核对
-/
def check_162beafa22b5_13 : Rule := ⟨"总体规划、控制性详细规划的组织编制机关", .coordination, "组织", "有关部门和专家对规划的实施情况定期进行评估"⟩
theorem rule_162beafa22b5_13 (e : Evidence) :
    review check_162beafa22b5_13 e = .met ↔ fulfilled check_162beafa22b5_13 e :=
  met_iff check_162beafa22b5_13 e
example : tests check_162beafa22b5_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第二十四条（节选）　市、县（区）人民政府、园区管委会应当鼓励和支持老旧小区增加绿量，
鼓励支持职责核对
-/
def check_1afd785b7837_24 : Rule := ⟨"市、县（区）人民政府、园区管委会", .combined, "鼓励和支持", "老旧小区增加绿量"⟩
theorem rule_1afd785b7837_24 (e : Evidence) :
    review check_1afd785b7837_24 e = .met ↔ fulfilled check_1afd785b7837_24 e :=
  met_iff check_1afd785b7837_24 e
example : tests check_1afd785b7837_24 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第三十一条（节选）　市、县（区）人民政府工业和信息化、发展改革部门应当推进新型电力系统产业创新载体建设，
推进职责核对
-/
def check_97d706d20909_31 : Rule := ⟨"市、县（区）人民政府工业和信息化、发展改革部门", .promotion, "推进", "新型电力系统产业创新载体建设"⟩
theorem rule_97d706d20909_31 (e : Evidence) :
    review check_97d706d20909_31 e = .met ↔ fulfilled check_97d706d20909_31 e :=
  met_iff check_97d706d20909_31 e
example : tests check_97d706d20909_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第十四条（节选）　市、县（区）人民政府、园区管委会应当推动传统服务业向现代服务业转型，
推动职责核对
-/
def check_1445905ad4fa_14 : Rule := ⟨"市、县（区）人民政府、园区管委会", .promotion, "推动", "传统服务业向现代服务业转型"⟩
theorem rule_1445905ad4fa_14 (e : Evidence) :
    review check_1445905ad4fa_14 e = .met ↔ fulfilled check_1445905ad4fa_14 e :=
  met_iff check_1445905ad4fa_14 e
example : tests check_1445905ad4fa_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第二十一条（节选）　市、县（区）人民政府、园区管委会应当加强大气、水、土壤环境污染防治工作，
加强工作力度核对
-/
def check_1445905ad4fa_21 : Rule := ⟨"市、县（区）人民政府、园区管委会", .strengthen, "加强", "大气、水、土壤环境污染防治工作"⟩
theorem rule_1445905ad4fa_21 (e : Evidence) :
    review check_1445905ad4fa_21 e = .met ↔ fulfilled check_1445905ad4fa_21 e :=
  met_iff check_1445905ad4fa_21 e
example : tests check_1445905ad4fa_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第二十五条（节选）　市、县（区）人民政府、园区管委会应当推进企业在原（燃）料替代、工艺改进、设备更新和综合利用等方面进行技术改造，
推进职责核对
-/
def check_1445905ad4fa_25 : Rule := ⟨"市、县（区）人民政府、园区管委会", .promotion, "推进", "企业在原（燃）料替代、工艺改进、设备更新和综合利用等方面进行技术改造"⟩
theorem rule_1445905ad4fa_25 (e : Evidence) :
    review check_1445905ad4fa_25 e = .met ↔ fulfilled check_1445905ad4fa_25 e :=
  met_iff check_1445905ad4fa_25 e
example : tests check_1445905ad4fa_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第二十八条（节选）　市、县（区）人民政府、园区管委会应当加强大气污染网格化管理和区域联防联控，
加强工作力度核对
-/
def check_1445905ad4fa_28 : Rule := ⟨"市、县（区）人民政府、园区管委会", .strengthen, "加强", "大气污染网格化管理和区域联防联控"⟩
theorem rule_1445905ad4fa_28 (e : Evidence) :
    review check_1445905ad4fa_28 e = .met ↔ fulfilled check_1445905ad4fa_28 e :=
  met_iff check_1445905ad4fa_28 e
example : tests check_1445905ad4fa_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第三十二条（节选）　市、县（区）人民政府、园区管委会应当加强城市绿化规划的组织实施，
加强工作力度核对
-/
def check_1445905ad4fa_32 : Rule := ⟨"市、县（区）人民政府、园区管委会", .strengthen, "加强", "城市绿化规划的组织实施"⟩
theorem rule_1445905ad4fa_32 (e : Evidence) :
    review check_1445905ad4fa_32 e = .met ↔ fulfilled check_1445905ad4fa_32 e :=
  met_iff check_1445905ad4fa_32 e
example : tests check_1445905ad4fa_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第四十三条（节选）　市、县（区）人民政府应当加大保护和改善环境、防治污染和其他公害的财政投入，
加强工作力度核对
-/
def check_1445905ad4fa_43 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加大", "保护和改善环境、防治污染和其他公害的财政投入"⟩
theorem rule_1445905ad4fa_43 (e : Evidence) :
    review check_1445905ad4fa_43 e = .met ↔ fulfilled check_1445905ad4fa_43 e :=
  met_iff check_1445905ad4fa_43 e
example : tests check_1445905ad4fa_43 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第五条（节选）　市、县（区）人民政府应当推进智慧旅游公共服务体系建设，
推进职责核对
-/
def check_282bce5024c0_5 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "智慧旅游公共服务体系建设"⟩
theorem rule_282bce5024c0_5 (e : Evidence) :
    review check_282bce5024c0_5 e = .met ↔ fulfilled check_282bce5024c0_5 e :=
  met_iff check_282bce5024c0_5 e
example : tests check_282bce5024c0_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第十六条（节选）　民政部门应当配合物价部门加强对殡葬用品经营价格和殡葬服务收费的监督管理。
配合职责核对
-/
def check_907ec1880fad_16 : Rule := ⟨"民政部门", .assistance, "配合", "物价部门加强对殡葬用品经营价格和殡葬服务收费的监督管理"⟩
theorem rule_907ec1880fad_16 (e : Evidence) :
    review check_907ec1880fad_16 e = .met ↔ fulfilled check_907ec1880fad_16 e :=
  met_iff check_907ec1880fad_16 e
example : tests check_907ec1880fad_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第二十五条（节选）　市、县（区）、乡（镇）人民政府应当统筹安排湟水流域河湖岸生活垃圾收集、运输和处理工作，
统筹职责核对
-/
def check_6ace1ba4279a_25 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .coordination, "统筹", "安排湟水流域河湖岸生活垃圾收集、运输和处理工作"⟩
theorem rule_6ace1ba4279a_25 (e : Evidence) :
    review check_6ace1ba4279a_25 e = .met ↔ fulfilled check_6ace1ba4279a_25 e :=
  met_iff check_6ace1ba4279a_25 e
example : tests check_6ace1ba4279a_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第七条（节选）　餐厨垃圾管理工作实行行政首长负责制，市、区人民政府应当加强餐厨垃圾管理工作的统一领导，
加强工作力度核对
-/
def check_d4c7f8dc6bba_7 : Rule := ⟨"餐厨垃圾管理工作实行行政首长负责制，市、区人民政府", .strengthen, "加强", "餐厨垃圾管理工作的统一领导"⟩
theorem rule_d4c7f8dc6bba_7 (e : Evidence) :
    review check_d4c7f8dc6bba_7 e = .met ↔ fulfilled check_d4c7f8dc6bba_7 e :=
  met_iff check_d4c7f8dc6bba_7 e
example : tests check_d4c7f8dc6bba_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
