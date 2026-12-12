import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d3f3ca786257_10 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d3f3ca786257_10 (e : Evidence) :
    review check_d3f3ca786257_10 e = .met ↔ fulfilled check_d3f3ca786257_10 e :=
  met_iff check_d3f3ca786257_10 e
example : tests check_d3f3ca786257_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第十九条（节选）　举行听证会，应当邀请新闻媒体参加。
邀请职责核对
-/
def check_159bd244cdb1_19 : Rule := ⟨"举行听证会，", .procedure, "邀请", "新闻媒体参加"⟩
theorem rule_159bd244cdb1_19 (e : Evidence) :
    review check_159bd244cdb1_19 e = .met ↔ fulfilled check_159bd244cdb1_19 e :=
  met_iff check_159bd244cdb1_19 e
example : tests check_159bd244cdb1_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第十条（节选）　市、相关县（市、区）人民政府、中国（湖南）自由贸易试验区长沙片区管委会应当支持工程机械整机企业、工程机械再制造设备出口企业、工程机械行业协会（行业联盟）等参与数字化后市场服务平台、再制造及维修设备产业基地建设，
支持职责核对
-/
def check_7b42d3e9c05b_10 : Rule := ⟨"市、相关县（市、区）人民政府、中国（湖南）自由贸易试验区长沙片区管委会", .assistance, "支持", "工程机械整机企业、工程机械再制造设备出口企业、工程机械行业协会（行业联盟）等参与数字化后市场服务平台、再制造及维修设备产业基地建设"⟩
theorem rule_7b42d3e9c05b_10 (e : Evidence) :
    review check_7b42d3e9c05b_10 e = .met ↔ fulfilled check_7b42d3e9c05b_10 e :=
  met_iff check_7b42d3e9c05b_10 e
example : tests check_7b42d3e9c05b_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第五条（节选）　市城市建设档案馆应当加强对县(市)城市建设档案馆的业务指导和协调。
加强工作力度核对
-/
def check_f9d79e449f34_5 : Rule := ⟨"市城市建设档案馆", .strengthen, "加强", "对县(市)城市建设档案馆的业务指导和协调"⟩
theorem rule_f9d79e449f34_5 (e : Evidence) :
    review check_f9d79e449f34_5 e = .met ↔ fulfilled check_f9d79e449f34_5 e :=
  met_iff check_f9d79e449f34_5 e
example : tests check_f9d79e449f34_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第十条（节选）　城市建设档案馆应当加强对建设工程档案收集、整理工作的业务指导。
加强工作力度核对
-/
def check_f9d79e449f34_10 : Rule := ⟨"城市建设档案馆", .strengthen, "加强", "对建设工程档案收集、整理工作的业务指导"⟩
theorem rule_f9d79e449f34_10 (e : Evidence) :
    review check_f9d79e449f34_10 e = .met ↔ fulfilled check_f9d79e449f34_10 e :=
  met_iff check_f9d79e449f34_10 e
example : tests check_f9d79e449f34_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第四十五条（节选）　公共客运管理机构应当加强督促检查。
加强工作力度核对
-/
def check_186f49e2f736_45 : Rule := ⟨"公共客运管理机构", .strengthen, "加强", "督促检查"⟩
theorem rule_186f49e2f736_45 (e : Evidence) :
    review check_186f49e2f736_45 e = .met ↔ fulfilled check_186f49e2f736_45 e :=
  met_iff check_186f49e2f736_45 e
example : tests check_186f49e2f736_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第十九条（节选）　与道路同步建设的地下管线工程，道路建设单位应当统筹城市道路和管线工程建设，
统筹职责核对
-/
def check_526bc4b7236d_19 : Rule := ⟨"与道路同步建设的地下管线工程，道路建设单位", .coordination, "统筹", "城市道路和管线工程建设"⟩
theorem rule_526bc4b7236d_19 (e : Evidence) :
    review check_526bc4b7236d_19 e = .met ↔ fulfilled check_526bc4b7236d_19 e :=
  met_iff check_526bc4b7236d_19 e
