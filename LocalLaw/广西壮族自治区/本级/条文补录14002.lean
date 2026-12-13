import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第十八条（节选）　乡、民族乡、镇人民代表大会举行会议时，主席团、本级人民政府，可以向本级人民代表大会提出属于本级人民代表大会职权范围内的议案，由主席团决定提交人民代表大会会议审议。
明列经办方与办理记录
-/
def check_d4a1151fe19d_18 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会举行会议时，主席团、本级人民政府，可以向本级人民代表大会提出属于本级人民代表大会职权范围内的议案，", "主席团", .listed, "决定提交人民代表大会会议审议"⟩
theorem rule_d4a1151fe19d_18 (e : Evidence) :
    recorded check_d4a1151fe19d_18 e = true ↔ e.inScope check_d4a1151fe19d_18.context = true ∧
      e.sameMatter = true ∧ required check_d4a1151fe19d_18 e :=
  recorded_iff check_d4a1151fe19d_18 e
example : tests check_d4a1151fe19d_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第二十六条（节选）　乡、民族乡、镇人民代表大会审议议案和报告时，代表可以提出询问，由有关机关和单位负责人到会作说明。
明列经办方与办理记录
-/
def check_d4a1151fe19d_26 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会审议议案和报告时，代表可以提出询问，", "有关机关和单位", .listed, "负责人到会作说明"⟩
theorem rule_d4a1151fe19d_26 (e : Evidence) :
    recorded check_d4a1151fe19d_26 e = true ↔ e.inScope check_d4a1151fe19d_26.context = true ∧
      e.sameMatter = true ∧ required check_d4a1151fe19d_26 e :=
  recorded_iff check_d4a1151fe19d_26 e
example : tests check_d4a1151fe19d_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第四十七条（节选）　代表建议、批评和意见的办理情况，应当向主席团报告，由主席团汇总后报告本级人民代表大会，并予以公开。
明列经办方与办理记录
-/
def check_d4a1151fe19d_47 : Rule :=
  ⟨"代表建议、批评和意见的办理情况，应当向主席团报告，", "主席团", .listed, "汇总后报告本级人民代表大会，并予以公开"⟩
theorem rule_d4a1151fe19d_47 (e : Evidence) :
    recorded check_d4a1151fe19d_47 e = true ↔ e.inScope check_d4a1151fe19d_47.context = true ∧
      e.sameMatter = true ∧ required check_d4a1151fe19d_47 e :=
  recorded_iff check_d4a1151fe19d_47 e
example : tests check_d4a1151fe19d_47 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第二十六条（节选）　本年度承办五件以上代表建议、批评和意见的单位应当结合本单位职责和工作重点，按照各自主办、分办以及独办代表建议、批评和意见总数百分之二十左右的比例，选择若干综合性强、涉及面广、办理难度大或者问题反映比较集中的代表建议、批评和意见，作为办理重点，由承办单位负责人牵头办理。
明列经办方与办理记录
-/
def check_0dc394c97bb9_26 : Rule :=
  ⟨"本年度承办五件以上代表建议、批评和意见的单位应当结合本单位职责和工作重点，按照各自主办、分办以及独办代表建议、批评和意见总数百分之二十左右的比例，选择若干综合性强、涉及面广、办理难度大或者问题反映比较集中的代表建议、批评和意见，作为办理重点，", "承办单位", .listed, "负责人牵头办理"⟩
theorem rule_0dc394c97bb9_26 (e : Evidence) :
    recorded check_0dc394c97bb9_26 e = true ↔ e.inScope check_0dc394c97bb9_26.context = true ∧
      e.sameMatter = true ∧ required check_0dc394c97bb9_26 e :=
  recorded_iff check_0dc394c97bb9_26 e
