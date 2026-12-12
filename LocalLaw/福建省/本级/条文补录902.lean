import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第二十五条（节选）　业主委员会符合非营利法人登记条件的，可以向物业所在地县（市、区）人民政府民政部门申请登记。
条件许可行为
-/
def check_52156570acf2_25 : Rule := ⟨.may, some "业主委员会符合非营利法人登记条件的", none, "向物业所在地县（市、区）人民政府民政部门申请登记"⟩
theorem rule_52156570acf2_25 (x : Request) :
    basis check_52156570acf2_25 x = .allowed ↔ established check_52156570acf2_25 x :=
  basis_iff check_52156570acf2_25 x
example : tests check_52156570acf2_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第五十七条（节选）　业主委员会可以对未交清专项维修资金的业主依法提起诉讼。
主体许可行为
-/
def check_52156570acf2_57 : Rule := ⟨.may, none, some "业主委员会", "对未交清专项维修资金的业主依法提起诉讼"⟩
theorem rule_52156570acf2_57 (x : Request) :
    basis check_52156570acf2_57 x = .allowed ↔ established check_52156570acf2_57 x :=
  basis_iff check_52156570acf2_57 x
example : tests check_52156570acf2_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第六十五条（节选）　公民、法人和其他组织有权举报危害生态文明建设的行为。
主体权利行使
-/
def check_a6d04900bfbf_65 : Rule := ⟨.right, none, some "公民、法人和其他组织", "举报危害生态文明建设的行为"⟩
theorem rule_a6d04900bfbf_65 (x : Request) :
    basis check_a6d04900bfbf_65 x = .entitled ↔ established check_a6d04900bfbf_65 x :=
  basis_iff check_a6d04900bfbf_65 x
example : tests check_a6d04900bfbf_65 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第五十九条（节选）　公民、法人和其他组织发现任何单位和个人有污染环境和破坏生态行为的，有权向当地生态环境主管部门及其他负有生态环境保护监督管理职责的部门举报。
条件权利行使
-/
def check_476cf185ee3b_59 : Rule := ⟨.right, some "公民、法人和其他组织发现任何单位和个人有污染环境和破坏生态行为的", none, "向当地生态环境主管部门及其他负有生态环境保护监督管理职责的部门举报"⟩
theorem rule_476cf185ee3b_59 (x : Request) :
    basis check_476cf185ee3b_59 x = .entitled ↔ established check_476cf185ee3b_59 x :=
  basis_iff check_476cf185ee3b_59 x
example : tests check_476cf185ee3b_59 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第二十四条（节选）　其他电梯使用管理单位可以配备兼职的安全管理人员。
主体许可行为
-/
def check_28cf3d04b0e9_24 : Rule := ⟨.may, none, some "其他电梯使用管理单位", "配备兼职的安全管理人员"⟩
theorem rule_28cf3d04b0e9_24 (x : Request) :
    basis check_28cf3d04b0e9_24 x = .allowed ↔ established check_28cf3d04b0e9_24 x :=
  basis_iff check_28cf3d04b0e9_24 x
example : tests check_28cf3d04b0e9_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第三十条（节选）　企业、高等院校、科研机构和第三方服务机构可以依法组建知识产权联盟。
主体许可行为
-/
def check_1a181ee11d8c_30 : Rule := ⟨.may, none, some "企业、高等院校、科研机构和第三方服务机构", "依法组建知识产权联盟"⟩
theorem rule_1a181ee11d8c_30 (x : Request) :
    basis check_1a181ee11d8c_30 x = .allowed ↔ established check_1a181ee11d8c_30 x :=
  basis_iff check_1a181ee11d8c_30 x
example : tests check_1a181ee11d8c_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第三十四条（节选）　任何单位和个人有权向知识产权管理部门投诉、举报知识产权违法行为。
主体权利行使
-/
def check_1a181ee11d8c_34 : Rule := ⟨.right, none, some "任何单位和个人", "向知识产权管理部门投诉、举报知识产权违法行为"⟩
theorem rule_1a181ee11d8c_34 (x : Request) :
    basis check_1a181ee11d8c_34 x = .entitled ↔ established check_1a181ee11d8c_34 x :=
  basis_iff check_1a181ee11d8c_34 x
example : tests check_1a181ee11d8c_34 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第四十五条（节选）　信用主体认为公共信用信息归集、共享、公开、查询、应用等活动中的行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_57dff31da651_45 : Rule := ⟨.may, some "信用主体认为公共信用信息归集、共享、公开、查询、应用等活动中的行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_57dff31da651_45 (x : Request) :
    basis check_57dff31da651_45 x = .allowed ↔ established check_57dff31da651_45 x :=
  basis_iff check_57dff31da651_45 x
