import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第五条（节选）　净月区管委会可以根据生态环境保护的需要，在净月潭风景区内设置封闭管理区域和非开放区域。
许可条件与依据
-/
def check_af72032b615f_5 : Rule := ⟨.may, none, some "净月区管委会", .basis "根据生态环境保护的需要", "在净月潭风景区内设置封闭管理区域和非开放区域"⟩
theorem rule_af72032b615f_5 (e : Evidence) :
    review check_af72032b615f_5 e = .allowed ↔ established check_af72032b615f_5 e :=
  established_iff check_af72032b615f_5 e
example : tests check_af72032b615f_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第五十三条（节选）　市、县（市）区人民政府按照规定，可以通过建设人才公寓、发放住房补助、接收返乡入乡人员子女入学、完善社保关系转移等，为返乡入乡人员及其家属提供便捷服务。
许可条件与完整事项
-/
def check_d99aee4c0f45_53 : Rule := ⟨.may, some "市、县（市）区人民政府按照规定", none, .none, "通过建设人才公寓、发放住房补助、接收返乡入乡人员子女入学、完善社保关系转移等，为返乡入乡人员及其家属提供便捷服务"⟩
theorem rule_d99aee4c0f45_53 (e : Evidence) :
    review check_d99aee4c0f45_53 e = .allowed ↔ established check_d99aee4c0f45_53 e :=
  established_iff check_d99aee4c0f45_53 e
example : tests check_d99aee4c0f45_53 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第十八条（节选）　高等学校、科研院所的科技人员经所在单位同意，可以在科技型企业兼职并按照规定获得报酬。
许可条件与完整事项
-/
def check_fd0676113048_18 : Rule := ⟨.may, some "高等学校、科研院所的科技人员经所在单位同意", none, .none, "在科技型企业兼职并按照规定获得报酬"⟩
theorem rule_fd0676113048_18 (e : Evidence) :
    review check_fd0676113048_18 e = .allowed ↔ established check_fd0676113048_18 e :=
  established_iff check_fd0676113048_18 e
example : tests check_fd0676113048_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第三十七条（节选）　企事业单位可以对高层次人才、高技能人才实行协议工资制、项目工资制和年薪制等多种分配形式，提高科研人员薪酬。
许可条件与完整事项
-/
def check_fd0676113048_37 : Rule := ⟨.may, none, some "企事业单位", .none, "对高层次人才、高技能人才实行协议工资制、项目工资制和年薪制等多种分配形式，提高科研人员薪酬"⟩
theorem rule_fd0676113048_37 (e : Evidence) :
    review check_fd0676113048_37 e = .allowed ↔ established check_fd0676113048_37 e :=
  established_iff check_fd0676113048_37 e
example : tests check_fd0676113048_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第十条（节选）　经主任会议决定，可以组织公民旁听会议。
许可条件与完整事项
-/
def check_9873515ea450_10 : Rule := ⟨.may, some "经主任会议决定", none, .none, "组织公民旁听会议"⟩
theorem rule_9873515ea450_10 (e : Evidence) :
    review check_9873515ea450_10 e = .allowed ↔ established check_9873515ea450_10 e :=
  established_iff check_9873515ea450_10 e
example : tests check_9873515ea450_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第十九条（节选）　根据工作需要，主任会议可以委托常务委员会办事机构代主任会议起草议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_9873515ea450_19 : Rule := ⟨.may, some "根据工作需要", some "主任会议", .none, "委托常务委员会办事机构代主任会议起草议案草案，并向常务委员会会议作说明"⟩
theorem rule_9873515ea450_19 (e : Evidence) :
    review check_9873515ea450_19 e = .allowed ↔ established check_9873515ea450_19 e :=
  established_iff check_9873515ea450_19 e
example : tests check_9873515ea450_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第三十二条（节选）　在常务委员会会议审议专项工作报告前，可以交有关专门委员会进行审议，提出意见。
许可条件与完整事项
-/
def check_9873515ea450_32 : Rule := ⟨.may, some "在常务委员会会议审议专项工作报告前", none, .none, "交有关专门委员会进行审议，提出意见"⟩
theorem rule_9873515ea450_32 (e : Evidence) :
    review check_9873515ea450_32 e = .allowed ↔ established check_9873515ea450_32 e :=
  established_iff check_9873515ea450_32 e
