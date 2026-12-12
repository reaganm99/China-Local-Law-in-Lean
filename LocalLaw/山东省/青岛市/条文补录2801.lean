import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第十六条（节选）　市、区（市）人民政府及其有关部门应当支持中小企业创业基地、孵化基地、众创空间等创业创新载体建设，
支持职责核对
-/
def check_a7b60cb15b17_16 : Rule := ⟨"市、区（市）人民政府及其有关部门", .assistance, "支持", "中小企业创业基地、孵化基地、众创空间等创业创新载体建设"⟩
theorem rule_a7b60cb15b17_16 (e : Evidence) :
    review check_a7b60cb15b17_16 e = .met ↔ fulfilled check_a7b60cb15b17_16 e :=
  met_iff check_a7b60cb15b17_16 e
example : tests check_a7b60cb15b17_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第三十一条（节选）　市、区（市）人民政府及其有关部门应当支持发展供应链金融服务，
支持职责核对
-/
def check_a7b60cb15b17_31 : Rule := ⟨"市、区（市）人民政府及其有关部门", .assistance, "支持", "发展供应链金融服务"⟩
theorem rule_a7b60cb15b17_31 (e : Evidence) :
    review check_a7b60cb15b17_31 e = .met ↔ fulfilled check_a7b60cb15b17_31 e :=
  met_iff check_a7b60cb15b17_31 e
example : tests check_a7b60cb15b17_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第三十六条（节选）　政府采购的采购人应当加强采购需求管理，
加强工作力度核对
-/
def check_a7b60cb15b17_36 : Rule := ⟨"政府采购的采购人", .strengthen, "加强", "采购需求管理"⟩
theorem rule_a7b60cb15b17_36 (e : Evidence) :
    review check_a7b60cb15b17_36 e = .met ↔ fulfilled check_a7b60cb15b17_36 e :=
  met_iff check_a7b60cb15b17_36 e
example : tests check_a7b60cb15b17_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第四十条（节选）　工业和信息化、商务、市场监管等部门应当支持中小企业自主品牌的培育和建设，
支持职责核对
-/
def check_a7b60cb15b17_40 : Rule := ⟨"工业和信息化、商务、市场监管等部门", .assistance, "支持", "中小企业自主品牌的培育和建设"⟩
theorem rule_a7b60cb15b17_40 (e : Evidence) :
    review check_a7b60cb15b17_40 e = .met ↔ fulfilled check_a7b60cb15b17_40 e :=
  met_iff check_a7b60cb15b17_40 e
example : tests check_a7b60cb15b17_40 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第四十六条（节选）　市、区（市）人民政府及其有关部门应当推动完善企业破产工作协调机制，
推动职责核对
-/
def check_a7b60cb15b17_46 : Rule := ⟨"市、区（市）人民政府及其有关部门", .promotion, "推动", "完善企业破产工作协调机制"⟩
theorem rule_a7b60cb15b17_46 (e : Evidence) :
    review check_a7b60cb15b17_46 e = .met ↔ fulfilled check_a7b60cb15b17_46 e :=
  met_iff check_a7b60cb15b17_46 e
example : tests check_a7b60cb15b17_46 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第三条（节选）　产业工人队伍建设应当强化思想政治引领，
加强工作力度核对
-/
def check_e801fdbc44eb_3 : Rule := ⟨"产业工人队伍建设", .strengthen, "强化", "思想政治引领"⟩
theorem rule_e801fdbc44eb_3 (e : Evidence) :
    review check_e801fdbc44eb_3 e = .met ↔ fulfilled check_e801fdbc44eb_3 e :=
  met_iff check_e801fdbc44eb_3 e
example : tests check_e801fdbc44eb_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第十二条（节选）　市、区（市）人民政府以及总工会应当加强技能人才培养平台建设，
加强工作力度核对
-/
def check_e801fdbc44eb_12 : Rule := ⟨"市、区（市）人民政府以及总工会", .strengthen, "加强", "技能人才培养平台建设"⟩
theorem rule_e801fdbc44eb_12 (e : Evidence) :
    review check_e801fdbc44eb_12 e = .met ↔ fulfilled check_e801fdbc44eb_12 e :=
  met_iff check_e801fdbc44eb_12 e
