import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第五条（节选）　市规划和自然资源行政主管部门可以委托区国土资源管理部门办理不动产登记事务。
主体许可行为
-/
def check_33d26e8efb13_5 : Rule := ⟨.may, none, some "市规划和自然资源行政主管部门", "委托区国土资源管理部门办理不动产登记事务"⟩
theorem rule_33d26e8efb13_5 (x : Request) :
    basis check_33d26e8efb13_5 x = .allowed ↔ established check_33d26e8efb13_5 x :=
  basis_iff check_33d26e8efb13_5 x
example : tests check_33d26e8efb13_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第九条（节选）　当事人可以依照国家有关规定委托他人代为申请不动产登记。
主体许可行为
-/
def check_33d26e8efb13_9 : Rule := ⟨.may, none, some "当事人", "依照国家有关规定委托他人代为申请不动产登记"⟩
theorem rule_33d26e8efb13_9 (x : Request) :
    basis check_33d26e8efb13_9 x = .allowed ↔ established check_33d26e8efb13_9 x :=
  basis_iff check_33d26e8efb13_9 x
example : tests check_33d26e8efb13_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第二十四条（节选）　不动产权属证书或者不动产登记证明破损的，不动产权利人可以向不动产登记机构申请换发。
条件许可行为
-/
def check_33d26e8efb13_24 : Rule := ⟨.may, some "不动产权属证书或者不动产登记证明破损的", some "不动产权利人", "向不动产登记机构申请换发"⟩
theorem rule_33d26e8efb13_24 (x : Request) :
    basis check_33d26e8efb13_24 x = .allowed ↔ established check_33d26e8efb13_24 x :=
  basis_iff check_33d26e8efb13_24 x
example : tests check_33d26e8efb13_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第三十七条（节选）　依法取得集体建设用地使用权的，当事人可以单独就集体建设用地使用权申请不动产登记。
条件许可行为
-/
def check_33d26e8efb13_37 : Rule := ⟨.may, some "依法取得集体建设用地使用权的", some "当事人", "单独就集体建设用地使用权申请不动产登记"⟩
theorem rule_33d26e8efb13_37 (x : Request) :
    basis check_33d26e8efb13_37 x = .allowed ↔ established check_33d26e8efb13_37 x :=
  basis_iff check_33d26e8efb13_37 x
example : tests check_33d26e8efb13_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第四十条（节选）　依法取得宅基地使用权的，可以单独就宅基地使用权申请不动产登记。
条件许可行为
-/
def check_33d26e8efb13_40 : Rule := ⟨.may, some "依法取得宅基地使用权的", none, "单独就宅基地使用权申请不动产登记"⟩
theorem rule_33d26e8efb13_40 (x : Request) :
    basis check_33d26e8efb13_40 x = .allowed ↔ established check_33d26e8efb13_40 x :=
  basis_iff check_33d26e8efb13_40 x
example : tests check_33d26e8efb13_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第四十四条（节选）　依法以承包方式在土地上从事种植业或者养殖业生产活动的，可以申请土地承包经营权不动产首次登记。
条件许可行为
-/
def check_33d26e8efb13_44 : Rule := ⟨.may, some "依法以承包方式在土地上从事种植业或者养殖业生产活动的", none, "申请土地承包经营权不动产首次登记"⟩
theorem rule_33d26e8efb13_44 (x : Request) :
    basis check_33d26e8efb13_44 x = .allowed ↔ established check_33d26e8efb13_44 x :=
  basis_iff check_33d26e8efb13_44 x
example : tests check_33d26e8efb13_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第六十五条（节选）　异议登记受理后，异议登记申请人可以申请注销异议登记；
条件许可行为
-/
def check_33d26e8efb13_65 : Rule := ⟨.may, some "异议登记受理后", some "异议登记申请人", "申请注销异议登记"⟩
theorem rule_33d26e8efb13_65 (x : Request) :
    basis check_33d26e8efb13_65 x = .allowed ↔ established check_33d26e8efb13_65 x :=
  basis_iff check_33d26e8efb13_65 x
example : tests check_33d26e8efb13_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第十二条（节选）　企业、事业单位可以根据国家有关规定接受社会组织和个人对继续教育事业的捐助。
主体许可行为
-/
def check_3045d1dfb912_12 : Rule := ⟨.may, none, some "企业、事业单位", "根据国家有关规定接受社会组织和个人对继续教育事业的捐助"⟩
theorem rule_3045d1dfb912_12 (x : Request) :
    basis check_3045d1dfb912_12 x = .allowed ↔ established check_3045d1dfb912_12 x :=
  basis_iff check_3045d1dfb912_12 x
example : tests check_3045d1dfb912_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第二十八条（节选）　农村集体经济组织可以根据实际情况提供相关的福利待遇。
主体许可行为
-/
def check_a8975c7c9aa4_28 : Rule := ⟨.may, none, some "农村集体经济组织", "根据实际情况提供相关的福利待遇"⟩
theorem rule_a8975c7c9aa4_28 (x : Request) :
    basis check_a8975c7c9aa4_28 x = .allowed ↔ established check_a8975c7c9aa4_28 x :=
  basis_iff check_a8975c7c9aa4_28 x
example : tests check_a8975c7c9aa4_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第十九条（节选）　捐献者的配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女在病情救治需要接受人体器官移植时，可以优先排序。
条件许可行为
-/
def check_d49b3a6daff5_19 : Rule := ⟨.may, some "捐献者的配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女在病情救治需要接受人体器官移植时", none, "优先排序"⟩
theorem rule_d49b3a6daff5_19 (x : Request) :
    basis check_d49b3a6daff5_19 x = .allowed ↔ established check_d49b3a6daff5_19 x :=
  basis_iff check_d49b3a6daff5_19 x
example : tests check_d49b3a6daff5_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第五十五条（节选）　区人民政府可以结合工作实际设立人才发展专项资金。
主体许可行为
-/
def check_78f151ec4977_55 : Rule := ⟨.may, none, some "区人民政府", "结合工作实际设立人才发展专项资金"⟩
theorem rule_78f151ec4977_55 (x : Request) :
    basis check_78f151ec4977_55 x = .allowed ↔ established check_78f151ec4977_55 x :=
  basis_iff check_78f151ec4977_55 x
example : tests check_78f151ec4977_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第二条（节选）　代表在市人民代表大会会议期间和闭会期间，有权向市人民代表大会及其常务委员会提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_6d1388a5ca37_2 : Rule := ⟨.right, some "代表在市人民代表大会会议期间和闭会期间", none, "向市人民代表大会及其常务委员会提出对各方面工作的建议、批评和意见"⟩
theorem rule_6d1388a5ca37_2 (x : Request) :
    basis check_6d1388a5ca37_2 x = .entitled ↔ established check_6d1388a5ca37_2 x :=
  basis_iff check_6d1388a5ca37_2 x
example : tests check_6d1388a5ca37_2 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第十二条（节选）　代表可以向大会秘书处或者代表工作机构提出撤回所提建议、批评和意见。
主体许可行为
-/
def check_6d1388a5ca37_12 : Rule := ⟨.may, none, some "代表", "向大会秘书处或者代表工作机构提出撤回所提建议、批评和意见"⟩
theorem rule_6d1388a5ca37_12 (x : Request) :
    basis check_6d1388a5ca37_12 x = .allowed ↔ established check_6d1388a5ca37_12 x :=
  basis_iff check_6d1388a5ca37_12 x
example : tests check_6d1388a5ca37_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第三十二条（节选）　代表可以随时了解其所提建议、批评和意见的办理情况。
主体许可行为
-/
def check_6d1388a5ca37_32 : Rule := ⟨.may, none, some "代表", "随时了解其所提建议、批评和意见的办理情况"⟩
theorem rule_6d1388a5ca37_32 (x : Request) :
    basis check_6d1388a5ca37_32 x = .allowed ↔ established check_6d1388a5ca37_32 x :=
  basis_iff check_6d1388a5ca37_32 x
example : tests check_6d1388a5ca37_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第十八条（节选）　有关机关、组织研究代表议案时，可以听取提议案代表对议案的说明和对议案的处理建议。
条件许可行为
-/
def check_8b7fb74b7800_18 : Rule := ⟨.may, some "有关机关、组织研究代表议案时", none, "听取提议案代表对议案的说明和对议案的处理建议"⟩
theorem rule_8b7fb74b7800_18 (x : Request) :
    basis check_8b7fb74b7800_18 x = .allowed ↔ established check_8b7fb74b7800_18 x :=
  basis_iff check_8b7fb74b7800_18 x
example : tests check_8b7fb74b7800_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第三条（节选）　人民政府、监察委员会、人民法院和人民检察院可以向本级人大常委会要求报告专项工作。
主体许可行为
-/
def check_cbb8d993db2b_3 : Rule := ⟨.may, none, some "人民政府、监察委员会、人民法院和人民检察院", "向本级人大常委会要求报告专项工作"⟩
theorem rule_cbb8d993db2b_3 (x : Request) :
    basis check_cbb8d993db2b_3 x = .allowed ↔ established check_cbb8d993db2b_3 x :=
  basis_iff check_cbb8d993db2b_3 x
example : tests check_cbb8d993db2b_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第十八条（节选）　人民政府、监察委员会、人民法院或者人民检察院不落实专项工作报告的审议意见或者落实不力的，人大常委会可以通过询问、专题询问、质询、特定问题调查等方式加强监督。
条件许可行为
-/
def check_cbb8d993db2b_18 : Rule := ⟨.may, some "人民政府、监察委员会、人民法院或者人民检察院不落实专项工作报告的审议意见或者落实不力的", some "人大常委会", "通过询问、专题询问、质询、特定问题调查等方式加强监督"⟩
theorem rule_cbb8d993db2b_18 (x : Request) :
    basis check_cbb8d993db2b_18 x = .allowed ↔ established check_cbb8d993db2b_18 x :=
  basis_iff check_cbb8d993db2b_18 x