example : tests check_9873515ea450_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第三十三条（节选）　常务委员会全体会议听取报告后，可以由分组会议进行审议。
许可条件与完整事项
-/
def check_9873515ea450_33 : Rule := ⟨.may, some "常务委员会全体会议听取报告后", none, .none, "由分组会议进行审议"⟩
theorem rule_9873515ea450_33 (e : Evidence) :
    review check_9873515ea450_33 e = .allowed ↔ established check_9873515ea450_33 e :=
  established_iff check_9873515ea450_33 e
example : tests check_9873515ea450_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第十一条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_ba56b5dabdff_11 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_ba56b5dabdff_11 (e : Evidence) :
    review check_ba56b5dabdff_11 e = .allowed ↔ established check_ba56b5dabdff_11 e :=
  established_iff check_ba56b5dabdff_11 e
example : tests check_ba56b5dabdff_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第二十八条（节选）　专门委员会会议审议代表提出的议案时，可以邀请领衔提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_ba56b5dabdff_28 : Rule := ⟨.may, some "专门委员会会议审议代表提出的议案时", none, .none, "邀请领衔提案人列席会议，发表意见"⟩
theorem rule_ba56b5dabdff_28 (e : Evidence) :
    review check_ba56b5dabdff_28 e = .allowed ↔ established check_ba56b5dabdff_28 e :=
  established_iff check_ba56b5dabdff_28 e
example : tests check_ba56b5dabdff_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第三十条（节选）　主席团可以同时交有关专门委员会进行审议，并提出报告，再由主席团审议决定提请大会全体会议表决。
许可条件与完整事项
-/
def check_ba56b5dabdff_30 : Rule := ⟨.may, none, some "主席团", .none, "同时交有关专门委员会进行审议，并提出报告，再由主席团审议决定提请大会全体会议表决"⟩
theorem rule_ba56b5dabdff_30 (e : Evidence) :
    review check_ba56b5dabdff_30 e = .allowed ↔ established check_ba56b5dabdff_30 e :=
  established_iff check_ba56b5dabdff_30 e
example : tests check_ba56b5dabdff_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第十七条（节选）　学校的体育设施向公众开放时，可以以体育俱乐部的形式办理民办非企业登记手续，按照有关部门批准的标准收取费用。
许可条件与完整事项
-/
def check_a12901c45cbf_17 : Rule := ⟨.may, some "学校的体育设施向公众开放时", none, .none, "以体育俱乐部的形式办理民办非企业登记手续，按照有关部门批准的标准收取费用"⟩
theorem rule_a12901c45cbf_17 (e : Evidence) :
    review check_a12901c45cbf_17 e = .allowed ↔ established check_a12901c45cbf_17 e :=
  established_iff check_a12901c45cbf_17 e
example : tests check_a12901c45cbf_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第三十五条（节选）　居（村）民委员会、业主委员会、物业服务企业可以根据本区域内养犬的实际情况组织制定养犬公约，对养犬人违法养犬的行为予以劝阻，并向有关部门报告。
许可条件与完整事项
-/
def check_f608e370159b_35 : Rule := ⟨.may, none, some "居（村）民委员会、业主委员会、物业服务企业", .none, "根据本区域内养犬的实际情况组织制定养犬公约，对养犬人违法养犬的行为予以劝阻，并向有关部门报告"⟩
theorem rule_f608e370159b_35 (e : Evidence) :
    review check_f608e370159b_35 e = .allowed ↔ established check_f608e370159b_35 e :=
  established_iff check_f608e370159b_35 e
example : tests check_f608e370159b_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第十七条（节选）　市、县（市）区人民政府可以采取公建民营、民办公助、委托管理等多种方式，引导、支持社会力量建设和运营养老服务设施。
许可条件与方式
-/
def check_1f7058b70cb9_17 : Rule := ⟨.may, none, some "市、县（市）区人民政府", .method "采取公建民营、民办公助、委托管理等多种方式", "引导、支持社会力量建设和运营养老服务设施"⟩
theorem rule_1f7058b70cb9_17 (e : Evidence) :
    review check_1f7058b70cb9_17 e = .allowed ↔ established check_1f7058b70cb9_17 e :=
  established_iff check_1f7058b70cb9_17 e
example : tests check_1f7058b70cb9_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第十一条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_3808b0159140_11 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_3808b0159140_11 (e : Evidence) :
    review check_3808b0159140_11 e = .allowed ↔ established check_3808b0159140_11 e :=
  established_iff check_3808b0159140_11 e
example : tests check_3808b0159140_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第二十九条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_3808b0159140_29 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_3808b0159140_29 (e : Evidence) :
    review check_3808b0159140_29 e = .allowed ↔ established check_3808b0159140_29 e :=
  established_iff check_3808b0159140_29 e
