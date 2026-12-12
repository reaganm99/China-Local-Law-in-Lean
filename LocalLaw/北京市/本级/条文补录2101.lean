import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第十七条（节选）　政府及有关部门可以通过购买服务等方式，支持服务于示范区的社会组织的发展。
许可条件与方式
-/
def check_735b9808b856_17 : Rule := ⟨.may, none, some "政府及有关部门", .method "通过购买服务等方式", "支持服务于示范区的社会组织的发展"⟩
theorem rule_735b9808b856_17 (e : Evidence) :
    review check_735b9808b856_17 e = .allowed ↔ established check_735b9808b856_17 e :=
  established_iff check_735b9808b856_17 e
example : tests check_735b9808b856_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第三十二条（节选）　市人民政府可以运用科技产业投资基金和绿色产业投资基金等产业投资基金，支持科技成果在示范区转化。
许可条件与完整事项
-/
def check_735b9808b856_32 : Rule := ⟨.may, none, some "市人民政府", .none, "运用科技产业投资基金和绿色产业投资基金等产业投资基金，支持科技成果在示范区转化"⟩
theorem rule_735b9808b856_32 (e : Evidence) :
    review check_735b9808b856_32 e = .allowed ↔ established check_735b9808b856_32 e :=
  established_iff check_735b9808b856_32 e
example : tests check_735b9808b856_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第五十五条（节选）　市、区人民政府可以发起建立保护基金，支持北京历史文化名城保护相关领域的发展。
许可条件与完整事项
-/
def check_dfbd274d6aa0_55 : Rule := ⟨.may, none, some "市、区人民政府", .none, "发起建立保护基金，支持北京历史文化名城保护相关领域的发展"⟩
theorem rule_dfbd274d6aa0_55 (e : Evidence) :
    review check_dfbd274d6aa0_55 e = .allowed ↔ established check_dfbd274d6aa0_55 e :=
  established_iff check_dfbd274d6aa0_55 e
example : tests check_dfbd274d6aa0_55 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第五十一条（节选）　市人民政府可以设立科技领域政府投资基金，引导社会资本投资原始创新、科技成果转化、高精尖产业。
许可条件与完整事项
-/
def check_a06ed38236a5_51 : Rule := ⟨.may, none, some "市人民政府", .none, "设立科技领域政府投资基金，引导社会资本投资原始创新、科技成果转化、高精尖产业"⟩
theorem rule_a06ed38236a5_51 (e : Evidence) :
    review check_a06ed38236a5_51 e = .allowed ↔ established check_a06ed38236a5_51 e :=
  established_iff check_a06ed38236a5_51 e
example : tests check_a06ed38236a5_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第十二条（节选）　高等院校以及科研院所、社会团体和大中型企业可以发挥各自优势，按照国家和本市有关规定，面向社会举办继续教育。
许可条件与完整事项
-/
def check_fb856ee4d24c_12 : Rule := ⟨.may, none, some "高等院校以及科研院所、社会团体和大中型企业", .none, "发挥各自优势，按照国家和本市有关规定，面向社会举办继续教育"⟩
theorem rule_fb856ee4d24c_12 (e : Evidence) :
    review check_fb856ee4d24c_12 e = .allowed ↔ established check_fb856ee4d24c_12 e :=
  established_iff check_fb856ee4d24c_12 e
example : tests check_fb856ee4d24c_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第四十条（节选）　乡、民族乡、镇人民代表大会的工作机构可以与相关机构综合设置，明确工作人员专门协助主席、副主席办理日常事务。
许可条件与完整事项
-/
def check_e99c62bae113_40 : Rule := ⟨.may, none, some "乡、民族乡、镇人民代表大会的工作机构", .none, "与相关机构综合设置，明确工作人员专门协助主席、副主席办理日常事务"⟩
theorem rule_e99c62bae113_40 (e : Evidence) :
    review check_e99c62bae113_40 e = .allowed ↔ established check_e99c62bae113_40 e :=
  established_iff check_e99c62bae113_40 e
example : tests check_e99c62bae113_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第二十六条（节选）　涉农区、乡镇人民政府可以在产业园区、城镇开发边界和村庄建设边界外，采取点状供地等方式保障直接服务于农业生产、农业科技创新、产业融合发展的配套设施建设用地需求。
许可条件与完整事项
-/
def check_9233738b5baf_26 : Rule := ⟨.may, none, some "涉农区、乡镇人民政府", .none, "在产业园区、城镇开发边界和村庄建设边界外，采取点状供地等方式保障直接服务于农业生产、农业科技创新、产业融合发展的配套设施建设用地需求"⟩
theorem rule_9233738b5baf_26 (e : Evidence) :
    review check_9233738b5baf_26 e = .allowed ↔ established check_9233738b5baf_26 e :=
  established_iff check_9233738b5baf_26 e
example : tests check_9233738b5baf_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第二十七条（节选）　区人民政府可以根据本地区的实际情况，制定有利于推行计划生育的奖励、优惠政策。
许可条件与依据
-/
def check_5640cfd8d364_27 : Rule := ⟨.may, none, some "区人民政府", .basis "根据本地区的实际情况", "制定有利于推行计划生育的奖励、优惠政策"⟩
theorem rule_5640cfd8d364_27 (e : Evidence) :
    review check_5640cfd8d364_27 e = .allowed ↔ established check_5640cfd8d364_27 e :=
  established_iff check_5640cfd8d364_27 e
example : tests check_5640cfd8d364_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第二十一条（节选）　有关机关、组织及其承办单位在制定政策、进行决策的过程中，可以邀请提出相关建议、批评和意见的代表参与，听取意见和建议。
许可条件与完整事项
-/
def check_c744bcdb48a6_21 : Rule := ⟨.may, some "有关机关、组织及其承办单位在制定政策、进行决策的过程中", none, .none, "邀请提出相关建议、批评和意见的代表参与，听取意见和建议"⟩
theorem rule_c744bcdb48a6_21 (e : Evidence) :
    review check_c744bcdb48a6_21 e = .allowed ↔ established check_c744bcdb48a6_21 e :=
  established_iff check_c744bcdb48a6_21 e
example : tests check_c744bcdb48a6_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第十二条（节选）　常务委员会会议可以举行新闻发布会、记者会。
许可条件与完整事项
-/
def check_69b9fa6a7fff_12 : Rule := ⟨.may, none, some "常务委员会会议", .none, "举行新闻发布会、记者会"⟩
theorem rule_69b9fa6a7fff_12 (e : Evidence) :
    review check_69b9fa6a7fff_12 e = .allowed ↔ established check_69b9fa6a7fff_12 e :=
  established_iff check_69b9fa6a7fff_12 e
example : tests check_69b9fa6a7fff_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第十七条（节选）　主任会议根据工作需要，可以委托常务委员会有关工作机构起草议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_69b9fa6a7fff_17 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会有关工作机构起草议案草案，并向常务委员会会议作说明"⟩
theorem rule_69b9fa6a7fff_17 (e : Evidence) :
    review check_69b9fa6a7fff_17 e = .allowed ↔ established check_69b9fa6a7fff_17 e :=
  established_iff check_69b9fa6a7fff_17 e
