import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第三十六条（节选）　人力资源和社会保障行政部门、总工会、企业代表组织可以从熟悉劳动工资、经济、法律、财务等工作的人员中聘任工资协商指导员，为企业和职工提供法律法规政策咨询、指导、服务。
许可条件与完整事项
-/
def check_6678eb062d16_36 : Rule := ⟨.may, none, some "人力资源和社会保障行政部门、总工会、企业代表组织", .none, "从熟悉劳动工资、经济、法律、财务等工作的人员中聘任工资协商指导员，为企业和职工提供法律法规政策咨询、指导、服务"⟩
theorem rule_6678eb062d16_36 (e : Evidence) :
    review check_6678eb062d16_36 e = .allowed ↔ established check_6678eb062d16_36 e :=
  established_iff check_6678eb062d16_36 e
example : tests check_6678eb062d16_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第十条（节选）　创办中小企业符合规定条件的，可以向人力资源社会保障部门申请一次性创业补贴、创业租金补贴、创业带动就业补贴、创业社保补贴等，以及申请创业担保贷款。
许可条件与完整事项
-/
def check_f3e718aa6b43_10 : Rule := ⟨.may, some "创办中小企业符合规定条件的", none, .none, "向人力资源社会保障部门申请一次性创业补贴、创业租金补贴、创业带动就业补贴、创业社保补贴等，以及申请创业担保贷款"⟩
theorem rule_f3e718aa6b43_10 (e : Evidence) :
    review check_f3e718aa6b43_10 e = .allowed ↔ established check_f3e718aa6b43_10 e :=
  established_iff check_f3e718aa6b43_10 e
example : tests check_f3e718aa6b43_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第三十二条（节选）　市、县级市、区人民政府可以设立中小企业发展基金，引导和带动社会资金支持高成长、初创期、科技型中小企业。
许可条件与完整事项
-/
def check_f3e718aa6b43_32 : Rule := ⟨.may, none, some "市、县级市、区人民政府", .none, "设立中小企业发展基金，引导和带动社会资金支持高成长、初创期、科技型中小企业"⟩
theorem rule_f3e718aa6b43_32 (e : Evidence) :
    review check_f3e718aa6b43_32 e = .allowed ↔ established check_f3e718aa6b43_32 e :=
  established_iff check_f3e718aa6b43_32 e
example : tests check_f3e718aa6b43_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第十三条（节选）　立法规划、立法计划在执行过程中，可以根据经济社会发展、全面深化改革要求、国家和省立法情况，以及代表议案、建议等进行调整。
许可条件与依据
-/
def check_277a9dd402aa_13 : Rule := ⟨.may, some "立法规划、立法计划在执行过程中", none, .basis "根据经济社会发展、全面深化改革要求、国家和省立法情况", "以及代表议案、建议等进行调整"⟩
theorem rule_277a9dd402aa_13 (e : Evidence) :
    review check_277a9dd402aa_13 e = .allowed ↔ established check_277a9dd402aa_13 e :=
  established_iff check_277a9dd402aa_13 e
example : tests check_277a9dd402aa_13 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第二十四条（节选）　市、县级市、区见义勇为基金会依照章程规定，可以给予见义勇为人员一定数额奖金。
许可条件与完整事项
-/
def check_58f8394d5e5b_24 : Rule := ⟨.may, some "市、县级市、区见义勇为基金会依照章程规定", none, .none, "给予见义勇为人员一定数额奖金"⟩
theorem rule_58f8394d5e5b_24 (e : Evidence) :
    review check_58f8394d5e5b_24 e = .allowed ↔ established check_58f8394d5e5b_24 e :=
  established_iff check_58f8394d5e5b_24 e
example : tests check_58f8394d5e5b_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第三十五条（节选）　应急管理部门可以聘用技术检查员提供专业技术支持，聘任社会监督员对应急管理综合行政执法工作进行监督。
许可条件与完整事项
-/
def check_3f1138a69e6d_35 : Rule := ⟨.may, none, some "应急管理部门", .none, "聘用技术检查员提供专业技术支持，聘任社会监督员对应急管理综合行政执法工作进行监督"⟩
theorem rule_3f1138a69e6d_35 (e : Evidence) :
    review check_3f1138a69e6d_35 e = .allowed ↔ established check_3f1138a69e6d_35 e :=
  established_iff check_3f1138a69e6d_35 e
