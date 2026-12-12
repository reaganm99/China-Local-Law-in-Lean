import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第十一条（节选）　经县级以上人民政府中医药主管部门组织培训考核后，可以开展中医适宜技术服务。
条件许可行为
-/
def check_ff926fcc50f5_11 : Rule := ⟨.may, some "经县级以上人民政府中医药主管部门组织培训考核后", none, "开展中医适宜技术服务"⟩
theorem rule_ff926fcc50f5_11 (x : Request) :
    basis check_ff926fcc50f5_11 x = .allowed ↔ established check_ff926fcc50f5_11 x :=
  basis_iff check_ff926fcc50f5_11 x
example : tests check_ff926fcc50f5_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第十三条（节选）　不同选区选出的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_a5e50f10c443_13 : Rule := ⟨.may, none, some "不同选区选出的代表", "酝酿、联合提出候选人"⟩
theorem rule_a5e50f10c443_13 (x : Request) :
    basis check_a5e50f10c443_13 x = .allowed ↔ established check_a5e50f10c443_13 x :=
  basis_iff check_a5e50f10c443_13 x
example : tests check_a5e50f10c443_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第五十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_d5e72f3df432_50 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_d5e72f3df432_50 (x : Request) :
    basis check_d5e72f3df432_50 x = .allowed ↔ established check_d5e72f3df432_50 x :=
  basis_iff check_d5e72f3df432_50 x
example : tests check_d5e72f3df432_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第三十二条（节选）　专门委员会举行会议时，可以根据需要邀请有关部门负责人或者相关人员列席会议。
条件许可行为
-/
def check_0637f9d1bc83_32 : Rule := ⟨.may, some "专门委员会举行会议时", none, "根据需要邀请有关部门负责人或者相关人员列席会议"⟩
theorem rule_0637f9d1bc83_32 (x : Request) :
    basis check_0637f9d1bc83_32 x = .allowed ↔ established check_0637f9d1bc83_32 x :=
  basis_iff check_0637f9d1bc83_32 x
example : tests check_0637f9d1bc83_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第九条（节选）　代表可以使用印有省人大代表重要意见和建议直通的专用信封将重要的建议、批评和意见（简称直通建议）直接寄送省人大常委会主任会议成员。
主体许可行为
-/
def check_9ec88050963a_9 : Rule := ⟨.may, none, some "代表", "使用印有省人大代表重要意见和建议直通的专用信封将重要的建议、批评和意见（简称直通建议）直接寄送省人大常委会主任会议成员"⟩
theorem rule_9ec88050963a_9 (x : Request) :
    basis check_9ec88050963a_9 x = .allowed ↔ established check_9ec88050963a_9 x :=
  basis_iff check_9ec88050963a_9 x
example : tests check_9ec88050963a_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第二十条（节选）　省人大常委会可以组织代表对承办单位办理和落实代表建议、批评和意见的工作进行视察、检查。
主体许可行为
-/
def check_9ec88050963a_20 : Rule := ⟨.may, none, some "省人大常委会", "组织代表对承办单位办理和落实代表建议、批评和意见的工作进行视察、检查"⟩
theorem rule_9ec88050963a_20 (x : Request) :
    basis check_9ec88050963a_20 x = .allowed ↔ established check_9ec88050963a_20 x :=
  basis_iff check_9ec88050963a_20 x
example : tests check_9ec88050963a_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第十七条（节选）　省人民代表大会有权撤销常务委员会制定或者批准的不适当的地方性法规。
主体权利行使
-/
def check_56ec4f7d4708_17 : Rule := ⟨.right, none, some "省人民代表大会", "撤销常务委员会制定或者批准的不适当的地方性法规"⟩
theorem rule_56ec4f7d4708_17 (x : Request) :
    basis check_56ec4f7d4708_17 x = .entitled ↔ established check_56ec4f7d4708_17 x :=
  basis_iff check_56ec4f7d4708_17 x
example : tests check_56ec4f7d4708_17 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第二十二条（节选）　常务委员会有权撤销省人民政府制定的不适当的规章。
主体权利行使
-/
def check_56ec4f7d4708_22 : Rule := ⟨.right, none, some "常务委员会", "撤销省人民政府制定的不适当的规章"⟩
theorem rule_56ec4f7d4708_22 (x : Request) :
    basis check_56ec4f7d4708_22 x = .entitled ↔ established check_56ec4f7d4708_22 x :=
  basis_iff check_56ec4f7d4708_22 x
example : tests check_56ec4f7d4708_22 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第四十八条（节选）　省人民政府、省人民代表大会专门委员会可以向常务委员会提出法规案。
主体许可行为
-/
def check_56ec4f7d4708_48 : Rule := ⟨.may, none, some "省人民政府、省人民代表大会专门委员会", "向常务委员会提出法规案"⟩
theorem rule_56ec4f7d4708_48 (x : Request) :
    basis check_56ec4f7d4708_48 x = .allowed ↔ established check_56ec4f7d4708_48 x :=
  basis_iff check_56ec4f7d4708_48 x
example : tests check_56ec4f7d4708_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第五十四条（节选）　常务委员会会议审议法规案时，列席人员可以对法规案提出意见和建议。
条件许可行为
-/
def check_56ec4f7d4708_54 : Rule := ⟨.may, some "常务委员会会议审议法规案时", some "列席人员", "对法规案提出意见和建议"⟩
theorem rule_56ec4f7d4708_54 (x : Request) :
    basis check_56ec4f7d4708_54 x = .allowed ↔ established check_56ec4f7d4708_54 x :=
  basis_iff check_56ec4f7d4708_54 x
example : tests check_56ec4f7d4708_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第七十条（节选）　有关专门委员会在审议法规案时，可以邀请其他专门委员会组成人员和常务委员会法制工作机构的有关人员列席会议。
条件许可行为
-/
def check_56ec4f7d4708_70 : Rule := ⟨.may, some "有关专门委员会在审议法规案时", none, "邀请其他专门委员会组成人员和常务委员会法制工作机构的有关人员列席会议"⟩
theorem rule_56ec4f7d4708_70 (x : Request) :
    basis check_56ec4f7d4708_70 x = .allowed ↔ established check_56ec4f7d4708_70 x :=
  basis_iff check_56ec4f7d4708_70 x
example : tests check_56ec4f7d4708_70 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第九十一条（节选）　公民、法人及其他组织要求对地方性法规进行解释的，可以向常务委员会法制工作机构提出建议。
条件许可行为
-/
def check_56ec4f7d4708_91 : Rule := ⟨.may, some "公民、法人及其他组织要求对地方性法规进行解释的", none, "向常务委员会法制工作机构提出建议"⟩
theorem rule_56ec4f7d4708_91 (x : Request) :
    basis check_56ec4f7d4708_91 x = .allowed ↔ established check_56ec4f7d4708_91 x :=
  basis_iff check_56ec4f7d4708_91 x
example : tests check_56ec4f7d4708_91 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第一百条（节选）　省人民代表大会专门委员会、常务委员会工作机构在审查、研究中认为省人民政府制定的规章及规范性文件与宪法、法律、行政法规和本省的地方性法规相抵触的，可以向制定机关提出书面审查意见、研究意见；
条件许可行为
-/
def check_56ec4f7d4708_100 : Rule := ⟨.may, some "省人民代表大会专门委员会、常务委员会工作机构在审查、研究中认为省人民政府制定的规章及规范性文件与宪法、法律、行政法规和本省的地方性法规相抵触的", none, "向制定机关提出书面审查意见、研究意见"⟩
theorem rule_56ec4f7d4708_100 (x : Request) :
    basis check_56ec4f7d4708_100 x = .allowed ↔ established check_56ec4f7d4708_100 x :=
  basis_iff check_56ec4f7d4708_100 x
example : tests check_56ec4f7d4708_100 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第一百零四条（节选）　省人民代表大会有关专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_56ec4f7d4708_104 : Rule := ⟨.may, none, some "省人民代表大会有关专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_56ec4f7d4708_104 (x : Request) :
    basis check_56ec4f7d4708_104 x = .allowed ↔ established check_56ec4f7d4708_104 x :=
  basis_iff check_56ec4f7d4708_104 x
example : tests check_56ec4f7d4708_104 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第八条（节选）　地区人大工委召开会议时，可以邀请本地区的县级人民代表大会常务委员会主任、副主任以及本地区的部分各级人民代表大会代表列席。
条件许可行为
-/
def check_4327833460a0_8 : Rule := ⟨.may, some "地区人大工委召开会议时", none, "邀请本地区的县级人民代表大会常务委员会主任、副主任以及本地区的部分各级人民代表大会代表列席"⟩
theorem rule_4327833460a0_8 (x : Request) :
    basis check_4327833460a0_8 x = .allowed ↔ established check_4327833460a0_8 x :=
  basis_iff check_4327833460a0_8 x
example : tests check_4327833460a0_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第九条（节选）　财政经济委员会进行初步审查时，可以邀请省人民代表大会代表参加。
条件许可行为
-/
def check_812790524f39_9 : Rule := ⟨.may, some "财政经济委员会进行初步审查时", none, "邀请省人民代表大会代表参加"⟩
theorem rule_812790524f39_9 (x : Request) :
    basis check_812790524f39_9 x = .allowed ↔ established check_812790524f39_9 x :=
  basis_iff check_812790524f39_9 x