example : tests check_e801fdbc44eb_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第三十条（节选）　市、区（市）总工会应当组织做好工匠人才培育选拔工作。
组织职责核对
-/
def check_e801fdbc44eb_30 : Rule := ⟨"市、区（市）总工会", .coordination, "组织", "做好工匠人才培育选拔工作"⟩
theorem rule_e801fdbc44eb_30 (e : Evidence) :
    review check_e801fdbc44eb_30 e = .met ↔ fulfilled check_e801fdbc44eb_30 e :=
  met_iff check_e801fdbc44eb_30 e
example : tests check_e801fdbc44eb_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第三十七条（节选）　工会应当组织开展有益于产业工人身心健康的文化、体育活动，
组织开展职责核对
-/
def check_e801fdbc44eb_37 : Rule := ⟨"工会", .combined, "组织开展", "有益于产业工人身心健康的文化、体育活动"⟩
theorem rule_e801fdbc44eb_37 (e : Evidence) :
    review check_e801fdbc44eb_37 e = .met ↔ fulfilled check_e801fdbc44eb_37 e :=
  met_iff check_e801fdbc44eb_37 e
example : tests check_e801fdbc44eb_37 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第五十二条（节选）　人大监督、民主监督、行政监督、监察监督、司法监督、舆论监督等实施主体应当加强协调配合，
加强工作力度核对
-/
def check_b9ee649dd88f_52 : Rule := ⟨"人大监督、民主监督、行政监督、监察监督、司法监督、舆论监督等实施主体", .strengthen, "加强", "协调配合"⟩
theorem rule_b9ee649dd88f_52 (e : Evidence) :
    review check_b9ee649dd88f_52 e = .met ↔ fulfilled check_b9ee649dd88f_52 e :=
  met_iff check_b9ee649dd88f_52 e
example : tests check_b9ee649dd88f_52 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第十条（节选）　编制停车场专项规划，应当统筹地上地下空间利用、节约集约利用土地，
统筹职责核对
-/
def check_709e18a77cb9_10 : Rule := ⟨"编制停车场专项规划，", .coordination, "统筹", "地上地下空间利用、节约集约利用土地"⟩
theorem rule_709e18a77cb9_10 (e : Evidence) :
    review check_709e18a77cb9_10 e = .met ↔ fulfilled check_709e18a77cb9_10 e :=
  met_iff check_709e18a77cb9_10 e
example : tests check_709e18a77cb9_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第二十三条（节选）　国家全民健身日、省全民健身月、市全民健身周期间，市、区（市）人民政府及其体育行政部门和其他有关部门、企业事业单位、社会组织应当加强全民健身宣传，
加强工作力度核对
-/
def check_ee8c890a4a03_23 : Rule := ⟨"国家全民健身日、省全民健身月、市全民健身周期间，市、区（市）人民政府及其体育行政部门和其他有关部门、企业事业单位、社会组织", .strengthen, "加强", "全民健身宣传"⟩
theorem rule_ee8c890a4a03_23 (e : Evidence) :
    review check_ee8c890a4a03_23 e = .met ↔ fulfilled check_ee8c890a4a03_23 e :=
  met_iff check_ee8c890a4a03_23 e
example : tests check_ee8c890a4a03_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_031b63057dbd_10 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_031b63057dbd_10 (e : Evidence) :
    review check_031b63057dbd_10 e = .met ↔ fulfilled check_031b63057dbd_10 e :=
  met_iff check_031b63057dbd_10 e
example : tests check_031b63057dbd_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第二十八条（节选）　常务委员会会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_031b63057dbd_28 : Rule := ⟨"常务委员会会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_031b63057dbd_28 (e : Evidence) :
    review check_031b63057dbd_28 e = .met ↔ fulfilled check_031b63057dbd_28 e :=
  met_iff check_031b63057dbd_28 e
example : tests check_031b63057dbd_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第六条（节选）　市、区（市）人民政府及其有关部门应当推动品牌和城市融合发展，
推动职责核对
-/
def check_c76aa3e69189_6 : Rule := ⟨"市、区（市）人民政府及其有关部门", .promotion, "推动", "品牌和城市融合发展"⟩
theorem rule_c76aa3e69189_6 (e : Evidence) :
    review check_c76aa3e69189_6 e = .met ↔ fulfilled check_c76aa3e69189_6 e :=
  met_iff check_c76aa3e69189_6 e
