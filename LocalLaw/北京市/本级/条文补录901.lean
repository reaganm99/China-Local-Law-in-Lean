import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第十四条（节选）　符合条件的，可以申请登记为法人。
条件许可行为
-/
def check_735b9808b856_14 : Rule := ⟨.may, some "符合条件的", none, "申请登记为法人"⟩
theorem rule_735b9808b856_14 (x : Request) :
    basis check_735b9808b856_14 x = .allowed ↔ established check_735b9808b856_14 x :=
  basis_iff check_735b9808b856_14 x
example : tests check_735b9808b856_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第三十八条（节选）　示范区内的高等院校、科研院所和企业可以探索符合自身特点和有利于鼓励创新的激励机制。
主体许可行为
-/
def check_735b9808b856_38 : Rule := ⟨.may, none, some "示范区内的高等院校、科研院所和企业", "探索符合自身特点和有利于鼓励创新的激励机制"⟩
theorem rule_735b9808b856_38 (x : Request) :
    basis check_735b9808b856_38 x = .allowed ↔ established check_735b9808b856_38 x :=
  basis_iff check_735b9808b856_38 x
example : tests check_735b9808b856_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第十九条（节选）　北京中轴线保护区域内的现有建筑物、构筑物或者其他设施不符合北京中轴线保护管理规划要求的，所在地的区人民政府或者产权单位可以依法通过申请式退租、房屋置换、房屋征收等方式组织实施腾退或者改造。
条件许可行为
-/
def check_b7cac74d8305_19 : Rule := ⟨.may, some "北京中轴线保护区域内的现有建筑物、构筑物或者其他设施不符合北京中轴线保护管理规划要求的", some "所在地的区人民政府或者产权单位", "依法通过申请式退租、房屋置换、房屋征收等方式组织实施腾退或者改造"⟩
theorem rule_b7cac74d8305_19 (x : Request) :
    basis check_b7cac74d8305_19 x = .allowed ↔ established check_b7cac74d8305_19 x :=
  basis_iff check_b7cac74d8305_19 x
example : tests check_b7cac74d8305_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第二十七条（节选）　在京仲裁机构和境外仲裁业务机构的境内从业人员受委派出境办理仲裁案件或者参加会议、访问、交流等仲裁活动的，可以按照有关规定享受出境便利。
条件许可行为
-/
def check_fa5052356a3c_27 : Rule := ⟨.may, some "在京仲裁机构和境外仲裁业务机构的境内从业人员受委派出境办理仲裁案件或者参加会议、访问、交流等仲裁活动的", none, "按照有关规定享受出境便利"⟩
theorem rule_fa5052356a3c_27 (x : Request) :
    basis check_fa5052356a3c_27 x = .allowed ↔ established check_fa5052356a3c_27 x :=
  basis_iff check_fa5052356a3c_27 x
example : tests check_fa5052356a3c_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第四十二条（节选）　国有企业可以按照规定对重要技术人员实施股权和分红激励。
主体许可行为
-/
def check_a06ed38236a5_42 : Rule := ⟨.may, none, some "国有企业", "按照规定对重要技术人员实施股权和分红激励"⟩
theorem rule_a06ed38236a5_42 (x : Request) :
    basis check_a06ed38236a5_42 x = .allowed ↔ established check_a06ed38236a5_42 x :=
  basis_iff check_a06ed38236a5_42 x
example : tests check_a06ed38236a5_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第十九条（节选）　已经建成且不可分割进行公开交易的，可以按照协议方式供地。
条件许可行为
-/
def check_a6bfe7439702_19 : Rule := ⟨.may, some "已经建成且不可分割进行公开交易的", none, "按照协议方式供地"⟩
theorem rule_a6bfe7439702_19 (x : Request) :
    basis check_a6bfe7439702_19 x = .allowed ↔ established check_a6bfe7439702_19 x :=
  basis_iff check_a6bfe7439702_19 x
example : tests check_a6bfe7439702_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第十三条（节选）　行业协会及其他中介组织可以接受行政机关或者人民法院委托进行调解的相关工作。
主体许可行为
-/
def check_a8bf81800eda_13 : Rule := ⟨.may, none, some "行业协会及其他中介组织", "接受行政机关或者人民法院委托进行调解的相关工作"⟩
theorem rule_a8bf81800eda_13 (x : Request) :
    basis check_a8bf81800eda_13 x = .allowed ↔ established check_a8bf81800eda_13 x :=
  basis_iff check_a8bf81800eda_13 x
example : tests check_a8bf81800eda_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第十六条（节选）　医疗机构可以按照市中医药主管部门发布的固定处方预先调剂、集中代煎中药。
主体许可行为
-/
def check_45fd5cbb52ca_16 : Rule := ⟨.may, none, some "医疗机构", "按照市中医药主管部门发布的固定处方预先调剂、集中代煎中药"⟩
theorem rule_45fd5cbb52ca_16 (x : Request) :
    basis check_45fd5cbb52ca_16 x = .allowed ↔ established check_45fd5cbb52ca_16 x :=
  basis_iff check_45fd5cbb52ca_16 x
example : tests check_45fd5cbb52ca_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第五十三条（节选）　符合条件的，可以申请知识产权相关资金支持。
条件许可行为
-/
def check_45fd5cbb52ca_53 : Rule := ⟨.may, some "符合条件的", none, "申请知识产权相关资金支持"⟩
theorem rule_45fd5cbb52ca_53 (x : Request) :
    basis check_45fd5cbb52ca_53 x = .allowed ↔ established check_45fd5cbb52ca_53 x :=
  basis_iff check_45fd5cbb52ca_53 x
example : tests check_45fd5cbb52ca_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第十一条（节选）　乡、民族乡、镇人民代表大会有权罢免本级人民政府的组成人员。
主体权利行使
-/
def check_e99c62bae113_11 : Rule := ⟨.right, none, some "乡、民族乡、镇人民代表大会", "罢免本级人民政府的组成人员"⟩
theorem rule_e99c62bae113_11 (x : Request) :
    basis check_e99c62bae113_11 x = .entitled ↔ established check_e99c62bae113_11 x :=
  basis_iff check_e99c62bae113_11 x
example : tests check_e99c62bae113_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第十四条（节选）　代表可以在交办前撤回本人提出的建议、批评和意见。
主体许可行为
-/
def check_c744bcdb48a6_14 : Rule := ⟨.may, none, some "代表", "在交办前撤回本人提出的建议、批评和意见"⟩
theorem rule_c744bcdb48a6_14 (x : Request) :
    basis check_c744bcdb48a6_14 x = .allowed ↔ established check_c744bcdb48a6_14 x :=
  basis_iff check_c744bcdb48a6_14 x
example : tests check_c744bcdb48a6_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第三十二条（节选）　常务委员会研究制定立法规划、年度立法计划和监督工作计划时，可以根据代表建议、批评和意见集中反映的问题确定议题和有关工作安排。
条件许可行为
-/
def check_c744bcdb48a6_32 : Rule := ⟨.may, some "常务委员会研究制定立法规划、年度立法计划和监督工作计划时", none, "根据代表建议、批评和意见集中反映的问题确定议题和有关工作安排"⟩
theorem rule_c744bcdb48a6_32 (x : Request) :
    basis check_c744bcdb48a6_32 x = .allowed ↔ established check_c744bcdb48a6_32 x :=
  basis_iff check_c744bcdb48a6_32 x
example : tests check_c744bcdb48a6_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第四条（节选）　市人大常委会工作机构可以根据市人大常委会的工作计划和要求组织代表进行专题视察。
主体许可行为
-/
def check_18a44c7ae0a5_4 : Rule := ⟨.may, none, some "市人大常委会工作机构", "根据市人大常委会的工作计划和要求组织代表进行专题视察"⟩
theorem rule_18a44c7ae0a5_4 (x : Request) :
    basis check_18a44c7ae0a5_4 x = .allowed ↔ established check_18a44c7ae0a5_4 x :=
  basis_iff check_18a44c7ae0a5_4 x
example : tests check_18a44c7ae0a5_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第六条（节选）　市人大常委会可以建议代表就某一问题持代表证进行视察。
主体许可行为
-/
def check_18a44c7ae0a5_6 : Rule := ⟨.may, none, some "市人大常委会", "建议代表就某一问题持代表证进行视察"⟩
theorem rule_18a44c7ae0a5_6 (x : Request) :
    basis check_18a44c7ae0a5_6 x = .allowed ↔ established check_18a44c7ae0a5_6 x :=
  basis_iff check_18a44c7ae0a5_6 x
example : tests check_18a44c7ae0a5_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第五条（节选）　遇有特殊需要时，可以临时召集常务委员会会议。
条件许可行为
-/
def check_69b9fa6a7fff_5 : Rule := ⟨.may, some "遇有特殊需要时", none, "临时召集常务委员会会议"⟩
theorem rule_69b9fa6a7fff_5 (x : Request) :
    basis check_69b9fa6a7fff_5 x = .allowed ↔ established check_69b9fa6a7fff_5 x :=
  basis_iff check_69b9fa6a7fff_5 x
example : tests check_69b9fa6a7fff_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第九条（节选）　有关的市人民代表大会代表、全国人民代表大会代表可以应邀列席会议。
主体许可行为
-/
def check_69b9fa6a7fff_9 : Rule := ⟨.may, none, some "有关的市人民代表大会代表、全国人民代表大会代表", "应邀列席会议"⟩
theorem rule_69b9fa6a7fff_9 (x : Request) :
    basis check_69b9fa6a7fff_9 x = .allowed ↔ established check_69b9fa6a7fff_9 x :=
  basis_iff check_69b9fa6a7fff_9 x