example : tests check_3808b0159140_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第四十三条（节选）　市人民政府、长春军分区、市中级人民法院、市人民检察院、专门委员会和县（市）、区人民代表大会常务委员会可以向常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_3808b0159140_43 : Rule := ⟨.may, none, some "市人民政府、长春军分区、市中级人民法院、市人民检察院、专门委员会和县（市）、区人民代表大会常务委员会", .none, "向常务委员会提出法规解释要求"⟩
theorem rule_3808b0159140_43 (e : Evidence) :
    review check_3808b0159140_43 e = .allowed ↔ established check_3808b0159140_43 e :=
  established_iff check_3808b0159140_43 e
example : tests check_3808b0159140_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第五十五条（节选）　法规根据内容需要，可以分章、节、条、款、项、目；
许可条件与完整事项
-/
def check_3808b0159140_55 : Rule := ⟨.may, some "法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_3808b0159140_55 (e : Evidence) :
    review check_3808b0159140_55 e = .allowed ↔ established check_3808b0159140_55 e :=
  established_iff check_3808b0159140_55 e
example : tests check_3808b0159140_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第九条（节选）　房屋征收部门可以委托其所属的房屋征收实施单位，承担房屋征收与补偿的具体工作。
许可条件与完整事项
-/
def check_71d2fef7b361_9 : Rule := ⟨.may, none, some "房屋征收部门", .none, "委托其所属的房屋征收实施单位，承担房屋征收与补偿的具体工作"⟩
theorem rule_71d2fef7b361_9 (e : Evidence) :
    review check_71d2fef7b361_9 e = .allowed ↔ established check_71d2fef7b361_9 e :=
  established_iff check_71d2fef7b361_9 e
example : tests check_71d2fef7b361_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第二十二条（节选）　社区居民委员会、村民委员会可以依托社区综合服务设施建立志愿服务站（点），搭建志愿者、服务对象和服务项目对接平台，以困难群体和特殊人群为重点广泛开展志愿服务。
许可条件与完整事项
-/
def check_913c11d90d70_22 : Rule := ⟨.may, none, some "社区居民委员会、村民委员会", .none, "依托社区综合服务设施建立志愿服务站（点），搭建志愿者、服务对象和服务项目对接平台，以困难群体和特殊人群为重点广泛开展志愿服务"⟩
theorem rule_913c11d90d70_22 (e : Evidence) :
    review check_913c11d90d70_22 e = .allowed ↔ established check_913c11d90d70_22 e :=
  established_iff check_913c11d90d70_22 e
example : tests check_913c11d90d70_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第十一条（节选）　市、县（市）区人民政府可以建立妇女儿童活动（服务）场所，通过政府购买服务、社会捐赠捐助、志愿服务等多种形式为妇女儿童和家庭提供服务。
许可条件与完整事项
-/
def check_9f45e7c83c59_11 : Rule := ⟨.may, none, some "市、县（市）区人民政府", .none, "建立妇女儿童活动（服务）场所，通过政府购买服务、社会捐赠捐助、志愿服务等多种形式为妇女儿童和家庭提供服务"⟩
theorem rule_9f45e7c83c59_11 (e : Evidence) :
    review check_9f45e7c83c59_11 e = .allowed ↔ established check_9f45e7c83c59_11 e :=
  established_iff check_9f45e7c83c59_11 e
example : tests check_9f45e7c83c59_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第四十一条（节选）　用人单位侵害妇女劳动和社会保障权益的，人力资源和社会保障部门可以联合工会、妇女联合会约谈用人单位，依法进行监督，并要求其限期纠正。
许可条件与完整事项
-/
def check_9f45e7c83c59_41 : Rule := ⟨.may, some "用人单位侵害妇女劳动和社会保障权益的", some "人力资源和社会保障部门", .none, "联合工会、妇女联合会约谈用人单位，依法进行监督，并要求其限期纠正"⟩
theorem rule_9f45e7c83c59_41 (e : Evidence) :
    review check_9f45e7c83c59_41 e = .allowed ↔ established check_9f45e7c83c59_41 e :=
  established_iff check_9f45e7c83c59_41 e
example : tests check_9f45e7c83c59_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第四十四条（节选）　交通运输主管部门执法人员监督检查时，可以要求有关单位和人员提供相关许可证件，调阅、复制有关资料，调查了解有关情况。
许可条件与完整事项
-/
def check_b03e8c085231_44 : Rule := ⟨.may, some "交通运输主管部门执法人员监督检查时", none, .none, "要求有关单位和人员提供相关许可证件，调阅、复制有关资料，调查了解有关情况"⟩
theorem rule_b03e8c085231_44 (e : Evidence) :
    review check_b03e8c085231_44 e = .allowed ↔ established check_b03e8c085231_44 e :=
  established_iff check_b03e8c085231_44 e
