import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第四十三条（节选）　市州、县级人民政府工业和信息化主管部门可以根据实际情况，委托第三方机构开展中小企业发展环境评估。
许可条件与依据
-/
def check_65b7053ef4fc_43 : Rule := ⟨.may, none, some "市州、县级人民政府工业和信息化主管部门", .basis "根据实际情况", "委托第三方机构开展中小企业发展环境评估"⟩
theorem rule_65b7053ef4fc_43 (e : Evidence) :
    review check_65b7053ef4fc_43 e = .allowed ↔ established check_65b7053ef4fc_43 e :=
  established_iff check_65b7053ef4fc_43 e
example : tests check_65b7053ef4fc_43 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第十条（节选）　经主席团决定，可以邀请在本行政区域内的上级人民代表大会代表以及其他人员列席会议。
许可条件与完整事项
-/
def check_4e7888ee4e7a_10 : Rule := ⟨.may, some "经主席团决定", none, .none, "邀请在本行政区域内的上级人民代表大会代表以及其他人员列席会议"⟩
theorem rule_4e7888ee4e7a_10 (e : Evidence) :
    review check_4e7888ee4e7a_10 e = .allowed ↔ established check_4e7888ee4e7a_10 e :=
  established_iff check_4e7888ee4e7a_10 e
example : tests check_4e7888ee4e7a_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第四十八条（节选）　试验检测单位可以按照相关规定设立工地临时试验室等现场试验检测机构，承担相应的交通建设工程试验检测业务，并对其试验检测数据和结果承担责任。
许可条件与完整事项
-/
def check_847767d81c15_48 : Rule := ⟨.may, none, some "试验检测单位", .none, "按照相关规定设立工地临时试验室等现场试验检测机构，承担相应的交通建设工程试验检测业务，并对其试验检测数据和结果承担责任"⟩
theorem rule_847767d81c15_48 (e : Evidence) :
    review check_847767d81c15_48 e = .allowed ↔ established check_847767d81c15_48 e :=
  established_iff check_847767d81c15_48 e
example : tests check_847767d81c15_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第十六条（节选）　省、市州人民政府及其交通运输主管部门可以依照法律、法规、规章以及上级行政机关制定的行政裁量权基准，制定本行政区域内的行政裁量权基准并向社会公布。
许可条件与完整事项
-/
def check_b9bc408a4d77_16 : Rule := ⟨.may, none, some "省、市州人民政府及其交通运输主管部门", .none, "依照法律、法规、规章以及上级行政机关制定的行政裁量权基准，制定本行政区域内的行政裁量权基准并向社会公布"⟩
theorem rule_b9bc408a4d77_16 (e : Evidence) :
    review check_b9bc408a4d77_16 e = .allowed ↔ established check_b9bc408a4d77_16 e :=
  established_iff check_b9bc408a4d77_16 e
example : tests check_b9bc408a4d77_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第十八条（节选）　交通运输主管部门及其综合行政执法机构可以根据工作需要建立跨区域、跨层级的协作工作机制，推进证据材料、执法标准、处理结果的互通、互认，提高行政执法效能。
许可条件与完整事项
-/
def check_b9bc408a4d77_18 : Rule := ⟨.may, none, some "交通运输主管部门及其综合行政执法机构", .none, "根据工作需要建立跨区域、跨层级的协作工作机制，推进证据材料、执法标准、处理结果的互通、互认，提高行政执法效能"⟩
theorem rule_b9bc408a4d77_18 (e : Evidence) :
    review check_b9bc408a4d77_18 e = .allowed ↔ established check_b9bc408a4d77_18 e :=
  established_iff check_b9bc408a4d77_18 e
example : tests check_b9bc408a4d77_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第十九条（节选）　用户、消费者有权就产品质量问题向产品的生产者、销售者查询，向市场监督管理部门及其他有关部门申诉、举报；
行使条件与完整事项
-/
def check_aa7ebbb6ff91_19 : Rule := ⟨.right, none, some "用户、消费者", .none, "就产品质量问题向产品的生产者、销售者查询，向市场监督管理部门及其他有关部门申诉、举报"⟩
theorem rule_aa7ebbb6ff91_19 (e : Evidence) :
    review check_aa7ebbb6ff91_19 e = .entitled ↔ established check_aa7ebbb6ff91_19 e :=
  established_iff check_aa7ebbb6ff91_19 e
example : tests check_aa7ebbb6ff91_19 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第六条（节选）　根据需要，可以临时召集会议；
许可条件与完整事项
-/
def check_8e9648ee3ad4_6 : Rule := ⟨.may, some "根据需要", none, .none, "临时召集会议"⟩
theorem rule_8e9648ee3ad4_6 (e : Evidence) :
    review check_8e9648ee3ad4_6 e = .allowed ↔ established check_8e9648ee3ad4_6 e :=
  established_iff check_8e9648ee3ad4_6 e
example : tests check_8e9648ee3ad4_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第十九条（节选）　主任会议根据工作需要，可以委托常务委员会工作机构拟订议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_8e9648ee3ad4_19 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会工作机构拟订议案草案，并向常务委员会会议作说明"⟩
theorem rule_8e9648ee3ad4_19 (e : Evidence) :
    review check_8e9648ee3ad4_19 e = .allowed ↔ established check_8e9648ee3ad4_19 e :=
  established_iff check_8e9648ee3ad4_19 e
example : tests check_8e9648ee3ad4_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第二十二条（节选）　常务委员会联组会议可以听取和审议专门委员会对议案审议意见的汇报，对会议的议题进行讨论。
许可条件与完整事项
-/
def check_8e9648ee3ad4_22 : Rule := ⟨.may, none, some "常务委员会联组会议", .none, "听取和审议专门委员会对议案审议意见的汇报，对会议的议题进行讨论"⟩
theorem rule_8e9648ee3ad4_22 (e : Evidence) :
    review check_8e9648ee3ad4_22 e = .allowed ↔ established check_8e9648ee3ad4_22 e :=
  established_iff check_8e9648ee3ad4_22 e