example : tests check_69b9fa6a7fff_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第十九条（节选）　常务委员会全体会议可以听取有关的专门委员会关于议案审议情况的报告。
许可条件与完整事项
-/
def check_69b9fa6a7fff_19 : Rule := ⟨.may, none, some "常务委员会全体会议", .none, "听取有关的专门委员会关于议案审议情况的报告"⟩
theorem rule_69b9fa6a7fff_19 (e : Evidence) :
    review check_69b9fa6a7fff_19 e = .allowed ↔ established check_69b9fa6a7fff_19 e :=
  established_iff check_69b9fa6a7fff_19 e
example : tests check_69b9fa6a7fff_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第三十八条（节选）　质询案在专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_69b9fa6a7fff_38 : Rule := ⟨.right, some "质询案在专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_69b9fa6a7fff_38 (e : Evidence) :
    review check_69b9fa6a7fff_38 e = .entitled ↔ established check_69b9fa6a7fff_38 e :=
  established_iff check_69b9fa6a7fff_38 e
example : tests check_69b9fa6a7fff_38 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第七条（节选）　常务委员会可以聘请财经监督顾问参加常务委员会、财政经济委员会、财政经济工作机构（预算工作委员会）组织的财政经济工作监督活动，就有关专业性问题提出咨询意见。
许可条件与完整事项
-/
def check_c1a93b6a9d2c_7 : Rule := ⟨.may, none, some "常务委员会", .none, "聘请财经监督顾问参加常务委员会、财政经济委员会、财政经济工作机构（预算工作委员会）组织的财政经济工作监督活动，就有关专业性问题提出咨询意见"⟩
theorem rule_c1a93b6a9d2c_7 (e : Evidence) :
    review check_c1a93b6a9d2c_7 e = .allowed ↔ established check_c1a93b6a9d2c_7 e :=
  established_iff check_c1a93b6a9d2c_7 e
example : tests check_c1a93b6a9d2c_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第十六条（节选）　对本年度计划执行情况和下年度计划草案初步方案进行审查前，有关专门委员会可以根据工作需要开展专项审查，重点对本年度计划相关领域目标任务完成情况、下年度计划草案中相关目标任务安排、重点投资方向和项目进行研究，提出专项审查意见。
许可条件与完整事项
-/
def check_c1a93b6a9d2c_16 : Rule := ⟨.may, some "对本年度计划执行情况和下年度计划草案初步方案进行审查前", some "有关专门委员会", .none, "根据工作需要开展专项审查，重点对本年度计划相关领域目标任务完成情况、下年度计划草案中相关目标任务安排、重点投资方向和项目进行研究，提出专项审查意见"⟩
theorem rule_c1a93b6a9d2c_16 (e : Evidence) :
    review check_c1a93b6a9d2c_16 e = .allowed ↔ established check_c1a93b6a9d2c_16 e :=
  established_iff check_c1a93b6a9d2c_16 e
example : tests check_c1a93b6a9d2c_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第五十三条（节选）　财政经济委员会可以就决算草案中的有关问题听取相关市级预算部门的情况汇报，并就市级预算部门的决算草案、重点支出和重大投资项目的完成情况进行专题审议。
许可条件与完整事项
-/
def check_c1a93b6a9d2c_53 : Rule := ⟨.may, none, some "财政经济委员会", .none, "就决算草案中的有关问题听取相关市级预算部门的情况汇报，并就市级预算部门的决算草案、重点支出和重大投资项目的完成情况进行专题审议"⟩
theorem rule_c1a93b6a9d2c_53 (e : Evidence) :
    review check_c1a93b6a9d2c_53 e = .allowed ↔ established check_c1a93b6a9d2c_53 e :=
  established_iff check_c1a93b6a9d2c_53 e
example : tests check_c1a93b6a9d2c_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第六十二条（节选）　财政经济委员会可以协同有关专门委员会听取市人民政府有关部门关于国有资产管理的专题汇报并提出建议，为审议综合报告做好准备。
许可条件与完整事项
-/
def check_c1a93b6a9d2c_62 : Rule := ⟨.may, none, some "财政经济委员会", .none, "协同有关专门委员会听取市人民政府有关部门关于国有资产管理的专题汇报并提出建议，为审议综合报告做好准备"⟩
theorem rule_c1a93b6a9d2c_62 (e : Evidence) :
    review check_c1a93b6a9d2c_62 e = .allowed ↔ established check_c1a93b6a9d2c_62 e :=
  established_iff check_c1a93b6a9d2c_62 e
example : tests check_c1a93b6a9d2c_62 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第七十一条（节选）　根据需要，常务委员会可以就政府债务管理情况开展专题询问。
许可条件与完整事项
-/
def check_c1a93b6a9d2c_71 : Rule := ⟨.may, some "根据需要", some "常务委员会", .none, "就政府债务管理情况开展专题询问"⟩
theorem rule_c1a93b6a9d2c_71 (e : Evidence) :
    review check_c1a93b6a9d2c_71 e = .allowed ↔ established check_c1a93b6a9d2c_71 e :=
  established_iff check_c1a93b6a9d2c_71 e
example : tests check_c1a93b6a9d2c_71 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第十四条（节选）　代表团可以分设若干代表小组，代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_0c0e9e376f6f_14 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组，代表小组会议推选小组召集人"⟩
theorem rule_0c0e9e376f6f_14 (e : Evidence) :
    review check_0c0e9e376f6f_14 e = .allowed ↔ established check_0c0e9e376f6f_14 e :=
  established_iff check_0c0e9e376f6f_14 e
example : tests check_0c0e9e376f6f_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第六十条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_0c0e9e376f6f_60 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_0c0e9e376f6f_60 (e : Evidence) :
    review check_0c0e9e376f6f_60 e = .allowed ↔ established check_0c0e9e376f6f_60 e :=
  established_iff check_0c0e9e376f6f_60 e
example : tests check_0c0e9e376f6f_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第三十九条（节选）　科技创新型中小企业可以根据法律、行政法规和国家有关规定设置特殊股权结构，发行具有特别表决权的股份，在公司章程中约定特别表决权股份拥有更多表决权数量。
许可条件与完整事项
-/
def check_6c2c6488da41_39 : Rule := ⟨.may, none, some "科技创新型中小企业", .none, "根据法律、行政法规和国家有关规定设置特殊股权结构，发行具有特别表决权的股份，在公司章程中约定特别表决权股份拥有更多表决权数量"⟩
theorem rule_6c2c6488da41_39 (e : Evidence) :
    review check_6c2c6488da41_39 e = .allowed ↔ established check_6c2c6488da41_39 e :=
  established_iff check_6c2c6488da41_39 e
example : tests check_6c2c6488da41_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第十三条（节选）　私营个体经济协会可以组织设立向私营企业和个体工商户提供融资担保的服务机构，政府给予扶持。
许可条件与完整事项
-/
def check_30c186e41709_13 : Rule := ⟨.may, none, some "私营个体经济协会", .none, "组织设立向私营企业和个体工商户提供融资担保的服务机构，政府给予扶持"⟩
theorem rule_30c186e41709_13 (e : Evidence) :
    review check_30c186e41709_13 e = .allowed ↔ established check_30c186e41709_13 e :=
  established_iff check_30c186e41709_13 e
