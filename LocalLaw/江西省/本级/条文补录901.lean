import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第三十五条（节选）　对所涉及的专利问题难以作出结论的，有关部门可以书面征求省人民政府管理专利工作的部门的意见；
条件许可行为
-/
def check_a0df11f840b3_35 : Rule := ⟨.may, some "对所涉及的专利问题难以作出结论的", some "有关部门", "书面征求省人民政府管理专利工作的部门的意见"⟩
theorem rule_a0df11f840b3_35 (x : Request) :
    basis check_a0df11f840b3_35 x = .allowed ↔ established check_a0df11f840b3_35 x :=
  basis_iff check_a0df11f840b3_35 x
example : tests check_a0df11f840b3_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第十二条（节选）　设区的市和县级人民政府可以根据当地实际情况设立中小企业发展基金。
主体许可行为
-/
def check_b953d58365b5_12 : Rule := ⟨.may, none, some "设区的市和县级人民政府", "根据当地实际情况设立中小企业发展基金"⟩
theorem rule_b953d58365b5_12 (x : Request) :
    basis check_b953d58365b5_12 x = .allowed ↔ established check_b953d58365b5_12 x :=
  basis_iff check_b953d58365b5_12 x
example : tests check_b953d58365b5_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第九条（节选）　任何社会组织或者个人有权对违反义务教育法律、法规的行为向有关国家机关提出检举或者控告。
主体权利行使
-/
def check_2df52d3c7884_9 : Rule := ⟨.right, none, some "任何社会组织或者个人", "对违反义务教育法律、法规的行为向有关国家机关提出检举或者控告"⟩
theorem rule_2df52d3c7884_9 (x : Request) :
    basis check_2df52d3c7884_9 x = .entitled ↔ established check_2df52d3c7884_9 x :=
  basis_iff check_2df52d3c7884_9 x
example : tests check_2df52d3c7884_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第十二条（节选）　不同选区选出的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_7056a9596333_12 : Rule := ⟨.may, none, some "不同选区选出的代表", "酝酿、联合提出候选人"⟩
theorem rule_7056a9596333_12 (x : Request) :
    basis check_7056a9596333_12 x = .allowed ↔ established check_7056a9596333_12 x :=
  basis_iff check_7056a9596333_12 x
example : tests check_7056a9596333_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第二十三条（节选）　施工单位可以将劳务作业发包给具有劳务分包资格条件的劳务分包人。
主体许可行为
-/
def check_27bf1934bd0d_23 : Rule := ⟨.may, none, some "施工单位", "将劳务作业发包给具有劳务分包资格条件的劳务分包人"⟩
theorem rule_27bf1934bd0d_23 (x : Request) :
    basis check_27bf1934bd0d_23 x = .allowed ↔ established check_27bf1934bd0d_23 x :=
  basis_iff check_27bf1934bd0d_23 x
example : tests check_27bf1934bd0d_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第十五条（节选）　县级以上人民政府市场监督管理部门可以在产品质量检验机构聘任产品质量监督员。
主体许可行为
-/
def check_4fa737f7272e_15 : Rule := ⟨.may, none, some "县级以上人民政府市场监督管理部门", "在产品质量检验机构聘任产品质量监督员"⟩
theorem rule_4fa737f7272e_15 (x : Request) :
    basis check_4fa737f7272e_15 x = .allowed ↔ established check_4fa737f7272e_15 x :=
  basis_iff check_4fa737f7272e_15 x
example : tests check_4fa737f7272e_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第十八条（节选）　被检验方对产品质量检验机构的检验报告有异议的，可以在接到检验报告之日起十五日内向承担检验工作的产品质量检验机构提出。
条件许可行为
-/
def check_4fa737f7272e_18 : Rule := ⟨.may, some "被检验方对产品质量检验机构的检验报告有异议的", none, "在接到检验报告之日起十五日内向承担检验工作的产品质量检验机构提出"⟩
theorem rule_4fa737f7272e_18 (x : Request) :
    basis check_4fa737f7272e_18 x = .allowed ↔ established check_4fa737f7272e_18 x :=
  basis_iff check_4fa737f7272e_18 x
example : tests check_4fa737f7272e_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第二十七条（节选）　用户、消费者有权就产品质量问题向产品的生产者、销售者要求修理、更换、退货和赔偿相应的损失；
主体权利行使
-/
def check_4fa737f7272e_27 : Rule := ⟨.right, none, some "用户、消费者", "就产品质量问题向产品的生产者、销售者要求修理、更换、退货和赔偿相应的损失"⟩
theorem rule_4fa737f7272e_27 (x : Request) :
    basis check_4fa737f7272e_27 x = .entitled ↔ established check_4fa737f7272e_27 x :=
  basis_iff check_4fa737f7272e_27 x
example : tests check_4fa737f7272e_27 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第二十八条（节选）　当事人不愿协商、调解或者协商、调解不成的，可以根据当事人各方的协议向仲裁机构申请仲裁。
条件许可行为
-/
def check_4fa737f7272e_28 : Rule := ⟨.may, some "当事人不愿协商、调解或者协商、调解不成的", none, "根据当事人各方的协议向仲裁机构申请仲裁"⟩
theorem rule_4fa737f7272e_28 (x : Request) :
    basis check_4fa737f7272e_28 x = .allowed ↔ established check_4fa737f7272e_28 x :=
  basis_iff check_4fa737f7272e_28 x
example : tests check_4fa737f7272e_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第十六条（节选）　调查委员会可以聘请有关专家参加调查工作。
主体许可行为
-/
def check_ee171fc82013_16 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加调查工作"⟩
theorem rule_ee171fc82013_16 (x : Request) :
    basis check_ee171fc82013_16 x = .allowed ↔ established check_ee171fc82013_16 x :=
  basis_iff check_ee171fc82013_16 x
example : tests check_ee171fc82013_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第二十五条（节选）　常务委员会审议工作报告后，可以就工作报告作出决议或者决定。
条件许可行为
-/
def check_5b9d75f7c1e4_25 : Rule := ⟨.may, some "常务委员会审议工作报告后", none, "就工作报告作出决议或者决定"⟩
theorem rule_5b9d75f7c1e4_25 (x : Request) :
    basis check_5b9d75f7c1e4_25 x = .allowed ↔ established check_5b9d75f7c1e4_25 x :=
  basis_iff check_5b9d75f7c1e4_25 x
example : tests check_5b9d75f7c1e4_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第十九条（节选）　列席会议的人员可以在会议上发言。
主体许可行为
-/
def check_c00bf9c04d49_19 : Rule := ⟨.may, none, some "列席会议的人员", "在会议上发言"⟩
theorem rule_c00bf9c04d49_19 (x : Request) :
    basis check_c00bf9c04d49_19 x = .allowed ↔ established check_c00bf9c04d49_19 x :=
  basis_iff check_c00bf9c04d49_19 x
example : tests check_c00bf9c04d49_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第五十七条（节选）　省人民代表大会可以组织关于特定问题的调查委员会。
主体许可行为
-/
def check_c00bf9c04d49_57 : Rule := ⟨.may, none, some "省人民代表大会", "组织关于特定问题的调查委员会"⟩
theorem rule_c00bf9c04d49_57 (x : Request) :
    basis check_c00bf9c04d49_57 x = .allowed ↔ established check_c00bf9c04d49_57 x :=
  basis_iff check_c00bf9c04d49_57 x
example : tests check_c00bf9c04d49_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第五十八条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_c00bf9c04d49_58 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_c00bf9c04d49_58 (x : Request) :
    basis check_c00bf9c04d49_58 x = .allowed ↔ established check_c00bf9c04d49_58 x :=
  basis_iff check_c00bf9c04d49_58 x
example : tests check_c00bf9c04d49_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第五条（节选）　企业工会在履行职责遇到困难时，可以请求上级工会提供帮助或者依法代为履行维权职责。
条件许可行为
-/
def check_12f2dd1ceadb_5 : Rule := ⟨.may, some "企业工会在履行职责遇到困难时", none, "请求上级工会提供帮助或者依法代为履行维权职责"⟩
theorem rule_12f2dd1ceadb_5 (x : Request) :
    basis check_12f2dd1ceadb_5 x = .allowed ↔ established check_12f2dd1ceadb_5 x :=
  basis_iff check_12f2dd1ceadb_5 x
example : tests check_12f2dd1ceadb_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第三十条（节选）　仲裁机构不予受理或者对仲裁裁决不服的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_12f2dd1ceadb_30 : Rule := ⟨.may, some "仲裁机构不予受理或者对仲裁裁决不服的", none, "依法向人民法院提起诉讼"⟩
theorem rule_12f2dd1ceadb_30 (x : Request) :
    basis check_12f2dd1ceadb_30 x = .allowed ↔ established check_12f2dd1ceadb_30 x :=
  basis_iff check_12f2dd1ceadb_30 x
example : tests check_12f2dd1ceadb_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第八条（节选）　企业或者企业代表组织认为地方性法规、政府规章及其他规范性文件侵害企业权益的，可以向有关国家机关提出审查建议。
条件许可行为
-/
def check_0b1dfaaef8bd_8 : Rule := ⟨.may, some "企业或者企业代表组织认为地方性法规、政府规章及其他规范性文件侵害企业权益的", none, "向有关国家机关提出审查建议"⟩
theorem rule_0b1dfaaef8bd_8 (x : Request) :
    basis check_0b1dfaaef8bd_8 x = .allowed ↔ established check_0b1dfaaef8bd_8 x :=
  basis_iff check_0b1dfaaef8bd_8 x
example : tests check_0b1dfaaef8bd_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第二十六条（节选）　侵害企业权益的行为不属于行政复议或者行政诉讼范围的，企业可以自行或者通过企业代表组织向作出行政行为的行政机关或者其上级主管机关以及其他有关国家机关投诉、举报、申诉。
条件许可行为
-/
def check_0b1dfaaef8bd_26 : Rule := ⟨.may, some "侵害企业权益的行为不属于行政复议或者行政诉讼范围的", some "企业", "自行或者通过企业代表组织向作出行政行为的行政机关或者其上级主管机关以及其他有关国家机关投诉、举报、申诉"⟩
theorem rule_0b1dfaaef8bd_26 (x : Request) :
    basis check_0b1dfaaef8bd_26 x = .allowed ↔ established check_0b1dfaaef8bd_26 x :=
  basis_iff check_0b1dfaaef8bd_26 x