example : tests check_0dc394c97bb9_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第三十七条（节选）　自治区人民代表大会常务委员会办公厅、自治区人民政府办公厅、自治区高级人民法院、自治区人民检察院每年在自治区人民代表大会会议期间提出的代表建议、批评和意见中，选取一定数量代表反映比较集中、社会普遍关注、关系人民群众切身利益、影响地方发展等方面的代表建议、批评和意见，由自治区人民代表大会常务委员会、自治区人民政府负责人，以及自治区高级人民法院、自治区人民检察院主要负责人领衔督办。
明列经办方与办理记录
-/
def check_0dc394c97bb9_37 : Rule :=
  ⟨"自治区人民代表大会常务委员会办公厅、自治区人民政府办公厅、自治区高级人民法院、自治区人民检察院每年在自治区人民代表大会会议期间提出的代表建议、批评和意见中，选取一定数量代表反映比较集中、社会普遍关注、关系人民群众切身利益、影响地方发展等方面的代表建议、批评和意见，", "自治区人民代表大会常务委员会、自治区人民政府", .listed, "负责人，以及自治区高级人民法院、自治区人民检察院主要负责人领衔督办"⟩
theorem rule_0dc394c97bb9_37 (e : Evidence) :
    recorded check_0dc394c97bb9_37 e = true ↔ e.inScope check_0dc394c97bb9_37.context = true ∧
      e.sameMatter = true ∧ required check_0dc394c97bb9_37 e :=
  recorded_iff check_0dc394c97bb9_37 e
example : tests check_0dc394c97bb9_37 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第五十三条（节选）　常委会会议通过的地方性法规、法规解释和自治区人民代表大会代表选举、补选、辞职、罢免等事项，由常委会发布公告予以公布。
明列经办方与办理记录
-/
def check_20a0ab9dc7a3_53 : Rule :=
  ⟨"常委会会议通过的地方性法规、法规解释和自治区人民代表大会代表选举、补选、辞职、罢免等事项，", "常委会", .listed, "发布公告予以公布"⟩
theorem rule_20a0ab9dc7a3_53 (e : Evidence) :
    recorded check_20a0ab9dc7a3_53 e = true ↔ e.inScope check_20a0ab9dc7a3_53.context = true ∧
      e.sameMatter = true ∧ required check_20a0ab9dc7a3_53 e :=
  recorded_iff check_20a0ab9dc7a3_53 e
example : tests check_20a0ab9dc7a3_53 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第三十四条（节选）　未建立工会的企业，应当在上级工会指导下，由职工选举代表组成工作委员会负责职工（代表）大会的日常工作。
明列经办方与办理记录
-/
def check_b25e711425e5_34 : Rule :=
  ⟨"未建立工会的企业，应当在上级工会指导下，", "职工选举代表组成工作委员会", .listed, "负责职工（代表）大会的日常工作"⟩
theorem rule_b25e711425e5_34 (e : Evidence) :
    recorded check_b25e711425e5_34 e = true ↔ e.inScope check_b25e711425e5_34.context = true ∧
      e.sameMatter = true ∧ required check_b25e711425e5_34 e :=
  recorded_iff check_b25e711425e5_34 e
example : tests check_b25e711425e5_34 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第二十九条（节选）　累积记分制度具体实施办法由自治区人民政府制定。
明列经办方与办理记录
-/
def check_db16ac8789e5_29 : Rule :=
  ⟨"累积记分制度具体实施办法", "自治区人民政府", .listed, "制定"⟩
theorem rule_db16ac8789e5_29 (e : Evidence) :
    recorded check_db16ac8789e5_29 e = true ↔ e.inScope check_db16ac8789e5_29.context = true ∧
      e.sameMatter = true ∧ required check_db16ac8789e5_29 e :=
  recorded_iff check_db16ac8789e5_29 e
example : tests check_db16ac8789e5_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第六条（节选）　对保护和改善农业环境做出显著成绩的单位和个人，由县级以上人民政府或者农业行政主管部门给予表彰和奖励。
备选经办方的同案记录
-/
def check_38c2bb4ab0e1_6 : Rule :=
  ⟨"对保护和改善农业环境做出显著成绩的单位和个人，", "县级以上人民政府", .either "农业行政主管部门", "给予表彰和奖励"⟩
