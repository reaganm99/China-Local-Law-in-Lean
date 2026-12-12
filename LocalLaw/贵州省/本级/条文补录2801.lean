import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第五十八条（节选）　省、市州人民政府中医药主管部门应当组织成立中医药专家委员会，
组织职责核对
-/
def check_4702428dd60a_58 : Rule := ⟨"省、市州人民政府中医药主管部门", .coordination, "组织", "成立中医药专家委员会"⟩
theorem rule_4702428dd60a_58 (e : Evidence) :
    review check_4702428dd60a_58 e = .met ↔ fulfilled check_4702428dd60a_58 e :=
  met_iff check_4702428dd60a_58 e
example : tests check_4702428dd60a_58 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第四条（节选）　省人民政府应当推进重要农产品保障战略的实施，
推进职责核对
-/
def check_3d4c7a530326_4 : Rule := ⟨"省人民政府", .promotion, "推进", "重要农产品保障战略的实施"⟩
theorem rule_3d4c7a530326_4 (e : Evidence) :
    review check_3d4c7a530326_4 e = .met ↔ fulfilled check_3d4c7a530326_4 e :=
  met_iff check_3d4c7a530326_4 e
example : tests check_3d4c7a530326_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第十五条（节选）　乡村振兴有关规划的编制和修改，应当征求村民、专家以及其他利益相关方的意见，
征求职责核对
-/
def check_3d4c7a530326_15 : Rule := ⟨"乡村振兴有关规划的编制和修改，", .procedure, "征求", "村民、专家以及其他利益相关方的意见"⟩
theorem rule_3d4c7a530326_15 (e : Evidence) :
    review check_3d4c7a530326_15 e = .met ↔ fulfilled check_3d4c7a530326_15 e :=
  met_iff check_3d4c7a530326_15 e
example : tests check_3d4c7a530326_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第三十八条（节选）　乡镇人民政府（街道办事处）应当指导农村基层群众性自治组织引导村民制定和完善村规民约，
指导职责核对
-/
def check_3d4c7a530326_38 : Rule := ⟨"乡镇人民政府（街道办事处）", .assistance, "指导", "农村基层群众性自治组织引导村民制定和完善村规民约"⟩
theorem rule_3d4c7a530326_38 (e : Evidence) :
    review check_3d4c7a530326_38 e = .met ↔ fulfilled check_3d4c7a530326_38 e :=
  met_iff check_3d4c7a530326_38 e
example : tests check_3d4c7a530326_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第十五条（节选）　常务委员会办事机构对常务委员会会议情况和相关内容，应当组织新闻媒体及时准确宣传报道。
组织职责核对
-/
def check_8e9648ee3ad4_15 : Rule := ⟨"常务委员会办事机构对常务委员会会议情况和相关内容，", .coordination, "组织", "新闻媒体及时准确宣传报道"⟩
theorem rule_8e9648ee3ad4_15 (e : Evidence) :
    review check_8e9648ee3ad4_15 e = .met ↔ fulfilled check_8e9648ee3ad4_15 e :=
  met_iff check_8e9648ee3ad4_15 e
example : tests check_8e9648ee3ad4_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第九条（节选）　省人民代表大会会议举行前，省人民代表大会常务委员会应当组织代表进行专题调研、集中视察，
组织职责核对
-/
def check_98c09cfc92aa_9 : Rule := ⟨"省人民代表大会会议举行前，省人民代表大会常务委员会", .coordination, "组织", "代表进行专题调研、集中视察"⟩
theorem rule_98c09cfc92aa_9 (e : Evidence) :
    review check_98c09cfc92aa_9 e = .met ↔ fulfilled check_98c09cfc92aa_9 e :=
  met_iff check_98c09cfc92aa_9 e
example : tests check_98c09cfc92aa_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第二十六条（节选）　因签订集体合同发生的争议，双方协商不能解决的，劳动和社会保障行政部门应当组织同级工会、企业组织代表协调处理。
组织职责核对
-/
def check_6b718a41a3f5_26 : Rule := ⟨"因签订集体合同发生的争议，双方协商不能解决的，劳动和社会保障行政部门", .coordination, "组织", "同级工会、企业组织代表协调处理"⟩
theorem rule_6b718a41a3f5_26 (e : Evidence) :
    review check_6b718a41a3f5_26 e = .met ↔ fulfilled check_6b718a41a3f5_26 e :=
  met_iff check_6b718a41a3f5_26 e
example : tests check_6b718a41a3f5_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第四十四条（节选）　县级以上人民政府及有关部门应当支持传统村落民族民间手工业发展，
支持职责核对
-/
def check_bc7c48a1e45f_44 : Rule := ⟨"县级以上人民政府及有关部门", .assistance, "支持", "传统村落民族民间手工业发展"⟩
theorem rule_bc7c48a1e45f_44 (e : Evidence) :
    review check_bc7c48a1e45f_44 e = .met ↔ fulfilled check_bc7c48a1e45f_44 e :=
  met_iff check_bc7c48a1e45f_44 e
example : tests check_bc7c48a1e45f_44 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第九条（节选）　下一级供销合作社的重大经营决策和重要资产处置应当征求上一级供销合作社意见。
征求职责核对
-/
def check_8cb4a4378733_9 : Rule := ⟨"下一级供销合作社的重大经营决策和重要资产处置", .procedure, "征求", "上一级供销合作社意见"⟩
theorem rule_8cb4a4378733_9 (e : Evidence) :
    review check_8cb4a4378733_9 e = .met ↔ fulfilled check_8cb4a4378733_9 e :=
  met_iff check_8cb4a4378733_9 e
