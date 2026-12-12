import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第二十六条（节选）　自贸试验区内的油气仓储设施建设项目符合国土空间规划的，可以利用建设用地地下空间建设。
条件许可行为
-/
def check_908c937e56f6_26 : Rule := ⟨.may, some "自贸试验区内的油气仓储设施建设项目符合国土空间规划的", none, "利用建设用地地下空间建设"⟩
theorem rule_908c937e56f6_26 (x : Request) :
    basis check_908c937e56f6_26 x = .allowed ↔ established check_908c937e56f6_26 x :=
  basis_iff check_908c937e56f6_26 x
example : tests check_908c937e56f6_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第五十七条（节选）　符合条件的企业和个人可以按照国家规定在自贸试验区内兑换、使用数字人民币。
主体许可行为
-/
def check_908c937e56f6_57 : Rule := ⟨.may, none, some "符合条件的企业和个人", "按照国家规定在自贸试验区内兑换、使用数字人民币"⟩
theorem rule_908c937e56f6_57 (x : Request) :
    basis check_908c937e56f6_57 x = .allowed ↔ established check_908c937e56f6_57 x :=
  basis_iff check_908c937e56f6_57 x
example : tests check_908c937e56f6_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第二十三条（节选）　义乌试验区内的机构和个人可以通过各类本外币账户办理经常项下和政策允许的资本项下结算业务。
主体许可行为
-/
def check_f257573178d3_23 : Rule := ⟨.may, none, some "义乌试验区内的机构和个人", "通过各类本外币账户办理经常项下和政策允许的资本项下结算业务"⟩
theorem rule_f257573178d3_23 (x : Request) :
    basis check_f257573178d3_23 x = .allowed ↔ established check_f257573178d3_23 x :=
  basis_iff check_f257573178d3_23 x
example : tests check_f257573178d3_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第二十三条（节选）　专利侵权纠纷的当事人请求行政机关处理的，可以依法向侵权行为地或者被请求人所在地的专利行政部门提出。
条件许可行为
-/
def check_22d3c53fcb99_23 : Rule := ⟨.may, some "专利侵权纠纷的当事人请求行政机关处理的", none, "依法向侵权行为地或者被请求人所在地的专利行政部门提出"⟩
theorem rule_22d3c53fcb99_23 (x : Request) :
    basis check_22d3c53fcb99_23 x = .allowed ↔ established check_22d3c53fcb99_23 x :=
  basis_iff check_22d3c53fcb99_23 x
example : tests check_22d3c53fcb99_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第三十二条（节选）　人民法院对专利民事纠纷案件立案后，可以委托专利行政部门、知识产权维权援助机构等进行调解。
条件许可行为
-/
def check_22d3c53fcb99_32 : Rule := ⟨.may, some "人民法院对专利民事纠纷案件立案后", none, "委托专利行政部门、知识产权维权援助机构等进行调解"⟩
theorem rule_22d3c53fcb99_32 (x : Request) :
    basis check_22d3c53fcb99_32 x = .allowed ↔ established check_22d3c53fcb99_32 x :=
  basis_iff check_22d3c53fcb99_32 x
example : tests check_22d3c53fcb99_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省乌溪江环境保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
原文节选
第七条（节选）　乌溪江流域的市、县、区人民政府可以根据本辖区具体情况依法制定严于国家和省有关法律、法规、规章的管理措施。
主体许可行为
-/
def check_dd9aa989e981_7 : Rule := ⟨.may, none, some "乌溪江流域的市、县、区人民政府", "根据本辖区具体情况依法制定严于国家和省有关法律、法规、规章的管理措施"⟩
theorem rule_dd9aa989e981_7 (x : Request) :
    basis check_dd9aa989e981_7 x = .allowed ↔ established check_dd9aa989e981_7 x :=
  basis_iff check_dd9aa989e981_7 x
example : tests check_dd9aa989e981_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第二十二条（节选）　县（市、区）、乡镇人民政府可以给予经费支持。
主体许可行为
-/
def check_5ed8b659626d_22 : Rule := ⟨.may, none, some "县（市、区）、乡镇人民政府", "给予经费支持"⟩
theorem rule_5ed8b659626d_22 (x : Request) :
    basis check_5ed8b659626d_22 x = .allowed ↔ established check_5ed8b659626d_22 x :=
  basis_iff check_5ed8b659626d_22 x
example : tests check_5ed8b659626d_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第二十五条（节选）　主席团举行会议时，可以邀请本级人民政府领导人员列席；
条件许可行为
-/
def check_9b4fa6d2f573_25 : Rule := ⟨.may, some "主席团举行会议时", none, "邀请本级人民政府领导人员列席"⟩
theorem rule_9b4fa6d2f573_25 (x : Request) :
    basis check_9b4fa6d2f573_25 x = .allowed ↔ established check_9b4fa6d2f573_25 x :=
  basis_iff check_9b4fa6d2f573_25 x
example : tests check_9b4fa6d2f573_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第三十五条（节选）　代表可以通过多种方式听取、反映原选区选民的意见和要求。
主体许可行为
-/
def check_9b4fa6d2f573_35 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民的意见和要求"⟩
theorem rule_9b4fa6d2f573_35 (x : Request) :
    basis check_9b4fa6d2f573_35 x = .allowed ↔ established check_9b4fa6d2f573_35 x :=
  basis_iff check_9b4fa6d2f573_35 x
example : tests check_9b4fa6d2f573_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第八条（节选）　评标委员会对报价合理性有疑义的，可以要求投标单位作出说明。
条件许可行为
-/
def check_a0174035763a_8 : Rule := ⟨.may, some "评标委员会对报价合理性有疑义的", none, "要求投标单位作出说明"⟩
theorem rule_a0174035763a_8 (x : Request) :
    basis check_a0174035763a_8 x = .allowed ↔ established check_a0174035763a_8 x :=
  basis_iff check_a0174035763a_8 x
example : tests check_a0174035763a_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第二十八条（节选）　交通运输主管部门有权对实体工程以及工程设施、原材料和半成品以及从业单位、从业人员的生产建设活动进行监督检查。
主体权利行使
-/
def check_a0174035763a_28 : Rule := ⟨.right, none, some "交通运输主管部门", "对实体工程以及工程设施、原材料和半成品以及从业单位、从业人员的生产建设活动进行监督检查"⟩
theorem rule_a0174035763a_28 (x : Request) :
    basis check_a0174035763a_28 x = .entitled ↔ established check_a0174035763a_28 x :=
  basis_iff check_a0174035763a_28 x
example : tests check_a0174035763a_28 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第三十二条（节选）　县级以上人民政府可以设立计划生育公益金。
主体许可行为
-/
def check_d62b7261030a_32 : Rule := ⟨.may, none, some "县级以上人民政府", "设立计划生育公益金"⟩
theorem rule_d62b7261030a_32 (x : Request) :
    basis check_d62b7261030a_32 x = .allowed ↔ established check_d62b7261030a_32 x :=
  basis_iff check_d62b7261030a_32 x
example : tests check_d62b7261030a_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第十八条（节选）　专门委员会审议代表议案时，可以邀请议案领衔代表列席会议、发表意见；
条件许可行为
-/
def check_e3cb0d9b003f_18 : Rule := ⟨.may, some "专门委员会审议代表议案时", none, "邀请议案领衔代表列席会议、发表意见"⟩
theorem rule_e3cb0d9b003f_18 (x : Request) :
    basis check_e3cb0d9b003f_18 x = .allowed ↔ established check_e3cb0d9b003f_18 x :=
  basis_iff check_e3cb0d9b003f_18 x
example : tests check_e3cb0d9b003f_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第二十七条（节选）　省人民政府及其所属部门、省监察委员会、省高级人民法院、省人民检察院可以建议常务委员会听取其专项工作报告。
主体许可行为
-/
def check_47248d851c8c_27 : Rule := ⟨.may, none, some "省人民政府及其所属部门、省监察委员会、省高级人民法院、省人民检察院", "建议常务委员会听取其专项工作报告"⟩
theorem rule_47248d851c8c_27 (x : Request) :
    basis check_47248d851c8c_27 x = .allowed ↔ established check_47248d851c8c_27 x :=
  basis_iff check_47248d851c8c_27 x
example : tests check_47248d851c8c_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第二十八条（节选）　常务委员会全体会议听取工作报告后，可以召开分组会议或者联组会议进行审议。
条件许可行为
-/
def check_47248d851c8c_28 : Rule := ⟨.may, some "常务委员会全体会议听取工作报告后", none, "召开分组会议或者联组会议进行审议"⟩
theorem rule_47248d851c8c_28 (x : Request) :
    basis check_47248d851c8c_28 x = .allowed ↔ established check_47248d851c8c_28 x :=
  basis_iff check_47248d851c8c_28 x
example : tests check_47248d851c8c_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第二十九条（节选）　测评结果不满意的，可以要求报告机关再次报告。
条件许可行为
-/
def check_47248d851c8c_29 : Rule := ⟨.may, some "测评结果不满意的", none, "要求报告机关再次报告"⟩
theorem rule_47248d851c8c_29 (x : Request) :
    basis check_47248d851c8c_29 x = .allowed ↔ established check_47248d851c8c_29 x :=
  basis_iff check_47248d851c8c_29 x
example : tests check_47248d851c8c_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第三十二条（节选）　常务委员会在审议议案和有关报告时，可以就相关工作开展专题询问。
条件许可行为
-/
def check_47248d851c8c_32 : Rule := ⟨.may, some "常务委员会在审议议案和有关报告时", none, "就相关工作开展专题询问"⟩
theorem rule_47248d851c8c_32 (x : Request) :
    basis check_47248d851c8c_32 x = .allowed ↔ established check_47248d851c8c_32 x :=
  basis_iff check_47248d851c8c_32 x
example : tests check_47248d851c8c_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第三十八条（节选）　提案人对受质询机关的答复不满意的，可以要求再作答复；
条件许可行为
-/
def check_47248d851c8c_38 : Rule := ⟨.may, some "提案人对受质询机关的答复不满意的", none, "要求再作答复"⟩
theorem rule_47248d851c8c_38 (x : Request) :
    basis check_47248d851c8c_38 x = .allowed ↔ established check_47248d851c8c_38 x :=
  basis_iff check_47248d851c8c_38 x