example : tests check_69b9fa6a7fff_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第二十九条（节选）　市人民政府可以委托有关部门主要负责人到会作报告。
主体许可行为
-/
def check_69b9fa6a7fff_29 : Rule := ⟨.may, none, some "市人民政府", "委托有关部门主要负责人到会作报告"⟩
theorem rule_69b9fa6a7fff_29 (x : Request) :
    basis check_69b9fa6a7fff_29 x = .allowed ↔ established check_69b9fa6a7fff_29 x :=
  basis_iff check_69b9fa6a7fff_29 x
example : tests check_69b9fa6a7fff_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第三十四条（节选）　常务委员会组成人员和列席常务委员会会议的市人民代表大会代表、全国人民代表大会代表有权提出询问和意见。
主体权利行使
-/
def check_69b9fa6a7fff_34 : Rule := ⟨.right, none, some "常务委员会组成人员和列席常务委员会会议的市人民代表大会代表、全国人民代表大会代表", "提出询问和意见"⟩
theorem rule_69b9fa6a7fff_34 (x : Request) :
    basis check_69b9fa6a7fff_34 x = .entitled ↔ established check_69b9fa6a7fff_34 x :=
  basis_iff check_69b9fa6a7fff_34 x
example : tests check_69b9fa6a7fff_34 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第十五条（节选）　听取汇报时，可以邀请财政经济委员会委员、财经代表小组成员参加。
条件许可行为
-/
def check_c1a93b6a9d2c_15 : Rule := ⟨.may, some "听取汇报时", none, "邀请财政经济委员会委员、财经代表小组成员参加"⟩
theorem rule_c1a93b6a9d2c_15 (x : Request) :
    basis check_c1a93b6a9d2c_15 x = .allowed ↔ established check_c1a93b6a9d2c_15 x :=
  basis_iff check_c1a93b6a9d2c_15 x
example : tests check_c1a93b6a9d2c_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第二十五条（节选）　财政经济委员会召开初步审查会议时，可以选取市级预算单位的部门预算草案、重点支出和重大投资项目开展专题审议。
条件许可行为
-/
def check_c1a93b6a9d2c_25 : Rule := ⟨.may, some "财政经济委员会召开初步审查会议时", none, "选取市级预算单位的部门预算草案、重点支出和重大投资项目开展专题审议"⟩
theorem rule_c1a93b6a9d2c_25 (x : Request) :
    basis check_c1a93b6a9d2c_25 x = .allowed ↔ established check_c1a93b6a9d2c_25 x :=
  basis_iff check_c1a93b6a9d2c_25 x
example : tests check_c1a93b6a9d2c_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第三十三条（节选）　财政经济委员会、有关专门委员会可以根据常务委员会监督重点工作安排、市人民代表大会代表关注的问题开展专题调查研究。
主体许可行为
-/
def check_c1a93b6a9d2c_33 : Rule := ⟨.may, none, some "财政经济委员会、有关专门委员会", "根据常务委员会监督重点工作安排、市人民代表大会代表关注的问题开展专题调查研究"⟩
theorem rule_c1a93b6a9d2c_33 (x : Request) :
    basis check_c1a93b6a9d2c_33 x = .allowed ↔ established check_c1a93b6a9d2c_33 x :=
  basis_iff check_c1a93b6a9d2c_33 x
example : tests check_c1a93b6a9d2c_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第三十五条（节选）　财政经济委员会可以对有关市级预算单位的部门预算、重点支出和重大投资项目的执行情况进行监督；
主体许可行为
-/
def check_c1a93b6a9d2c_35 : Rule := ⟨.may, none, some "财政经济委员会", "对有关市级预算单位的部门预算、重点支出和重大投资项目的执行情况进行监督"⟩
theorem rule_c1a93b6a9d2c_35 (x : Request) :
    basis check_c1a93b6a9d2c_35 x = .allowed ↔ established check_c1a93b6a9d2c_35 x :=
  basis_iff check_c1a93b6a9d2c_35 x
example : tests check_c1a93b6a9d2c_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第二十二条（节选）　本市选出的全国人民代表大会代表可以列席市人民代表大会会议。
主体许可行为
-/
def check_0c0e9e376f6f_22 : Rule := ⟨.may, none, some "本市选出的全国人民代表大会代表", "列席市人民代表大会会议"⟩
theorem rule_0c0e9e376f6f_22 (x : Request) :
    basis check_0c0e9e376f6f_22 x = .allowed ↔ established check_0c0e9e376f6f_22 x :=
  basis_iff check_0c0e9e376f6f_22 x
example : tests check_0c0e9e376f6f_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第十五条（节选）　经依法登记的农村集体经营性建设用地符合国土空间规划的，可以用于科技孵化、科技成果转化和产业落地等项目建设。
条件许可行为
-/
def check_00d0640f5c72_15 : Rule := ⟨.may, some "经依法登记的农村集体经营性建设用地符合国土空间规划的", none, "用于科技孵化、科技成果转化和产业落地等项目建设"⟩
theorem rule_00d0640f5c72_15 (x : Request) :
    basis check_00d0640f5c72_15 x = .allowed ↔ established check_00d0640f5c72_15 x :=
  basis_iff check_00d0640f5c72_15 x
example : tests check_00d0640f5c72_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第四十二条（节选）　情况发生变化的，可以进行补充测绘测量。
条件许可行为
-/
def check_00d0640f5c72_42 : Rule := ⟨.may, some "情况发生变化的", none, "进行补充测绘测量"⟩
theorem rule_00d0640f5c72_42 (x : Request) :
    basis check_00d0640f5c72_42 x = .allowed ↔ established check_00d0640f5c72_42 x :=
  basis_iff check_00d0640f5c72_42 x
example : tests check_00d0640f5c72_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第七十六条（节选）　经营主体认为地方性法规、政府规章或者规范性文件同上位法相抵触的，可以依法提出审查建议。
条件许可行为
-/
def check_00d0640f5c72_76 : Rule := ⟨.may, some "经营主体认为地方性法规、政府规章或者规范性文件同上位法相抵触的", none, "依法提出审查建议"⟩
theorem rule_00d0640f5c72_76 (x : Request) :
    basis check_00d0640f5c72_76 x = .allowed ↔ established check_00d0640f5c72_76 x :=
  basis_iff check_00d0640f5c72_76 x
example : tests check_00d0640f5c72_76 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第五十五条（节选）　农村集体经济组织可以通过自建或者联营、入股等方式利用集体建设用地建设、运营租赁住房。
主体许可行为
-/
def check_22d355d9b812_55 : Rule := ⟨.may, none, some "农村集体经济组织", "通过自建或者联营、入股等方式利用集体建设用地建设、运营租赁住房"⟩
theorem rule_22d355d9b812_55 (x : Request) :
    basis check_22d355d9b812_55 x = .allowed ↔ established check_22d355d9b812_55 x :=
  basis_iff check_22d355d9b812_55 x
example : tests check_22d355d9b812_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第五十七条（节选）　农村集体经济组织可以通过与规模化、专业化住房租赁企业合作等方式统一管理、出租农村宅基地上闲置住房。
主体许可行为
-/
def check_22d355d9b812_57 : Rule := ⟨.may, none, some "农村集体经济组织", "通过与规模化、专业化住房租赁企业合作等方式统一管理、出租农村宅基地上闲置住房"⟩
theorem rule_22d355d9b812_57 (x : Request) :
    basis check_22d355d9b812_57 x = .allowed ↔ established check_22d355d9b812_57 x :=
  basis_iff check_22d355d9b812_57 x
example : tests check_22d355d9b812_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第六十二条（节选）　行政执法机关可以在住房的醒目位置依法公示行政处罚的相关信息。
主体许可行为
-/
def check_22d355d9b812_62 : Rule := ⟨.may, none, some "行政执法机关", "在住房的醒目位置依法公示行政处罚的相关信息"⟩
theorem rule_22d355d9b812_62 (x : Request) :
    basis check_22d355d9b812_62 x = .allowed ↔ established check_22d355d9b812_62 x :=
  basis_iff check_22d355d9b812_62 x
example : tests check_22d355d9b812_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第十六条（节选）　体育设施向社会开放的，可以按照有关规定收取费用。
条件许可行为
-/
def check_4ef847ad2add_16 : Rule := ⟨.may, some "体育设施向社会开放的", none, "按照有关规定收取费用"⟩
theorem rule_4ef847ad2add_16 (x : Request) :
    basis check_4ef847ad2add_16 x = .allowed ↔ established check_4ef847ad2add_16 x :=
  basis_iff check_4ef847ad2add_16 x
example : tests check_4ef847ad2add_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第四十三条（节选）　中小企业通过中小企业公共服务平台获得知识产权、检测试制、信息化、管理咨询、人才与培训、市场开拓、投融资等服务的，市、区中小企业工作主管部门可以通过中小企业服务券等方式给予资金支持。
条件许可行为
-/
def check_6c2c6488da41_43 : Rule := ⟨.may, some "中小企业通过中小企业公共服务平台获得知识产权、检测试制、信息化、管理咨询、人才与培训、市场开拓、投融资等服务的", some "市、区中小企业工作主管部门", "通过中小企业服务券等方式给予资金支持"⟩
theorem rule_6c2c6488da41_43 (x : Request) :
    basis check_6c2c6488da41_43 x = .allowed ↔ established check_6c2c6488da41_43 x :=
  basis_iff check_6c2c6488da41_43 x