example : tests check_8e9648ee3ad4_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第三十八条（节选）　提质询案的常务委员会组成人员有权列席专门委员会会议，发表意见。
行使条件与完整事项
-/
def check_8e9648ee3ad4_38 : Rule := ⟨.right, none, some "提质询案的常务委员会组成人员", .none, "列席专门委员会会议，发表意见"⟩
theorem rule_8e9648ee3ad4_38 (e : Evidence) :
    review check_8e9648ee3ad4_38 e = .entitled ↔ established check_8e9648ee3ad4_38 e :=
  established_iff check_8e9648ee3ad4_38 e
example : tests check_8e9648ee3ad4_38 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第十一条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_98c09cfc92aa_11 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_98c09cfc92aa_11 (e : Evidence) :
    review check_98c09cfc92aa_11 e = .allowed ↔ established check_98c09cfc92aa_11 e :=
  established_iff check_98c09cfc92aa_11 e
example : tests check_98c09cfc92aa_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第二十三条（节选）　大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_98c09cfc92aa_23 : Rule := ⟨.may, none, some "大会全体会议", .none, "设旁听席"⟩
theorem rule_98c09cfc92aa_23 (e : Evidence) :
    review check_98c09cfc92aa_23 e = .allowed ↔ established check_98c09cfc92aa_23 e :=
  established_iff check_98c09cfc92aa_23 e
example : tests check_98c09cfc92aa_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第二十四条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_98c09cfc92aa_24 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_98c09cfc92aa_24 (e : Evidence) :
    review check_98c09cfc92aa_24 e = .allowed ↔ established check_98c09cfc92aa_24 e :=
  established_iff check_98c09cfc92aa_24 e
example : tests check_98c09cfc92aa_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第三十五条（节选）　人民调解委员会可以根据纠纷的不同情况和特点，采取多种方式和程序调解纠纷。
许可条件与依据
-/
def check_b073536c1d8f_35 : Rule := ⟨.may, none, some "人民调解委员会", .basis "根据纠纷的不同情况和特点", "采取多种方式和程序调解纠纷"⟩
theorem rule_b073536c1d8f_35 (e : Evidence) :
    review check_b073536c1d8f_35 e = .allowed ↔ established check_b073536c1d8f_35 e :=
  established_iff check_b073536c1d8f_35 e
example : tests check_b073536c1d8f_35 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第三十四条（节选）　县级以上人民政府可以结合实际建设优秀民族文化产业园区，开展技艺传承培训、产品研发与生产经营、文艺演出、文化旅游、休闲娱乐、餐饮美食等活动，开发与优秀民族文化相关的内容创作、创意设计、媒体传播、会展演艺、版权贸易等特色产品和服务，发展具有民族特色的智慧旅游、网络视听、数字出版、动漫游戏等新型文化业态。
许可条件与完整事项
-/
def check_e4d9db9a20ae_34 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "结合实际建设优秀民族文化产业园区，开展技艺传承培训、产品研发与生产经营、文艺演出、文化旅游、休闲娱乐、餐饮美食等活动，开发与优秀民族文化相关的内容创作、创意设计、媒体传播、会展演艺、版权贸易等特色产品和服务，发展具有民族特色的智慧旅游、网络视听、数字出版、动漫游戏等新型文化业态"⟩
theorem rule_e4d9db9a20ae_34 (e : Evidence) :
    review check_e4d9db9a20ae_34 e = .allowed ↔ established check_e4d9db9a20ae_34 e :=
  established_iff check_e4d9db9a20ae_34 e
example : tests check_e4d9db9a20ae_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第十条（节选）　供销合作社联合社根据职能和发展需要，可以依法设立企业事业单位，组建行业协会。
许可条件与完整事项
-/
def check_8cb4a4378733_10 : Rule := ⟨.may, some "供销合作社联合社根据职能和发展需要", none, .none, "依法设立企业事业单位，组建行业协会"⟩
theorem rule_8cb4a4378733_10 (e : Evidence) :
    review check_8cb4a4378733_10 e = .allowed ↔ established check_8cb4a4378733_10 e :=
  established_iff check_8cb4a4378733_10 e
example : tests check_8cb4a4378733_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第三十九条（节选）　县级人民政府可以根据基层综合性文化服务中心所承担的职能、任务及所服务的人口规模，采取派出制、政府购买公益性文化岗位等形式配备工作人员。
许可条件与依据
-/
def check_9e8339ab0789_39 : Rule := ⟨.may, none, some "县级人民政府", .basis "根据基层综合性文化服务中心所承担的职能、任务及所服务的人口规模", "采取派出制、政府购买公益性文化岗位等形式配备工作人员"⟩
theorem rule_9e8339ab0789_39 (e : Evidence) :
    review check_9e8339ab0789_39 e = .allowed ↔ established check_9e8339ab0789_39 e :=
  established_iff check_9e8339ab0789_39 e
example : tests check_9e8339ab0789_39 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第十四条（节选）　公证机构可以根据法律、法规以及国际惯例，办理有关法律事务。
许可条件与完整事项
-/
def check_a9b8c7ab3dbf_14 : Rule := ⟨.may, none, some "公证机构", .none, "根据法律、法规以及国际惯例，办理有关法律事务"⟩
theorem rule_a9b8c7ab3dbf_14 (e : Evidence) :
    review check_a9b8c7ab3dbf_14 e = .allowed ↔ established check_a9b8c7ab3dbf_14 e :=
  established_iff check_a9b8c7ab3dbf_14 e