example : tests check_812790524f39_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第三十六条（节选）　专门委员会审议议案时，可以邀请提案人列席会议、发表意见、接受询问。
条件许可行为
-/
def check_812790524f39_36 : Rule := ⟨.may, some "专门委员会审议议案时", none, "邀请提案人列席会议、发表意见、接受询问"⟩
theorem rule_812790524f39_36 (x : Request) :
    basis check_812790524f39_36 x = .allowed ↔ established check_812790524f39_36 x :=
  basis_iff check_812790524f39_36 x
example : tests check_812790524f39_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第五十五条（节选）　各代表团审议议案和有关报告时，代表可以提出询问。
条件许可行为
-/
def check_812790524f39_55 : Rule := ⟨.may, some "各代表团审议议案和有关报告时", some "代表", "提出询问"⟩
theorem rule_812790524f39_55 (x : Request) :
    basis check_812790524f39_55 x = .allowed ↔ established check_812790524f39_55 x :=
  basis_iff check_812790524f39_55 x
example : tests check_812790524f39_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第二十三条（节选）　企业、事业单位可以对职工代表的学习资料、交通、通信等费用给予适当的补贴。
主体许可行为
-/
def check_6093593b1cdf_23 : Rule := ⟨.may, none, some "企业、事业单位", "对职工代表的学习资料、交通、通信等费用给予适当的补贴"⟩
theorem rule_6093593b1cdf_23 (x : Request) :
    basis check_6093593b1cdf_23 x = .allowed ↔ established check_6093593b1cdf_23 x :=
  basis_iff check_6093593b1cdf_23 x
example : tests check_6093593b1cdf_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第四十二条（节选）　业主、业主委员会、物业管理委员会有权对物业服务人违法收取物业费的行为向市场监督管理部门举报、投诉。
主体权利行使
-/
def check_e2ed5c52b1e0_42 : Rule := ⟨.right, none, some "业主、业主委员会、物业管理委员会", "对物业服务人违法收取物业费的行为向市场监督管理部门举报、投诉"⟩
theorem rule_e2ed5c52b1e0_42 (x : Request) :
    basis check_e2ed5c52b1e0_42 x = .entitled ↔ established check_e2ed5c52b1e0_42 x :=
  basis_iff check_e2ed5c52b1e0_42 x
example : tests check_e2ed5c52b1e0_42 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第四十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_bb38994544c2_43 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_bb38994544c2_43 (x : Request) :
    basis check_bb38994544c2_43 x = .allowed ↔ established check_bb38994544c2_43 x :=
  basis_iff check_bb38994544c2_43 x
example : tests check_bb38994544c2_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_cb96892ab8e8_26 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_cb96892ab8e8_26 (x : Request) :
    basis check_cb96892ab8e8_26 x = .allowed ↔ established check_cb96892ab8e8_26 x :=
  basis_iff check_cb96892ab8e8_26 x
example : tests check_cb96892ab8e8_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第三十四条（节选）　自然人、法人和非法人组织可以依法开展数据交易活动。
主体许可行为
-/
def check_c60da1b0126d_34 : Rule := ⟨.may, none, some "自然人、法人和非法人组织", "依法开展数据交易活动"⟩
theorem rule_c60da1b0126d_34 (x : Request) :
    basis check_c60da1b0126d_34 x = .allowed ↔ established check_c60da1b0126d_34 x :=
  basis_iff check_c60da1b0126d_34 x
example : tests check_c60da1b0126d_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第四十三条（节选）　自然人、法人和非法人组织有权向公安机关投诉举报辅警涉嫌违纪违法行为。
主体权利行使
-/
def check_1c05df9149d2_43 : Rule := ⟨.right, none, some "自然人、法人和非法人组织", "向公安机关投诉举报辅警涉嫌违纪违法行为"⟩
theorem rule_1c05df9149d2_43 (x : Request) :
    basis check_1c05df9149d2_43 x = .entitled ↔ established check_1c05df9149d2_43 x :=
  basis_iff check_1c05df9149d2_43 x
example : tests check_1c05df9149d2_43 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第十六条（节选）　符合农产品气候品质评价申报条件的，县级人民政府可以向省气象主管机构所属的评价机构（以下简称评价机构）申报农产品气候品质评价。
条件许可行为
-/
def check_d1fd2b37119a_16 : Rule := ⟨.may, some "符合农产品气候品质评价申报条件的", some "县级人民政府", "向省气象主管机构所属的评价机构（以下简称评价机构）申报农产品气候品质评价"⟩
theorem rule_d1fd2b37119a_16 (x : Request) :
    basis check_d1fd2b37119a_16 x = .allowed ↔ established check_d1fd2b37119a_16 x :=
  basis_iff check_d1fd2b37119a_16 x
example : tests check_d1fd2b37119a_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第十九条（节选）　理事会可以根据农村集体经济组织自身经营发展需要聘请职业经理。
主体许可行为
-/
def check_dfdb2f762c2a_19 : Rule := ⟨.may, none, some "理事会", "根据农村集体经济组织自身经营发展需要聘请职业经理"⟩
theorem rule_dfdb2f762c2a_19 (x : Request) :
    basis check_dfdb2f762c2a_19 x = .allowed ↔ established check_dfdb2f762c2a_19 x :=
  basis_iff check_dfdb2f762c2a_19 x
example : tests check_dfdb2f762c2a_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第二十八条（节选）　集体资产账面价值与实际价值背离较大的，可以进行价值重估。
条件许可行为
-/
def check_dfdb2f762c2a_28 : Rule := ⟨.may, some "集体资产账面价值与实际价值背离较大的", none, "进行价值重估"⟩
theorem rule_dfdb2f762c2a_28 (x : Request) :
    basis check_dfdb2f762c2a_28 x = .allowed ↔ established check_dfdb2f762c2a_28 x :=
  basis_iff check_dfdb2f762c2a_28 x
example : tests check_dfdb2f762c2a_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第四条（节选）　人力资源和社会保障行政部门可以委托劳动保障监察机构实施劳动保障监察。
主体许可行为
-/
def check_87247e0a3ac6_4 : Rule := ⟨.may, none, some "人力资源和社会保障行政部门", "委托劳动保障监察机构实施劳动保障监察"⟩
theorem rule_87247e0a3ac6_4 (x : Request) :
    basis check_87247e0a3ac6_4 x = .allowed ↔ established check_87247e0a3ac6_4 x :=
  basis_iff check_87247e0a3ac6_4 x
example : tests check_87247e0a3ac6_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第十条（节选）　上级人力资源和社会保障行政部门可以调集本行政区域内的劳动保障监察力量开展集中监察。
主体许可行为
-/
def check_87247e0a3ac6_10 : Rule := ⟨.may, none, some "上级人力资源和社会保障行政部门", "调集本行政区域内的劳动保障监察力量开展集中监察"⟩
theorem rule_87247e0a3ac6_10 (x : Request) :
    basis check_87247e0a3ac6_10 x = .allowed ↔ established check_87247e0a3ac6_10 x :=
  basis_iff check_87247e0a3ac6_10 x
example : tests check_87247e0a3ac6_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第十二条（节选）　劳动者求职择业时，有权要求用人单位和职业中介机构如实提供与其择业有关的情况。
条件权利行使
-/
def check_84da2867285b_12 : Rule := ⟨.right, some "劳动者求职择业时", none, "要求用人单位和职业中介机构如实提供与其择业有关的情况"⟩
theorem rule_84da2867285b_12 (x : Request) :
    basis check_84da2867285b_12 x = .entitled ↔ established check_84da2867285b_12 x :=
  basis_iff check_84da2867285b_12 x
example : tests check_84da2867285b_12 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第四十条（节选）　当事人对行政处罚决定不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_84da2867285b_40 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》申请行政复议或者提起行政诉讼"⟩
theorem rule_84da2867285b_40 (x : Request) :
    basis check_84da2867285b_40 x = .allowed ↔ established check_84da2867285b_40 x :=
  basis_iff check_84da2867285b_40 x
example : tests check_84da2867285b_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第四十九条（节选）　县级以上人民政府医疗保障行政部门可以聘请符合条件的信息技术服务机构、会计师事务所、商业保险机构等第三方机构和专业人员协助开展检查。
主体许可行为
-/
def check_afcbd31cdcbd_49 : Rule := ⟨.may, none, some "县级以上人民政府医疗保障行政部门", "聘请符合条件的信息技术服务机构、会计师事务所、商业保险机构等第三方机构和专业人员协助开展检查"⟩
theorem rule_afcbd31cdcbd_49 (x : Request) :
    basis check_afcbd31cdcbd_49 x = .allowed ↔ established check_afcbd31cdcbd_49 x :=
  basis_iff check_afcbd31cdcbd_49 x
example : tests check_afcbd31cdcbd_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第五条（节选）　任何组织和个人有权向工商行政管理部门或者其他有关部门举报不正当竞争行为。
主体权利行使
-/
def check_edfff2d48ad5_5 : Rule := ⟨.right, none, some "任何组织和个人", "向工商行政管理部门或者其他有关部门举报不正当竞争行为"⟩
theorem rule_edfff2d48ad5_5 (x : Request) :
    basis check_edfff2d48ad5_5 x = .entitled ↔ established check_edfff2d48ad5_5 x :=
  basis_iff check_edfff2d48ad5_5 x