example : tests check_8cb4a4378733_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第十九条（节选）　供销合作社应当统筹规划、合理布局，
统筹职责核对
-/
def check_8cb4a4378733_19 : Rule := ⟨"供销合作社", .coordination, "统筹", "规划、合理布局"⟩
theorem rule_8cb4a4378733_19 (e : Evidence) :
    review check_8cb4a4378733_19 e = .met ↔ fulfilled check_8cb4a4378733_19 e :=
  met_iff check_8cb4a4378733_19 e
example : tests check_8cb4a4378733_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第六条（节选）　各级人民政府应当推动民族团结进步繁荣发展示范区、民族团结进步示范点建设，
推动职责核对
-/
def check_35fdb7b54d77_6 : Rule := ⟨"各级人民政府", .promotion, "推动", "民族团结进步繁荣发展示范区、民族团结进步示范点建设"⟩
theorem rule_35fdb7b54d77_6 (e : Evidence) :
    review check_35fdb7b54d77_6 e = .met ↔ fulfilled check_35fdb7b54d77_6 e :=
  met_iff check_35fdb7b54d77_6 e
example : tests check_35fdb7b54d77_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第十一条（节选）　项目承担单位应当加强知识产权创造、管理与运用。
加强工作力度核对
-/
def check_cbe903034ad2_11 : Rule := ⟨"项目承担单位", .strengthen, "加强", "知识产权创造、管理与运用"⟩
theorem rule_cbe903034ad2_11 (e : Evidence) :
    review check_cbe903034ad2_11 e = .met ↔ fulfilled check_cbe903034ad2_11 e :=
  met_iff check_cbe903034ad2_11 e
example : tests check_cbe903034ad2_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第二十八条（节选）　科技教育、医疗卫生、广播影视、新闻出版、社会保障、金融保险、公用事业等社会公共服务单位，应当加强信息技术的推广应用，
加强工作力度核对
-/
def check_ad01ba2e01b0_28 : Rule := ⟨"科技教育、医疗卫生、广播影视、新闻出版、社会保障、金融保险、公用事业等社会公共服务单位，", .strengthen, "加强", "信息技术的推广应用"⟩
theorem rule_ad01ba2e01b0_28 (e : Evidence) :
    review check_ad01ba2e01b0_28 e = .met ↔ fulfilled check_ad01ba2e01b0_28 e :=
  met_iff check_ad01ba2e01b0_28 e
example : tests check_ad01ba2e01b0_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第十八条（节选）　公共图书馆选址和建设方案应当组织行业专家论证，
组织职责核对
-/
def check_3b1abaed1961_18 : Rule := ⟨"公共图书馆选址和建设方案", .coordination, "组织", "行业专家论证"⟩
theorem rule_3b1abaed1961_18 (e : Evidence) :
    review check_3b1abaed1961_18 e = .met ↔ fulfilled check_3b1abaed1961_18 e :=
  met_iff check_3b1abaed1961_18 e
example : tests check_3b1abaed1961_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第三十七条（节选）　公共图书馆应当加强古籍及稀见文献的整理、出版和研究。
加强工作力度核对
-/
def check_3b1abaed1961_37 : Rule := ⟨"公共图书馆", .strengthen, "加强", "古籍及稀见文献的整理、出版和研究"⟩
theorem rule_3b1abaed1961_37 (e : Evidence) :
    review check_3b1abaed1961_37 e = .met ↔ fulfilled check_3b1abaed1961_37 e :=
  met_iff check_3b1abaed1961_37 e
example : tests check_3b1abaed1961_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第八条（节选）　广播、电视、报刊、网络等新闻媒体应当加强对养老服务的公益宣传。
加强工作力度核对
-/
def check_452161a4cf5b_8 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .strengthen, "加强", "对养老服务的公益宣传"⟩
theorem rule_452161a4cf5b_8 (e : Evidence) :
    review check_452161a4cf5b_8 e = .met ↔ fulfilled check_452161a4cf5b_8 e :=
  met_iff check_452161a4cf5b_8 e
example : tests check_452161a4cf5b_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第二十二条（节选）　省人民政府民政部门应当组织制定老年人能力评估标准，
组织职责核对
-/
def check_452161a4cf5b_22 : Rule := ⟨"省人民政府民政部门", .coordination, "组织", "制定老年人能力评估标准"⟩
theorem rule_452161a4cf5b_22 (e : Evidence) :
    review check_452161a4cf5b_22 e = .met ↔ fulfilled check_452161a4cf5b_22 e :=
  met_iff check_452161a4cf5b_22 e
example : tests check_452161a4cf5b_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第五十条（节选）　农村地区应当统筹规划乡镇卫生院与敬老院、村卫生室与农村幸福院建设。
统筹职责核对
-/
def check_452161a4cf5b_50 : Rule := ⟨"农村地区", .coordination, "统筹", "规划乡镇卫生院与敬老院、村卫生室与农村幸福院建设"⟩
theorem rule_452161a4cf5b_50 (e : Evidence) :
    review check_452161a4cf5b_50 e = .met ↔ fulfilled check_452161a4cf5b_50 e :=
  met_iff check_452161a4cf5b_50 e
example : tests check_452161a4cf5b_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第十三条（节选）　有关学校、科研单位、国有农林牧渔场和群众性农业技术服务组织、专业技术协会、研究会应当参加农业技术推广工作。
参加职责核对
-/
def check_84fb2e1917f4_13 : Rule := ⟨"有关学校、科研单位、国有农林牧渔场和群众性农业技术服务组织、专业技术协会、研究会", .procedure, "参加", "农业技术推广工作"⟩
theorem rule_84fb2e1917f4_13 (e : Evidence) :
    review check_84fb2e1917f4_13 e = .met ↔ fulfilled check_84fb2e1917f4_13 e :=
  met_iff check_84fb2e1917f4_13 e