example : tests check_3f1138a69e6d_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第七条（节选）　镇、街道以上工会的工会劳动法律监督组织可以委派工会劳动法律监督员进入本辖区内的用人单位，履行监督、调查职责。
许可条件与完整事项
-/
def check_1537a836cdbf_7 : Rule := ⟨.may, none, some "镇、街道以上工会的工会劳动法律监督组织", .none, "委派工会劳动法律监督员进入本辖区内的用人单位，履行监督、调查职责"⟩
theorem rule_1537a836cdbf_7 (e : Evidence) :
    review check_1537a836cdbf_7 e = .allowed ↔ established check_1537a836cdbf_7 e :=
  established_iff check_1537a836cdbf_7 e
example : tests check_1537a836cdbf_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第十六条（节选）　劳动者与用人单位发生劳动争议的，工会可以协助劳动争议调解组织进行调解。
许可条件与完整事项
-/
def check_1537a836cdbf_16 : Rule := ⟨.may, some "劳动者与用人单位发生劳动争议的", some "工会", .none, "协助劳动争议调解组织进行调解"⟩
theorem rule_1537a836cdbf_16 (e : Evidence) :
    review check_1537a836cdbf_16 e = .allowed ↔ established check_1537a836cdbf_16 e :=
  established_iff check_1537a836cdbf_16 e
example : tests check_1537a836cdbf_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第四十七条（节选）　精神文明建设工作机构可以建立不文明行为社会影响评价机制，组织公众和专家对不文明行为的社会影响进行评议。
许可条件与完整事项
-/
def check_f8e4ccbfedfb_47 : Rule := ⟨.may, none, some "精神文明建设工作机构", .none, "建立不文明行为社会影响评价机制，组织公众和专家对不文明行为的社会影响进行评议"⟩
theorem rule_f8e4ccbfedfb_47 (e : Evidence) :
    review check_f8e4ccbfedfb_47 e = .allowed ↔ established check_f8e4ccbfedfb_47 e :=
  established_iff check_f8e4ccbfedfb_47 e
example : tests check_f8e4ccbfedfb_47 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第九条（节选）　市、县级市、区人民政府可以根据旅游发展规划，组织编制重点旅游资源开发利用的专项规划（以下简称专项规划），对特定区域内的旅游项目、基础设施和服务功能配套提出专门要求。
许可条件与依据
-/
def check_f83dc4fde213_9 : Rule := ⟨.may, none, some "市、县级市、区人民政府", .basis "根据旅游发展规划", "组织编制重点旅游资源开发利用的专项规划（以下简称专项规划），对特定区域内的旅游项目、基础设施和服务功能配套提出专门要求"⟩
theorem rule_f83dc4fde213_9 (e : Evidence) :
    review check_f83dc4fde213_9 e = .allowed ↔ established check_f83dc4fde213_9 e :=
  established_iff check_f83dc4fde213_9 e
example : tests check_f83dc4fde213_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第十六条（节选）　旅游经营者依法取得旅游客运班线经营许可后，可以开设旅游客运专线，为旅游者提供交通服务。
许可条件与完整事项
-/
def check_59f5b49100cd_16 : Rule := ⟨.may, some "旅游经营者依法取得旅游客运班线经营许可后", none, .none, "开设旅游客运专线，为旅游者提供交通服务"⟩
theorem rule_59f5b49100cd_16 (e : Evidence) :
    review check_59f5b49100cd_16 e = .allowed ↔ established check_59f5b49100cd_16 e :=
  established_iff check_59f5b49100cd_16 e