example : tests check_57dff31da651_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第九条（节选）　私营企业职工总数二百人以上的，可以设专职工会主席。
条件许可行为
-/
def check_1c002fee1a01_9 : Rule := ⟨.may, some "私营企业职工总数二百人以上的", none, "设专职工会主席"⟩
theorem rule_1c002fee1a01_9 (x : Request) :
    basis check_1c002fee1a01_9 x = .allowed ↔ established check_1c002fee1a01_9 x :=
  basis_iff check_1c002fee1a01_9 x
example : tests check_1c002fee1a01_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第十七条（节选）　省人民政府农业农村、林业主管部门认为有必要的，可以决定自公告发布之日起停止推广、销售。
条件许可行为
-/
def check_8bdf4ba8a836_17 : Rule := ⟨.may, some "省人民政府农业农村、林业主管部门认为有必要的", none, "决定自公告发布之日起停止推广、销售"⟩
theorem rule_8bdf4ba8a836_17 (x : Request) :
    basis check_8bdf4ba8a836_17 x = .allowed ↔ established check_8bdf4ba8a836_17 x :=
  basis_iff check_8bdf4ba8a836_17 x
example : tests check_8bdf4ba8a836_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第二十三条（节选）　当年不足抵扣的，可以在以后纳税年度结转抵扣。
条件许可行为
-/
def check_4463078aba46_23 : Rule := ⟨.may, some "当年不足抵扣的", none, "在以后纳税年度结转抵扣"⟩
theorem rule_4463078aba46_23 (x : Request) :
    basis check_4463078aba46_23 x = .allowed ↔ established check_4463078aba46_23 x :=
  basis_iff check_4463078aba46_23 x
example : tests check_4463078aba46_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第二十五条（节选）　高新技术企业在实施公司化改制或者增资扩股过程中，可以对关键研究开发人员实施股权（股份）奖励。
条件许可行为
-/
def check_4463078aba46_25 : Rule := ⟨.may, some "高新技术企业在实施公司化改制或者增资扩股过程中", none, "对关键研究开发人员实施股权（股份）奖励"⟩
theorem rule_4463078aba46_25 (x : Request) :
    basis check_4463078aba46_25 x = .allowed ↔ established check_4463078aba46_25 x :=
  basis_iff check_4463078aba46_25 x
example : tests check_4463078aba46_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第四十一条（节选）　台湾同胞投资的企业可以联合或者独立申请科学技术研究开发计划项目及经费。
主体许可行为
-/
def check_4463078aba46_41 : Rule := ⟨.may, none, some "台湾同胞投资的企业", "联合或者独立申请科学技术研究开发计划项目及经费"⟩
theorem rule_4463078aba46_41 (x : Request) :
    basis check_4463078aba46_41 x = .allowed ↔ established check_4463078aba46_41 x :=
  basis_iff check_4463078aba46_41 x
example : tests check_4463078aba46_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第四十五条（节选）　台湾地区科学技术人员在闽从事科学技术工作并且符合相关规定的，本省科学技术研究开发机构、高等学校可以依照有关规定聘任。
条件许可行为
-/
def check_4463078aba46_45 : Rule := ⟨.may, some "台湾地区科学技术人员在闽从事科学技术工作并且符合相关规定的", some "本省科学技术研究开发机构、高等学校", "依照有关规定聘任"⟩
theorem rule_4463078aba46_45 (x : Request) :
    basis check_4463078aba46_45 x = .allowed ↔ established check_4463078aba46_45 x :=
  basis_iff check_4463078aba46_45 x
example : tests check_4463078aba46_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第五条（节选）　城市街道(社区)、农村乡镇(村)、企业和事业单位、学校、医疗机构和其他组织可以建立红十字会基层组织。
主体许可行为
-/
def check_73a95ddf73e6_5 : Rule := ⟨.may, none, some "城市街道(社区)、农村乡镇(村)、企业和事业单位、学校、医疗机构和其他组织", "建立红十字会基层组织"⟩
theorem rule_73a95ddf73e6_5 (x : Request) :
    basis check_73a95ddf73e6_5 x = .allowed ↔ established check_73a95ddf73e6_5 x :=
  basis_iff check_73a95ddf73e6_5 x