example : tests check_edfff2d48ad5_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第二十七条（节选）　被侵害的经营者的合法权益受到不正当竞争行为损害的，可以向人民法院提起诉讼。
条件许可行为
-/
def check_edfff2d48ad5_27 : Rule := ⟨.may, some "被侵害的经营者的合法权益受到不正当竞争行为损害的", none, "向人民法院提起诉讼"⟩
theorem rule_edfff2d48ad5_27 (x : Request) :
    basis check_edfff2d48ad5_27 x = .allowed ↔ established check_edfff2d48ad5_27 x :=
  basis_iff check_edfff2d48ad5_27 x
example : tests check_edfff2d48ad5_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第三十八条（节选）　当事人逾期不申请行政复议也不提起行政诉讼又不履行行政处罚决定的，工商行政管理部门或者其他有关部门可以依法申请人民法院强制执行。
条件许可行为
-/
def check_edfff2d48ad5_38 : Rule := ⟨.may, some "当事人逾期不申请行政复议也不提起行政诉讼又不履行行政处罚决定的", some "工商行政管理部门或者其他有关部门", "依法申请人民法院强制执行"⟩
theorem rule_edfff2d48ad5_38 (x : Request) :
    basis check_edfff2d48ad5_38 x = .allowed ↔ established check_edfff2d48ad5_38 x :=
  basis_iff check_edfff2d48ad5_38 x
example : tests check_edfff2d48ad5_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第二十六条（节选）　当事人遭受家庭暴力或者面临家庭暴力现实危险的，可以依法向人民法院申请人身安全保护令。
条件许可行为
-/
def check_b1f945b5241f_26 : Rule := ⟨.may, some "当事人遭受家庭暴力或者面临家庭暴力现实危险的", none, "依法向人民法院申请人身安全保护令"⟩
theorem rule_b1f945b5241f_26 (x : Request) :
    basis check_b1f945b5241f_26 x = .allowed ↔ established check_b1f945b5241f_26 x :=
  basis_iff check_b1f945b5241f_26 x
example : tests check_b1f945b5241f_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第三十一条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起诉讼；
条件许可行为
-/
def check_be3312706a53_31 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起诉讼"⟩
theorem rule_be3312706a53_31 (x : Request) :
    basis check_be3312706a53_31 x = .allowed ↔ established check_be3312706a53_31 x :=
  basis_iff check_be3312706a53_31 x
example : tests check_be3312706a53_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第二十三条（节选）　移送时，可以提出研究处理的意见和建议。
条件许可行为
-/
def check_f488c3c61add_23 : Rule := ⟨.may, some "移送时", none, "提出研究处理的意见和建议"⟩
theorem rule_f488c3c61add_23 (x : Request) :
    basis check_f488c3c61add_23 x = .allowed ↔ established check_f488c3c61add_23 x :=
  basis_iff check_f488c3c61add_23 x
example : tests check_f488c3c61add_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第十七条（节选）　存在较大意见分歧的，可以经两次人大常委会会议审议后交付表决。
条件许可行为
-/
def check_bfd7338bf585_17 : Rule := ⟨.may, some "存在较大意见分歧的", none, "经两次人大常委会会议审议后交付表决"⟩
theorem rule_bfd7338bf585_17 (x : Request) :
    basis check_bfd7338bf585_17 x = .allowed ↔ established check_bfd7338bf585_17 x :=
  basis_iff check_bfd7338bf585_17 x
example : tests check_bfd7338bf585_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第二十一条（节选）　对需要较长时间研究处理的，可以分阶段报告。
条件许可行为
-/
def check_bfd7338bf585_21 : Rule := ⟨.may, some "对需要较长时间研究处理的", none, "分阶段报告"⟩
theorem rule_bfd7338bf585_21 (x : Request) :
    basis check_bfd7338bf585_21 x = .allowed ↔ established check_bfd7338bf585_21 x :=
  basis_iff check_bfd7338bf585_21 x
example : tests check_bfd7338bf585_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第十八条（节选）　工商行政管理部门在对格式条款进行监督时，可以要求有关行政主管部门或者行业组织给予协助和处理。
条件许可行为
-/
def check_89e90b813dbc_18 : Rule := ⟨.may, some "工商行政管理部门在对格式条款进行监督时", none, "要求有关行政主管部门或者行业组织给予协助和处理"⟩
theorem rule_89e90b813dbc_18 (x : Request) :
    basis check_89e90b813dbc_18 x = .allowed ↔ established check_89e90b813dbc_18 x :=
  basis_iff check_89e90b813dbc_18 x
example : tests check_89e90b813dbc_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第六条（节选）　自贸区片区管理局可以从境外、国外选聘高级管理人员。
主体许可行为
-/
def check_f25e31399f35_6 : Rule := ⟨.may, none, some "自贸区片区管理局", "从境外、国外选聘高级管理人员"⟩
theorem rule_f25e31399f35_6 (x : Request) :
    basis check_f25e31399f35_6 x = .allowed ↔ established check_f25e31399f35_6 x :=
  basis_iff check_f25e31399f35_6 x
example : tests check_f25e31399f35_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第二十一条（节选）　企业可以通过发行企业债券、中期票据、保险信托计划等多种融资方式筹集建设资金。
主体许可行为
-/
def check_f25e31399f35_21 : Rule := ⟨.may, none, some "企业", "通过发行企业债券、中期票据、保险信托计划等多种融资方式筹集建设资金"⟩
theorem rule_f25e31399f35_21 (x : Request) :
    basis check_f25e31399f35_21 x = .allowed ↔ established check_f25e31399f35_21 x :=
  basis_iff check_f25e31399f35_21 x
example : tests check_f25e31399f35_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第四十条（节选）　新区范围内的区人民政府可以下放或者委托街道办事处和镇人民政府行使有关县级政务服务管理权限。
主体许可行为
-/
def check_f25e31399f35_40 : Rule := ⟨.may, none, some "新区范围内的区人民政府", "下放或者委托街道办事处和镇人民政府行使有关县级政务服务管理权限"⟩
theorem rule_f25e31399f35_40 (x : Request) :
    basis check_f25e31399f35_40 x = .allowed ↔ established check_f25e31399f35_40 x :=
  basis_iff check_f25e31399f35_40 x
example : tests check_f25e31399f35_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第四十九条（节选）　新区企业、高等院校、科研机构可以利用自有土地申请建设为本单位人才提供的住房。
主体许可行为
-/
def check_f25e31399f35_49 : Rule := ⟨.may, none, some "新区企业、高等院校、科研机构", "利用自有土地申请建设为本单位人才提供的住房"⟩
theorem rule_f25e31399f35_49 (x : Request) :
    basis check_f25e31399f35_49 x = .allowed ↔ established check_f25e31399f35_49 x :=
  basis_iff check_f25e31399f35_49 x
example : tests check_f25e31399f35_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第五十四条（节选）　自然人、法人和非法人组织对新区管委会所属职能部门行政行为不服的，可以向新区管委会提出行政复议申请。
条件许可行为
-/
def check_f25e31399f35_54 : Rule := ⟨.may, some "自然人、法人和非法人组织对新区管委会所属职能部门行政行为不服的", none, "向新区管委会提出行政复议申请"⟩
theorem rule_f25e31399f35_54 (x : Request) :
    basis check_f25e31399f35_54 x = .allowed ↔ established check_f25e31399f35_54 x :=
  basis_iff check_f25e31399f35_54 x
example : tests check_f25e31399f35_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第十一条（节选）　生态环境主管部门和其他负有固体废物污染防治监督管理职责的部门可以依法利用无人机、卫星遥感、视频监控等非现场监管手段开展监督管理。
主体许可行为
-/
def check_9e85cf7fb87a_11 : Rule := ⟨.may, none, some "生态环境主管部门和其他负有固体废物污染防治监督管理职责的部门", "依法利用无人机、卫星遥感、视频监控等非现场监管手段开展监督管理"⟩
theorem rule_9e85cf7fb87a_11 (x : Request) :
    basis check_9e85cf7fb87a_11 x = .allowed ↔ established check_9e85cf7fb87a_11 x :=
  basis_iff check_9e85cf7fb87a_11 x
example : tests check_9e85cf7fb87a_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第四十八条（节选）　只有一个意向用地者的，可以以协议方式确定土地使用者。
条件许可行为
-/
def check_c35184502caf_48 : Rule := ⟨.may, some "只有一个意向用地者的", none, "以协议方式确定土地使用者"⟩
theorem rule_c35184502caf_48 (x : Request) :
    basis check_c35184502caf_48 x = .allowed ↔ established check_c35184502caf_48 x :=
  basis_iff check_c35184502caf_48 x
example : tests check_c35184502caf_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第十五条（节选）　代表有权依照法律规定的程序向本级人民代表大会提出属于本级人民代表大会职权范围内的议案。
主体权利行使
-/
def check_84ad85b43a94_15 : Rule := ⟨.right, none, some "代表", "依照法律规定的程序向本级人民代表大会提出属于本级人民代表大会职权范围内的议案"⟩
theorem rule_84ad85b43a94_15 (x : Request) :
    basis check_84ad85b43a94_15 x = .entitled ↔ established check_84ad85b43a94_15 x :=
  basis_iff check_84ad85b43a94_15 x