example : tests check_47248d851c8c_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第四十一条（节选）　常务委员会组成人员可以向会议提供书面发言材料。
主体许可行为
-/
def check_47248d851c8c_41 : Rule := ⟨.may, none, some "常务委员会组成人员", "向会议提供书面发言材料"⟩
theorem rule_47248d851c8c_41 (x : Request) :
    basis check_47248d851c8c_41 x = .allowed ↔ established check_47248d851c8c_41 x :=
  basis_iff check_47248d851c8c_41 x
example : tests check_47248d851c8c_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第五十九条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_c378060d1ceb_59 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_c378060d1ceb_59 (x : Request) :
    basis check_c378060d1ceb_59 x = .allowed ↔ established check_c378060d1ceb_59 x :=
  basis_iff check_c378060d1ceb_59 x
example : tests check_c378060d1ceb_59 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第二十六条（节选）　粮食、生猪等重要农产品的市场购买价格过低时，县级以上人民政府可以采取扩大收储、临时性价格补贴或者制定保护价格等调控措施。
条件许可行为
-/
def check_f86e7cb33047_26 : Rule := ⟨.may, some "粮食、生猪等重要农产品的市场购买价格过低时", some "县级以上人民政府", "采取扩大收储、临时性价格补贴或者制定保护价格等调控措施"⟩
theorem rule_f86e7cb33047_26 (x : Request) :
    basis check_f86e7cb33047_26 x = .allowed ↔ established check_f86e7cb33047_26 x :=
  basis_iff check_f86e7cb33047_26 x
example : tests check_f86e7cb33047_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第二十九条（节选）　价格主管部门依法进行价格监督检查时，可以行使《中华人民共和国价格法》、《中华人民共和国反垄断法》规定的职权。
条件许可行为
-/
def check_f86e7cb33047_29 : Rule := ⟨.may, some "价格主管部门依法进行价格监督检查时", none, "行使《中华人民共和国价格法》、《中华人民共和国反垄断法》规定的职权"⟩
theorem rule_f86e7cb33047_29 (x : Request) :
    basis check_f86e7cb33047_29 x = .allowed ↔ established check_f86e7cb33047_29 x :=
  basis_iff check_f86e7cb33047_29 x
example : tests check_f86e7cb33047_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第三十三条（节选）　有关国家机关依法履行职责时遇有财物价格不明或者价格难以确定情形的，可以委托价格认证机构进行价格鉴定（认定）。
条件许可行为
-/
def check_f86e7cb33047_33 : Rule := ⟨.may, some "有关国家机关依法履行职责时遇有财物价格不明或者价格难以确定情形的", none, "委托价格认证机构进行价格鉴定（认定）"⟩
theorem rule_f86e7cb33047_33 (x : Request) :
    basis check_f86e7cb33047_33 x = .allowed ↔ established check_f86e7cb33047_33 x :=
  basis_iff check_f86e7cb33047_33 x
example : tests check_f86e7cb33047_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第九条（节选）　选举职工代表大会代表可以以分公司、分厂、车间、班组、科室等为单位设立选区。
主体许可行为
-/
def check_4bce3ffa604a_9 : Rule := ⟨.may, none, some "选举职工代表大会代表", "以分公司、分厂、车间、班组、科室等为单位设立选区"⟩
theorem rule_4bce3ffa604a_9 (x : Request) :
    basis check_4bce3ffa604a_9 x = .allowed ↔ established check_4bce3ffa604a_9 x :=
  basis_iff check_4bce3ffa604a_9 x
example : tests check_4bce3ffa604a_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第三十五条（节选）　协商不成的，可以申请人力资源和社会保障主管部门组织同级工会、企业方面代表协调解决。
条件许可行为
-/
def check_4bce3ffa604a_35 : Rule := ⟨.may, some "协商不成的", none, "申请人力资源和社会保障主管部门组织同级工会、企业方面代表协调解决"⟩
theorem rule_4bce3ffa604a_35 (x : Request) :
    basis check_4bce3ffa604a_35 x = .allowed ↔ established check_4bce3ffa604a_35 x :=
  basis_iff check_4bce3ffa604a_35 x
example : tests check_4bce3ffa604a_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第四十三条（节选）　县级以上人民政府可以安排资金用于中小微企业贷款保证保险和信用保险的风险补偿等。
主体许可行为
-/
def check_11feac31dc92_43 : Rule := ⟨.may, none, some "县级以上人民政府", "安排资金用于中小微企业贷款保证保险和信用保险的风险补偿等"⟩
theorem rule_11feac31dc92_43 (x : Request) :
    basis check_11feac31dc92_43 x = .allowed ↔ established check_11feac31dc92_43 x :=
  basis_iff check_11feac31dc92_43 x
example : tests check_11feac31dc92_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第五十条（节选）　中小微企业开展职业技能培训的，可以按照有关规定向所在地县（市、区）人力资源社会保障主管部门申请职业技能培训补贴。
条件许可行为
-/
def check_11feac31dc92_50 : Rule := ⟨.may, some "中小微企业开展职业技能培训的", none, "按照有关规定向所在地县（市、区）人力资源社会保障主管部门申请职业技能培训补贴"⟩
theorem rule_11feac31dc92_50 (x : Request) :
    basis check_11feac31dc92_50 x = .allowed ↔ established check_11feac31dc92_50 x :=
  basis_iff check_11feac31dc92_50 x
example : tests check_11feac31dc92_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第二十七条（节选）　属于施工单位责任的，可以对施工单位处以二千元以上五千元以下的罚款。
条件许可行为
-/
def check_dfafabc849dc_27 : Rule := ⟨.may, some "属于施工单位责任的", none, "对施工单位处以二千元以上五千元以下的罚款"⟩
theorem rule_dfafabc849dc_27 (x : Request) :
    basis check_dfafabc849dc_27 x = .allowed ↔ established check_dfafabc849dc_27 x :=
  basis_iff check_dfafabc849dc_27 x
example : tests check_dfafabc849dc_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第二十八条（节选）　对贡献突出的，可以破格评定、聘任。
条件许可行为
-/
def check_5ba7229fe39b_28 : Rule := ⟨.may, some "对贡献突出的", none, "破格评定、聘任"⟩
theorem rule_5ba7229fe39b_28 (x : Request) :
    basis check_5ba7229fe39b_28 x = .allowed ↔ established check_5ba7229fe39b_28 x :=
  basis_iff check_5ba7229fe39b_28 x
example : tests check_5ba7229fe39b_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第九条（节选）　申请人可以使用户口本、居住证、驾驶证、社会保障卡、市民卡、老年卡以及行政机关、综合行政服务机构通过人脸识别技术形成的人像认证结果等记载申请人身份信息的有效证件或者凭证证明身份。
主体许可行为
-/
def check_75335300d542_9 : Rule := ⟨.may, none, some "申请人", "使用户口本、居住证、驾驶证、社会保障卡、市民卡、老年卡以及行政机关、综合行政服务机构通过人脸识别技术形成的人像认证结果等记载申请人身份信息的有效证件或者凭证证明身份"⟩
theorem rule_75335300d542_9 (x : Request) :
    basis check_75335300d542_9 x = .allowed ↔ established check_75335300d542_9 x :=
  basis_iff check_75335300d542_9 x
example : tests check_75335300d542_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第二十九条（节选）　有关行政机关可以依据竣工综合测绘报告进行验收。
主体许可行为
-/
def check_75335300d542_29 : Rule := ⟨.may, none, some "有关行政机关", "依据竣工综合测绘报告进行验收"⟩
theorem rule_75335300d542_29 (x : Request) :
    basis check_75335300d542_29 x = .allowed ↔ established check_75335300d542_29 x :=
  basis_iff check_75335300d542_29 x
example : tests check_75335300d542_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第三十二条（节选）　管理单位在提供服务过程中确有服务成本开支的，可以适当收取成本费用。
条件许可行为
-/
def check_b7d210d21da6_32 : Rule := ⟨.may, some "管理单位在提供服务过程中确有服务成本开支的", none, "适当收取成本费用"⟩
theorem rule_b7d210d21da6_32 (x : Request) :
    basis check_b7d210d21da6_32 x = .allowed ↔ established check_b7d210d21da6_32 x :=
  basis_iff check_b7d210d21da6_32 x
example : tests check_b7d210d21da6_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第二十二条（节选）　各级国家机关可以按照国家规定在实施行政许可、财政性资金和项目支持、公共资源交易等方面对守信主体采取激励措施。
主体许可行为
-/
def check_9254a041d75b_22 : Rule := ⟨.may, none, some "各级国家机关", "按照国家规定在实施行政许可、财政性资金和项目支持、公共资源交易等方面对守信主体采取激励措施"⟩
theorem rule_9254a041d75b_22 (x : Request) :
    basis check_9254a041d75b_22 x = .allowed ↔ established check_9254a041d75b_22 x :=
  basis_iff check_9254a041d75b_22 x
example : tests check_9254a041d75b_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第三十条（节选）　信息主体对异议处理结果不服的，可以向省发展和改革部门申请复核。
条件许可行为
-/
def check_9254a041d75b_30 : Rule := ⟨.may, some "信息主体对异议处理结果不服的", none, "向省发展和改革部门申请复核"⟩
theorem rule_9254a041d75b_30 (x : Request) :
    basis check_9254a041d75b_30 x = .allowed ↔ established check_9254a041d75b_30 x :=
  basis_iff check_9254a041d75b_30 x
example : tests check_9254a041d75b_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第二十八条（节选）　设区的市公共数据主管部门可以组织编制本行政区域公共数据开放子目录。
主体许可行为
-/
def check_45e0a4ea979f_28 : Rule := ⟨.may, none, some "设区的市公共数据主管部门", "组织编制本行政区域公共数据开放子目录"⟩
theorem rule_45e0a4ea979f_28 (x : Request) :
    basis check_45e0a4ea979f_28 x = .allowed ↔ established check_45e0a4ea979f_28 x :=
  basis_iff check_45e0a4ea979f_28 x
example : tests check_45e0a4ea979f_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第三十二条（节选）　自然人、法人或者非法人组织需要获取无条件开放的公共数据的，可以通过统一的公共数据开放通道获取。
条件许可行为
-/
def check_45e0a4ea979f_32 : Rule := ⟨.may, some "自然人、法人或者非法人组织需要获取无条件开放的公共数据的", none, "通过统一的公共数据开放通道获取"⟩
theorem rule_45e0a4ea979f_32 (x : Request) :
    basis check_45e0a4ea979f_32 x = .allowed ↔ established check_45e0a4ea979f_32 x :=
  basis_iff check_45e0a4ea979f_32 x