example : tests check_cbb8d993db2b_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第三十八条（节选）　市和区人大常委会对规范性文件的主动审查工作结束后，法制工作委员会可以通过备案审查信息平台向制定机关反馈审查结果。
条件许可行为
-/
def check_0c36f6d1d318_38 : Rule := ⟨.may, some "市和区人大常委会对规范性文件的主动审查工作结束后", some "法制工作委员会", "通过备案审查信息平台向制定机关反馈审查结果"⟩
theorem rule_0c36f6d1d318_38 (x : Request) :
    basis check_0c36f6d1d318_38 x = .allowed ↔ established check_0c36f6d1d318_38 x :=
  basis_iff check_0c36f6d1d318_38 x
example : tests check_0c36f6d1d318_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第六条（节选）　市人民政府、市监察委员会、市高级人民法院和市人民检察院可以向市人大常委会提出年度执法检查议题建议。
主体许可行为
-/
def check_9b878f7b56ad_6 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市高级人民法院和市人民检察院", "向市人大常委会提出年度执法检查议题建议"⟩
theorem rule_9b878f7b56ad_6 (x : Request) :
    basis check_9b878f7b56ad_6 x = .allowed ↔ established check_9b878f7b56ad_6 x :=
  basis_iff check_9b878f7b56ad_6 x
example : tests check_9b878f7b56ad_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第十条（节选）　执法检查前，市人大有关专门委员会或者常委会有关工作机构可以对重点问题开展专题调查研究。
条件许可行为
-/
def check_9b878f7b56ad_10 : Rule := ⟨.may, some "执法检查前", some "市人大有关专门委员会或者常委会有关工作机构", "对重点问题开展专题调查研究"⟩
theorem rule_9b878f7b56ad_10 (x : Request) :
    basis check_9b878f7b56ad_10 x = .allowed ↔ established check_9b878f7b56ad_10 x :=
  basis_iff check_9b878f7b56ad_10 x
example : tests check_9b878f7b56ad_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第十二条（节选）　市人大常委会可以委托区人大常委会对有关法律、法规或者相关法律制度在本行政区域内的实施情况进行检查。
主体许可行为
-/
def check_9b878f7b56ad_12 : Rule := ⟨.may, none, some "市人大常委会", "委托区人大常委会对有关法律、法规或者相关法律制度在本行政区域内的实施情况进行检查"⟩
theorem rule_9b878f7b56ad_12 (x : Request) :
    basis check_9b878f7b56ad_12 x = .allowed ↔ established check_9b878f7b56ad_12 x :=
  basis_iff check_9b878f7b56ad_12 x
example : tests check_9b878f7b56ad_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第二十五条（节选）　市人大常委会全体会议听取执法检查报告后，可以在全体会议、分组会议或者联组会议上进行审议。
条件许可行为
-/
def check_9b878f7b56ad_25 : Rule := ⟨.may, some "市人大常委会全体会议听取执法检查报告后", none, "在全体会议、分组会议或者联组会议上进行审议"⟩
theorem rule_9b878f7b56ad_25 (x : Request) :
    basis check_9b878f7b56ad_25 x = .allowed ↔ established check_9b878f7b56ad_25 x :=
  basis_iff check_9b878f7b56ad_25 x
example : tests check_9b878f7b56ad_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第三十三条（节选）　法律、法规或者相关法律制度实施主管机关不落实执法检查所提意见或者落实不力的，市人大常委会可以通过询问、专题询问、质询、特定问题调查等方式加强监督。
条件许可行为
-/
def check_9b878f7b56ad_33 : Rule := ⟨.may, some "法律、法规或者相关法律制度实施主管机关不落实执法检查所提意见或者落实不力的", some "市人大常委会", "通过询问、专题询问、质询、特定问题调查等方式加强监督"⟩
theorem rule_9b878f7b56ad_33 (x : Request) :
    basis check_9b878f7b56ad_33 x = .allowed ↔ established check_9b878f7b56ad_33 x :=
  basis_iff check_9b878f7b56ad_33 x
example : tests check_9b878f7b56ad_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第六十二条（节选）　调查委员会可以聘请有关专家参加调查工作。
主体许可行为
-/
def check_afc2181346ad_62 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加调查工作"⟩
theorem rule_afc2181346ad_62 (x : Request) :
    basis check_afc2181346ad_62 x = .allowed ↔ established check_afc2181346ad_62 x :=
  basis_iff check_afc2181346ad_62 x
example : tests check_afc2181346ad_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第三十条（节选）　缴存住房公积金的职工在购买、建造、翻建、大修自有住房时，可以向市住房公积金管理中心申请住房公积金贷款。
条件许可行为
-/
def check_545467a8a381_30 : Rule := ⟨.may, some "缴存住房公积金的职工在购买、建造、翻建、大修自有住房时", none, "向市住房公积金管理中心申请住房公积金贷款"⟩
theorem rule_545467a8a381_30 (x : Request) :
    basis check_545467a8a381_30 x = .allowed ↔ established check_545467a8a381_30 x :=
  basis_iff check_545467a8a381_30 x
example : tests check_545467a8a381_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第五十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_545467a8a381_52 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_545467a8a381_52 (x : Request) :
    basis check_545467a8a381_52 x = .allowed ↔ established check_545467a8a381_52 x :=
  basis_iff check_545467a8a381_52 x
example : tests check_545467a8a381_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第三十条（节选）　逾期不补签的，供电企业可以终止供电用电关系。
条件许可行为
-/
def check_1932c9dd51bc_30 : Rule := ⟨.may, some "逾期不补签的", some "供电企业", "终止供电用电关系"⟩
theorem rule_1932c9dd51bc_30 (x : Request) :
    basis check_1932c9dd51bc_30 x = .allowed ↔ established check_1932c9dd51bc_30 x :=
  basis_iff check_1932c9dd51bc_30 x
example : tests check_1932c9dd51bc_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第四十九条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_1932c9dd51bc_49 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_1932c9dd51bc_49 (x : Request) :
    basis check_1932c9dd51bc_49 x = .allowed ↔ established check_1932c9dd51bc_49 x :=
  basis_iff check_1932c9dd51bc_49 x
example : tests check_1932c9dd51bc_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第二十八条（节选）　经有关部门认定为市级以上研发机构的，可以享受国家和本市规定的资金补贴。
条件许可行为
-/
def check_fd08311c2ccb_28 : Rule := ⟨.may, some "经有关部门认定为市级以上研发机构的", none, "享受国家和本市规定的资金补贴"⟩
theorem rule_fd08311c2ccb_28 (x : Request) :
    basis check_fd08311c2ccb_28 x = .allowed ↔ established check_fd08311c2ccb_28 x :=
  basis_iff check_fd08311c2ccb_28 x
example : tests check_fd08311c2ccb_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第三十三条（节选）　商业经营者有权拒绝违反国家规定的任何收费、摊派、指定购买等行为。
主体权利行使
-/
def check_40171d116b14_33 : Rule := ⟨.right, none, some "商业经营者", "拒绝违反国家规定的任何收费、摊派、指定购买等行为"⟩
theorem rule_40171d116b14_33 (x : Request) :
    basis check_40171d116b14_33 x = .entitled ↔ established check_40171d116b14_33 x :=
  basis_iff check_40171d116b14_33 x
example : tests check_40171d116b14_33 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第二十九条（节选）　依法获取的各类数据经处理无法识别特定数据提供者且不能复原的，可以交易、交换或者以其他方式开发利用。
条件许可行为
-/
def check_2523c83fab3b_29 : Rule := ⟨.may, some "依法获取的各类数据经处理无法识别特定数据提供者且不能复原的", none, "交易、交换或者以其他方式开发利用"⟩
theorem rule_2523c83fab3b_29 (x : Request) :
    basis check_2523c83fab3b_29 x = .allowed ↔ established check_2523c83fab3b_29 x :=
  basis_iff check_2523c83fab3b_29 x
example : tests check_2523c83fab3b_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第二十九条（节选）　作出突出贡献的，可以按照规定破格申报高级职称。
条件许可行为
-/
def check_02801c824f6b_29 : Rule := ⟨.may, some "作出突出贡献的", none, "按照规定破格申报高级职称"⟩
theorem rule_02801c824f6b_29 (x : Request) :
    basis check_02801c824f6b_29 x = .allowed ↔ established check_02801c824f6b_29 x :=
  basis_iff check_02801c824f6b_29 x
example : tests check_02801c824f6b_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第三十四条（节选）　国有企业可以按照规定对重要技术人员实施股权和分红激励。
主体许可行为
-/
def check_02801c824f6b_34 : Rule := ⟨.may, none, some "国有企业", "按照规定对重要技术人员实施股权和分红激励"⟩
theorem rule_02801c824f6b_34 (x : Request) :
    basis check_02801c824f6b_34 x = .allowed ↔ established check_02801c824f6b_34 x :=
  basis_iff check_02801c824f6b_34 x
example : tests check_02801c824f6b_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第二十七条（节选）　创新应用活动主体需要在本市测试智能网联汽车自动驾驶等功能的，可以向市工业和信息化部门申请开展道路测试活动。
条件许可行为
-/
def check_2deb94a4c7e5_27 : Rule := ⟨.may, some "创新应用活动主体需要在本市测试智能网联汽车自动驾驶等功能的", none, "向市工业和信息化部门申请开展道路测试活动"⟩
theorem rule_2deb94a4c7e5_27 (x : Request) :
    basis check_2deb94a4c7e5_27 x = .allowed ↔ established check_2deb94a4c7e5_27 x :=
  basis_iff check_2deb94a4c7e5_27 x