example : tests check_84ad85b43a94_15 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第十六条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_84ad85b43a94_16 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_84ad85b43a94_16 (x : Request) :
    basis check_84ad85b43a94_16 x = .allowed ↔ established check_84ad85b43a94_16 x :=
  basis_iff check_84ad85b43a94_16 x
example : tests check_84ad85b43a94_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第十八条（节选）　代表在审议议案和报告时，可以向本级有关国家机关提出询问。
条件许可行为
-/
def check_84ad85b43a94_18 : Rule := ⟨.may, some "代表在审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_84ad85b43a94_18 (x : Request) :
    basis check_84ad85b43a94_18 x = .allowed ↔ established check_84ad85b43a94_18 x :=
  basis_iff check_84ad85b43a94_18 x
example : tests check_84ad85b43a94_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第十九条（节选）　县级以上的地方各级人民代表大会代表有权依照法律规定的程序提出对本级人民政府及其所属各部门、监察委员会、人民法院、人民检察院的质询案。
主体权利行使
-/
def check_84ad85b43a94_19 : Rule := ⟨.right, none, some "县级以上的地方各级人民代表大会代表", "依照法律规定的程序提出对本级人民政府及其所属各部门、监察委员会、人民法院、人民检察院的质询案"⟩
theorem rule_84ad85b43a94_19 (x : Request) :
    basis check_84ad85b43a94_19 x = .entitled ↔ established check_84ad85b43a94_19 x :=
  basis_iff check_84ad85b43a94_19 x
example : tests check_84ad85b43a94_19 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第二十条（节选）　乡、民族乡、镇的人民代表大会代表有权依照法律规定的程序提出对本级人民代表大会主席、副主席和人民政府领导人员的罢免案。
主体权利行使
-/
def check_84ad85b43a94_20 : Rule := ⟨.right, none, some "乡、民族乡、镇的人民代表大会代表", "依照法律规定的程序提出对本级人民代表大会主席、副主席和人民政府领导人员的罢免案"⟩
theorem rule_84ad85b43a94_20 (x : Request) :
    basis check_84ad85b43a94_20 x = .entitled ↔ established check_84ad85b43a94_20 x :=
  basis_iff check_84ad85b43a94_20 x
example : tests check_84ad85b43a94_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第二十一条（节选）　县级以上的地方各级人民代表大会代表有权依法提议组织关于特定问题的调查委员会。
主体权利行使
-/
def check_84ad85b43a94_21 : Rule := ⟨.right, none, some "县级以上的地方各级人民代表大会代表", "依法提议组织关于特定问题的调查委员会"⟩
theorem rule_84ad85b43a94_21 (x : Request) :
    basis check_84ad85b43a94_21 x = .entitled ↔ established check_84ad85b43a94_21 x :=
  basis_iff check_84ad85b43a94_21 x
example : tests check_84ad85b43a94_21 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第二十三条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_84ad85b43a94_23 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_84ad85b43a94_23 (x : Request) :
    basis check_84ad85b43a94_23 x = .entitled ↔ established check_84ad85b43a94_23 x :=
  basis_iff check_84ad85b43a94_23 x
example : tests check_84ad85b43a94_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第二十五条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_84ad85b43a94_25 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_84ad85b43a94_25 (x : Request) :
    basis check_84ad85b43a94_25 x = .allowed ↔ established check_84ad85b43a94_25 x :=
  basis_iff check_84ad85b43a94_25 x
example : tests check_84ad85b43a94_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第三十一条（节选）　代表有权依照法律规定的程序提议临时召集本级人民代表大会会议。
主体权利行使
-/
def check_84ad85b43a94_31 : Rule := ⟨.right, none, some "代表", "依照法律规定的程序提议临时召集本级人民代表大会会议"⟩
theorem rule_84ad85b43a94_31 (x : Request) :
    basis check_84ad85b43a94_31 x = .entitled ↔ established check_84ad85b43a94_31 x :=
  basis_iff check_84ad85b43a94_31 x
example : tests check_84ad85b43a94_31 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第三十三条（节选）　县、自治县、不设区的市、市辖区的人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_84ad85b43a94_33 : Rule := ⟨.may, none, some "县、自治县、不设区的市、市辖区的人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_84ad85b43a94_33 (x : Request) :
    basis check_84ad85b43a94_33 x = .allowed ↔ established check_84ad85b43a94_33 x :=
  basis_iff check_84ad85b43a94_33 x
example : tests check_84ad85b43a94_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第三十五条（节选）　代表在本级人民代表大会闭会期间，有权向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_84ad85b43a94_35 : Rule := ⟨.right, some "代表在本级人民代表大会闭会期间", none, "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_84ad85b43a94_35 (x : Request) :
    basis check_84ad85b43a94_35 x = .entitled ↔ established check_84ad85b43a94_35 x :=
  basis_iff check_84ad85b43a94_35 x
example : tests check_84ad85b43a94_35 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第五十九条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_84ad85b43a94_59 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_84ad85b43a94_59 (x : Request) :
    basis check_84ad85b43a94_59 x = .entitled ↔ established check_84ad85b43a94_59 x :=
  basis_iff check_84ad85b43a94_59 x
example : tests check_84ad85b43a94_59 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第十条（节选）　市容环境卫生责任人可以将责任区内的具体工作委托有关专业单位或者他人有偿承担。
主体许可行为
-/
def check_0de4efdd2590_10 : Rule := ⟨.may, none, some "市容环境卫生责任人", "将责任区内的具体工作委托有关专业单位或者他人有偿承担"⟩
theorem rule_0de4efdd2590_10 (x : Request) :
    basis check_0de4efdd2590_10 x = .allowed ↔ established check_0de4efdd2590_10 x :=
  basis_iff check_0de4efdd2590_10 x
example : tests check_0de4efdd2590_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第三十一条（节选）　自行运送有困难的，可以委托环境卫生专业单位有偿代运。
条件许可行为
-/
def check_0de4efdd2590_31 : Rule := ⟨.may, some "自行运送有困难的", none, "委托环境卫生专业单位有偿代运"⟩
theorem rule_0de4efdd2590_31 (x : Request) :
    basis check_0de4efdd2590_31 x = .allowed ↔ established check_0de4efdd2590_31 x :=
  basis_iff check_0de4efdd2590_31 x
example : tests check_0de4efdd2590_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第二十七条（节选）　燃气用户或者管道燃气经营企业对燃气计量装置的准确度有异议的，可以向所在地质量技术监督部门申请仲裁检定；
条件许可行为
-/
def check_0a5e361c8c30_27 : Rule := ⟨.may, some "燃气用户或者管道燃气经营企业对燃气计量装置的准确度有异议的", none, "向所在地质量技术监督部门申请仲裁检定"⟩
theorem rule_0a5e361c8c30_27 (x : Request) :
    basis check_0a5e361c8c30_27 x = .allowed ↔ established check_0a5e361c8c30_27 x :=
  basis_iff check_0a5e361c8c30_27 x
example : tests check_0a5e361c8c30_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第三十五条（节选）　任何单位和个人有权劝阻和举报违反燃气安全管理的行为。
主体权利行使
-/
def check_0a5e361c8c30_35 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻和举报违反燃气安全管理的行为"⟩
theorem rule_0a5e361c8c30_35 (x : Request) :
    basis check_0a5e361c8c30_35 x = .entitled ↔ established check_0a5e361c8c30_35 x :=
  basis_iff check_0a5e361c8c30_35 x
example : tests check_0a5e361c8c30_35 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第四十一条（节选）　设区的市级人民政府和县级人民政府可以采取经济补偿等措施淘汰高排放机动车。
主体许可行为
-/
def check_97badc8bd6e7_41 : Rule := ⟨.may, none, some "设区的市级人民政府和县级人民政府", "采取经济补偿等措施淘汰高排放机动车"⟩
theorem rule_97badc8bd6e7_41 (x : Request) :
    basis check_97badc8bd6e7_41 x = .allowed ↔ established check_97badc8bd6e7_41 x :=
  basis_iff check_97badc8bd6e7_41 x
example : tests check_97badc8bd6e7_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第十三条（节选）　期间用人单位可以发给生活补贴或者工资。
主体许可行为
-/
def check_5fdd8cd342ff_13 : Rule := ⟨.may, none, some "期间用人单位", "发给生活补贴或者工资"⟩
theorem rule_5fdd8cd342ff_13 (x : Request) :
    basis check_5fdd8cd342ff_13 x = .allowed ↔ established check_5fdd8cd342ff_13 x :=
  basis_iff check_5fdd8cd342ff_13 x
example : tests check_5fdd8cd342ff_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第十二条（节选）　人民政府、监察委员会、人民法院和人民检察院可以向本级人民代表大会常务委员会要求报告专项工作。
主体许可行为
-/
def check_4c1bc09cc0a7_12 : Rule := ⟨.may, none, some "人民政府、监察委员会、人民法院和人民检察院", "向本级人民代表大会常务委员会要求报告专项工作"⟩
theorem rule_4c1bc09cc0a7_12 (x : Request) :
    basis check_4c1bc09cc0a7_12 x = .allowed ↔ established check_4c1bc09cc0a7_12 x :=
  basis_iff check_4c1bc09cc0a7_12 x