example : tests check_c76aa3e69189_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第十条（节选）　市、区（市）人民政府及其工业和信息化等部门应当强化制造业高质量发展要素资源保障，
加强工作力度核对
-/
def check_c76aa3e69189_10 : Rule := ⟨"市、区（市）人民政府及其工业和信息化等部门", .strengthen, "强化", "制造业高质量发展要素资源保障"⟩
theorem rule_c76aa3e69189_10 (e : Evidence) :
    review check_c76aa3e69189_10 e = .met ↔ fulfilled check_c76aa3e69189_10 e :=
  met_iff check_c76aa3e69189_10 e
example : tests check_c76aa3e69189_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第十三条（节选）　编制城市总体规划，应当组织对现行总体规划的实施进行总结，
组织职责核对
-/
def check_01de1bcc0d36_13 : Rule := ⟨"编制城市总体规划，", .coordination, "组织", "对现行总体规划的实施进行总结"⟩
theorem rule_01de1bcc0d36_13 (e : Evidence) :
    review check_01de1bcc0d36_13 e = .met ↔ fulfilled check_01de1bcc0d36_13 e :=
  met_iff check_01de1bcc0d36_13 e
example : tests check_01de1bcc0d36_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第十九条（节选）　地下管线工程与主体工程同步建设的，主体工程建设单位应当统筹主体工程和地下管线工程的施工，
统筹职责核对
-/
def check_73108cbece54_19 : Rule := ⟨"地下管线工程与主体工程同步建设的，主体工程建设单位", .coordination, "统筹", "主体工程和地下管线工程的施工"⟩
theorem rule_73108cbece54_19 (e : Evidence) :
    review check_73108cbece54_19 e = .met ↔ fulfilled check_73108cbece54_19 e :=
  met_iff check_73108cbece54_19 e
example : tests check_73108cbece54_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第十四条（节选）　管辖区域相邻的综合行政执法部门对在相邻区域发生的城市管理违法行为，应当加强执法工作配合。
加强工作力度核对
-/
def check_606dcbaa7d03_14 : Rule := ⟨"管辖区域相邻的综合行政执法部门对在相邻区域发生的城市管理违法行为，", .strengthen, "加强", "执法工作配合"⟩
theorem rule_606dcbaa7d03_14 (e : Evidence) :
    review check_606dcbaa7d03_14 e = .met ↔ fulfilled check_606dcbaa7d03_14 e :=
  met_iff check_606dcbaa7d03_14 e
example : tests check_606dcbaa7d03_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第十条（节选）　青岛市城市风貌保护名录的编制和调整，应当征求市人民代表大会有关专门委员会的意见。
征求职责核对
-/
def check_f8e0212388ad_10 : Rule := ⟨"青岛市城市风貌保护名录的编制和调整，", .procedure, "征求", "市人民代表大会有关专门委员会的意见"⟩
theorem rule_f8e0212388ad_10 (e : Evidence) :
    review check_f8e0212388ad_10 e = .met ↔ fulfilled check_f8e0212388ad_10 e :=
  met_iff check_f8e0212388ad_10 e
example : tests check_f8e0212388ad_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第二十二条（节选）　幼儿园应当组织其工作人员参加培训。
组织职责核对
-/
def check_a2ace94286c2_22 : Rule := ⟨"幼儿园", .coordination, "组织", "其工作人员参加培训"⟩
theorem rule_a2ace94286c2_22 (e : Evidence) :
    review check_a2ace94286c2_22 e = .met ↔ fulfilled check_a2ace94286c2_22 e :=
  met_iff check_a2ace94286c2_22 e
example : tests check_a2ace94286c2_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第三十三条（节选）　市、区（市）人民政府应当统筹教育、卫生、计生、民政、妇联等部门和组织，
统筹职责核对
-/
def check_a2ace94286c2_33 : Rule := ⟨"市、区（市）人民政府", .coordination, "统筹", "教育、卫生、计生、民政、妇联等部门和组织"⟩
theorem rule_a2ace94286c2_33 (e : Evidence) :
    review check_a2ace94286c2_33 e = .met ↔ fulfilled check_a2ace94286c2_33 e :=
  met_iff check_a2ace94286c2_33 e