example : tests check_a9b8c7ab3dbf_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第二十条（节选）　农业技术推广机构可以通过自筹、引进资金、技术承包、技术开发、兴办服务实体等形式，增加自我发展能力。
许可条件与方式
-/
def check_84fb2e1917f4_20 : Rule := ⟨.may, none, some "农业技术推广机构", .method "通过自筹、引进资金、技术承包、技术开发、兴办服务实体等形式", "增加自我发展能力"⟩
theorem rule_84fb2e1917f4_20 (e : Evidence) :
    review check_84fb2e1917f4_20 e = .allowed ↔ established check_84fb2e1917f4_20 e :=
  established_iff check_84fb2e1917f4_20 e
example : tests check_84fb2e1917f4_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第十八条（节选）　发生严重自然灾害时，各级人民政府可以调动农业机械进行救灾、抢险，并给予农业机械所有者适当经济补偿。
许可条件与完整事项
-/
def check_ab3ae86e2ad9_18 : Rule := ⟨.may, some "发生严重自然灾害时", some "各级人民政府", .none, "调动农业机械进行救灾、抢险，并给予农业机械所有者适当经济补偿"⟩
theorem rule_ab3ae86e2ad9_18 (e : Evidence) :
    review check_ab3ae86e2ad9_18 e = .allowed ↔ established check_ab3ae86e2ad9_18 e :=
  established_iff check_ab3ae86e2ad9_18 e
example : tests check_ab3ae86e2ad9_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第十一条（节选）　华侨学生可以按照国家和省有关规定，在本省参加高中阶段学校考试招生。
许可条件与依据
-/
def check_4e438a91b81e_11 : Rule := ⟨.may, none, some "华侨学生", .basis "按照国家和省有关规定", "在本省参加高中阶段学校考试招生"⟩
theorem rule_4e438a91b81e_11 (e : Evidence) :
    review check_4e438a91b81e_11 e = .allowed ↔ established check_4e438a91b81e_11 e :=
  established_iff check_4e438a91b81e_11 e
example : tests check_4e438a91b81e_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第十一条（节选）　供电企业用电检查人员现场检查发现有窃电嫌疑的，可以制止和保护现场，并及时向电力行政管理部门报告。
许可条件与完整事项
-/
def check_2774958a63df_11 : Rule := ⟨.may, some "供电企业用电检查人员现场检查发现有窃电嫌疑的", none, .none, "制止和保护现场，并及时向电力行政管理部门报告"⟩
theorem rule_2774958a63df_11 (e : Evidence) :
    review check_2774958a63df_11 e = .allowed ↔ established check_2774958a63df_11 e :=
  established_iff check_2774958a63df_11 e
example : tests check_2774958a63df_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第十五条（节选）　省人民政府司法行政部门可以根据国家规定的司法鉴定执业分类，依法制定相应的登记规范，并向社会公布。
许可条件与完整事项
-/
def check_7c4598d5db53_15 : Rule := ⟨.may, none, some "省人民政府司法行政部门", .none, "根据国家规定的司法鉴定执业分类，依法制定相应的登记规范，并向社会公布"⟩
theorem rule_7c4598d5db53_15 (e : Evidence) :
    review check_7c4598d5db53_15 e = .allowed ↔ established check_7c4598d5db53_15 e :=
  established_iff check_7c4598d5db53_15 e
example : tests check_7c4598d5db53_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第四十一条（节选）　人民法院可以采取视听传输技术等，为司法鉴定人远程出庭作证提供便利。
许可条件与完整事项
-/
def check_7c4598d5db53_41 : Rule := ⟨.may, none, some "人民法院", .none, "采取视听传输技术等，为司法鉴定人远程出庭作证提供便利"⟩
theorem rule_7c4598d5db53_41 (e : Evidence) :
    review check_7c4598d5db53_41 e = .allowed ↔ established check_7c4598d5db53_41 e :=
  established_iff check_7c4598d5db53_41 e
example : tests check_7c4598d5db53_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第十四条（节选）　主任会议可以决定将报告交有关专门委员会审议。
许可条件与完整事项
-/
def check_dd21c7ed0347_14 : Rule := ⟨.may, none, some "主任会议", .none, "决定将报告交有关专门委员会审议"⟩
theorem rule_dd21c7ed0347_14 (e : Evidence) :
    review check_dd21c7ed0347_14 e = .allowed ↔ established check_dd21c7ed0347_14 e :=
  established_iff check_dd21c7ed0347_14 e
example : tests check_dd21c7ed0347_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第三十三条（节选）　上级人民代表大会常务委员会根据需要，可以与下级人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_dd21c7ed0347_33 : Rule := ⟨.may, some "上级人民代表大会常务委员会根据需要", none, .none, "与下级人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_dd21c7ed0347_33 (e : Evidence) :
    review check_dd21c7ed0347_33 e = .allowed ↔ established check_dd21c7ed0347_33 e :=
  established_iff check_dd21c7ed0347_33 e
example : tests check_dd21c7ed0347_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第四十三条（节选）　在专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_dd21c7ed0347_43 : Rule := ⟨.right, some "在专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_dd21c7ed0347_43 (e : Evidence) :
    review check_dd21c7ed0347_43 e = .entitled ↔ established check_dd21c7ed0347_43 e :=
  established_iff check_dd21c7ed0347_43 e
example : tests check_dd21c7ed0347_43 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第四十七条（节选）　主任会议可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
许可条件与完整事项
-/
def check_dd21c7ed0347_47 : Rule := ⟨.may, none, some "主任会议", .none, "向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议"⟩
theorem rule_dd21c7ed0347_47 (e : Evidence) :
    review check_dd21c7ed0347_47 e = .allowed ↔ established check_dd21c7ed0347_47 e :=
  established_iff check_dd21c7ed0347_47 e