example : tests check_84fb2e1917f4_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第十六条（节选）　广播、电视、报刊、网络等媒体应当加强反家庭暴力法律、法规的宣传报道，
加强工作力度核对
-/
def check_3bca8d2c5830_16 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "反家庭暴力法律、法规的宣传报道"⟩
theorem rule_3bca8d2c5830_16 (e : Evidence) :
    review check_3bca8d2c5830_16 e = .met ↔ fulfilled check_3bca8d2c5830_16 e :=
  met_iff check_3bca8d2c5830_16 e
example : tests check_3bca8d2c5830_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第十八条（节选）　省人民政府林业主管部门应当会同省人民政府城市园林绿化主管部门制定古树名木大树养护技术标准；
会同职责核对
-/
def check_e79eae5b1b8a_18 : Rule := ⟨"省人民政府林业主管部门", .coordination, "会同", "省人民政府城市园林绿化主管部门制定古树名木大树养护技术标准"⟩
theorem rule_e79eae5b1b8a_18 (e : Evidence) :
    review check_e79eae5b1b8a_18 e = .met ↔ fulfilled check_e79eae5b1b8a_18 e :=
  met_iff check_e79eae5b1b8a_18 e
example : tests check_e79eae5b1b8a_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第三十一条（节选）　已建成的交通干线产生的噪声对两侧噪声敏感建筑物造成污染的，市州、县级人民政府应当组织市政、交通运输、规划、生态环境等有关部门制定交通噪声污染治理方案，
组织职责核对
-/
def check_b581e6e7ef0b_31 : Rule := ⟨"已建成的交通干线产生的噪声对两侧噪声敏感建筑物造成污染的，市州、县级人民政府", .coordination, "组织", "市政、交通运输、规划、生态环境等有关部门制定交通噪声污染治理方案"⟩
theorem rule_b581e6e7ef0b_31 (e : Evidence) :
    review check_b581e6e7ef0b_31 e = .met ↔ fulfilled check_b581e6e7ef0b_31 e :=
  met_iff check_b581e6e7ef0b_31 e
example : tests check_b581e6e7ef0b_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位、基层群众自治组织和新闻媒体应当加强固体废物污染环境防治法律、法规的宣传教育，
加强工作力度核对
-/
def check_8be41f09ca4b_6 : Rule := ⟨"国家机关、社会团体、企业事业单位、基层群众自治组织和新闻媒体", .strengthen, "加强", "固体废物污染环境防治法律、法规的宣传教育"⟩
theorem rule_8be41f09ca4b_6 (e : Evidence) :
    review check_8be41f09ca4b_6 e = .met ↔ fulfilled check_8be41f09ca4b_6 e :=
  met_iff check_8be41f09ca4b_6 e
example : tests check_8be41f09ca4b_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第二十四条（节选）　有关专门委员会审议时，应当邀请其他有关专门委员会和法制工作机构的人员列席会议，
邀请职责核对
-/
def check_3f94a88eb82f_24 : Rule := ⟨"有关专门委员会审议时，", .procedure, "邀请", "其他有关专门委员会和法制工作机构的人员列席会议"⟩
theorem rule_3f94a88eb82f_24 (e : Evidence) :
    review check_3f94a88eb82f_24 e = .met ↔ fulfilled check_3f94a88eb82f_24 e :=
  met_iff check_3f94a88eb82f_24 e
example : tests check_3f94a88eb82f_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第二十条（节选）　省域城镇体系规划、州域城镇体系规划、城市总体规划、镇总体规划的组织编制机关，应当组织有关部门和专家每5年对规划实施情况进行一次评估。
组织职责核对
-/
def check_92bb440979f4_20 : Rule := ⟨"省域城镇体系规划、州域城镇体系规划、城市总体规划、镇总体规划的组织编制机关，", .coordination, "组织", "有关部门和专家每5年对规划实施情况进行一次评估"⟩
theorem rule_92bb440979f4_20 (e : Evidence) :
    review check_92bb440979f4_20 e = .met ↔ fulfilled check_92bb440979f4_20 e :=
  met_iff check_92bb440979f4_20 e
example : tests check_92bb440979f4_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第六条（节选）　各级人民政府和公众媒体，应当加强城市市容和环境卫生法律、法规的宣传，
加强工作力度核对
-/
def check_6e072db017af_6 : Rule := ⟨"各级人民政府和公众媒体，", .strengthen, "加强", "城市市容和环境卫生法律、法规的宣传"⟩
theorem rule_6e072db017af_6 (e : Evidence) :
    review check_6e072db017af_6 e = .met ↔ fulfilled check_6e072db017af_6 e :=
  met_iff check_6e072db017af_6 e
example : tests check_6e072db017af_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第五十八条（节选）　道路、广场、停车场和其他公共场所应当加强清扫保洁管理，
加强工作力度核对
-/
def check_af8aece8f9ad_58 : Rule := ⟨"道路、广场、停车场和其他公共场所", .strengthen, "加强", "清扫保洁管理"⟩
theorem rule_af8aece8f9ad_58 (e : Evidence) :
    review check_af8aece8f9ad_58 e = .met ↔ fulfilled check_af8aece8f9ad_58 e :=
  met_iff check_af8aece8f9ad_58 e
