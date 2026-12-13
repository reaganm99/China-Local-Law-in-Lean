import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第十八条（节选）　位于过渡区内头池至五池周边一千米范围内的耕地应当按照总体规划，逐步退耕还林、还草、还湿地，
明列依据与办理记录核对
-/
def check_c8471662bcb3_18 : Rule :=
  ⟨"位于过渡区内头池至五池周边一千米范围内的耕地", .duty, .plan, "按照总体规划", "逐步退耕还林、还草、还湿地"⟩
theorem rule_c8471662bcb3_18 (e : Evidence) :
    review check_c8471662bcb3_18 e = .matched ↔ confirmed check_c8471662bcb3_18 e :=
  matched_iff check_c8471662bcb3_18 e
example : tests check_c8471662bcb3_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第二条（节选）　省人民代表大会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_812790524f39_2 : Rule :=
  ⟨"省人民代表大会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_812790524f39_2 (e : Evidence) :
    review check_812790524f39_2 e = .matched ↔ confirmed check_812790524f39_2 e :=
  matched_iff check_812790524f39_2 e
example : tests check_812790524f39_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第三十一条（节选）　辅警退休按照社会养老保险政策规定执行。
明列依据与办理记录核对
-/
def check_1c05df9149d2_31 : Rule :=
  ⟨"辅警退休", .record, .rule, "按照社会养老保险政策规定", "执行"⟩
theorem rule_1c05df9149d2_31 (e : Evidence) :
    review check_1c05df9149d2_31 e = .matched ↔ confirmed check_1c05df9149d2_31 e :=
  matched_iff check_1c05df9149d2_31 e
example : tests check_1c05df9149d2_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第五条（节选）　县级以上各级人民代表大会专门委员会（以下称专门委员会）、人民代表大会常务委员会工作机构（以下称常务委员会工作机构）根据职责分工，对有关规范性文件开展审查工作。
明列依据与办理记录核对
-/
def check_f488c3c61add_5 : Rule :=
  ⟨"县级以上各级人民代表大会专门委员会（以下称专门委员会）、人民代表大会常务委员会工作机构（以下称常务委员会工作机构）", .record, .division, "根据职责分工", "对有关规范性文件开展审查工作"⟩
theorem rule_f488c3c61add_5 (e : Evidence) :
    review check_f488c3c61add_5 e = .matched ↔ confirmed check_f488c3c61add_5 e :=
  matched_iff check_f488c3c61add_5 e
example : tests check_f488c3c61add_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第三十九条（节选）　收缴的罚没款，按国家和省有关规定处理。
明列依据与办理记录核对
-/
def check_3cb78e362f64_39 : Rule :=
  ⟨"收缴的罚没款，", .record, .rule, "按国家和省有关规定", "处理"⟩
theorem rule_3cb78e362f64_39 (e : Evidence) :
    review check_3cb78e362f64_39 e = .matched ↔ confirmed check_3cb78e362f64_39 e :=
  matched_iff check_3cb78e362f64_39 e
example : tests check_3cb78e362f64_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文节选
第二十五条（节选）　根据民族自治地方的需要，采取多种形式调派适当数量的教师、医生、科学技术和经营管理人员参加民族自治地方的工作，
实际情况和需要核对
-/
def check_4304734b002e_25 : Rule :=
  ⟨"", .record, .need, "根据民族自治地方的需要", "采取多种形式调派适当数量的教师、医生、科学技术和经营管理人员参加民族自治地方的工作"⟩
theorem rule_4304734b002e_25 (e : Evidence) :
    review check_4304734b002e_25 e = .matched ↔ confirmed check_4304734b002e_25 e :=
  matched_iff check_4304734b002e_25 e
example : tests check_4304734b002e_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第三十一条（节选）　对取得职业技能等级证书并且在本省连续从事居家和社区养老护理岗位工作满三年的从业人员，设区的市的人民政府（行政公署）、县级人民政府按照有关规定给予一次性从业补贴。
明列依据与办理记录核对
-/
def check_fce799a30c2e_31 : Rule :=
  ⟨"对取得职业技能等级证书并且在本省连续从事居家和社区养老护理岗位工作满三年的从业人员，设区的市的人民政府（行政公署）、县级人民政府", .record, .rule, "按照有关规定", "给予一次性从业补贴"⟩
theorem rule_fce799a30c2e_31 (e : Evidence) :
    review check_fce799a30c2e_31 e = .matched ↔ confirmed check_fce799a30c2e_31 e :=
  matched_iff check_fce799a30c2e_31 e
example : tests check_fce799a30c2e_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第二十一条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_73d48fc7b4ed_21 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_73d48fc7b4ed_21 (e : Evidence) :
    review check_73d48fc7b4ed_21 e = .matched ↔ confirmed check_73d48fc7b4ed_21 e :=
  matched_iff check_73d48fc7b4ed_21 e