example : tests check_a2ace94286c2_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第五十条（节选）　市、区（市）人民政府应当统筹推进安全生产信息化建设，
统筹推进职责核对
-/
def check_95956739203e_50 : Rule := ⟨"市、区（市）人民政府", .combined, "统筹推进", "安全生产信息化建设"⟩
theorem rule_95956739203e_50 (e : Evidence) :
    review check_95956739203e_50 e = .met ↔ fulfilled check_95956739203e_50 e :=
  met_iff check_95956739203e_50 e
example : tests check_95956739203e_50 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第五十三条（节选）　有关部门应当会同人民检察院建立安全生产公益诉讼工作协作机制，
会同职责核对
-/
def check_95956739203e_53 : Rule := ⟨"有关部门", .coordination, "会同", "人民检察院建立安全生产公益诉讼工作协作机制"⟩
theorem rule_95956739203e_53 (e : Evidence) :
    review check_95956739203e_53 e = .met ↔ fulfilled check_95956739203e_53 e :=
  met_iff check_95956739203e_53 e
example : tests check_95956739203e_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第五条（节选）　国家机关、社会团体、企业事业单位和其他组织应当支持本单位妇女组织的工作，
支持职责核对
-/
def check_aecad8dee743_5 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", .assistance, "支持", "本单位妇女组织的工作"⟩
theorem rule_aecad8dee743_5 (e : Evidence) :
    review check_aecad8dee743_5 e = .met ↔ fulfilled check_aecad8dee743_5 e :=
  met_iff check_aecad8dee743_5 e
example : tests check_aecad8dee743_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第十六条（节选）　相关区人民政府应当组织有关部门、街道办事处、社区(村庄)统一规划设置集中祭奠场所、设施。
组织职责核对
-/
def check_2825c2053589_16 : Rule := ⟨"相关区人民政府", .coordination, "组织", "有关部门、街道办事处、社区(村庄)统一规划设置集中祭奠场所、设施"⟩
theorem rule_2825c2053589_16 (e : Evidence) :
    review check_2825c2053589_16 e = .met ↔ fulfilled check_2825c2053589_16 e :=
  met_iff check_2825c2053589_16 e
example : tests check_2825c2053589_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第十六条（节选）　有关部门应当加强对家庭监护和委托监护的督促指导。
加强工作力度核对
-/
def check_4d9f38e8a458_16 : Rule := ⟨"有关部门", .strengthen, "加强", "对家庭监护和委托监护的督促指导"⟩
theorem rule_4d9f38e8a458_16 (e : Evidence) :
    review check_4d9f38e8a458_16 e = .met ↔ fulfilled check_4d9f38e8a458_16 e :=
  met_iff check_4d9f38e8a458_16 e
example : tests check_4d9f38e8a458_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第三十四条（节选）　对信用状况不良的，应当加强日常监管，
加强工作力度核对
-/
def check_4d9f38e8a458_34 : Rule := ⟨"对信用状况不良的，", .strengthen, "加强", "日常监管"⟩
theorem rule_4d9f38e8a458_34 (e : Evidence) :
    review check_4d9f38e8a458_34 e = .met ↔ fulfilled check_4d9f38e8a458_34 e :=
  met_iff check_4d9f38e8a458_34 e
example : tests check_4d9f38e8a458_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第二十三条（节选）　工业和信息化、文化和旅游等部门应当支持工业园区、工业企业等开展工业旅游，
支持职责核对
-/
def check_bf7935d78eee_23 : Rule := ⟨"工业和信息化、文化和旅游等部门", .assistance, "支持", "工业园区、工业企业等开展工业旅游"⟩
theorem rule_bf7935d78eee_23 (e : Evidence) :
    review check_bf7935d78eee_23 e = .met ↔ fulfilled check_bf7935d78eee_23 e :=
  met_iff check_bf7935d78eee_23 e