example : tests check_0b1dfaaef8bd_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第四十一条（节选）　符合相关条件和要求的，可以按照有关规定采取告知承诺的方式办理。
条件许可行为
-/
def check_abfeea60a4d5_41 : Rule := ⟨.may, some "符合相关条件和要求的", none, "按照有关规定采取告知承诺的方式办理"⟩
theorem rule_abfeea60a4d5_41 (x : Request) :
    basis check_abfeea60a4d5_41 x = .allowed ↔ established check_abfeea60a4d5_41 x :=
  basis_iff check_abfeea60a4d5_41 x
example : tests check_abfeea60a4d5_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第十一条（节选）　因作价投资、转让需要对科技成果的价值进行评估的，可以自愿委托评估机构评估；
条件许可行为
-/
def check_496b06ea21d0_11 : Rule := ⟨.may, some "因作价投资、转让需要对科技成果的价值进行评估的", none, "自愿委托评估机构评估"⟩
theorem rule_496b06ea21d0_11 (x : Request) :
    basis check_496b06ea21d0_11 x = .allowed ↔ established check_496b06ea21d0_11 x :=
  basis_iff check_496b06ea21d0_11 x
example : tests check_496b06ea21d0_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第十八条（节选）　科研机构整体改制为科技企业的，可以按照国家有关规定享受税收优惠。
条件许可行为
-/
def check_496b06ea21d0_18 : Rule := ⟨.may, some "科研机构整体改制为科技企业的", none, "按照国家有关规定享受税收优惠"⟩
theorem rule_496b06ea21d0_18 (x : Request) :
    basis check_496b06ea21d0_18 x = .allowed ↔ established check_496b06ea21d0_18 x :=
  basis_iff check_496b06ea21d0_18 x
example : tests check_496b06ea21d0_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第四十七条（节选）　县级以上人民政府可以根据实际情况提高公共图书馆、美术馆、文化馆、乡镇（街道）基层综合性文化服务中心等公共文化设施免费开放补助标准。
主体许可行为
-/
def check_4043d8a9983f_47 : Rule := ⟨.may, none, some "县级以上人民政府", "根据实际情况提高公共图书馆、美术馆、文化馆、乡镇（街道）基层综合性文化服务中心等公共文化设施免费开放补助标准"⟩
theorem rule_4043d8a9983f_47 (x : Request) :
    basis check_4043d8a9983f_47 x = .allowed ↔ established check_4043d8a9983f_47 x :=
  basis_iff check_4043d8a9983f_47 x
example : tests check_4043d8a9983f_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第四十六条（节选）　高速公路经营管理者有权获取本单位的收费结算信息。
主体权利行使
-/
def check_831da815302e_46 : Rule := ⟨.right, none, some "高速公路经营管理者", "获取本单位的收费结算信息"⟩
theorem rule_831da815302e_46 (x : Request) :
    basis check_831da815302e_46 x = .entitled ↔ established check_831da815302e_46 x :=
  basis_iff check_831da815302e_46 x
example : tests check_831da815302e_46 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第十四条（节选）　没有单位的，可以向其户籍所在地的街道办事处、乡（镇）人民政府申请补办评定残疾等级。
条件许可行为
-/
def check_4fc0fa2ae057_14 : Rule := ⟨.may, some "没有单位的", none, "向其户籍所在地的街道办事处、乡（镇）人民政府申请补办评定残疾等级"⟩
theorem rule_4fc0fa2ae057_14 (x : Request) :
    basis check_4fc0fa2ae057_14 x = .allowed ↔ established check_4fc0fa2ae057_14 x :=
  basis_iff check_4fc0fa2ae057_14 x
example : tests check_4fc0fa2ae057_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第三十条（节选）　设区的市、县（市、区）人民政府可以根据当地实际规定其他医疗优惠措施。
主体许可行为
-/
def check_4fc0fa2ae057_30 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", "根据当地实际规定其他医疗优惠措施"⟩
theorem rule_4fc0fa2ae057_30 (x : Request) :
    basis check_4fc0fa2ae057_30 x = .allowed ↔ established check_4fc0fa2ae057_30 x :=
  basis_iff check_4fc0fa2ae057_30 x
example : tests check_4fc0fa2ae057_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第三十二条（节选）　采用摇号分配的，可以将符合条件的抚恤优待对象家庭单独排队；
条件许可行为
-/
def check_4fc0fa2ae057_32 : Rule := ⟨.may, some "采用摇号分配的", none, "将符合条件的抚恤优待对象家庭单独排队"⟩
theorem rule_4fc0fa2ae057_32 (x : Request) :
    basis check_4fc0fa2ae057_32 x = .allowed ↔ established check_4fc0fa2ae057_32 x :=
  basis_iff check_4fc0fa2ae057_32 x
example : tests check_4fc0fa2ae057_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第十二条（节选）　农作物种质资源保护单位可以利用农作物种质资源库、种质资源保护区或者保护地开展科普教育活动。
主体许可行为
-/
def check_71ae564d8fc3_12 : Rule := ⟨.may, none, some "农作物种质资源保护单位", "利用农作物种质资源库、种质资源保护区或者保护地开展科普教育活动"⟩
theorem rule_71ae564d8fc3_12 (x : Request) :
    basis check_71ae564d8fc3_12 x = .allowed ↔ established check_71ae564d8fc3_12 x :=
  basis_iff check_71ae564d8fc3_12 x
example : tests check_71ae564d8fc3_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第十三条（节选）　农民专业合作社成员超过一百五十人的，可以设立成员代表大会。
条件许可行为
-/
def check_b3e0c991adfe_13 : Rule := ⟨.may, some "农民专业合作社成员超过一百五十人的", none, "设立成员代表大会"⟩
theorem rule_b3e0c991adfe_13 (x : Request) :
    basis check_b3e0c991adfe_13 x = .allowed ↔ established check_b3e0c991adfe_13 x :=
  basis_iff check_b3e0c991adfe_13 x
example : tests check_b3e0c991adfe_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第八条（节选）　任何单位和个人有权检举、揭发出版活动中的违法行为。
主体权利行使
-/
def check_246ea1019564_8 : Rule := ⟨.right, none, some "任何单位和个人", "检举、揭发出版活动中的违法行为"⟩
theorem rule_246ea1019564_8 (x : Request) :
    basis check_246ea1019564_8 x = .entitled ↔ established check_246ea1019564_8 x :=
  basis_iff check_246ea1019564_8 x
example : tests check_246ea1019564_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第二十四条（节选）　当事人有权要求其回避。
主体权利行使
-/
def check_03cd4416a7de_24 : Rule := ⟨.right, none, some "当事人", "要求其回避"⟩
theorem rule_03cd4416a7de_24 (x : Request) :
    basis check_03cd4416a7de_24 x = .entitled ↔ established check_03cd4416a7de_24 x :=
  basis_iff check_03cd4416a7de_24 x
example : tests check_03cd4416a7de_24 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第三十条（节选）　医疗纠纷发生后，医患双方当事人可以自行协商解决。
条件许可行为
-/
def check_6bc161365c4e_30 : Rule := ⟨.may, some "医疗纠纷发生后", some "医患双方当事人", "自行协商解决"⟩
theorem rule_6bc161365c4e_30 (x : Request) :
    basis check_6bc161365c4e_30 x = .allowed ↔ established check_6bc161365c4e_30 x :=
  basis_iff check_6bc161365c4e_30 x
example : tests check_6bc161365c4e_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第三十三条（节选）　医疗纠纷发生后，医患双方当事人可以申请医疗纠纷发生地的医疗纠纷人民调解委员会进行调解。
条件许可行为
-/
def check_6bc161365c4e_33 : Rule := ⟨.may, some "医疗纠纷发生后", some "医患双方当事人", "申请医疗纠纷发生地的医疗纠纷人民调解委员会进行调解"⟩
theorem rule_6bc161365c4e_33 (x : Request) :
    basis check_6bc161365c4e_33 x = .allowed ↔ established check_6bc161365c4e_33 x :=
  basis_iff check_6bc161365c4e_33 x
example : tests check_6bc161365c4e_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第三十四条（节选）　国家安全机关在履行职责中发现相关单位履行反间谍安全防范职责存在安全风险隐患的，可以出具反间谍安全风险提醒书；
条件许可行为
-/
def check_a2d805f53855_34 : Rule := ⟨.may, some "国家安全机关在履行职责中发现相关单位履行反间谍安全防范职责存在安全风险隐患的", none, "出具反间谍安全风险提醒书"⟩
theorem rule_a2d805f53855_34 (x : Request) :
    basis check_a2d805f53855_34 x = .allowed ↔ established check_a2d805f53855_34 x :=
  basis_iff check_a2d805f53855_34 x
example : tests check_a2d805f53855_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第八条（节选）　个体工商户、私营企业投资国家、本地人民政府鼓励发展的产业和技术项目的，可以享受国家和本地人民政府的政策优惠待遇。
条件许可行为
-/
def check_68b5880eb965_8 : Rule := ⟨.may, some "个体工商户、私营企业投资国家、本地人民政府鼓励发展的产业和技术项目的", none, "享受国家和本地人民政府的政策优惠待遇"⟩
theorem rule_68b5880eb965_8 (x : Request) :
    basis check_68b5880eb965_8 x = .allowed ↔ established check_68b5880eb965_8 x :=
  basis_iff check_68b5880eb965_8 x
example : tests check_68b5880eb965_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第十条（节选）　私营企业可以申请或者接受委托承担政府有关部门的科研项目和新产品开发项目。
主体许可行为
-/
def check_68b5880eb965_10 : Rule := ⟨.may, none, some "私营企业", "申请或者接受委托承担政府有关部门的科研项目和新产品开发项目"⟩
theorem rule_68b5880eb965_10 (x : Request) :
    basis check_68b5880eb965_10 x = .allowed ↔ established check_68b5880eb965_10 x :=
  basis_iff check_68b5880eb965_10 x
example : tests check_68b5880eb965_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第十九条（节选）　私营企业符合条件的，可以申办企业集团。
条件许可行为
-/
def check_68b5880eb965_19 : Rule := ⟨.may, some "私营企业符合条件的", none, "申办企业集团"⟩
theorem rule_68b5880eb965_19 (x : Request) :
    basis check_68b5880eb965_19 x = .allowed ↔ established check_68b5880eb965_19 x :=
  basis_iff check_68b5880eb965_19 x