example : tests check_6c2c6488da41_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第四十四条（节选）　中小企业中的高级管理人才和核心技术骨干符合条件的，可以向人才主管部门申请办理本市工作居住证或者人才引进。
条件许可行为
-/
def check_6c2c6488da41_44 : Rule := ⟨.may, some "中小企业中的高级管理人才和核心技术骨干符合条件的", none, "向人才主管部门申请办理本市工作居住证或者人才引进"⟩
theorem rule_6c2c6488da41_44 (x : Request) :
    basis check_6c2c6488da41_44 x = .allowed ↔ established check_6c2c6488da41_44 x :=
  basis_iff check_6c2c6488da41_44 x
example : tests check_6c2c6488da41_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第十四条（节选）　项目承担者在约定转化期限内未实施转化且无正当理由的，项目主管部门可以按照约定终止项目。
条件许可行为
-/
def check_832c2986d018_14 : Rule := ⟨.may, some "项目承担者在约定转化期限内未实施转化且无正当理由的", some "项目主管部门", "按照约定终止项目"⟩
theorem rule_832c2986d018_14 (x : Request) :
    basis check_832c2986d018_14 x = .allowed ↔ established check_832c2986d018_14 x :=
  basis_iff check_832c2986d018_14 x
example : tests check_832c2986d018_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第十二条（节选）　机关、单位可以按照国家有关规定申请或者作出定密授权。
主体许可行为
-/
def check_b82d056c48b1_12 : Rule := ⟨.may, none, some "机关、单位", "按照国家有关规定申请或者作出定密授权"⟩
theorem rule_b82d056c48b1_12 (x : Request) :
    basis check_b82d056c48b1_12 x = .allowed ↔ established check_b82d056c48b1_12 x :=
  basis_iff check_b82d056c48b1_12 x
example : tests check_b82d056c48b1_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第二十条（节选）　商业性体育设施用于全民健身公益活动的，可以享受政府相应的支持政策。
条件许可行为
-/
def check_a0ef8dd9b933_20 : Rule := ⟨.may, some "商业性体育设施用于全民健身公益活动的", none, "享受政府相应的支持政策"⟩
theorem rule_a0ef8dd9b933_20 (x : Request) :
    basis check_a0ef8dd9b933_20 x = .allowed ↔ established check_a0ef8dd9b933_20 x :=
  basis_iff check_a0ef8dd9b933_20 x
example : tests check_a0ef8dd9b933_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第四十八条（节选）　市、区人民政府及其有关部门可以采取政府购买服务、项目补贴、奖励等方式给予支持。
主体许可行为
-/
def check_70b7445c1a91_48 : Rule := ⟨.may, none, some "市、区人民政府及其有关部门", "采取政府购买服务、项目补贴、奖励等方式给予支持"⟩
theorem rule_70b7445c1a91_48 (x : Request) :
    basis check_70b7445c1a91_48 x = .allowed ↔ established check_70b7445c1a91_48 x :=
  basis_iff check_70b7445c1a91_48 x
example : tests check_70b7445c1a91_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第二十三条（节选）　养老服务中心、养老服务站服务覆盖不足的，可以通过建设农村邻里互助养老服务点等方式予以补充。
条件许可行为
-/
def check_a5d1e412c3da_23 : Rule := ⟨.may, some "养老服务中心、养老服务站服务覆盖不足的", none, "通过建设农村邻里互助养老服务点等方式予以补充"⟩
theorem rule_a5d1e412c3da_23 (x : Request) :
    basis check_a5d1e412c3da_23 x = .allowed ↔ established check_a5d1e412c3da_23 x :=
  basis_iff check_a5d1e412c3da_23 x
example : tests check_a5d1e412c3da_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第二十七条（节选）　评估通过的，可以获得相关机构提供的居家适老化改造、智能化配置、上门照护等服务。
条件许可行为
-/
def check_a5d1e412c3da_27 : Rule := ⟨.may, some "评估通过的", none, "获得相关机构提供的居家适老化改造、智能化配置、上门照护等服务"⟩
theorem rule_a5d1e412c3da_27 (x : Request) :
    basis check_a5d1e412c3da_27 x = .allowed ↔ established check_a5d1e412c3da_27 x :=
  basis_iff check_a5d1e412c3da_27 x
example : tests check_a5d1e412c3da_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第四十九条（节选）　运营方有较大投入的，可以适当延长期限。
条件许可行为
-/
def check_a5d1e412c3da_49 : Rule := ⟨.may, some "运营方有较大投入的", none, "适当延长期限"⟩
theorem rule_a5d1e412c3da_49 (x : Request) :
    basis check_a5d1e412c3da_49 x = .allowed ↔ established check_a5d1e412c3da_49 x :=
  basis_iff check_a5d1e412c3da_49 x
example : tests check_a5d1e412c3da_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第七十二条（节选）　养老机构、养老服务中心、养老服务站有第六十九条、第七十条、第七十一条规定的违法行为的，有关部门可以取消相关扶持待遇；
条件许可行为
-/
def check_a5d1e412c3da_72 : Rule := ⟨.may, some "养老机构、养老服务中心、养老服务站有第六十九条、第七十条、第七十一条规定的违法行为的", some "有关部门", "取消相关扶持待遇"⟩
theorem rule_a5d1e412c3da_72 (x : Request) :
    basis check_a5d1e412c3da_72 x = .allowed ↔ established check_a5d1e412c3da_72 x :=
  basis_iff check_a5d1e412c3da_72 x
example : tests check_a5d1e412c3da_72 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第二十条（节选）　因农业机械产品质量、维修质量和作业质量发生争议的，当事人可以协商解决；
条件许可行为
-/
def check_7a1870422274_20 : Rule := ⟨.may, some "因农业机械产品质量、维修质量和作业质量发生争议的", some "当事人", "协商解决"⟩
theorem rule_7a1870422274_20 (x : Request) :
    basis check_7a1870422274_20 x = .allowed ↔ established check_7a1870422274_20 x :=
  basis_iff check_7a1870422274_20 x
example : tests check_7a1870422274_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第五十七条（节选）　对拒不改正的，可以向人民法院起诉。
条件许可行为
-/
def check_60370634f57d_57 : Rule := ⟨.may, some "对拒不改正的", none, "向人民法院起诉"⟩
theorem rule_60370634f57d_57 (x : Request) :
    basis check_60370634f57d_57 x = .allowed ↔ established check_60370634f57d_57 x :=
  basis_iff check_60370634f57d_57 x
example : tests check_60370634f57d_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第五十九条（节选）　对拒不承担责任的，企业可以向人民法院起诉。
条件许可行为
-/
def check_60370634f57d_59 : Rule := ⟨.may, some "对拒不承担责任的", some "企业", "向人民法院起诉"⟩
theorem rule_60370634f57d_59 (x : Request) :
    basis check_60370634f57d_59 x = .allowed ↔ established check_60370634f57d_59 x :=
  basis_iff check_60370634f57d_59 x
example : tests check_60370634f57d_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第三十六条（节选）　当事人对承担本章规定的民事责任有争议的，可以向乡（镇）人民政府申请调解。
条件许可行为
-/
def check_e89f1cef2b5d_36 : Rule := ⟨.may, some "当事人对承担本章规定的民事责任有争议的", none, "向乡（镇）人民政府申请调解"⟩
theorem rule_e89f1cef2b5d_36 (x : Request) :
    basis check_e89f1cef2b5d_36 x = .allowed ↔ established check_e89f1cef2b5d_36 x :=
  basis_iff check_e89f1cef2b5d_36 x
example : tests check_e89f1cef2b5d_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第三十五条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_8d2ac0144783_35 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_8d2ac0144783_35 (x : Request) :
    basis check_8d2ac0144783_35 x = .allowed ↔ established check_8d2ac0144783_35 x :=
  basis_iff check_8d2ac0144783_35 x
example : tests check_8d2ac0144783_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第四十条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_8d2ac0144783_40 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_8d2ac0144783_40 (x : Request) :
    basis check_8d2ac0144783_40 x = .allowed ↔ established check_8d2ac0144783_40 x :=
  basis_iff check_8d2ac0144783_40 x
example : tests check_8d2ac0144783_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第二十七条（节选）　生产单位、事业单位、工作单位的选民人数能够划为一个选区的，可以划为单一选区；
条件许可行为
-/
def check_ca5e1d356da0_27 : Rule := ⟨.may, some "生产单位、事业单位、工作单位的选民人数能够划为一个选区的", none, "划为单一选区"⟩
theorem rule_ca5e1d356da0_27 (x : Request) :
    basis check_ca5e1d356da0_27 x = .allowed ↔ established check_ca5e1d356da0_27 x :=
  basis_iff check_ca5e1d356da0_27 x
example : tests check_ca5e1d356da0_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第十一条（节选）　公民、法人和其他组织发现有危险废物污染环境行为的，有权向市、区生态环境主管部门或者其他负有危险废物污染环境防治监督管理职责的部门进行举报；
条件权利行使
-/
def check_e7a45bffd17e_11 : Rule := ⟨.right, some "公民、法人和其他组织发现有危险废物污染环境行为的", none, "向市、区生态环境主管部门或者其他负有危险废物污染环境防治监督管理职责的部门进行举报"⟩
theorem rule_e7a45bffd17e_11 (x : Request) :
    basis check_e7a45bffd17e_11 x = .entitled ↔ established check_e7a45bffd17e_11 x :=
  basis_iff check_e7a45bffd17e_11 x