example : tests check_73d48fc7b4ed_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第四十条（节选）　对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织、志愿服务工作者以及其他组织和个人，依照法律、法规和国家、省有关规定予以表彰、奖励。
明列依据与办理记录核对
-/
def check_73d48fc7b4ed_40 : Rule :=
  ⟨"对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织、志愿服务工作者以及其他组织和个人，", .record, .rule, "依照法律、法规和国家、省有关规定", "予以表彰、奖励"⟩
theorem rule_73d48fc7b4ed_40 (e : Evidence) :
    review check_73d48fc7b4ed_40 e = .matched ↔ confirmed check_73d48fc7b4ed_40 e :=
  matched_iff check_73d48fc7b4ed_40 e
example : tests check_73d48fc7b4ed_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照职责分工，做好促进数字经济发展工作。
明列依据与办理记录核对
-/
def check_40d861e5aaf1_5 : Rule :=
  ⟨"县级以上人民政府其他有关部门", .record, .division, "按照职责分工", "做好促进数字经济发展工作"⟩
theorem rule_40d861e5aaf1_5 (e : Evidence) :
    review check_40d861e5aaf1_5 e = .matched ↔ confirmed check_40d861e5aaf1_5 e :=
  matched_iff check_40d861e5aaf1_5 e
example : tests check_40d861e5aaf1_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第五十三条（节选）　司法行政机关和教育行政部门应当按照《中华人民共和国义务教育法》的规定，支持和帮助未成年犯管教所、劳动教养机关成立未完成义务教育的未成年服刑人员和劳动教养人员的专门义务教育学校或者学习班，
明列依据与办理记录核对
-/
def check_8e306630cda0_53 : Rule :=
  ⟨"司法行政机关和教育行政部门", .duty, .rule, "按照《中华人民共和国义务教育法》的规定", "支持和帮助未成年犯管教所、劳动教养机关成立未完成义务教育的未成年服刑人员和劳动教养人员的专门义务教育学校或者学习班"⟩
theorem rule_8e306630cda0_53 (e : Evidence) :
    review check_8e306630cda0_53 e = .matched ↔ confirmed check_8e306630cda0_53 e :=
  matched_iff check_8e306630cda0_53 e
example : tests check_8e306630cda0_53 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第十八条（节选）　县级以上人民政府机关事务主管部门按照职责分工，推进公物仓建设，
明列依据与办理记录核对
-/
def check_cfbe950072cf_18 : Rule :=
  ⟨"县级以上人民政府机关事务主管部门", .record, .division, "按照职责分工", "推进公物仓建设"⟩
theorem rule_cfbe950072cf_18 (e : Evidence) :
    review check_cfbe950072cf_18 e = .matched ↔ confirmed check_cfbe950072cf_18 e :=
  matched_iff check_cfbe950072cf_18 e
example : tests check_cfbe950072cf_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第六条（节选）　档案行业组织依照法律、法规、规章及其章程的规定，加强行业自律，
明列依据与办理记录核对
-/
def check_ed81c7c294a7_6 : Rule :=
  ⟨"档案行业组织", .record, .rule, "依照法律、法规、规章及其章程的规定", "加强行业自律"⟩
theorem rule_ed81c7c294a7_6 (e : Evidence) :
    review check_ed81c7c294a7_6 e = .matched ↔ confirmed check_ed81c7c294a7_6 e :=
  matched_iff check_ed81c7c294a7_6 e
example : tests check_ed81c7c294a7_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第八条（节选）　民办学校中的中国共产党基层组织，按照中国共产党章程的规定开展党的活动，
明列依据与办理记录核对
-/
def check_22f965fc617c_8 : Rule :=
  ⟨"民办学校中的中国共产党基层组织，", .record, .rule, "按照中国共产党章程的规定", "开展党的活动"⟩
theorem rule_22f965fc617c_8 (e : Evidence) :
    review check_22f965fc617c_8 e = .matched ↔ confirmed check_22f965fc617c_8 e :=
  matched_iff check_22f965fc617c_8 e
example : tests check_22f965fc617c_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第六十三条（节选）　被执行人为国家机关、事业单位和国有企业的，按照有关规定对相关单位配合执行情况由有关单位进行联合督办。
明列依据与办理记录核对
-/
def check_ed5cd00fb3b2_63 : Rule :=
  ⟨"被执行人为国家机关、事业单位和国有企业的，", .record, .rule, "按照有关规定", "对相关单位配合执行情况由有关单位进行联合督办"⟩
theorem rule_ed5cd00fb3b2_63 (e : Evidence) :
    review check_ed5cd00fb3b2_63 e = .matched ↔ confirmed check_ed5cd00fb3b2_63 e :=
  matched_iff check_ed5cd00fb3b2_63 e
example : tests check_ed5cd00fb3b2_63 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第九条（节选）　涉及森林资源的，依照森林法律、法规的有关规定办理。
明列依据与办理记录核对
-/
def check_8db6c6f9919e_9 : Rule :=
  ⟨"涉及森林资源的，", .record, .rule, "依照森林法律、法规的有关规定", "办理"⟩