example : tests check_30c186e41709_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第三十九条（节选）　协调后仍然不能达成一致意见的，信访工作机构可以向本级人民政府报告，按决定办理。
许可条件与完整事项
-/
def check_dc11849470fc_39 : Rule := ⟨.may, some "协调后仍然不能达成一致意见的", some "信访工作机构", .none, "向本级人民政府报告，按决定办理"⟩
theorem rule_dc11849470fc_39 (e : Evidence) :
    review check_dc11849470fc_39 e = .allowed ↔ established check_dc11849470fc_39 e :=
  established_iff check_dc11849470fc_39 e
example : tests check_dc11849470fc_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第四十九条（节选）　市人民政府工作部门可以成立复查、复核委员会，负责本部门的复查、复核工作。
许可条件与完整事项
-/
def check_dc11849470fc_49 : Rule := ⟨.may, none, some "市人民政府工作部门", .none, "成立复查、复核委员会，负责本部门的复查、复核工作"⟩
theorem rule_dc11849470fc_49 (e : Evidence) :
    review check_dc11849470fc_49 e = .allowed ↔ established check_dc11849470fc_49 e :=
  established_iff check_dc11849470fc_49 e
example : tests check_dc11849470fc_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第二十七条（节选）　有条件的，可以举办运动会，开展体育锻炼测验、体质测定等活动。
许可条件与完整事项
-/
def check_a0ef8dd9b933_27 : Rule := ⟨.may, some "有条件的", none, .none, "举办运动会，开展体育锻炼测验、体质测定等活动"⟩
theorem rule_a0ef8dd9b933_27 (e : Evidence) :
    review check_a0ef8dd9b933_27 e = .allowed ↔ established check_a0ef8dd9b933_27 e :=
  established_iff check_a0ef8dd9b933_27 e
example : tests check_a0ef8dd9b933_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第十五条（节选）　各级人民政府可以采取新建、改建、扩建、合建、租赁、利用现有公共设施等多种方式，加强公共文化设施建设。
许可条件与方式
-/
def check_70b7445c1a91_15 : Rule := ⟨.may, none, some "各级人民政府", .method "采取新建、改建、扩建、合建、租赁、利用现有公共设施等多种方式", "加强公共文化设施建设"⟩
theorem rule_70b7445c1a91_15 (e : Evidence) :
    review check_70b7445c1a91_15 e = .allowed ↔ established check_70b7445c1a91_15 e :=
  established_iff check_70b7445c1a91_15 e
example : tests check_70b7445c1a91_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第六条（节选）　居民委员会、村民委员会、业主委员会可以召集居民会议、村民会议、业主会议，就本居住地区有关养犬管理事项依法制定公约，并组织监督实施。
许可条件与完整事项
-/
def check_c6ae6edc5ea8_6 : Rule := ⟨.may, none, some "居民委员会、村民委员会、业主委员会", .none, "召集居民会议、村民会议、业主会议，就本居住地区有关养犬管理事项依法制定公约，并组织监督实施"⟩
theorem rule_c6ae6edc5ea8_6 (e : Evidence) :
    review check_c6ae6edc5ea8_6 e = .allowed ↔ established check_c6ae6edc5ea8_6 e :=
  established_iff check_c6ae6edc5ea8_6 e
example : tests check_c6ae6edc5ea8_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第二十八条（节选）　区人民政府可以通过政府购买服务等方式，组织养老机构、养老服务中心、养老服务站为失能老年人家庭提供照护技能培训。
许可条件与方式
-/
def check_a5d1e412c3da_28 : Rule := ⟨.may, none, some "区人民政府", .method "通过政府购买服务等方式", "组织养老机构、养老服务中心、养老服务站为失能老年人家庭提供照护技能培训"⟩
theorem rule_a5d1e412c3da_28 (e : Evidence) :
    review check_a5d1e412c3da_28 e = .allowed ↔ established check_a5d1e412c3da_28 e :=
  established_iff check_a5d1e412c3da_28 e
example : tests check_a5d1e412c3da_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第四十七条（节选）　有关专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_8d2ac0144783_47 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_8d2ac0144783_47 (e : Evidence) :
    review check_8d2ac0144783_47 e = .allowed ↔ established check_8d2ac0144783_47 e :=
  established_iff check_8d2ac0144783_47 e
example : tests check_8d2ac0144783_47 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第五十五条（节选）　市人民政府、市监察委员会、市高级人民法院、市人民检察院和市人民代表大会各专门委员会以及区人民代表大会常务委员会可以向市人民代表大会常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_8d2ac0144783_55 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市高级人民法院、市人民检察院和市人民代表大会各专门委员会以及区人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出法规解释要求"⟩
theorem rule_8d2ac0144783_55 (e : Evidence) :
    review check_8d2ac0144783_55 e = .allowed ↔ established check_8d2ac0144783_55 e :=
  established_iff check_8d2ac0144783_55 e
example : tests check_8d2ac0144783_55 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第二十一条（节选）　市司法鉴定行业协会可以根据司法鉴定工作需要，遵循开放、透明、公平的原则，组织本市司法鉴定专家库成员和司法鉴定机构制定符合相关领域司法鉴定活动需要的团体标准。
许可条件与依据
-/
def check_366595abd7c7_21 : Rule := ⟨.may, none, some "市司法鉴定行业协会", .basis "根据司法鉴定工作需要", "遵循开放、透明、公平的原则，组织本市司法鉴定专家库成员和司法鉴定机构制定符合相关领域司法鉴定活动需要的团体标准"⟩
theorem rule_366595abd7c7_21 (e : Evidence) :
    review check_366595abd7c7_21 e = .allowed ↔ established check_366595abd7c7_21 e :=
  established_iff check_366595abd7c7_21 e
example : tests check_366595abd7c7_21 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第三十七条（节选）　执法检查组根据工作需要，可以邀请专家学者、实务工作者等参与执法检查工作。
许可条件与完整事项
-/
def check_40a96db71e92_37 : Rule := ⟨.may, some "执法检查组根据工作需要", none, .none, "邀请专家学者、实务工作者等参与执法检查工作"⟩
theorem rule_40a96db71e92_37 (e : Evidence) :
    review check_40a96db71e92_37 e = .allowed ↔ established check_40a96db71e92_37 e :=
  established_iff check_40a96db71e92_37 e
example : tests check_40a96db71e92_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第四十七条（节选）　市人民代表大会常务委员会根据需要，可以与区人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_40a96db71e92_47 : Rule := ⟨.may, some "市人民代表大会常务委员会根据需要", none, .none, "与区人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_40a96db71e92_47 (e : Evidence) :
    review check_40a96db71e92_47 e = .allowed ↔ established check_40a96db71e92_47 e :=
  established_iff check_40a96db71e92_47 e