theorem rule_38c2bb4ab0e1_6 (e : Evidence) :
    recorded check_38c2bb4ab0e1_6 e = true ↔ e.inScope check_38c2bb4ab0e1_6.context = true ∧
      e.sameMatter = true ∧ required check_38c2bb4ab0e1_6 e :=
  recorded_iff check_38c2bb4ab0e1_6 e
example : tests check_38c2bb4ab0e1_6 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第十四条（节选）　对在一定区域内集中生长形成的古树群体，可以实行整体保护，并按照涉及古树名木的最高保护等级，由相应的古树名木主管部门认定为古树群，报本级人民政府批准后依法公布。
明列经办方与办理记录
-/
def check_84cb87b14cc1_14 : Rule :=
  ⟨"对在一定区域内集中生长形成的古树群体，可以实行整体保护，并按照涉及古树名木的最高保护等级，", "相应的古树名木主管部门", .listed, "认定为古树群，报本级人民政府批准后依法公布"⟩
theorem rule_84cb87b14cc1_14 (e : Evidence) :
    recorded check_84cb87b14cc1_14 e = true ↔ e.inScope check_84cb87b14cc1_14.context = true ∧
      e.sameMatter = true ∧ required check_84cb87b14cc1_14 e :=
  recorded_iff check_84cb87b14cc1_14 e
example : tests check_84cb87b14cc1_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第十五条（节选）　个人之间、个人与单位之间发生的土地权属纠纷，由乡镇人民政府或者县级以上人民政府处理。
备选经办方的同案记录
-/
def check_edea94233596_15 : Rule :=
  ⟨"个人之间、个人与单位之间发生的土地权属纠纷，", "乡镇人民政府", .either "县级以上人民政府", "处理"⟩
theorem rule_edea94233596_15 (e : Evidence) :
    recorded check_edea94233596_15 e = true ↔ e.inScope check_edea94233596_15.context = true ∧
      e.sameMatter = true ∧ required check_edea94233596_15 e :=
  recorded_iff check_edea94233596_15 e
example : tests check_edea94233596_15 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第四十一条（节选）　国有土地租赁由设区的市、县（市）人民政府统一组织，自然资源主管部门负责具体实施，通过招标、拍卖、挂牌等竞争性方式或者协议方式确定土地承租人并签订国有土地租赁合同。
明列经办方与办理记录
-/
def check_0cca74435909_41 : Rule :=
  ⟨"国有土地租赁", "设区的市、县（市）人民政府", .listed, "统一组织，自然资源主管部门负责具体实施，通过招标、拍卖、挂牌等竞争性方式或者协议方式确定土地承租人并签订国有土地租赁合同"⟩
theorem rule_0cca74435909_41 (e : Evidence) :
    recorded check_0cca74435909_41 e = true ↔ e.inScope check_0cca74435909_41.context = true ∧
      e.sameMatter = true ∧ required check_0cca74435909_41 e :=
  recorded_iff check_0cca74435909_41 e
example : tests check_0cca74435909_41 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第十七条（节选）　义务教育阶段学校的教育教学活动由县级以上人民政府教育行政部门统一管理。
明列经办方与办理记录
-/
def check_ef1d1c65a24d_17 : Rule :=
  ⟨"义务教育阶段学校的教育教学活动", "县级以上人民政府教育行政部门", .listed, "统一管理"⟩
theorem rule_ef1d1c65a24d_17 (e : Evidence) :
    recorded check_ef1d1c65a24d_17 e = true ↔ e.inScope check_ef1d1c65a24d_17.context = true ∧
      e.sameMatter = true ∧ required check_ef1d1c65a24d_17 e :=
  recorded_iff check_ef1d1c65a24d_17 e
example : tests check_ef1d1c65a24d_17 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第十四条（节选）　自治区人民政府指定审批控制性详细规划和修建性详细规划的区域以及指定的条件、程序等，由自治区人民政府城乡规划主管部门制定，报自治区人民政府批准后执行。
明列经办方与办理记录
-/
def check_eb01f3285929_14 : Rule :=
  ⟨"自治区人民政府指定审批控制性详细规划和修建性详细规划的区域以及指定的条件、程序等，", "自治区人民政府城乡规划主管部门", .listed, "制定，报自治区人民政府批准后执行"⟩