example : tests check_45e0a4ea979f_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第三十五条（节选）　县级以上人民政府可以确定由公共数据主管部门实施授权并签订授权运营协议。
主体许可行为
-/
def check_45e0a4ea979f_35 : Rule := ⟨.may, none, some "县级以上人民政府", "确定由公共数据主管部门实施授权并签订授权运营协议"⟩
theorem rule_45e0a4ea979f_35 (x : Request) :
    basis check_45e0a4ea979f_35 x = .allowed ↔ established check_45e0a4ea979f_35 x :=
  basis_iff check_45e0a4ea979f_35 x
example : tests check_45e0a4ea979f_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第二十八条（节选）　各级人民政府可以在公共文化服务经费中安排必要的资金用于文化志愿服务。
主体许可行为
-/
def check_32640ccc1c9a_28 : Rule := ⟨.may, none, some "各级人民政府", "在公共文化服务经费中安排必要的资金用于文化志愿服务"⟩
theorem rule_32640ccc1c9a_28 (x : Request) :
    basis check_32640ccc1c9a_28 x = .allowed ↔ established check_32640ccc1c9a_28 x :=
  basis_iff check_32640ccc1c9a_28 x
example : tests check_32640ccc1c9a_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第七条（节选）　农民和农业生产经营组织购置政府支持推广的农业机械的，可以按照规定享受购置补贴。
条件许可行为
-/
def check_a49a5e793ab8_7 : Rule := ⟨.may, some "农民和农业生产经营组织购置政府支持推广的农业机械的", none, "按照规定享受购置补贴"⟩
theorem rule_a49a5e793ab8_7 (x : Request) :
    basis check_a49a5e793ab8_7 x = .allowed ↔ established check_a49a5e793ab8_7 x :=
  basis_iff check_a49a5e793ab8_7 x
example : tests check_a49a5e793ab8_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第八条（节选）　农民和农业生产经营组织在粮油等农业生产中使用农业机械的，可以按照规定享受作业补贴。
条件许可行为
-/
def check_a49a5e793ab8_8 : Rule := ⟨.may, some "农民和农业生产经营组织在粮油等农业生产中使用农业机械的", none, "按照规定享受作业补贴"⟩
theorem rule_a49a5e793ab8_8 (x : Request) :
    basis check_a49a5e793ab8_8 x = .allowed ↔ established check_a49a5e793ab8_8 x :=
  basis_iff check_a49a5e793ab8_8 x
example : tests check_a49a5e793ab8_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第九条（节选）　农民和农业生产经营组织提前更新、淘汰其使用的高耗能农业机械的，可以按照规定享受经济补偿。
条件许可行为
-/
def check_a49a5e793ab8_9 : Rule := ⟨.may, some "农民和农业生产经营组织提前更新、淘汰其使用的高耗能农业机械的", none, "按照规定享受经济补偿"⟩
theorem rule_a49a5e793ab8_9 (x : Request) :
    basis check_a49a5e793ab8_9 x = .allowed ↔ established check_a49a5e793ab8_9 x :=
  basis_iff check_a49a5e793ab8_9 x
example : tests check_a49a5e793ab8_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第二十五条（节选）　生产经营者对检测结果有异议的，可以自收到检测结果时起四小时内申请复检。
条件许可行为
-/
def check_4523d33a27a3_25 : Rule := ⟨.may, some "生产经营者对检测结果有异议的", none, "自收到检测结果时起四小时内申请复检"⟩
theorem rule_4523d33a27a3_25 (x : Request) :
    basis check_4523d33a27a3_25 x = .allowed ↔ established check_4523d33a27a3_25 x :=
  basis_iff check_4523d33a27a3_25 x
example : tests check_4523d33a27a3_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第二十七条（节选）　农产品质量监督管理部门、市场监督管理部门未及时发现农产品质量安全系统性风险的，本级人民政府可以对其主要负责人进行责任约谈。
条件许可行为
-/
def check_4523d33a27a3_27 : Rule := ⟨.may, some "农产品质量监督管理部门、市场监督管理部门未及时发现农产品质量安全系统性风险的", some "本级人民政府", "对其主要负责人进行责任约谈"⟩
theorem rule_4523d33a27a3_27 (x : Request) :
    basis check_4523d33a27a3_27 x = .allowed ↔ established check_4523d33a27a3_27 x :=
  basis_iff check_4523d33a27a3_27 x
example : tests check_4523d33a27a3_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第二十四条（节选）　村集体经济组织可以委托乡镇会计代理机构或者其他会计代理机构代理会计业务。
主体许可行为
-/
def check_5d5bd3105c82_24 : Rule := ⟨.may, none, some "村集体经济组织", "委托乡镇会计代理机构或者其他会计代理机构代理会计业务"⟩
theorem rule_5d5bd3105c82_24 (x : Request) :
    basis check_5d5bd3105c82_24 x = .allowed ↔ established check_5d5bd3105c82_24 x :=
  basis_iff check_5d5bd3105c82_24 x
example : tests check_5d5bd3105c82_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第十一条（节选）　一方当事人不履行调解协议的，另一方当事人可以依法申请仲裁。
条件许可行为
-/
def check_ab03911eb670_11 : Rule := ⟨.may, some "一方当事人不履行调解协议的", some "另一方当事人", "依法申请仲裁"⟩
theorem rule_ab03911eb670_11 (x : Request) :
    basis check_ab03911eb670_11 x = .allowed ↔ established check_ab03911eb670_11 x :=
  basis_iff check_ab03911eb670_11 x
example : tests check_ab03911eb670_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第二十六条（节选）　仲裁庭认为有必要的，可以组织当事人在开庭前交换证据。
条件许可行为
-/
def check_ab03911eb670_26 : Rule := ⟨.may, some "仲裁庭认为有必要的", none, "组织当事人在开庭前交换证据"⟩
theorem rule_ab03911eb670_26 (x : Request) :
    basis check_ab03911eb670_26 x = .allowed ↔ established check_ab03911eb670_26 x :=
  basis_iff check_ab03911eb670_26 x
example : tests check_ab03911eb670_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第七条（节选）　人力资源社会保障主管部门可以委托劳动保障监察机构实施劳动保障监察。
主体许可行为
-/
def check_6dd90267e2bc_7 : Rule := ⟨.may, none, some "人力资源社会保障主管部门", "委托劳动保障监察机构实施劳动保障监察"⟩
theorem rule_6dd90267e2bc_7 (x : Request) :
    basis check_6dd90267e2bc_7 x = .allowed ↔ established check_6dd90267e2bc_7 x :=
  basis_iff check_6dd90267e2bc_7 x
example : tests check_6dd90267e2bc_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第十七条（节选）　各级总工会和产业工会发现用人单位有劳动保障违法行为的，有权提请有管辖权的人力资源社会保障主管部门依法处理。
条件权利行使
-/
def check_6dd90267e2bc_17 : Rule := ⟨.right, some "各级总工会和产业工会发现用人单位有劳动保障违法行为的", none, "提请有管辖权的人力资源社会保障主管部门依法处理"⟩
theorem rule_6dd90267e2bc_17 (x : Request) :
    basis check_6dd90267e2bc_17 x = .entitled ↔ established check_6dd90267e2bc_17 x :=
  basis_iff check_6dd90267e2bc_17 x
example : tests check_6dd90267e2bc_17 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第十三条（节选）　职工基本医疗保险参保人员可以使用个人账户历年结余缴纳商业健康保险费；
主体许可行为
-/
def check_52971fd3a364_13 : Rule := ⟨.may, none, some "职工基本医疗保险参保人员", "使用个人账户历年结余缴纳商业健康保险费"⟩
theorem rule_52971fd3a364_13 (x : Request) :
    basis check_52971fd3a364_13 x = .allowed ↔ established check_52971fd3a364_13 x :=
  basis_iff check_52971fd3a364_13 x
example : tests check_52971fd3a364_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第二十一条（节选）　其缴费年限累计未达到二十年的，可以继续按月延续缴纳或者一次性缴纳不足年限的职工基本医疗保险费。
条件许可行为
-/
def check_52971fd3a364_21 : Rule := ⟨.may, some "其缴费年限累计未达到二十年的", none, "继续按月延续缴纳或者一次性缴纳不足年限的职工基本医疗保险费"⟩
theorem rule_52971fd3a364_21 (x : Request) :
    basis check_52971fd3a364_21 x = .allowed ↔ established check_52971fd3a364_21 x :=
  basis_iff check_52971fd3a364_21 x
example : tests check_52971fd3a364_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第七条（节选）　各级人民代表大会可以邀请华侨列席会议。
主体许可行为
-/
def check_eeb3a9097f59_7 : Rule := ⟨.may, none, some "各级人民代表大会", "邀请华侨列席会议"⟩
theorem rule_eeb3a9097f59_7 (x : Request) :
    basis check_eeb3a9097f59_7 x = .allowed ↔ established check_eeb3a9097f59_7 x :=
  basis_iff check_eeb3a9097f59_7 x
example : tests check_eeb3a9097f59_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第二十四条（节选）　在《中华人民共和国社会保险法》实施前参保、延长缴费五年后仍不足国家规定最低缴费年限的，可以一次性缴费至国家规定最低缴费年限。
条件许可行为
-/
def check_eeb3a9097f59_24 : Rule := ⟨.may, some "在《中华人民共和国社会保险法》实施前参保、延长缴费五年后仍不足国家规定最低缴费年限的", none, "一次性缴费至国家规定最低缴费年限"⟩
theorem rule_eeb3a9097f59_24 (x : Request) :
    basis check_eeb3a9097f59_24 x = .allowed ↔ established check_eeb3a9097f59_24 x :=
  basis_iff check_eeb3a9097f59_24 x
example : tests check_eeb3a9097f59_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第八条（节选）　旅居国外的中华人民共和国公民在县、乡两级人民代表大会代表选举期间在国内的，可以参加原籍地或者出国前居住地的选举。
条件许可行为
-/
def check_9ec180083ac7_8 : Rule := ⟨.may, some "旅居国外的中华人民共和国公民在县、乡两级人民代表大会代表选举期间在国内的", none, "参加原籍地或者出国前居住地的选举"⟩
theorem rule_9ec180083ac7_8 (x : Request) :
    basis check_9ec180083ac7_8 x = .allowed ↔ established check_9ec180083ac7_8 x :=
  basis_iff check_9ec180083ac7_8 x