example : tests check_40a96db71e92_47 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第六十条（节选）　市人民代表大会常务委员会根据京津冀协同发展的需要，可以建立备案审查协同工作机制，对相关规范性文件开展联动监督。
许可条件与完整事项
-/
def check_40a96db71e92_60 : Rule := ⟨.may, some "市人民代表大会常务委员会根据京津冀协同发展的需要", none, .none, "建立备案审查协同工作机制，对相关规范性文件开展联动监督"⟩
theorem rule_40a96db71e92_60 (e : Evidence) :
    review check_40a96db71e92_60 e = .allowed ↔ established check_40a96db71e92_60 e :=
  established_iff check_40a96db71e92_60 e
example : tests check_40a96db71e92_60 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第八十条（节选）　在专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_40a96db71e92_80 : Rule := ⟨.right, some "在专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_40a96db71e92_80 (e : Evidence) :
    review check_40a96db71e92_80 e = .entitled ↔ established check_40a96db71e92_80 e :=
  established_iff check_40a96db71e92_80 e
example : tests check_40a96db71e92_80 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第八十四条（节选）　常务委员会主任会议可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
许可条件与完整事项
-/
def check_40a96db71e92_84 : Rule := ⟨.may, none, some "常务委员会主任会议", .none, "向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议"⟩
theorem rule_40a96db71e92_84 (e : Evidence) :
    review check_40a96db71e92_84 e = .allowed ↔ established check_40a96db71e92_84 e :=
  established_iff check_40a96db71e92_84 e
example : tests check_40a96db71e92_84 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第十九条（节选）　根据区域协调发展的需要，市人民代表大会常务委员会可以与天津市、河北省人民代表大会常务委员会建立备案审查协同工作机制，对相关规范性文件开展联动监督。
许可条件与完整事项
-/
def check_7b82e8237dfb_19 : Rule := ⟨.may, some "根据区域协调发展的需要", some "市人民代表大会常务委员会", .none, "与天津市、河北省人民代表大会常务委员会建立备案审查协同工作机制，对相关规范性文件开展联动监督"⟩
theorem rule_7b82e8237dfb_19 (e : Evidence) :
    review check_7b82e8237dfb_19 e = .allowed ↔ established check_7b82e8237dfb_19 e :=
  established_iff check_7b82e8237dfb_19 e
example : tests check_7b82e8237dfb_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第十一条（节选）　市人民政府可以根据土地用途、土壤污染状况普查和监测情况等，组织生态环境、农业农村、园林绿化、规划自然资源等部门开展全市土壤污染状况详查，掌握全市土壤环境质量状况，加强土壤污染状况详查成果应用。
许可条件与完整事项
-/
def check_d51425112e1d_11 : Rule := ⟨.may, none, some "市人民政府", .none, "根据土地用途、土壤污染状况普查和监测情况等，组织生态环境、农业农村、园林绿化、规划自然资源等部门开展全市土壤污染状况详查，掌握全市土壤环境质量状况，加强土壤污染状况详查成果应用"⟩
theorem rule_d51425112e1d_11 (e : Evidence) :
    review check_d51425112e1d_11 e = .allowed ↔ established check_d51425112e1d_11 e :=
  established_iff check_d51425112e1d_11 e
example : tests check_d51425112e1d_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第三十一条（节选）　地方金融组织存在违法违规行为的，地方金融监督管理部门可以出具警示函，责令限期改正。
许可条件与完整事项
-/
def check_29dd9e4fd8af_31 : Rule := ⟨.may, some "地方金融组织存在违法违规行为的", some "地方金融监督管理部门", .none, "出具警示函，责令限期改正"⟩
theorem rule_29dd9e4fd8af_31 (e : Evidence) :
    review check_29dd9e4fd8af_31 e = .allowed ↔ established check_29dd9e4fd8af_31 e :=
  established_iff check_29dd9e4fd8af_31 e
example : tests check_29dd9e4fd8af_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第二十二条（节选）　区人民政府可以根据城市更新活动需要，赋予实施单元统筹主体推动达成区域更新意愿、整合市场资源、推动项目统筹组合、推进更新项目实施等职能。
许可条件与依据
-/
def check_491eeed24ef3_22 : Rule := ⟨.may, none, some "区人民政府", .basis "根据城市更新活动需要", "赋予实施单元统筹主体推动达成区域更新意愿、整合市场资源、推动项目统筹组合、推进更新项目实施等职能"⟩
theorem rule_491eeed24ef3_22 (e : Evidence) :
    review check_491eeed24ef3_22 e = .allowed ↔ established check_491eeed24ef3_22 e :=
  established_iff check_491eeed24ef3_22 e
example : tests check_491eeed24ef3_22 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第四十四条（节选）　有关行业主管部门可以按照环境改善和整体功能提升的原则，制定适合城市更新既有建筑改造的标准和规范。
许可条件与依据
-/
def check_491eeed24ef3_44 : Rule := ⟨.may, none, some "有关行业主管部门", .basis "按照环境改善和整体功能提升的原则", "制定适合城市更新既有建筑改造的标准和规范"⟩
theorem rule_491eeed24ef3_44 (e : Evidence) :
    review check_491eeed24ef3_44 e = .allowed ↔ established check_491eeed24ef3_44 e :=
  established_iff check_491eeed24ef3_44 e
example : tests check_491eeed24ef3_44 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第八条（节选）　市、区人民政府及其有关部门可以根据法律、行政法规、本市地方性法规的规定，在法定权限内制定费用减免、用地指标保障、人才引进保障、公共服务提供、招商引资奖励等外商投资促进政策措施。
许可条件与依据
-/
def check_2139762f0f55_8 : Rule := ⟨.may, none, some "市、区人民政府及其有关部门", .basis "根据法律、行政法规、本市地方性法规的规定", "在法定权限内制定费用减免、用地指标保障、人才引进保障、公共服务提供、招商引资奖励等外商投资促进政策措施"⟩
theorem rule_2139762f0f55_8 (e : Evidence) :
    review check_2139762f0f55_8 e = .allowed ↔ established check_2139762f0f55_8 e :=
  established_iff check_2139762f0f55_8 e
example : tests check_2139762f0f55_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第六十三条（节选）　环境保护行政主管部门可以委托其所属的机动车排放污染监督监测机构，对机动车和非道路移动机械排放污染防治实施监督管理。
许可条件与完整事项
-/
def check_070b03337fb1_63 : Rule := ⟨.may, none, some "环境保护行政主管部门", .none, "委托其所属的机动车排放污染监督监测机构，对机动车和非道路移动机械排放污染防治实施监督管理"⟩
theorem rule_070b03337fb1_63 (e : Evidence) :
    review check_070b03337fb1_63 e = .allowed ↔ established check_070b03337fb1_63 e :=
  established_iff check_070b03337fb1_63 e
example : tests check_070b03337fb1_63 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第七十一条（节选）　市人民政府可以根据大气环境质量状况，在一定区域内采取限制机动车行驶的交通管理措施。
许可条件与依据
-/
def check_070b03337fb1_71 : Rule := ⟨.may, none, some "市人民政府", .basis "根据大气环境质量状况", "在一定区域内采取限制机动车行驶的交通管理措施"⟩
theorem rule_070b03337fb1_71 (e : Evidence) :
    review check_070b03337fb1_71 e = .allowed ↔ established check_070b03337fb1_71 e :=
  established_iff check_070b03337fb1_71 e
