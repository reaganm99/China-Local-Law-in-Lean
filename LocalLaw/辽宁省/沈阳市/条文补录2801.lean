import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第九条（节选）　报刊、广播、电视、网络等媒体应当加强舆论监督，
加强工作力度核对
-/
def check_1374f146715e_9 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "舆论监督"⟩
theorem rule_1374f146715e_9 (e : Evidence) :
    review check_1374f146715e_9 e = .met ↔ fulfilled check_1374f146715e_9 e :=
  met_iff check_1374f146715e_9 e
example : tests check_1374f146715e_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第十三条（节选）　市和区、县（市）人民政府及其有关主管部门应当支持各类服务中小微企业的创新创业载体的建设。
支持职责核对
-/
def check_1374f146715e_13 : Rule := ⟨"市和区、县（市）人民政府及其有关主管部门", .assistance, "支持", "各类服务中小微企业的创新创业载体的建设"⟩
theorem rule_1374f146715e_13 (e : Evidence) :
    review check_1374f146715e_13 e = .met ↔ fulfilled check_1374f146715e_13 e :=
  met_iff check_1374f146715e_13 e
example : tests check_1374f146715e_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第二十一条（节选）　行业协会、商会应当加强行业自律，
加强工作力度核对
-/
def check_1374f146715e_21 : Rule := ⟨"行业协会、商会", .strengthen, "加强", "行业自律"⟩
theorem rule_1374f146715e_21 (e : Evidence) :
    review check_1374f146715e_21 e = .met ↔ fulfilled check_1374f146715e_21 e :=
  met_iff check_1374f146715e_21 e
example : tests check_1374f146715e_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第四条（节选）　居民委员会、村民委员会应当协助有关行政部门做好养犬管理工作；
协助职责核对
-/
def check_c11c48ceb4c5_4 : Rule := ⟨"居民委员会、村民委员会", .assistance, "协助", "有关行政部门做好养犬管理工作"⟩
theorem rule_c11c48ceb4c5_4 (e : Evidence) :
    review check_c11c48ceb4c5_4 e = .met ↔ fulfilled check_c11c48ceb4c5_4 e :=
  met_iff check_c11c48ceb4c5_4 e
example : tests check_c11c48ceb4c5_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第二十条（节选）　市和区、县（市）人民政府水行政主管部门应当会同本级人民政府有关部门制定培训计划，
会同职责核对
-/
def check_3bf5821a4a0a_20 : Rule := ⟨"市和区、县（市）人民政府水行政主管部门", .coordination, "会同", "本级人民政府有关部门制定培训计划"⟩
theorem rule_3bf5821a4a0a_20 (e : Evidence) :
    review check_3bf5821a4a0a_20 e = .met ↔ fulfilled check_3bf5821a4a0a_20 e :=
  met_iff check_3bf5821a4a0a_20 e
example : tests check_3bf5821a4a0a_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第四十二条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_cbc36c1f145c_42 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_cbc36c1f145c_42 (e : Evidence) :
    review check_cbc36c1f145c_42 e = .met ↔ fulfilled check_cbc36c1f145c_42 e :=
  met_iff check_cbc36c1f145c_42 e
example : tests check_cbc36c1f145c_42 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第六条（节选）　企业工会应当协助本企业依法建立劳动争议调解委员会。
协助职责核对
-/
def check_e4657d5ccd5d_6 : Rule := ⟨"企业工会", .assistance, "协助", "本企业依法建立劳动争议调解委员会"⟩
theorem rule_e4657d5ccd5d_6 (e : Evidence) :
    review check_e4657d5ccd5d_6 e = .met ↔ fulfilled check_e4657d5ccd5d_6 e :=
  met_iff check_e4657d5ccd5d_6 e
example : tests check_e4657d5ccd5d_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第十二条（节选）　进行基本建设工程，市文物行政部门应当配合进行文物调查。
配合职责核对
-/
def check_37542dca459f_12 : Rule := ⟨"进行基本建设工程，市文物行政部门", .assistance, "配合", "进行文物调查"⟩
theorem rule_37542dca459f_12 (e : Evidence) :
    review check_37542dca459f_12 e = .met ↔ fulfilled check_37542dca459f_12 e :=
  met_iff check_37542dca459f_12 e
example : tests check_37542dca459f_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第十二条（节选）　资源综合开发应当统筹安排和同步规划公共交通枢纽、商业等公共配套设施的建设。
统筹职责核对
-/
def check_7cf88e5d32b3_12 : Rule := ⟨"资源综合开发", .coordination, "统筹", "安排和同步规划公共交通枢纽、商业等公共配套设施的建设"⟩
theorem rule_7cf88e5d32b3_12 (e : Evidence) :
    review check_7cf88e5d32b3_12 e = .met ↔ fulfilled check_7cf88e5d32b3_12 e :=
  met_iff check_7cf88e5d32b3_12 e