example : tests check_af8aece8f9ad_58 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第六条（节选）　新闻媒体应当加强对学生安全知识和法律、法规的宣传，
加强工作力度核对
-/
def check_df810be7c986_6 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对学生安全知识和法律、法规的宣传"⟩
theorem rule_df810be7c986_6 (e : Evidence) :
    review check_df810be7c986_6 e = .met ↔ fulfilled check_df810be7c986_6 e :=
  met_iff check_df810be7c986_6 e
example : tests check_df810be7c986_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第五条（节选）　工会应当引导职工践行社会主义核心价值观，
引导职责核对
-/
def check_43176c0f8570_5 : Rule := ⟨"工会", .promotion, "引导", "职工践行社会主义核心价值观"⟩
theorem rule_43176c0f8570_5 (e : Evidence) :
    review check_43176c0f8570_5 e = .met ↔ fulfilled check_43176c0f8570_5 e :=
  met_iff check_43176c0f8570_5 e
example : tests check_43176c0f8570_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第十条（节选）　县级以上总工会和相关产业工会应当推动平台企业、平台用工合作企业按照国家规定建立工会组织，
推动职责核对
-/
def check_43176c0f8570_10 : Rule := ⟨"县级以上总工会和相关产业工会", .promotion, "推动", "平台企业、平台用工合作企业按照国家规定建立工会组织"⟩
theorem rule_43176c0f8570_10 (e : Evidence) :
    review check_43176c0f8570_10 e = .met ↔ fulfilled check_43176c0f8570_10 e :=
  met_iff check_43176c0f8570_10 e
example : tests check_43176c0f8570_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第十七条（节选）　县级以上总工会应当加强社会化工会工作者队伍建设，
加强工作力度核对
-/
def check_43176c0f8570_17 : Rule := ⟨"县级以上总工会", .strengthen, "加强", "社会化工会工作者队伍建设"⟩
theorem rule_43176c0f8570_17 (e : Evidence) :
    review check_43176c0f8570_17 e = .met ↔ fulfilled check_43176c0f8570_17 e :=
  met_iff check_43176c0f8570_17 e
example : tests check_43176c0f8570_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第十九条（节选）　企业、事业单位、社会组织在进行改制、兼并、破产、注销及制定重大技术改造方案，研究职工裁员、分流、安置等重大问题以及制定重要的规章制度时，应当听取工会和职工的意见。
听取职责核对
-/
def check_43176c0f8570_19 : Rule := ⟨"企业、事业单位、社会组织在进行改制、兼并、破产、注销及制定重大技术改造方案，研究职工裁员、分流、安置等重大问题以及制定重要的规章制度时，", .procedure, "听取", "工会和职工的意见"⟩
theorem rule_43176c0f8570_19 (e : Evidence) :
    review check_43176c0f8570_19 e = .met ↔ fulfilled check_43176c0f8570_19 e :=
  met_iff check_43176c0f8570_19 e
example : tests check_43176c0f8570_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第十九条（节选）　市政公用事业主管部门在特许经营期届满之前半年内，应当组织专家对项目运行情况进行评估。
组织职责核对
-/
def check_68dfe638cb55_19 : Rule := ⟨"市政公用事业主管部门在特许经营期届满之前半年内，", .coordination, "组织", "专家对项目运行情况进行评估"⟩
theorem rule_68dfe638cb55_19 (e : Evidence) :
    review check_68dfe638cb55_19 e = .met ↔ fulfilled check_68dfe638cb55_19 e :=
  met_iff check_68dfe638cb55_19 e
example : tests check_68dfe638cb55_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第十八条（节选）　体格检查前，县级以上人民政府征兵办公室应当组织对体检对象的身份、户籍、文化程度、专业技能、病史等相关信息进行现场核对。
组织职责核对
-/
def check_26decd41d314_18 : Rule := ⟨"体格检查前，县级以上人民政府征兵办公室", .coordination, "组织", "对体检对象的身份、户籍、文化程度、专业技能、病史等相关信息进行现场核对"⟩
theorem rule_26decd41d314_18 (e : Evidence) :
    review check_26decd41d314_18 e = .met ↔ fulfilled check_26decd41d314_18 e :=
  met_iff check_26decd41d314_18 e
example : tests check_26decd41d314_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会、工商业联合会等群团组织应当协助做好促进慈善事业发展的相关工作。
协助职责核对
-/
def check_d6c709412b76_6 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会、工商业联合会等群团组织", .assistance, "协助", "做好促进慈善事业发展的相关工作"⟩
theorem rule_d6c709412b76_6 (e : Evidence) :
    review check_d6c709412b76_6 e = .met ↔ fulfilled check_d6c709412b76_6 e :=
  met_iff check_d6c709412b76_6 e
example : tests check_d6c709412b76_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第三条（节选）　发展旅游业应当促进创业就业、乡村振兴、改善民生，
促进职责核对
-/
def check_c368abf7ef45_3 : Rule := ⟨"发展旅游业", .promotion, "促进", "创业就业、乡村振兴、改善民生"⟩
theorem rule_c368abf7ef45_3 (e : Evidence) :
    review check_c368abf7ef45_3 e = .met ↔ fulfilled check_c368abf7ef45_3 e :=
  met_iff check_c368abf7ef45_3 e
example : tests check_c368abf7ef45_3 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第六十三条（节选）　在线旅游经营者应当配合相关监督管理工作。
配合职责核对
-/
def check_c368abf7ef45_63 : Rule := ⟨"在线旅游经营者", .assistance, "配合", "相关监督管理工作"⟩
theorem rule_c368abf7ef45_63 (e : Evidence) :
    review check_c368abf7ef45_63 e = .met ↔ fulfilled check_c368abf7ef45_63 e :=
  met_iff check_c368abf7ef45_63 e