theorem rule_eb01f3285929_14 (e : Evidence) :
    recorded check_eb01f3285929_14 e = true ↔ e.inScope check_eb01f3285929_14.context = true ∧
      e.sameMatter = true ∧ required check_eb01f3285929_14 e :=
  recorded_iff check_eb01f3285929_14 e
example : tests check_eb01f3285929_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第七条（节选）　居民委员会的设立、撤销、规模调整，由街道办事处提出，报所在地的不设区的市、市辖区的人民政府批准。
明列经办方与办理记录
-/
def check_f322ead241b9_7 : Rule :=
  ⟨"居民委员会的设立、撤销、规模调整，", "街道办事处", .listed, "提出，报所在地的不设区的市、市辖区的人民政府批准"⟩
theorem rule_f322ead241b9_7 (e : Evidence) :
    recorded check_f322ead241b9_7 e = true ↔ e.inScope check_f322ead241b9_7.context = true ∧
      e.sameMatter = true ∧ required check_f322ead241b9_7 e :=
  recorded_iff check_f322ead241b9_7 e
example : tests check_f322ead241b9_7 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第十四条（节选）　林业主管部门管理的国有林场、苗圃和自然保护区的撤销、合并，以及林业主管部门管理的自然保护区隶属关系的改变，由县级以上人民政府林业主管部门审查，报同级人民政府批准。
明列经办方与办理记录
-/
def check_62b6d113b4d1_14 : Rule :=
  ⟨"林业主管部门管理的国有林场、苗圃和自然保护区的撤销、合并，以及林业主管部门管理的自然保护区隶属关系的改变，", "县级以上人民政府林业主管部门", .listed, "审查，报同级人民政府批准"⟩
theorem rule_62b6d113b4d1_14 (e : Evidence) :
    recorded check_62b6d113b4d1_14 e = true ↔ e.inScope check_62b6d113b4d1_14.context = true ∧
      e.sameMatter = true ∧ required check_62b6d113b4d1_14 e :=
  recorded_iff check_62b6d113b4d1_14 e
example : tests check_62b6d113b4d1_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第二十三条（节选）　自治区植树造林总体规划由自治区林业主管部门负责组织制定，报自治区人民政府批准后实施。
明列经办方与办理记录
-/
def check_62b6d113b4d1_23 : Rule :=
  ⟨"自治区植树造林总体规划", "自治区林业主管部门", .listed, "负责组织制定，报自治区人民政府批准后实施"⟩
theorem rule_62b6d113b4d1_23 (e : Evidence) :
    recorded check_62b6d113b4d1_23 e = true ↔ e.inScope check_62b6d113b4d1_23.context = true ∧
      e.sameMatter = true ∧ required check_62b6d113b4d1_23 e :=
  recorded_iff check_62b6d113b4d1_23 e
example : tests check_62b6d113b4d1_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第十四条（节选）　水产苗种管理办法由自治区人民政府制定。
明列经办方与办理记录
-/
def check_c58b2087891c_14 : Rule :=
  ⟨"水产苗种管理办法", "自治区人民政府", .listed, "制定"⟩
theorem rule_c58b2087891c_14 (e : Evidence) :
    recorded check_c58b2087891c_14 e = true ↔ e.inScope check_c58b2087891c_14.context = true ∧
      e.sameMatter = true ∧ required check_c58b2087891c_14 e :=
  recorded_iff check_c58b2087891c_14 e
example : tests check_c58b2087891c_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第五十五条（节选）　禁止和严格限制的产业、产品名录，由河池市人民政府确定并公布。
明列经办方与办理记录
-/
def check_43f787d9297f_55 : Rule :=
  ⟨"禁止和严格限制的产业、产品名录，", "河池市人民政府", .listed, "确定并公布"⟩
theorem rule_43f787d9297f_55 (e : Evidence) :
    recorded check_43f787d9297f_55 e = true ↔ e.inScope check_43f787d9297f_55.context = true ∧
      e.sameMatter = true ∧ required check_43f787d9297f_55 e :=
  recorded_iff check_43f787d9297f_55 e