example : tests check_59f5b49100cd_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第二十六条（节选）　符合规定的残疾学生可以申请体育科目免考；
许可条件与完整事项
-/
def check_cd04728146cd_26 : Rule := ⟨.may, none, some "符合规定的残疾学生", .none, "申请体育科目免考"⟩
theorem rule_cd04728146cd_26 (e : Evidence) :
    review check_cd04728146cd_26 e = .allowed ↔ established check_cd04728146cd_26 e :=
  established_iff check_cd04728146cd_26 e
example : tests check_cd04728146cd_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第三十六条（节选）　住房城乡建设等部门可以建立海绵城市审查专家库，为海绵城市建设咨询论证、成效评估等提供技术服务。
许可条件与完整事项
-/
def check_7af869af640b_36 : Rule := ⟨.may, none, some "住房城乡建设等部门", .none, "建立海绵城市审查专家库，为海绵城市建设咨询论证、成效评估等提供技术服务"⟩
theorem rule_7af869af640b_36 (e : Evidence) :
    review check_7af869af640b_36 e = .allowed ↔ established check_7af869af640b_36 e :=
  established_iff check_7af869af640b_36 e
example : tests check_7af869af640b_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第十三条（节选）　市、县级市人民政府可以根据燃气发展和燃气管网建设情况，推广使用管道燃气。
许可条件与依据
-/
def check_4034f05c8b82_13 : Rule := ⟨.may, none, some "市、县级市人民政府", .basis "根据燃气发展和燃气管网建设情况", "推广使用管道燃气"⟩
theorem rule_4034f05c8b82_13 (e : Evidence) :
    review check_4034f05c8b82_13 e = .allowed ↔ established check_4034f05c8b82_13 e :=
  established_iff check_4034f05c8b82_13 e
example : tests check_4034f05c8b82_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第八条（节选）　各级人民政府和有关部门可以通过投资补助、特许经营、购买服务等方式，鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处理以及回收利用等。
许可条件与方式
-/
def check_9e42d22ba14c_8 : Rule := ⟨.may, none, some "各级人民政府和有关部门", .method "通过投资补助、特许经营、购买服务等方式", "鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处理以及回收利用等"⟩
theorem rule_9e42d22ba14c_8 (e : Evidence) :
    review check_9e42d22ba14c_8 e = .allowed ↔ established check_9e42d22ba14c_8 e :=
  established_iff check_9e42d22ba14c_8 e
example : tests check_9e42d22ba14c_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第四十四条（节选）　市、县级市、区人民政府可以采取政府投入、企业支持、社会捐助等方式优化整合职业教育产教融合专项资金，重点支持区域产教联合体和行业产教融合共同体建设、职业学校学生实习实训、教师培养培训等活动。
许可条件与完整事项
-/
def check_1b9d89d6a25f_44 : Rule := ⟨.may, none, some "市、县级市、区人民政府", .none, "采取政府投入、企业支持、社会捐助等方式优化整合职业教育产教融合专项资金，重点支持区域产教联合体和行业产教融合共同体建设、职业学校学生实习实训、教师培养培训等活动"⟩
theorem rule_1b9d89d6a25f_44 (e : Evidence) :
    review check_1b9d89d6a25f_44 e = .allowed ↔ established check_1b9d89d6a25f_44 e :=
  established_iff check_1b9d89d6a25f_44 e
example : tests check_1b9d89d6a25f_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第二十条（节选）　检察机关与有关部门和单位可以建立预防职务犯罪联络制度，开展多种形式的预防职务犯罪活动，发挥在预防职务犯罪工作中的作用。
许可条件与完整事项
-/
def check_5aa3f0165e47_20 : Rule := ⟨.may, none, some "检察机关与有关部门和单位", .none, "建立预防职务犯罪联络制度，开展多种形式的预防职务犯罪活动，发挥在预防职务犯罪工作中的作用"⟩
theorem rule_5aa3f0165e47_20 (e : Evidence) :
    review check_5aa3f0165e47_20 e = .allowed ↔ established check_5aa3f0165e47_20 e :=
  established_iff check_5aa3f0165e47_20 e
example : tests check_5aa3f0165e47_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