example : tests check_c368abf7ef45_63 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第六条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，应当协助各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作，
协助职责核对
-/
def check_89d8fa268aac_6 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，", .assistance, "协助", "各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作"⟩
theorem rule_89d8fa268aac_6 (e : Evidence) :
    review check_89d8fa268aac_6 e = .met ↔ fulfilled check_89d8fa268aac_6 e :=
  met_iff check_89d8fa268aac_6 e
example : tests check_89d8fa268aac_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第四十条（节选）　社会各方面应当支持中小学校共产主义青年团、学生会、少年先锋队组织的社会实践活动，
支持职责核对
-/
def check_89d8fa268aac_40 : Rule := ⟨"社会各方面", .assistance, "支持", "中小学校共产主义青年团、学生会、少年先锋队组织的社会实践活动"⟩
theorem rule_89d8fa268aac_40 (e : Evidence) :
    review check_89d8fa268aac_40 e = .met ↔ fulfilled check_89d8fa268aac_40 e :=
  met_iff check_89d8fa268aac_40 e
example : tests check_89d8fa268aac_40 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第二十七条（节选）　在森林公园内进行科学研究需要采集动植物标本的，应当征求森林公园管理组织的意见，
征求职责核对
-/
def check_3449659e2555_27 : Rule := ⟨"在森林公园内进行科学研究需要采集动植物标本的，", .procedure, "征求", "森林公园管理组织的意见"⟩
theorem rule_3449659e2555_27 (e : Evidence) :
    review check_3449659e2555_27 e = .met ↔ fulfilled check_3449659e2555_27 e :=
  met_iff check_3449659e2555_27 e
example : tests check_3449659e2555_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第二十九条（节选）　残疾人联合会举办的残疾人就业服务机构，应当组织开展免费的职业指导、职业介绍和职业培训，
组织开展职责核对
-/
def check_0cb752a9e8f6_29 : Rule := ⟨"残疾人联合会举办的残疾人就业服务机构，", .combined, "组织开展", "免费的职业指导、职业介绍和职业培训"⟩
theorem rule_0cb752a9e8f6_29 (e : Evidence) :
    review check_0cb752a9e8f6_29 e = .met ↔ fulfilled check_0cb752a9e8f6_29 e :=
  met_iff check_0cb752a9e8f6_29 e
example : tests check_0cb752a9e8f6_29 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第五条（节选）　辖有民族乡的县级以上人民政府（以下简称县级以上人民政府）应当加强对民族乡保护和发展工作的领导，
加强工作力度核对
-/
def check_ed8ac5f24ffd_5 : Rule := ⟨"辖有民族乡的县级以上人民政府（以下简称县级以上人民政府）", .strengthen, "加强", "对民族乡保护和发展工作的领导"⟩
theorem rule_ed8ac5f24ffd_5 (e : Evidence) :
    review check_ed8ac5f24ffd_5 e = .met ↔ fulfilled check_ed8ac5f24ffd_5 e :=
  met_iff check_ed8ac5f24ffd_5 e
example : tests check_ed8ac5f24ffd_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第四十三条（节选）　教育、科技、人力资源社会保障等部门应当推动高等学校、科研机构、职业学校等与民营经济组织对接合作，
推动职责核对
-/
def check_8717252db81a_43 : Rule := ⟨"教育、科技、人力资源社会保障等部门", .promotion, "推动", "高等学校、科研机构、职业学校等与民营经济组织对接合作"⟩
theorem rule_8717252db81a_43 (e : Evidence) :
    review check_8717252db81a_43 e = .met ↔ fulfilled check_8717252db81a_43 e :=
  met_iff check_8717252db81a_43 e
example : tests check_8717252db81a_43 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第十三条（节选）　气象台站应当加强对气象灾害的监测、预报及发生、发展规律的研究，
加强工作力度核对
-/
def check_4b4f544c5e69_13 : Rule := ⟨"气象台站", .strengthen, "加强", "对气象灾害的监测、预报及发生、发展规律的研究"⟩
theorem rule_4b4f544c5e69_13 (e : Evidence) :
    review check_4b4f544c5e69_13 e = .met ↔ fulfilled check_4b4f544c5e69_13 e :=
  met_iff check_4b4f544c5e69_13 e
example : tests check_4b4f544c5e69_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第二十八条（节选）　城镇规划范围内的荒山、荒沟、边坡、裸露岩石和废弃矿山的水土流失治理，应当加强植被建设和景观恢复。
加强工作力度核对
-/
def check_3fbbf88a4ed3_28 : Rule := ⟨"城镇规划范围内的荒山、荒沟、边坡、裸露岩石和废弃矿山的水土流失治理，", .strengthen, "加强", "植被建设和景观恢复"⟩
theorem rule_3fbbf88a4ed3_28 (e : Evidence) :
    review check_3fbbf88a4ed3_28 e = .met ↔ fulfilled check_3fbbf88a4ed3_28 e :=
  met_iff check_3fbbf88a4ed3_28 e
example : tests check_3fbbf88a4ed3_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第十九条（节选）　水上服务区应当加强日常管理，
加强工作力度核对
-/
def check_0b4121f8d584_19 : Rule := ⟨"水上服务区", .strengthen, "加强", "日常管理"⟩
theorem rule_0b4121f8d584_19 (e : Evidence) :
    review check_0b4121f8d584_19 e = .met ↔ fulfilled check_0b4121f8d584_19 e :=
  met_iff check_0b4121f8d584_19 e