example : tests check_9ec180083ac7_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第十一条（节选）　在县、乡两级人民代表大会同步换届选举时，县级选举委员会可以委托乡级选举委员会具体组织本行政区域内的县级人民代表大会代表选举的有关工作。
条件许可行为
-/
def check_9ec180083ac7_11 : Rule := ⟨.may, some "在县、乡两级人民代表大会同步换届选举时", some "县级选举委员会", "委托乡级选举委员会具体组织本行政区域内的县级人民代表大会代表选举的有关工作"⟩
theorem rule_9ec180083ac7_11 (x : Request) :
    basis check_9ec180083ac7_11 x = .allowed ↔ established check_9ec180083ac7_11 x :=
  basis_iff check_9ec180083ac7_11 x
example : tests check_9ec180083ac7_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第三十二条（节选）　建设光伏或者光热发电项目利用太阳能的，可以向县级以上人民政府可再生能源综合管理部门或者住房城乡建设主管部门申请项目建设资金补助。
条件许可行为
-/
def check_b1a3141355f3_32 : Rule := ⟨.may, some "建设光伏或者光热发电项目利用太阳能的", none, "向县级以上人民政府可再生能源综合管理部门或者住房城乡建设主管部门申请项目建设资金补助"⟩
theorem rule_b1a3141355f3_32 (x : Request) :
    basis check_b1a3141355f3_32 x = .allowed ↔ established check_b1a3141355f3_32 x :=
  basis_iff check_b1a3141355f3_32 x
example : tests check_b1a3141355f3_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第三十三条（节选）　利用沼气技术进行生物质能利用的，可以向县级以上人民政府农村能源主管部门申请项目建设资金补助。
条件许可行为
-/
def check_b1a3141355f3_33 : Rule := ⟨.may, some "利用沼气技术进行生物质能利用的", none, "向县级以上人民政府农村能源主管部门申请项目建设资金补助"⟩
theorem rule_b1a3141355f3_33 (x : Request) :
    basis check_b1a3141355f3_33 x = .allowed ↔ established check_b1a3141355f3_33 x :=
  basis_iff check_b1a3141355f3_33 x
example : tests check_b1a3141355f3_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第二十四条（节选）　人民法院、仲裁机构及有关部门在处理涉及台湾同胞和随行家属的纠纷时，可以邀请台湾同胞投资企业协会和具有一定知名度、法律知识的台湾同胞协助调解。
条件许可行为
-/
def check_68e78f9bb642_24 : Rule := ⟨.may, some "人民法院、仲裁机构及有关部门在处理涉及台湾同胞和随行家属的纠纷时", none, "邀请台湾同胞投资企业协会和具有一定知名度、法律知识的台湾同胞协助调解"⟩
theorem rule_68e78f9bb642_24 (x : Request) :
    basis check_68e78f9bb642_24 x = .allowed ↔ established check_68e78f9bb642_24 x :=
  basis_iff check_68e78f9bb642_24 x
example : tests check_68e78f9bb642_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第三十条（节选）　人民法院、人民检察院、公安机关在履行法定职责过程中需要进行司法鉴定的，可以委托司法鉴定机构进行。
条件许可行为
-/
def check_e4ea9ff0f7c0_30 : Rule := ⟨.may, some "人民法院、人民检察院、公安机关在履行法定职责过程中需要进行司法鉴定的", none, "委托司法鉴定机构进行"⟩
theorem rule_e4ea9ff0f7c0_30 (x : Request) :
    basis check_e4ea9ff0f7c0_30 x = .allowed ↔ established check_e4ea9ff0f7c0_30 x :=
  basis_iff check_e4ea9ff0f7c0_30 x
example : tests check_e4ea9ff0f7c0_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第十五条（节选）　人民政府负责人因故不能到会报告的，可以委托有关部门主要负责人报告。
条件许可行为
-/
def check_7dd7269b174e_15 : Rule := ⟨.may, some "人民政府负责人因故不能到会报告的", none, "委托有关部门主要负责人报告"⟩
theorem rule_7dd7269b174e_15 (x : Request) :
    basis check_7dd7269b174e_15 x = .allowed ↔ established check_7dd7269b174e_15 x :=
  basis_iff check_7dd7269b174e_15 x
example : tests check_7dd7269b174e_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第二十九条（节选）　执法检查前，有关专门委员会或者常务委员会工作机构可以对重点问题开展专题调查研究。
条件许可行为
-/
def check_7dd7269b174e_29 : Rule := ⟨.may, some "执法检查前", some "有关专门委员会或者常务委员会工作机构", "对重点问题开展专题调查研究"⟩
theorem rule_7dd7269b174e_29 (x : Request) :
    basis check_7dd7269b174e_29 x = .allowed ↔ established check_7dd7269b174e_29 x :=
  basis_iff check_7dd7269b174e_29 x
example : tests check_7dd7269b174e_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第四十一条（节选）　常务委员会组成人员可以依法向常务委员会提出对本级人民政府及其部门和监察委员会、人民法院、人民检察院的质询案。
主体许可行为
-/
def check_7dd7269b174e_41 : Rule := ⟨.may, none, some "常务委员会组成人员", "依法向常务委员会提出对本级人民政府及其部门和监察委员会、人民法院、人民检察院的质询案"⟩
theorem rule_7dd7269b174e_41 (x : Request) :
    basis check_7dd7269b174e_41 x = .allowed ↔ established check_7dd7269b174e_41 x :=
  basis_iff check_7dd7269b174e_41 x
example : tests check_7dd7269b174e_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第四十三条（节选）　常务委员会在本级人民代表大会闭会期间，可以依法决定撤销监督法规定的有关人员的职务。
条件许可行为
-/
def check_7dd7269b174e_43 : Rule := ⟨.may, some "常务委员会在本级人民代表大会闭会期间", none, "依法决定撤销监督法规定的有关人员的职务"⟩
theorem rule_7dd7269b174e_43 (x : Request) :
    basis check_7dd7269b174e_43 x = .allowed ↔ established check_7dd7269b174e_43 x :=
  basis_iff check_7dd7269b174e_43 x
example : tests check_7dd7269b174e_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第五十条（节选）　常务委员会组成人员在审议时，可以根据情况要求报告机关补充说明或者重新报告。
条件许可行为
-/
def check_7dd7269b174e_50 : Rule := ⟨.may, some "常务委员会组成人员在审议时", none, "根据情况要求报告机关补充说明或者重新报告"⟩
theorem rule_7dd7269b174e_50 (x : Request) :
    basis check_7dd7269b174e_50 x = .allowed ↔ established check_7dd7269b174e_50 x :=
  basis_iff check_7dd7269b174e_50 x
example : tests check_7dd7269b174e_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第十八条（节选）　对不执行决议、决定或者执行不力造成严重后果的，常务委员会可以通过质询等方式加强监督。
条件许可行为
-/
def check_3c66e5e410a9_18 : Rule := ⟨.may, some "对不执行决议、决定或者执行不力造成严重后果的", some "常务委员会", "通过质询等方式加强监督"⟩
theorem rule_3c66e5e410a9_18 (x : Request) :
    basis check_3c66e5e410a9_18 x = .allowed ↔ established check_3c66e5e410a9_18 x :=
  basis_iff check_3c66e5e410a9_18 x
example : tests check_3c66e5e410a9_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第十九条（节选）　逾期不改正的，可以依法撤销该决定、命令；
条件许可行为
-/
def check_3c66e5e410a9_19 : Rule := ⟨.may, some "逾期不改正的", none, "依法撤销该决定、命令"⟩
theorem rule_3c66e5e410a9_19 (x : Request) :
    basis check_3c66e5e410a9_19 x = .allowed ↔ established check_3c66e5e410a9_19 x :=
  basis_iff check_3c66e5e410a9_19 x
example : tests check_3c66e5e410a9_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第六条（节选）　社会中介机构可以依法向社会提供有关当事人合同信用状况的调查、咨询、评估等服务。
主体许可行为
-/
def check_268cbc456468_6 : Rule := ⟨.may, none, some "社会中介机构", "依法向社会提供有关当事人合同信用状况的调查、咨询、评估等服务"⟩
theorem rule_268cbc456468_6 (x : Request) :
    basis check_268cbc456468_6 x = .allowed ↔ established check_268cbc456468_6 x :=
  basis_iff check_268cbc456468_6 x
example : tests check_268cbc456468_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第十四条（节选）　经营者对有关格式条款在规定期限内拒不修改的，市场监督管理部门可以将该格式条款违反本规定的有关情况向社会公告。
条件许可行为
-/
def check_268cbc456468_14 : Rule := ⟨.may, some "经营者对有关格式条款在规定期限内拒不修改的", some "市场监督管理部门", "将该格式条款违反本规定的有关情况向社会公告"⟩
theorem rule_268cbc456468_14 (x : Request) :
    basis check_268cbc456468_14 x = .allowed ↔ established check_268cbc456468_14 x :=
  basis_iff check_268cbc456468_14 x
example : tests check_268cbc456468_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第二十八条（节选）　工业固体废物符合国家有关规定的，可以进入生活垃圾焚烧设施进行焚烧处置。
条件许可行为
-/
def check_309bb9be6370_28 : Rule := ⟨.may, some "工业固体废物符合国家有关规定的", none, "进入生活垃圾焚烧设施进行焚烧处置"⟩
theorem rule_309bb9be6370_28 (x : Request) :
    basis check_309bb9be6370_28 x = .allowed ↔ established check_309bb9be6370_28 x :=
  basis_iff check_309bb9be6370_28 x
example : tests check_309bb9be6370_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第五十一条（节选）　省生态环境主管部门可以委托设区的市生态环境主管部门依法实施危险废物经营许可。
主体许可行为
-/
def check_309bb9be6370_51 : Rule := ⟨.may, none, some "省生态环境主管部门", "委托设区的市生态环境主管部门依法实施危险废物经营许可"⟩
theorem rule_309bb9be6370_51 (x : Request) :
    basis check_309bb9be6370_51 x = .allowed ↔ established check_309bb9be6370_51 x :=
  basis_iff check_309bb9be6370_51 x