example : tests check_43f787d9297f_55 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第八条（节选）　收据的领购对象必须是具有独立核算的会计单位，其所属非独立核算单位使用的收据，由会计单位财务主管部门统一向财政主管部门领购，并负责收据的保管、分发和集中核销。
明列经办方与办理记录
-/
def check_a4b86dedb239_8 : Rule :=
  ⟨"收据的领购对象必须是具有独立核算的会计单位，其所属非独立核算单位使用的收据，", "会计单位财务主管部门", .listed, "统一向财政主管部门领购，并负责收据的保管、分发和集中核销"⟩
theorem rule_a4b86dedb239_8 (e : Evidence) :
    recorded check_a4b86dedb239_8 e = true ↔ e.inScope check_a4b86dedb239_8.context = true ∧
      e.sameMatter = true ∧ required check_a4b86dedb239_8 e :=
  recorded_iff check_a4b86dedb239_8 e
example : tests check_a4b86dedb239_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第二条（节选）　文物由县级以上人民政府文物行政部门组织认定。
明列经办方与办理记录
-/
def check_9a7551d8aa07_2 : Rule :=
  ⟨"文物", "县级以上人民政府文物行政部门", .listed, "组织认定"⟩
theorem rule_9a7551d8aa07_2 (e : Evidence) :
    recorded check_9a7551d8aa07_2 e = true ↔ e.inScope check_9a7551d8aa07_2.context = true ∧
      e.sameMatter = true ∧ required check_9a7551d8aa07_2 e :=
  recorded_iff check_9a7551d8aa07_2 e
example : tests check_9a7551d8aa07_2 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第十三条（节选）　变更文物保护单位行政隶属关系的，由核定公布该文物保护单位的人民政府批准，批准前应当征求上一级人民政府文物行政部门的意见。
明列经办方与办理记录
-/
def check_9a7551d8aa07_13 : Rule :=
  ⟨"变更文物保护单位行政隶属关系的，", "核定公布该文物保护单位的人民政府", .listed, "批准，批准前应当征求上一级人民政府文物行政部门的意见"⟩
theorem rule_9a7551d8aa07_13 (e : Evidence) :
    recorded check_9a7551d8aa07_13 e = true ↔ e.inScope check_9a7551d8aa07_13.context = true ∧
      e.sameMatter = true ∧ required check_9a7551d8aa07_13 e :=
  recorded_iff check_9a7551d8aa07_13 e
example : tests check_9a7551d8aa07_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第九条（节选）　根据自治区有关规定被确定为森林防火重点监管县（市、区）的，由自治区人民政府森林防火指挥机构督促整改，通报全区，并向社会公布。
明列经办方与办理记录
-/
def check_5b45c14116b7_9 : Rule :=
  ⟨"根据自治区有关规定被确定为森林防火重点监管县（市、区）的，", "自治区人民政府森林防火指挥机构", .listed, "督促整改，通报全区，并向社会公布"⟩
theorem rule_5b45c14116b7_9 (e : Evidence) :
    recorded check_5b45c14116b7_9 e = true ↔ e.inScope check_5b45c14116b7_9.context = true ∧
      e.sameMatter = true ∧ required check_5b45c14116b7_9 e :=
  recorded_iff check_5b45c14116b7_9 e
example : tests check_5b45c14116b7_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第十五条（节选）　河道采砂许可由有许可权的水行政主管部门通过招标、拍卖等公平竞争的方式实施。
明列经办方与办理记录
-/
def check_ef0837f3a3ad_15 : Rule :=
  ⟨"河道采砂许可", "有许可权的水行政主管部门", .listed, "通过招标、拍卖等公平竞争的方式实施"⟩
theorem rule_ef0837f3a3ad_15 (e : Evidence) :
    recorded check_ef0837f3a3ad_15 e = true ↔ e.inScope check_ef0837f3a3ad_15.context = true ∧
      e.sameMatter = true ∧ required check_ef0837f3a3ad_15 e :=
  recorded_iff check_ef0837f3a3ad_15 e