example : tests check_e7a45bffd17e_11 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第四十六条（节选）　有关检察机关、行政机关和社会组织可以依法向人民法院提起生态损害赔偿诉讼。
主体许可行为
-/
def check_e7a45bffd17e_46 : Rule := ⟨.may, none, some "有关检察机关、行政机关和社会组织", "依法向人民法院提起生态损害赔偿诉讼"⟩
theorem rule_e7a45bffd17e_46 (x : Request) :
    basis check_e7a45bffd17e_46 x = .allowed ↔ established check_e7a45bffd17e_46 x :=
  basis_iff check_e7a45bffd17e_46 x
example : tests check_e7a45bffd17e_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第十三条（节选）　人民政府、监察委员会、人民法院和人民检察院可以向本级人民代表大会常务委员会要求报告专项工作。
主体许可行为
-/
def check_40a96db71e92_13 : Rule := ⟨.may, none, some "人民政府、监察委员会、人民法院和人民检察院", "向本级人民代表大会常务委员会要求报告专项工作"⟩
theorem rule_40a96db71e92_13 (x : Request) :
    basis check_40a96db71e92_13 x = .allowed ↔ established check_40a96db71e92_13 x :=
  basis_iff check_40a96db71e92_13 x
example : tests check_40a96db71e92_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第八十五条（节选）　调查委员会可以聘请有关专家参加调查工作。
主体许可行为
-/
def check_40a96db71e92_85 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加调查工作"⟩
theorem rule_40a96db71e92_85 (x : Request) :
    basis check_40a96db71e92_85 x = .allowed ↔ established check_40a96db71e92_85 x :=
  basis_iff check_40a96db71e92_85 x
example : tests check_40a96db71e92_85 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第八十八条（节选）　常务委员会在本级人民代表大会闭会期间，可以决定撤销本级人民政府个别副市长、副区长的职务；
条件许可行为
-/
def check_40a96db71e92_88 : Rule := ⟨.may, some "常务委员会在本级人民代表大会闭会期间", none, "决定撤销本级人民政府个别副市长、副区长的职务"⟩
theorem rule_40a96db71e92_88 (x : Request) :
    basis check_40a96db71e92_88 x = .allowed ↔ established check_40a96db71e92_88 x :=
  basis_iff check_40a96db71e92_88 x
example : tests check_40a96db71e92_88 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第三十三条（节选）　本市各级人民代表大会常务委员会对规范性文件的主动审查工作结束后，备案审查工作机构可以通过备案审查信息平台向制定机关反馈审查结果。
条件许可行为
-/
def check_7b82e8237dfb_33 : Rule := ⟨.may, some "本市各级人民代表大会常务委员会对规范性文件的主动审查工作结束后", some "备案审查工作机构", "通过备案审查信息平台向制定机关反馈审查结果"⟩
theorem rule_7b82e8237dfb_33 (x : Request) :
    basis check_7b82e8237dfb_33 x = .allowed ↔ established check_7b82e8237dfb_33 x :=
  basis_iff check_7b82e8237dfb_33 x
example : tests check_7b82e8237dfb_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第十三条（节选）　市、区人民政府及有关部门发布突发事件预警、应急处置与救援等信息的，可以根据需要发布相关信息的外语版本。
条件许可行为
-/
def check_e7e0c051a5c6_13 : Rule := ⟨.may, some "市、区人民政府及有关部门发布突发事件预警、应急处置与救援等信息的", none, "根据需要发布相关信息的外语版本"⟩
theorem rule_e7e0c051a5c6_13 (x : Request) :
    basis check_e7e0c051a5c6_13 x = .allowed ↔ established check_e7e0c051a5c6_13 x :=
  basis_iff check_e7e0c051a5c6_13 x
example : tests check_e7e0c051a5c6_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第二十九条（节选）　本市各级人民政府及其有关部门可以根据实际情况组织实施土壤污染风险管控和修复。
主体许可行为
-/
def check_d51425112e1d_29 : Rule := ⟨.may, none, some "本市各级人民政府及其有关部门", "根据实际情况组织实施土壤污染风险管控和修复"⟩
theorem rule_d51425112e1d_29 (x : Request) :
    basis check_d51425112e1d_29 x = .allowed ↔ established check_d51425112e1d_29 x :=
  basis_iff check_d51425112e1d_29 x
example : tests check_d51425112e1d_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第十九条（节选）　地方金融组织可以将承诺情况向社会公示。
主体许可行为
-/
def check_29dd9e4fd8af_19 : Rule := ⟨.may, none, some "地方金融组织", "将承诺情况向社会公示"⟩
theorem rule_29dd9e4fd8af_19 (x : Request) :
    basis check_29dd9e4fd8af_19 x = .allowed ↔ established check_29dd9e4fd8af_19 x :=
  basis_iff check_29dd9e4fd8af_19 x
example : tests check_29dd9e4fd8af_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第二十三条（节选）　地方金融组织可以建立行业组织。
主体许可行为
-/
def check_29dd9e4fd8af_23 : Rule := ⟨.may, none, some "地方金融组织", "建立行业组织"⟩
theorem rule_29dd9e4fd8af_23 (x : Request) :
    basis check_29dd9e4fd8af_23 x = .allowed ↔ established check_29dd9e4fd8af_23 x :=
  basis_iff check_29dd9e4fd8af_23 x
example : tests check_29dd9e4fd8af_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第三十三条（节选）　市地方金融监督管理部门发现地方金融组织及其经营活动已经形成重大金融风险或者存在严重违法情形的，可以对其经营活动场所、设施、财物予以查封、扣押。
条件许可行为
-/
def check_29dd9e4fd8af_33 : Rule := ⟨.may, some "市地方金融监督管理部门发现地方金融组织及其经营活动已经形成重大金融风险或者存在严重违法情形的", none, "对其经营活动场所、设施、财物予以查封、扣押"⟩
theorem rule_29dd9e4fd8af_33 (x : Request) :
    basis check_29dd9e4fd8af_33 x = .allowed ↔ established check_29dd9e4fd8af_33 x :=
  basis_iff check_29dd9e4fd8af_33 x
example : tests check_29dd9e4fd8af_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第四十三条（节选）　建设工程竣工后，建设单位可以申请有关主管部门对建设工程实施竣工联合验收。
条件许可行为
-/
def check_6265f046b122_43 : Rule := ⟨.may, some "建设工程竣工后", some "建设单位", "申请有关主管部门对建设工程实施竣工联合验收"⟩
theorem rule_6265f046b122_43 (x : Request) :
    basis check_6265f046b122_43 x = .allowed ↔ established check_6265f046b122_43 x :=
  basis_iff check_6265f046b122_43 x
example : tests check_6265f046b122_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第八十条（节选）　当事人逾期不缴纳的，执法机关可以依法加处滞纳金。
条件许可行为
-/
def check_6265f046b122_80 : Rule := ⟨.may, some "当事人逾期不缴纳的", some "执法机关", "依法加处滞纳金"⟩
theorem rule_6265f046b122_80 (x : Request) :
    basis check_6265f046b122_80 x = .allowed ↔ established check_6265f046b122_80 x :=
  basis_iff check_6265f046b122_80 x
example : tests check_6265f046b122_80 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第二十四条（节选）　实施电线、电缆、水管、暖气、燃气管线等建筑物以内共有部分改造的，可以根据管理规约或者议事规则由业主依法表决确定。
条件许可行为
-/
def check_491eeed24ef3_24 : Rule := ⟨.may, some "实施电线、电缆、水管、暖气、燃气管线等建筑物以内共有部分改造的", none, "根据管理规约或者议事规则由业主依法表决确定"⟩
theorem rule_491eeed24ef3_24 (x : Request) :
    basis check_491eeed24ef3_24 x = .allowed ↔ established check_491eeed24ef3_24 x :=
  basis_iff check_491eeed24ef3_24 x
example : tests check_491eeed24ef3_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第二十六条（节选）　物业权利人拒不执行实施方案的，其他物业权利人、业主大会或者业主委员会可以依法向人民法院提起诉讼；
条件许可行为
-/
def check_491eeed24ef3_26 : Rule := ⟨.may, some "物业权利人拒不执行实施方案的", some "其他物业权利人、业主大会或者业主委员会", "依法向人民法院提起诉讼"⟩
theorem rule_491eeed24ef3_26 (x : Request) :
    basis check_491eeed24ef3_26 x = .allowed ↔ established check_491eeed24ef3_26 x :=
  basis_iff check_491eeed24ef3_26 x
example : tests check_491eeed24ef3_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第二十七条（节选）　调解不成的，区城市更新主管部门可以依申请作出更新决定。
条件许可行为
-/
def check_491eeed24ef3_27 : Rule := ⟨.may, some "调解不成的", some "区城市更新主管部门", "依申请作出更新决定"⟩
theorem rule_491eeed24ef3_27 (x : Request) :
    basis check_491eeed24ef3_27 x = .allowed ↔ established check_491eeed24ef3_27 x :=
  basis_iff check_491eeed24ef3_27 x