example : tests check_68b5880eb965_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第三十七条（节选）　对鉴定人因作证可能导致不利于其人身安全的，人民法院可以采取不暴露其外貌和真实声音等保护措施。
条件许可行为
-/
def check_f31bf9506cb9_37 : Rule := ⟨.may, some "对鉴定人因作证可能导致不利于其人身安全的", some "人民法院", "采取不暴露其外貌和真实声音等保护措施"⟩
theorem rule_f31bf9506cb9_37 (x : Request) :
    basis check_f31bf9506cb9_37 x = .allowed ↔ established check_f31bf9506cb9_37 x :=
  basis_iff check_f31bf9506cb9_37 x
example : tests check_f31bf9506cb9_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第四十六条（节选）　司法行政部门对鉴定机构、鉴定人进行监督、检查或者根据举报、投诉进行调查时，可以依法查阅或者要求鉴定机构、鉴定人报送有关材料。
条件许可行为
-/
def check_f31bf9506cb9_46 : Rule := ⟨.may, some "司法行政部门对鉴定机构、鉴定人进行监督、检查或者根据举报、投诉进行调查时", none, "依法查阅或者要求鉴定机构、鉴定人报送有关材料"⟩
theorem rule_f31bf9506cb9_46 (x : Request) :
    basis check_f31bf9506cb9_46 x = .allowed ↔ established check_f31bf9506cb9_46 x :=
  basis_iff check_f31bf9506cb9_46 x
example : tests check_f31bf9506cb9_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第五十一条（节选）　没有违法所得的，可以处以罚款；
条件许可行为
-/
def check_f31bf9506cb9_51 : Rule := ⟨.may, some "没有违法所得的", none, "处以罚款"⟩
theorem rule_f31bf9506cb9_51 (x : Request) :
    basis check_f31bf9506cb9_51 x = .allowed ↔ established check_f31bf9506cb9_51 x :=
  basis_iff check_f31bf9506cb9_51 x
example : tests check_f31bf9506cb9_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第三十七条（节选）　选民如果是文盲或者因残疾不能写选票的，可以委托他信任的人代写。
条件许可行为
-/
def check_a29e12877af3_37 : Rule := ⟨.may, some "选民如果是文盲或者因残疾不能写选票的", none, "委托他信任的人代写"⟩
theorem rule_a29e12877af3_37 (x : Request) :
    basis check_a29e12877af3_37 x = .allowed ↔ established check_a29e12877af3_37 x :=
  basis_iff check_a29e12877af3_37 x
example : tests check_a29e12877af3_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者直接提起行政诉讼。
条件许可行为
-/
def check_7380a93e5b7d_26 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者直接提起行政诉讼"⟩
theorem rule_7380a93e5b7d_26 (x : Request) :
    basis check_7380a93e5b7d_26 x = .allowed ↔ established check_7380a93e5b7d_26 x :=
  basis_iff check_7380a93e5b7d_26 x
example : tests check_7380a93e5b7d_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第三十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_8f8537c30b88_35 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_8f8537c30b88_35 (x : Request) :
    basis check_8f8537c30b88_35 x = .allowed ↔ established check_8f8537c30b88_35 x :=
  basis_iff check_8f8537c30b88_35 x
example : tests check_8f8537c30b88_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第三十条（节选）　学生人身伤害事故纠纷发生后，当事人可以自行协商解决。
条件许可行为
-/
def check_16bc05201aec_30 : Rule := ⟨.may, some "学生人身伤害事故纠纷发生后", some "当事人", "自行协商解决"⟩
theorem rule_16bc05201aec_30 (x : Request) :
    basis check_16bc05201aec_30 x = .allowed ↔ established check_16bc05201aec_30 x :=
  basis_iff check_16bc05201aec_30 x
example : tests check_16bc05201aec_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第三十七条（节选）　经学生人身伤害事故纠纷人民调解委员会调解达成一致的，可以制作调解协议书。
条件许可行为
-/
def check_16bc05201aec_37 : Rule := ⟨.may, some "经学生人身伤害事故纠纷人民调解委员会调解达成一致的", none, "制作调解协议书"⟩
theorem rule_16bc05201aec_37 (x : Request) :
    basis check_16bc05201aec_37 x = .allowed ↔ established check_16bc05201aec_37 x :=
  basis_iff check_16bc05201aec_37 x
example : tests check_16bc05201aec_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第十五条（节选）　县级以上的各级人民代表大会代表可以参加下级人民代表大会的代表小组活动。
主体许可行为
-/
def check_edbfb52739d6_15 : Rule := ⟨.may, none, some "县级以上的各级人民代表大会代表", "参加下级人民代表大会的代表小组活动"⟩
theorem rule_edbfb52739d6_15 (x : Request) :
    basis check_edbfb52739d6_15 x = .allowed ↔ established check_edbfb52739d6_15 x :=
  basis_iff check_edbfb52739d6_15 x
example : tests check_edbfb52739d6_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第十七条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_edbfb52739d6_17 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_edbfb52739d6_17 (x : Request) :
    basis check_edbfb52739d6_17 x = .allowed ↔ established check_edbfb52739d6_17 x :=
  basis_iff check_edbfb52739d6_17 x
example : tests check_edbfb52739d6_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第二十三条（节选）　人民代表大会闭会期间，县级以上的地方各级人民代表大会代表有权按照规定提出议案。
条件权利行使
-/
def check_edbfb52739d6_23 : Rule := ⟨.right, some "人民代表大会闭会期间", some "县级以上的地方各级人民代表大会代表", "按照规定提出议案"⟩
theorem rule_edbfb52739d6_23 (x : Request) :
    basis check_edbfb52739d6_23 x = .entitled ↔ established check_edbfb52739d6_23 x :=
  basis_iff check_edbfb52739d6_23 x
example : tests check_edbfb52739d6_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第二十四条（节选）　人民代表大会会议期间，代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_edbfb52739d6_24 : Rule := ⟨.right, some "人民代表大会会议期间", some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_edbfb52739d6_24 (x : Request) :
    basis check_edbfb52739d6_24 x = .entitled ↔ established check_edbfb52739d6_24 x :=
  basis_iff check_edbfb52739d6_24 x
example : tests check_edbfb52739d6_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第三十八条（节选）　选民或者选举单位认为自己选出的代表不适宜继续担任代表职务的，有权依法罢免。
条件权利行使
-/
def check_edbfb52739d6_38 : Rule := ⟨.right, some "选民或者选举单位认为自己选出的代表不适宜继续担任代表职务的", none, "依法罢免"⟩
theorem rule_edbfb52739d6_38 (x : Request) :
    basis check_edbfb52739d6_38 x = .entitled ↔ established check_edbfb52739d6_38 x :=
  basis_iff check_edbfb52739d6_38 x
example : tests check_edbfb52739d6_38 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第四十一条（节选）　省、设区的市的人民代表大会代表可以向选举他的人民代表大会常务委员会书面提出辞职。
主体许可行为
-/
def check_edbfb52739d6_41 : Rule := ⟨.may, none, some "省、设区的市的人民代表大会代表", "向选举他的人民代表大会常务委员会书面提出辞职"⟩
theorem rule_edbfb52739d6_41 (x : Request) :
    basis check_edbfb52739d6_41 x = .allowed ↔ established check_edbfb52739d6_41 x :=
  basis_iff check_edbfb52739d6_41 x
example : tests check_edbfb52739d6_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第二十三条（节选）　以技术转让、技术服务和技术承包等形式提供农业技术的，可以实行有偿服务。
条件许可行为
-/
def check_87477599c5d5_23 : Rule := ⟨.may, some "以技术转让、技术服务和技术承包等形式提供农业技术的", none, "实行有偿服务"⟩
theorem rule_87477599c5d5_23 (x : Request) :
    basis check_87477599c5d5_23 x = .allowed ↔ established check_87477599c5d5_23 x :=
  basis_iff check_87477599c5d5_23 x
example : tests check_87477599c5d5_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第四十条（节选）　土地承包当事人认为土地承包经营权证和登记簿记载错误的，有权申请更正。
条件权利行使
-/
def check_e091b4510f99_40 : Rule := ⟨.right, some "土地承包当事人认为土地承包经营权证和登记簿记载错误的", none, "申请更正"⟩
theorem rule_e091b4510f99_40 (x : Request) :
    basis check_e091b4510f99_40 x = .entitled ↔ established check_e091b4510f99_40 x :=
  basis_iff check_e091b4510f99_40 x
example : tests check_e091b4510f99_40 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第四十六条（节选）　承包方有权查阅、复印与其承包地相关的土地承包经营权证登记簿和其他登记材料。
主体权利行使
-/
def check_e091b4510f99_46 : Rule := ⟨.right, none, some "承包方", "查阅、复印与其承包地相关的土地承包经营权证登记簿和其他登记材料"⟩
theorem rule_e091b4510f99_46 (x : Request) :
    basis check_e091b4510f99_46 x = .entitled ↔ established check_e091b4510f99_46 x :=
  basis_iff check_e091b4510f99_46 x
example : tests check_e091b4510f99_46 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第十九条（节选）　持有台湾地区或者其他国家和地区的机动车驾驶证的，可以申请大陆机动车驾驶证或者申领大陆临时驾驶许可。
条件许可行为
-/
def check_287fae14f6aa_19 : Rule := ⟨.may, some "持有台湾地区或者其他国家和地区的机动车驾驶证的", none, "申请大陆机动车驾驶证或者申领大陆临时驾驶许可"⟩
theorem rule_287fae14f6aa_19 (x : Request) :
    basis check_287fae14f6aa_19 x = .allowed ↔ established check_287fae14f6aa_19 x :=
  basis_iff check_287fae14f6aa_19 x
example : tests check_287fae14f6aa_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第十五条（节选）　常务委员会听取和审议专项工作报告前，本级人民代表大会有关专门委员会或者常务委员会有关工作机构可以进行专题调查研究。
条件许可行为
-/
def check_269aa5382a83_15 : Rule := ⟨.may, some "常务委员会听取和审议专项工作报告前", some "本级人民代表大会有关专门委员会或者常务委员会有关工作机构", "进行专题调查研究"⟩
theorem rule_269aa5382a83_15 (x : Request) :
    basis check_269aa5382a83_15 x = .allowed ↔ established check_269aa5382a83_15 x :=
  basis_iff check_269aa5382a83_15 x