example : tests check_dd21c7ed0347_47 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第五十二条（节选）　县级以上人民代表大会常务委员会可以采取召开规范性文件备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式，定期研究和部署备案审查工作。
许可条件与方式
-/
def check_934a29169caa_52 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .method "采取召开规范性文件备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式", "定期研究和部署备案审查工作"⟩
theorem rule_934a29169caa_52 (e : Evidence) :
    review check_934a29169caa_52 e = .allowed ↔ established check_934a29169caa_52 e :=
  established_iff check_934a29169caa_52 e
example : tests check_934a29169caa_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第五十五条（节选）　各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的，可以向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会。
许可条件与完整事项
-/
def check_934a29169caa_55 : Rule := ⟨.may, some "各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的", none, .none, "向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会"⟩
theorem rule_934a29169caa_55 (e : Evidence) :
    review check_934a29169caa_55 e = .allowed ↔ established check_934a29169caa_55 e :=
  established_iff check_934a29169caa_55 e
example : tests check_934a29169caa_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第二十二条（节选）　国有林场管理机构可以根据资源条件和发展需要，按照事企分开的原则依法设立企业。
许可条件与依据
-/
def check_d2f6205bd09d_22 : Rule := ⟨.may, none, some "国有林场管理机构", .basis "根据资源条件和发展需要", "按照事企分开的原则依法设立企业"⟩
theorem rule_d2f6205bd09d_22 (e : Evidence) :
    review check_d2f6205bd09d_22 e = .allowed ↔ established check_d2f6205bd09d_22 e :=
  established_iff check_d2f6205bd09d_22 e
example : tests check_d2f6205bd09d_22 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第三十二条（节选）　法律规定的机关和有关组织可以依法对破坏国有林场森林资源和生态环境的行为向人民法院提起公益诉讼。
许可条件与完整事项
-/
def check_d2f6205bd09d_32 : Rule := ⟨.may, none, some "法律规定的机关和有关组织", .none, "依法对破坏国有林场森林资源和生态环境的行为向人民法院提起公益诉讼"⟩
theorem rule_d2f6205bd09d_32 (e : Evidence) :
    review check_d2f6205bd09d_32 e = .allowed ↔ established check_d2f6205bd09d_32 e :=
  established_iff check_d2f6205bd09d_32 e
example : tests check_d2f6205bd09d_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第八条（节选）　乡镇人民政府可以根据实际需要，组织编制乡镇国土空间总体规划，经乡镇人民代表大会审议后，按照国家和省的规定报请批准。
许可条件与依据
-/
def check_8fb18be3bb51_8 : Rule := ⟨.may, none, some "乡镇人民政府", .basis "根据实际需要", "组织编制乡镇国土空间总体规划，经乡镇人民代表大会审议后，按照国家和省的规定报请批准"⟩
theorem rule_8fb18be3bb51_8 (e : Evidence) :
    review check_8fb18be3bb51_8 e = .allowed ↔ established check_8fb18be3bb51_8 e :=
  established_iff check_8fb18be3bb51_8 e
example : tests check_8fb18be3bb51_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第十五条（节选）　有关专门委员会审议法规案时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_3f94a88eb82f_15 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_3f94a88eb82f_15 (e : Evidence) :
    review check_3f94a88eb82f_15 e = .allowed ↔ established check_3f94a88eb82f_15 e :=
  established_iff check_3f94a88eb82f_15 e
example : tests check_3f94a88eb82f_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第十二条（节选）　省人民政府可以根据国家大气环境质量标准和污染物排放标准，结合本省大气环境质量目标及经济、技术条件，制定严于国家标准的本省大气环境质量标准和污染物排放标准。
许可条件与依据
-/
def check_af8aece8f9ad_12 : Rule := ⟨.may, none, some "省人民政府", .basis "根据国家大气环境质量标准和污染物排放标准", "结合本省大气环境质量目标及经济、技术条件，制定严于国家标准的本省大气环境质量标准和污染物排放标准"⟩
theorem rule_af8aece8f9ad_12 (e : Evidence) :
    review check_af8aece8f9ad_12 e = .allowed ↔ established check_af8aece8f9ad_12 e :=
  established_iff check_af8aece8f9ad_12 e
example : tests check_af8aece8f9ad_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第十三条（节选）　乡、民族乡、镇的人民代表大会代表根据实际需要，可以组成代表团。
许可条件与完整事项
-/
def check_e614d2d8eabb_13 : Rule := ⟨.may, some "乡、民族乡、镇的人民代表大会代表根据实际需要", none, .none, "组成代表团"⟩
theorem rule_e614d2d8eabb_13 (e : Evidence) :
    review check_e614d2d8eabb_13 e = .allowed ↔ established check_e614d2d8eabb_13 e :=
  established_iff check_e614d2d8eabb_13 e
example : tests check_e614d2d8eabb_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第十七条（节选）　地方各级人民代表大会代表有权对本级人民代表大会主席团的人选，提出意见。
行使条件与完整事项
-/
def check_e614d2d8eabb_17 : Rule := ⟨.right, none, some "地方各级人民代表大会代表", .none, "对本级人民代表大会主席团的人选，提出意见"⟩
theorem rule_e614d2d8eabb_17 (e : Evidence) :
    review check_e614d2d8eabb_17 e = .entitled ↔ established check_e614d2d8eabb_17 e :=
  established_iff check_e614d2d8eabb_17 e
example : tests check_e614d2d8eabb_17 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第四十四条（节选）　用人单位侵害妇女劳动和社会保障权益的，人力资源社会保障部门可以联合工会、妇女联合会约谈用人单位，采取谈话、对话、函询等方式，依法进行监督并要求其限期纠正。
许可条件与完整事项
-/
def check_8c87335f528a_44 : Rule := ⟨.may, some "用人单位侵害妇女劳动和社会保障权益的", some "人力资源社会保障部门", .none, "联合工会、妇女联合会约谈用人单位，采取谈话、对话、函询等方式，依法进行监督并要求其限期纠正"⟩
theorem rule_8c87335f528a_44 (e : Evidence) :
    review check_8c87335f528a_44 e = .allowed ↔ established check_8c87335f528a_44 e :=
  established_iff check_8c87335f528a_44 e