example : tests check_491eeed24ef3_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第二十八条（节选）　城市更新项目范围内物业权利人腾退协议签约比例达到百分之九十五以上的，实施主体与未签约物业权利人可以向区人民政府申请调解。
条件许可行为
-/
def check_491eeed24ef3_28 : Rule := ⟨.may, some "城市更新项目范围内物业权利人腾退协议签约比例达到百分之九十五以上的", some "实施主体与未签约物业权利人", "向区人民政府申请调解"⟩
theorem rule_491eeed24ef3_28 (x : Request) :
    basis check_491eeed24ef3_28 x = .allowed ↔ established check_491eeed24ef3_28 x :=
  basis_iff check_491eeed24ef3_28 x
example : tests check_491eeed24ef3_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第三十条（节选）　实施主体完成直管公房申请式退租和恢复性修建后，可以获得经营房屋的权利。
条件许可行为
-/
def check_491eeed24ef3_30 : Rule := ⟨.may, some "实施主体完成直管公房申请式退租和恢复性修建后", none, "获得经营房屋的权利"⟩
theorem rule_491eeed24ef3_30 (x : Request) :
    basis check_491eeed24ef3_30 x = .allowed ↔ established check_491eeed24ef3_30 x :=
  basis_iff check_491eeed24ef3_30 x
example : tests check_491eeed24ef3_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第三十五条（节选）　没有能力更新的，可以向区人民政府申请收购建筑物、退回土地。
条件许可行为
-/
def check_491eeed24ef3_35 : Rule := ⟨.may, some "没有能力更新的", none, "向区人民政府申请收购建筑物、退回土地"⟩
theorem rule_491eeed24ef3_35 (x : Request) :
    basis check_491eeed24ef3_35 x = .allowed ↔ established check_491eeed24ef3_35 x :=
  basis_iff check_491eeed24ef3_35 x
example : tests check_491eeed24ef3_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第三十七条（节选）　企业可以通过提供专业化物业服务等方式运营公共空间。
主体许可行为
-/
def check_491eeed24ef3_37 : Rule := ⟨.may, none, some "企业", "通过提供专业化物业服务等方式运营公共空间"⟩
theorem rule_491eeed24ef3_37 (x : Request) :
    basis check_491eeed24ef3_37 x = .allowed ↔ established check_491eeed24ef3_37 x :=
  basis_iff check_491eeed24ef3_37 x
example : tests check_491eeed24ef3_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第三十六条（节选）　外商投资企业可以依法成立和自愿参加商会、协会。
主体许可行为
-/
def check_2139762f0f55_36 : Rule := ⟨.may, none, some "外商投资企业", "依法成立和自愿参加商会、协会"⟩
theorem rule_2139762f0f55_36 (x : Request) :
    basis check_2139762f0f55_36 x = .allowed ↔ established check_2139762f0f55_36 x :=
  basis_iff check_2139762f0f55_36 x
example : tests check_2139762f0f55_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第十七条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_c2c574d595ee_17 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_c2c574d595ee_17 (x : Request) :
    basis check_c2c574d595ee_17 x = .allowed ↔ established check_c2c574d595ee_17 x :=
  basis_iff check_c2c574d595ee_17 x
example : tests check_c2c574d595ee_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第十八条（节选）　代表在审议议案和报告时，可以向本级有关国家机关提出询问。
条件许可行为
-/
def check_c2c574d595ee_18 : Rule := ⟨.may, some "代表在审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_c2c574d595ee_18 (x : Request) :
    basis check_c2c574d595ee_18 x = .allowed ↔ established check_c2c574d595ee_18 x :=
  basis_iff check_c2c574d595ee_18 x
example : tests check_c2c574d595ee_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第二十四条（节选）　代表可以参加一个或者多个代表小组。
主体许可行为
-/
def check_c2c574d595ee_24 : Rule := ⟨.may, none, some "代表", "参加一个或者多个代表小组"⟩
theorem rule_c2c574d595ee_24 (x : Request) :
    basis check_c2c574d595ee_24 x = .allowed ↔ established check_c2c574d595ee_24 x :=
  basis_iff check_c2c574d595ee_24 x
example : tests check_c2c574d595ee_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第二十六条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_c2c574d595ee_26 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_c2c574d595ee_26 (x : Request) :
    basis check_c2c574d595ee_26 x = .allowed ↔ established check_c2c574d595ee_26 x :=
  basis_iff check_c2c574d595ee_26 x
example : tests check_c2c574d595ee_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第二十九条（节选）　区人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_c2c574d595ee_29 : Rule := ⟨.may, none, some "区人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_c2c574d595ee_29 (x : Request) :
    basis check_c2c574d595ee_29 x = .allowed ↔ established check_c2c574d595ee_29 x :=
  basis_iff check_c2c574d595ee_29 x
example : tests check_c2c574d595ee_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第二十五条（节选）　公安机关对于利用民用无人驾驶航空器实施违反飞行管理规定、扰乱公共秩序或者危及公共安全行为的，可以依法采取必要技术防控、扣押有关物品、责令停止飞行、查封违法活动场所等紧急处置措施。
条件许可行为
-/
def check_51829f9577e9_25 : Rule := ⟨.may, some "公安机关对于利用民用无人驾驶航空器实施违反飞行管理规定、扰乱公共秩序或者危及公共安全行为的", none, "依法采取必要技术防控、扣押有关物品、责令停止飞行、查封违法活动场所等紧急处置措施"⟩
theorem rule_51829f9577e9_25 (x : Request) :
    basis check_51829f9577e9_25 x = .allowed ↔ established check_51829f9577e9_25 x :=
  basis_iff check_51829f9577e9_25 x
example : tests check_51829f9577e9_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第十一条（节选）　妇女和妇女组织有权向有关国家机关提出妇女权益保障方面的意见和建议。
主体权利行使
-/
def check_608c67bfe4b5_11 : Rule := ⟨.right, none, some "妇女和妇女组织", "向有关国家机关提出妇女权益保障方面的意见和建议"⟩
theorem rule_608c67bfe4b5_11 (x : Request) :
    basis check_608c67bfe4b5_11 x = .entitled ↔ established check_608c67bfe4b5_11 x :=
  basis_iff check_608c67bfe4b5_11 x
example : tests check_608c67bfe4b5_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第四十一条（节选）　妇女在权益受到侵害时，可以向妇女组织投诉。
条件许可行为
-/
def check_608c67bfe4b5_41 : Rule := ⟨.may, some "妇女在权益受到侵害时", none, "向妇女组织投诉"⟩
theorem rule_608c67bfe4b5_41 (x : Request) :
    basis check_608c67bfe4b5_41 x = .allowed ↔ established check_608c67bfe4b5_41 x :=
  basis_iff check_608c67bfe4b5_41 x
example : tests check_608c67bfe4b5_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第十条（节选）　租赁合同终止时，出租人有权收回出租房屋。
条件权利行使
-/
def check_5a30ec14cc75_10 : Rule := ⟨.right, some "租赁合同终止时", some "出租人", "收回出租房屋"⟩
theorem rule_5a30ec14cc75_10 (x : Request) :
    basis check_5a30ec14cc75_10 x = .entitled ↔ established check_5a30ec14cc75_10 x :=
  basis_iff check_5a30ec14cc75_10 x
example : tests check_5a30ec14cc75_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第二十三条（节选）　当事人对医疗保健机构出具的婚前医学检查结果、遗传病诊断、产前诊断持有异议的，可以向所在地母婴保健医学技术鉴定委员会申请鉴定。
条件许可行为
-/
def check_2d953da17fac_23 : Rule := ⟨.may, some "当事人对医疗保健机构出具的婚前医学检查结果、遗传病诊断、产前诊断持有异议的", none, "向所在地母婴保健医学技术鉴定委员会申请鉴定"⟩
theorem rule_2d953da17fac_23 (x : Request) :
    basis check_2d953da17fac_23 x = .allowed ↔ established check_2d953da17fac_23 x :=
  basis_iff check_2d953da17fac_23 x
example : tests check_2d953da17fac_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第三十八条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_2d953da17fac_38 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_2d953da17fac_38 (x : Request) :
    basis check_2d953da17fac_38 x = .allowed ↔ established check_2d953da17fac_38 x :=
  basis_iff check_2d953da17fac_38 x
example : tests check_2d953da17fac_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第二十三条（节选）　对仲裁结果有异议的，可以到法院提起诉讼。
条件许可行为
-/
def check_637859406bb9_23 : Rule := ⟨.may, some "对仲裁结果有异议的", none, "到法院提起诉讼"⟩
theorem rule_637859406bb9_23 (x : Request) :
    basis check_637859406bb9_23 x = .allowed ↔ established check_637859406bb9_23 x :=
  basis_iff check_637859406bb9_23 x
example : tests check_637859406bb9_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第十三条（节选）　有关行政部门和消费者协会可以在交易场所、公共场所或者通过其他途径公布监督投诉机构的电话、地址。
主体许可行为
-/
def check_6a7f1ac0321c_13 : Rule := ⟨.may, none, some "有关行政部门和消费者协会", "在交易场所、公共场所或者通过其他途径公布监督投诉机构的电话、地址"⟩
theorem rule_6a7f1ac0321c_13 (x : Request) :
    basis check_6a7f1ac0321c_13 x = .allowed ↔ established check_6a7f1ac0321c_13 x :=
  basis_iff check_6a7f1ac0321c_13 x