example : tests check_070b03337fb1_71 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第十五条（节选）　乡、民族乡、镇的人民代表大会代表根据实际需要，可以组成代表团。
许可条件与完整事项
-/
def check_c2c574d595ee_15 : Rule := ⟨.may, some "乡、民族乡、镇的人民代表大会代表根据实际需要", none, .none, "组成代表团"⟩
theorem rule_c2c574d595ee_15 (e : Evidence) :
    review check_c2c574d595ee_15 e = .allowed ↔ established check_c2c574d595ee_15 e :=
  established_iff check_c2c574d595ee_15 e
example : tests check_c2c574d595ee_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第四十二条（节选）　常务委员会可以运用现代信息技术，建立健全代表履职网络平台，为代表依法履职、加强履职学习培训等提供便利和服务。
许可条件与完整事项
-/
def check_c2c574d595ee_42 : Rule := ⟨.may, none, some "常务委员会", .none, "运用现代信息技术，建立健全代表履职网络平台，为代表依法履职、加强履职学习培训等提供便利和服务"⟩
theorem rule_c2c574d595ee_42 (e : Evidence) :
    review check_c2c574d595ee_42 e = .allowed ↔ established check_c2c574d595ee_42 e :=
  established_iff check_c2c574d595ee_42 e
example : tests check_c2c574d595ee_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第四十四条（节选）　常务委员会主任会议可以围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的建议、批评和意见。
许可条件与完整事项
-/
def check_c2c574d595ee_44 : Rule := ⟨.may, none, some "常务委员会主任会议", .none, "围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的建议、批评和意见"⟩
theorem rule_c2c574d595ee_44 (e : Evidence) :
    review check_c2c574d595ee_44 e = .allowed ↔ established check_c2c574d595ee_44 e :=
  established_iff check_c2c574d595ee_44 e
example : tests check_c2c574d595ee_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第十一条（节选）　农民技术人员经考核符合条件的，可以按照有关规定授予相应的技术职称，并发给证书。
许可条件与完整事项
-/
def check_d0c79d6bb059_11 : Rule := ⟨.may, some "农民技术人员经考核符合条件的", none, .none, "按照有关规定授予相应的技术职称，并发给证书"⟩
theorem rule_d0c79d6bb059_11 (e : Evidence) :
    review check_d0c79d6bb059_11 e = .allowed ↔ established check_d0c79d6bb059_11 e :=
  established_iff check_d0c79d6bb059_11 e
example : tests check_d0c79d6bb059_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第二十二条（节选）　工会代表职工可以就劳动报酬、工作时间、休息休假、保险福利、劳动安全卫生、技能人才待遇、女职工权益维护以及职业培训等事项，与企业、事业单位、社会组织签订集体合同。
许可条件与完整事项
-/
def check_b6dee3f2f244_22 : Rule := ⟨.may, none, some "工会代表职工", .none, "就劳动报酬、工作时间、休息休假、保险福利、劳动安全卫生、技能人才待遇、女职工权益维护以及职业培训等事项，与企业、事业单位、社会组织签订集体合同"⟩
theorem rule_b6dee3f2f244_22 (e : Evidence) :
    review check_b6dee3f2f244_22 e = .allowed ↔ established check_b6dee3f2f244_22 e :=
  established_iff check_b6dee3f2f244_22 e
example : tests check_b6dee3f2f244_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第三十二条（节选）　市、区总工会可以建立法律服务机构，依法为所属工会和职工提供法律援助等法律服务。
许可条件与完整事项
-/
def check_b6dee3f2f244_32 : Rule := ⟨.may, none, some "市、区总工会", .none, "建立法律服务机构，依法为所属工会和职工提供法律援助等法律服务"⟩
theorem rule_b6dee3f2f244_32 (e : Evidence) :
    review check_b6dee3f2f244_32 e = .allowed ↔ established check_b6dee3f2f244_32 e :=
  established_iff check_b6dee3f2f244_32 e
example : tests check_b6dee3f2f244_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第二十五条（节选）　市和区气象主管机构可以利用机场、火车站、主要交通干道、旅游景区、繁华地区以及人员密集的公共场所设有的公共信息播发设施，播发灾害性天气警报信息。
许可条件与完整事项
-/
def check_de0bb4aa3ade_25 : Rule := ⟨.may, none, some "市和区气象主管机构", .none, "利用机场、火车站、主要交通干道、旅游景区、繁华地区以及人员密集的公共场所设有的公共信息播发设施，播发灾害性天气警报信息"⟩
theorem rule_de0bb4aa3ade_25 (e : Evidence) :
    review check_de0bb4aa3ade_25 e = .allowed ↔ established check_de0bb4aa3ade_25 e :=
  established_iff check_de0bb4aa3ade_25 e
example : tests check_de0bb4aa3ade_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第五十一条（节选）　政府有关部门可以采用在线监测和现场检测等方式，掌握公共机构、大型公共建筑、重点用能单位和其他用能单位的用能情况。
许可条件与方式
-/
def check_5f0023bddd78_51 : Rule := ⟨.may, none, some "政府有关部门", .method "采用在线监测和现场检测等方式", "掌握公共机构、大型公共建筑、重点用能单位和其他用能单位的用能情况"⟩
theorem rule_5f0023bddd78_51 (e : Evidence) :
    review check_5f0023bddd78_51 e = .allowed ↔ established check_5f0023bddd78_51 e :=
  established_iff check_5f0023bddd78_51 e
example : tests check_5f0023bddd78_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第八条（节选）　审计机关可以依法对国家和本市重大经济社会政策措施贯彻落实情况，预算管理情况，国有资源、国有资产管理使用，以及其他与财政收支有关的特定事项进行专项审计调查。
许可条件与完整事项
-/
def check_acffbde165ae_8 : Rule := ⟨.may, none, some "审计机关", .none, "依法对国家和本市重大经济社会政策措施贯彻落实情况，预算管理情况，国有资源、国有资产管理使用，以及其他与财政收支有关的特定事项进行专项审计调查"⟩
theorem rule_acffbde165ae_8 (e : Evidence) :
    review check_acffbde165ae_8 e = .allowed ↔ established check_acffbde165ae_8 e :=
  established_iff check_acffbde165ae_8 e
example : tests check_acffbde165ae_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第二十八条（节选）　审计机关可以根据审计工作需要，聘请具有与审计事项相关专业知识的人员参加审计工作。
许可条件与依据
-/
def check_acffbde165ae_28 : Rule := ⟨.may, none, some "审计机关", .basis "根据审计工作需要", "聘请具有与审计事项相关专业知识的人员参加审计工作"⟩
theorem rule_acffbde165ae_28 (e : Evidence) :
    review check_acffbde165ae_28 e = .allowed ↔ established check_acffbde165ae_28 e :=
  established_iff check_acffbde165ae_28 e