example : tests check_309bb9be6370_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第十九条（节选）　村庄部分区域位于城镇开发边界内的，可以将村庄整体纳入国土空间详细规划统筹编制。
条件许可行为
-/
def check_60cad60d0f0b_19 : Rule := ⟨.may, some "村庄部分区域位于城镇开发边界内的", none, "将村庄整体纳入国土空间详细规划统筹编制"⟩
theorem rule_60cad60d0f0b_19 (x : Request) :
    basis check_60cad60d0f0b_19 x = .allowed ↔ established check_60cad60d0f0b_19 x :=
  basis_iff check_60cad60d0f0b_19 x
example : tests check_60cad60d0f0b_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第二十四条（节选）　县级以上人民政府可以指定自然资源主管部门会同相关主管部门编制特定领域或者特定区域（流域）的国土空间专项规划。
主体许可行为
-/
def check_60cad60d0f0b_24 : Rule := ⟨.may, none, some "县级以上人民政府", "指定自然资源主管部门会同相关主管部门编制特定领域或者特定区域（流域）的国土空间专项规划"⟩
theorem rule_60cad60d0f0b_24 (x : Request) :
    basis check_60cad60d0f0b_24 x = .allowed ↔ established check_60cad60d0f0b_24 x :=
  basis_iff check_60cad60d0f0b_24 x
example : tests check_60cad60d0f0b_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第三十九条（节选）　在城镇开发边界外未编制国土空间详细规划和村庄规划的区域开展特殊建设项目建设的，自然资源主管部门可以依据经县级以上人民政府批准的项目规划落实方案作出规划许可。
条件许可行为
-/
def check_60cad60d0f0b_39 : Rule := ⟨.may, some "在城镇开发边界外未编制国土空间详细规划和村庄规划的区域开展特殊建设项目建设的", some "自然资源主管部门", "依据经县级以上人民政府批准的项目规划落实方案作出规划许可"⟩
theorem rule_60cad60d0f0b_39 (x : Request) :
    basis check_60cad60d0f0b_39 x = .allowed ↔ established check_60cad60d0f0b_39 x :=
  basis_iff check_60cad60d0f0b_39 x
example : tests check_60cad60d0f0b_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第四十条（节选）　在未编制村庄规划的村庄范围内开展乡村公共设施、公益事业建设或者农村村民住宅建设的，自然资源主管部门可以依据通则式村庄规划作出规划许可。
条件许可行为
-/
def check_60cad60d0f0b_40 : Rule := ⟨.may, some "在未编制村庄规划的村庄范围内开展乡村公共设施、公益事业建设或者农村村民住宅建设的", some "自然资源主管部门", "依据通则式村庄规划作出规划许可"⟩
theorem rule_60cad60d0f0b_40 (x : Request) :
    basis check_60cad60d0f0b_40 x = .allowed ↔ established check_60cad60d0f0b_40 x :=
  basis_iff check_60cad60d0f0b_40 x
example : tests check_60cad60d0f0b_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第五条（节选）　房屋征收部门可以委托房屋征收实施单位承担房屋征收与补偿的具体工作。
主体许可行为
-/
def check_384a6841e707_5 : Rule := ⟨.may, none, some "房屋征收部门", "委托房屋征收实施单位承担房屋征收与补偿的具体工作"⟩
theorem rule_384a6841e707_5 (x : Request) :
    basis check_384a6841e707_5 x = .allowed ↔ established check_384a6841e707_5 x :=
  basis_iff check_384a6841e707_5 x
example : tests check_384a6841e707_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第十三条（节选）　有条件的地区和部门可以实行国防教育学时学分制。
主体许可行为
-/
def check_f85d4123949c_13 : Rule := ⟨.may, none, some "有条件的地区和部门", "实行国防教育学时学分制"⟩
theorem rule_f85d4123949c_13 (x : Request) :
    basis check_f85d4123949c_13 x = .allowed ↔ established check_f85d4123949c_13 x :=
  basis_iff check_f85d4123949c_13 x
example : tests check_f85d4123949c_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第十一条（节选）　逾期不纠正的，上级土地管理部门有权直接予以撤销、变更。
条件权利行使
-/
def check_148161758c79_11 : Rule := ⟨.right, some "逾期不纠正的", some "上级土地管理部门", "直接予以撤销、变更"⟩
theorem rule_148161758c79_11 (x : Request) :
    basis check_148161758c79_11 x = .entitled ↔ established check_148161758c79_11 x :=
  basis_iff check_148161758c79_11 x
example : tests check_148161758c79_11 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第二十四条（节选）　拒不停止违法行为的，土地管理部门有权予以制止；
条件权利行使
-/
def check_148161758c79_24 : Rule := ⟨.right, some "拒不停止违法行为的", some "土地管理部门", "予以制止"⟩
theorem rule_148161758c79_24 (x : Request) :
    basis check_148161758c79_24 x = .entitled ↔ established check_148161758c79_24 x :=
  basis_iff check_148161758c79_24 x
example : tests check_148161758c79_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第四十三条（节选）　办理补偿登记的机构可以委托公证机构对登记情况进行现场公证。
主体许可行为
-/
def check_e17812b3f9ad_43 : Rule := ⟨.may, none, some "办理补偿登记的机构", "委托公证机构对登记情况进行现场公证"⟩
theorem rule_e17812b3f9ad_43 (x : Request) :
    basis check_e17812b3f9ad_43 x = .allowed ↔ established check_e17812b3f9ad_43 x :=
  basis_iff check_e17812b3f9ad_43 x
example : tests check_e17812b3f9ad_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第三十一条（节选）　主任会议认为省人民政府、省人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_c36d7bfedabb_31 : Rule := ⟨.may, some "主任会议认为省人民政府、省人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_c36d7bfedabb_31 (x : Request) :
    basis check_c36d7bfedabb_31 x = .allowed ↔ established check_c36d7bfedabb_31 x :=
  basis_iff check_c36d7bfedabb_31 x
example : tests check_c36d7bfedabb_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第六十条（节选）　省人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_c36d7bfedabb_60 : Rule := ⟨.may, none, some "省人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_c36d7bfedabb_60 (x : Request) :
    basis check_c36d7bfedabb_60 x = .allowed ↔ established check_c36d7bfedabb_60 x :=
  basis_iff check_c36d7bfedabb_60 x
example : tests check_c36d7bfedabb_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第六十七条（节选）　设区的市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规案前，可以将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见。
条件许可行为
-/
def check_c36d7bfedabb_67 : Rule := ⟨.may, some "设区的市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规案前", none, "将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_c36d7bfedabb_67 (x : Request) :
    basis check_c36d7bfedabb_67 x = .allowed ↔ established check_c36d7bfedabb_67 x :=
  basis_iff check_c36d7bfedabb_67 x
example : tests check_c36d7bfedabb_67 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第十四条（节选）　城镇老旧小区实施更新的，业主可以委托业主委员会开展住宅更新的意见协调、组织推进、实施监督等工作；
条件许可行为
-/
def check_a369c3f6ba6e_14 : Rule := ⟨.may, some "城镇老旧小区实施更新的", some "业主", "委托业主委员会开展住宅更新的意见协调、组织推进、实施监督等工作"⟩
theorem rule_a369c3f6ba6e_14 (x : Request) :
    basis check_a369c3f6ba6e_14 x = .allowed ↔ established check_a369c3f6ba6e_14 x :=
  basis_iff check_a369c3f6ba6e_14 x
example : tests check_a369c3f6ba6e_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第三十条（节选）　重建住宅执行绿色建筑标准的，可以按照规定给予建筑容积率奖励。
条件许可行为
-/
def check_a369c3f6ba6e_30 : Rule := ⟨.may, some "重建住宅执行绿色建筑标准的", none, "按照规定给予建筑容积率奖励"⟩
theorem rule_a369c3f6ba6e_30 (x : Request) :
    basis check_a369c3f6ba6e_30 x = .allowed ↔ established check_a369c3f6ba6e_30 x :=
  basis_iff check_a369c3f6ba6e_30 x
example : tests check_a369c3f6ba6e_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第三十三条（节选）　涉及城镇老旧小区房屋建筑更新的，业主有权提取住房公积金、专项维修资金用于更新改造。
条件权利行使
-/
def check_a369c3f6ba6e_33 : Rule := ⟨.right, some "涉及城镇老旧小区房屋建筑更新的", some "业主", "提取住房公积金、专项维修资金用于更新改造"⟩
theorem rule_a369c3f6ba6e_33 (x : Request) :
    basis check_a369c3f6ba6e_33 x = .entitled ↔ established check_a369c3f6ba6e_33 x :=
  basis_iff check_a369c3f6ba6e_33 x
example : tests check_a369c3f6ba6e_33 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第二十八条（节选）　现有多台燃煤发电机组容量达到国家规定要求的，可以按照煤炭等量替代的原则建设为大容量燃煤发电机组。
条件许可行为
-/
def check_54f0da2e9810_28 : Rule := ⟨.may, some "现有多台燃煤发电机组容量达到国家规定要求的", none, "按照煤炭等量替代的原则建设为大容量燃煤发电机组"⟩
theorem rule_54f0da2e9810_28 (x : Request) :
    basis check_54f0da2e9810_28 x = .allowed ↔ established check_54f0da2e9810_28 x :=
  basis_iff check_54f0da2e9810_28 x
example : tests check_54f0da2e9810_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第三十四条（节选）　省生态环境主管部门可以会同省经济和信息化主管部门、省市场监督管理部门等定期公布化工、印染、涂装、包装印刷、家具制造等行业的低挥发性有机物含量产品和高挥发性有机物含量产品的目录。
主体许可行为
-/
def check_54f0da2e9810_34 : Rule := ⟨.may, none, some "省生态环境主管部门", "会同省经济和信息化主管部门、省市场监督管理部门等定期公布化工、印染、涂装、包装印刷、家具制造等行业的低挥发性有机物含量产品和高挥发性有机物含量产品的目录"⟩
theorem rule_54f0da2e9810_34 (x : Request) :
    basis check_54f0da2e9810_34 x = .allowed ↔ established check_54f0da2e9810_34 x :=
  basis_iff check_54f0da2e9810_34 x