example : tests check_2deb94a4c7e5_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第二十九条（节选）　创新应用活动主体完成智能网联汽车道路测试、示范应用活动的，可以向市工业和信息化部门申请开展安全评估。
条件许可行为
-/
def check_2deb94a4c7e5_29 : Rule := ⟨.may, some "创新应用活动主体完成智能网联汽车道路测试、示范应用活动的", none, "向市工业和信息化部门申请开展安全评估"⟩
theorem rule_2deb94a4c7e5_29 (x : Request) :
    basis check_2deb94a4c7e5_29 x = .allowed ↔ established check_2deb94a4c7e5_29 x :=
  basis_iff check_2deb94a4c7e5_29 x
example : tests check_2deb94a4c7e5_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文节选
第二十二条（节选）　逾期不申请复议也不提起诉讼又不履行处罚决定的，做出处罚决定的机关可以申请人民法院强制执行。
条件许可行为
-/
def check_3e00f0a7cfa9_22 : Rule := ⟨.may, some "逾期不申请复议也不提起诉讼又不履行处罚决定的", some "做出处罚决定的机关", "申请人民法院强制执行"⟩
theorem rule_3e00f0a7cfa9_22 (x : Request) :
    basis check_3e00f0a7cfa9_22 x = .allowed ↔ established check_3e00f0a7cfa9_22 x :=
  basis_iff check_3e00f0a7cfa9_22 x
example : tests check_3e00f0a7cfa9_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第二十四条（节选）　对破坏公共文化设施或者扰乱公共文化服务秩序的，公共文化设施管理单位工作人员有权予以劝阻、制止；
条件权利行使
-/
def check_41fc1e2ce7db_24 : Rule := ⟨.right, some "对破坏公共文化设施或者扰乱公共文化服务秩序的", some "公共文化设施管理单位工作人员", "予以劝阻、制止"⟩
theorem rule_41fc1e2ce7db_24 (x : Request) :
    basis check_41fc1e2ce7db_24 x = .entitled ↔ established check_41fc1e2ce7db_24 x :=
  basis_iff check_41fc1e2ce7db_24 x
example : tests check_41fc1e2ce7db_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第三十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_f36e820925ef_35 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_f36e820925ef_35 (x : Request) :
    basis check_f36e820925ef_35 x = .allowed ↔ established check_f36e820925ef_35 x :=
  basis_iff check_f36e820925ef_35 x
example : tests check_f36e820925ef_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第五十八条（节选）　当事人对监控记录资料有争议的，可以申请复核。
条件许可行为
-/
def check_14204e7dde11_58 : Rule := ⟨.may, some "当事人对监控记录资料有争议的", none, "申请复核"⟩
theorem rule_14204e7dde11_58 (x : Request) :
    basis check_14204e7dde11_58 x = .allowed ↔ established check_14204e7dde11_58 x :=
  basis_iff check_14204e7dde11_58 x
example : tests check_14204e7dde11_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第四十二条（节选）　参加养老服务的志愿者需要养老服务时，可以优先享受养老服务。
条件许可行为
-/
def check_c1f051990a50_42 : Rule := ⟨.may, some "参加养老服务的志愿者需要养老服务时", none, "优先享受养老服务"⟩
theorem rule_c1f051990a50_42 (x : Request) :
    basis check_c1f051990a50_42 x = .allowed ↔ established check_c1f051990a50_42 x :=
  basis_iff check_c1f051990a50_42 x
example : tests check_c1f051990a50_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第二十条（节选）　有条件的区县人民政府可以给予补助。
主体许可行为
-/
def check_d0155772349b_20 : Rule := ⟨.may, none, some "有条件的区县人民政府", "给予补助"⟩
theorem rule_d0155772349b_20 (x : Request) :
    basis check_d0155772349b_20 x = .allowed ↔ established check_d0155772349b_20 x :=
  basis_iff check_d0155772349b_20 x
example : tests check_d0155772349b_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第十五条（节选）　陈述人在规定的时间内未能详尽发表意见的，可以用书面形式提交听证机构。
条件许可行为
-/
def check_e57897d929e7_15 : Rule := ⟨.may, some "陈述人在规定的时间内未能详尽发表意见的", none, "用书面形式提交听证机构"⟩
theorem rule_e57897d929e7_15 (x : Request) :
    basis check_e57897d929e7_15 x = .allowed ↔ established check_e57897d929e7_15 x :=
  basis_iff check_e57897d929e7_15 x
example : tests check_e57897d929e7_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第十条（节选）　其他医疗机构可以自愿参加医疗责任保险。
主体许可行为
-/
def check_d66391822e46_10 : Rule := ⟨.may, none, some "其他医疗机构", "自愿参加医疗责任保险"⟩
theorem rule_d66391822e46_10 (x : Request) :
    basis check_d66391822e46_10 x = .allowed ↔ established check_d66391822e46_10 x :=
  basis_iff check_d66391822e46_10 x
example : tests check_d66391822e46_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第二十三条（节选）　医疗责任保险承保公司可以委派理赔人员参加医疗纠纷调解。
主体许可行为
-/
def check_d66391822e46_23 : Rule := ⟨.may, none, some "医疗责任保险承保公司", "委派理赔人员参加医疗纠纷调解"⟩
theorem rule_d66391822e46_23 (x : Request) :
    basis check_d66391822e46_23 x = .allowed ↔ established check_d66391822e46_23 x :=
  basis_iff check_d66391822e46_23 x
example : tests check_d66391822e46_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第十八条（节选）　华侨领取基本养老金后出国定居的，可以按照国家和本市有关规定继续领取基本养老金。
条件许可行为
-/
def check_afcb3a1cbe7d_18 : Rule := ⟨.may, some "华侨领取基本养老金后出国定居的", none, "按照国家和本市有关规定继续领取基本养老金"⟩
theorem rule_afcb3a1cbe7d_18 (x : Request) :
    basis check_afcb3a1cbe7d_18 x = .allowed ↔ established check_afcb3a1cbe7d_18 x :=
  basis_iff check_afcb3a1cbe7d_18 x
example : tests check_afcb3a1cbe7d_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第十八条（节选）　对符合条件而没有申报历史文化名镇、名村、街区的，市规划资源部门会同市文化和旅游部门可以向所在地的区人民政府提出申报建议；
条件许可行为
-/
def check_cb0a147a2168_18 : Rule := ⟨.may, some "对符合条件而没有申报历史文化名镇、名村、街区的", some "市规划资源部门会同市文化和旅游部门", "向所在地的区人民政府提出申报建议"⟩
theorem rule_cb0a147a2168_18 (x : Request) :
    basis check_cb0a147a2168_18 x = .allowed ↔ established check_cb0a147a2168_18 x :=
  basis_iff check_cb0a147a2168_18 x
example : tests check_cb0a147a2168_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第四十八条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_69180cb24895_48 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_69180cb24895_48 (x : Request) :
    basis check_69180cb24895_48 x = .allowed ↔ established check_69180cb24895_48 x :=
  basis_iff check_69180cb24895_48 x
example : tests check_69180cb24895_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第五十条（节选）　对已核实权属界线的，可以按照地籍调查成果确定界址。
条件许可行为
-/
def check_a4b35057b5bb_50 : Rule := ⟨.may, some "对已核实权属界线的", none, "按照地籍调查成果确定界址"⟩
theorem rule_a4b35057b5bb_50 (x : Request) :
    basis check_a4b35057b5bb_50 x = .allowed ↔ established check_a4b35057b5bb_50 x :=
  basis_iff check_a4b35057b5bb_50 x
example : tests check_a4b35057b5bb_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第六十四条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_2f5eb3d9452c_64 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_2f5eb3d9452c_64 (x : Request) :
    basis check_2f5eb3d9452c_64 x = .allowed ↔ established check_2f5eb3d9452c_64 x :=
  basis_iff check_2f5eb3d9452c_64 x
example : tests check_2f5eb3d9452c_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第五十八条（节选）　在乡、村庄规划区范围内使用原有宅基地建设村民住宅的，区城乡规划主管部门可以委托乡、镇人民政府核发乡村建设规划许可证。
条件许可行为
-/
def check_c2f1437f4504_58 : Rule := ⟨.may, some "在乡、村庄规划区范围内使用原有宅基地建设村民住宅的", some "区城乡规划主管部门", "委托乡、镇人民政府核发乡村建设规划许可证"⟩
theorem rule_c2f1437f4504_58 (x : Request) :
    basis check_c2f1437f4504_58 x = .allowed ↔ established check_c2f1437f4504_58 x :=
  basis_iff check_c2f1437f4504_58 x
example : tests check_c2f1437f4504_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第七十一条（节选）　有前两款所列行为情节严重或者逾期不改正的，市人民政府可以决定暂停审批该区城乡规划,暂停该区的规划实施的行政审批。
条件许可行为
-/
def check_c2f1437f4504_71 : Rule := ⟨.may, some "有前两款所列行为情节严重或者逾期不改正的", some "市人民政府", "决定暂停审批该区城乡规划,暂停该区的规划实施的行政审批"⟩
theorem rule_c2f1437f4504_71 (x : Request) :
    basis check_c2f1437f4504_71 x = .allowed ↔ established check_c2f1437f4504_71 x :=
  basis_iff check_c2f1437f4504_71 x
example : tests check_c2f1437f4504_71 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第四十五条（节选）　对逾期不缴纳罚款的，城市道路管理部门可以每日按照罚款数额的百分之三加处罚款。
条件许可行为
-/
def check_8bb03f697d33_45 : Rule := ⟨.may, some "对逾期不缴纳罚款的", some "城市道路管理部门", "每日按照罚款数额的百分之三加处罚款"⟩
theorem rule_8bb03f697d33_45 (x : Request) :
    basis check_8bb03f697d33_45 x = .allowed ↔ established check_8bb03f697d33_45 x :=
  basis_iff check_8bb03f697d33_45 x