example : tests check_7cf88e5d32b3_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第十九条（节选）　对改建、扩建和重要部位维修的建设工程，建设单位应当组织设计、施工单位据实修改、补充和完善原建设工程档案；
组织职责核对
-/
def check_0567c9cbefc0_19 : Rule := ⟨"对改建、扩建和重要部位维修的建设工程，建设单位", .coordination, "组织", "设计、施工单位据实修改、补充和完善原建设工程档案"⟩
theorem rule_0567c9cbefc0_19 (e : Evidence) :
    review check_0567c9cbefc0_19 e = .met ↔ fulfilled check_0567c9cbefc0_19 e :=
  met_iff check_0567c9cbefc0_19 e
example : tests check_0567c9cbefc0_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第二十八条（节选）　市城建档案馆和区、县（市）城建档案馆（室）应当加强对城建档案的研究整理，
加强工作力度核对
-/
def check_0567c9cbefc0_28 : Rule := ⟨"市城建档案馆和区、县（市）城建档案馆（室）", .strengthen, "加强", "对城建档案的研究整理"⟩
theorem rule_0567c9cbefc0_28 (e : Evidence) :
    review check_0567c9cbefc0_28 e = .met ↔ fulfilled check_0567c9cbefc0_28 e :=
  met_iff check_0567c9cbefc0_28 e
example : tests check_0567c9cbefc0_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当加强对城市社区建设工作的宣传，
加强工作力度核对
-/
def check_d4a0d6f40023_8 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "对城市社区建设工作的宣传"⟩
theorem rule_d4a0d6f40023_8 (e : Evidence) :
    review check_d4a0d6f40023_8 e = .met ↔ fulfilled check_d4a0d6f40023_8 e :=
  met_iff check_d4a0d6f40023_8 e
example : tests check_d4a0d6f40023_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第二十二条（节选）　有关部门和居民委员会应当加强城市社区法治建设，
加强工作力度核对
-/
def check_d4a0d6f40023_22 : Rule := ⟨"有关部门和居民委员会", .strengthen, "加强", "城市社区法治建设"⟩
theorem rule_d4a0d6f40023_22 (e : Evidence) :
    review check_d4a0d6f40023_22 e = .met ↔ fulfilled check_d4a0d6f40023_22 e :=
  met_iff check_d4a0d6f40023_22 e
example : tests check_d4a0d6f40023_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第二十九条（节选）　市和区、县（市）人民政府应当强化其在城市社区基本公共服务供给保障中的主体地位，
加强工作力度核对
-/
def check_d4a0d6f40023_29 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "强化", "其在城市社区基本公共服务供给保障中的主体地位"⟩
theorem rule_d4a0d6f40023_29 (e : Evidence) :
    review check_d4a0d6f40023_29 e = .met ↔ fulfilled check_d4a0d6f40023_29 e :=
  met_iff check_d4a0d6f40023_29 e
example : tests check_d4a0d6f40023_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第七条（节选）　机关、企业事业单位、社会团体、基层群众性自治组织等，应当加强大气环境保护法律、法规和科学知识的宣传，
加强工作力度核对
-/
def check_98dd6e7f29af_7 : Rule := ⟨"机关、企业事业单位、社会团体、基层群众性自治组织等，", .strengthen, "加强", "大气环境保护法律、法规和科学知识的宣传"⟩
theorem rule_98dd6e7f29af_7 (e : Evidence) :
    review check_98dd6e7f29af_7 e = .met ↔ fulfilled check_98dd6e7f29af_7 e :=
  met_iff check_98dd6e7f29af_7 e
example : tests check_98dd6e7f29af_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第十八条（节选）　市和区、县（市）人民政府应当支持幼儿园为具有接受普通教育能力的残疾儿童提供融合教育。
支持职责核对
-/
def check_7cc8d1f1f843_18 : Rule := ⟨"市和区、县（市）人民政府", .assistance, "支持", "幼儿园为具有接受普通教育能力的残疾儿童提供融合教育"⟩
theorem rule_7cc8d1f1f843_18 (e : Evidence) :
    review check_7cc8d1f1f843_18 e = .met ↔ fulfilled check_7cc8d1f1f843_18 e :=
  met_iff check_7cc8d1f1f843_18 e
example : tests check_7cc8d1f1f843_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第二十八条（节选）　全社会应当支持志愿服务活动，
支持职责核对
-/
def check_f4a13763b3db_28 : Rule := ⟨"全社会", .assistance, "支持", "志愿服务活动"⟩
theorem rule_f4a13763b3db_28 (e : Evidence) :
    review check_f4a13763b3db_28 e = .met ↔ fulfilled check_f4a13763b3db_28 e :=
  met_iff check_f4a13763b3db_28 e