example : tests check_73a95ddf73e6_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第二十九条（节选）　国家机关、事业单位和国有企业可以利用红色文化遗存开展红色主题教育活动。
主体许可行为
-/
def check_3e274fecfd86_29 : Rule := ⟨.may, none, some "国家机关、事业单位和国有企业", "利用红色文化遗存开展红色主题教育活动"⟩
theorem rule_3e274fecfd86_29 (x : Request) :
    basis check_3e274fecfd86_29 x = .allowed ↔ established check_3e274fecfd86_29 x :=
  basis_iff check_3e274fecfd86_29 x
example : tests check_3e274fecfd86_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第二十八条（节选）　县级以上地方人民政府统计机构发现下级地方人民政府及其统计机构、有关部门不履行防范和惩治统计弄虚作假职责或者履行不到位、存在严重统计违法行为的，可以约谈其负责人。
条件许可行为
-/
def check_94ec5413429e_28 : Rule := ⟨.may, some "县级以上地方人民政府统计机构发现下级地方人民政府及其统计机构、有关部门不履行防范和惩治统计弄虚作假职责或者履行不到位、存在严重统计违法行为的", none, "约谈其负责人"⟩
theorem rule_94ec5413429e_28 (x : Request) :
    basis check_94ec5413429e_28 x = .allowed ↔ established check_94ec5413429e_28 x :=
  basis_iff check_94ec5413429e_28 x
example : tests check_94ec5413429e_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第三十六条（节选）　建设单位可以单独或者会同设计、施工、物业管理等相关单位申请绿色建筑标识。
主体许可行为
-/
def check_86fe564a3c5e_36 : Rule := ⟨.may, none, some "建设单位", "单独或者会同设计、施工、物业管理等相关单位申请绿色建筑标识"⟩
theorem rule_86fe564a3c5e_36 (x : Request) :
    basis check_86fe564a3c5e_36 x = .allowed ↔ established check_86fe564a3c5e_36 x :=
  basis_iff check_86fe564a3c5e_36 x
example : tests check_86fe564a3c5e_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第六十二条（节选）　人力资源和社会保障部门可以在人力资源市场中建立有专长的老年人信息档案。
主体许可行为
-/
def check_852b3b54a213_62 : Rule := ⟨.may, none, some "人力资源和社会保障部门", "在人力资源市场中建立有专长的老年人信息档案"⟩
theorem rule_852b3b54a213_62 (x : Request) :
    basis check_852b3b54a213_62 x = .allowed ↔ established check_852b3b54a213_62 x :=
  basis_iff check_852b3b54a213_62 x
example : tests check_852b3b54a213_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第六条（节选）　公民、法人和其他组织有权举报、投诉和拒绝缴纳违法收费。
主体权利行使
-/
def check_f3d71c1a3787_6 : Rule := ⟨.right, none, some "公民、法人和其他组织", "举报、投诉和拒绝缴纳违法收费"⟩
theorem rule_f3d71c1a3787_6 (x : Request) :
    basis check_f3d71c1a3787_6 x = .entitled ↔ established check_f3d71c1a3787_6 x :=
  basis_iff check_f3d71c1a3787_6 x
example : tests check_f3d71c1a3787_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第二十条（节选）　行政执法事项需两个以上行政执法机关共同办理的，县级以上地方人民政府可以确定一个行政执法机关受理并由有关行政执法机关分别提出意见后统一办理；
条件许可行为
-/
def check_10af3cef6da8_20 : Rule := ⟨.may, some "行政执法事项需两个以上行政执法机关共同办理的", some "县级以上地方人民政府", "确定一个行政执法机关受理并由有关行政执法机关分别提出意见后统一办理"⟩
theorem rule_10af3cef6da8_20 (x : Request) :
    basis check_10af3cef6da8_20 x = .allowed ↔ established check_10af3cef6da8_20 x :=
  basis_iff check_10af3cef6da8_20 x
example : tests check_10af3cef6da8_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第三十三条（节选）　不能直接送达的，可以采取留置送达、邮寄送达、委托送达、电子送达等方式。
条件许可行为
-/
def check_10af3cef6da8_33 : Rule := ⟨.may, some "不能直接送达的", none, "采取留置送达、邮寄送达、委托送达、电子送达等方式"⟩
theorem rule_10af3cef6da8_33 (x : Request) :
    basis check_10af3cef6da8_33 x = .allowed ↔ established check_10af3cef6da8_33 x :=
  basis_iff check_10af3cef6da8_33 x