theorem rule_8db6c6f9919e_9 (e : Evidence) :
    review check_8db6c6f9919e_9 e = .matched ↔ confirmed check_8db6c6f9919e_9 e :=
  matched_iff check_8db6c6f9919e_9 e
example : tests check_8db6c6f9919e_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第七条（节选）　凡在汉语言文字工作中做出显著成绩的，按国家和省有关规定予以表彰奖励。
明列依据与办理记录核对
-/
def check_eb04d6a5d824_7 : Rule :=
  ⟨"凡在汉语言文字工作中做出显著成绩的，", .record, .rule, "按国家和省有关规定", "予以表彰奖励"⟩
theorem rule_eb04d6a5d824_7 (e : Evidence) :
    review check_eb04d6a5d824_7 e = .matched ↔ confirmed check_eb04d6a5d824_7 e :=
  matched_iff check_eb04d6a5d824_7 e
example : tests check_eb04d6a5d824_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第十三条（节选）　移动通信基站由电信设施建设单位根据电信设施建设专项规划，会同项目建设单位同步建设。
明列依据与办理记录核对
-/
def check_dd381af9db56_13 : Rule :=
  ⟨"移动通信基站由电信设施建设单位", .record, .plan, "根据电信设施建设专项规划", "会同项目建设单位同步建设"⟩
theorem rule_dd381af9db56_13 (e : Evidence) :
    review check_dd381af9db56_13 e = .matched ↔ confirmed check_dd381af9db56_13 e :=
  matched_iff check_dd381af9db56_13 e
example : tests check_dd381af9db56_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第四十四条（节选）　矿井、中段、采区闭坑或者采矿终止需要关闭矿山的，应当按照闭坑或者关闭矿山的有关规定，办理审批手续，
明列依据与办理记录核对
-/
def check_0ec45ceee83f_44 : Rule :=
  ⟨"矿井、中段、采区闭坑或者采矿终止需要关闭矿山的，", .duty, .rule, "按照闭坑或者关闭矿山的有关规定", "办理审批手续"⟩
theorem rule_0ec45ceee83f_44 (e : Evidence) :
    review check_0ec45ceee83f_44 e = .matched ↔ confirmed check_0ec45ceee83f_44 e :=
  matched_iff check_0ec45ceee83f_44 e
example : tests check_0ec45ceee83f_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第五条（节选）　县级以上人民政府发展和改革、自然资源、农业农村、粮食和物资储备等主管部门按照各自职责，协同配合，
明列依据与办理记录核对
-/
def check_7a7488f3677f_5 : Rule :=
  ⟨"县级以上人民政府发展和改革、自然资源、农业农村、粮食和物资储备等主管部门", .record, .division, "按照各自职责", "协同配合"⟩
theorem rule_7a7488f3677f_5 (e : Evidence) :
    review check_7a7488f3677f_5 e = .matched ↔ confirmed check_7a7488f3677f_5 e :=
  matched_iff check_7a7488f3677f_5 e
example : tests check_7a7488f3677f_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第二十一条（节选）　合作区内企业的外汇筹措、使用和汇出，应当按照国家外汇管理部门的有关规定执行。
明列依据与办理记录核对
-/
def check_dbb87c3a9025_21 : Rule :=
  ⟨"合作区内企业的外汇筹措、使用和汇出，", .duty, .rule, "按照国家外汇管理部门的有关规定", "执行"⟩
theorem rule_dbb87c3a9025_21 (e : Evidence) :
    review check_dbb87c3a9025_21 e = .matched ↔ confirmed check_dbb87c3a9025_21 e :=
  matched_iff check_dbb87c3a9025_21 e
example : tests check_dbb87c3a9025_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第二十二条（节选）　省内邮件寄递时限的调整，按照国务院邮政管理部门有关规定执行，
明列依据与办理记录核对
-/
def check_1189bf0ba1b8_22 : Rule :=
  ⟨"省内邮件寄递时限的调整，", .record, .rule, "按照国务院邮政管理部门有关规定", "执行"⟩
theorem rule_1189bf0ba1b8_22 (e : Evidence) :
    review check_1189bf0ba1b8_22 e = .matched ↔ confirmed check_1189bf0ba1b8_22 e :=
  matched_iff check_1189bf0ba1b8_22 e
example : tests check_1189bf0ba1b8_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第四条（节选）　食品生产经营者应当按照法律、法规、规章和食品安全标准从事生产经营活动，
明列依据与办理记录核对
-/
def check_0060519ef94d_4 : Rule :=
  ⟨"食品生产经营者", .duty, .standard, "按照法律、法规、规章和食品安全标准", "从事生产经营活动"⟩
theorem rule_0060519ef94d_4 (e : Evidence) :
    review check_0060519ef94d_4 e = .matched ↔ confirmed check_0060519ef94d_4 e :=
  matched_iff check_0060519ef94d_4 e
example : tests check_0060519ef94d_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