example : tests check_4c1bc09cc0a7_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第二十六条（节选）　常务委员会在作出是否批准人民政府决算草案的决议时，可以附相关要求和办理期限。
条件许可行为
-/
def check_4c1bc09cc0a7_26 : Rule := ⟨.may, some "常务委员会在作出是否批准人民政府决算草案的决议时", none, "附相关要求和办理期限"⟩
theorem rule_4c1bc09cc0a7_26 (x : Request) :
    basis check_4c1bc09cc0a7_26 x = .allowed ↔ established check_4c1bc09cc0a7_26 x :=
  basis_iff check_4c1bc09cc0a7_26 x
example : tests check_4c1bc09cc0a7_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第三十一条（节选）　常务委员会在作出是否批准人民政府预算调整方案的决议时，可以附相关要求和办理期限。
条件许可行为
-/
def check_4c1bc09cc0a7_31 : Rule := ⟨.may, some "常务委员会在作出是否批准人民政府预算调整方案的决议时", none, "附相关要求和办理期限"⟩
theorem rule_4c1bc09cc0a7_31 (x : Request) :
    basis check_4c1bc09cc0a7_31 x = .allowed ↔ established check_4c1bc09cc0a7_31 x :=
  basis_iff check_4c1bc09cc0a7_31 x
example : tests check_4c1bc09cc0a7_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第四十三条（节选）　执法检查前，有关专门委员会或者常务委员会有关工作部门可以对重点问题开展专题调查研究。
条件许可行为
-/
def check_4c1bc09cc0a7_43 : Rule := ⟨.may, some "执法检查前", some "有关专门委员会或者常务委员会有关工作部门", "对重点问题开展专题调查研究"⟩
theorem rule_4c1bc09cc0a7_43 (x : Request) :
    basis check_4c1bc09cc0a7_43 x = .allowed ↔ established check_4c1bc09cc0a7_43 x :=
  basis_iff check_4c1bc09cc0a7_43 x
example : tests check_4c1bc09cc0a7_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第四十四条（节选）　本级人民代表大会常务委员会组成人员可以提出参加执法检查组的申请。
主体许可行为
-/
def check_4c1bc09cc0a7_44 : Rule := ⟨.may, none, some "本级人民代表大会常务委员会组成人员", "提出参加执法检查组的申请"⟩
theorem rule_4c1bc09cc0a7_44 (x : Request) :
    basis check_4c1bc09cc0a7_44 x = .allowed ↔ established check_4c1bc09cc0a7_44 x :=
  basis_iff check_4c1bc09cc0a7_44 x
example : tests check_4c1bc09cc0a7_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第六十五条（节选）　常务委员会在本级人民代表大会闭会期间，可以决定撤销本级人民政府个别副省长、副市长、副县长、副区长的职务；
条件许可行为
-/
def check_4c1bc09cc0a7_65 : Rule := ⟨.may, some "常务委员会在本级人民代表大会闭会期间", none, "决定撤销本级人民政府个别副省长、副市长、副县长、副区长的职务"⟩
theorem rule_4c1bc09cc0a7_65 (x : Request) :
    basis check_4c1bc09cc0a7_65 x = .allowed ↔ established check_4c1bc09cc0a7_65 x :=
  basis_iff check_4c1bc09cc0a7_65 x
example : tests check_4c1bc09cc0a7_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第十九条（节选）　无统计资料的，可以参照所在乡（镇）当年同种作物的单位面积平均产值乘以实际种植面积减去其实际收入计算；
条件许可行为
-/
def check_9c206fe880b5_19 : Rule := ⟨.may, some "无统计资料的", none, "参照所在乡（镇）当年同种作物的单位面积平均产值乘以实际种植面积减去其实际收入计算"⟩
theorem rule_9c206fe880b5_19 (x : Request) :
    basis check_9c206fe880b5_19 x = .allowed ↔ established check_9c206fe880b5_19 x :=
  basis_iff check_9c206fe880b5_19 x
example : tests check_9c206fe880b5_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第二十三条（节选）　种子交易市场或者种子交易会的主办方给予赔偿后，有权向种子经营者追偿。
条件权利行使
-/
def check_9c206fe880b5_23 : Rule := ⟨.right, some "种子交易市场或者种子交易会的主办方给予赔偿后", none, "向种子经营者追偿"⟩
theorem rule_9c206fe880b5_23 (x : Request) :
    basis check_9c206fe880b5_23 x = .entitled ↔ established check_9c206fe880b5_23 x :=
  basis_iff check_9c206fe880b5_23 x
example : tests check_9c206fe880b5_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第三十六条（节选）　设区的市的人民政府（行政公署）、县级人民政府可以依据当地经济社会发展水平和财政承受能力提高高龄津贴标准。
主体许可行为
-/
def check_fce799a30c2e_36 : Rule := ⟨.may, none, some "设区的市的人民政府（行政公署）、县级人民政府", "依据当地经济社会发展水平和财政承受能力提高高龄津贴标准"⟩
theorem rule_fce799a30c2e_36 (x : Request) :
    basis check_fce799a30c2e_36 x = .allowed ↔ established check_fce799a30c2e_36 x :=
  basis_iff check_fce799a30c2e_36 x
example : tests check_fce799a30c2e_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第八条（节选）　被派遣劳动者有权在劳务派遣单位或者用工单位依法参加或者组织工会。
主体权利行使
-/
def check_d15cef4cd80c_8 : Rule := ⟨.right, none, some "被派遣劳动者", "在劳务派遣单位或者用工单位依法参加或者组织工会"⟩
theorem rule_d15cef4cd80c_8 (x : Request) :
    basis check_d15cef4cd80c_8 x = .entitled ↔ established check_d15cef4cd80c_8 x :=
  basis_iff check_d15cef4cd80c_8 x
example : tests check_d15cef4cd80c_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第十条（节选）　不足十人的，可以设女职工委员。
条件许可行为
-/
def check_d15cef4cd80c_10 : Rule := ⟨.may, some "不足十人的", none, "设女职工委员"⟩
theorem rule_d15cef4cd80c_10 (x : Request) :
    basis check_d15cef4cd80c_10 x = .allowed ↔ established check_d15cef4cd80c_10 x :=
  basis_iff check_d15cef4cd80c_10 x
example : tests check_d15cef4cd80c_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第十九条（节选）　劳动争议调解组织的办事机构可以设在企业工会。
主体许可行为
-/
def check_d15cef4cd80c_19 : Rule := ⟨.may, none, some "劳动争议调解组织的办事机构", "设在企业工会"⟩
theorem rule_d15cef4cd80c_19 (x : Request) :
    basis check_d15cef4cd80c_19 x = .allowed ↔ established check_d15cef4cd80c_19 x :=
  basis_iff check_d15cef4cd80c_19 x
example : tests check_d15cef4cd80c_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第八条（节选）　发包人与承包人可以使用国家和省有关部门制定的合同示范文本。
主体许可行为
-/
def check_ad3088d52116_8 : Rule := ⟨.may, none, some "发包人与承包人", "使用国家和省有关部门制定的合同示范文本"⟩
theorem rule_ad3088d52116_8 (x : Request) :
    basis check_ad3088d52116_8 x = .allowed ↔ established check_ad3088d52116_8 x :=
  basis_iff check_ad3088d52116_8 x
example : tests check_ad3088d52116_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第二十二条（节选）　志愿服务组织可以依法成立志愿服务联合会、志愿者协会等行业组织。
主体许可行为
-/
def check_73d48fc7b4ed_22 : Rule := ⟨.may, none, some "志愿服务组织", "依法成立志愿服务联合会、志愿者协会等行业组织"⟩
theorem rule_73d48fc7b4ed_22 (x : Request) :
    basis check_73d48fc7b4ed_22 x = .allowed ↔ established check_73d48fc7b4ed_22 x :=
  basis_iff check_73d48fc7b4ed_22 x
example : tests check_73d48fc7b4ed_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第五十一条（节选）　任何组织和个人发现志愿者、志愿服务组织在志愿服务活动中有违法行为的，可以向有关部门或者志愿服务行业组织投诉、举报。
条件许可行为
-/
def check_73d48fc7b4ed_51 : Rule := ⟨.may, some "任何组织和个人发现志愿者、志愿服务组织在志愿服务活动中有违法行为的", none, "向有关部门或者志愿服务行业组织投诉、举报"⟩
theorem rule_73d48fc7b4ed_51 (x : Request) :
    basis check_73d48fc7b4ed_51 x = .allowed ↔ established check_73d48fc7b4ed_51 x :=
  basis_iff check_73d48fc7b4ed_51 x
example : tests check_73d48fc7b4ed_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_67b1e7f64844_26 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_67b1e7f64844_26 (x : Request) :
    basis check_67b1e7f64844_26 x = .allowed ↔ established check_67b1e7f64844_26 x :=
  basis_iff check_67b1e7f64844_26 x
example : tests check_67b1e7f64844_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第十四条（节选）　执收单位未提供有效的政府非税收入征收依据的，缴款义务人有权拒绝缴纳。
条件权利行使
-/
def check_c6a58f4084db_14 : Rule := ⟨.right, some "执收单位未提供有效的政府非税收入征收依据的", some "缴款义务人", "拒绝缴纳"⟩
theorem rule_c6a58f4084db_14 (x : Request) :
    basis check_c6a58f4084db_14 x = .entitled ↔ established check_c6a58f4084db_14 x :=
  basis_iff check_c6a58f4084db_14 x