example : tests check_269aa5382a83_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第五十七条（节选）　常务委员会进行专题询问后，可以在本次常务委员会会议上对被询问机关的专项工作进行满意度测评。
条件许可行为
-/
def check_269aa5382a83_57 : Rule := ⟨.may, some "常务委员会进行专题询问后", none, "在本次常务委员会会议上对被询问机关的专项工作进行满意度测评"⟩
theorem rule_269aa5382a83_57 (x : Request) :
    basis check_269aa5382a83_57 x = .allowed ↔ established check_269aa5382a83_57 x :=
  basis_iff check_269aa5382a83_57 x
example : tests check_269aa5382a83_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第五十九条（节选）　常务委员会组成人员可以依法向常务委员会提出对本级人民政府及其部门和监察委员会、人民法院、人民检察院的质询案。
主体许可行为
-/
def check_269aa5382a83_59 : Rule := ⟨.may, none, some "常务委员会组成人员", "依法向常务委员会提出对本级人民政府及其部门和监察委员会、人民法院、人民检察院的质询案"⟩
theorem rule_269aa5382a83_59 (x : Request) :
    basis check_269aa5382a83_59 x = .allowed ↔ established check_269aa5382a83_59 x :=
  basis_iff check_269aa5382a83_59 x
example : tests check_269aa5382a83_59 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第六十一条（节选）　常务委员会在本级人民代表大会闭会期间，可以依法决定撤销有关人员的职务。
条件许可行为
-/
def check_269aa5382a83_61 : Rule := ⟨.may, some "常务委员会在本级人民代表大会闭会期间", none, "依法决定撤销有关人员的职务"⟩
theorem rule_269aa5382a83_61 (x : Request) :
    basis check_269aa5382a83_61 x = .allowed ↔ established check_269aa5382a83_61 x :=
  basis_iff check_269aa5382a83_61 x
example : tests check_269aa5382a83_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第六十四条（节选）　常务委员会可以通过常务委员会公报、代表履职网络平台等向本级人民代表大会代表通报有关行使监督职权的情况；
主体许可行为
-/
def check_269aa5382a83_64 : Rule := ⟨.may, none, some "常务委员会", "通过常务委员会公报、代表履职网络平台等向本级人民代表大会代表通报有关行使监督职权的情况"⟩
theorem rule_269aa5382a83_64 (x : Request) :
    basis check_269aa5382a83_64 x = .allowed ↔ established check_269aa5382a83_64 x :=
  basis_iff check_269aa5382a83_64 x
example : tests check_269aa5382a83_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第二十六条（节选）　情节严重的，省人民政府语言文字工作委员会可以依照国务院教育主管部门有关规定取消其测试工作资格。
条件许可行为
-/
def check_5347b250296c_26 : Rule := ⟨.may, some "情节严重的", some "省人民政府语言文字工作委员会", "依照国务院教育主管部门有关规定取消其测试工作资格"⟩
theorem rule_5347b250296c_26 (x : Request) :
    basis check_5347b250296c_26 x = .allowed ↔ established check_5347b250296c_26 x :=
  basis_iff check_5347b250296c_26 x
example : tests check_5347b250296c_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第二十七条（节选）　省人民政府可以授权设区的市人民政府批准农用地转用方案。
主体许可行为
-/
def check_a99591739121_27 : Rule := ⟨.may, none, some "省人民政府", "授权设区的市人民政府批准农用地转用方案"⟩
theorem rule_a99591739121_27 (x : Request) :
    basis check_a99591739121_27 x = .allowed ↔ established check_a99591739121_27 x :=
  basis_iff check_a99591739121_27 x
example : tests check_a99591739121_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第二十五条（节选）　未经人民政府同意的，居民委员会可以实行有偿服务。
条件许可行为
-/
def check_cd1eb8dfc463_25 : Rule := ⟨.may, some "未经人民政府同意的", some "居民委员会", "实行有偿服务"⟩
theorem rule_cd1eb8dfc463_25 (x : Request) :
    basis check_cd1eb8dfc463_25 x = .allowed ↔ established check_cd1eb8dfc463_25 x :=
  basis_iff check_cd1eb8dfc463_25 x
example : tests check_cd1eb8dfc463_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第四十八条（节选）　农村妇女对确认集体经济组织成员身份有异议的，可以请求乡镇人民政府、街道办事处或者县级人民政府农业农村主管部门调解解决；
条件许可行为
-/
def check_59500a935225_48 : Rule := ⟨.may, some "农村妇女对确认集体经济组织成员身份有异议的", none, "请求乡镇人民政府、街道办事处或者县级人民政府农业农村主管部门调解解决"⟩
theorem rule_59500a935225_48 (x : Request) :
    basis check_59500a935225_48 x = .allowed ↔ established check_59500a935225_48 x :=
  basis_iff check_59500a935225_48 x
example : tests check_59500a935225_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第十六条（节选）　企业可以设立劳动争议调解委员会。
主体许可行为
-/
def check_3d0fd4af6e80_16 : Rule := ⟨.may, none, some "企业", "设立劳动争议调解委员会"⟩
theorem rule_3d0fd4af6e80_16 (x : Request) :
    basis check_3d0fd4af6e80_16 x = .allowed ↔ established check_3d0fd4af6e80_16 x :=
  basis_iff check_3d0fd4af6e80_16 x
example : tests check_3d0fd4af6e80_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第二十条（节选）　发现危及职工生命安全时，有权向企业或者现场指挥人员建议停产；
条件权利行使
-/
def check_3d0fd4af6e80_20 : Rule := ⟨.right, some "发现危及职工生命安全时", none, "向企业或者现场指挥人员建议停产"⟩
theorem rule_3d0fd4af6e80_20 (x : Request) :
    basis check_3d0fd4af6e80_20 x = .entitled ↔ established check_3d0fd4af6e80_20 x :=
  basis_iff check_3d0fd4af6e80_20 x
example : tests check_3d0fd4af6e80_20 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第十五条（节选）　不具有公开募捐资格的组织或者个人基于慈善目的，可以与具有公开募捐资格的慈善组织合作；
条件许可行为
-/
def check_b7594f51f245_15 : Rule := ⟨.may, some "不具有公开募捐资格的组织或者个人基于慈善目的", none, "与具有公开募捐资格的慈善组织合作"⟩
theorem rule_b7594f51f245_15 (x : Request) :
    basis check_b7594f51f245_15 x = .allowed ↔ established check_b7594f51f245_15 x :=
  basis_iff check_b7594f51f245_15 x
example : tests check_b7594f51f245_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第三十二条（节选）　受益人未按照协议使用慈善财产或者有其他严重违反协议情形的，慈善组织有权要求其改正；
条件权利行使
-/
def check_b7594f51f245_32 : Rule := ⟨.right, some "受益人未按照协议使用慈善财产或者有其他严重违反协议情形的", some "慈善组织", "要求其改正"⟩
theorem rule_b7594f51f245_32 (x : Request) :
    basis check_b7594f51f245_32 x = .entitled ↔ established check_b7594f51f245_32 x :=
  basis_iff check_b7594f51f245_32 x
example : tests check_b7594f51f245_32 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第五十三条（节选）　有良好慈善服务记录的志愿者在其本人及家庭遭遇困难时，慈善组织可以在同等条件下优先给予救助。
条件许可行为
-/
def check_b7594f51f245_53 : Rule := ⟨.may, some "有良好慈善服务记录的志愿者在其本人及家庭遭遇困难时", some "慈善组织", "在同等条件下优先给予救助"⟩
theorem rule_b7594f51f245_53 (x : Request) :
    basis check_b7594f51f245_53 x = .allowed ↔ established check_b7594f51f245_53 x :=
  basis_iff check_b7594f51f245_53 x
example : tests check_b7594f51f245_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第四十四条（节选）　对于不具备分包条件或者不符合分包规定的，招标人有权在签订合同或者中标人提出分包要求时予以拒绝。
条件权利行使
-/
def check_db8c38cd5f79_44 : Rule := ⟨.right, some "对于不具备分包条件或者不符合分包规定的", some "招标人", "在签订合同或者中标人提出分包要求时予以拒绝"⟩
theorem rule_db8c38cd5f79_44 (x : Request) :
    basis check_db8c38cd5f79_44 x = .entitled ↔ established check_db8c38cd5f79_44 x :=
  basis_iff check_db8c38cd5f79_44 x
example : tests check_db8c38cd5f79_44 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第三十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_930992925cd6_33 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_930992925cd6_33 (x : Request) :
    basis check_930992925cd6_33 x = .allowed ↔ established check_930992925cd6_33 x :=
  basis_iff check_930992925cd6_33 x
example : tests check_930992925cd6_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第九条（节选）　消费者在购买、使用商品或者接受服务时，有权询问和了解该商品或者服务的真实情况及交易条件。
条件权利行使
-/
def check_35382b1984c0_9 : Rule := ⟨.right, some "消费者在购买、使用商品或者接受服务时", none, "询问和了解该商品或者服务的真实情况及交易条件"⟩
theorem rule_35382b1984c0_9 (x : Request) :
    basis check_35382b1984c0_9 x = .entitled ↔ established check_35382b1984c0_9 x :=
  basis_iff check_35382b1984c0_9 x
example : tests check_35382b1984c0_9 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第十条（节选）　消费者在购买商品或者接受服务时，有权要求经营者提供购货或者服务凭证和必要的技术指导、售后服务。
条件权利行使
-/
def check_35382b1984c0_10 : Rule := ⟨.right, some "消费者在购买商品或者接受服务时", none, "要求经营者提供购货或者服务凭证和必要的技术指导、售后服务"⟩
theorem rule_35382b1984c0_10 (x : Request) :
    basis check_35382b1984c0_10 x = .entitled ↔ established check_35382b1984c0_10 x :=
  basis_iff check_35382b1984c0_10 x