example : tests check_b03e8c085231_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第二十七条（节选）　本市各级人民政府可以根据民族教育的实际情况，在有关中学中设立民族班，使民族乡、少数民族聚居村有一定数量的少数民族学生入学。
许可条件与依据
-/
def check_0f14257b68c7_27 : Rule := ⟨.may, none, some "本市各级人民政府", .basis "根据民族教育的实际情况", "在有关中学中设立民族班，使民族乡、少数民族聚居村有一定数量的少数民族学生入学"⟩
theorem rule_0f14257b68c7_27 (e : Evidence) :
    review check_0f14257b68c7_27 e = .allowed ↔ established check_0f14257b68c7_27 e :=
  established_iff check_0f14257b68c7_27 e
example : tests check_0f14257b68c7_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第二十六条（节选）　市、县（市）区人民政府可以采取多元化的投融资模式，创新合作方式，鼓励、吸引社会资本参与海绵城市项目的投资、建设和运营管理。
许可条件与完整事项
-/
def check_8538a111b5d9_26 : Rule := ⟨.may, none, some "市、县（市）区人民政府", .none, "采取多元化的投融资模式，创新合作方式，鼓励、吸引社会资本参与海绵城市项目的投资、建设和运营管理"⟩
theorem rule_8538a111b5d9_26 (e : Evidence) :
    review check_8538a111b5d9_26 e = .allowed ↔ established check_8538a111b5d9_26 e :=
  established_iff check_8538a111b5d9_26 e
example : tests check_8538a111b5d9_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第二十三条（节选）　项目承担者在约定转化期限内未实施转化且无正当理由的，项目主管部门可以将该项目形成的科技成果在科技公共服务平台上发布，依法许可他人实施。
许可条件与完整事项
-/
def check_61cff7ee9619_23 : Rule := ⟨.may, some "项目承担者在约定转化期限内未实施转化且无正当理由的", some "项目主管部门", .none, "将该项目形成的科技成果在科技公共服务平台上发布，依法许可他人实施"⟩
theorem rule_61cff7ee9619_23 (e : Evidence) :
    review check_61cff7ee9619_23 e = .allowed ↔ established check_61cff7ee9619_23 e :=
  established_iff check_61cff7ee9619_23 e
example : tests check_61cff7ee9619_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第十二条（节选）　市人民代表大会常务委员会可以与四平市、辽源市人民代表大会常务委员会建立流域保护监督协作机制，协同开展执法检查、视察、专题调研等活动。
许可条件与完整事项
-/
def check_a5f58f2ad871_12 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "与四平市、辽源市人民代表大会常务委员会建立流域保护监督协作机制，协同开展执法检查、视察、专题调研等活动"⟩
theorem rule_a5f58f2ad871_12 (e : Evidence) :
    review check_a5f58f2ad871_12 e = .allowed ↔ established check_a5f58f2ad871_12 e :=
  established_iff check_a5f58f2ad871_12 e
example : tests check_a5f58f2ad871_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第二十二条（节选）　市邮政管理部门根据履行监督管理职责的需要，可以要求邮政企业、快递企业定期报送相关经营信息。
许可条件与完整事项
-/
def check_ecc38452e79c_22 : Rule := ⟨.may, some "市邮政管理部门根据履行监督管理职责的需要", none, .none, "要求邮政企业、快递企业定期报送相关经营信息"⟩
theorem rule_ecc38452e79c_22 (e : Evidence) :
    review check_ecc38452e79c_22 e = .allowed ↔ established check_ecc38452e79c_22 e :=
  established_iff check_ecc38452e79c_22 e
example : tests check_ecc38452e79c_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第二十七条（节选）　度假区管委会可以依据国家和省、市人民政府的规定，结合度假区实际情况，制定相应的鼓励措施和优惠办法。
许可条件与依据
-/
def check_1be11c7ab170_27 : Rule := ⟨.may, none, some "度假区管委会", .basis "依据国家和省、市人民政府的规定", "结合度假区实际情况，制定相应的鼓励措施和优惠办法"⟩
theorem rule_1be11c7ab170_27 (e : Evidence) :
    review check_1be11c7ab170_27 e = .allowed ↔ established check_1be11c7ab170_27 e :=
  established_iff check_1be11c7ab170_27 e
example : tests check_1be11c7ab170_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