example : tests check_c6a58f4084db_14 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第五十六条（节选）　需要追究有关责任人责任的，档案主管部门可以依法向其所在单位或者任免机关、单位提出处理建议。
条件许可行为
-/
def check_ed81c7c294a7_56 : Rule := ⟨.may, some "需要追究有关责任人责任的", some "档案主管部门", "依法向其所在单位或者任免机关、单位提出处理建议"⟩
theorem rule_ed81c7c294a7_56 (x : Request) :
    basis check_ed81c7c294a7_56 x = .allowed ↔ established check_ed81c7c294a7_56 x :=
  basis_iff check_ed81c7c294a7_56 x
example : tests check_ed81c7c294a7_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第十七条（节选）　县级以上人民政府可以根据当地实际调整森林防火期。
主体许可行为
-/
def check_ca5fde6b4452_17 : Rule := ⟨.may, none, some "县级以上人民政府", "根据当地实际调整森林防火期"⟩
theorem rule_ca5fde6b4452_17 (x : Request) :
    basis check_ca5fde6b4452_17 x = .allowed ↔ established check_ca5fde6b4452_17 x :=
  basis_iff check_ca5fde6b4452_17 x
example : tests check_ca5fde6b4452_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第十七条（节选）　其他残疾儿童进行康复训练的，可以根据其家庭情况给予适当补助。
条件许可行为
-/
def check_0c10d98d54c1_17 : Rule := ⟨.may, some "其他残疾儿童进行康复训练的", none, "根据其家庭情况给予适当补助"⟩
theorem rule_0c10d98d54c1_17 (x : Request) :
    basis check_0c10d98d54c1_17 x = .allowed ↔ established check_0c10d98d54c1_17 x :=
  basis_iff check_0c10d98d54c1_17 x
example : tests check_0c10d98d54c1_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第五十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_2faecfb8e650_56 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_2faecfb8e650_56 (x : Request) :
    basis check_2faecfb8e650_56 x = .allowed ↔ established check_2faecfb8e650_56 x :=
  basis_iff check_2faecfb8e650_56 x
example : tests check_2faecfb8e650_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第三十二条（节选）　情节严重的，可以并处5千元以上2万元以下罚款。
条件许可行为
-/
def check_c50aadf5543a_32 : Rule := ⟨.may, some "情节严重的", none, "并处5千元以上2万元以下罚款"⟩
theorem rule_c50aadf5543a_32 (x : Request) :
    basis check_c50aadf5543a_32 x = .allowed ↔ established check_c50aadf5543a_32 x :=
  basis_iff check_c50aadf5543a_32 x
example : tests check_c50aadf5543a_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第三十七条（节选）　县级以上人民政府水行政主管部门发现非法涉河建设或者其他危害河道安全情形的，可以向建设项目的行政主管部门通报有关情况；
条件许可行为
-/
def check_e30c4a30459d_37 : Rule := ⟨.may, some "县级以上人民政府水行政主管部门发现非法涉河建设或者其他危害河道安全情形的", none, "向建设项目的行政主管部门通报有关情况"⟩
theorem rule_e30c4a30459d_37 (x : Request) :
    basis check_e30c4a30459d_37 x = .allowed ↔ established check_e30c4a30459d_37 x :=
  basis_iff check_e30c4a30459d_37 x
example : tests check_e30c4a30459d_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第七条（节选）　消费者在购买、使用商品或者接受服务时，有权知悉商品或者服务的真实情况及交易条件。
条件权利行使
-/
def check_5f56872ff003_7 : Rule := ⟨.right, some "消费者在购买、使用商品或者接受服务时", none, "知悉商品或者服务的真实情况及交易条件"⟩
theorem rule_5f56872ff003_7 (x : Request) :
    basis check_5f56872ff003_7 x = .entitled ↔ established check_5f56872ff003_7 x :=
  basis_iff check_5f56872ff003_7 x
example : tests check_5f56872ff003_7 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第八条（节选）　消费者在自主选择商品或者服务时，有权进行比较、鉴别和挑选。
条件权利行使
-/
def check_5f56872ff003_8 : Rule := ⟨.right, some "消费者在自主选择商品或者服务时", none, "进行比较、鉴别和挑选"⟩
theorem rule_5f56872ff003_8 (x : Request) :
    basis check_5f56872ff003_8 x = .entitled ↔ established check_5f56872ff003_8 x :=
  basis_iff check_5f56872ff003_8 x
example : tests check_5f56872ff003_8 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第九条（节选）　消费者有权要求经营者遵循公平的原则提供商品或者服务。
主体权利行使
-/
def check_5f56872ff003_9 : Rule := ⟨.right, none, some "消费者", "要求经营者遵循公平的原则提供商品或者服务"⟩
theorem rule_5f56872ff003_9 (x : Request) :
    basis check_5f56872ff003_9 x = .entitled ↔ established check_5f56872ff003_9 x :=
  basis_iff check_5f56872ff003_9 x
example : tests check_5f56872ff003_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第十一条（节选）　消费者有权拒绝经营者向其发送商业性信息。
主体权利行使
-/
def check_5f56872ff003_11 : Rule := ⟨.right, none, some "消费者", "拒绝经营者向其发送商业性信息"⟩
theorem rule_5f56872ff003_11 (x : Request) :
    basis check_5f56872ff003_11 x = .entitled ↔ established check_5f56872ff003_11 x :=
  basis_iff check_5f56872ff003_11 x
example : tests check_5f56872ff003_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第十二条（节选）　消费者有权对行业协会制定或者经营者共同约定的行业规则中不利于保护消费者的内容提出修改意见和建议。
主体权利行使
-/
def check_5f56872ff003_12 : Rule := ⟨.right, none, some "消费者", "对行业协会制定或者经营者共同约定的行业规则中不利于保护消费者的内容提出修改意见和建议"⟩
theorem rule_5f56872ff003_12 (x : Request) :
    basis check_5f56872ff003_12 x = .entitled ↔ established check_5f56872ff003_12 x :=
  basis_iff check_5f56872ff003_12 x
example : tests check_5f56872ff003_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第十三条（节选）　法律、法规未作规定的，消费者有权要求经营者按照行业规则予以赔偿。
条件权利行使
-/
def check_5f56872ff003_13 : Rule := ⟨.right, some "法律、法规未作规定的", some "消费者", "要求经营者按照行业规则予以赔偿"⟩
theorem rule_5f56872ff003_13 (x : Request) :
    basis check_5f56872ff003_13 x = .entitled ↔ established check_5f56872ff003_13 x :=
  basis_iff check_5f56872ff003_13 x
example : tests check_5f56872ff003_13 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第五十五条（节选）　消费者与经营者发生争议的，可以通过双方和解、消费者协会等组织调解、向有关行政部门投诉、申请仲裁机构仲裁、向人民法院提起诉讼的途径解决。
条件许可行为
-/
def check_5f56872ff003_55 : Rule := ⟨.may, some "消费者与经营者发生争议的", none, "通过双方和解、消费者协会等组织调解、向有关行政部门投诉、申请仲裁机构仲裁、向人民法院提起诉讼的途径解决"⟩
theorem rule_5f56872ff003_55 (x : Request) :
    basis check_5f56872ff003_55 x = .allowed ↔ established check_5f56872ff003_55 x :=
  basis_iff check_5f56872ff003_55 x
example : tests check_5f56872ff003_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第六十二条（节选）　消费者因网络交易发生消费者权益争议的，可以向经营者所在地、经营行为发生地或者网络交易平台所在地消费者协会或者有关行政部门投诉。
条件许可行为
-/
def check_5f56872ff003_62 : Rule := ⟨.may, some "消费者因网络交易发生消费者权益争议的", none, "向经营者所在地、经营行为发生地或者网络交易平台所在地消费者协会或者有关行政部门投诉"⟩
theorem rule_5f56872ff003_62 (x : Request) :
    basis check_5f56872ff003_62 x = .allowed ↔ established check_5f56872ff003_62 x :=
  basis_iff check_5f56872ff003_62 x
example : tests check_5f56872ff003_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第十三条（节选）　对人民政府裁决不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_6609f2a8cf6b_13 : Rule := ⟨.may, some "对人民政府裁决不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_6609f2a8cf6b_13 (x : Request) :
    basis check_6609f2a8cf6b_13 x = .allowed ↔ established check_6609f2a8cf6b_13 x :=
  basis_iff check_6609f2a8cf6b_13 x
example : tests check_6609f2a8cf6b_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第十条（节选）　违反前两款规定造成购买的电动车无法登记的，消费者可以依法要求退货或者更换。
条件许可行为
-/
def check_687c4032369b_10 : Rule := ⟨.may, some "违反前两款规定造成购买的电动车无法登记的", some "消费者", "依法要求退货或者更换"⟩
theorem rule_687c4032369b_10 (x : Request) :
    basis check_687c4032369b_10 x = .allowed ↔ established check_687c4032369b_10 x :=
  basis_iff check_687c4032369b_10 x