example : tests check_8bb03f697d33_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第三十一条（节选）　用人单位和职工以及退休人员有权对养老保险基金经办机构及其工作人员的违法行为进行举报。
主体权利行使
-/
def check_8f06f2d45a09_31 : Rule := ⟨.right, none, some "用人单位和职工以及退休人员", "对养老保险基金经办机构及其工作人员的违法行为进行举报"⟩
theorem rule_8f06f2d45a09_31 (x : Request) :
    basis check_8f06f2d45a09_31 x = .entitled ↔ established check_8f06f2d45a09_31 x :=
  basis_iff check_8f06f2d45a09_31 x
example : tests check_8f06f2d45a09_31 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_8f06f2d45a09_36 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_8f06f2d45a09_36 (x : Request) :
    basis check_8f06f2d45a09_36 x = .allowed ↔ established check_8f06f2d45a09_36 x :=
  basis_iff check_8f06f2d45a09_36 x
example : tests check_8f06f2d45a09_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第三十八条（节选）　发生养老保险争议的，可以依法申请仲裁或者起诉。
条件许可行为
-/
def check_8f06f2d45a09_38 : Rule := ⟨.may, some "发生养老保险争议的", none, "依法申请仲裁或者起诉"⟩
theorem rule_8f06f2d45a09_38 (x : Request) :
    basis check_8f06f2d45a09_38 x = .allowed ↔ established check_8f06f2d45a09_38 x :=
  basis_iff check_8f06f2d45a09_38 x
example : tests check_8f06f2d45a09_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第三十三条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_b05ff8383ac8_33 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_b05ff8383ac8_33 (x : Request) :
    basis check_b05ff8383ac8_33 x = .allowed ↔ established check_b05ff8383ac8_33 x :=
  basis_iff check_b05ff8383ac8_33 x
example : tests check_b05ff8383ac8_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第十二条（节选）　未及时缴纳的，可以按照规定补缴。
条件许可行为
-/
def check_83ad3ddb4c04_12 : Rule := ⟨.may, some "未及时缴纳的", none, "按照规定补缴"⟩
theorem rule_83ad3ddb4c04_12 (x : Request) :
    basis check_83ad3ddb4c04_12 x = .allowed ↔ established check_83ad3ddb4c04_12 x :=
  basis_iff check_83ad3ddb4c04_12 x
example : tests check_83ad3ddb4c04_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第二十一条（节选）　符合本市建立家庭病床规定条件的，参保人员可以申请家庭病床治疗。
条件许可行为
-/
def check_83ad3ddb4c04_21 : Rule := ⟨.may, some "符合本市建立家庭病床规定条件的", some "参保人员", "申请家庭病床治疗"⟩
theorem rule_83ad3ddb4c04_21 (x : Request) :
    basis check_83ad3ddb4c04_21 x = .allowed ↔ established check_83ad3ddb4c04_21 x :=
  basis_iff check_83ad3ddb4c04_21 x
example : tests check_83ad3ddb4c04_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第二十五条（节选）　公民、法人和其他组织发现市和区人民政府及其生态环境主管部门或者其他有关部门不依法履行大气环境相关监督管理职责的，可以向其上级机关或者监察机关举报。
条件许可行为
-/
def check_9a0d228dba15_25 : Rule := ⟨.may, some "公民、法人和其他组织发现市和区人民政府及其生态环境主管部门或者其他有关部门不依法履行大气环境相关监督管理职责的", none, "向其上级机关或者监察机关举报"⟩
theorem rule_9a0d228dba15_25 (x : Request) :
    basis check_9a0d228dba15_25 x = .allowed ↔ established check_9a0d228dba15_25 x :=
  basis_iff check_9a0d228dba15_25 x
example : tests check_9a0d228dba15_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第四十五条（节选）　生态环境主管部门可以在机动车停放地对在用机动车的污染物排放状况进行监督抽测。
主体许可行为
-/
def check_9a0d228dba15_45 : Rule := ⟨.may, none, some "生态环境主管部门", "在机动车停放地对在用机动车的污染物排放状况进行监督抽测"⟩
theorem rule_9a0d228dba15_45 (x : Request) :
    basis check_9a0d228dba15_45 x = .allowed ↔ established check_9a0d228dba15_45 x :=
  basis_iff check_9a0d228dba15_45 x
example : tests check_9a0d228dba15_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第七十四条（节选）　拒不停止排放污染物的，生态环境主管部门可以责令其采取限制生产、停产整治等措施；
条件许可行为
-/
def check_9a0d228dba15_74 : Rule := ⟨.may, some "拒不停止排放污染物的", some "生态环境主管部门", "责令其采取限制生产、停产整治等措施"⟩
theorem rule_9a0d228dba15_74 (x : Request) :
    basis check_9a0d228dba15_74 x = .allowed ↔ established check_9a0d228dba15_74 x :=
  basis_iff check_9a0d228dba15_74 x
example : tests check_9a0d228dba15_74 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第十三条（节选）　妇女和妇女组织有权向各级国家机关提出妇女权益保障方面的意见和建议。
主体权利行使
-/
def check_a245b9d067f2_13 : Rule := ⟨.right, none, some "妇女和妇女组织", "向各级国家机关提出妇女权益保障方面的意见和建议"⟩
theorem rule_a245b9d067f2_13 (x : Request) :
    basis check_a245b9d067f2_13 x = .entitled ↔ established check_a245b9d067f2_13 x :=
  basis_iff check_a245b9d067f2_13 x
example : tests check_a245b9d067f2_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第二十一条（节选）　妇女遭受上述侵害或者面临上述侵害现实危险的，可以依法向人民法院申请人身安全保护令。
条件许可行为
-/
def check_a245b9d067f2_21 : Rule := ⟨.may, some "妇女遭受上述侵害或者面临上述侵害现实危险的", none, "依法向人民法院申请人身安全保护令"⟩
theorem rule_a245b9d067f2_21 (x : Request) :
    basis check_a245b9d067f2_21 x = .allowed ↔ established check_a245b9d067f2_21 x :=
  basis_iff check_a245b9d067f2_21 x
example : tests check_a245b9d067f2_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第五十六条（节选）　妇女的合法权益受到侵害的，可以向妇女联合会等妇女组织求助。
条件许可行为
-/
def check_a245b9d067f2_56 : Rule := ⟨.may, some "妇女的合法权益受到侵害的", none, "向妇女联合会等妇女组织求助"⟩
theorem rule_a245b9d067f2_56 (x : Request) :
    basis check_a245b9d067f2_56 x = .allowed ↔ established check_a245b9d067f2_56 x :=
  basis_iff check_a245b9d067f2_56 x
example : tests check_a245b9d067f2_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第五十八条（节选）　妇女在就业过程中遭到性别歧视的，可以向人力资源和社会保障部门、工会、妇女联合会等相关单位举报投诉。
条件许可行为
-/
def check_a245b9d067f2_58 : Rule := ⟨.may, some "妇女在就业过程中遭到性别歧视的", none, "向人力资源和社会保障部门、工会、妇女联合会等相关单位举报投诉"⟩
theorem rule_a245b9d067f2_58 (x : Request) :
    basis check_a245b9d067f2_58 x = .allowed ↔ established check_a245b9d067f2_58 x :=
  basis_iff check_a245b9d067f2_58 x
example : tests check_a245b9d067f2_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第四十二条（节选）　有关部门可以依法对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计。
主体许可行为
-/
def check_8b3b780d39d7_42 : Rule := ⟨.may, none, some "有关部门", "依法对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计"⟩
theorem rule_8b3b780d39d7_42 (x : Request) :
    basis check_8b3b780d39d7_42 x = .allowed ↔ established check_8b3b780d39d7_42 x :=
  basis_iff check_8b3b780d39d7_42 x
example : tests check_8b3b780d39d7_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第九条（节选）　任何社会组织或者个人有权对违反义务教育法律、法规的行为提出检举或者控告。
主体权利行使
-/
def check_a5d0d9d206bc_9 : Rule := ⟨.right, none, some "任何社会组织或者个人", "对违反义务教育法律、法规的行为提出检举或者控告"⟩
theorem rule_a5d0d9d206bc_9 (x : Request) :
    basis check_a5d0d9d206bc_9 x = .entitled ↔ established check_a5d0d9d206bc_9 x :=
  basis_iff check_a5d0d9d206bc_9 x
example : tests check_a5d0d9d206bc_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第三十二条（节选）　大学、高中和中专学校可以结合军训进行人民防空知识教育。
主体许可行为
-/
def check_c64f659481e4_32 : Rule := ⟨.may, none, some "大学、高中和中专学校", "结合军训进行人民防空知识教育"⟩
theorem rule_c64f659481e4_32 (x : Request) :
    basis check_c64f659481e4_32 x = .allowed ↔ established check_c64f659481e4_32 x :=
  basis_iff check_c64f659481e4_32 x
example : tests check_c64f659481e4_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第十五条（节选）　代表有权对大会主席团和代表依法提出的各项选举和表决的人选提出意见。
主体权利行使
-/
def check_05ecc0f8c64e_15 : Rule := ⟨.right, none, some "代表", "对大会主席团和代表依法提出的各项选举和表决的人选提出意见"⟩
theorem rule_05ecc0f8c64e_15 (x : Request) :
    basis check_05ecc0f8c64e_15 x = .entitled ↔ established check_05ecc0f8c64e_15 x :=
  basis_iff check_05ecc0f8c64e_15 x
example : tests check_05ecc0f8c64e_15 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第十七条（节选）　代表在审议议案和报告时，可以就审议内容的有关问题向本级有关国家机关提出询问。
条件许可行为
-/
def check_05ecc0f8c64e_17 : Rule := ⟨.may, some "代表在审议议案和报告时", none, "就审议内容的有关问题向本级有关国家机关提出询问"⟩
theorem rule_05ecc0f8c64e_17 (x : Request) :
    basis check_05ecc0f8c64e_17 x = .allowed ↔ established check_05ecc0f8c64e_17 x :=
  basis_iff check_05ecc0f8c64e_17 x