example : tests check_ef0837f3a3ad_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第四十二条（节选）　违反本条例第二十三条规定，未按港口行政管理部门通知限期修复受损的公用基础设施或者清除废弃物的，港口行政管理部门组织修复或者清除，费用由建设单位承担。
明列经办方与办理记录
-/
def check_e68db408a5d3_42 : Rule :=
  ⟨"违反本条例第二十三条规定，未按港口行政管理部门通知限期修复受损的公用基础设施或者清除废弃物的，港口行政管理部门组织修复或者清除，费用", "建设单位", .listed, "承担"⟩
theorem rule_e68db408a5d3_42 (e : Evidence) :
    recorded check_e68db408a5d3_42 e = true ↔ e.inScope check_e68db408a5d3_42.context = true ∧
      e.sameMatter = true ∧ required check_e68db408a5d3_42 e :=
  recorded_iff check_e68db408a5d3_42 e
example : tests check_e68db408a5d3_42 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第五十六条（节选）　招投标具体办法由自治区人民政府住房城乡建设主管部门制定。
明列经办方与办理记录
-/
def check_d2c63f5fc350_56 : Rule :=
  ⟨"招投标具体办法", "自治区人民政府住房城乡建设主管部门", .listed, "制定"⟩
theorem rule_d2c63f5fc350_56 (e : Evidence) :
    recorded check_d2c63f5fc350_56 e = true ↔ e.inScope check_d2c63f5fc350_56.context = true ∧
      e.sameMatter = true ∧ required check_d2c63f5fc350_56 e :=
  recorded_iff check_d2c63f5fc350_56 e
example : tests check_d2c63f5fc350_56 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第十一条（节选）　探矿权使用费和地方人民政府财政出资勘查形成的探矿权价款，由登记管理机关收取，全部纳入同级财政预算管理。
明列经办方与办理记录
-/
def check_965f39e06827_11 : Rule :=
  ⟨"探矿权使用费和地方人民政府财政出资勘查形成的探矿权价款，", "登记管理机关", .listed, "收取，全部纳入同级财政预算管理"⟩
theorem rule_965f39e06827_11 (e : Evidence) :
    recorded check_965f39e06827_11 e = true ↔ e.inScope check_965f39e06827_11.context = true ∧
      e.sameMatter = true ∧ required check_965f39e06827_11 e :=
  recorded_iff check_965f39e06827_11 e
example : tests check_965f39e06827_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第九条（节选）　县级以上人民政府农业农村主管部门发现不宜在本地区继续推广的蚕品种，应当向自治区人民政府农业农村主管部门提出终止推广建议，经自治区蚕品种审定委员会确认后，由自治区人民政府农业农村主管部门发布终止推广公告。
明列经办方与办理记录
-/
def check_8917d8171631_9 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门发现不宜在本地区继续推广的蚕品种，应当向自治区人民政府农业农村主管部门提出终止推广建议，经自治区蚕品种审定委员会确认后，", "自治区人民政府农业农村主管部门", .listed, "发布终止推广公告"⟩
theorem rule_8917d8171631_9 (e : Evidence) :
    recorded check_8917d8171631_9 e = true ↔ e.inScope check_8917d8171631_9.context = true ∧
      e.sameMatter = true ∧ required check_8917d8171631_9 e :=
  recorded_iff check_8917d8171631_9 e
example : tests check_8917d8171631_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第十四条（节选）　自治区禁止生产加工的食品目录，由自治区市场监督管理部门制定，并向社会公布。
明列经办方与办理记录
-/
def check_a5651f64cedf_14 : Rule :=
  ⟨"自治区禁止生产加工的食品目录，", "自治区市场监督管理部门", .listed, "制定，并向社会公布"⟩
theorem rule_a5651f64cedf_14 (e : Evidence) :
    recorded check_a5651f64cedf_14 e = true ↔ e.inScope check_a5651f64cedf_14.context = true ∧
      e.sameMatter = true ∧ required check_a5651f64cedf_14 e :=
  recorded_iff check_a5651f64cedf_14 e
example : tests check_a5651f64cedf_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