example : tests check_35382b1984c0_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第十三条（节选）　消费者有权对行业协会制定或者经营者共同约定的行业规则和标准中不利于保护消费者合法权益的内容提出修改意见和建议。
主体权利行使
-/
def check_35382b1984c0_13 : Rule := ⟨.right, none, some "消费者", "对行业协会制定或者经营者共同约定的行业规则和标准中不利于保护消费者合法权益的内容提出修改意见和建议"⟩
theorem rule_35382b1984c0_13 (x : Request) :
    basis check_35382b1984c0_13 x = .entitled ↔ established check_35382b1984c0_13 x :=
  basis_iff check_35382b1984c0_13 x
example : tests check_35382b1984c0_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第五十六条（节选）　消费者权益保护委员会可以向社会披露经核实的消费者的投诉情况。
主体许可行为
-/
def check_35382b1984c0_56 : Rule := ⟨.may, none, some "消费者权益保护委员会", "向社会披露经核实的消费者的投诉情况"⟩
theorem rule_35382b1984c0_56 (x : Request) :
    basis check_35382b1984c0_56 x = .allowed ↔ established check_35382b1984c0_56 x :=
  basis_iff check_35382b1984c0_56 x
example : tests check_35382b1984c0_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第四十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_ff68e9000a86_40 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_ff68e9000a86_40 (x : Request) :
    basis check_ff68e9000a86_40 x = .allowed ↔ established check_ff68e9000a86_40 x :=
  basis_iff check_ff68e9000a86_40 x
example : tests check_ff68e9000a86_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第二十二条（节选）　保险公司可以结合市场需求针对老年人开发并提供长期护理保险、人身健康保险、人身意外伤害保险等相关业务。
主体许可行为
-/
def check_a0a3e8b3a550_22 : Rule := ⟨.may, none, some "保险公司", "结合市场需求针对老年人开发并提供长期护理保险、人身健康保险、人身意外伤害保险等相关业务"⟩
theorem rule_a0a3e8b3a550_22 (x : Request) :
    basis check_a0a3e8b3a550_22 x = .allowed ↔ established check_a0a3e8b3a550_22 x :=
  basis_iff check_a0a3e8b3a550_22 x
example : tests check_a0a3e8b3a550_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第四十九条（节选）　主管部门不受理或者不及时处理的，老年人或者老年人组织可以向同级老龄工作机构和监察机关投诉。
条件许可行为
-/
def check_a0a3e8b3a550_49 : Rule := ⟨.may, some "主管部门不受理或者不及时处理的", some "老年人或者老年人组织", "向同级老龄工作机构和监察机关投诉"⟩
theorem rule_a0a3e8b3a550_49 (x : Request) :
    basis check_a0a3e8b3a550_49 x = .allowed ↔ established check_a0a3e8b3a550_49 x :=
  basis_iff check_a0a3e8b3a550_49 x
example : tests check_a0a3e8b3a550_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第十一条（节选）　省人民政府标准化主管部门可以会同省人民政府管理节能工作的部门和有关部门依法制定生产过程中耗能高的产品的单位产品能耗限额地方标准和主要用能设备能源效率地方标准。
主体许可行为
-/
def check_c18e0e5a40f5_11 : Rule := ⟨.may, none, some "省人民政府标准化主管部门", "会同省人民政府管理节能工作的部门和有关部门依法制定生产过程中耗能高的产品的单位产品能耗限额地方标准和主要用能设备能源效率地方标准"⟩
theorem rule_c18e0e5a40f5_11 (x : Request) :
    basis check_c18e0e5a40f5_11 x = .allowed ↔ established check_c18e0e5a40f5_11 x :=
  basis_iff check_c18e0e5a40f5_11 x
example : tests check_c18e0e5a40f5_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第三十条（节选）　公安机关交通管理部门可以利用交通技术监控设备收集道路交通安全违法行为证据。
主体许可行为
-/
def check_618dfc6ecd17_30 : Rule := ⟨.may, none, some "公安机关交通管理部门", "利用交通技术监控设备收集道路交通安全违法行为证据"⟩
theorem rule_618dfc6ecd17_30 (x : Request) :
    basis check_618dfc6ecd17_30 x = .allowed ↔ established check_618dfc6ecd17_30 x :=
  basis_iff check_618dfc6ecd17_30 x
example : tests check_618dfc6ecd17_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第三十二条（节选）　已设置的行驶路线和站点影响道路交通安全、畅通的，公安机关交通管理部门可以要求有关部门予以调整。
条件许可行为
-/
def check_618dfc6ecd17_32 : Rule := ⟨.may, some "已设置的行驶路线和站点影响道路交通安全、畅通的", some "公安机关交通管理部门", "要求有关部门予以调整"⟩
theorem rule_618dfc6ecd17_32 (x : Request) :
    basis check_618dfc6ecd17_32 x = .allowed ↔ established check_618dfc6ecd17_32 x :=
  basis_iff check_618dfc6ecd17_32 x
example : tests check_618dfc6ecd17_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第十四条（节选）　对需要本级人民政府相关部门处理的，可以采取发送督办函或者交办单的方式交办。
条件许可行为
-/
def check_87b30ca91a15_14 : Rule := ⟨.may, some "对需要本级人民政府相关部门处理的", none, "采取发送督办函或者交办单的方式交办"⟩
theorem rule_87b30ca91a15_14 (x : Request) :
    basis check_87b30ca91a15_14 x = .allowed ↔ established check_87b30ca91a15_14 x :=
  basis_iff check_87b30ca91a15_14 x
example : tests check_87b30ca91a15_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第十九条（节选）　审计机关对政府投资和以政府投资为主的建设项目进行审计时，可以对直接有关的设计、施工、招标代理、代建、勘察、监理、采购、供货、检测、咨询等单位取得建设项目资金的真实性、合法性进行调查。
条件许可行为
-/
def check_b27ad4300a79_19 : Rule := ⟨.may, some "审计机关对政府投资和以政府投资为主的建设项目进行审计时", none, "对直接有关的设计、施工、招标代理、代建、勘察、监理、采购、供货、检测、咨询等单位取得建设项目资金的真实性、合法性进行调查"⟩
theorem rule_b27ad4300a79_19 (x : Request) :
    basis check_b27ad4300a79_19 x = .allowed ↔ established check_b27ad4300a79_19 x :=
  basis_iff check_b27ad4300a79_19 x
example : tests check_b27ad4300a79_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第三十八条（节选）　审计机关可以对政府重大宏观政策执行情况、重点投资项目建设情况以及重点专项基金、资金、处置重大突发公共事件资金使用情况进行跟踪审计。
主体许可行为
-/
def check_b27ad4300a79_38 : Rule := ⟨.may, none, some "审计机关", "对政府重大宏观政策执行情况、重点投资项目建设情况以及重点专项基金、资金、处置重大突发公共事件资金使用情况进行跟踪审计"⟩
theorem rule_b27ad4300a79_38 (x : Request) :
    basis check_b27ad4300a79_38 x = .allowed ↔ established check_b27ad4300a79_38 x :=
  basis_iff check_b27ad4300a79_38 x
example : tests check_b27ad4300a79_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第三十九条（节选）　审计机关实施审计和专项审计调查时，有权对被审计单位运用计算机管理财政收支、财务收支以及相关业务活动的信息系统进行检查。
条件权利行使
-/
def check_b27ad4300a79_39 : Rule := ⟨.right, some "审计机关实施审计和专项审计调查时", none, "对被审计单位运用计算机管理财政收支、财务收支以及相关业务活动的信息系统进行检查"⟩
theorem rule_b27ad4300a79_39 (x : Request) :
    basis check_b27ad4300a79_39 x = .entitled ↔ established check_b27ad4300a79_39 x :=
  basis_iff check_b27ad4300a79_39 x
example : tests check_b27ad4300a79_39 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第五十条（节选）　审计机关可以就有关审计事项向政府有关部门通报或者依法向社会公布审计结果。
主体许可行为
-/
def check_b27ad4300a79_50 : Rule := ⟨.may, none, some "审计机关", "就有关审计事项向政府有关部门通报或者依法向社会公布审计结果"⟩
theorem rule_b27ad4300a79_50 (x : Request) :
    basis check_b27ad4300a79_50 x = .allowed ↔ established check_b27ad4300a79_50 x :=
  basis_iff check_b27ad4300a79_50 x
example : tests check_b27ad4300a79_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第十八条（节选）　劳动密集型企业当年新招用人员符合创业担保贷款申请条件的，可以申请创业担保贷款。
条件许可行为
-/
def check_57e3d3b5b0ff_18 : Rule := ⟨.may, some "劳动密集型企业当年新招用人员符合创业担保贷款申请条件的", none, "申请创业担保贷款"⟩
theorem rule_57e3d3b5b0ff_18 (x : Request) :
    basis check_57e3d3b5b0ff_18 x = .allowed ↔ established check_57e3d3b5b0ff_18 x :=
  basis_iff check_57e3d3b5b0ff_18 x
example : tests check_57e3d3b5b0ff_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_a044e6e804ab_36 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a044e6e804ab_36 (x : Request) :
    basis check_a044e6e804ab_36 x = .allowed ↔ established check_a044e6e804ab_36 x :=
  basis_iff check_a044e6e804ab_36 x
example : tests check_a044e6e804ab_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第二十一条（节选）　新闻单位可以依法进行价格舆论监督。
主体许可行为
-/
def check_c771d5297f5d_21 : Rule := ⟨.may, none, some "新闻单位", "依法进行价格舆论监督"⟩
theorem rule_c771d5297f5d_21 (x : Request) :
    basis check_c771d5297f5d_21 x = .allowed ↔ established check_c771d5297f5d_21 x :=
  basis_iff check_c771d5297f5d_21 x
example : tests check_c771d5297f5d_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第十六条（节选）　志愿服务组织可以依法成立行业组织。
主体许可行为
-/
def check_d543a621503f_16 : Rule := ⟨.may, none, some "志愿服务组织", "依法成立行业组织"⟩
theorem rule_d543a621503f_16 (x : Request) :
    basis check_d543a621503f_16 x = .allowed ↔ established check_d543a621503f_16 x :=
  basis_iff check_d543a621503f_16 x