example : tests check_f4a13763b3db_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第三十三条（节选）　市和区、县（市）教育主管部门应当引导学生利用课余时间开展力所能及的志愿服务活动。
引导职责核对
-/
def check_f4a13763b3db_33 : Rule := ⟨"市和区、县（市）教育主管部门", .promotion, "引导", "学生利用课余时间开展力所能及的志愿服务活动"⟩
theorem rule_f4a13763b3db_33 (e : Evidence) :
    review check_f4a13763b3db_33 e = .met ↔ fulfilled check_f4a13763b3db_33 e :=
  met_iff check_f4a13763b3db_33 e
example : tests check_f4a13763b3db_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第八条（节选）　市和区、县（市）人民政府应当统筹数字基础设施建设布局，
统筹职责核对
-/
def check_290cf068bc0e_8 : Rule := ⟨"市和区、县（市）人民政府", .coordination, "统筹", "数字基础设施建设布局"⟩
theorem rule_290cf068bc0e_8 (e : Evidence) :
    review check_290cf068bc0e_8 e = .met ↔ fulfilled check_290cf068bc0e_8 e :=
  met_iff check_290cf068bc0e_8 e
example : tests check_290cf068bc0e_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第九条（节选）　市和区、县（市）工业和信息化、网信等有关主管部门应当支持新一代固定宽带网络、移动通信网络等信息网络基础设施建设，
支持职责核对
-/
def check_290cf068bc0e_9 : Rule := ⟨"市和区、县（市）工业和信息化、网信等有关主管部门", .assistance, "支持", "新一代固定宽带网络、移动通信网络等信息网络基础设施建设"⟩
theorem rule_290cf068bc0e_9 (e : Evidence) :
    review check_290cf068bc0e_9 e = .met ↔ fulfilled check_290cf068bc0e_9 e :=
  met_iff check_290cf068bc0e_9 e
example : tests check_290cf068bc0e_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第十五条（节选）　市和区、县（市）有关主管部门应当推动公共数据、企业数据、个人数据依法依规采集、加工、使用和流通。
推动职责核对
-/
def check_290cf068bc0e_15 : Rule := ⟨"市和区、县（市）有关主管部门", .promotion, "推动", "公共数据、企业数据、个人数据依法依规采集、加工、使用和流通"⟩
theorem rule_290cf068bc0e_15 (e : Evidence) :
    review check_290cf068bc0e_15 e = .met ↔ fulfilled check_290cf068bc0e_15 e :=
  met_iff check_290cf068bc0e_15 e
example : tests check_290cf068bc0e_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第三十七条（节选）　市和区、县（市）人民政府应当支持举办数字经济领域的会展、赛事、论坛等活动，
支持职责核对
-/
def check_290cf068bc0e_37 : Rule := ⟨"市和区、县（市）人民政府", .assistance, "支持", "举办数字经济领域的会展、赛事、论坛等活动"⟩
theorem rule_290cf068bc0e_37 (e : Evidence) :
    review check_290cf068bc0e_37 e = .met ↔ fulfilled check_290cf068bc0e_37 e :=
  met_iff check_290cf068bc0e_37 e
example : tests check_290cf068bc0e_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第七条（节选）　对未列入国家推广使用目录的建筑节能新技术、新工艺、新材料和新设备，市民用建筑节能管理机构应当组织技术论证。
组织职责核对
-/
def check_55810b30d087_7 : Rule := ⟨"对未列入国家推广使用目录的建筑节能新技术、新工艺、新材料和新设备，市民用建筑节能管理机构", .coordination, "组织", "技术论证"⟩
theorem rule_55810b30d087_7 (e : Evidence) :
    review check_55810b30d087_7 e = .met ↔ fulfilled check_55810b30d087_7 e :=
  met_iff check_55810b30d087_7 e
example : tests check_55810b30d087_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第二十九条（节选）　市和区、县（市）人民政府应当强化山水林田湖草系统治理，
加强工作力度核对
-/
def check_f52b376657da_29 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "强化", "山水林田湖草系统治理"⟩
theorem rule_f52b376657da_29 (e : Evidence) :
    review check_f52b376657da_29 e = .met ↔ fulfilled check_f52b376657da_29 e :=
  met_iff check_f52b376657da_29 e