example : tests check_05ecc0f8c64e_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第二十二条（节选）　代表有权向本级人民代表大会书面提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_05ecc0f8c64e_22 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会书面提出对各方面工作的建议、批评和意见"⟩
theorem rule_05ecc0f8c64e_22 (x : Request) :
    basis check_05ecc0f8c64e_22 x = .entitled ↔ established check_05ecc0f8c64e_22 x :=
  basis_iff check_05ecc0f8c64e_22 x
example : tests check_05ecc0f8c64e_22 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第二十四条（节选）　代表可以通过走访、座谈、调研等多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_05ecc0f8c64e_24 : Rule := ⟨.may, none, some "代表", "通过走访、座谈、调研等多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_05ecc0f8c64e_24 (x : Request) :
    basis check_05ecc0f8c64e_24 x = .allowed ↔ established check_05ecc0f8c64e_24 x :=
  basis_iff check_05ecc0f8c64e_24 x
example : tests check_05ecc0f8c64e_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第三十二条（节选）　区人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_05ecc0f8c64e_32 : Rule := ⟨.may, none, some "区人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_05ecc0f8c64e_32 (x : Request) :
    basis check_05ecc0f8c64e_32 x = .allowed ↔ established check_05ecc0f8c64e_32 x :=
  basis_iff check_05ecc0f8c64e_32 x
example : tests check_05ecc0f8c64e_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第五十九条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_05ecc0f8c64e_59 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_05ecc0f8c64e_59 (x : Request) :
    basis check_05ecc0f8c64e_59 x = .entitled ↔ established check_05ecc0f8c64e_59 x :=
  basis_iff check_05ecc0f8c64e_59 x
example : tests check_05ecc0f8c64e_59 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第二十八条（节选）　区人民政府可以结合本区实际设立农业技术推广专项资金。
主体许可行为
-/
def check_dbe5e9489fa4_28 : Rule := ⟨.may, none, some "区人民政府", "结合本区实际设立农业技术推广专项资金"⟩
theorem rule_dbe5e9489fa4_28 (x : Request) :
    basis check_dbe5e9489fa4_28 x = .allowed ↔ established check_dbe5e9489fa4_28 x :=
  basis_iff check_dbe5e9489fa4_28 x
example : tests check_dbe5e9489fa4_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第三十四条（节选）　获得技术职称的农民技术人员可以受聘在国家农业技术推广机构从事农业技术推广工作。
主体许可行为
-/
def check_dbe5e9489fa4_34 : Rule := ⟨.may, none, some "获得技术职称的农民技术人员", "受聘在国家农业技术推广机构从事农业技术推广工作"⟩
theorem rule_dbe5e9489fa4_34 (x : Request) :
    basis check_dbe5e9489fa4_34 x = .allowed ↔ established check_dbe5e9489fa4_34 x :=
  basis_iff check_dbe5e9489fa4_34 x
example : tests check_dbe5e9489fa4_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第六条（节选）　经营者合法权益受到不正当竞争行为侵害的，可以依法向监督检查部门投诉。
条件许可行为
-/
def check_c0eb69eaf61a_6 : Rule := ⟨.may, some "经营者合法权益受到不正当竞争行为侵害的", none, "依法向监督检查部门投诉"⟩
theorem rule_c0eb69eaf61a_6 (x : Request) :
    basis check_c0eb69eaf61a_6 x = .allowed ↔ established check_c0eb69eaf61a_6 x :=
  basis_iff check_c0eb69eaf61a_6 x
example : tests check_c0eb69eaf61a_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第三十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_c0eb69eaf61a_34 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_c0eb69eaf61a_34 (x : Request) :
    basis check_c0eb69eaf61a_34 x = .allowed ↔ established check_c0eb69eaf61a_34 x :=
  basis_iff check_c0eb69eaf61a_34 x
example : tests check_c0eb69eaf61a_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第十五条（节选）　台湾同胞投资者因商务或者其他活动需要出境前往其他国家的，可以到市公安机关申请办理中华人民共和国护照。
条件许可行为
-/
def check_4b8fd15e81d3_15 : Rule := ⟨.may, some "台湾同胞投资者因商务或者其他活动需要出境前往其他国家的", none, "到市公安机关申请办理中华人民共和国护照"⟩
theorem rule_4b8fd15e81d3_15 (x : Request) :
    basis check_4b8fd15e81d3_15 x = .allowed ↔ established check_4b8fd15e81d3_15 x :=
  basis_iff check_4b8fd15e81d3_15 x
example : tests check_4b8fd15e81d3_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第十五条（节选）　提供的统计资料不能满足需要时，国防动员委员会办事机构可以依法组织开展国防动员潜力专项统计调查。
条件许可行为
-/
def check_3a0d0d1d67c3_15 : Rule := ⟨.may, some "提供的统计资料不能满足需要时", some "国防动员委员会办事机构", "依法组织开展国防动员潜力专项统计调查"⟩
theorem rule_3a0d0d1d67c3_15 (x : Request) :
    basis check_3a0d0d1d67c3_15 x = .allowed ↔ established check_3a0d0d1d67c3_15 x :=
  basis_iff check_3a0d0d1d67c3_15 x
example : tests check_3a0d0d1d67c3_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第十二条（节选）　被派遣劳动者有权加入劳务派遣单位的工会；
主体权利行使
-/
def check_e3ecc4fc9aeb_12 : Rule := ⟨.right, none, some "被派遣劳动者", "加入劳务派遣单位的工会"⟩
theorem rule_e3ecc4fc9aeb_12 (x : Request) :
    basis check_e3ecc4fc9aeb_12 x = .entitled ↔ established check_e3ecc4fc9aeb_12 x :=
  basis_iff check_e3ecc4fc9aeb_12 x
example : tests check_e3ecc4fc9aeb_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第十四条（节选）　不足十人的，可以设女职工委员。
条件许可行为
-/
def check_e3ecc4fc9aeb_14 : Rule := ⟨.may, some "不足十人的", none, "设女职工委员"⟩
theorem rule_e3ecc4fc9aeb_14 (x : Request) :
    basis check_e3ecc4fc9aeb_14 x = .allowed ↔ established check_e3ecc4fc9aeb_14 x :=
  basis_iff check_e3ecc4fc9aeb_14 x
example : tests check_e3ecc4fc9aeb_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第十七条（节选）　职工人数较多的，可以设工会专职工作人员。
条件许可行为
-/
def check_e3ecc4fc9aeb_17 : Rule := ⟨.may, some "职工人数较多的", none, "设工会专职工作人员"⟩
theorem rule_e3ecc4fc9aeb_17 (x : Request) :
    basis check_e3ecc4fc9aeb_17 x = .allowed ↔ established check_e3ecc4fc9aeb_17 x :=
  basis_iff check_e3ecc4fc9aeb_17 x
example : tests check_e3ecc4fc9aeb_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第三十八条（节选）　逾期仍不缴纳的，可以依法向人民法院申请支付令；
条件许可行为
-/
def check_e3ecc4fc9aeb_38 : Rule := ⟨.may, some "逾期仍不缴纳的", none, "依法向人民法院申请支付令"⟩
theorem rule_e3ecc4fc9aeb_38 (x : Request) :
    basis check_e3ecc4fc9aeb_38 x = .allowed ↔ established check_e3ecc4fc9aeb_38 x :=
  basis_iff check_e3ecc4fc9aeb_38 x
example : tests check_e3ecc4fc9aeb_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第九条（节选）　归侨、侨眷及其境外亲友将依法拥有的知识产权转让或者许可在本市企业、事业单位使用的，可以按照国家和本市有关规定获得转让、许可使用费。
条件许可行为
-/
def check_c74f1b2cd4e7_9 : Rule := ⟨.may, some "归侨、侨眷及其境外亲友将依法拥有的知识产权转让或者许可在本市企业、事业单位使用的", none, "按照国家和本市有关规定获得转让、许可使用费"⟩
theorem rule_c74f1b2cd4e7_9 (x : Request) :
    basis check_c74f1b2cd4e7_9 x = .allowed ↔ established check_c74f1b2cd4e7_9 x :=
  basis_iff check_c74f1b2cd4e7_9 x
example : tests check_c74f1b2cd4e7_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第十三条（节选）　村民有权更换不称职的村民代表。
主体权利行使
-/
def check_0cb8576f97a7_13 : Rule := ⟨.right, none, some "村民", "更换不称职的村民代表"⟩
theorem rule_0cb8576f97a7_13 (x : Request) :
    basis check_0cb8576f97a7_13 x = .entitled ↔ established check_0cb8576f97a7_13 x :=
  basis_iff check_0cb8576f97a7_13 x
example : tests check_0cb8576f97a7_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第十八条（节选）　村务监督机构可以设立民主理财、村务公开等监督小组。
主体许可行为
-/
def check_0cb8576f97a7_18 : Rule := ⟨.may, none, some "村务监督机构", "设立民主理财、村务公开等监督小组"⟩
theorem rule_0cb8576f97a7_18 (x : Request) :
    basis check_0cb8576f97a7_18 x = .allowed ↔ established check_0cb8576f97a7_18 x :=
  basis_iff check_0cb8576f97a7_18 x
example : tests check_0cb8576f97a7_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第八条（节选）　公民有权对破坏森林资源的行为进行制止、举报和控告。
主体权利行使
-/
def check_2e2c415bb730_8 : Rule := ⟨.right, none, some "公民", "对破坏森林资源的行为进行制止、举报和控告"⟩
theorem rule_2e2c415bb730_8 (x : Request) :
    basis check_2e2c415bb730_8 x = .entitled ↔ established check_2e2c415bb730_8 x :=
  basis_iff check_2e2c415bb730_8 x
example : tests check_2e2c415bb730_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第三十九条（节选）　林业经营者可以依法以林木抵押申请贷款。
主体许可行为
-/
def check_2e2c415bb730_39 : Rule := ⟨.may, none, some "林业经营者", "依法以林木抵押申请贷款"⟩
theorem rule_2e2c415bb730_39 (x : Request) :
    basis check_2e2c415bb730_39 x = .allowed ↔ established check_2e2c415bb730_39 x :=
  basis_iff check_2e2c415bb730_39 x