example : tests check_54f0da2e9810_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第三十九条（节选）　县级以上人民政府可以对船舶油气动力系统和使用岸电系统的改造、岸基供电设施和低硫燃油供应设施的建设和改造、使用岸电和低硫燃油等给予适当补助。
主体许可行为
-/
def check_54f0da2e9810_39 : Rule := ⟨.may, none, some "县级以上人民政府", "对船舶油气动力系统和使用岸电系统的改造、岸基供电设施和低硫燃油供应设施的建设和改造、使用岸电和低硫燃油等给予适当补助"⟩
theorem rule_54f0da2e9810_39 (x : Request) :
    basis check_54f0da2e9810_39 x = .allowed ↔ established check_54f0da2e9810_39 x :=
  basis_iff check_54f0da2e9810_39 x
example : tests check_54f0da2e9810_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第二十八条（节选）　任何单位和个人有权对破坏大运河遗产及其历史风貌的行为劝阻、检举和控告。
主体权利行使
-/
def check_eba578d8fae2_28 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏大运河遗产及其历史风貌的行为劝阻、检举和控告"⟩
theorem rule_eba578d8fae2_28 (x : Request) :
    basis check_eba578d8fae2_28 x = .entitled ↔ established check_eba578d8fae2_28 x :=
  basis_iff check_eba578d8fae2_28 x
example : tests check_eba578d8fae2_28 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第二十二条（节选）　省人民政府可以根据国家规定调整失业保险金的标准。
主体许可行为
-/
def check_42b2993ab379_22 : Rule := ⟨.may, none, some "省人民政府", "根据国家规定调整失业保险金的标准"⟩
theorem rule_42b2993ab379_22 (x : Request) :
    basis check_42b2993ab379_22 x = .allowed ↔ established check_42b2993ab379_22 x :=
  basis_iff check_42b2993ab379_22 x
example : tests check_42b2993ab379_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第二十七条（节选）　失业人员的家庭人均收入低于当地最低生活保障标准的，可以申请享受最低生活保障待遇。
条件许可行为
-/
def check_42b2993ab379_27 : Rule := ⟨.may, some "失业人员的家庭人均收入低于当地最低生活保障标准的", none, "申请享受最低生活保障待遇"⟩
theorem rule_42b2993ab379_27 (x : Request) :
    basis check_42b2993ab379_27 x = .allowed ↔ established check_42b2993ab379_27 x :=
  basis_iff check_42b2993ab379_27 x
example : tests check_42b2993ab379_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第三十条（节选）　失业人员原用人单位与户籍不在同一统筹地区的，可以选择在原用人单位所在地或者户籍所在地享受失业保险待遇。
条件许可行为
-/
def check_42b2993ab379_30 : Rule := ⟨.may, some "失业人员原用人单位与户籍不在同一统筹地区的", none, "选择在原用人单位所在地或者户籍所在地享受失业保险待遇"⟩
theorem rule_42b2993ab379_30 (x : Request) :
    basis check_42b2993ab379_30 x = .allowed ↔ established check_42b2993ab379_30 x :=
  basis_iff check_42b2993ab379_30 x
example : tests check_42b2993ab379_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第十条（节选）　代表有权依照法律法规规定的要求和程序向本级人民代表大会提出属于本级人民代表大会职权范围内的议案。
主体权利行使
-/
def check_476f77a6b93b_10 : Rule := ⟨.right, none, some "代表", "依照法律法规规定的要求和程序向本级人民代表大会提出属于本级人民代表大会职权范围内的议案"⟩
theorem rule_476f77a6b93b_10 (x : Request) :
    basis check_476f77a6b93b_10 x = .entitled ↔ established check_476f77a6b93b_10 x :=
  basis_iff check_476f77a6b93b_10 x
example : tests check_476f77a6b93b_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第十一条（节选）　代表有权依照法律法规规定的程序参加本级人民代表大会的各项选举和表决。
主体权利行使
-/
def check_476f77a6b93b_11 : Rule := ⟨.right, none, some "代表", "依照法律法规规定的程序参加本级人民代表大会的各项选举和表决"⟩
theorem rule_476f77a6b93b_11 (x : Request) :
    basis check_476f77a6b93b_11 x = .entitled ↔ established check_476f77a6b93b_11 x :=
  basis_iff check_476f77a6b93b_11 x
example : tests check_476f77a6b93b_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第十二条（节选）　代表在本级人民代表大会审议议案和报告时，可以向本级有关国家机关提出询问。
条件许可行为
-/
def check_476f77a6b93b_12 : Rule := ⟨.may, some "代表在本级人民代表大会审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_476f77a6b93b_12 (x : Request) :
    basis check_476f77a6b93b_12 x = .allowed ↔ established check_476f77a6b93b_12 x :=
  basis_iff check_476f77a6b93b_12 x
example : tests check_476f77a6b93b_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第十三条（节选）　提出质询案的半数以上代表对答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_476f77a6b93b_13 : Rule := ⟨.may, some "提出质询案的半数以上代表对答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_476f77a6b93b_13 (x : Request) :
    basis check_476f77a6b93b_13 x = .allowed ↔ established check_476f77a6b93b_13 x :=
  basis_iff check_476f77a6b93b_13 x
example : tests check_476f77a6b93b_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第十四条（节选）　县级以上的地方各级人民代表大会代表在本级人民代表大会会议期间，有权依照法律规定的程序提出对本级人民代表大会常务委员会组成人员、人民政府组成人员、人民法院院长、人民检察院检察长的罢免案。
条件权利行使
-/
def check_476f77a6b93b_14 : Rule := ⟨.right, some "县级以上的地方各级人民代表大会代表在本级人民代表大会会议期间", none, "依照法律规定的程序提出对本级人民代表大会常务委员会组成人员、人民政府组成人员、人民法院院长、人民检察院检察长的罢免案"⟩
theorem rule_476f77a6b93b_14 (x : Request) :
    basis check_476f77a6b93b_14 x = .entitled ↔ established check_476f77a6b93b_14 x :=
  basis_iff check_476f77a6b93b_14 x
example : tests check_476f77a6b93b_14 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第二十一条（节选）　代表可以持代表证就地视察。
主体许可行为
-/
def check_476f77a6b93b_21 : Rule := ⟨.may, none, some "代表", "持代表证就地视察"⟩
theorem rule_476f77a6b93b_21 (x : Request) :
    basis check_476f77a6b93b_21 x = .allowed ↔ established check_476f77a6b93b_21 x :=
  basis_iff check_476f77a6b93b_21 x
example : tests check_476f77a6b93b_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第二十六条（节选）　代表有权向本级人民代表大会及其常务委员会或者乡、民族乡、镇的人民代表大会及其主席团提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_476f77a6b93b_26 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会及其常务委员会或者乡、民族乡、镇的人民代表大会及其主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_476f77a6b93b_26 (x : Request) :
    basis check_476f77a6b93b_26 x = .entitled ↔ established check_476f77a6b93b_26 x :=
  basis_iff check_476f77a6b93b_26 x
example : tests check_476f77a6b93b_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第四十九条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_476f77a6b93b_49 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_476f77a6b93b_49 (x : Request) :
    basis check_476f77a6b93b_49 x = .entitled ↔ established check_476f77a6b93b_49 x :=
  basis_iff check_476f77a6b93b_49 x
example : tests check_476f77a6b93b_49 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第八条（节选）　已经分别属于村内两个以上农村集体经济组织农民集体所有的，可以委托村集体经济组织代为发包。
条件许可行为
-/
def check_368ae3638870_8 : Rule := ⟨.may, some "已经分别属于村内两个以上农村集体经济组织农民集体所有的", none, "委托村集体经济组织代为发包"⟩
theorem rule_368ae3638870_8 (x : Request) :
    basis check_368ae3638870_8 x = .allowed ↔ established check_368ae3638870_8 x :=
  basis_iff check_368ae3638870_8 x
example : tests check_368ae3638870_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第三十二条（节选）　土地承包当事人认为土地承包经营权证和登记簿记载错误的，有权申请更正。
条件权利行使
-/
def check_368ae3638870_32 : Rule := ⟨.right, some "土地承包当事人认为土地承包经营权证和登记簿记载错误的", none, "申请更正"⟩
theorem rule_368ae3638870_32 (x : Request) :
    basis check_368ae3638870_32 x = .entitled ↔ established check_368ae3638870_32 x :=
  basis_iff check_368ae3638870_32 x
example : tests check_368ae3638870_32 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第三十八条（节选）　承包方有权查阅、复制与其承包地相关的土地承包经营权证登记簿和其他登记材料。
主体权利行使
-/
def check_368ae3638870_38 : Rule := ⟨.right, none, some "承包方", "查阅、复制与其承包地相关的土地承包经营权证登记簿和其他登记材料"⟩
theorem rule_368ae3638870_38 (x : Request) :
    basis check_368ae3638870_38 x = .entitled ↔ established check_368ae3638870_38 x :=
  basis_iff check_368ae3638870_38 x
example : tests check_368ae3638870_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第四十一条（节选）　仲裁委员会可以聘任专职或者兼职仲裁员。
主体许可行为
-/
def check_368ae3638870_41 : Rule := ⟨.may, none, some "仲裁委员会", "聘任专职或者兼职仲裁员"⟩
theorem rule_368ae3638870_41 (x : Request) :
    basis check_368ae3638870_41 x = .allowed ↔ established check_368ae3638870_41 x :=
  basis_iff check_368ae3638870_41 x
example : tests check_368ae3638870_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第十七条（节选）　对未按规定核验或者核验未通过的，可以限制、暂停有关电话卡功能。
条件许可行为
-/
def check_45d0e196758b_17 : Rule := ⟨.may, some "对未按规定核验或者核验未通过的", none, "限制、暂停有关电话卡功能"⟩
theorem rule_45d0e196758b_17 (x : Request) :
    basis check_45d0e196758b_17 x = .allowed ↔ established check_45d0e196758b_17 x :=
  basis_iff check_45d0e196758b_17 x
example : tests check_45d0e196758b_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第二十二条（节选）　慈善组织可以根据需要与受益人签订资助或者服务协议。
主体许可行为
-/
def check_1d33ab4920b9_22 : Rule := ⟨.may, none, some "慈善组织", "根据需要与受益人签订资助或者服务协议"⟩
theorem rule_1d33ab4920b9_22 (x : Request) :
    basis check_1d33ab4920b9_22 x = .allowed ↔ established check_1d33ab4920b9_22 x :=
  basis_iff check_1d33ab4920b9_22 x