example : tests check_acffbde165ae_28 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第十二条（节选）　乡镇人民政府、街道办事处可以根据申请人数、实际可容纳的摊位数量和有效期限，对符合条件的准予备案。
许可条件与完整事项
-/
def check_02061cc0a627_12 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处", .none, "根据申请人数、实际可容纳的摊位数量和有效期限，对符合条件的准予备案"⟩
theorem rule_02061cc0a627_12 (e : Evidence) :
    review check_02061cc0a627_12 e = .allowed ↔ established check_02061cc0a627_12 e :=
  established_iff check_02061cc0a627_12 e
example : tests check_02061cc0a627_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第十一条（节选）　就业困难人员有权向公共就业服务机构了解有关就业援助的法律、法规、政策和办事程序，免费享受公共就业服务机构提供的就业服务。
行使条件与完整事项
-/
def check_41920b4784ac_11 : Rule := ⟨.right, none, some "就业困难人员", .none, "向公共就业服务机构了解有关就业援助的法律、法规、政策和办事程序，免费享受公共就业服务机构提供的就业服务"⟩
theorem rule_41920b4784ac_11 (e : Evidence) :
    review check_41920b4784ac_11 e = .entitled ↔ established check_41920b4784ac_11 e :=
  established_iff check_41920b4784ac_11 e
example : tests check_41920b4784ac_11 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第十六条（节选）　本市失业保险基金按照国家和本市有关规定，可以用于就业援助工作。
许可条件与完整事项
-/
def check_41920b4784ac_16 : Rule := ⟨.may, some "本市失业保险基金按照国家和本市有关规定", none, .none, "用于就业援助工作"⟩
theorem rule_41920b4784ac_16 (e : Evidence) :
    review check_41920b4784ac_16 e = .allowed ↔ established check_41920b4784ac_16 e :=
  established_iff check_41920b4784ac_16 e
example : tests check_41920b4784ac_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第六十四条（节选）　施工总承包单位与建设单位可以按照本市有关规定，在施工总承包合同中约定施工质量保修担保方式。
许可条件与依据
-/
def check_635dcb8af2d1_64 : Rule := ⟨.may, none, some "施工总承包单位与建设单位", .basis "按照本市有关规定", "在施工总承包合同中约定施工质量保修担保方式"⟩
theorem rule_635dcb8af2d1_64 (e : Evidence) :
    review check_635dcb8af2d1_64 e = .allowed ↔ established check_635dcb8af2d1_64 e :=
  established_iff check_635dcb8af2d1_64 e
example : tests check_635dcb8af2d1_64 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第三十一条（节选）　各级人民政府及其有关部门可以依法通过购买服务等方式，支持志愿服务运营管理、教育培训、事业发展等，并依照国家有关规定向社会公开政府购买服务的项目目录、服务标准、资金预算等相关情况。
许可条件与完整事项
-/
def check_1c2eccfbe339_31 : Rule := ⟨.may, none, some "各级人民政府及其有关部门", .none, "依法通过购买服务等方式，支持志愿服务运营管理、教育培训、事业发展等，并依照国家有关规定向社会公开政府购买服务的项目目录、服务标准、资金预算等相关情况"⟩
theorem rule_1c2eccfbe339_31 (e : Evidence) :
    review check_1c2eccfbe339_31 e = .allowed ↔ established check_1c2eccfbe339_31 e :=
  established_iff check_1c2eccfbe339_31 e
example : tests check_1c2eccfbe339_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第三十九条（节选）　志愿者在志愿服务活动中支出交通、食宿、通讯等必要费用的，志愿服务组织可以根据实际情况，给予适当的补贴。
许可条件与依据
-/
def check_1c2eccfbe339_39 : Rule := ⟨.may, some "志愿者在志愿服务活动中支出交通、食宿、通讯等必要费用的", some "志愿服务组织", .basis "根据实际情况", "给予适当的补贴"⟩
theorem rule_1c2eccfbe339_39 (e : Evidence) :
    review check_1c2eccfbe339_39 e = .allowed ↔ established check_1c2eccfbe339_39 e :=
  established_iff check_1c2eccfbe339_39 e
example : tests check_1c2eccfbe339_39 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第四十条（节选）　志愿服务组织可以通过服务积分、时间储蓄以及会员互助等方式，激励本组织志愿者参与志愿服务活动。
许可条件与方式
-/
def check_1c2eccfbe339_40 : Rule := ⟨.may, none, some "志愿服务组织", .method "通过服务积分、时间储蓄以及会员互助等方式", "激励本组织志愿者参与志愿服务活动"⟩
theorem rule_1c2eccfbe339_40 (e : Evidence) :
    review check_1c2eccfbe339_40 e = .allowed ↔ established check_1c2eccfbe339_40 e :=
  established_iff check_1c2eccfbe339_40 e
example : tests check_1c2eccfbe339_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第三十三条（节选）　连锁经营企业设置牌匾标识的，可以沿用同一品牌的设计风格和色调，并与建筑物外立面造型、街区文化特色、周边景观相协调。
许可条件与完整事项
-/
def check_a7be32fafc73_33 : Rule := ⟨.may, some "连锁经营企业设置牌匾标识的", none, .none, "沿用同一品牌的设计风格和色调，并与建筑物外立面造型、街区文化特色、周边景观相协调"⟩
theorem rule_a7be32fafc73_33 (e : Evidence) :
    review check_a7be32fafc73_33 e = .allowed ↔ established check_a7be32fafc73_33 e :=
  established_iff check_a7be32fafc73_33 e
example : tests check_a7be32fafc73_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第四十五条（节选）　在国家重大活动期间，市人民政府可以依照法律、法规、规章的规定，决定对一定区域范围内的户外广告设施采取临时管理措施；
许可条件与依据
-/
def check_a7be32fafc73_45 : Rule := ⟨.may, some "在国家重大活动期间", some "市人民政府", .basis "依照法律、法规、规章的规定", "决定对一定区域范围内的户外广告设施采取临时管理措施"⟩
theorem rule_a7be32fafc73_45 (e : Evidence) :
    review check_a7be32fafc73_45 e = .allowed ↔ established check_a7be32fafc73_45 e :=
  established_iff check_a7be32fafc73_45 e
example : tests check_a7be32fafc73_45 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第四十二条（节选）　有关行政监督部门进行执法监督检查时，有权调取和查阅有关文件，调查、核实有关情况。
行使条件与完整事项
-/
def check_2acedd4bc502_42 : Rule := ⟨.right, some "有关行政监督部门进行执法监督检查时", none, .none, "调取和查阅有关文件，调查、核实有关情况"⟩
theorem rule_2acedd4bc502_42 (e : Evidence) :
    review check_2acedd4bc502_42 e = .entitled ↔ established check_2acedd4bc502_42 e :=
  established_iff check_2acedd4bc502_42 e
example : tests check_2acedd4bc502_42 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第十七条（节选）　区人民政府可以按照全市统一规划，建设本区域大数据中心，将公共数据资源纳入统一管理。
许可条件与依据
-/
def check_38d40b066a52_17 : Rule := ⟨.may, none, some "区人民政府", .basis "按照全市统一规划", "建设本区域大数据中心，将公共数据资源纳入统一管理"⟩
theorem rule_38d40b066a52_17 (e : Evidence) :
    review check_38d40b066a52_17 e = .allowed ↔ established check_38d40b066a52_17 e :=
  established_iff check_38d40b066a52_17 e