example : tests check_bf7935d78eee_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第四十八条（节选）　市、相关区（市）人民政府及其有关部门应当推进邮轮母港建设，
推进职责核对
-/
def check_bf7935d78eee_48 : Rule := ⟨"市、相关区（市）人民政府及其有关部门", .promotion, "推进", "邮轮母港建设"⟩
theorem rule_bf7935d78eee_48 (e : Evidence) :
    review check_bf7935d78eee_48 e = .met ↔ fulfilled check_bf7935d78eee_48 e :=
  met_iff check_bf7935d78eee_48 e
example : tests check_bf7935d78eee_48 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第十二条（节选）　卫生计生部门、残疾人联合会应当组织开展新生儿残疾筛查、诊断、评估、监测工作，
组织开展职责核对
-/
def check_99d386e0fb91_12 : Rule := ⟨"卫生计生部门、残疾人联合会", .combined, "组织开展", "新生儿残疾筛查、诊断、评估、监测工作"⟩
theorem rule_99d386e0fb91_12 (e : Evidence) :
    review check_99d386e0fb91_12 e = .met ↔ fulfilled check_99d386e0fb91_12 e :=
  met_iff check_99d386e0fb91_12 e
example : tests check_99d386e0fb91_12 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第九条（节选）　市、区（市）人民政府应当组织气象主管机构和其他相关部门定期开展气象灾害普查，
组织职责核对
-/
def check_b8060134f688_9 : Rule := ⟨"市、区（市）人民政府", .coordination, "组织", "气象主管机构和其他相关部门定期开展气象灾害普查"⟩
theorem rule_b8060134f688_9 (e : Evidence) :
    review check_b8060134f688_9 e = .met ↔ fulfilled check_b8060134f688_9 e :=
  met_iff check_b8060134f688_9 e
example : tests check_b8060134f688_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第十三条（节选）　市、区（市）人民政府应当组织有关部门根据本地气象灾害的种类和特点，
组织职责核对
-/
def check_b8060134f688_13 : Rule := ⟨"市、区（市）人民政府", .coordination, "组织", "有关部门根据本地气象灾害的种类和特点"⟩
theorem rule_b8060134f688_13 (e : Evidence) :
    review check_b8060134f688_13 e = .met ↔ fulfilled check_b8060134f688_13 e :=
  met_iff check_b8060134f688_13 e
example : tests check_b8060134f688_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第二十三条（节选）　气象主管机构所属气象台站应当加强对气象灾害发生发展规律的科学研究，
加强工作力度核对
-/
def check_b8060134f688_23 : Rule := ⟨"气象主管机构所属气象台站", .strengthen, "加强", "对气象灾害发生发展规律的科学研究"⟩
theorem rule_b8060134f688_23 (e : Evidence) :
    review check_b8060134f688_23 e = .met ↔ fulfilled check_b8060134f688_23 e :=
  met_iff check_b8060134f688_23 e
example : tests check_b8060134f688_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第二十九条（节选）　新设、改设、扩大可能影响防洪、供水、堤防安全、河势稳定的入河排污口的，审批时应当征求水行政主管部门的意见。
征求职责核对
-/
def check_a4849ce809c9_29 : Rule := ⟨"新设、改设、扩大可能影响防洪、供水、堤防安全、河势稳定的入河排污口的，审批时", .procedure, "征求", "水行政主管部门的意见"⟩
theorem rule_a4849ce809c9_29 (e : Evidence) :
    review check_a4849ce809c9_29 e = .met ↔ fulfilled check_a4849ce809c9_29 e :=
  met_iff check_a4849ce809c9_29 e
example : tests check_a4849ce809c9_29 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第八条（节选）　市、沿海区（市）人民政府以及各有关部门、新闻媒体，应当加强海岸带保护宣传教育工作，
加强工作力度核对
-/
def check_c4af96de9cfd_8 : Rule := ⟨"市、沿海区（市）人民政府以及各有关部门、新闻媒体，", .strengthen, "加强", "海岸带保护宣传教育工作"⟩
theorem rule_c4af96de9cfd_8 (e : Evidence) :
    review check_c4af96de9cfd_8 e = .met ↔ fulfilled check_c4af96de9cfd_8 e :=
  met_iff check_c4af96de9cfd_8 e