example : tests check_6a7f1ac0321c_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第二十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_6a7f1ac0321c_24 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_6a7f1ac0321c_24 (x : Request) :
    basis check_6a7f1ac0321c_24 x = .allowed ↔ established check_6a7f1ac0321c_24 x :=
  basis_iff check_6a7f1ac0321c_24 x
example : tests check_6a7f1ac0321c_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第十四条（节选）　高等职业学校可以从普通高中毕业生、中等职业学校毕业生和具有同等学历的在职人员中招生。
主体许可行为
-/
def check_27499f068498_14 : Rule := ⟨.may, none, some "高等职业学校", "从普通高中毕业生、中等职业学校毕业生和具有同等学历的在职人员中招生"⟩
theorem rule_27499f068498_14 (x : Request) :
    basis check_27499f068498_14 x = .allowed ↔ established check_27499f068498_14 x :=
  basis_iff check_27499f068498_14 x
example : tests check_27499f068498_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第二十四条（节选）　职业学校和职业培训机构可以对接受职业教育的学生收取学费。
主体许可行为
-/
def check_27499f068498_24 : Rule := ⟨.may, none, some "职业学校和职业培训机构", "对接受职业教育的学生收取学费"⟩
theorem rule_27499f068498_24 (x : Request) :
    basis check_27499f068498_24 x = .allowed ↔ established check_27499f068498_24 x :=
  basis_iff check_27499f068498_24 x
example : tests check_27499f068498_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第十九条（节选）　政府部门可以委托行业协会、节能服务机构开展节能宣传培训、信息咨询和技术推广等工作。
主体许可行为
-/
def check_5f0023bddd78_19 : Rule := ⟨.may, none, some "政府部门", "委托行业协会、节能服务机构开展节能宣传培训、信息咨询和技术推广等工作"⟩
theorem rule_5f0023bddd78_19 (x : Request) :
    basis check_5f0023bddd78_19 x = .allowed ↔ established check_5f0023bddd78_19 x :=
  basis_iff check_5f0023bddd78_19 x
example : tests check_5f0023bddd78_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第三十条（节选）　审计机关有权检查被审计单位管理财政收支、财务收支和相关业务的信息系统。
主体权利行使
-/
def check_acffbde165ae_30 : Rule := ⟨.right, none, some "审计机关", "检查被审计单位管理财政收支、财务收支和相关业务的信息系统"⟩
theorem rule_acffbde165ae_30 (x : Request) :
    basis check_acffbde165ae_30 x = .entitled ↔ established check_acffbde165ae_30 x :=
  basis_iff check_acffbde165ae_30 x
example : tests check_acffbde165ae_30 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第五十七条（节选）　任何单位和个人发现擅自变动的，可以向住房城乡建设行政主管部门举报。
条件许可行为
-/
def check_635dcb8af2d1_57 : Rule := ⟨.may, some "任何单位和个人发现擅自变动的", none, "向住房城乡建设行政主管部门举报"⟩
theorem rule_635dcb8af2d1_57 (x : Request) :
    basis check_635dcb8af2d1_57 x = .allowed ↔ established check_635dcb8af2d1_57 x :=
  basis_iff check_635dcb8af2d1_57 x
example : tests check_635dcb8af2d1_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第十六条（节选）　志愿服务组织可以采取社会团体、社会服务机构、基金会等组织形式。
主体许可行为
-/
def check_1c2eccfbe339_16 : Rule := ⟨.may, none, some "志愿服务组织", "采取社会团体、社会服务机构、基金会等组织形式"⟩
theorem rule_1c2eccfbe339_16 (x : Request) :
    basis check_1c2eccfbe339_16 x = .allowed ↔ established check_1c2eccfbe339_16 x :=
  basis_iff check_1c2eccfbe339_16 x
example : tests check_1c2eccfbe339_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第三十七条（节选）　志愿服务组织可以对符合表彰规定的志愿者颁发志愿服务荣誉证书。
主体许可行为
-/
def check_1c2eccfbe339_37 : Rule := ⟨.may, none, some "志愿服务组织", "对符合表彰规定的志愿者颁发志愿服务荣誉证书"⟩
theorem rule_1c2eccfbe339_37 (x : Request) :
    basis check_1c2eccfbe339_37 x = .allowed ↔ established check_1c2eccfbe339_37 x :=
  basis_iff check_1c2eccfbe339_37 x
example : tests check_1c2eccfbe339_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第三十八条（节选）　有良好志愿服务记录的志愿者有需要时，有权优先获得志愿服务组织和其他志愿者提供的服务。
条件权利行使
-/
def check_1c2eccfbe339_38 : Rule := ⟨.right, some "有良好志愿服务记录的志愿者有需要时", none, "优先获得志愿服务组织和其他志愿者提供的服务"⟩
theorem rule_1c2eccfbe339_38 (x : Request) :
    basis check_1c2eccfbe339_38 x = .entitled ↔ established check_1c2eccfbe339_38 x :=
  basis_iff check_1c2eccfbe339_38 x
example : tests check_1c2eccfbe339_38 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第二十三条（节选）　房屋建筑使用安全责任人可以向城市建设档案馆、建设单位、物业服务企业查询房屋建筑承重结构、设计使用年限、楼（屋）面最大荷载等信息。
主体许可行为
-/
def check_0358d2cfdd3e_23 : Rule := ⟨.may, none, some "房屋建筑使用安全责任人", "向城市建设档案馆、建设单位、物业服务企业查询房屋建筑承重结构、设计使用年限、楼（屋）面最大荷载等信息"⟩
theorem rule_0358d2cfdd3e_23 (x : Request) :
    basis check_0358d2cfdd3e_23 x = .allowed ↔ established check_0358d2cfdd3e_23 x :=
  basis_iff check_0358d2cfdd3e_23 x
example : tests check_0358d2cfdd3e_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第二十六条（节选）　住房城乡建设或者房屋主管部门、有关行业主管部门可以根据需要对特定行业领域、结构类型、建设年代等的房屋建筑结构安全开展专项排查。
主体许可行为
-/
def check_0358d2cfdd3e_26 : Rule := ⟨.may, none, some "住房城乡建设或者房屋主管部门、有关行业主管部门", "根据需要对特定行业领域、结构类型、建设年代等的房屋建筑结构安全开展专项排查"⟩
theorem rule_0358d2cfdd3e_26 (x : Request) :
    basis check_0358d2cfdd3e_26 x = .allowed ↔ established check_0358d2cfdd3e_26 x :=
  basis_iff check_0358d2cfdd3e_26 x
example : tests check_0358d2cfdd3e_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第三十八条（节选）　合同没有约定仲裁条款或者事后没有达成仲裁协议的，当事人可以向人民法院提起民事诉讼。
条件许可行为
-/
def check_c045ca4c6261_38 : Rule := ⟨.may, some "合同没有约定仲裁条款或者事后没有达成仲裁协议的", some "当事人", "向人民法院提起民事诉讼"⟩
theorem rule_c045ca4c6261_38 (x : Request) :
    basis check_c045ca4c6261_38 x = .allowed ↔ established check_c045ca4c6261_38 x :=
  basis_iff check_c045ca4c6261_38 x
example : tests check_c045ca4c6261_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第十二条（节选）　招标人可以委托招标代理机构办理招标事宜或者依法自行办理招标事宜。
主体许可行为
-/
def check_2acedd4bc502_12 : Rule := ⟨.may, none, some "招标人", "委托招标代理机构办理招标事宜或者依法自行办理招标事宜"⟩
theorem rule_2acedd4bc502_12 (x : Request) :
    basis check_2acedd4bc502_12 x = .allowed ↔ established check_2acedd4bc502_12 x :=
  basis_iff check_2acedd4bc502_12 x
example : tests check_2acedd4bc502_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第四十五条（节选）　单位和个人有权查询违法行为处理结果记录。
主体权利行使
-/
def check_2acedd4bc502_45 : Rule := ⟨.right, none, some "单位和个人", "查询违法行为处理结果记录"⟩
theorem rule_2acedd4bc502_45 (x : Request) :
    basis check_2acedd4bc502_45 x = .entitled ↔ established check_2acedd4bc502_45 x :=
  basis_iff check_2acedd4bc502_45 x
example : tests check_2acedd4bc502_45 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第十八条（节选）　单位和个人可以通过公共数据开放平台获取公共数据。
主体许可行为
-/
def check_38d40b066a52_18 : Rule := ⟨.may, none, some "单位和个人", "通过公共数据开放平台获取公共数据"⟩
theorem rule_38d40b066a52_18 (x : Request) :
    basis check_38d40b066a52_18 x = .allowed ↔ established check_38d40b066a52_18 x :=
  basis_iff check_38d40b066a52_18 x
example : tests check_38d40b066a52_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第十五条（节选）　市、区人民政府可以采取财政补贴等措施予以扶持。
主体许可行为
-/
def check_79c697495497_15 : Rule := ⟨.may, none, some "市、区人民政府", "采取财政补贴等措施予以扶持"⟩
theorem rule_79c697495497_15 (x : Request) :
    basis check_79c697495497_15 x = .allowed ↔ established check_79c697495497_15 x :=
  basis_iff check_79c697495497_15 x
example : tests check_79c697495497_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第二十六条（节选）　拒不改正的，可以强制执行。
条件许可行为
-/
def check_fcc798a40ffb_26 : Rule := ⟨.may, some "拒不改正的", none, "强制执行"⟩
theorem rule_fcc798a40ffb_26 (x : Request) :
    basis check_fcc798a40ffb_26 x = .allowed ↔ established check_fcc798a40ffb_26 x :=
  basis_iff check_fcc798a40ffb_26 x