example : tests check_526bc4b7236d_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第二十二条（节选）　单独建设的地下管线工程，地下管线建设单位应当组织工程勘察、设计、施工、监理等相关单位进行地下管线工程的竣工验收。
组织职责核对
-/
def check_526bc4b7236d_22 : Rule := ⟨"单独建设的地下管线工程，地下管线建设单位", .coordination, "组织", "工程勘察、设计、施工、监理等相关单位进行地下管线工程的竣工验收"⟩
theorem rule_526bc4b7236d_22 (e : Evidence) :
    review check_526bc4b7236d_22 e = .met ↔ fulfilled check_526bc4b7236d_22 e :=
  met_iff check_526bc4b7236d_22 e
example : tests check_526bc4b7236d_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第十四条（节选）　利用城市绿地进行地下空间复合利用和地面防灾避险设施建设的，有关部门在审批项目建设方案时，应当征求市城市绿化行政主管部门的意见。
征求职责核对
-/
def check_d1bb891ad64f_14 : Rule := ⟨"利用城市绿地进行地下空间复合利用和地面防灾避险设施建设的，有关部门在审批项目建设方案时，", .procedure, "征求", "市城市绿化行政主管部门的意见"⟩
theorem rule_d1bb891ad64f_14 (e : Evidence) :
    review check_d1bb891ad64f_14 e = .met ↔ fulfilled check_d1bb891ad64f_14 e :=
  met_iff check_d1bb891ad64f_14 e
example : tests check_d1bb891ad64f_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第二十条（节选）　城市绿化工程项目在规划设计阶段，相关行政主管部门应当听取城市绿化行政主管部门的意见；
听取职责核对
-/
def check_d1bb891ad64f_20 : Rule := ⟨"城市绿化工程项目在规划设计阶段，相关行政主管部门", .procedure, "听取", "城市绿化行政主管部门的意见"⟩
theorem rule_d1bb891ad64f_20 (e : Evidence) :
    review check_d1bb891ad64f_20 e = .met ↔ fulfilled check_d1bb891ad64f_20 e :=
  met_iff check_d1bb891ad64f_20 e
example : tests check_d1bb891ad64f_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第三十条（节选）　对符合文物保护单位申报条件的古建筑及代表性建筑，文物主管部门应当组织做好相关申请核定工作。
组织职责核对
-/
def check_23dc8af0ed94_30 : Rule := ⟨"对符合文物保护单位申报条件的古建筑及代表性建筑，文物主管部门", .coordination, "组织", "做好相关申请核定工作"⟩
theorem rule_23dc8af0ed94_30 (e : Evidence) :
    review check_23dc8af0ed94_30 e = .met ↔ fulfilled check_23dc8af0ed94_30 e :=
  met_iff check_23dc8af0ed94_30 e
example : tests check_23dc8af0ed94_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第十三条（节选）　市、区县（市）人民政府、乡（镇）人民政府、街道办事处应当加强平安队伍建设，
加强工作力度核对
-/
def check_0031ec4127a1_13 : Rule := ⟨"市、区县（市）人民政府、乡（镇）人民政府、街道办事处", .strengthen, "加强", "平安队伍建设"⟩
theorem rule_0031ec4127a1_13 (e : Evidence) :
    review check_0031ec4127a1_13 e = .met ↔ fulfilled check_0031ec4127a1_13 e :=
  met_iff check_0031ec4127a1_13 e
example : tests check_0031ec4127a1_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第十八条（节选）　市、区县（市）人民政府及其部门、乡（镇）人民政府、街道办事处应当加强社会风险隐患治理，
加强工作力度核对
-/
def check_0031ec4127a1_18 : Rule := ⟨"市、区县（市）人民政府及其部门、乡（镇）人民政府、街道办事处", .strengthen, "加强", "社会风险隐患治理"⟩
theorem rule_0031ec4127a1_18 (e : Evidence) :
    review check_0031ec4127a1_18 e = .met ↔ fulfilled check_0031ec4127a1_18 e :=
  met_iff check_0031ec4127a1_18 e