example : tests check_0b4121f8d584_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第二十六条（节选）　省人民政府交通运输主管部门应当会同能源、水行政、应急管理等部门和有关单位制定通航调度规程，
会同职责核对
-/
def check_0b4121f8d584_26 : Rule := ⟨"省人民政府交通运输主管部门", .coordination, "会同", "能源、水行政、应急管理等部门和有关单位制定通航调度规程"⟩
theorem rule_0b4121f8d584_26 (e : Evidence) :
    review check_0b4121f8d584_26 e = .met ↔ fulfilled check_0b4121f8d584_26 e :=
  met_iff check_0b4121f8d584_26 e
example : tests check_0b4121f8d584_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门在数字政府、智慧城市等建设中，应当加大地理信息新技术、新产品、新服务的推广应用，
加强工作力度核对
-/
def check_67148e06e594_31 : Rule := ⟨"县级以上人民政府及其有关部门在数字政府、智慧城市等建设中，", .strengthen, "加大", "地理信息新技术、新产品、新服务的推广应用"⟩
theorem rule_67148e06e594_31 (e : Evidence) :
    review check_67148e06e594_31 e = .met ↔ fulfilled check_67148e06e594_31 e :=
  met_iff check_67148e06e594_31 e
example : tests check_67148e06e594_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第二十四条（节选）　有关主管部门应当加强对预收资金的监督管理。
加强工作力度核对
-/
def check_e89378e5bdcf_24 : Rule := ⟨"有关主管部门", .strengthen, "加强", "对预收资金的监督管理"⟩
theorem rule_e89378e5bdcf_24 (e : Evidence) :
    review check_e89378e5bdcf_24 e = .met ↔ fulfilled check_e89378e5bdcf_24 e :=
  met_iff check_e89378e5bdcf_24 e
example : tests check_e89378e5bdcf_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第六条（节选）　各级人民政府及其有关部门、新闻媒体应当组织开展湿地保护宣传教育，
组织开展职责核对
-/
def check_e9596a42e5c3_6 : Rule := ⟨"各级人民政府及其有关部门、新闻媒体", .combined, "组织开展", "湿地保护宣传教育"⟩
theorem rule_e9596a42e5c3_6 (e : Evidence) :
    review check_e9596a42e5c3_6 e = .met ↔ fulfilled check_e9596a42e5c3_6 e :=
  met_iff check_e9596a42e5c3_6 e
example : tests check_e9596a42e5c3_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第五十四条（节选）　乡镇人民政府、街道办事处应当指导村（居）民委员会开展住宅电梯管理工作；
指导职责核对
-/
def check_66b9ba44518c_54 : Rule := ⟨"乡镇人民政府、街道办事处", .assistance, "指导", "村（居）民委员会开展住宅电梯管理工作"⟩
theorem rule_66b9ba44518c_54 (e : Evidence) :
    review check_66b9ba44518c_54 e = .met ↔ fulfilled check_66b9ba44518c_54 e :=
  met_iff check_66b9ba44518c_54 e
example : tests check_66b9ba44518c_54 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第七条（节选）　依法成立的屠宰行业协会、商会应当加强行业自律，
加强工作力度核对
-/
def check_a05095de9da9_7 : Rule := ⟨"依法成立的屠宰行业协会、商会", .strengthen, "加强", "行业自律"⟩
theorem rule_a05095de9da9_7 (e : Evidence) :
    review check_a05095de9da9_7 e = .met ↔ fulfilled check_a05095de9da9_7 e :=
  met_iff check_a05095de9da9_7 e
example : tests check_a05095de9da9_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第三十条（节选）　矛盾纠纷多元化解工作应当加强互联网、大数据、人工智能等技术的开发运用，
加强工作力度核对
-/
def check_5c30ecbae853_30 : Rule := ⟨"矛盾纠纷多元化解工作", .strengthen, "加强", "互联网、大数据、人工智能等技术的开发运用"⟩
theorem rule_5c30ecbae853_30 (e : Evidence) :
    review check_5c30ecbae853_30 e = .met ↔ fulfilled check_5c30ecbae853_30 e :=
  met_iff check_5c30ecbae853_30 e
example : tests check_5c30ecbae853_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第十条（节选）　编制全省管道发展规划应当征求省有关部门、市州人民政府以及相关管道企业的意见。
征求职责核对
-/
def check_6e85c9b5517a_10 : Rule := ⟨"编制全省管道发展规划", .procedure, "征求", "省有关部门、市州人民政府以及相关管道企业的意见"⟩
theorem rule_6e85c9b5517a_10 (e : Evidence) :
    review check_6e85c9b5517a_10 e = .met ↔ fulfilled check_6e85c9b5517a_10 e :=
  met_iff check_6e85c9b5517a_10 e
example : tests check_6e85c9b5517a_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第二十六条（节选）　地方性法规对失信惩戒措施有明确规定的，市、州以上人民政府发展改革部门应当会同有关部门参照全国失信惩戒措施基础清单的制定程序和要求，
会同职责核对
-/
def check_12718b360098_26 : Rule := ⟨"地方性法规对失信惩戒措施有明确规定的，市、州以上人民政府发展改革部门", .coordination, "会同有关部门", "参照全国失信惩戒措施基础清单的制定程序和要求"⟩
theorem rule_12718b360098_26 (e : Evidence) :
    review check_12718b360098_26 e = .met ↔ fulfilled check_12718b360098_26 e :=
  met_iff check_12718b360098_26 e