example : tests check_8c87335f528a_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第四十五条（节选）　国家机关、社会团体、企业事业单位可以支持受侵害妇女向人民法院起诉，依法运用提供法律咨询、协助收集证据、提出支持起诉意见、协调提供法律援助等方式，为受侵害妇女起诉提供帮助。
许可条件与完整事项
-/
def check_8c87335f528a_45 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业单位", .none, "支持受侵害妇女向人民法院起诉，依法运用提供法律咨询、协助收集证据、提出支持起诉意见、协调提供法律援助等方式，为受侵害妇女起诉提供帮助"⟩
theorem rule_8c87335f528a_45 (e : Evidence) :
    review check_8c87335f528a_45 e = .allowed ↔ established check_8c87335f528a_45 e :=
  established_iff check_8c87335f528a_45 e
example : tests check_8c87335f528a_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第十六条（节选）　县级以上人民政府可以根据产业发展方向和市场需求，建立用于提高劳动者职业技能的公共实训基地。
许可条件与依据
-/
def check_4517c8e3a9c4_16 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据产业发展方向和市场需求", "建立用于提高劳动者职业技能的公共实训基地"⟩
theorem rule_4517c8e3a9c4_16 (e : Evidence) :
    review check_4517c8e3a9c4_16 e = .allowed ↔ established check_4517c8e3a9c4_16 e :=
  established_iff check_4517c8e3a9c4_16 e
example : tests check_4517c8e3a9c4_16 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第三十一条（节选）　县级以上总工会可以与司法行政部门建立法律援助机制，协作成立工会（职工）法律援助工作平台，按照《中华人民共和国法律援助法》的规定，为符合条件的职工、工会工作者提供法律援助。
许可条件与完整事项
-/
def check_43176c0f8570_31 : Rule := ⟨.may, none, some "县级以上总工会", .none, "与司法行政部门建立法律援助机制，协作成立工会（职工）法律援助工作平台，按照《中华人民共和国法律援助法》的规定，为符合条件的职工、工会工作者提供法律援助"⟩
theorem rule_43176c0f8570_31 (e : Evidence) :
    review check_43176c0f8570_31 e = .allowed ↔ established check_43176c0f8570_31 e :=
  established_iff check_43176c0f8570_31 e
example : tests check_43176c0f8570_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第三十九条（节选）　拒不执行支付令的，工会可以依法申请人民法院强制执行。
许可条件与完整事项
-/
def check_43176c0f8570_39 : Rule := ⟨.may, some "拒不执行支付令的", some "工会", .none, "依法申请人民法院强制执行"⟩
theorem rule_43176c0f8570_39 (e : Evidence) :
    review check_43176c0f8570_39 e = .allowed ↔ established check_43176c0f8570_39 e :=
  established_iff check_43176c0f8570_39 e
example : tests check_43176c0f8570_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第四十条（节选）　上级工会有权对下级工会及其所属的用人单位拨缴工会经费的情况进行督查。
行使条件与完整事项
-/
def check_43176c0f8570_40 : Rule := ⟨.right, none, some "上级工会", .none, "对下级工会及其所属的用人单位拨缴工会经费的情况进行督查"⟩
theorem rule_43176c0f8570_40 (e : Evidence) :
    review check_43176c0f8570_40 e = .entitled ↔ established check_43176c0f8570_40 e :=
  established_iff check_43176c0f8570_40 e
example : tests check_43176c0f8570_40 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第二十一条（节选）　经发包人书面同意，可以将建设工程的非主体部分分包给其他具有相应资质等级的设计、施工单位。
许可条件与完整事项
-/
def check_314e16b7b217_21 : Rule := ⟨.may, some "经发包人书面同意", none, .none, "将建设工程的非主体部分分包给其他具有相应资质等级的设计、施工单位"⟩
theorem rule_314e16b7b217_21 (e : Evidence) :
    review check_314e16b7b217_21 e = .allowed ↔ established check_314e16b7b217_21 e :=
  established_iff check_314e16b7b217_21 e
example : tests check_314e16b7b217_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第六十条（节选）　住房城乡建设、交通运输、水利部门的工程造价管理机构可以接受委托，进行建设工程造价纠纷的技术鉴定。
许可条件与完整事项
-/
def check_314e16b7b217_60 : Rule := ⟨.may, none, some "住房城乡建设、交通运输、水利部门的工程造价管理机构", .none, "接受委托，进行建设工程造价纠纷的技术鉴定"⟩
theorem rule_314e16b7b217_60 (e : Evidence) :
    review check_314e16b7b217_60 e = .allowed ↔ established check_314e16b7b217_60 e :=
  established_iff check_314e16b7b217_60 e
example : tests check_314e16b7b217_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第十九条（节选）　开发区可以设立具备独立法人资格的经济开发实体进行招商开发和从事其他经济活动。
许可条件与完整事项
-/
def check_0a3fa4418af9_19 : Rule := ⟨.may, none, some "开发区", .none, "设立具备独立法人资格的经济开发实体进行招商开发和从事其他经济活动"⟩
theorem rule_0a3fa4418af9_19 (e : Evidence) :
    review check_0a3fa4418af9_19 e = .allowed ↔ established check_0a3fa4418af9_19 e :=
  established_iff check_0a3fa4418af9_19 e
example : tests check_0a3fa4418af9_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第十八条（节选）　职业学校根据教育教学需要，可以聘请兼职专业课教师和实习指导教师。
许可条件与完整事项
-/
def check_94309a0da2f0_18 : Rule := ⟨.may, some "职业学校根据教育教学需要", none, .none, "聘请兼职专业课教师和实习指导教师"⟩
theorem rule_94309a0da2f0_18 (e : Evidence) :
    review check_94309a0da2f0_18 e = .allowed ↔ established check_94309a0da2f0_18 e :=
  established_iff check_94309a0da2f0_18 e