example : tests check_0031ec4127a1_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第四条（节选）　市、区县（市）人民政府应当统筹机动车和非道路移动机械排放污染防治工作，
统筹职责核对
-/
def check_007f4facfc71_4 : Rule := ⟨"市、区县（市）人民政府", .coordination, "统筹", "机动车和非道路移动机械排放污染防治工作"⟩
theorem rule_007f4facfc71_4 (e : Evidence) :
    review check_007f4facfc71_4 e = .met ↔ fulfilled check_007f4facfc71_4 e :=
  met_iff check_007f4facfc71_4 e
example : tests check_007f4facfc71_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第六条（节选）　市、县（市、区）档案主管部门应当加强对本行政区域内从事档案整理、寄存、开发利用和数字化等服务的企业所提供的档案服务进行监督指导。
加强工作力度核对
-/
def check_d59dc1d78fec_6 : Rule := ⟨"市、县（市、区）档案主管部门", .strengthen, "加强", "对本行政区域内从事档案整理、寄存、开发利用和数字化等服务的企业所提供的档案服务进行监督指导"⟩
theorem rule_d59dc1d78fec_6 (e : Evidence) :
    review check_d59dc1d78fec_6 e = .met ↔ fulfilled check_d59dc1d78fec_6 e :=
  met_iff check_d59dc1d78fec_6 e
example : tests check_d59dc1d78fec_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第十三条（节选）　档案馆应当加强同博物馆、图书馆、纪念馆、党史馆、高校等单位的协作，
加强工作力度核对
-/
def check_d59dc1d78fec_13 : Rule := ⟨"档案馆", .strengthen, "加强", "同博物馆、图书馆、纪念馆、党史馆、高校等单位的协作"⟩
theorem rule_d59dc1d78fec_13 (e : Evidence) :
    review check_d59dc1d78fec_13 e = .met ↔ fulfilled check_d59dc1d78fec_13 e :=
  met_iff check_d59dc1d78fec_13 e
example : tests check_d59dc1d78fec_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第八条（节选）　林业等有关管理部门、新闻媒体应当加强湿地保护的宣传教育，
加强工作力度核对
-/
def check_b8f0e46ee953_8 : Rule := ⟨"林业等有关管理部门、新闻媒体", .strengthen, "加强", "湿地保护的宣传教育"⟩
theorem rule_b8f0e46ee953_8 (e : Evidence) :
    review check_b8f0e46ee953_8 e = .met ↔ fulfilled check_b8f0e46ee953_8 e :=
  met_iff check_b8f0e46ee953_8 e
example : tests check_b8f0e46ee953_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第三十四条（节选）　自然资源和规划部门在审批建设项目时，对有可能影响燃气设施安全的，应当征求燃气主管部门的意见。
征求职责核对
-/
def check_a17f0c8551a5_34 : Rule := ⟨"自然资源和规划部门在审批建设项目时，对有可能影响燃气设施安全的，", .procedure, "征求", "燃气主管部门的意见"⟩
theorem rule_a17f0c8551a5_34 (e : Evidence) :
    review check_a17f0c8551a5_34 e = .met ↔ fulfilled check_a17f0c8551a5_34 e :=
  met_iff check_a17f0c8551a5_34 e
example : tests check_a17f0c8551a5_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第十五条（节选）　市、县（市、区）人民政府应当督促其所属工作部门和下级人民政府实施行政执法过错责任追究制度。
督促职责核对
-/
def check_ad31adc68c0c_15 : Rule := ⟨"市、县（市、区）人民政府", .procedure, "督促", "其所属工作部门和下级人民政府实施行政执法过错责任追究制度"⟩
theorem rule_ad31adc68c0c_15 (e : Evidence) :
    review check_ad31adc68c0c_15 e = .met ↔ fulfilled check_ad31adc68c0c_15 e :=
  met_iff check_ad31adc68c0c_15 e
example : tests check_ad31adc68c0c_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