example : tests check_38d40b066a52_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第五十九条（节选）　在大型活动中因发生不文明行为造成严重不良影响的，首都精神文明建设委员会和各区精神文明建设委员会办事机构可以约谈大型活动的主办、承办单位，责令整改；
许可条件与完整事项
-/
def check_f169fc7964b5_59 : Rule := ⟨.may, some "在大型活动中因发生不文明行为造成严重不良影响的", some "首都精神文明建设委员会和各区精神文明建设委员会办事机构", .none, "约谈大型活动的主办、承办单位，责令整改"⟩
theorem rule_f169fc7964b5_59 (e : Evidence) :
    review check_f169fc7964b5_59 e = .allowed ↔ established check_f169fc7964b5_59 e :=
  established_iff check_f169fc7964b5_59 e
example : tests check_f169fc7964b5_59 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第二十九条（节选）　旅游行业组织可以根据旅游业经营状况，发布本市旅游产品和服务的诚信指导价，对旅游经营者的不合理低价经营行为进行调查，对扰乱旅游市场秩序的行为进行曝光和谴责。
许可条件与依据
-/
def check_4c578a87a59e_29 : Rule := ⟨.may, none, some "旅游行业组织", .basis "根据旅游业经营状况", "发布本市旅游产品和服务的诚信指导价，对旅游经营者的不合理低价经营行为进行调查，对扰乱旅游市场秩序的行为进行曝光和谴责"⟩
theorem rule_4c578a87a59e_29 (e : Evidence) :
    review check_4c578a87a59e_29 e = .allowed ↔ established check_4c578a87a59e_29 e :=
  established_iff check_4c578a87a59e_29 e
example : tests check_4c578a87a59e_29 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第六十三条（节选）　旅游行政部门和有关部门可以根据旅游经营者的信用状况，实行分级分类管理，对有不良信用记录的旅游经营者进行重点管理，增加检查频次；
许可条件与依据
-/
def check_4c578a87a59e_63 : Rule := ⟨.may, none, some "旅游行政部门和有关部门", .basis "根据旅游经营者的信用状况", "实行分级分类管理，对有不良信用记录的旅游经营者进行重点管理，增加检查频次"⟩
theorem rule_4c578a87a59e_63 (e : Evidence) :
    review check_4c578a87a59e_63 e = .allowed ↔ established check_4c578a87a59e_63 e :=
  established_iff check_4c578a87a59e_63 e
example : tests check_4c578a87a59e_63 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第六条（节选）　残疾人联合会、老年人组织、妇女联合会等有关组织可以邀请人大代表、政协委员、专家学者、市民代表等担任监督员，对无障碍环境建设和管理进行监督，向有关部门提出意见和建议；
许可条件与完整事项
-/
def check_79c697495497_6 : Rule := ⟨.may, none, some "残疾人联合会、老年人组织、妇女联合会等有关组织", .none, "邀请人大代表、政协委员、专家学者、市民代表等担任监督员，对无障碍环境建设和管理进行监督，向有关部门提出意见和建议"⟩
theorem rule_79c697495497_6 (e : Evidence) :
    review check_79c697495497_6 e = .allowed ↔ established check_79c697495497_6 e :=
  established_iff check_79c697495497_6 e
example : tests check_79c697495497_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第十五条（节选）　待建土地、空闲厂区、边角空地、未移交道路等场所闲置的，可以由区人民政府负责组织协调，设置临时停车设施。
许可条件与完整事项
-/
def check_68a446d89fc1_15 : Rule := ⟨.may, some "待建土地、空闲厂区、边角空地、未移交道路等场所闲置的", none, .none, "由区人民政府负责组织协调，设置临时停车设施"⟩
theorem rule_68a446d89fc1_15 (e : Evidence) :
    review check_68a446d89fc1_15 e = .allowed ↔ established check_68a446d89fc1_15 e :=
  established_iff check_68a446d89fc1_15 e
example : tests check_68a446d89fc1_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第十六条（节选）　利用地下空间资源单独选址建设公共停车设施的，建设单位可以依法单独办理规划和土地手续，并取得规划用地许可证和权属证明；
许可条件与完整事项
-/
def check_68a446d89fc1_16 : Rule := ⟨.may, some "利用地下空间资源单独选址建设公共停车设施的", some "建设单位", .none, "依法单独办理规划和土地手续，并取得规划用地许可证和权属证明"⟩
theorem rule_68a446d89fc1_16 (e : Evidence) :
    review check_68a446d89fc1_16 e = .allowed ↔ established check_68a446d89fc1_16 e :=
  established_iff check_68a446d89fc1_16 e
example : tests check_68a446d89fc1_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第三十八条（节选）　区人民政府可以采取向社会购买服务的方式，委托专业化停车企业对道路停车进行管理。
许可条件与方式
-/
def check_68a446d89fc1_38 : Rule := ⟨.may, none, some "区人民政府", .method "采取向社会购买服务的方式", "委托专业化停车企业对道路停车进行管理"⟩
theorem rule_68a446d89fc1_38 (e : Evidence) :
    review check_68a446d89fc1_38 e = .allowed ↔ established check_68a446d89fc1_38 e :=
  established_iff check_68a446d89fc1_38 e
example : tests check_68a446d89fc1_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第九条（节选）　市人民政府可以根据国家水环境质量标准、本市水环境质量目标及经济、技术条件，制定本市水污染物排放标准，严格控制水污染物排放，定期对标准进行评估并适时修订。
许可条件与依据
-/
def check_c07088b7d566_9 : Rule := ⟨.may, none, some "市人民政府", .basis "根据国家水环境质量标准、本市水环境质量目标及经济、技术条件", "制定本市水污染物排放标准，严格控制水污染物排放，定期对标准进行评估并适时修订"⟩
theorem rule_c07088b7d566_9 (e : Evidence) :
    review check_c07088b7d566_9 e = .allowed ↔ established check_c07088b7d566_9 e :=
  established_iff check_c07088b7d566_9 e
example : tests check_c07088b7d566_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第二十六条（节选）　在水环境质量达标之前，市人民政府可以根据本市水资源特点和水环境容量状况，采取更加严格的水污染防治措施。
许可条件与依据
-/
def check_c07088b7d566_26 : Rule := ⟨.may, some "在水环境质量达标之前", some "市人民政府", .basis "根据本市水资源特点和水环境容量状况", "采取更加严格的水污染防治措施"⟩
theorem rule_c07088b7d566_26 (e : Evidence) :
    review check_c07088b7d566_26 e = .allowed ↔ established check_c07088b7d566_26 e :=
  established_iff check_c07088b7d566_26 e
example : tests check_c07088b7d566_26 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第五十六条（节选）　市人民政府可以根据饮用水水源保护的需要，调整饮用水水源保护区和准保护区的范围，确保饮用水安全。
许可条件与依据
-/
def check_c07088b7d566_56 : Rule := ⟨.may, none, some "市人民政府", .basis "根据饮用水水源保护的需要", "调整饮用水水源保护区和准保护区的范围，确保饮用水安全"⟩
theorem rule_c07088b7d566_56 (e : Evidence) :
    review check_c07088b7d566_56 e = .allowed ↔ established check_c07088b7d566_56 e :=
  established_iff check_c07088b7d566_56 e