example : tests check_c4af96de9cfd_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第四十八条（节选）　自然资源和规划、海洋、生态环境、城管执法（综合执法）、园林和林业、水务、渔业、海事等行使海岸带管理职权的部门，应当加强监视、监测网络建设，
加强工作力度核对
-/
def check_c4af96de9cfd_48 : Rule := ⟨"自然资源和规划、海洋、生态环境、城管执法（综合执法）、园林和林业、水务、渔业、海事等行使海岸带管理职权的部门，", .strengthen, "加强", "监视、监测网络建设"⟩
theorem rule_c4af96de9cfd_48 (e : Evidence) :
    review check_c4af96de9cfd_48 e = .met ↔ fulfilled check_c4af96de9cfd_48 e :=
  met_iff check_c4af96de9cfd_48 e
example : tests check_c4af96de9cfd_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第十五条（节选）　市和沿海区（市）人民政府应当组织制定风暴潮、赤潮、有害藻潮等海洋灾害应急预案，
组织职责核对
-/
def check_aaa49c3aa5b6_15 : Rule := ⟨"市和沿海区（市）人民政府", .coordination, "组织", "制定风暴潮、赤潮、有害藻潮等海洋灾害应急预案"⟩
theorem rule_aaa49c3aa5b6_15 (e : Evidence) :
    review check_aaa49c3aa5b6_15 e = .met ↔ fulfilled check_aaa49c3aa5b6_15 e :=
  met_iff check_aaa49c3aa5b6_15 e
example : tests check_aaa49c3aa5b6_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第二十三条（节选）　市、区（市）人民政府及其有关部门应当推动产业融合创新发展，
推动职责核对
-/
def check_911482436ee2_23 : Rule := ⟨"市、区（市）人民政府及其有关部门", .promotion, "推动", "产业融合创新发展"⟩
theorem rule_911482436ee2_23 (e : Evidence) :
    review check_911482436ee2_23 e = .met ↔ fulfilled check_911482436ee2_23 e :=
  met_iff check_911482436ee2_23 e
example : tests check_911482436ee2_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第三十四条（节选）　发展改革、海洋发展、工业和信息化等部门应当协同推进降碳、减污、扩绿、增长，
协同职责核对
-/
def check_911482436ee2_34 : Rule := ⟨"发展改革、海洋发展、工业和信息化等部门", .coordination, "协同", "推进降碳、减污、扩绿、增长"⟩
theorem rule_911482436ee2_34 (e : Evidence) :
    review check_911482436ee2_34 e = .met ↔ fulfilled check_911482436ee2_34 e :=
  met_iff check_911482436ee2_34 e
example : tests check_911482436ee2_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第二十四条（节选）　业主大会成立前，对确需决定的物业管理区域内有关共有和共同管理权利的重大物业管理事项，筹备组应当组织业主依法共同决定并实施。
组织职责核对
-/
def check_8eaa158c8689_24 : Rule := ⟨"业主大会成立前，对确需决定的物业管理区域内有关共有和共同管理权利的重大物业管理事项，筹备组", .coordination, "组织", "业主依法共同决定并实施"⟩
theorem rule_8eaa158c8689_24 (e : Evidence) :
    review check_8eaa158c8689_24 e = .met ↔ fulfilled check_8eaa158c8689_24 e :=
  met_iff check_8eaa158c8689_24 e
example : tests check_8eaa158c8689_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第七十二条（节选）　业主委员会应当督促业主、物业使用人进行生活垃圾分类。
督促职责核对
-/
def check_8eaa158c8689_72 : Rule := ⟨"业主委员会", .procedure, "督促", "业主、物业使用人进行生活垃圾分类"⟩
theorem rule_8eaa158c8689_72 (e : Evidence) :
    review check_8eaa158c8689_72 e = .met ↔ fulfilled check_8eaa158c8689_72 e :=
  met_iff check_8eaa158c8689_72 e