example : tests check_12718b360098_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第十一条（节选）　县级以上科协应当加强组织建设，
加强工作力度核对
-/
def check_bd5939e331e1_11 : Rule := ⟨"县级以上科协", .strengthen, "加强", "组织建设"⟩
theorem rule_bd5939e331e1_11 (e : Evidence) :
    review check_bd5939e331e1_11 e = .met ↔ fulfilled check_bd5939e331e1_11 e :=
  met_iff check_bd5939e331e1_11 e
example : tests check_bd5939e331e1_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第十七条（节选）　工会、共青团、妇联应当组织职工、青少年、妇女参加多种形式的科普活动。
组织职责核对
-/
def check_6256590e2fc5_17 : Rule := ⟨"工会、共青团、妇联", .coordination, "组织", "职工、青少年、妇女参加多种形式的科普活动"⟩
theorem rule_6256590e2fc5_17 (e : Evidence) :
    review check_6256590e2fc5_17 e = .met ↔ fulfilled check_6256590e2fc5_17 e :=
  met_iff check_6256590e2fc5_17 e
example : tests check_6256590e2fc5_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第二十二条（节选）　在两湖水资源环境保护范围内，应当加强植树造林，
加强工作力度核对
-/
def check_cc8208665eda_22 : Rule := ⟨"在两湖水资源环境保护范围内，", .strengthen, "加强", "植树造林"⟩
theorem rule_cc8208665eda_22 (e : Evidence) :
    review check_cc8208665eda_22 e = .met ↔ fulfilled check_cc8208665eda_22 e :=
  met_iff check_cc8208665eda_22 e
example : tests check_cc8208665eda_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第二十七条（节选）　在两湖申请取水的，应当征求两湖管理机构意见，
征求职责核对
-/
def check_cc8208665eda_27 : Rule := ⟨"在两湖申请取水的，", .procedure, "征求", "两湖管理机构意见"⟩
theorem rule_cc8208665eda_27 (e : Evidence) :
    review check_cc8208665eda_27 e = .met ↔ fulfilled check_cc8208665eda_27 e :=
  met_iff check_cc8208665eda_27 e
example : tests check_cc8208665eda_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第三十三条（节选）　县级以上人民政府在中国人民抗日战争胜利纪念日、烈士纪念日、南京大屠杀死难者国家公祭日和其他重要纪念日，应当组织开展纪念活动，
组织开展职责核对
-/
def check_de3c6091d0b1_33 : Rule := ⟨"县级以上人民政府在中国人民抗日战争胜利纪念日、烈士纪念日、南京大屠杀死难者国家公祭日和其他重要纪念日，", .combined, "组织开展", "纪念活动"⟩
theorem rule_de3c6091d0b1_33 (e : Evidence) :
    review check_de3c6091d0b1_33 e = .met ↔ fulfilled check_de3c6091d0b1_33 e :=
  met_iff check_de3c6091d0b1_33 e
example : tests check_de3c6091d0b1_33 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第十六条（节选）　县级以上人民政府教育行政部门应当鼓励普通中小学校、普通高等学校根据实际需要开展职业启蒙、职业认知、职业体验、职业规划指导、劳动教育；
鼓励职责核对
-/
def check_9955a6bf07c3_16 : Rule := ⟨"县级以上人民政府教育行政部门", .promotion, "鼓励", "普通中小学校、普通高等学校根据实际需要开展职业启蒙、职业认知、职业体验、职业规划指导、劳动教育"⟩
theorem rule_9955a6bf07c3_16 (e : Evidence) :
    review check_9955a6bf07c3_16 e = .met ↔ fulfilled check_9955a6bf07c3_16 e :=
  met_iff check_9955a6bf07c3_16 e
example : tests check_9955a6bf07c3_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第五十二条（节选）　灾情稳定后，灾害发生地县级以上人民政府应急部门应当会同自然资源、生态环境、住房城乡建设、交通运输、水利（务）、农业农村、气象、林业、地震、保险等部门、单位和专家对灾害造成的损失进行评估，
会同职责核对
-/
def check_46c6e8b741f1_52 : Rule := ⟨"灾情稳定后，灾害发生地县级以上人民政府应急部门", .coordination, "会同", "自然资源、生态环境、住房城乡建设、交通运输、水利（务）、农业农村、气象、林业、地震、保险等部门、单位和专家对灾害造成的损失进行评估"⟩
theorem rule_46c6e8b741f1_52 (e : Evidence) :
    review check_46c6e8b741f1_52 e = .met ↔ fulfilled check_46c6e8b741f1_52 e :=
  met_iff check_46c6e8b741f1_52 e
example : tests check_46c6e8b741f1_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第十八条（节选）　新建、扩建、改建工业园区应当统筹规划建设工业废水集中处理和回用设施，
统筹职责核对
-/
def check_ee156d4894e9_18 : Rule := ⟨"新建、扩建、改建工业园区", .coordination, "统筹", "规划建设工业废水集中处理和回用设施"⟩
theorem rule_ee156d4894e9_18 (e : Evidence) :
    review check_ee156d4894e9_18 e = .met ↔ fulfilled check_ee156d4894e9_18 e :=
  met_iff check_ee156d4894e9_18 e
example : tests check_ee156d4894e9_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第十条（节选）　街道办事处、有关国家机关派驻街道工作机构召开涉及人民群众切身利益、关系社区建设管理等重要会议时，应当邀请街道人大工委负责人参加，
邀请职责核对
-/
def check_50b3d0a9dc2a_10 : Rule := ⟨"街道办事处、有关国家机关派驻街道工作机构召开涉及人民群众切身利益、关系社区建设管理等重要会议时，", .procedure, "邀请", "街道人大工委负责人参加"⟩
theorem rule_50b3d0a9dc2a_10 (e : Evidence) :
    review check_50b3d0a9dc2a_10 e = .met ↔ fulfilled check_50b3d0a9dc2a_10 e :=
  met_iff check_50b3d0a9dc2a_10 e