example : tests check_f52b376657da_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第三十四条（节选）　市和区、县（市）房产主管部门应当配合本级市场监督管理部门监督物业服务企业依法履行电梯安全管理职责。
配合职责核对
-/
def check_14b30ad9922a_34 : Rule := ⟨"市和区、县（市）房产主管部门", .assistance, "配合", "本级市场监督管理部门监督物业服务企业依法履行电梯安全管理职责"⟩
theorem rule_14b30ad9922a_34 (e : Evidence) :
    review check_14b30ad9922a_34 e = .met ↔ fulfilled check_14b30ad9922a_34 e :=
  met_iff check_14b30ad9922a_34 e
example : tests check_14b30ad9922a_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第二十九条（节选）　市和区、县（市）知识产权主管部门和知识产权管理部门应当会同数据等部门推动建立与数据相关的知识产权保护机制，
会同职责核对
-/
def check_e39de1ad2ede_29 : Rule := ⟨"市和区、县（市）知识产权主管部门和知识产权管理部门", .coordination, "会同", "数据等部门推动建立与数据相关的知识产权保护机制"⟩
theorem rule_e39de1ad2ede_29 (e : Evidence) :
    review check_e39de1ad2ede_29 e = .met ↔ fulfilled check_e39de1ad2ede_29 e :=
  met_iff check_e39de1ad2ede_29 e
example : tests check_e39de1ad2ede_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第十五条（节选）　各级工会、共青团、妇联应当组织职工、青年、妇女开展技术培训、技术推广等科普活动。
组织职责核对
-/
def check_8911e70accc4_15 : Rule := ⟨"各级工会、共青团、妇联", .coordination, "组织", "职工、青年、妇女开展技术培训、技术推广等科普活动"⟩
theorem rule_8911e70accc4_15 (e : Evidence) :
    review check_8911e70accc4_15 e = .met ↔ fulfilled check_8911e70accc4_15 e :=
  met_iff check_8911e70accc4_15 e
example : tests check_8911e70accc4_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第四十五条（节选）　市和区、县（市）人民政府应当支持符合条件的科技型企业利用多层次资本市场，
支持职责核对
-/
def check_c66ead70a2b7_45 : Rule := ⟨"市和区、县（市）人民政府", .assistance, "支持", "符合条件的科技型企业利用多层次资本市场"⟩
theorem rule_c66ead70a2b7_45 (e : Evidence) :
    review check_c66ead70a2b7_45 e = .met ↔ fulfilled check_c66ead70a2b7_45 e :=
  met_iff check_c66ead70a2b7_45 e
example : tests check_c66ead70a2b7_45 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第八条（节选）　市和区、县（市）人民政府应当加强耕地质量保护的宣传教育，
加强工作力度核对
-/
def check_cc8bf1ee6755_8 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "加强", "耕地质量保护的宣传教育"⟩
theorem rule_cc8bf1ee6755_8 (e : Evidence) :
    review check_cc8bf1ee6755_8 e = .met ↔ fulfilled check_cc8bf1ee6755_8 e :=
  met_iff check_cc8bf1ee6755_8 e
example : tests check_cc8bf1ee6755_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第二十一条（节选）　对从事接触职业病危害的作业的劳动者，用人单位应当组织其进行职业健康检查。
组织职责核对
-/
def check_2510e7210ace_21 : Rule := ⟨"对从事接触职业病危害的作业的劳动者，用人单位", .coordination, "组织", "其进行职业健康检查"⟩
theorem rule_2510e7210ace_21 (e : Evidence) :
    review check_2510e7210ace_21 e = .met ↔ fulfilled check_2510e7210ace_21 e :=
  met_iff check_2510e7210ace_21 e
example : tests check_2510e7210ace_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第六条（节选）　市和区、县（市）人民政府应当鼓励和支持防御雷电灾害科学技术研究，
鼓励支持职责核对
-/
def check_1a042d6476bf_6 : Rule := ⟨"市和区、县（市）人民政府", .combined, "鼓励和支持", "防御雷电灾害科学技术研究"⟩
theorem rule_1a042d6476bf_6 (e : Evidence) :
    review check_1a042d6476bf_6 e = .met ↔ fulfilled check_1a042d6476bf_6 e :=
  met_iff check_1a042d6476bf_6 e
example : tests check_1a042d6476bf_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第二十六条（节选）　雷电灾害发生后，市和区、县（市）人民政府应当组织气象主管机构和其他有关部门对灾害发生的情况迅速展开调查，
组织职责核对
-/
def check_1a042d6476bf_26 : Rule := ⟨"雷电灾害发生后，市和区、县（市）人民政府", .coordination, "组织", "气象主管机构和其他有关部门对灾害发生的情况迅速展开调查"⟩
theorem rule_1a042d6476bf_26 (e : Evidence) :
    review check_1a042d6476bf_26 e = .met ↔ fulfilled check_1a042d6476bf_26 e :=
  met_iff check_1a042d6476bf_26 e
example : tests check_1a042d6476bf_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