example : tests check_94309a0da2f0_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第二十三条（节选）　县级以上人民政府可以根据旅游发展规划编制重点旅游资源开发利用的专项规划，对特定区域内的旅游项目、设施和服务功能配套提出专门要求。
许可条件与依据
-/
def check_c368abf7ef45_23 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据旅游发展规划编制重点旅游资源开发利用的专项规划", "对特定区域内的旅游项目、设施和服务功能配套提出专门要求"⟩
theorem rule_c368abf7ef45_23 (e : Evidence) :
    review check_c368abf7ef45_23 e = .allowed ↔ established check_c368abf7ef45_23 e :=
  established_iff check_c368abf7ef45_23 e
example : tests check_c368abf7ef45_23 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第二十六条（节选）　村（居）民委员会可以根据条件聘用一定数量的保洁员，负责公共区域清扫保洁和清洁设施日常维护。
许可条件与完整事项
-/
def check_11dd5901e280_26 : Rule := ⟨.may, none, some "村（居）民委员会", .none, "根据条件聘用一定数量的保洁员，负责公共区域清扫保洁和清洁设施日常维护"⟩
theorem rule_11dd5901e280_26 (e : Evidence) :
    review check_11dd5901e280_26 e = .allowed ↔ established check_11dd5901e280_26 e :=
  established_iff check_11dd5901e280_26 e
example : tests check_11dd5901e280_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第四十七条（节选）　县级以上档案主管部门可以与其他相关部门和单位建立监督检查协作机制，通过信息共享、综合检查等方式，加强档案监督检查工作。
许可条件与完整事项
-/
def check_97a7792f7b11_47 : Rule := ⟨.may, none, some "县级以上档案主管部门", .none, "与其他相关部门和单位建立监督检查协作机制，通过信息共享、综合检查等方式，加强档案监督检查工作"⟩
theorem rule_97a7792f7b11_47 (e : Evidence) :
    review check_97a7792f7b11_47 e = .allowed ↔ established check_97a7792f7b11_47 e :=
  established_iff check_97a7792f7b11_47 e
example : tests check_97a7792f7b11_47 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第十三条（节选）　县级以上人民政府可以根据森林防火需要发布命令，调整森林防火期和森林高火险期。
许可条件与完整事项
-/
def check_ac5a545a3520_13 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "根据森林防火需要发布命令，调整森林防火期和森林高火险期"⟩
theorem rule_ac5a545a3520_13 (e : Evidence) :
    review check_ac5a545a3520_13 e = .allowed ↔ established check_ac5a545a3520_13 e :=
  established_iff check_ac5a545a3520_13 e
example : tests check_ac5a545a3520_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第二十二条（节选）　县级以上人民政府林业主管部门可以根据森林资源情况和火险区划等级标准等，确定森林防火重点单位。
许可条件与完整事项
-/
def check_ac5a545a3520_22 : Rule := ⟨.may, none, some "县级以上人民政府林业主管部门", .none, "根据森林资源情况和火险区划等级标准等，确定森林防火重点单位"⟩
theorem rule_ac5a545a3520_22 (e : Evidence) :
    review check_ac5a545a3520_22 e = .allowed ↔ established check_ac5a545a3520_22 e :=
  established_iff check_ac5a545a3520_22 e
example : tests check_ac5a545a3520_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第十四条（节选）　殡仪服务站建成后，可以为相邻地区的群众提供殡仪服务。
许可条件与完整事项
-/
def check_d2ece5196b79_14 : Rule := ⟨.may, some "殡仪服务站建成后", none, .none, "为相邻地区的群众提供殡仪服务"⟩
theorem rule_d2ece5196b79_14 (e : Evidence) :
    review check_d2ece5196b79_14 e = .allowed ↔ established check_d2ece5196b79_14 e :=
  established_iff check_d2ece5196b79_14 e
example : tests check_d2ece5196b79_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第十条（节选）　县级以上人民政府可以根据依法批准的流域水生态环境保护规划，组织制定本行政区域的水生态环境保护规划。
许可条件与依据
-/
def check_065fd24002b8_10 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据依法批准的流域水生态环境保护规划", "组织制定本行政区域的水生态环境保护规划"⟩
theorem rule_065fd24002b8_10 (e : Evidence) :
    review check_065fd24002b8_10 e = .allowed ↔ established check_065fd24002b8_10 e :=
  established_iff check_065fd24002b8_10 e
example : tests check_065fd24002b8_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第十二条（节选）　县级以上人民政府生态环境主管部门可以会同有关主管部门编制畜禽养殖污染防治规划，报同级人民政府批准实施。
许可条件与完整事项
-/
def check_065fd24002b8_12 : Rule := ⟨.may, none, some "县级以上人民政府生态环境主管部门", .none, "会同有关主管部门编制畜禽养殖污染防治规划，报同级人民政府批准实施"⟩
theorem rule_065fd24002b8_12 (e : Evidence) :
    review check_065fd24002b8_12 e = .allowed ↔ established check_065fd24002b8_12 e :=
  established_iff check_065fd24002b8_12 e
example : tests check_065fd24002b8_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第十三条（节选）　省人民政府生态环境主管部门可以根据水污染防治工作的需要，会同有关主管部门编制涉磷、锰、锑、汞等行业的水生态环境保护专项规划，报省人民政府批准实施。
许可条件与依据
-/
def check_065fd24002b8_13 : Rule := ⟨.may, none, some "省人民政府生态环境主管部门", .basis "根据水污染防治工作的需要", "会同有关主管部门编制涉磷、锰、锑、汞等行业的水生态环境保护专项规划，报省人民政府批准实施"⟩
theorem rule_065fd24002b8_13 (e : Evidence) :
    review check_065fd24002b8_13 e = .allowed ↔ established check_065fd24002b8_13 e :=
  established_iff check_065fd24002b8_13 e