example : tests check_d543a621503f_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第十八条（节选）　技术合同当事人签订的技术合同符合国家减免税优惠政策规定的，可以向科学技术主管部门提出认定登记申请。
条件许可行为
-/
def check_36dcc2842532_18 : Rule := ⟨.may, some "技术合同当事人签订的技术合同符合国家减免税优惠政策规定的", none, "向科学技术主管部门提出认定登记申请"⟩
theorem rule_36dcc2842532_18 (x : Request) :
    basis check_36dcc2842532_18 x = .allowed ↔ established check_36dcc2842532_18 x :=
  basis_iff check_36dcc2842532_18 x
example : tests check_36dcc2842532_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第二十条（节选）　技术合同发生纠纷时，当事人可以通过科学技术主管部门或者技术市场协会协商、调解解决；
条件许可行为
-/
def check_36dcc2842532_20 : Rule := ⟨.may, some "技术合同发生纠纷时", some "当事人", "通过科学技术主管部门或者技术市场协会协商、调解解决"⟩
theorem rule_36dcc2842532_20 (x : Request) :
    basis check_36dcc2842532_20 x = .allowed ↔ established check_36dcc2842532_20 x :=
  basis_iff check_36dcc2842532_20 x
example : tests check_36dcc2842532_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第二十三条（节选）　数额较大的，可以分期摊入成本。
条件许可行为
-/
def check_36dcc2842532_23 : Rule := ⟨.may, some "数额较大的", none, "分期摊入成本"⟩
theorem rule_36dcc2842532_23 (x : Request) :
    basis check_36dcc2842532_23 x = .allowed ↔ established check_36dcc2842532_23 x :=
  basis_iff check_36dcc2842532_23 x
example : tests check_36dcc2842532_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第三十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_36dcc2842532_32 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_36dcc2842532_32 (x : Request) :
    basis check_36dcc2842532_32 x = .allowed ↔ established check_36dcc2842532_32 x :=
  basis_iff check_36dcc2842532_32 x
example : tests check_36dcc2842532_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第十四条（节选）　执收单位可以根据法律、法规、规章、国务院和省人民政府及其财政主管部门的规定委托执收。
主体许可行为
-/
def check_1034aad14dff_14 : Rule := ⟨.may, none, some "执收单位", "根据法律、法规、规章、国务院和省人民政府及其财政主管部门的规定委托执收"⟩
theorem rule_1034aad14dff_14 (x : Request) :
    basis check_1034aad14dff_14 x = .allowed ↔ established check_1034aad14dff_14 x :=
  basis_iff check_1034aad14dff_14 x
example : tests check_1034aad14dff_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第二十九条（节选）　博物馆、图书馆和其他文物收藏单位可以根据其收藏的性质和职责征集藏品。
主体许可行为
-/
def check_bd47c9e6c64a_29 : Rule := ⟨.may, none, some "博物馆、图书馆和其他文物收藏单位", "根据其收藏的性质和职责征集藏品"⟩
theorem rule_bd47c9e6c64a_29 (x : Request) :
    basis check_bd47c9e6c64a_29 x = .allowed ↔ established check_bd47c9e6c64a_29 x :=
  basis_iff check_bd47c9e6c64a_29 x
example : tests check_bd47c9e6c64a_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第三十一条（节选）　非国有文物收藏单位不具备收藏珍贵文物条件的，可以委托具备条件的文物收藏单位代为收藏。
条件许可行为
-/
def check_bd47c9e6c64a_31 : Rule := ⟨.may, some "非国有文物收藏单位不具备收藏珍贵文物条件的", none, "委托具备条件的文物收藏单位代为收藏"⟩
theorem rule_bd47c9e6c64a_31 (x : Request) :
    basis check_bd47c9e6c64a_31 x = .allowed ↔ established check_bd47c9e6c64a_31 x :=
  basis_iff check_bd47c9e6c64a_31 x
example : tests check_bd47c9e6c64a_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第三十二条（节选）　文物收藏单位可以通过购买、接受捐赠、依法交换或者法律、行政法规规定的其他方式取得文物。
主体许可行为
-/
def check_bd47c9e6c64a_32 : Rule := ⟨.may, none, some "文物收藏单位", "通过购买、接受捐赠、依法交换或者法律、行政法规规定的其他方式取得文物"⟩
theorem rule_bd47c9e6c64a_32 (x : Request) :
    basis check_bd47c9e6c64a_32 x = .allowed ↔ established check_bd47c9e6c64a_32 x :=
  basis_iff check_bd47c9e6c64a_32 x
example : tests check_bd47c9e6c64a_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第四十八条（节选）　旅行社赔偿后，可以向旅游购物场所追偿。
条件许可行为
-/
def check_d2e73a7c2a80_48 : Rule := ⟨.may, some "旅行社赔偿后", none, "向旅游购物场所追偿"⟩
theorem rule_d2e73a7c2a80_48 (x : Request) :
    basis check_d2e73a7c2a80_48 x = .allowed ↔ established check_d2e73a7c2a80_48 x :=
  basis_iff check_d2e73a7c2a80_48 x
example : tests check_d2e73a7c2a80_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第五十九条（节选）　旅游者在人身、财产安全遇有危险时，有权请求旅游经营者、当地政府和有关机构及时救助。
条件权利行使
-/
def check_d2e73a7c2a80_59 : Rule := ⟨.right, some "旅游者在人身、财产安全遇有危险时", none, "请求旅游经营者、当地政府和有关机构及时救助"⟩
theorem rule_d2e73a7c2a80_59 (x : Request) :
    basis check_d2e73a7c2a80_59 x = .entitled ↔ established check_d2e73a7c2a80_59 x :=
  basis_iff check_d2e73a7c2a80_59 x
example : tests check_d2e73a7c2a80_59 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第八条（节选）　旅游者在人身、财产安全遇到危险时，有权请求旅游经营者、当地人民政府和有关机构进行及时救助。
条件权利行使
-/
def check_eaf6eb99cbef_8 : Rule := ⟨.right, some "旅游者在人身、财产安全遇到危险时", none, "请求旅游经营者、当地人民政府和有关机构进行及时救助"⟩
theorem rule_eaf6eb99cbef_8 (x : Request) :
    basis check_eaf6eb99cbef_8 x = .entitled ↔ established check_eaf6eb99cbef_8 x :=
  basis_iff check_eaf6eb99cbef_8 x
example : tests check_eaf6eb99cbef_8 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第十一条（节选）　旅游者在购买旅游产品或者接受旅游服务时，有权获得质量保障、计量正确、明码标价、价格合理等公平交易条件。
条件权利行使
-/
def check_eaf6eb99cbef_11 : Rule := ⟨.right, some "旅游者在购买旅游产品或者接受旅游服务时", none, "获得质量保障、计量正确、明码标价、价格合理等公平交易条件"⟩
theorem rule_eaf6eb99cbef_11 (x : Request) :
    basis check_eaf6eb99cbef_11 x = .entitled ↔ established check_eaf6eb99cbef_11 x :=
  basis_iff check_eaf6eb99cbef_11 x
example : tests check_eaf6eb99cbef_11 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第三十七条（节选）　县级以上人民政府相关职能部门依法对旅游经营者和旅游从业人员的旅游经营行为实施监督检查时，有权对涉嫌侵害旅游者合法权益的合同、票据、账簿以及其他相关资料进行查阅、复制。
条件权利行使
-/
def check_eaf6eb99cbef_37 : Rule := ⟨.right, some "县级以上人民政府相关职能部门依法对旅游经营者和旅游从业人员的旅游经营行为实施监督检查时", none, "对涉嫌侵害旅游者合法权益的合同、票据、账簿以及其他相关资料进行查阅、复制"⟩
theorem rule_eaf6eb99cbef_37 (x : Request) :
    basis check_eaf6eb99cbef_37 x = .entitled ↔ established check_eaf6eb99cbef_37 x :=
  basis_iff check_eaf6eb99cbef_37 x
example : tests check_eaf6eb99cbef_37 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第四十四条（节选）　专项理赔金管理机构代为赔付后，有权依法向负有责任的旅游经营者追偿。
条件权利行使
-/
def check_eaf6eb99cbef_44 : Rule := ⟨.right, some "专项理赔金管理机构代为赔付后", none, "依法向负有责任的旅游经营者追偿"⟩
theorem rule_eaf6eb99cbef_44 (x : Request) :
    basis check_eaf6eb99cbef_44 x = .entitled ↔ established check_eaf6eb99cbef_44 x :=
  basis_iff check_eaf6eb99cbef_44 x
example : tests check_eaf6eb99cbef_44 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第四十九条（节选）　遭受网络欺凌的未成年人及其父母或者其他监护人有权通知网络服务提供者采取删除、屏蔽、断开链接等措施。
主体权利行使
-/
def check_83579ad42747_49 : Rule := ⟨.right, none, some "遭受网络欺凌的未成年人及其父母或者其他监护人", "通知网络服务提供者采取删除、屏蔽、断开链接等措施"⟩
theorem rule_83579ad42747_49 (x : Request) :
    basis check_83579ad42747_49 x = .entitled ↔ established check_83579ad42747_49 x :=
  basis_iff check_83579ad42747_49 x
example : tests check_83579ad42747_49 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第三十六条（节选）　县级以上人民政府或者上级人民政府建设主管部门可以责令收回规划批准文件；
主体许可行为
-/
def check_c1bc5351dba3_36 : Rule := ⟨.may, none, some "县级以上人民政府或者上级人民政府建设主管部门", "责令收回规划批准文件"⟩
theorem rule_c1bc5351dba3_36 (x : Request) :
    basis check_c1bc5351dba3_36 x = .allowed ↔ established check_c1bc5351dba3_36 x :=
  basis_iff check_c1bc5351dba3_36 x
example : tests check_c1bc5351dba3_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第五十三条（节选）　省人民政府林业主管部门可以在国务院林业和草原主管部门确定的主要林木之外确定其他八种以下主要林木。
主体许可行为
-/
def check_061885a49bbc_53 : Rule := ⟨.may, none, some "省人民政府林业主管部门", "在国务院林业和草原主管部门确定的主要林木之外确定其他八种以下主要林木"⟩
theorem rule_061885a49bbc_53 (x : Request) :
    basis check_061885a49bbc_53 x = .allowed ↔ established check_061885a49bbc_53 x :=
  basis_iff check_061885a49bbc_53 x