example : tests check_2e2c415bb730_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第四十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_2e2c415bb730_46 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_2e2c415bb730_46 (x : Request) :
    basis check_2e2c415bb730_46 x = .allowed ↔ established check_2e2c415bb730_46 x :=
  basis_iff check_2e2c415bb730_46 x
example : tests check_2e2c415bb730_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第二十六条（节选）　种子企业、科研院所、高等院校和种子科研人员可以依法采取入股、质押、转让、许可等方式运用品种权。
主体许可行为
-/
def check_cde4d7109e23_26 : Rule := ⟨.may, none, some "种子企业、科研院所、高等院校和种子科研人员", "依法采取入股、质押、转让、许可等方式运用品种权"⟩
theorem rule_cde4d7109e23_26 (x : Request) :
    basis check_cde4d7109e23_26 x = .allowed ↔ established check_cde4d7109e23_26 x :=
  basis_iff check_cde4d7109e23_26 x
example : tests check_cde4d7109e23_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第三十五条（节选）　发生农作物种子质量纠纷时，当事人可以向所在地的区农业主管部门申请组织专家进行农作物种子质量纠纷田间现场鉴定。
条件许可行为
-/
def check_cde4d7109e23_35 : Rule := ⟨.may, some "发生农作物种子质量纠纷时", some "当事人", "向所在地的区农业主管部门申请组织专家进行农作物种子质量纠纷田间现场鉴定"⟩
theorem rule_cde4d7109e23_35 (x : Request) :
    basis check_cde4d7109e23_35 x = .allowed ↔ established check_cde4d7109e23_35 x :=
  basis_iff check_cde4d7109e23_35 x
example : tests check_cde4d7109e23_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第三十条（节选）　没有本市常住户口或者未在本市持续合法居住半年以上的公民发动、组织本市公民举行集会、游行、示威的，公安机关有权予以拘留或者强行遣回原地。
条件权利行使
-/
def check_630fae7820ff_30 : Rule := ⟨.right, some "没有本市常住户口或者未在本市持续合法居住半年以上的公民发动、组织本市公民举行集会、游行、示威的", some "公安机关", "予以拘留或者强行遣回原地"⟩
theorem rule_630fae7820ff_30 (x : Request) :
    basis check_630fae7820ff_30 x = .entitled ↔ established check_630fae7820ff_30 x :=
  basis_iff check_630fae7820ff_30 x
example : tests check_630fae7820ff_30 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第二十条（节选）　审计机关在编制年度审计计划和开展审计监督活动前，可以向相关单位进行调查。
条件许可行为
-/
def check_6a4c89ac941f_20 : Rule := ⟨.may, some "审计机关在编制年度审计计划和开展审计监督活动前", none, "向相关单位进行调查"⟩
theorem rule_6a4c89ac941f_20 (x : Request) :
    basis check_6a4c89ac941f_20 x = .allowed ↔ established check_6a4c89ac941f_20 x :=
  basis_iff check_6a4c89ac941f_20 x
example : tests check_6a4c89ac941f_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第三十二条（节选）　逾期不改正的，审计机关可以建议其上级主管部门或者监察部门对其主要负责人进行处理。
条件许可行为
-/
def check_6a4c89ac941f_32 : Rule := ⟨.may, some "逾期不改正的", some "审计机关", "建议其上级主管部门或者监察部门对其主要负责人进行处理"⟩
theorem rule_6a4c89ac941f_32 (x : Request) :
    basis check_6a4c89ac941f_32 x = .allowed ↔ established check_6a4c89ac941f_32 x :=
  basis_iff check_6a4c89ac941f_32 x
example : tests check_6a4c89ac941f_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第二十四条（节选）　乘客对不使用里程计价器或者不出具客运出租汽车专用发票的，可以拒绝支付车费。
条件许可行为
-/
def check_1dfc1a041c05_24 : Rule := ⟨.may, some "乘客对不使用里程计价器或者不出具客运出租汽车专用发票的", none, "拒绝支付车费"⟩
theorem rule_1dfc1a041c05_24 (x : Request) :
    basis check_1dfc1a041c05_24 x = .allowed ↔ established check_1dfc1a041c05_24 x :=
  basis_iff check_1dfc1a041c05_24 x
example : tests check_1dfc1a041c05_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第二十七条（节选）　逾期不改或者整改后仍达不到许可条件的，可以吊销客运出租汽车经营资格证、客运出租汽车车辆运营证。
条件许可行为
-/
def check_1dfc1a041c05_27 : Rule := ⟨.may, some "逾期不改或者整改后仍达不到许可条件的", none, "吊销客运出租汽车经营资格证、客运出租汽车车辆运营证"⟩
theorem rule_1dfc1a041c05_27 (x : Request) :
    basis check_1dfc1a041c05_27 x = .allowed ↔ established check_1dfc1a041c05_27 x :=
  basis_iff check_1dfc1a041c05_27 x
example : tests check_1dfc1a041c05_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第十条（节选）　对从事个体经营的失业人员自筹资金不足的，金融机构可以提供小额担保贷款；
条件许可行为
-/
def check_afe5a4bb5fd6_10 : Rule := ⟨.may, some "对从事个体经营的失业人员自筹资金不足的", some "金融机构", "提供小额担保贷款"⟩
theorem rule_afe5a4bb5fd6_10 (x : Request) :
    basis check_afe5a4bb5fd6_10 x = .allowed ↔ established check_afe5a4bb5fd6_10 x :=
  basis_iff check_afe5a4bb5fd6_10 x
example : tests check_afe5a4bb5fd6_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第二十八条（节选）　公共就业服务机构可以按照规定申请公共就业服务专项扶持经费。
主体许可行为
-/
def check_afe5a4bb5fd6_28 : Rule := ⟨.may, none, some "公共就业服务机构", "按照规定申请公共就业服务专项扶持经费"⟩
theorem rule_afe5a4bb5fd6_28 (x : Request) :
    basis check_afe5a4bb5fd6_28 x = .allowed ↔ established check_afe5a4bb5fd6_28 x :=
  basis_iff check_afe5a4bb5fd6_28 x
example : tests check_afe5a4bb5fd6_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第五十二条（节选）　建筑活动当事人依法受到行政处罚的，可以将其违法行为和处理结果记入建筑市场信用信息系统。
条件许可行为
-/
def check_11269947277d_52 : Rule := ⟨.may, some "建筑活动当事人依法受到行政处罚的", none, "将其违法行为和处理结果记入建筑市场信用信息系统"⟩
theorem rule_11269947277d_52 (x : Request) :
    basis check_11269947277d_52 x = .allowed ↔ established check_11269947277d_52 x :=
  basis_iff check_11269947277d_52 x
example : tests check_11269947277d_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第五十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_11269947277d_54 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_11269947277d_54 (x : Request) :
    basis check_11269947277d_54 x = .allowed ↔ established check_11269947277d_54 x :=
  basis_iff check_11269947277d_54 x
example : tests check_11269947277d_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第五十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_a0e88c5e36be_57 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a0e88c5e36be_57 (x : Request) :
    basis check_a0e88c5e36be_57 x = .allowed ↔ established check_a0e88c5e36be_57 x :=
  basis_iff check_a0e88c5e36be_57 x
example : tests check_a0e88c5e36be_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第三十条（节选）　建设单位承担赔偿责任后，有权向造成质量缺陷的责任方追偿。
条件权利行使
-/
def check_300eb0c46c61_30 : Rule := ⟨.right, some "建设单位承担赔偿责任后", none, "向造成质量缺陷的责任方追偿"⟩
theorem rule_300eb0c46c61_30 (x : Request) :
    basis check_300eb0c46c61_30 x = .entitled ↔ established check_300eb0c46c61_30 x :=
  basis_iff check_300eb0c46c61_30 x
example : tests check_300eb0c46c61_30 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第四十六条（节选）　建设、勘察、设计、施工、工程监理单位及其注册执业人员依法受到行政处罚的，可以将其违法行为和处理结果记入建筑市场信用信息系统。
条件许可行为
-/
def check_300eb0c46c61_46 : Rule := ⟨.may, some "建设、勘察、设计、施工、工程监理单位及其注册执业人员依法受到行政处罚的", none, "将其违法行为和处理结果记入建筑市场信用信息系统"⟩
theorem rule_300eb0c46c61_46 (x : Request) :
    basis check_300eb0c46c61_46 x = .allowed ↔ established check_300eb0c46c61_46 x :=
  basis_iff check_300eb0c46c61_46 x
example : tests check_300eb0c46c61_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第四十九条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_300eb0c46c61_49 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_300eb0c46c61_49 (x : Request) :
    basis check_300eb0c46c61_49 x = .allowed ↔ established check_300eb0c46c61_49 x :=
  basis_iff check_300eb0c46c61_49 x
example : tests check_300eb0c46c61_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第三十六条（节选）　高等学校、中等职业学校可以将学生参与志愿服务活动纳入实践学分管理。
主体许可行为
-/
def check_b53dc4842997_36 : Rule := ⟨.may, none, some "高等学校、中等职业学校", "将学生参与志愿服务活动纳入实践学分管理"⟩
theorem rule_b53dc4842997_36 (x : Request) :
    basis check_b53dc4842997_36 x = .allowed ↔ established check_b53dc4842997_36 x :=
  basis_iff check_b53dc4842997_36 x
example : tests check_b53dc4842997_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第四十一条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_fd2c5a07b0f7_41 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_fd2c5a07b0f7_41 (x : Request) :
    basis check_fd2c5a07b0f7_41 x = .allowed ↔ established check_fd2c5a07b0f7_41 x :=
  basis_iff check_fd2c5a07b0f7_41 x