example : tests check_c07088b7d566_56 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第九十三条（节选）　生态环境部门和有关社会团体可以依法支持因水污染受到损害的当事人向人民法院提起诉讼，并在确定污染源、污染范围及污染造成的损失等事故调查方面为当事人提供支持。
许可条件与完整事项
-/
def check_c07088b7d566_93 : Rule := ⟨.may, none, some "生态环境部门和有关社会团体", .none, "依法支持因水污染受到损害的当事人向人民法院提起诉讼，并在确定污染源、污染范围及污染造成的损失等事故调查方面为当事人提供支持"⟩
theorem rule_c07088b7d566_93 (e : Evidence) :
    review check_c07088b7d566_93 e = .allowed ↔ established check_c07088b7d566_93 e :=
  established_iff check_c07088b7d566_93 e
example : tests check_c07088b7d566_93 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第十一条（节选）　乡、镇人民政府可以按照管辖权限组织编制本乡、镇河湖治理及保护管理规划，报区水行政主管部门批准。
许可条件与依据
-/
def check_67ba9cb96090_11 : Rule := ⟨.may, none, some "乡、镇人民政府", .basis "按照管辖权限组织编制本乡、镇河湖治理及保护管理规划", "报区水行政主管部门批准"⟩
theorem rule_67ba9cb96090_11 (e : Evidence) :
    review check_67ba9cb96090_11 e = .allowed ↔ established check_67ba9cb96090_11 e :=
  established_iff check_67ba9cb96090_11 e
example : tests check_67ba9cb96090_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第七十条（节选）　根据灭火救援、执勤训练等需要，可以调动单位专职消防队参与相关工作。
许可条件与完整事项
-/
def check_e9ae54ac125c_70 : Rule := ⟨.may, some "根据灭火救援、执勤训练等需要", none, .none, "调动单位专职消防队参与相关工作"⟩
theorem rule_e9ae54ac125c_70 (e : Evidence) :
    review check_e9ae54ac125c_70 e = .allowed ↔ established check_e9ae54ac125c_70 e :=
  established_iff check_e9ae54ac125c_70 e
example : tests check_e9ae54ac125c_70 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第七十五条（节选）　消防监管部门有权根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失。
行使条件与完整事项
-/
def check_e9ae54ac125c_75 : Rule := ⟨.right, none, some "消防监管部门", .none, "根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失"⟩
theorem rule_e9ae54ac125c_75 (e : Evidence) :
    review check_e9ae54ac125c_75 e = .entitled ↔ established check_e9ae54ac125c_75 e :=
  established_iff check_e9ae54ac125c_75 e
example : tests check_e9ae54ac125c_75 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第十二条（节选）　市、有关区人民政府可以组织统计、规划和自然资源、生态环境、水务、农业农村、园林绿化、气象等部门开展森林、耕地、草地、湿地等生态系统生态服务价值评估研究，建立测算指标体系和统计制度，为建立健全生态产品价值实现机制提供支撑。
许可条件与完整事项
-/
def check_3c0366df0d92_12 : Rule := ⟨.may, none, some "市、有关区人民政府", .none, "组织统计、规划和自然资源、生态环境、水务、农业农村、园林绿化、气象等部门开展森林、耕地、草地、湿地等生态系统生态服务价值评估研究，建立测算指标体系和统计制度，为建立健全生态产品价值实现机制提供支撑"⟩
theorem rule_3c0366df0d92_12 (e : Evidence) :
    review check_3c0366df0d92_12 e = .allowed ↔ established check_3c0366df0d92_12 e :=
  established_iff check_3c0366df0d92_12 e
example : tests check_3c0366df0d92_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第四十九条（节选）　法律规定的机关和有关组织可以依法对污染环境、破坏生态等损害社会公共利益的行为提起诉讼。
许可条件与完整事项
-/
def check_3c0366df0d92_49 : Rule := ⟨.may, none, some "法律规定的机关和有关组织", .none, "依法对污染环境、破坏生态等损害社会公共利益的行为提起诉讼"⟩
theorem rule_3c0366df0d92_49 (e : Evidence) :
    review check_3c0366df0d92_49 e = .allowed ↔ established check_3c0366df0d92_49 e :=
  established_iff check_3c0366df0d92_49 e
example : tests check_3c0366df0d92_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第三十二条（节选）　再生资源回收经营者可以采取固定站点回收、定时定点回收、上门回收等方式，开展回收服务，方便单位和个人交售可回收物品。
许可条件与方式
-/
def check_1cbc7a1b3f49_32 : Rule := ⟨.may, none, some "再生资源回收经营者", .method "采取固定站点回收、定时定点回收、上门回收等方式", "开展回收服务，方便单位和个人交售可回收物品"⟩
theorem rule_1cbc7a1b3f49_32 (e : Evidence) :
    review check_1cbc7a1b3f49_32 e = .allowed ↔ established check_1cbc7a1b3f49_32 e :=
  established_iff check_1cbc7a1b3f49_32 e
example : tests check_1cbc7a1b3f49_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第七十条（节选）　区人民政府根据本地区经济社会发展的需要，可以依照市人民政府的相关规定，对在新城中心区内从事昼运的货运车辆实行总量控制。
许可条件与依据
-/
def check_80728dd05c7f_70 : Rule := ⟨.may, some "区人民政府根据本地区经济社会发展的需要", none, .basis "依照市人民政府的相关规定", "对在新城中心区内从事昼运的货运车辆实行总量控制"⟩
theorem rule_80728dd05c7f_70 (e : Evidence) :
    review check_80728dd05c7f_70 e = .allowed ↔ established check_80728dd05c7f_70 e :=
  established_iff check_80728dd05c7f_70 e
example : tests check_80728dd05c7f_70 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第四十二条（节选）　市人民政府可以根据城市道路交通状况、技术发展趋势和市民出行的实际需要，对特定种类的非机动车实行数量调控。
许可条件与依据
-/
def check_3b6d4c5db074_42 : Rule := ⟨.may, none, some "市人民政府", .basis "根据城市道路交通状况、技术发展趋势和市民出行的实际需要", "对特定种类的非机动车实行数量调控"⟩
theorem rule_3b6d4c5db074_42 (e : Evidence) :
    review check_3b6d4c5db074_42 e = .allowed ↔ established check_3b6d4c5db074_42 e :=
  established_iff check_3b6d4c5db074_42 e
example : tests check_3b6d4c5db074_42 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第二十一条（节选）　经海关批准，开发区可以设立保税仓库、保税工厂和保税生产资料市场。
许可条件与完整事项
-/
def check_a4db9d566f2a_21 : Rule := ⟨.may, some "经海关批准", some "开发区", .none, "设立保税仓库、保税工厂和保税生产资料市场"⟩
theorem rule_a4db9d566f2a_21 (e : Evidence) :
    review check_a4db9d566f2a_21 e = .allowed ↔ established check_a4db9d566f2a_21 e :=
  established_iff check_a4db9d566f2a_21 e
example : tests check_a4db9d566f2a_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