example : tests check_065fd24002b8_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第十四条（节选）　县级以上人民政府住房和城乡建设主管部门可以会同发展改革、生态环境等主管部门，根据城乡规划和水生态环境保护规划，组织编制污水、垃圾处理设施建设规划。
许可条件与完整事项
-/
def check_065fd24002b8_14 : Rule := ⟨.may, none, some "县级以上人民政府住房和城乡建设主管部门", .none, "会同发展改革、生态环境等主管部门，根据城乡规划和水生态环境保护规划，组织编制污水、垃圾处理设施建设规划"⟩
theorem rule_065fd24002b8_14 (e : Evidence) :
    review check_065fd24002b8_14 e = .allowed ↔ established check_065fd24002b8_14 e :=
  established_iff check_065fd24002b8_14 e
example : tests check_065fd24002b8_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第七十一条（节选）　水环境质量因严重干旱等不可抗力达不到水功能区水质要求时，县级以上人民政府可以根据水污染物排放情况，要求排污者采取限制生产、停止生产等措施，减少水污染物排放，保障水功能区的水环境质量达标。
许可条件与依据
-/
def check_065fd24002b8_71 : Rule := ⟨.may, some "水环境质量因严重干旱等不可抗力达不到水功能区水质要求时", some "县级以上人民政府", .basis "根据水污染物排放情况", "要求排污者采取限制生产、停止生产等措施，减少水污染物排放，保障水功能区的水环境质量达标"⟩
theorem rule_065fd24002b8_71 (e : Evidence) :
    review check_065fd24002b8_71 e = .allowed ↔ established check_065fd24002b8_71 e :=
  established_iff check_065fd24002b8_71 e
example : tests check_065fd24002b8_71 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第十六条（节选）　法律援助机构根据需要，可以委托本省异地法律援助机构代为送达法律文书；
许可条件与完整事项
-/
def check_be512f61fbd4_16 : Rule := ⟨.may, some "法律援助机构根据需要", none, .none, "委托本省异地法律援助机构代为送达法律文书"⟩
theorem rule_be512f61fbd4_16 (e : Evidence) :
    review check_be512f61fbd4_16 e = .allowed ↔ established check_be512f61fbd4_16 e :=
  established_iff check_be512f61fbd4_16 e
example : tests check_be512f61fbd4_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第五十八条（节选）　行政机关、消费者协会、行业协会可以与所在地人民调解委员会建立调解联络机制，促进消费纠纷调解。
许可条件与完整事项
-/
def check_e89378e5bdcf_58 : Rule := ⟨.may, none, some "行政机关、消费者协会、行业协会", .none, "与所在地人民调解委员会建立调解联络机制，促进消费纠纷调解"⟩
theorem rule_e89378e5bdcf_58 (e : Evidence) :
    review check_e89378e5bdcf_58 e = .allowed ↔ established check_e89378e5bdcf_58 e :=
  established_iff check_e89378e5bdcf_58 e
example : tests check_e89378e5bdcf_58 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第五十一条（节选）　县级以上人民政府可以根据地方灾害特点，依托国家综合性消防救援队伍组建山岳、水域、地震、地质、高层建筑、石油化工、轨道交通、白酒等其他灾害事故处置专业救援队伍。
许可条件与依据
-/
def check_662daf1c56b6_51 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据地方灾害特点", "依托国家综合性消防救援队伍组建山岳、水域、地震、地质、高层建筑、石油化工、轨道交通、白酒等其他灾害事故处置专业救援队伍"⟩
theorem rule_662daf1c56b6_51 (e : Evidence) :
    review check_662daf1c56b6_51 e = .allowed ↔ established check_662daf1c56b6_51 e :=
  established_iff check_662daf1c56b6_51 e
example : tests check_662daf1c56b6_51 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第五十六条（节选）　消防救援机构有权根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失。
行使条件与完整事项
-/
def check_662daf1c56b6_56 : Rule := ⟨.right, none, some "消防救援机构", .none, "根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失"⟩
theorem rule_662daf1c56b6_56 (e : Evidence) :
    review check_662daf1c56b6_56 e = .entitled ↔ established check_662daf1c56b6_56 e :=
  established_iff check_662daf1c56b6_56 e
example : tests check_662daf1c56b6_56 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第十九条（节选）　业主可以设立业主大会，选举业主委员会。
许可条件与完整事项
-/
def check_6294190bf7d2_19 : Rule := ⟨.may, none, some "业主", .none, "设立业主大会，选举业主委员会"⟩
theorem rule_6294190bf7d2_19 (e : Evidence) :
    review check_6294190bf7d2_19 e = .allowed ↔ established check_6294190bf7d2_19 e :=
  established_iff check_6294190bf7d2_19 e
example : tests check_6294190bf7d2_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第二十一条（节选）　根据需要，生态环境主管部门可以会同相关国家机关共同实施。
许可条件与完整事项
-/
def check_99ecb89ee271_21 : Rule := ⟨.may, some "根据需要", some "生态环境主管部门", .none, "会同相关国家机关共同实施"⟩
theorem rule_99ecb89ee271_21 (e : Evidence) :
    review check_99ecb89ee271_21 e = .allowed ↔ established check_99ecb89ee271_21 e :=
  established_iff check_99ecb89ee271_21 e