example : tests check_687c4032369b_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第三十八条（节选）　任何单位或者个人发现危及电梯安全行为或者电梯存在事故隐患的，可以向电梯所在地负责特种设备安全监督管理的部门投诉、举报。
条件许可行为
-/
def check_d706d33accc0_38 : Rule := ⟨.may, some "任何单位或者个人发现危及电梯安全行为或者电梯存在事故隐患的", none, "向电梯所在地负责特种设备安全监督管理的部门投诉、举报"⟩
theorem rule_d706d33accc0_38 (x : Request) :
    basis check_d706d33accc0_38 x = .allowed ↔ established check_d706d33accc0_38 x :=
  basis_iff check_d706d33accc0_38 x
example : tests check_d706d33accc0_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第二十九条（节选）　处理专利、集成电路布图设计、植物新品种、技术秘密、计算机软件、垄断等专业技术性较强的知识产权案件时，可以邀请或者选聘技术调查官提供技术咨询、调查意见和其他必要技术协助。
条件许可行为
-/
def check_7035628d2f11_29 : Rule := ⟨.may, some "处理专利、集成电路布图设计、植物新品种、技术秘密、计算机软件、垄断等专业技术性较强的知识产权案件时", none, "邀请或者选聘技术调查官提供技术咨询、调查意见和其他必要技术协助"⟩
theorem rule_7035628d2f11_29 (x : Request) :
    basis check_7035628d2f11_29 x = .allowed ↔ established check_7035628d2f11_29 x :=
  basis_iff check_7035628d2f11_29 x
example : tests check_7035628d2f11_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第四十二条（节选）　自然人、法人或者非法人组织可以通过拨打举报电话、邮寄信件、网上投诉等方式进行知识产权投诉举报。
主体许可行为
-/
def check_7035628d2f11_42 : Rule := ⟨.may, none, some "自然人、法人或者非法人组织", "通过拨打举报电话、邮寄信件、网上投诉等方式进行知识产权投诉举报"⟩
theorem rule_7035628d2f11_42 (x : Request) :
    basis check_7035628d2f11_42 x = .allowed ↔ established check_7035628d2f11_42 x :=
  basis_iff check_7035628d2f11_42 x
example : tests check_7035628d2f11_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第三十五条（节选）　逾期未恢复的，所在地市级以上人民政府可以指定单位代为恢复。
条件许可行为
-/
def check_e1b3c5ba3ab0_35 : Rule := ⟨.may, some "逾期未恢复的", some "所在地市级以上人民政府", "指定单位代为恢复"⟩
theorem rule_e1b3c5ba3ab0_35 (x : Request) :
    basis check_e1b3c5ba3ab0_35 x = .allowed ↔ established check_e1b3c5ba3ab0_35 x :=
  basis_iff check_e1b3c5ba3ab0_35 x
example : tests check_e1b3c5ba3ab0_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第二十二条（节选）　各类纠纷化解组织和当事人可以邀请双方信赖、有威望、有纠纷化解能力的公民参与纠纷的预防和化解工作。
主体许可行为
-/
def check_982cf178c284_22 : Rule := ⟨.may, none, some "各类纠纷化解组织和当事人", "邀请双方信赖、有威望、有纠纷化解能力的公民参与纠纷的预防和化解工作"⟩
theorem rule_982cf178c284_22 (x : Request) :
    basis check_982cf178c284_22 x = .allowed ↔ established check_982cf178c284_22 x :=
  basis_iff check_982cf178c284_22 x
example : tests check_982cf178c284_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第二十四条（节选）　当事人不能或者不同意通过和解、调解解决纠纷的，可以通过行政裁决、行政复议、仲裁、诉讼或者法律、法规规定的其他途径解决。
条件许可行为
-/
def check_982cf178c284_24 : Rule := ⟨.may, some "当事人不能或者不同意通过和解、调解解决纠纷的", none, "通过行政裁决、行政复议、仲裁、诉讼或者法律、法规规定的其他途径解决"⟩
theorem rule_982cf178c284_24 (x : Request) :
    basis check_982cf178c284_24 x = .allowed ↔ established check_982cf178c284_24 x :=
  basis_iff check_982cf178c284_24 x
example : tests check_982cf178c284_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第三十一条（节选）　有关行政机关可以在制定的格式合同范本中告知当事人具有选择调解、行政裁决、行政复议、仲裁和诉讼等方式解决纠纷的权利。
主体许可行为
-/
def check_982cf178c284_31 : Rule := ⟨.may, none, some "有关行政机关", "在制定的格式合同范本中告知当事人具有选择调解、行政裁决、行政复议、仲裁和诉讼等方式解决纠纷的权利"⟩
theorem rule_982cf178c284_31 (x : Request) :
    basis check_982cf178c284_31 x = .allowed ↔ established check_982cf178c284_31 x :=
  basis_iff check_982cf178c284_31 x
example : tests check_982cf178c284_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第三十五条（节选）　民事商事仲裁机构在仲裁过程中，可以优先组织和解或者调解。
条件许可行为
-/
def check_982cf178c284_35 : Rule := ⟨.may, some "民事商事仲裁机构在仲裁过程中", none, "优先组织和解或者调解"⟩
theorem rule_982cf178c284_35 (x : Request) :
    basis check_982cf178c284_35 x = .allowed ↔ established check_982cf178c284_35 x :=
  basis_iff check_982cf178c284_35 x
example : tests check_982cf178c284_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第三十九条（节选）　当事人就部分争议事项达成调解协议的，调解组织可以就该部分先行确认并制作调解协议。
条件许可行为
-/
def check_982cf178c284_39 : Rule := ⟨.may, some "当事人就部分争议事项达成调解协议的", some "调解组织", "就该部分先行确认并制作调解协议"⟩
theorem rule_982cf178c284_39 (x : Request) :
    basis check_982cf178c284_39 x = .allowed ↔ established check_982cf178c284_39 x :=
  basis_iff check_982cf178c284_39 x
example : tests check_982cf178c284_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第四十一条（节选）　调解协议具有给付内容的，当事人可以向公证机构申请办理保管、提存或者共同向公证机构申请办理具有强制执行效力的债权文书公证。
条件许可行为
-/
def check_982cf178c284_41 : Rule := ⟨.may, some "调解协议具有给付内容的", some "当事人", "向公证机构申请办理保管、提存或者共同向公证机构申请办理具有强制执行效力的债权文书公证"⟩
theorem rule_982cf178c284_41 (x : Request) :
    basis check_982cf178c284_41 x = .allowed ↔ established check_982cf178c284_41 x :=
  basis_iff check_982cf178c284_41 x
example : tests check_982cf178c284_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第四十七条（节选）　调解组织可以在该平台设立调解工作室。
主体许可行为
-/
def check_982cf178c284_47 : Rule := ⟨.may, none, some "调解组织", "在该平台设立调解工作室"⟩
theorem rule_982cf178c284_47 (x : Request) :
    basis check_982cf178c284_47 x = .allowed ↔ established check_982cf178c284_47 x :=
  basis_iff check_982cf178c284_47 x
example : tests check_982cf178c284_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第五十四条（节选）　调解组织在调解过程中，可以根据需要邀请相关单位和人员参与调解。
条件许可行为
-/
def check_982cf178c284_54 : Rule := ⟨.may, some "调解组织在调解过程中", none, "根据需要邀请相关单位和人员参与调解"⟩
theorem rule_982cf178c284_54 (x : Request) :
    basis check_982cf178c284_54 x = .allowed ↔ established check_982cf178c284_54 x :=
  basis_iff check_982cf178c284_54 x
example : tests check_982cf178c284_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第二十九条（节选）　吸毒人员可以自行到戒毒医疗机构接受戒毒治疗。
主体许可行为
-/
def check_f2c9fc2b78f2_29 : Rule := ⟨.may, none, some "吸毒人员", "自行到戒毒医疗机构接受戒毒治疗"⟩
theorem rule_f2c9fc2b78f2_29 (x : Request) :
    basis check_f2c9fc2b78f2_29 x = .allowed ↔ established check_f2c9fc2b78f2_29 x :=
  basis_iff check_f2c9fc2b78f2_29 x
example : tests check_f2c9fc2b78f2_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第三十一条（节选）　省公安机关可以会同省卫生和计划生育行政部门委托具有相应资质的戒毒医疗机构具体实施。
主体许可行为
-/
def check_f2c9fc2b78f2_31 : Rule := ⟨.may, none, some "省公安机关", "会同省卫生和计划生育行政部门委托具有相应资质的戒毒医疗机构具体实施"⟩
theorem rule_f2c9fc2b78f2_31 (x : Request) :
    basis check_f2c9fc2b78f2_31 x = .allowed ↔ established check_f2c9fc2b78f2_31 x :=
  basis_iff check_f2c9fc2b78f2_31 x
example : tests check_f2c9fc2b78f2_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第二十三条（节选）　县级以上人民政府可以对服务功能完善、孵化效率高的科技企业孵化器给予奖励或者补贴等支持。
主体许可行为
-/
def check_93e5f2919bfa_23 : Rule := ⟨.may, none, some "县级以上人民政府", "对服务功能完善、孵化效率高的科技企业孵化器给予奖励或者补贴等支持"⟩
theorem rule_93e5f2919bfa_23 (x : Request) :
    basis check_93e5f2919bfa_23 x = .allowed ↔ established check_93e5f2919bfa_23 x :=
  basis_iff check_93e5f2919bfa_23 x