example : tests check_fcc798a40ffb_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_fcc798a40ffb_37 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者向人民法院提起诉讼"⟩
theorem rule_fcc798a40ffb_37 (x : Request) :
    basis check_fcc798a40ffb_37 x = .allowed ↔ established check_fcc798a40ffb_37 x :=
  basis_iff check_fcc798a40ffb_37 x
example : tests check_fcc798a40ffb_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第三十四条（节选）　对情节严重的，可以向社会公布。
条件许可行为
-/
def check_59c897e1fced_34 : Rule := ⟨.may, some "对情节严重的", none, "向社会公布"⟩
theorem rule_59c897e1fced_34 (x : Request) :
    basis check_59c897e1fced_34 x = .allowed ↔ established check_59c897e1fced_34 x :=
  basis_iff check_59c897e1fced_34 x
example : tests check_59c897e1fced_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第九十二条（节选）　因损害赔偿责任和赔偿金额发生纠纷的，当事人可以请求市、区生态环境部门进行调解；
条件许可行为
-/
def check_c07088b7d566_92 : Rule := ⟨.may, some "因损害赔偿责任和赔偿金额发生纠纷的", some "当事人", "请求市、区生态环境部门进行调解"⟩
theorem rule_c07088b7d566_92 (x : Request) :
    basis check_c07088b7d566_92 x = .allowed ↔ established check_c07088b7d566_92 x :=
  basis_iff check_c07088b7d566_92 x
example : tests check_c07088b7d566_92 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第六条（节选）　社会团体、事业单位等社会组织可以利用自身资源为经济困难的公民提供法律援助。
主体许可行为
-/
def check_6e07009da71d_6 : Rule := ⟨.may, none, some "社会团体、事业单位等社会组织", "利用自身资源为经济困难的公民提供法律援助"⟩
theorem rule_6e07009da71d_6 (x : Request) :
    basis check_6e07009da71d_6 x = .allowed ↔ established check_6e07009da71d_6 x :=
  basis_iff check_6e07009da71d_6 x
example : tests check_6e07009da71d_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第二十三条（节选）　申请人可以撤回法律援助申请。
主体许可行为
-/
def check_6e07009da71d_23 : Rule := ⟨.may, none, some "申请人", "撤回法律援助申请"⟩
theorem rule_6e07009da71d_23 (x : Request) :
    basis check_6e07009da71d_23 x = .allowed ↔ established check_6e07009da71d_23 x :=
  basis_iff check_6e07009da71d_23 x
example : tests check_6e07009da71d_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第六十二条（节选）　消防监管部门的工作人员可以担任学校的兼职消防辅导员。
主体许可行为
-/
def check_e9ae54ac125c_62 : Rule := ⟨.may, none, some "消防监管部门的工作人员", "担任学校的兼职消防辅导员"⟩
theorem rule_e9ae54ac125c_62 (x : Request) :
    basis check_e9ae54ac125c_62 x = .allowed ↔ established check_e9ae54ac125c_62 x :=
  basis_iff check_e9ae54ac125c_62 x
example : tests check_e9ae54ac125c_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第七十三条（节选）　消防车在执行火灾扑救和应急救援任务时，可以使用警报器、标志灯具；
条件许可行为
-/
def check_e9ae54ac125c_73 : Rule := ⟨.may, some "消防车在执行火灾扑救和应急救援任务时", none, "使用警报器、标志灯具"⟩
theorem rule_e9ae54ac125c_73 (x : Request) :
    basis check_e9ae54ac125c_73 x = .allowed ↔ established check_e9ae54ac125c_73 x :=
  basis_iff check_e9ae54ac125c_73 x
example : tests check_e9ae54ac125c_73 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第四十二条（节选）　当事人逾期不恢复原状或者逾期不补建的，湿地保护管理部门可以依法实施代履行。
条件许可行为
-/
def check_89753a224609_42 : Rule := ⟨.may, some "当事人逾期不恢复原状或者逾期不补建的", some "湿地保护管理部门", "依法实施代履行"⟩
theorem rule_89753a224609_42 (x : Request) :
    basis check_89753a224609_42 x = .allowed ↔ established check_89753a224609_42 x :=
  basis_iff check_89753a224609_42 x
example : tests check_89753a224609_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第十三条（节选）　业主、物业使用人、物业服务人因物业管理事项需要法律咨询的，可以向公共法律服务机构咨询；
条件许可行为
-/
def check_f6387d871123_13 : Rule := ⟨.may, some "业主、物业使用人、物业服务人因物业管理事项需要法律咨询的", none, "向公共法律服务机构咨询"⟩
theorem rule_f6387d871123_13 (x : Request) :
    basis check_f6387d871123_13 x = .allowed ↔ established check_f6387d871123_13 x :=
  basis_iff check_f6387d871123_13 x
example : tests check_f6387d871123_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第二十九条（节选）　业主可以成立业主大会。
主体许可行为
-/
def check_f6387d871123_29 : Rule := ⟨.may, none, some "业主", "成立业主大会"⟩
theorem rule_f6387d871123_29 (x : Request) :
    basis check_f6387d871123_29 x = .allowed ↔ established check_f6387d871123_29 x :=
  basis_iff check_f6387d871123_29 x
example : tests check_f6387d871123_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第三十六条（节选）　业主委员会未按照规定召集业主大会会议的，业主可以请求物业所在地的街道办事处、乡镇人民政府责令限期召集；
条件许可行为
-/
def check_f6387d871123_36 : Rule := ⟨.may, some "业主委员会未按照规定召集业主大会会议的", some "业主", "请求物业所在地的街道办事处、乡镇人民政府责令限期召集"⟩
theorem rule_f6387d871123_36 (x : Request) :
    basis check_f6387d871123_36 x = .allowed ↔ established check_f6387d871123_36 x :=
  basis_iff check_f6387d871123_36 x
example : tests check_f6387d871123_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第九条（节选）　任何单位和个人有权依法获取生态涵养区相关信息；
主体权利行使
-/
def check_3c0366df0d92_9 : Rule := ⟨.right, none, some "任何单位和个人", "依法获取生态涵养区相关信息"⟩
theorem rule_3c0366df0d92_9 (x : Request) :
    basis check_3c0366df0d92_9 x = .entitled ↔ established check_3c0366df0d92_9 x :=
  basis_iff check_3c0366df0d92_9 x
example : tests check_3c0366df0d92_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第二十四条（节选）　有关区人民政府可以统筹使用补偿资金。
主体许可行为
-/
def check_3c0366df0d92_24 : Rule := ⟨.may, none, some "有关区人民政府", "统筹使用补偿资金"⟩
theorem rule_3c0366df0d92_24 (x : Request) :
    basis check_3c0366df0d92_24 x = .allowed ↔ established check_3c0366df0d92_24 x :=
  basis_iff check_3c0366df0d92_24 x
example : tests check_3c0366df0d92_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第二十二条（节选）　任何单位或者个人有权向知识产权保护管理部门投诉、举报知识产权侵权违法行为。
主体权利行使
-/
def check_37cf4ece56e5_22 : Rule := ⟨.right, none, some "任何单位或者个人", "向知识产权保护管理部门投诉、举报知识产权侵权违法行为"⟩
theorem rule_37cf4ece56e5_22 (x : Request) :
    basis check_37cf4ece56e5_22 x = .entitled ↔ established check_37cf4ece56e5_22 x :=
  basis_iff check_37cf4ece56e5_22 x
example : tests check_37cf4ece56e5_22 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第四十九条（节选）　当事人可以就专利侵权纠纷依法向知识产权部门申请行政裁决。
主体许可行为
-/
def check_37cf4ece56e5_49 : Rule := ⟨.may, none, some "当事人", "就专利侵权纠纷依法向知识产权部门申请行政裁决"⟩
theorem rule_37cf4ece56e5_49 (x : Request) :
    basis check_37cf4ece56e5_49 x = .allowed ↔ established check_37cf4ece56e5_49 x :=
  basis_iff check_37cf4ece56e5_49 x
example : tests check_37cf4ece56e5_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第五十条（节选）　当事人可以就知识产权纠纷依法向知识产权保护管理部门申请调解。
主体许可行为
-/
def check_37cf4ece56e5_50 : Rule := ⟨.may, none, some "当事人", "就知识产权纠纷依法向知识产权保护管理部门申请调解"⟩
theorem rule_37cf4ece56e5_50 (x : Request) :
    basis check_37cf4ece56e5_50 x = .allowed ↔ established check_37cf4ece56e5_50 x :=
  basis_iff check_37cf4ece56e5_50 x
example : tests check_37cf4ece56e5_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第九条（节选）　任何单位和个人有权举报违反种子法律法规的行为。
主体权利行使
-/
def check_ea7d5f1b9db0_9 : Rule := ⟨.right, none, some "任何单位和个人", "举报违反种子法律法规的行为"⟩
theorem rule_ea7d5f1b9db0_9 (x : Request) :
    basis check_ea7d5f1b9db0_9 x = .entitled ↔ established check_ea7d5f1b9db0_9 x :=
  basis_iff check_ea7d5f1b9db0_9 x