example : tests check_99ecb89ee271_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第十五条（节选）　村（居）民委员会可以依托新时代文明实践基地和平台、党群服务中心、社区服务中心（站），合理利用铜鼓坪、鼓楼、芦笙场、风雨桥、乡村戏台等，通过道德讲堂、特色讲堂、文艺演出等多种形式，开展社会科学普及活动。
许可条件与完整事项
-/
def check_fe6b11dfd193_15 : Rule := ⟨.may, none, some "村（居）民委员会", .none, "依托新时代文明实践基地和平台、党群服务中心、社区服务中心（站），合理利用铜鼓坪、鼓楼、芦笙场、风雨桥、乡村戏台等，通过道德讲堂、特色讲堂、文艺演出等多种形式，开展社会科学普及活动"⟩
theorem rule_fe6b11dfd193_15 (e : Evidence) :
    review check_fe6b11dfd193_15 e = .allowed ↔ established check_fe6b11dfd193_15 e :=
  established_iff check_fe6b11dfd193_15 e
example : tests check_fe6b11dfd193_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第十五条（节选）　企业、科研单位、大专院校的科研机构可以采取合资、合作、技术转让和以有形、无形资产入股等形式筹集科技资金，促进科技成果的转化。
许可条件与完整事项
-/
def check_4f9d5559754f_15 : Rule := ⟨.may, none, some "企业、科研单位、大专院校的科研机构", .none, "采取合资、合作、技术转让和以有形、无形资产入股等形式筹集科技资金，促进科技成果的转化"⟩
theorem rule_4f9d5559754f_15 (e : Evidence) :
    review check_4f9d5559754f_15 e = .allowed ↔ established check_4f9d5559754f_15 e :=
  established_iff check_4f9d5559754f_15 e
example : tests check_4f9d5559754f_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第三十六条（节选）　各级人民政府可以通过政府购买服务、招募志愿者等方式，组织社会力量和具有精神卫生专业知识的人员，为社会公众提供公益性的心理健康指导服务。
许可条件与方式
-/
def check_5022c4c628c6_36 : Rule := ⟨.may, none, some "各级人民政府", .method "通过政府购买服务、招募志愿者等方式", "组织社会力量和具有精神卫生专业知识的人员，为社会公众提供公益性的心理健康指导服务"⟩
theorem rule_5022c4c628c6_36 (e : Evidence) :
    review check_5022c4c628c6_36 e = .allowed ↔ established check_5022c4c628c6_36 e :=
  established_iff check_5022c4c628c6_36 e
example : tests check_5022c4c628c6_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第十六条（节选）　县级以上人民政府统计机构及有关部门可以根据统计工作需要，委托社会调查机构和其他社会力量进行统计调查，搜集有关统计数据。
许可条件与依据
-/
def check_5cb2b48239ab_16 : Rule := ⟨.may, none, some "县级以上人民政府统计机构及有关部门", .basis "根据统计工作需要", "委托社会调查机构和其他社会力量进行统计调查，搜集有关统计数据"⟩
theorem rule_5cb2b48239ab_16 (e : Evidence) :
    review check_5cb2b48239ab_16 e = .allowed ↔ established check_5cb2b48239ab_16 e :=
  established_iff check_5cb2b48239ab_16 e
example : tests check_5cb2b48239ab_16 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第十五条（节选）　各级人民政府可以通过购买服务、项目合作等方式，引进、扶持社会力量兴办老年教育机构。
许可条件与方式
-/
def check_ea27cbe79a97_15 : Rule := ⟨.may, none, some "各级人民政府", .method "通过购买服务、项目合作等方式", "引进、扶持社会力量兴办老年教育机构"⟩
theorem rule_ea27cbe79a97_15 (e : Evidence) :
    review check_ea27cbe79a97_15 e = .allowed ↔ established check_ea27cbe79a97_15 e :=
  established_iff check_ea27cbe79a97_15 e
example : tests check_ea27cbe79a97_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第三十四条（节选）　县级以上人民政府可以结合重大历史事件、重要历史人物、烈士纪念日和中华民族传统节庆，依托长征国家文化公园依法开展纪念活动。
许可条件与完整事项
-/
def check_19b0f537fac5_34 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "结合重大历史事件、重要历史人物、烈士纪念日和中华民族传统节庆，依托长征国家文化公园依法开展纪念活动"⟩
theorem rule_19b0f537fac5_34 (e : Evidence) :
    review check_19b0f537fac5_34 e = .allowed ↔ established check_19b0f537fac5_34 e :=
  established_iff check_19b0f537fac5_34 e
example : tests check_19b0f537fac5_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第三十四条（节选）　县级以上人民政府水行政部门可以向堤防和排涝等防洪工程保护区范围内的单位和个人征收河道工程修建维护管理费，用于加强防洪工程设施的建设和维护。
许可条件与完整事项
-/
def check_a817a50ad380_34 : Rule := ⟨.may, none, some "县级以上人民政府水行政部门", .none, "向堤防和排涝等防洪工程保护区范围内的单位和个人征收河道工程修建维护管理费，用于加强防洪工程设施的建设和维护"⟩
theorem rule_a817a50ad380_34 (e : Evidence) :
    review check_a817a50ad380_34 e = .allowed ↔ established check_a817a50ad380_34 e :=
  established_iff check_a817a50ad380_34 e
example : tests check_a817a50ad380_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第三十九条（节选）　县级以上人民政府可以结合本地非物质文化遗产资源优势，鼓励、支持单位和个人合理利用非物质文化遗产代表性项目，进行弘扬优秀民族传统文化的文艺创作，开发具有地方特色、民族特色和市场潜力的文化产品和开展文化服务。
许可条件与完整事项
-/
def check_7fb59c48724e_39 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "结合本地非物质文化遗产资源优势，鼓励、支持单位和个人合理利用非物质文化遗产代表性项目，进行弘扬优秀民族传统文化的文艺创作，开发具有地方特色、民族特色和市场潜力的文化产品和开展文化服务"⟩
theorem rule_7fb59c48724e_39 (e : Evidence) :
    review check_7fb59c48724e_39 e = .allowed ↔ established check_7fb59c48724e_39 e :=
  established_iff check_7fb59c48724e_39 e
example : tests check_7fb59c48724e_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