example : tests check_93e5f2919bfa_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第三十三条（节选）　粮食供求关系和价格显著变化或者有可能显著变化时，县级以上人民政府及其有关部门可以按照权限采取相应措施进行调控。
条件许可行为
-/
def check_7a7488f3677f_33 : Rule := ⟨.may, some "粮食供求关系和价格显著变化或者有可能显著变化时", some "县级以上人民政府及其有关部门", "按照权限采取相应措施进行调控"⟩
theorem rule_7a7488f3677f_33 (x : Request) :
    basis check_7a7488f3677f_33 x = .allowed ↔ established check_7a7488f3677f_33 x :=
  basis_iff check_7a7488f3677f_33 x
example : tests check_7a7488f3677f_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第四十九条（节选）　老年人因其合法权益受侵害提起诉讼交纳诉讼费确有困难的，可以缓交、减交或者免交；
条件许可行为
-/
def check_73a0691bbe17_49 : Rule := ⟨.may, some "老年人因其合法权益受侵害提起诉讼交纳诉讼费确有困难的", none, "缓交、减交或者免交"⟩
theorem rule_73a0691bbe17_49 (x : Request) :
    basis check_73a0691bbe17_49 x = .allowed ↔ established check_73a0691bbe17_49 x :=
  basis_iff check_73a0691bbe17_49 x
example : tests check_73a0691bbe17_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第三十三条（节选）　行政执法机关办理行政执法监督事项涉及有关部门职责或者权限的，可以提请有关部门予以协助。
条件许可行为
-/
def check_ab04127999c6_33 : Rule := ⟨.may, some "行政执法机关办理行政执法监督事项涉及有关部门职责或者权限的", none, "提请有关部门予以协助"⟩
theorem rule_ab04127999c6_33 (x : Request) :
    basis check_ab04127999c6_33 x = .allowed ↔ established check_ab04127999c6_33 x :=
  basis_iff check_ab04127999c6_33 x
example : tests check_ab04127999c6_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第三十六条（节选）　上级行政执法机关可以向下级行政执法机关发出《行政执法监督通知书》。
主体许可行为
-/
def check_ab04127999c6_36 : Rule := ⟨.may, none, some "上级行政执法机关", "向下级行政执法机关发出《行政执法监督通知书》"⟩
theorem rule_ab04127999c6_36 (x : Request) :
    basis check_ab04127999c6_36 x = .allowed ↔ established check_ab04127999c6_36 x :=
  basis_iff check_ab04127999c6_36 x
example : tests check_ab04127999c6_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第四十二条（节选）　组织行政许可评估的机关、部门可以根据需要委托高等院校、科研机构等第三方机构进行评估。
主体许可行为
-/
def check_5c0b07f7e66c_42 : Rule := ⟨.may, none, some "组织行政许可评估的机关、部门", "根据需要委托高等院校、科研机构等第三方机构进行评估"⟩
theorem rule_5c0b07f7e66c_42 (x : Request) :
    basis check_5c0b07f7e66c_42 x = .allowed ↔ established check_5c0b07f7e66c_42 x :=
  basis_iff check_5c0b07f7e66c_42 x
example : tests check_5c0b07f7e66c_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第四十八条（节选）　县级以上人民代表大会常务委员会可以通过组织执法检查、专项视察、专题调研等形式对行政许可的实施进行监督。
主体许可行为
-/
def check_5c0b07f7e66c_48 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", "通过组织执法检查、专项视察、专题调研等形式对行政许可的实施进行监督"⟩
theorem rule_5c0b07f7e66c_48 (x : Request) :
    basis check_5c0b07f7e66c_48 x = .allowed ↔ established check_5c0b07f7e66c_48 x :=
  basis_iff check_5c0b07f7e66c_48 x
example : tests check_5c0b07f7e66c_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第五十四条（节选）　公民、法人和其他组织有权对行政许可工作提出意见、建议或者投诉、举报。
主体权利行使
-/
def check_5c0b07f7e66c_54 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对行政许可工作提出意见、建议或者投诉、举报"⟩
theorem rule_5c0b07f7e66c_54 (x : Request) :
    basis check_5c0b07f7e66c_54 x = .entitled ↔ established check_5c0b07f7e66c_54 x :=
  basis_iff check_5c0b07f7e66c_54 x
example : tests check_5c0b07f7e66c_54 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第三十九条（节选）　行政机关可以邀请律师、公证员、退休法官、专家学者等专业人员参与调解。
主体许可行为
-/
def check_018ffe94b876_39 : Rule := ⟨.may, none, some "行政机关", "邀请律师、公证员、退休法官、专家学者等专业人员参与调解"⟩
theorem rule_018ffe94b876_39 (x : Request) :
    basis check_018ffe94b876_39 x = .allowed ↔ established check_018ffe94b876_39 x :=
  basis_iff check_018ffe94b876_39 x
example : tests check_018ffe94b876_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第五十条（节选）　调解过程中需要进行鉴定以明确责任的，调解组织可以委托由当事人共同选择的具备资质的鉴定机构进行鉴定。
条件许可行为
-/
def check_018ffe94b876_50 : Rule := ⟨.may, some "调解过程中需要进行鉴定以明确责任的", some "调解组织", "委托由当事人共同选择的具备资质的鉴定机构进行鉴定"⟩
theorem rule_018ffe94b876_50 (x : Request) :
    basis check_018ffe94b876_50 x = .allowed ↔ established check_018ffe94b876_50 x :=
  basis_iff check_018ffe94b876_50 x
example : tests check_018ffe94b876_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第五十九条（节选）　县级以上人民政府可以按照国家和省有关规定对人民调解员给予适当补贴。
主体许可行为
-/
def check_018ffe94b876_59 : Rule := ⟨.may, none, some "县级以上人民政府", "按照国家和省有关规定对人民调解员给予适当补贴"⟩
theorem rule_018ffe94b876_59 (x : Request) :
    basis check_018ffe94b876_59 x = .allowed ↔ established check_018ffe94b876_59 x :=
  basis_iff check_018ffe94b876_59 x
example : tests check_018ffe94b876_59 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百三十一条（节选）　非机动车驾驶人拒不执行处罚决定的，可以依法扣留车辆。
条件许可行为
-/
def check_d3f68cd1e21b_131 : Rule := ⟨.may, some "非机动车驾驶人拒不执行处罚决定的", none, "依法扣留车辆"⟩
theorem rule_d3f68cd1e21b_131 (x : Request) :
    basis check_d3f68cd1e21b_131 x = .allowed ↔ established check_d3f68cd1e21b_131 x :=
  basis_iff check_d3f68cd1e21b_131 x
example : tests check_d3f68cd1e21b_131 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第十九条（节选）　省地震工作管理部门可以委托设区的市地震工作管理部门对地震动参数复核结果进行审核。
主体许可行为
-/
def check_8120980145dc_19 : Rule := ⟨.may, none, some "省地震工作管理部门", "委托设区的市地震工作管理部门对地震动参数复核结果进行审核"⟩
theorem rule_8120980145dc_19 (x : Request) :
    basis check_8120980145dc_19 x = .allowed ↔ established check_8120980145dc_19 x :=
  basis_iff check_8120980145dc_19 x
example : tests check_8120980145dc_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门、企事业单位和社会团体可以召集建立地震灾害救援志愿者队伍。
主体许可行为
-/
def check_8120980145dc_37 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门、企事业单位和社会团体", "召集建立地震灾害救援志愿者队伍"⟩
theorem rule_8120980145dc_37 (x : Request) :
    basis check_8120980145dc_37 x = .allowed ↔ established check_8120980145dc_37 x :=
  basis_iff check_8120980145dc_37 x
example : tests check_8120980145dc_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第三十条（节选）　合并、分立、重组后的职工一方和用人单位经协商一致的，可以重新签订集体合同。
条件许可行为
-/
def check_13379cd1c1cf_30 : Rule := ⟨.may, some "合并、分立、重组后的职工一方和用人单位经协商一致的", none, "重新签订集体合同"⟩
theorem rule_13379cd1c1cf_30 (x : Request) :
    basis check_13379cd1c1cf_30 x = .allowed ↔ established check_13379cd1c1cf_30 x :=
  basis_iff check_13379cd1c1cf_30 x
example : tests check_13379cd1c1cf_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第四十七条（节选）　人民代表大会常务委员会可以根据履职情况开展质询或者组织特定问题调查。
主体许可行为
-/
def check_8cc466d56f62_47 : Rule := ⟨.may, none, some "人民代表大会常务委员会", "根据履职情况开展质询或者组织特定问题调查"⟩
theorem rule_8cc466d56f62_47 (x : Request) :
    basis check_8cc466d56f62_47 x = .allowed ↔ established check_8cc466d56f62_47 x :=
  basis_iff check_8cc466d56f62_47 x
example : tests check_8cc466d56f62_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第九条（节选）　县级人民政府市场监督管理部门可以在特定区域设立派出机构。
主体许可行为
-/
def check_0060519ef94d_9 : Rule := ⟨.may, none, some "县级人民政府市场监督管理部门", "在特定区域设立派出机构"⟩
theorem rule_0060519ef94d_9 (x : Request) :
    basis check_0060519ef94d_9 x = .allowed ↔ established check_0060519ef94d_9 x :=
  basis_iff check_0060519ef94d_9 x
example : tests check_0060519ef94d_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