example : tests check_fd2c5a07b0f7_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第三十五条（节选）　当事人对房屋安全使用行政主管部门作出的行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起诉讼；
条件许可行为
-/
def check_e762b438bbcc_35 : Rule := ⟨.may, some "当事人对房屋安全使用行政主管部门作出的行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_e762b438bbcc_35 (x : Request) :
    basis check_e762b438bbcc_35 x = .allowed ↔ established check_e762b438bbcc_35 x :=
  basis_iff check_e762b438bbcc_35 x
example : tests check_e762b438bbcc_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第二十九条（节选）　评标委员会对投标文件内容含义不明确的，有权要求投标人作必要的澄清或者说明。
条件权利行使
-/
def check_ace1addfd1ec_29 : Rule := ⟨.right, some "评标委员会对投标文件内容含义不明确的", none, "要求投标人作必要的澄清或者说明"⟩
theorem rule_ace1addfd1ec_29 (x : Request) :
    basis check_ace1addfd1ec_29 x = .entitled ↔ established check_ace1addfd1ec_29 x :=
  basis_iff check_ace1addfd1ec_29 x
example : tests check_ace1addfd1ec_29 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第二十四条（节选）　市和区、县文物行政管理部门可以对博物馆、图书馆和其他文物收藏单位收藏的文物进行核查。
主体许可行为
-/
def check_1168d93fa383_24 : Rule := ⟨.may, none, some "市和区、县文物行政管理部门", "对博物馆、图书馆和其他文物收藏单位收藏的文物进行核查"⟩
theorem rule_1168d93fa383_24 (x : Request) :
    basis check_1168d93fa383_24 x = .allowed ↔ established check_1168d93fa383_24 x :=
  basis_iff check_1168d93fa383_24 x
example : tests check_1168d93fa383_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第六十一条（节选）　遭受网络欺凌的未成年人及其父母或者其他监护人有权通知网络服务提供者采取删除、屏蔽、断开链接等措施。
主体权利行使
-/
def check_e3984df81cb9_61 : Rule := ⟨.right, none, some "遭受网络欺凌的未成年人及其父母或者其他监护人", "通知网络服务提供者采取删除、屏蔽、断开链接等措施"⟩
theorem rule_e3984df81cb9_61 (x : Request) :
    basis check_e3984df81cb9_61 x = .entitled ↔ established check_e3984df81cb9_61 x :=
  basis_iff check_e3984df81cb9_61 x
example : tests check_e3984df81cb9_61 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第二十二条（节选）　生态环境主管部门可以在机动车集中停放地等对在用机动车的大气污染物排放状况进行监督抽测。
主体许可行为
-/
def check_2f951d25b636_22 : Rule := ⟨.may, none, some "生态环境主管部门", "在机动车集中停放地等对在用机动车的大气污染物排放状况进行监督抽测"⟩
theorem rule_2f951d25b636_22 (x : Request) :
    basis check_2f951d25b636_22 x = .allowed ↔ established check_2f951d25b636_22 x :=
  basis_iff check_2f951d25b636_22 x
example : tests check_2f951d25b636_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第二十四条（节选）　采取不提名候选人直接选举村民委员会的，村民选举委员会可以组织选民竞选。
条件许可行为
-/
def check_86e101a0c174_24 : Rule := ⟨.may, some "采取不提名候选人直接选举村民委员会的", some "村民选举委员会", "组织选民竞选"⟩
theorem rule_86e101a0c174_24 (x : Request) :
    basis check_86e101a0c174_24 x = .allowed ↔ established check_86e101a0c174_24 x :=
  basis_iff check_86e101a0c174_24 x
example : tests check_86e101a0c174_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第三十条（节选）　死者的家属或者单位认为其合法权益受到侵害时，可以向有关行政管理部门投诉。
条件许可行为
-/
def check_64835e543afa_30 : Rule := ⟨.may, some "死者的家属或者单位认为其合法权益受到侵害时", none, "向有关行政管理部门投诉"⟩
theorem rule_64835e543afa_30 (x : Request) :
    basis check_64835e543afa_30 x = .allowed ↔ established check_64835e543afa_30 x :=
  basis_iff check_64835e543afa_30 x
example : tests check_64835e543afa_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第四十三条（节选）　被处罚人逾期不申请复议也不提起诉讼又不履行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行。
条件许可行为
-/
def check_64835e543afa_43 : Rule := ⟨.may, some "被处罚人逾期不申请复议也不提起诉讼又不履行处罚决定的", some "作出处罚决定的机关", "申请人民法院强制执行"⟩
theorem rule_64835e543afa_43 (x : Request) :
    basis check_64835e543afa_43 x = .allowed ↔ established check_64835e543afa_43 x :=
  basis_iff check_64835e543afa_43 x
example : tests check_64835e543afa_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第十三条（节选）　举办者退出办学时，可以依法转让其投入办学的资产。
条件许可行为
-/
def check_34d0618c519f_13 : Rule := ⟨.may, some "举办者退出办学时", none, "依法转让其投入办学的资产"⟩
theorem rule_34d0618c519f_13 (x : Request) :
    basis check_34d0618c519f_13 x = .allowed ↔ established check_34d0618c519f_13 x :=
  basis_iff check_34d0618c519f_13 x
example : tests check_34d0618c519f_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第四十六条（节选）　市和区、县人民政府可以将公办学校终止后的设施、设备等国有资产依法出租、转让给民办学校使用。
主体许可行为
-/
def check_34d0618c519f_46 : Rule := ⟨.may, none, some "市和区、县人民政府", "将公办学校终止后的设施、设备等国有资产依法出租、转让给民办学校使用"⟩
theorem rule_34d0618c519f_46 (x : Request) :
    basis check_34d0618c519f_46 x = .allowed ↔ established check_34d0618c519f_46 x :=
  basis_iff check_34d0618c519f_46 x
example : tests check_34d0618c519f_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第四十八条（节选）　民办学校可以以教育设施以外的财产为自身发展抵押贷款。
主体许可行为
-/
def check_34d0618c519f_48 : Rule := ⟨.may, none, some "民办学校", "以教育设施以外的财产为自身发展抵押贷款"⟩
theorem rule_34d0618c519f_48 (x : Request) :
    basis check_34d0618c519f_48 x = .allowed ↔ established check_34d0618c519f_48 x :=
  basis_iff check_34d0618c519f_48 x
example : tests check_34d0618c519f_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第七十五条（节选）　民营经济组织及其经营者纠正失信行为、消除不良影响、符合信用修复条件的，可以提出信用修复申请。
条件许可行为
-/
def check_faf73ea8e947_75 : Rule := ⟨.may, some "民营经济组织及其经营者纠正失信行为、消除不良影响、符合信用修复条件的", none, "提出信用修复申请"⟩
theorem rule_faf73ea8e947_75 (x : Request) :
    basis check_faf73ea8e947_75 x = .allowed ↔ established check_faf73ea8e947_75 x :=
  basis_iff check_faf73ea8e947_75 x
example : tests check_faf73ea8e947_75 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第三十三条（节选）　公民、法人和其他组织发现市和区人民政府、生态环境主管部门和其他有关部门不依法履行水环境保护相关监督管理职责的，有权向其上级机关或者监察机关举报。
条件权利行使
-/
def check_6796228f520e_33 : Rule := ⟨.right, some "公民、法人和其他组织发现市和区人民政府、生态环境主管部门和其他有关部门不依法履行水环境保护相关监督管理职责的", none, "向其上级机关或者监察机关举报"⟩
theorem rule_6796228f520e_33 (x : Request) :
    basis check_6796228f520e_33 x = .entitled ↔ established check_6796228f520e_33 x :=
  basis_iff check_6796228f520e_33 x
example : tests check_6796228f520e_33 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第八条（节选）　单位和个人可以向海洋行政主管部门申请使用海域。
主体许可行为
-/
def check_8d1b01266d62_8 : Rule := ⟨.may, none, some "单位和个人", "向海洋行政主管部门申请使用海域"⟩
theorem rule_8d1b01266d62_8 (x : Request) :
    basis check_8d1b01266d62_8 x = .allowed ↔ established check_8d1b01266d62_8 x :=
  basis_iff check_8d1b01266d62_8 x
example : tests check_8d1b01266d62_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第三十九条（节选）　消费者协会可以定期表彰维护消费者合法权益的先进单位和个人。
主体许可行为
-/
def check_25aa9dd86caf_39 : Rule := ⟨.may, none, some "消费者协会", "定期表彰维护消费者合法权益的先进单位和个人"⟩
theorem rule_25aa9dd86caf_39 (x : Request) :
    basis check_25aa9dd86caf_39 x = .allowed ↔ established check_25aa9dd86caf_39 x :=
  basis_iff check_25aa9dd86caf_39 x
example : tests check_25aa9dd86caf_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第十七条（节选）　无能力自行进行病媒生物防治的，可以委托病媒生物防治专业经营服务机构进行防治。
条件许可行为
-/
def check_cdf1fbc5e57d_17 : Rule := ⟨.may, some "无能力自行进行病媒生物防治的", none, "委托病媒生物防治专业经营服务机构进行防治"⟩
theorem rule_cdf1fbc5e57d_17 (x : Request) :
    basis check_cdf1fbc5e57d_17 x = .allowed ↔ established check_cdf1fbc5e57d_17 x :=
  basis_iff check_cdf1fbc5e57d_17 x
example : tests check_cdf1fbc5e57d_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第二十三条（节选）　物业管理行政主管部门、街道办事处、乡镇人民政府、公安派出所、居民委员会和使用人的代表可以列席业主大会会议。
主体许可行为
-/
def check_d020bc3e5b24_23 : Rule := ⟨.may, none, some "物业管理行政主管部门、街道办事处、乡镇人民政府、公安派出所、居民委员会和使用人的代表", "列席业主大会会议"⟩
theorem rule_d020bc3e5b24_23 (x : Request) :
    basis check_d020bc3e5b24_23 x = .allowed ↔ established check_d020bc3e5b24_23 x :=
  basis_iff check_d020bc3e5b24_23 x