example : tests check_061885a49bbc_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第十四条（节选）　社会团体可以单独或者联合其他社会团体制定团体标准。
主体许可行为
-/
def check_21da0d8f9015_14 : Rule := ⟨.may, none, some "社会团体", "单独或者联合其他社会团体制定团体标准"⟩
theorem rule_21da0d8f9015_14 (x : Request) :
    basis check_21da0d8f9015_14 x = .allowed ↔ established check_21da0d8f9015_14 x :=
  basis_iff check_21da0d8f9015_14 x
example : tests check_21da0d8f9015_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第十六条（节选）　非企业、社会团体的教育、科研机构等单位制定本单位产品、服务、管理标准的，可以参照企业标准的有关规定执行。
条件许可行为
-/
def check_21da0d8f9015_16 : Rule := ⟨.may, some "非企业、社会团体的教育、科研机构等单位制定本单位产品、服务、管理标准的", none, "参照企业标准的有关规定执行"⟩
theorem rule_21da0d8f9015_16 (x : Request) :
    basis check_21da0d8f9015_16 x = .allowed ↔ established check_21da0d8f9015_16 x :=
  basis_iff check_21da0d8f9015_16 x
example : tests check_21da0d8f9015_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第二十三条（节选）　省、设区的市人民政府标准化主管部门可以委托第三方机构对地方标准进行评估。
主体许可行为
-/
def check_21da0d8f9015_23 : Rule := ⟨.may, none, some "省、设区的市人民政府标准化主管部门", "委托第三方机构对地方标准进行评估"⟩
theorem rule_21da0d8f9015_23 (x : Request) :
    basis check_21da0d8f9015_23 x = .allowed ↔ established check_21da0d8f9015_23 x :=
  basis_iff check_21da0d8f9015_23 x
example : tests check_21da0d8f9015_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第四十一条（节选）　任何单位或者个人有权向标准化主管部门、有关部门举报、投诉违反有关标准化法律、法规规定的行为。
主体权利行使
-/
def check_21da0d8f9015_41 : Rule := ⟨.right, none, some "任何单位或者个人", "向标准化主管部门、有关部门举报、投诉违反有关标准化法律、法规规定的行为"⟩
theorem rule_21da0d8f9015_41 (x : Request) :
    basis check_21da0d8f9015_41 x = .entitled ↔ established check_21da0d8f9015_41 x :=
  basis_iff check_21da0d8f9015_41 x
example : tests check_21da0d8f9015_41 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第二十六条（节选）　教育、劳动和社会保障行政部门可以组织或者委托社会中介组织对民办学校的办学条件、办学水平、财务状况等进行考核评估；
主体许可行为
-/
def check_f367c1328ca0_26 : Rule := ⟨.may, none, some "教育、劳动和社会保障行政部门", "组织或者委托社会中介组织对民办学校的办学条件、办学水平、财务状况等进行考核评估"⟩
theorem rule_f367c1328ca0_26 (x : Request) :
    basis check_f367c1328ca0_26 x = .allowed ↔ established check_f367c1328ca0_26 x :=
  basis_iff check_f367c1328ca0_26 x
example : tests check_f367c1328ca0_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第四十四条（节选）　逾期仍不缴存的，可以申请人民法院强制执行。
条件许可行为
-/
def check_f367c1328ca0_44 : Rule := ⟨.may, some "逾期仍不缴存的", none, "申请人民法院强制执行"⟩
theorem rule_f367c1328ca0_44 (x : Request) :
    basis check_f367c1328ca0_44 x = .allowed ↔ established check_f367c1328ca0_44 x :=
  basis_iff check_f367c1328ca0_44 x
example : tests check_f367c1328ca0_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第四十二条（节选）　民营经济组织及其经营者纠正失信行为、消除不良影响的，有权提出信用修复申请。
条件权利行使
-/
def check_5d38638ae8f6_42 : Rule := ⟨.right, some "民营经济组织及其经营者纠正失信行为、消除不良影响的", none, "提出信用修复申请"⟩
theorem rule_5d38638ae8f6_42 (x : Request) :
    basis check_5d38638ae8f6_42 x = .entitled ↔ established check_5d38638ae8f6_42 x :=
  basis_iff check_5d38638ae8f6_42 x
example : tests check_5d38638ae8f6_42 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第三十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_e4d6dc9cb056_34 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_e4d6dc9cb056_34 (x : Request) :
    basis check_e4d6dc9cb056_34 x = .allowed ↔ established check_e4d6dc9cb056_34 x :=
  basis_iff check_e4d6dc9cb056_34 x
example : tests check_e4d6dc9cb056_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第十一条（节选）　因国家和省重大工程建设项目需要临时使用港口岸线的，可以根据工程立项批复的工期确定使用期限。
条件许可行为
-/
def check_44737141bb83_11 : Rule := ⟨.may, some "因国家和省重大工程建设项目需要临时使用港口岸线的", none, "根据工程立项批复的工期确定使用期限"⟩
theorem rule_44737141bb83_11 (x : Request) :
    basis check_44737141bb83_11 x = .allowed ↔ established check_44737141bb83_11 x :=
  basis_iff check_44737141bb83_11 x
example : tests check_44737141bb83_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第十六条（节选）　生态环境主管部门可以自行或者委托具有相应检验检测机构资质的生态环境监测机构采用比对核查的方式开展自动监测设备现场监督检查。
主体许可行为
-/
def check_323badb83ed1_16 : Rule := ⟨.may, none, some "生态环境主管部门", "自行或者委托具有相应检验检测机构资质的生态环境监测机构采用比对核查的方式开展自动监测设备现场监督检查"⟩
theorem rule_323badb83ed1_16 (x : Request) :
    basis check_323badb83ed1_16 x = .allowed ↔ established check_323badb83ed1_16 x :=
  basis_iff check_323badb83ed1_16 x
example : tests check_323badb83ed1_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第十九条（节选）　任何单位和个人发现自动监测数据违法行为的，有权向生态环境主管部门或者其他负有生态环境保护监督管理职责的部门举报。
条件权利行使
-/
def check_323badb83ed1_19 : Rule := ⟨.right, some "任何单位和个人发现自动监测数据违法行为的", none, "向生态环境主管部门或者其他负有生态环境保护监督管理职责的部门举报"⟩
theorem rule_323badb83ed1_19 (x : Request) :
    basis check_323badb83ed1_19 x = .entitled ↔ established check_323badb83ed1_19 x :=
  basis_iff check_323badb83ed1_19 x
example : tests check_323badb83ed1_19 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第六条（节选）　河道主管机关可以委托河道管理机构或者下一级河道主管机关实施管理。
主体许可行为
-/
def check_228549236539_6 : Rule := ⟨.may, none, some "河道主管机关", "委托河道管理机构或者下一级河道主管机关实施管理"⟩
theorem rule_228549236539_6 (x : Request) :
    basis check_228549236539_6 x = .allowed ↔ established check_228549236539_6 x :=
  basis_iff check_228549236539_6 x
example : tests check_228549236539_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第三十五条（节选）　未采取保护措施或者措施不当的，河道主管机关有权予以制止。
条件权利行使
-/
def check_228549236539_35 : Rule := ⟨.right, some "未采取保护措施或者措施不当的", some "河道主管机关", "予以制止"⟩
theorem rule_228549236539_35 (x : Request) :
    basis check_228549236539_35 x = .entitled ↔ established check_228549236539_35 x :=
  basis_iff check_228549236539_35 x
example : tests check_228549236539_35 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第十五条（节选）　法律援助机构对不属于本机构受理范围的，可以转交有受理权的法律援助机构受理。
条件许可行为
-/
def check_95320414b178_15 : Rule := ⟨.may, some "法律援助机构对不属于本机构受理范围的", none, "转交有受理权的法律援助机构受理"⟩
theorem rule_95320414b178_15 (x : Request) :
    basis check_95320414b178_15 x = .allowed ↔ established check_95320414b178_15 x :=
  basis_iff check_95320414b178_15 x
example : tests check_95320414b178_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第十八条（节选）　确有困难不方便当面递交的，可以采取邮寄、传真等方式提出法律援助申请。
条件许可行为
-/
def check_95320414b178_18 : Rule := ⟨.may, some "确有困难不方便当面递交的", none, "采取邮寄、传真等方式提出法律援助申请"⟩
theorem rule_95320414b178_18 (x : Request) :
    basis check_95320414b178_18 x = .allowed ↔ established check_95320414b178_18 x :=
  basis_iff check_95320414b178_18 x
example : tests check_95320414b178_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第三条（节选）　县级以上人民政府可以根据需要将其他人工湖泊列入湖泊保护名录。
主体许可行为
-/
def check_9fd83f97aa05_3 : Rule := ⟨.may, none, some "县级以上人民政府", "根据需要将其他人工湖泊列入湖泊保护名录"⟩
theorem rule_9fd83f97aa05_3 (x : Request) :
    basis check_9fd83f97aa05_3 x = .allowed ↔ established check_9fd83f97aa05_3 x :=
  basis_iff check_9fd83f97aa05_3 x
example : tests check_9fd83f97aa05_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第四十条（节选）　县级以上人民政府可以聘请社会监督员对人民政府及其有关主管部门以及湖长履行湖泊保护职责情况进行监督和评价。
主体许可行为
-/
def check_9fd83f97aa05_40 : Rule := ⟨.may, none, some "县级以上人民政府", "聘请社会监督员对人民政府及其有关主管部门以及湖长履行湖泊保护职责情况进行监督和评价"⟩
theorem rule_9fd83f97aa05_40 (x : Request) :
    basis check_9fd83f97aa05_40 x = .allowed ↔ established check_9fd83f97aa05_40 x :=
  basis_iff check_9fd83f97aa05_40 x
example : tests check_9fd83f97aa05_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第十三条（节选）　烟草专卖主管部门或者会同有关部门可以在机场、车站、码头、商品交易市场和烟草专卖品存放地依法进行烟草专卖检查。
主体许可行为
-/
def check_e30e448815a4_13 : Rule := ⟨.may, none, some "烟草专卖主管部门或者会同有关部门", "在机场、车站、码头、商品交易市场和烟草专卖品存放地依法进行烟草专卖检查"⟩
theorem rule_e30e448815a4_13 (x : Request) :
    basis check_e30e448815a4_13 x = .allowed ↔ established check_e30e448815a4_13 x :=
  basis_iff check_e30e448815a4_13 x