example : tests check_10af3cef6da8_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第六条（节选）　上级人民政府财政部门可以将其财政监督事项委托下级人民政府财政部门办理。
主体许可行为
-/
def check_69957600e75c_6 : Rule := ⟨.may, none, some "上级人民政府财政部门", "将其财政监督事项委托下级人民政府财政部门办理"⟩
theorem rule_69957600e75c_6 (x : Request) :
    basis check_69957600e75c_6 x = .allowed ↔ established check_69957600e75c_6 x :=
  basis_iff check_69957600e75c_6 x
example : tests check_69957600e75c_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第十九条（节选）　任何单位和个人有权举报违反财政资金管理法律、法规的行为。
主体权利行使
-/
def check_69957600e75c_19 : Rule := ⟨.right, none, some "任何单位和个人", "举报违反财政资金管理法律、法规的行为"⟩
theorem rule_69957600e75c_19 (x : Request) :
    basis check_69957600e75c_19 x = .entitled ↔ established check_69957600e75c_19 x :=
  basis_iff check_69957600e75c_19 x
example : tests check_69957600e75c_19 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第二十六条（节选）　公民、法人和其他社会组织认为违法建设处置部门、其他有关部门以及乡（镇）人民政府在违法建设处置工作中侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_bb9214469b24_26 : Rule := ⟨.may, some "公民、法人和其他社会组织认为违法建设处置部门、其他有关部门以及乡（镇）人民政府在违法建设处置工作中侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_bb9214469b24_26 (x : Request) :
    basis check_bb9214469b24_26 x = .allowed ↔ established check_bb9214469b24_26 x :=
  basis_iff check_bb9214469b24_26 x
example : tests check_bb9214469b24_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第六十条（节选）　道路运输管理机构的执法人员可以在道路运输及相关业务经营场所、客货集散地和经省人民政府批准设立的交通公路稽查站岗实施监督检查。
主体许可行为
-/
def check_5a4237eca946_60 : Rule := ⟨.may, none, some "道路运输管理机构的执法人员", "在道路运输及相关业务经营场所、客货集散地和经省人民政府批准设立的交通公路稽查站岗实施监督检查"⟩
theorem rule_5a4237eca946_60 (x : Request) :
    basis check_5a4237eca946_60 x = .allowed ↔ established check_5a4237eca946_60 x :=
  basis_iff check_5a4237eca946_60 x
example : tests check_5a4237eca946_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第七条（节选）　地方各级人民政府、有关部门可以对遗体、器官的捐献人和在遗体、器官捐献工作中作出突出成绩的单位、个人给予表彰、奖励。
主体许可行为
-/
def check_4c08378a8bc7_7 : Rule := ⟨.may, none, some "地方各级人民政府、有关部门", "对遗体、器官的捐献人和在遗体、器官捐献工作中作出突出成绩的单位、个人给予表彰、奖励"⟩
theorem rule_4c08378a8bc7_7 (x : Request) :
    basis check_4c08378a8bc7_7 x = .allowed ↔ established check_4c08378a8bc7_7 x :=
  basis_iff check_4c08378a8bc7_7 x
example : tests check_4c08378a8bc7_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第五条（节选）　县级以上人大及其常委会可以通过听取和审议政府专项工作报告、执法检查、视察、调研、询问、质询、特定问题调查、规范性文件备案审查和满意度测评等方式开展预算审查监督。
主体许可行为
-/
def check_d4eef2272051_5 : Rule := ⟨.may, none, some "县级以上人大及其常委会", "通过听取和审议政府专项工作报告、执法检查、视察、调研、询问、质询、特定问题调查、规范性文件备案审查和满意度测评等方式开展预算审查监督"⟩
theorem rule_d4eef2272051_5 (x : Request) :
    basis check_d4eef2272051_5 x = .allowed ↔ established check_d4eef2272051_5 x :=
  basis_iff check_d4eef2272051_5 x
example : tests check_d4eef2272051_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第二十四条（节选）　县级以上人大财经委、常委会有关工作机构可以选取部分部门预算或者专项资金、重大项目资金进行重点监督。
主体许可行为
-/
def check_d4eef2272051_24 : Rule := ⟨.may, none, some "县级以上人大财经委、常委会有关工作机构", "选取部分部门预算或者专项资金、重大项目资金进行重点监督"⟩
theorem rule_d4eef2272051_24 (x : Request) :
    basis check_d4eef2272051_24 x = .allowed ↔ established check_d4eef2272051_24 x :=
  basis_iff check_d4eef2272051_24 x
example : tests check_d4eef2272051_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