example : tests check_ea7d5f1b9db0_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第二十三条（节选）　取得植物新品种权或者育种方法发明专利权的品种得到推广应用的，育种者、权利人有权依法获得相应的经济利益。
条件权利行使
-/
def check_ea7d5f1b9db0_23 : Rule := ⟨.right, some "取得植物新品种权或者育种方法发明专利权的品种得到推广应用的", some "育种者、权利人", "依法获得相应的经济利益"⟩
theorem rule_ea7d5f1b9db0_23 (x : Request) :
    basis check_ea7d5f1b9db0_23 x = .entitled ↔ established check_ea7d5f1b9db0_23 x :=
  basis_iff check_ea7d5f1b9db0_23 x
example : tests check_ea7d5f1b9db0_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第五十四条（节选）　市园林绿化部门可以在国务院林业主管部门确定的主要林木之外依法确定其他八种以下的主要林木。
主体许可行为
-/
def check_ea7d5f1b9db0_54 : Rule := ⟨.may, none, some "市园林绿化部门", "在国务院林业主管部门确定的主要林木之外依法确定其他八种以下的主要林木"⟩
theorem rule_ea7d5f1b9db0_54 (x : Request) :
    basis check_ea7d5f1b9db0_54 x = .allowed ↔ established check_ea7d5f1b9db0_54 x :=
  basis_iff check_ea7d5f1b9db0_54 x
example : tests check_ea7d5f1b9db0_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第二十七条（节选）　任何单位和个人有权向人民政府及其有关部门报告突发公共卫生事件隐患。
主体权利行使
-/
def check_d0d3c410d074_27 : Rule := ⟨.right, none, some "任何单位和个人", "向人民政府及其有关部门报告突发公共卫生事件隐患"⟩
theorem rule_d0d3c410d074_27 (x : Request) :
    basis check_d0d3c410d074_27 x = .entitled ↔ established check_d0d3c410d074_27 x :=
  basis_iff check_d0d3c410d074_27 x
example : tests check_d0d3c410d074_27 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第五十条（节选）　任何单位和个人有权劝阻、制止不配合应对措施、妨害突发公共卫生事件应急处置的行为。
主体权利行使
-/
def check_d0d3c410d074_50 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻、制止不配合应对措施、妨害突发公共卫生事件应急处置的行为"⟩
theorem rule_d0d3c410d074_50 (x : Request) :
    basis check_d0d3c410d074_50 x = .entitled ↔ established check_d0d3c410d074_50 x :=
  basis_iff check_d0d3c410d074_50 x
example : tests check_d0d3c410d074_50 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第二十二条（节选）　园林绿化部门可以组织专家对设计方案进行论证并提出意见。
主体许可行为
-/
def check_0073d439641f_22 : Rule := ⟨.may, none, some "园林绿化部门", "组织专家对设计方案进行论证并提出意见"⟩
theorem rule_0073d439641f_22 (x : Request) :
    basis check_0073d439641f_22 x = .allowed ↔ established check_0073d439641f_22 x :=
  basis_iff check_0073d439641f_22 x
example : tests check_0073d439641f_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第三十三条（节选）　单位和个人可以通过植树造林、认建认养树木绿地、购买碳汇、参与绿化宣传咨询等多种形式履行植树义务。
主体许可行为
-/
def check_0073d439641f_33 : Rule := ⟨.may, none, some "单位和个人", "通过植树造林、认建认养树木绿地、购买碳汇、参与绿化宣传咨询等多种形式履行植树义务"⟩
theorem rule_0073d439641f_33 (x : Request) :
    basis check_0073d439641f_33 x = .allowed ↔ established check_0073d439641f_33 x :=
  basis_iff check_0073d439641f_33 x
example : tests check_0073d439641f_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第三十六条（节选）　单位因特殊原因无法完成义务植树任务的，可以向所在区绿化委员会提出协助完成义务植树任务的申请。
条件许可行为
-/
def check_0073d439641f_36 : Rule := ⟨.may, some "单位因特殊原因无法完成义务植树任务的", none, "向所在区绿化委员会提出协助完成义务植树任务的申请"⟩
theorem rule_0073d439641f_36 (x : Request) :
    basis check_0073d439641f_36 x = .allowed ↔ established check_0073d439641f_36 x :=
  basis_iff check_0073d439641f_36 x
example : tests check_0073d439641f_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第四十条（节选）　逾期不改的，乡、镇人民政府、街道办事处或者赡养人所在单位可以支持被赡养人或者其代理人依法向人民法院提起诉讼。
条件许可行为
-/
def check_e5aafec255f5_40 : Rule := ⟨.may, some "逾期不改的", some "乡、镇人民政府、街道办事处或者赡养人所在单位", "支持被赡养人或者其代理人依法向人民法院提起诉讼"⟩
theorem rule_e5aafec255f5_40 (x : Request) :
    basis check_e5aafec255f5_40 x = .allowed ↔ established check_e5aafec255f5_40 x :=
  basis_iff check_e5aafec255f5_40 x
example : tests check_e5aafec255f5_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第二十四条（节选）　自动驾驶汽车相关企业需要在本市测试自动驾驶功能的，可以申请开展道路测试活动。
条件许可行为
-/
def check_ef82b6b0f7fb_24 : Rule := ⟨.may, some "自动驾驶汽车相关企业需要在本市测试自动驾驶功能的", none, "申请开展道路测试活动"⟩
theorem rule_ef82b6b0f7fb_24 (x : Request) :
    basis check_ef82b6b0f7fb_24 x = .allowed ↔ established check_ef82b6b0f7fb_24 x :=
  basis_iff check_ef82b6b0f7fb_24 x
example : tests check_ef82b6b0f7fb_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第五十七条（节选）　对严重浪费用水的，可以通过媒体曝光。
条件许可行为
-/
def check_a06122e15e49_57 : Rule := ⟨.may, some "对严重浪费用水的", none, "通过媒体曝光"⟩
theorem rule_a06122e15e49_57 (x : Request) :
    basis check_a06122e15e49_57 x = .allowed ↔ established check_a06122e15e49_57 x :=
  basis_iff check_a06122e15e49_57 x
example : tests check_a06122e15e49_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第五十三条（节选）　道路运输管理机构对无正当理由逾期未接受处理且经公告三个月后仍不接受处理的，可以对暂扣的车辆和机具设备采取措施依法处理。
条件许可行为
-/
def check_80728dd05c7f_53 : Rule := ⟨.may, some "道路运输管理机构对无正当理由逾期未接受处理且经公告三个月后仍不接受处理的", none, "对暂扣的车辆和机具设备采取措施依法处理"⟩
theorem rule_80728dd05c7f_53 (x : Request) :
    basis check_80728dd05c7f_53 x = .allowed ↔ established check_80728dd05c7f_53 x :=
  basis_iff check_80728dd05c7f_53 x
example : tests check_80728dd05c7f_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第六十四条（节选）　逾期未改正的，道路运输管理机构可以责令存在安全隐患的场所、车辆或者其他设施、设备停止使用；
条件许可行为
-/
def check_80728dd05c7f_64 : Rule := ⟨.may, some "逾期未改正的", some "道路运输管理机构", "责令存在安全隐患的场所、车辆或者其他设施、设备停止使用"⟩
theorem rule_80728dd05c7f_64 (x : Request) :
    basis check_80728dd05c7f_64 x = .allowed ↔ established check_80728dd05c7f_64 x :=
  basis_iff check_80728dd05c7f_64 x
example : tests check_80728dd05c7f_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第四十六条（节选）　单位和个人可以通过志愿者组织参与医疗急救志愿服务活动。
主体许可行为
-/
def check_07bdbb0617bb_46 : Rule := ⟨.may, none, some "单位和个人", "通过志愿者组织参与医疗急救志愿服务活动"⟩
theorem rule_07bdbb0617bb_46 (x : Request) :
    basis check_07bdbb0617bb_46 x = .allowed ↔ established check_07bdbb0617bb_46 x :=
  basis_iff check_07bdbb0617bb_46 x
example : tests check_07bdbb0617bb_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第九条（节选）　销售的电动自行车不在产品目录内的，消费者可以要求退货或者更换。
条件许可行为
-/
def check_3b6d4c5db074_9 : Rule := ⟨.may, some "销售的电动自行车不在产品目录内的", some "消费者", "要求退货或者更换"⟩
theorem rule_3b6d4c5db074_9 (x : Request) :
    basis check_3b6d4c5db074_9 x = .allowed ↔ established check_3b6d4c5db074_9 x :=
  basis_iff check_3b6d4c5db074_9 x
example : tests check_3b6d4c5db074_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第十八条（节选）　公民、法人和其他组织可以向市、区文化和旅游主管部门提出列入代表性项目名录的项目建议。
主体许可行为
-/
def check_b5d83e6244aa_18 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向市、区文化和旅游主管部门提出列入代表性项目名录的项目建议"⟩
theorem rule_b5d83e6244aa_18 (x : Request) :
    basis check_b5d83e6244aa_18 x = .allowed ↔ established check_b5d83e6244aa_18 x :=
  basis_iff check_b5d83e6244aa_18 x
example : tests check_b5d83e6244aa_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第二十四条（节选）　市人民政府可以在开发区周边设立配套协作区。
主体许可行为
-/
def check_a4db9d566f2a_24 : Rule := ⟨.may, none, some "市人民政府", "在开发区周边设立配套协作区"⟩
theorem rule_a4db9d566f2a_24 (x : Request) :
    basis check_a4db9d566f2a_24 x = .allowed ↔ established check_a4db9d566f2a_24 x :=
  basis_iff check_a4db9d566f2a_24 x
example : tests check_a4db9d566f2a_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