example : tests check_e30e448815a4_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第十四条（节选）　烟草专卖主管部门查处违反烟草专卖法律、法规案件时，可以查阅、复制与违法活动有关的合同、发票、账册、单据、记录、文件、业务函电和其他资料。
条件许可行为
-/
def check_e30e448815a4_14 : Rule := ⟨.may, some "烟草专卖主管部门查处违反烟草专卖法律、法规案件时", none, "查阅、复制与违法活动有关的合同、发票、账册、单据、记录、文件、业务函电和其他资料"⟩
theorem rule_e30e448815a4_14 (x : Request) :
    basis check_e30e448815a4_14 x = .allowed ↔ established check_e30e448815a4_14 x :=
  basis_iff check_e30e448815a4_14 x
example : tests check_e30e448815a4_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第十九条（节选）　没有罚没收入的，可以按照涉案物品货值金额百分之十以内的标准给予奖励。
条件许可行为
-/
def check_e30e448815a4_19 : Rule := ⟨.may, some "没有罚没收入的", none, "按照涉案物品货值金额百分之十以内的标准给予奖励"⟩
theorem rule_e30e448815a4_19 (x : Request) :
    basis check_e30e448815a4_19 x = .allowed ↔ established check_e30e448815a4_19 x :=
  basis_iff check_e30e448815a4_19 x
example : tests check_e30e448815a4_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第五十三条（节选）　特种设备维护保养单位可以通过签订联保协议等方式委托其他具备应急救援能力的单位提供专业化、社会化的应急救援服务。
主体许可行为
-/
def check_b111b306bc3f_53 : Rule := ⟨.may, none, some "特种设备维护保养单位", "通过签订联保协议等方式委托其他具备应急救援能力的单位提供专业化、社会化的应急救援服务"⟩
theorem rule_b111b306bc3f_53 (x : Request) :
    basis check_b111b306bc3f_53 x = .allowed ↔ established check_b111b306bc3f_53 x :=
  basis_iff check_b111b306bc3f_53 x
example : tests check_b111b306bc3f_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第三十四条（节选）　高等学校可以将学生献血或者参加献血社会实践活动纳入德育学分考核加分。
主体许可行为
-/
def check_4cf6228e3d8f_34 : Rule := ⟨.may, none, some "高等学校", "将学生献血或者参加献血社会实践活动纳入德育学分考核加分"⟩
theorem rule_4cf6228e3d8f_34 (x : Request) :
    basis check_4cf6228e3d8f_34 x = .allowed ↔ established check_4cf6228e3d8f_34 x :=
  basis_iff check_4cf6228e3d8f_34 x
example : tests check_4cf6228e3d8f_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第三十六条（节选）　其配偶、父母、子女、兄弟姐妹、祖父母、曾祖父母、孙子女、外祖父母、外曾祖父母、外孙子女、配偶父母、子女配偶临床用血时，可以合计免费使用一千毫升血液。
条件许可行为
-/
def check_4cf6228e3d8f_36 : Rule := ⟨.may, some "其配偶、父母、子女、兄弟姐妹、祖父母、曾祖父母、孙子女、外祖父母、外曾祖父母、外孙子女、配偶父母、子女配偶临床用血时", none, "合计免费使用一千毫升血液"⟩
theorem rule_4cf6228e3d8f_36 (x : Request) :
    basis check_4cf6228e3d8f_36 x = .allowed ↔ established check_4cf6228e3d8f_36 x :=
  basis_iff check_4cf6228e3d8f_36 x
example : tests check_4cf6228e3d8f_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第五条（节选）　环保部门可以在法定权限范围内委托其所属的环境执法机构实施行政处罚和行政强制措施。
主体许可行为
-/
def check_d9d8aef24565_5 : Rule := ⟨.may, none, some "环保部门", "在法定权限范围内委托其所属的环境执法机构实施行政处罚和行政强制措施"⟩
theorem rule_d9d8aef24565_5 (x : Request) :
    basis check_d9d8aef24565_5 x = .allowed ↔ established check_d9d8aef24565_5 x :=
  basis_iff check_d9d8aef24565_5 x
example : tests check_d9d8aef24565_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第七十二条（节选）　调解不成的，当事人可以向人民法院提起诉讼。
条件许可行为
-/
def check_d9d8aef24565_72 : Rule := ⟨.may, some "调解不成的", some "当事人", "向人民法院提起诉讼"⟩
theorem rule_d9d8aef24565_72 (x : Request) :
    basis check_d9d8aef24565_72 x = .allowed ↔ established check_d9d8aef24565_72 x :=
  basis_iff check_d9d8aef24565_72 x
example : tests check_d9d8aef24565_72 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第四十七条（节选）　县级以上人民政府生活垃圾管理部门可以委托第三方对生活垃圾投放、收集、运输、处理情况进行评估或者社会满意度测评。
主体许可行为
-/
def check_65e1f07e5d9b_47 : Rule := ⟨.may, none, some "县级以上人民政府生活垃圾管理部门", "委托第三方对生活垃圾投放、收集、运输、处理情况进行评估或者社会满意度测评"⟩
theorem rule_65e1f07e5d9b_47 (x : Request) :
    basis check_65e1f07e5d9b_47 x = .allowed ↔ established check_65e1f07e5d9b_47 x :=
  basis_iff check_65e1f07e5d9b_47 x
example : tests check_65e1f07e5d9b_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第五十二条（节选）　设区的市、县（市、区）人民政府生活垃圾管理部门有权对从事投放、收集、运输、处理生活垃圾等活动的单位和其他生产经营者进行现场检查。
主体权利行使
-/
def check_65e1f07e5d9b_52 : Rule := ⟨.right, none, some "设区的市、县（市、区）人民政府生活垃圾管理部门", "对从事投放、收集、运输、处理生活垃圾等活动的单位和其他生产经营者进行现场检查"⟩
theorem rule_65e1f07e5d9b_52 (x : Request) :
    basis check_65e1f07e5d9b_52 x = .entitled ↔ established check_65e1f07e5d9b_52 x :=
  basis_iff check_65e1f07e5d9b_52 x
example : tests check_65e1f07e5d9b_52 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第二十六条（节选）　当事人可以自行协商和解；
主体许可行为
-/
def check_0c592052d1b8_26 : Rule := ⟨.may, none, some "当事人", "自行协商和解"⟩
theorem rule_0c592052d1b8_26 (x : Request) :
    basis check_0c592052d1b8_26 x = .allowed ↔ established check_0c592052d1b8_26 x :=
  basis_iff check_0c592052d1b8_26 x
example : tests check_0c592052d1b8_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第三十七条（节选）　当事人在人民调解、行政调解等调解过程中就全部或者部分争议事项达成协议的，调解组织可以依法制作调解协议或者调解书。
条件许可行为
-/
def check_0c592052d1b8_37 : Rule := ⟨.may, some "当事人在人民调解、行政调解等调解过程中就全部或者部分争议事项达成协议的", some "调解组织", "依法制作调解协议或者调解书"⟩
theorem rule_0c592052d1b8_37 (x : Request) :
    basis check_0c592052d1b8_37 x = .allowed ↔ established check_0c592052d1b8_37 x :=
  basis_iff check_0c592052d1b8_37 x
example : tests check_0c592052d1b8_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第三十九条（节选）　和解协议、调解协议具有给付内容的，当事人可以共同向公证机构申请办理具有强制执第五十四条行效力的债权文书公证。
条件许可行为
-/
def check_0c592052d1b8_39 : Rule := ⟨.may, some "和解协议、调解协议具有给付内容的", some "当事人", "共同向公证机构申请办理具有强制执第五十四条行效力的债权文书公证"⟩
theorem rule_0c592052d1b8_39 (x : Request) :
    basis check_0c592052d1b8_39 x = .allowed ↔ established check_0c592052d1b8_39 x :=
  basis_iff check_0c592052d1b8_39 x
example : tests check_0c592052d1b8_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第四十八条（节选）　社区康复人员拒绝接受社区康复或者严重违反社区康复协议的，公安机关可以责令其接受社区戒毒。
条件许可行为
-/
def check_e7b1b9dea823_48 : Rule := ⟨.may, some "社区康复人员拒绝接受社区康复或者严重违反社区康复协议的", some "公安机关", "责令其接受社区戒毒"⟩
theorem rule_e7b1b9dea823_48 (x : Request) :
    basis check_e7b1b9dea823_48 x = .allowed ↔ established check_e7b1b9dea823_48 x :=
  basis_iff check_e7b1b9dea823_48 x
example : tests check_e7b1b9dea823_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第二十条（节选）　有关部门可以向社会公布相关物资、物品的储备指南和建议清单。
主体许可行为
-/
def check_1732def05704_20 : Rule := ⟨.may, none, some "有关部门", "向社会公布相关物资、物品的储备指南和建议清单"⟩
theorem rule_1732def05704_20 (x : Request) :
    basis check_1732def05704_20 x = .allowed ↔ established check_1732def05704_20 x :=
  basis_iff check_1732def05704_20 x
example : tests check_1732def05704_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第二十五条（节选）　一般、较大的突发事件经研判可能演化为较大、重大、特别重大的突发事件的，上级人民政府可以提级组织指挥应对。
条件许可行为
-/
def check_1732def05704_25 : Rule := ⟨.may, some "一般、较大的突发事件经研判可能演化为较大、重大、特别重大的突发事件的", some "上级人民政府", "提级组织指挥应对"⟩
theorem rule_1732def05704_25 (x : Request) :
    basis check_1732def05704_25 x = .allowed ↔ established check_1732def05704_25 x :=
  basis_iff check_1732def05704_25 x
example : tests check_1732def05704_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第十七条（节选）　本省的国家机关、政党、群团组织、企业事业单位、其他组织和公民可以向省人民代表大会及其常务委员会提出立法建议项目。
主体许可行为
-/
def check_797d3d25c0f4_17 : Rule := ⟨.may, none, some "本省的国家机关、政党、群团组织、企业事业单位、其他组织和公民", "向省人民代表大会及其常务委员会提出立法建议项目"⟩
theorem rule_797d3d25c0f4_17 (x : Request) :
    basis check_797d3d25c0f4_17 x = .allowed ↔ established check_797d3d25c0f4_17 x :=
  basis_iff check_797d3d25c0f4_17 x
example : tests check_797d3d25c0f4_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