example : tests check_8eaa158c8689_72 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第二十四条（节选）　政府有关部门应当引导科研机构、高等学校、企业和其他组织共同推进重大技术创新产品、服务标准的研究、制定；
引导职责核对
-/
def check_ab0717cf7995_24 : Rule := ⟨"政府有关部门", .promotion, "引导", "科研机构、高等学校、企业和其他组织共同推进重大技术创新产品、服务标准的研究、制定"⟩
theorem rule_ab0717cf7995_24 (e : Evidence) :
    review check_ab0717cf7995_24 e = .met ↔ fulfilled check_ab0717cf7995_24 e :=
  met_iff check_ab0717cf7995_24 e
example : tests check_ab0717cf7995_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第十三条（节选）　市、区（市）红十字会应当加强数字红十字会建设，
加强工作力度核对
-/
def check_f178e0000861_13 : Rule := ⟨"市、区（市）红十字会", .strengthen, "加强", "数字红十字会建设"⟩
theorem rule_f178e0000861_13 (e : Evidence) :
    review check_f178e0000861_13 e = .met ↔ fulfilled check_f178e0000861_13 e :=
  met_iff check_f178e0000861_13 e
example : tests check_f178e0000861_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第十五条（节选）　市、区（市）人民政府应当支持红十字会开展工作，
支持职责核对
-/
def check_f178e0000861_15 : Rule := ⟨"市、区（市）人民政府", .assistance, "支持", "红十字会开展工作"⟩
theorem rule_f178e0000861_15 (e : Evidence) :
    review check_f178e0000861_15 e = .met ↔ fulfilled check_f178e0000861_15 e :=
  met_iff check_f178e0000861_15 e
example : tests check_f178e0000861_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第二十条（节选）　市、区（市）人民政府和镇、街道、村、社区应当支持红十字会依托公共服务设施，
支持职责核对
-/
def check_f178e0000861_20 : Rule := ⟨"市、区（市）人民政府和镇、街道、村、社区", .assistance, "支持", "红十字会依托公共服务设施"⟩
theorem rule_f178e0000861_20 (e : Evidence) :
    review check_f178e0000861_20 e = .met ↔ fulfilled check_f178e0000861_20 e :=
  met_iff check_f178e0000861_20 e
example : tests check_f178e0000861_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第五十条（节选）　各行业主管部门应当配合人力资源社会保障部门做好本行业的技术技能人才需求统计和预测工作。
配合职责核对
-/
def check_7b4a8b7eb0a5_50 : Rule := ⟨"各行业主管部门", .assistance, "配合", "人力资源社会保障部门做好本行业的技术技能人才需求统计和预测工作"⟩
theorem rule_7b4a8b7eb0a5_50 (e : Evidence) :
    review check_7b4a8b7eb0a5_50 e = .met ↔ fulfilled check_7b4a8b7eb0a5_50 e :=
  met_iff check_7b4a8b7eb0a5_50 e
example : tests check_7b4a8b7eb0a5_50 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第十二条（节选）　综合开发应当统筹安排公共交通枢纽、商业服务等配套设施。
统筹职责核对
-/
def check_b80a31a8a63a_12 : Rule := ⟨"综合开发", .coordination, "统筹", "安排公共交通枢纽、商业服务等配套设施"⟩
theorem rule_b80a31a8a63a_12 (e : Evidence) :
    review check_b80a31a8a63a_12 e = .met ↔ fulfilled check_b80a31a8a63a_12 e :=
  met_iff check_b80a31a8a63a_12 e
example : tests check_b80a31a8a63a_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第十七条（节选）　市、区（市）人民政府及有关部门应当配合国家金融管理部门和金融机构、金融组织完善面向小型微型企业、农民专业合作社、农户的财产抵押制度和贷款抵押物认定办法。
配合职责核对
-/
def check_c7aa265ed432_17 : Rule := ⟨"市、区（市）人民政府及有关部门", .assistance, "配合", "国家金融管理部门和金融机构、金融组织完善面向小型微型企业、农民专业合作社、农户的财产抵押制度和贷款抵押物认定办法"⟩
theorem rule_c7aa265ed432_17 (e : Evidence) :
    review check_c7aa265ed432_17 e = .met ↔ fulfilled check_c7aa265ed432_17 e :=
  met_iff check_c7aa265ed432_17 e
example : tests check_c7aa265ed432_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