example : tests check_1d33ab4920b9_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第二十四条（节选）　城乡社区组织、单位开展群众性互助互济活动的，可以依法委托慈善组织进行财产和项目管理或者依法设立慈善信托。
条件许可行为
-/
def check_1d33ab4920b9_24 : Rule := ⟨.may, some "城乡社区组织、单位开展群众性互助互济活动的", none, "依法委托慈善组织进行财产和项目管理或者依法设立慈善信托"⟩
theorem rule_1d33ab4920b9_24 (x : Request) :
    basis check_1d33ab4920b9_24 x = .allowed ↔ established check_1d33ab4920b9_24 x :=
  basis_iff check_1d33ab4920b9_24 x
example : tests check_1d33ab4920b9_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第十九条（节选）　教师合法权益受到侵害的，有权依法提出申诉。
条件权利行使
-/
def check_8862429a8bcc_19 : Rule := ⟨.right, some "教师合法权益受到侵害的", none, "依法提出申诉"⟩
theorem rule_8862429a8bcc_19 (x : Request) :
    basis check_8862429a8bcc_19 x = .entitled ↔ established check_8862429a8bcc_19 x :=
  basis_iff check_8862429a8bcc_19 x
example : tests check_8862429a8bcc_19 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第三十四条（节选）　消费者权益保护委员会或者行政管理部门调解消费争议达成调解协议的，双方当事人可以向人民法院申请司法确认。
条件许可行为
-/
def check_6e24f15f4f76_34 : Rule := ⟨.may, some "消费者权益保护委员会或者行政管理部门调解消费争议达成调解协议的", some "双方当事人", "向人民法院申请司法确认"⟩
theorem rule_6e24f15f4f76_34 (x : Request) :
    basis check_6e24f15f4f76_34 x = .allowed ↔ established check_6e24f15f4f76_34 x :=
  basis_iff check_6e24f15f4f76_34 x
example : tests check_6e24f15f4f76_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第三十六条（节选）　消费者与经营者因商品或者服务质量发生争议需要进行检验、鉴定的，可以提交共同约定的检验、鉴定机构进行检验、鉴定；
条件许可行为
-/
def check_6e24f15f4f76_36 : Rule := ⟨.may, some "消费者与经营者因商品或者服务质量发生争议需要进行检验、鉴定的", none, "提交共同约定的检验、鉴定机构进行检验、鉴定"⟩
theorem rule_6e24f15f4f76_36 (x : Request) :
    basis check_6e24f15f4f76_36 x = .allowed ↔ established check_6e24f15f4f76_36 x :=
  basis_iff check_6e24f15f4f76_36 x
example : tests check_6e24f15f4f76_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第十五条（节选）　有条件的村民委员会或者村集体经济组织可以采取发放养老补助金、医疗补助金等形式向老年人提供生活帮助。
主体许可行为
-/
def check_a606f180ae58_15 : Rule := ⟨.may, none, some "有条件的村民委员会或者村集体经济组织", "采取发放养老补助金、医疗补助金等形式向老年人提供生活帮助"⟩
theorem rule_a606f180ae58_15 (x : Request) :
    basis check_a606f180ae58_15 x = .allowed ↔ established check_a606f180ae58_15 x :=
  basis_iff check_a606f180ae58_15 x
example : tests check_a606f180ae58_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第二十四条（节选）　机动车驾驶人在实习期内符合国家规定条件的，可以申请增加大型客车、中型客车、牵引车以外的准驾车型。
条件许可行为
-/
def check_8466f6c8c5a3_24 : Rule := ⟨.may, some "机动车驾驶人在实习期内符合国家规定条件的", none, "申请增加大型客车、中型客车、牵引车以外的准驾车型"⟩
theorem rule_8466f6c8c5a3_24 (x : Request) :
    basis check_8466f6c8c5a3_24 x = .allowed ↔ established check_8466f6c8c5a3_24 x :=
  basis_iff check_8466f6c8c5a3_24 x
example : tests check_8466f6c8c5a3_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第四十一条（节选）　未配置符合标准的数据接口的，审计机关有权要求被审计单位将数据转换成符合标准的数据输出格式。
条件权利行使
-/
def check_0c47ceb99515_41 : Rule := ⟨.right, some "未配置符合标准的数据接口的", some "审计机关", "要求被审计单位将数据转换成符合标准的数据输出格式"⟩
theorem rule_0c47ceb99515_41 (x : Request) :
    basis check_0c47ceb99515_41 x = .entitled ↔ established check_0c47ceb99515_41 x :=
  basis_iff check_0c47ceb99515_41 x
example : tests check_0c47ceb99515_41 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第三十一条（节选）　设区的市、县（市、区）人民政府可以对家政服务相关保险费予以补贴。
主体许可行为
-/
def check_78ffd45f68da_31 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", "对家政服务相关保险费予以补贴"⟩
theorem rule_78ffd45f68da_31 (x : Request) :
    basis check_78ffd45f68da_31 x = .allowed ↔ established check_78ffd45f68da_31 x :=
  basis_iff check_78ffd45f68da_31 x
example : tests check_78ffd45f68da_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第三十四条（节选）　传输广播电视节目的运营单位可以按照国家和省有关规定向用户收取有线电视收视维护费。
主体许可行为
-/
def check_572cf33c114c_34 : Rule := ⟨.may, none, some "传输广播电视节目的运营单位", "按照国家和省有关规定向用户收取有线电视收视维护费"⟩
theorem rule_572cf33c114c_34 (x : Request) :
    basis check_572cf33c114c_34 x = .allowed ↔ established check_572cf33c114c_34 x :=
  basis_iff check_572cf33c114c_34 x
example : tests check_572cf33c114c_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第四十四条（节选）　当事人逾期不申请复议、不起诉、又不履行行政处罚决定的，广播电视主管部门可以申请人民法院强制执行。
条件许可行为
-/
def check_572cf33c114c_44 : Rule := ⟨.may, some "当事人逾期不申请复议、不起诉、又不履行行政处罚决定的", some "广播电视主管部门", "申请人民法院强制执行"⟩
theorem rule_572cf33c114c_44 (x : Request) :
    basis check_572cf33c114c_44 x = .allowed ↔ established check_572cf33c114c_44 x :=
  basis_iff check_572cf33c114c_44 x
example : tests check_572cf33c114c_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第十三条（节选）　本省工程勘察设计单位可以跨市、县承接工程勘察设计业务。
主体许可行为
-/
def check_9a4dde59e5ff_13 : Rule := ⟨.may, none, some "本省工程勘察设计单位", "跨市、县承接工程勘察设计业务"⟩
theorem rule_9a4dde59e5ff_13 (x : Request) :
    basis check_9a4dde59e5ff_13 x = .allowed ↔ established check_9a4dde59e5ff_13 x :=
  basis_iff check_9a4dde59e5ff_13 x
example : tests check_9a4dde59e5ff_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第十五条（节选）　国家和省没有规定收费标准的，工程勘察设计单位可以与业主协商确定收费。
条件许可行为
-/
def check_9a4dde59e5ff_15 : Rule := ⟨.may, some "国家和省没有规定收费标准的", some "工程勘察设计单位", "与业主协商确定收费"⟩
theorem rule_9a4dde59e5ff_15 (x : Request) :
    basis check_9a4dde59e5ff_15 x = .allowed ↔ established check_9a4dde59e5ff_15 x :=
  basis_iff check_9a4dde59e5ff_15 x
example : tests check_9a4dde59e5ff_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第十二条（节选）　业主可以委托监理单位承担建设工程各个阶段的有关监理工作。
主体许可行为
-/
def check_7de2d199d388_12 : Rule := ⟨.may, none, some "业主", "委托监理单位承担建设工程各个阶段的有关监理工作"⟩
theorem rule_7de2d199d388_12 (x : Request) :
    basis check_7de2d199d388_12 x = .allowed ↔ established check_7de2d199d388_12 x :=
  basis_iff check_7de2d199d388_12 x
example : tests check_7de2d199d388_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第二十一条（节选）　监理工程师及其他监理人员不履行监理职责或者不称职的，业主有权要求监理单位及时更换。
条件权利行使
-/
def check_7de2d199d388_21 : Rule := ⟨.right, some "监理工程师及其他监理人员不履行监理职责或者不称职的", some "业主", "要求监理单位及时更换"⟩
theorem rule_7de2d199d388_21 (x : Request) :
    basis check_7de2d199d388_21 x = .entitled ↔ established check_7de2d199d388_21 x :=
  basis_iff check_7de2d199d388_21 x
example : tests check_7de2d199d388_21 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第十三条（节选）　志愿服务组织可以依法采取社会团体、社会服务机构、基金会等组织形式。
主体许可行为
-/
def check_9333a2f21fd9_13 : Rule := ⟨.may, none, some "志愿服务组织", "依法采取社会团体、社会服务机构、基金会等组织形式"⟩
theorem rule_9333a2f21fd9_13 (x : Request) :
    basis check_9333a2f21fd9_13 x = .allowed ↔ established check_9333a2f21fd9_13 x :=
  basis_iff check_9333a2f21fd9_13 x
example : tests check_9333a2f21fd9_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第四条（节选）　未设置派出机构的，设区的市邮政管理机构可以委托县（市、区）交通运输主管部门实施监督管理工作。
条件许可行为
-/
def check_8621638f3179_4 : Rule := ⟨.may, some "未设置派出机构的", some "设区的市邮政管理机构", "委托县（市、区）交通运输主管部门实施监督管理工作"⟩
theorem rule_8621638f3179_4 (x : Request) :
    basis check_8621638f3179_4 x = .allowed ↔ established check_8621638f3179_4 x :=
  basis_iff check_8621638f3179_4 x
example : tests check_8621638f3179_4 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第三十九条（节选）　省邮政管理机构可以会同省市场监督管理部门开展满足本省特殊技术要求的地方标准制定工作。
主体许可行为
-/
def check_8621638f3179_39 : Rule := ⟨.may, none, some "省邮政管理机构", "会同省市场监督管理部门开展满足本省特殊技术要求的地方标准制定工作"⟩
theorem rule_8621638f3179_39 (x : Request) :
    basis check_8621638f3179_39 x = .allowed ↔ established check_8621638f3179_39 x :=
  basis_iff check_8621638f3179_39 x
example : tests check_8621638f3179_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第三十五条（节选）　保险公司可以设立与房屋使用安全管理需求相适应的险种。
主体许可行为
-/
def check_3386188d33d6_35 : Rule := ⟨.may, none, some "保险公司", "设立与房屋使用安全管理需求相适应的险种"⟩
theorem rule_3386188d33d6_35 (x : Request) :
    basis check_3386188d33d6_35 x = .allowed ↔ established check_3386188d33d6_35 x :=
  basis_iff check_3386188d33d6_35 x