example : tests check_50b3d0a9dc2a_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第十六条（节选）　街道人大工委应当加强自身建设，
加强工作力度核对
-/
def check_50b3d0a9dc2a_16 : Rule := ⟨"街道人大工委", .strengthen, "加强", "自身建设"⟩
theorem rule_50b3d0a9dc2a_16 (e : Evidence) :
    review check_50b3d0a9dc2a_16 e = .met ↔ fulfilled check_50b3d0a9dc2a_16 e :=
  met_iff check_50b3d0a9dc2a_16 e
example : tests check_50b3d0a9dc2a_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第十一条（节选）　赤水河流域县级以上人民政府及其有关部门和乡镇人民政府、街道办事处应当加强赤水河流域保护的宣传教育，
加强工作力度核对
-/
def check_346715be7abf_11 : Rule := ⟨"赤水河流域县级以上人民政府及其有关部门和乡镇人民政府、街道办事处", .strengthen, "加强", "赤水河流域保护的宣传教育"⟩
theorem rule_346715be7abf_11 (e : Evidence) :
    review check_346715be7abf_11 e = .met ↔ fulfilled check_346715be7abf_11 e :=
  met_iff check_346715be7abf_11 e
example : tests check_346715be7abf_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第四十一条（节选）　赤水河流域县级以上人民政府应当推进农村煤改气、煤改电和新能源利用。
推进职责核对
-/
def check_346715be7abf_41 : Rule := ⟨"赤水河流域县级以上人民政府", .promotion, "推进", "农村煤改气、煤改电和新能源利用"⟩
theorem rule_346715be7abf_41 (e : Evidence) :
    review check_346715be7abf_41 e = .met ↔ fulfilled check_346715be7abf_41 e :=
  met_iff check_346715be7abf_41 e
example : tests check_346715be7abf_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第十四条（节选）　在符合国土空间规划的前提下，赤水河流域市、县人民政府应当统筹解决酱香型白酒生产企业用地需求，
统筹职责核对
-/
def check_8d2333d41077_14 : Rule := ⟨"在符合国土空间规划的前提下，赤水河流域市、县人民政府", .coordination, "统筹", "解决酱香型白酒生产企业用地需求"⟩
theorem rule_8d2333d41077_14 (e : Evidence) :
    review check_8d2333d41077_14 e = .met ↔ fulfilled check_8d2333d41077_14 e :=
  met_iff check_8d2333d41077_14 e
example : tests check_8d2333d41077_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第十六条（节选）　个体营运车辆所有人及其驾驶人，应当参加当地交通安全群众组织开展的交通安全学习和教育活动。
参加职责核对
-/
def check_38af5d638033_16 : Rule := ⟨"个体营运车辆所有人及其驾驶人，", .procedure, "参加", "当地交通安全群众组织开展的交通安全学习和教育活动"⟩
theorem rule_38af5d638033_16 (e : Evidence) :
    review check_38af5d638033_16 e = .met ↔ fulfilled check_38af5d638033_16 e :=
  met_iff check_38af5d638033_16 e
example : tests check_38af5d638033_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第十七条（节选）　长征国家文化公园应当统筹规划建设，
统筹职责核对
-/
def check_19b0f537fac5_17 : Rule := ⟨"长征国家文化公园", .coordination, "统筹", "规划建设"⟩
theorem rule_19b0f537fac5_17 (e : Evidence) :
    review check_19b0f537fac5_17 e = .met ↔ fulfilled check_19b0f537fac5_17 e :=
  met_iff check_19b0f537fac5_17 e
example : tests check_19b0f537fac5_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第二十七条（节选）　在防汛期，江河、湖泊、水库（水电站）的管理单位必须加强对水工程的巡查，
加强工作力度核对
-/
def check_a817a50ad380_27 : Rule := ⟨"在防汛期，江河、湖泊、水库（水电站）的管理单位", .strengthen, "加强", "对水工程的巡查"⟩
theorem rule_a817a50ad380_27 (e : Evidence) :
    review check_a817a50ad380_27 e = .met ↔ fulfilled check_a817a50ad380_27 e :=
  met_iff check_a817a50ad380_27 e
example : tests check_a817a50ad380_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第三十条（节选）　审计部门应当征求本级人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构对制定年度预算执行审计项目计划的意见，
征求职责核对
-/
def check_143ab9313683_30 : Rule := ⟨"审计部门", .procedure, "征求", "本级人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构对制定年度预算执行审计项目计划的意见"⟩
theorem rule_143ab9313683_30 (e : Evidence) :
    review check_143ab9313683_30 e = .met ↔ fulfilled check_143ab9313683_30 e :=
  met_iff check_143ab9313683_30 e
example : tests check_143ab9313683_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第十七条（节选）　省人民政府应当组织协调各级人民政府及其部门支持高新技术产业开发区和高新技术产业基地的建设发展工作。
组织协调职责核对
-/
def check_bb0aaecca007_17 : Rule := ⟨"省人民政府", .combined, "组织协调", "各级人民政府及其部门支持高新技术产业开发区和高新技术产业基地的建设发展工作"⟩
theorem rule_bb0aaecca007_17 (e : Evidence) :
    review check_bb0aaecca007_17 e = .met ↔ fulfilled check_bb0aaecca007_17 e :=
  met_iff check_bb0aaecca007_17 e
example : tests check_bb0aaecca007_17 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