example : tests check_d020bc3e5b24_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第六十六条（节选）　业主、业主大会、物业服务企业、开发建设单位之间因物业管理发生争议的，可以自行协商解决；
条件许可行为
-/
def check_d020bc3e5b24_66 : Rule := ⟨.may, some "业主、业主大会、物业服务企业、开发建设单位之间因物业管理发生争议的", none, "自行协商解决"⟩
theorem rule_d020bc3e5b24_66 (x : Request) :
    basis check_d020bc3e5b24_66 x = .allowed ↔ established check_d020bc3e5b24_66 x :=
  basis_iff check_d020bc3e5b24_66 x
example : tests check_d020bc3e5b24_66 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第七十一条（节选）　当事人对物业管理行政主管部门的处罚决定不服的，可以依法申请行政复议或者向人民法院起诉；
条件许可行为
-/
def check_d020bc3e5b24_71 : Rule := ⟨.may, some "当事人对物业管理行政主管部门的处罚决定不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_d020bc3e5b24_71 (x : Request) :
    basis check_d020bc3e5b24_71 x = .allowed ↔ established check_d020bc3e5b24_71 x :=
  basis_iff check_d020bc3e5b24_71 x
example : tests check_d020bc3e5b24_71 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第二十五条（节选）　本市无偿献血者临床需要用血时，可以享受相当原献血量一至五倍的免费用血。
条件许可行为
-/
def check_56e5d664e1ad_25 : Rule := ⟨.may, some "本市无偿献血者临床需要用血时", none, "享受相当原献血量一至五倍的免费用血"⟩
theorem rule_56e5d664e1ad_25 (x : Request) :
    basis check_56e5d664e1ad_25 x = .allowed ↔ established check_56e5d664e1ad_25 x :=
  basis_iff check_56e5d664e1ad_25 x
example : tests check_56e5d664e1ad_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第三十六条（节选）　当事人对卫生行政部门作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_56e5d664e1ad_36 : Rule := ⟨.may, some "当事人对卫生行政部门作出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_56e5d664e1ad_36 (x : Request) :
    basis check_56e5d664e1ad_36 x = .allowed ↔ established check_56e5d664e1ad_36 x :=
  basis_iff check_56e5d664e1ad_36 x
example : tests check_56e5d664e1ad_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第三十条（节选）　受益地区和生态保护地区人民政府可以通过协商或者按照市场规则等方式进行生态保护补偿。
主体许可行为
-/
def check_bff3b40f8659_30 : Rule := ⟨.may, none, some "受益地区和生态保护地区人民政府", "通过协商或者按照市场规则等方式进行生态保护补偿"⟩
theorem rule_bff3b40f8659_30 (x : Request) :
    basis check_bff3b40f8659_30 x = .allowed ↔ established check_bff3b40f8659_30 x :=
  basis_iff check_bff3b40f8659_30 x
example : tests check_bff3b40f8659_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第六十五条（节选）　公民、法人和其他组织发现本市各级人民政府、生态环境主管部门和其他负有生态环境保护监督管理职责的部门不依法履行职责的，有权向其上级机关或者监察机关举报。
条件权利行使
-/
def check_bff3b40f8659_65 : Rule := ⟨.right, some "公民、法人和其他组织发现本市各级人民政府、生态环境主管部门和其他负有生态环境保护监督管理职责的部门不依法履行职责的", none, "向其上级机关或者监察机关举报"⟩
theorem rule_bff3b40f8659_65 (x : Request) :
    basis check_bff3b40f8659_65 x = .entitled ↔ established check_bff3b40f8659_65 x :=
  basis_iff check_bff3b40f8659_65 x
example : tests check_bff3b40f8659_65 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第十二条（节选）　自然人、法人或者非法人组织可以向社会治安综合治理中心提出矛盾纠纷化解事项。
主体许可行为
-/
def check_2aa8d306f41a_12 : Rule := ⟨.may, none, some "自然人、法人或者非法人组织", "向社会治安综合治理中心提出矛盾纠纷化解事项"⟩
theorem rule_2aa8d306f41a_12 (x : Request) :
    basis check_2aa8d306f41a_12 x = .allowed ↔ established check_2aa8d306f41a_12 x :=
  basis_iff check_2aa8d306f41a_12 x
example : tests check_2aa8d306f41a_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第二十九条（节选）　当事人可以依法自主选择和解、调解、行政裁决、行政复议、仲裁、诉讼以及法律、法规规定的其他矛盾纠纷化解途径。
主体许可行为
-/
def check_2aa8d306f41a_29 : Rule := ⟨.may, none, some "当事人", "依法自主选择和解、调解、行政裁决、行政复议、仲裁、诉讼以及法律、法规规定的其他矛盾纠纷化解途径"⟩
theorem rule_2aa8d306f41a_29 (x : Request) :
    basis check_2aa8d306f41a_29 x = .allowed ↔ established check_2aa8d306f41a_29 x :=
  basis_iff check_2aa8d306f41a_29 x
example : tests check_2aa8d306f41a_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第三十六条（节选）　人民检察院在履行法律监督中发现行政机关违法行使职权或者不行使职权的，可以依照法律规定采取制发检察建议等方式督促有关行政机关纠正。
条件许可行为
-/
def check_2aa8d306f41a_36 : Rule := ⟨.may, some "人民检察院在履行法律监督中发现行政机关违法行使职权或者不行使职权的", none, "依照法律规定采取制发检察建议等方式督促有关行政机关纠正"⟩
theorem rule_2aa8d306f41a_36 (x : Request) :
    basis check_2aa8d306f41a_36 x = .allowed ↔ established check_2aa8d306f41a_36 x :=
  basis_iff check_2aa8d306f41a_36 x
example : tests check_2aa8d306f41a_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第十五条（节选）　不能足额清缴的，可以通过在碳排放权交易市场购买配额等方式完成清缴。
条件许可行为
-/
def check_c4127df071bb_15 : Rule := ⟨.may, some "不能足额清缴的", none, "通过在碳排放权交易市场购买配额等方式完成清缴"⟩
theorem rule_c4127df071bb_15 (x : Request) :
    basis check_c4127df071bb_15 x = .allowed ↔ established check_c4127df071bb_15 x :=
  basis_iff check_c4127df071bb_15 x
example : tests check_c4127df071bb_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第二十八条（节选）　信用主体被列入严重失信主体名单的，可以陈述和申辩。
条件许可行为
-/
def check_3f085cebdfae_28 : Rule := ⟨.may, some "信用主体被列入严重失信主体名单的", none, "陈述和申辩"⟩
theorem rule_3f085cebdfae_28 (x : Request) :
    basis check_3f085cebdfae_28 x = .allowed ↔ established check_3f085cebdfae_28 x :=
  basis_iff check_3f085cebdfae_28 x
example : tests check_3f085cebdfae_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第四十五条（节选）　信用主体有正当理由不能及时开展信用修复的，本市有关国家机关可以采取给予信用修复宽限期等措施。
条件许可行为
-/
def check_3f085cebdfae_45 : Rule := ⟨.may, some "信用主体有正当理由不能及时开展信用修复的", some "本市有关国家机关", "采取给予信用修复宽限期等措施"⟩
theorem rule_3f085cebdfae_45 (x : Request) :
    basis check_3f085cebdfae_45 x = .allowed ↔ established check_3f085cebdfae_45 x :=
  basis_iff check_3f085cebdfae_45 x
example : tests check_3f085cebdfae_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第四十条（节选）　粮食供求关系和价格显著变化或者有可能显著变化时，市和区人民政府及其有关部门可以按照权限依法采取措施调控粮食市场。
条件许可行为
-/
def check_23a30bbbffe6_40 : Rule := ⟨.may, some "粮食供求关系和价格显著变化或者有可能显著变化时", some "市和区人民政府及其有关部门", "按照权限依法采取措施调控粮食市场"⟩
theorem rule_23a30bbbffe6_40 (x : Request) :
    basis check_23a30bbbffe6_40 x = .allowed ↔ established check_23a30bbbffe6_40 x :=
  basis_iff check_23a30bbbffe6_40 x
example : tests check_23a30bbbffe6_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第三十四条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者向人民法院起诉。
条件许可行为
-/
def check_4f213ae6c14b_34 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者向人民法院起诉"⟩
theorem rule_4f213ae6c14b_34 (x : Request) :
    basis check_4f213ae6c14b_34 x = .allowed ↔ established check_4f213ae6c14b_34 x :=
  basis_iff check_4f213ae6c14b_34 x
example : tests check_4f213ae6c14b_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第三十五条（节选）　企业事业单位、社会组织可以委托或者联合职业学校、职业培训机构实施职业培训。
主体许可行为
-/
def check_8b2b9d4ca953_35 : Rule := ⟨.may, none, some "企业事业单位、社会组织", "委托或者联合职业学校、职业培训机构实施职业培训"⟩
theorem rule_8b2b9d4ca953_35 (x : Request) :
    basis check_8b2b9d4ca953_35 x = .allowed ↔ established check_8b2b9d4ca953_35 x :=
  basis_iff check_8b2b9d4ca953_35 x
example : tests check_8b2b9d4ca953_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第三十条（节选）　消费者有异议时，有权要求经营者重新操作并显示量值。
条件权利行使
-/
def check_7a93d9ae69e7_30 : Rule := ⟨.right, some "消费者有异议时", none, "要求经营者重新操作并显示量值"⟩
theorem rule_7a93d9ae69e7_30 (x : Request) :
    basis check_7a93d9ae69e7_30 x = .entitled ↔ established check_7a93d9ae69e7_30 x :=
  basis_iff check_7a93d9ae69e7_30 x
example : tests check_7a93d9ae69e7_30 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