example : tests check_3386188d33d6_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第十七条（节选）　省人民政府及其财政部门可以依法对政府非税收入执收方式作出具体规定。
主体许可行为
-/
def check_bfbeabfd8dc9_17 : Rule := ⟨.may, none, some "省人民政府及其财政部门", "依法对政府非税收入执收方式作出具体规定"⟩
theorem rule_bfbeabfd8dc9_17 (x : Request) :
    basis check_bfbeabfd8dc9_17 x = .allowed ↔ established check_bfbeabfd8dc9_17 x :=
  basis_iff check_bfbeabfd8dc9_17 x
example : tests check_bfbeabfd8dc9_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第五十二条（节选）　县级以上人民政府可以安排资金用于保证保险和信用保险的风险补偿等。
主体许可行为
-/
def check_8874c67ea657_52 : Rule := ⟨.may, none, some "县级以上人民政府", "安排资金用于保证保险和信用保险的风险补偿等"⟩
theorem rule_8874c67ea657_52 (x : Request) :
    basis check_8874c67ea657_52 x = .allowed ↔ established check_8874c67ea657_52 x :=
  basis_iff check_8874c67ea657_52 x
example : tests check_8874c67ea657_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第六十二条（节选）　涉及公共利益的，人民检察院有权提起公益诉讼。
条件权利行使
-/
def check_ccccba7c81f0_62 : Rule := ⟨.right, some "涉及公共利益的", some "人民检察院", "提起公益诉讼"⟩
theorem rule_ccccba7c81f0_62 (x : Request) :
    basis check_ccccba7c81f0_62 x = .entitled ↔ established check_ccccba7c81f0_62 x :=
  basis_iff check_ccccba7c81f0_62 x
example : tests check_ccccba7c81f0_62 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第十五条（节选）　村民委员会换届选举时，省村民委员会选举工作指导机构可以提出候选人的具体条件和审查程序。
条件许可行为
-/
def check_0a37f9b61e1a_15 : Rule := ⟨.may, some "村民委员会换届选举时", some "省村民委员会选举工作指导机构", "提出候选人的具体条件和审查程序"⟩
theorem rule_0a37f9b61e1a_15 (x : Request) :
    basis check_0a37f9b61e1a_15 x = .allowed ↔ established check_0a37f9b61e1a_15 x :=
  basis_iff check_0a37f9b61e1a_15 x
example : tests check_0a37f9b61e1a_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第三十二条（节选）　乡、镇人民政府可以对联名罢免的村民人数及罢免理由进行调查核实。
主体许可行为
-/
def check_0a37f9b61e1a_32 : Rule := ⟨.may, none, some "乡、镇人民政府", "对联名罢免的村民人数及罢免理由进行调查核实"⟩
theorem rule_0a37f9b61e1a_32 (x : Request) :
    basis check_0a37f9b61e1a_32 x = .allowed ↔ established check_0a37f9b61e1a_32 x :=
  basis_iff check_0a37f9b61e1a_32 x
example : tests check_0a37f9b61e1a_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第二十四条（节选）　社员代表可以与村民代表交叉任职。
主体许可行为
-/
def check_edb23f184acc_24 : Rule := ⟨.may, none, some "社员代表", "与村民代表交叉任职"⟩
theorem rule_edb23f184acc_24 (x : Request) :
    basis check_edb23f184acc_24 x = .allowed ↔ established check_edb23f184acc_24 x :=
  basis_iff check_edb23f184acc_24 x
example : tests check_edb23f184acc_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第二十九条（节选）　社监会主任或者社监会成员代表有权列席社管会会议。
主体权利行使
-/
def check_edb23f184acc_29 : Rule := ⟨.right, none, some "社监会主任或者社监会成员代表", "列席社管会会议"⟩
theorem rule_edb23f184acc_29 (x : Request) :
    basis check_edb23f184acc_29 x = .entitled ↔ established check_edb23f184acc_29 x :=
  basis_iff check_edb23f184acc_29 x
example : tests check_edb23f184acc_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第十二条（节选）　单位和个人可以向省、设区的市标准化主管部门或者其他有关主管部门提出地方标准立项建议。
主体许可行为
-/
def check_93dc882ded32_12 : Rule := ⟨.may, none, some "单位和个人", "向省、设区的市标准化主管部门或者其他有关主管部门提出地方标准立项建议"⟩
theorem rule_93dc882ded32_12 (x : Request) :
    basis check_93dc882ded32_12 x = .allowed ↔ established check_93dc882ded32_12 x :=
  basis_iff check_93dc882ded32_12 x
example : tests check_93dc882ded32_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第三十九条（节选）　林业行政主管部门可以委托木材检查站、木材运输巡查大队对违反木材运输法律、法规、规章规定的行为实施行政处罚。
主体许可行为
-/
def check_1c112990b7c6_39 : Rule := ⟨.may, none, some "林业行政主管部门", "委托木材检查站、木材运输巡查大队对违反木材运输法律、法规、规章规定的行为实施行政处罚"⟩
theorem rule_1c112990b7c6_39 (x : Request) :
    basis check_1c112990b7c6_39 x = .allowed ↔ established check_1c112990b7c6_39 x :=
  basis_iff check_1c112990b7c6_39 x
example : tests check_1c112990b7c6_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第十二条（节选）　在火化殡仪馆建立之前，可以到有火化设施的邻近地区火化。
条件许可行为
-/
def check_a5d48e7916ba_12 : Rule := ⟨.may, some "在火化殡仪馆建立之前", none, "到有火化设施的邻近地区火化"⟩
theorem rule_a5d48e7916ba_12 (x : Request) :
    basis check_a5d48e7916ba_12 x = .allowed ↔ established check_a5d48e7916ba_12 x :=
  basis_iff check_a5d48e7916ba_12 x
example : tests check_a5d48e7916ba_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第二十五条（节选）　设区的市、县（市、区）人民代表大会及其常务委员会、乡镇人民代表大会可以对民生实事项目实施情况进行满意度测评。
主体许可行为
-/
def check_c7aa86c76a68_25 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民代表大会及其常务委员会、乡镇人民代表大会", "对民生实事项目实施情况进行满意度测评"⟩
theorem rule_c7aa86c76a68_25 (x : Request) :
    basis check_c7aa86c76a68_25 x = .allowed ↔ established check_c7aa86c76a68_25 x :=
  basis_iff check_c7aa86c76a68_25 x
example : tests check_c7aa86c76a68_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第十八条（节选）　自然资源主管部门可以依法采用工业用地弹性年期出让、租赁、租赁和出让结合、先租赁后出让等方式向民营企业公开供应土地并合理确定土地使用年限。
主体许可行为
-/
def check_e1daa62f07b2_18 : Rule := ⟨.may, none, some "自然资源主管部门", "依法采用工业用地弹性年期出让、租赁、租赁和出让结合、先租赁后出让等方式向民营企业公开供应土地并合理确定土地使用年限"⟩
theorem rule_e1daa62f07b2_18 (x : Request) :
    basis check_e1daa62f07b2_18 x = .allowed ↔ established check_e1daa62f07b2_18 x :=
  basis_iff check_e1daa62f07b2_18 x
example : tests check_e1daa62f07b2_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第二十六条（节选）　情况紧急时，组织转移的人民政府、有关部门可以对经劝导仍拒绝转移的人员依法实施强制转移。
条件许可行为
-/
def check_97c2d006f5e4_26 : Rule := ⟨.may, some "情况紧急时", some "组织转移的人民政府、有关部门", "对经劝导仍拒绝转移的人员依法实施强制转移"⟩
theorem rule_97c2d006f5e4_26 (x : Request) :
    basis check_97c2d006f5e4_26 x = .allowed ↔ established check_97c2d006f5e4_26 x :=
  basis_iff check_97c2d006f5e4_26 x
example : tests check_97c2d006f5e4_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第三十二条（节选）　排污单位通过清洁生产和污染治理等措施削减依法核定的重点水污染物排放指标的，县级以上人民政府可以给予适当补助。
条件许可行为
-/
def check_f995474ca4e9_32 : Rule := ⟨.may, some "排污单位通过清洁生产和污染治理等措施削减依法核定的重点水污染物排放指标的", some "县级以上人民政府", "给予适当补助"⟩
theorem rule_f995474ca4e9_32 (x : Request) :
    basis check_f995474ca4e9_32 x = .allowed ↔ established check_f995474ca4e9_32 x :=
  basis_iff check_f995474ca4e9_32 x
example : tests check_f995474ca4e9_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第十五条（节选）　省水行政主管部门可以根据需要组织编制河湖保护治理规划编制导则。
主体许可行为
-/
def check_0f4c5c2f849f_15 : Rule := ⟨.may, none, some "省水行政主管部门", "根据需要组织编制河湖保护治理规划编制导则"⟩
theorem rule_0f4c5c2f849f_15 (x : Request) :
    basis check_0f4c5c2f849f_15 x = .allowed ↔ established check_0f4c5c2f849f_15 x :=
  basis_iff check_0f4c5c2f849f_15 x
example : tests check_0f4c5c2f849f_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第十五条（节选）　县级以上人民政府可以聘请社会监督员对下级人民政府、本级人民政府相关主管部门以及河湖长的履行职责情况进行监督和评价。
主体许可行为
-/
def check_f25a06d57161_15 : Rule := ⟨.may, none, some "县级以上人民政府", "聘请社会监督员对下级人民政府、本级人民政府相关主管部门以及河湖长的履行职责情况进行监督和评价"⟩
theorem rule_f25a06d57161_15 (x : Request) :
    basis check_f25a06d57161_15 x = .allowed ↔ established check_f25a06d57161_15 x :=
  basis_iff check_f25a06d57161_15 x
example : tests check_f25a06d57161_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第十四条（节选）　申请人可以直接向法律服务机构提出法律援助申请。
主体许可行为
-/
def check_8bd008931384_14 : Rule := ⟨.may, none, some "申请人", "直接向法律服务机构提出法律援助申请"⟩
theorem rule_8bd008931384_14 (x : Request) :
    basis check_8bd008931384_14 x = .allowed ↔ established check_8bd008931384_14 x :=
  basis_iff check_8bd008931384_14 x
example : tests check_8bd008931384_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
