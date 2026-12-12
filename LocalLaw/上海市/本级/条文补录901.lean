import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第二十二条（节选）　承包农民集体所有的农用地或者国家所有依法由农民集体使用的农用地的，当事人可以申请土地承包经营权登记。
条件许可行为
-/
def check_bf55877ae53a_22 : Rule := ⟨.may, some "承包农民集体所有的农用地或者国家所有依法由农民集体使用的农用地的", some "当事人", "申请土地承包经营权登记"⟩
theorem rule_bf55877ae53a_22 (x : Request) :
    basis check_bf55877ae53a_22 x = .allowed ↔ established check_bf55877ae53a_22 x :=
  basis_iff check_bf55877ae53a_22 x
example : tests check_bf55877ae53a_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第二十五条（节选）　依法利用宅基地新建住房及其附属设施的，可以持有批准权的人民政府批准用地的文件等权属来源材料、宅基地建房批准文件、房屋竣工材料、确定户代表和户成员的材料、不动产权籍调查报告以及其他必要材料申请首次登记。
条件许可行为
-/
def check_bf55877ae53a_25 : Rule := ⟨.may, some "依法利用宅基地新建住房及其附属设施的", none, "持有批准权的人民政府批准用地的文件等权属来源材料、宅基地建房批准文件、房屋竣工材料、确定户代表和户成员的材料、不动产权籍调查报告以及其他必要材料申请首次登记"⟩
theorem rule_bf55877ae53a_25 (x : Request) :
    basis check_bf55877ae53a_25 x = .allowed ↔ established check_bf55877ae53a_25 x :=
  basis_iff check_bf55877ae53a_25 x
example : tests check_bf55877ae53a_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第三十二条（节选）　新建商品房或者存量房交易合同网上签约后，当事人可以申请预告登记。
条件许可行为
-/
def check_bf55877ae53a_32 : Rule := ⟨.may, some "新建商品房或者存量房交易合同网上签约后", some "当事人", "申请预告登记"⟩
theorem rule_bf55877ae53a_32 (x : Request) :
    basis check_bf55877ae53a_32 x = .allowed ↔ established check_bf55877ae53a_32 x :=
  basis_iff check_bf55877ae53a_32 x
example : tests check_bf55877ae53a_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第三十九条（节选）　不动产登记机构赔偿后，可以向造成登记错误的人追偿。
条件许可行为
-/
def check_bf55877ae53a_39 : Rule := ⟨.may, some "不动产登记机构赔偿后", none, "向造成登记错误的人追偿"⟩
theorem rule_bf55877ae53a_39 (x : Request) :
    basis check_bf55877ae53a_39 x = .allowed ↔ established check_bf55877ae53a_39 x :=
  basis_iff check_bf55877ae53a_39 x
example : tests check_bf55877ae53a_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第四十一条（节选）　旧住房综合改造符合规划要求并且已经竣工的，可以依法办理不动产登记。
条件许可行为
-/
def check_bf55877ae53a_41 : Rule := ⟨.may, some "旧住房综合改造符合规划要求并且已经竣工的", none, "依法办理不动产登记"⟩
theorem rule_bf55877ae53a_41 (x : Request) :
    basis check_bf55877ae53a_41 x = .allowed ↔ established check_bf55877ae53a_41 x :=
  basis_iff check_bf55877ae53a_41 x
example : tests check_bf55877ae53a_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第六条（节选）　任何单位或者个人有权向专利管理部门或者其他有关部门举报专利违法行为。
主体权利行使
-/
def check_2bfa62861a85_6 : Rule := ⟨.right, none, some "任何单位或者个人", "向专利管理部门或者其他有关部门举报专利违法行为"⟩
theorem rule_2bfa62861a85_6 (x : Request) :
    basis check_2bfa62861a85_6 x = .entitled ↔ established check_2bfa62861a85_6 x :=
  basis_iff check_2bfa62861a85_6 x
example : tests check_2bfa62861a85_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第十二条（节选）　会展的举办者发现有假冒他人专利或者冒充专利行为的，有权向专利管理部门举报。
条件权利行使
-/
def check_2bfa62861a85_12 : Rule := ⟨.right, some "会展的举办者发现有假冒他人专利或者冒充专利行为的", none, "向专利管理部门举报"⟩
theorem rule_2bfa62861a85_12 (x : Request) :
    basis check_2bfa62861a85_12 x = .entitled ↔ established check_2bfa62861a85_12 x :=
  basis_iff check_2bfa62861a85_12 x
example : tests check_2bfa62861a85_12 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第二十一条（节选）　市知识产权局处理专利侵权纠纷时，可以根据双方当事人的意愿先行调解。
条件许可行为
-/
def check_2bfa62861a85_21 : Rule := ⟨.may, some "市知识产权局处理专利侵权纠纷时", none, "根据双方当事人的意愿先行调解"⟩
theorem rule_2bfa62861a85_21 (x : Request) :
    basis check_2bfa62861a85_21 x = .allowed ↔ established check_2bfa62861a85_21 x :=
  basis_iff check_2bfa62861a85_21 x
example : tests check_2bfa62861a85_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第二十八条（节选）　任何单位或者个人发现危害中华鲟的违法行为的，可以向市和相关区渔业行政主管部门投诉举报。
条件许可行为
-/
def check_33c7f98e845e_28 : Rule := ⟨.may, some "任何单位或者个人发现危害中华鲟的违法行为的", none, "向市和相关区渔业行政主管部门投诉举报"⟩
theorem rule_33c7f98e845e_28 (x : Request) :
    basis check_33c7f98e845e_28 x = .allowed ↔ established check_33c7f98e845e_28 x :=
  basis_iff check_33c7f98e845e_28 x
example : tests check_33c7f98e845e_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第四十八条（节选）　因产品质量发生民事纠纷时，当事人可以通过协商或者调解解决。
条件许可行为
-/
def check_2515c7d45b79_48 : Rule := ⟨.may, some "因产品质量发生民事纠纷时", some "当事人", "通过协商或者调解解决"⟩
theorem rule_2515c7d45b79_48 (x : Request) :
    basis check_2515c7d45b79_48 x = .allowed ↔ established check_2515c7d45b79_48 x :=
  basis_iff check_2515c7d45b79_48 x
example : tests check_2515c7d45b79_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第二十三条（节选）　专门委员会举行会议时，可以根据需要邀请市人民代表大会代表、有关部门负责人或者相关人员列席会议。
条件许可行为
-/
def check_67e45eb19923_23 : Rule := ⟨.may, some "专门委员会举行会议时", none, "根据需要邀请市人民代表大会代表、有关部门负责人或者相关人员列席会议"⟩
theorem rule_67e45eb19923_23 (x : Request) :
    basis check_67e45eb19923_23 x = .allowed ↔ established check_67e45eb19923_23 x :=
  basis_iff check_67e45eb19923_23 x
example : tests check_67e45eb19923_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第十条（节选）　代表在市人民代表大会会议期间要求撤回所提建议、批评和意见的，可以向大会秘书处书面提出；
条件许可行为
-/
def check_51bcb0cf8e0a_10 : Rule := ⟨.may, some "代表在市人民代表大会会议期间要求撤回所提建议、批评和意见的", none, "向大会秘书处书面提出"⟩
theorem rule_51bcb0cf8e0a_10 (x : Request) :
    basis check_51bcb0cf8e0a_10 x = .allowed ↔ established check_51bcb0cf8e0a_10 x :=
  basis_iff check_51bcb0cf8e0a_10 x
example : tests check_51bcb0cf8e0a_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第十三条（节选）　代表可以对承办单位的确定提出建议。
主体许可行为
-/
def check_51bcb0cf8e0a_13 : Rule := ⟨.may, none, some "代表", "对承办单位的确定提出建议"⟩
theorem rule_51bcb0cf8e0a_13 (x : Request) :
    basis check_51bcb0cf8e0a_13 x = .allowed ↔ established check_51bcb0cf8e0a_13 x :=
  basis_iff check_51bcb0cf8e0a_13 x
example : tests check_51bcb0cf8e0a_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第十七条（节选）　主要负责人因故不能到会的，可以委托其他负责人汇报。
条件许可行为
-/
def check_b6d160302ee2_17 : Rule := ⟨.may, some "主要负责人因故不能到会的", none, "委托其他负责人汇报"⟩
theorem rule_b6d160302ee2_17 (x : Request) :
    basis check_b6d160302ee2_17 x = .allowed ↔ established check_b6d160302ee2_17 x :=
  basis_iff check_b6d160302ee2_17 x
example : tests check_b6d160302ee2_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第二十七条（节选）　在市人民代表大会闭会期间，市人大常委会可以决定撤销个别副市长的职务；
条件许可行为
-/
def check_01c31fa0278a_27 : Rule := ⟨.may, some "在市人民代表大会闭会期间", some "市人大常委会", "决定撤销个别副市长的职务"⟩
theorem rule_01c31fa0278a_27 (x : Request) :
    basis check_01c31fa0278a_27 x = .allowed ↔ established check_01c31fa0278a_27 x :=
  basis_iff check_01c31fa0278a_27 x
example : tests check_01c31fa0278a_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第二十七条（节选）　遇有重要问题和重要情况的，法工委、有关委员会可以共同研究和协商；
条件许可行为
-/
def check_5b5b877011dc_27 : Rule := ⟨.may, some "遇有重要问题和重要情况的", some "法工委、有关委员会", "共同研究和协商"⟩
theorem rule_5b5b877011dc_27 (x : Request) :
    basis check_5b5b877011dc_27 x = .allowed ↔ established check_5b5b877011dc_27 x :=
  basis_iff check_5b5b877011dc_27 x
example : tests check_5b5b877011dc_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第五条（节选）　市人民政府、市高级人民法院、市人民检察院可以向市人大常委会提出有关重大事项的报告。
主体许可行为
-/
def check_d5224918ca12_5 : Rule := ⟨.may, none, some "市人民政府、市高级人民法院、市人民检察院", "向市人大常委会提出有关重大事项的报告"⟩
theorem rule_d5224918ca12_5 (x : Request) :
    basis check_d5224918ca12_5 x = .allowed ↔ established check_d5224918ca12_5 x :=
  basis_iff check_d5224918ca12_5 x
example : tests check_d5224918ca12_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第四十七条（节选）　不同选举单位选出的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_7de648ef3620_47 : Rule := ⟨.may, none, some "不同选举单位选出的代表", "酝酿、联合提出候选人"⟩
theorem rule_7de648ef3620_47 (x : Request) :
    basis check_7de648ef3620_47 x = .allowed ↔ established check_7de648ef3620_47 x :=
  basis_iff check_7de648ef3620_47 x
example : tests check_7de648ef3620_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第六十七条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_7de648ef3620_67 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_7de648ef3620_67 (x : Request) :
    basis check_7de648ef3620_67 x = .allowed ↔ established check_7de648ef3620_67 x :=
  basis_iff check_7de648ef3620_67 x
example : tests check_7de648ef3620_67 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第二十九条（节选）　消费者有权获得商品或者服务价格的真实情况；
主体权利行使
-/
def check_af5ba4684db7_29 : Rule := ⟨.right, none, some "消费者", "获得商品或者服务价格的真实情况"⟩
theorem rule_af5ba4684db7_29 (x : Request) :
    basis check_af5ba4684db7_29 x = .entitled ↔ established check_af5ba4684db7_29 x :=
  basis_iff check_af5ba4684db7_29 x
example : tests check_af5ba4684db7_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第九十二条（节选）　市、区人民政府及有关行政管理部门可以邀请人大代表、政协委员、专家学者、行业协会代表、商会代表、专业服务业人员代表、企业代表和群众代表等担任社会监督员。
主体许可行为
-/
def check_9f983cac7d49_92 : Rule := ⟨.may, none, some "市、区人民政府及有关行政管理部门", "邀请人大代表、政协委员、专家学者、行业协会代表、商会代表、专业服务业人员代表、企业代表和群众代表等担任社会监督员"⟩
theorem rule_9f983cac7d49_92 (x : Request) :
    basis check_9f983cac7d49_92 x = .allowed ↔ established check_9f983cac7d49_92 x :=
  basis_iff check_9f983cac7d49_92 x
example : tests check_9f983cac7d49_92 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第六十二条（节选）　停车位满足业主需要后仍有空余的，可以临时按月出租给物业管理区域外的单位、个人。
条件许可行为
-/
def check_8951bc663b8b_62 : Rule := ⟨.may, some "停车位满足业主需要后仍有空余的", none, "临时按月出租给物业管理区域外的单位、个人"⟩
theorem rule_8951bc663b8b_62 (x : Request) :
    basis check_8951bc663b8b_62 x = .allowed ↔ established check_8951bc663b8b_62 x :=
  basis_iff check_8951bc663b8b_62 x
example : tests check_8951bc663b8b_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第七十一条（节选）　仅涉及部分共用部分的，可以提交涉及共用部分的业主依法讨论通过。
条件许可行为
-/
def check_8951bc663b8b_71 : Rule := ⟨.may, some "仅涉及部分共用部分的", none, "提交涉及共用部分的业主依法讨论通过"⟩
theorem rule_8951bc663b8b_71 (x : Request) :
    basis check_8951bc663b8b_71 x = .allowed ↔ established check_8951bc663b8b_71 x :=
  basis_iff check_8951bc663b8b_71 x
example : tests check_8951bc663b8b_71 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第二十五条（节选）　中小企业建立的技术研究开发机构、设计机构等被国家或者本市认定为工程技术研究中心、企业技术中心或者企业设计中心的，可以享受国家和本市规定的税收、财政资金支持等政策。
条件许可行为
-/
def check_475433db1909_25 : Rule := ⟨.may, some "中小企业建立的技术研究开发机构、设计机构等被国家或者本市认定为工程技术研究中心、企业技术中心或者企业设计中心的", none, "享受国家和本市规定的税收、财政资金支持等政策"⟩
theorem rule_475433db1909_25 (x : Request) :
    basis check_475433db1909_25 x = .allowed ↔ established check_475433db1909_25 x :=
  basis_iff check_475433db1909_25 x
example : tests check_475433db1909_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第四十四条（节选）　对行政机关作出的具体行政行为不服的，中小企业可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_475433db1909_44 : Rule := ⟨.may, some "对行政机关作出的具体行政行为不服的", some "中小企业", "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_475433db1909_44 (x : Request) :
    basis check_475433db1909_44 x = .allowed ↔ established check_475433db1909_44 x :=
  basis_iff check_475433db1909_44 x
example : tests check_475433db1909_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第二十五条（节选）　矛盾纠纷涉及人数较多、影响较大、可能影响社会稳定的，行政机关可以依法主动进行调解。
条件许可行为
-/
def check_6fc2556db1f8_25 : Rule := ⟨.may, some "矛盾纠纷涉及人数较多、影响较大、可能影响社会稳定的", some "行政机关", "依法主动进行调解"⟩
theorem rule_6fc2556db1f8_25 (x : Request) :
    basis check_6fc2556db1f8_25 x = .allowed ↔ established check_6fc2556db1f8_25 x :=
  basis_iff check_6fc2556db1f8_25 x
example : tests check_6fc2556db1f8_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第二十九条（节选）　当事人不愿调解、调解不成或者达成调解协议后不履行的，可以依法向劳动争议仲裁委员会申请仲裁。
条件许可行为
-/
def check_6fc2556db1f8_29 : Rule := ⟨.may, some "当事人不愿调解、调解不成或者达成调解协议后不履行的", none, "依法向劳动争议仲裁委员会申请仲裁"⟩
theorem rule_6fc2556db1f8_29 (x : Request) :
    basis check_6fc2556db1f8_29 x = .allowed ↔ established check_6fc2556db1f8_29 x :=
  basis_iff check_6fc2556db1f8_29 x
example : tests check_6fc2556db1f8_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第三十条（节选）　当事人和解、调解不成或者不愿和解、调解的，可以向农村土地承包仲裁委员会申请仲裁。
条件许可行为
-/
def check_6fc2556db1f8_30 : Rule := ⟨.may, some "当事人和解、调解不成或者不愿和解、调解的", none, "向农村土地承包仲裁委员会申请仲裁"⟩
theorem rule_6fc2556db1f8_30 (x : Request) :
    basis check_6fc2556db1f8_30 x = .allowed ↔ established check_6fc2556db1f8_30 x :=
  basis_iff check_6fc2556db1f8_30 x
example : tests check_6fc2556db1f8_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第三十九条（节选）　自然人、法人或者非法人组织认为行政机关的具体行政行为侵犯其合法权益的，可以向行政复议机关提出行政复议申请。
条件许可行为
-/
def check_6fc2556db1f8_39 : Rule := ⟨.may, some "自然人、法人或者非法人组织认为行政机关的具体行政行为侵犯其合法权益的", none, "向行政复议机关提出行政复议申请"⟩
theorem rule_6fc2556db1f8_39 (x : Request) :
    basis check_6fc2556db1f8_39 x = .allowed ↔ established check_6fc2556db1f8_39 x :=
  basis_iff check_6fc2556db1f8_39 x
example : tests check_6fc2556db1f8_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第十六条（节选）　管理单位可以委托专业机构为大型科学仪器设施共享提供专业服务。
主体许可行为
-/
def check_3530722c2e52_16 : Rule := ⟨.may, none, some "管理单位", "委托专业机构为大型科学仪器设施共享提供专业服务"⟩
theorem rule_3530722c2e52_16 (x : Request) :
    basis check_3530722c2e52_16 x = .allowed ↔ established check_3530722c2e52_16 x :=
  basis_iff check_3530722c2e52_16 x
example : tests check_3530722c2e52_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第十九条（节选）　征得消费者同意的，可以以电子化形式出具。
条件许可行为
-/
def check_22cbefb63cac_19 : Rule := ⟨.may, some "征得消费者同意的", none, "以电子化形式出具"⟩
theorem rule_22cbefb63cac_19 (x : Request) :
    basis check_22cbefb63cac_19 x = .allowed ↔ established check_22cbefb63cac_19 x :=
  basis_iff check_22cbefb63cac_19 x
example : tests check_22cbefb63cac_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第三十八条（节选）　符合条件的企业在办理资本项目外汇收入及其结汇所得人民币资金的境内支付时，可以凭专门凭证直接在本市辖区内符合条件的银行办理。
条件许可行为
-/
def check_303415c401bf_38 : Rule := ⟨.may, some "符合条件的企业在办理资本项目外汇收入及其结汇所得人民币资金的境内支付时", none, "凭专门凭证直接在本市辖区内符合条件的银行办理"⟩
theorem rule_303415c401bf_38 (x : Request) :
    basis check_303415c401bf_38 x = .allowed ↔ established check_303415c401bf_38 x :=
  basis_iff check_303415c401bf_38 x
example : tests check_303415c401bf_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第二十七条（节选）　各区人民政府可以结合实际设立有独立馆舍的少年儿童图书馆。
主体许可行为
-/
def check_c502f98652d6_27 : Rule := ⟨.may, none, some "各区人民政府", "结合实际设立有独立馆舍的少年儿童图书馆"⟩
theorem rule_c502f98652d6_27 (x : Request) :
    basis check_c502f98652d6_27 x = .allowed ↔ established check_c502f98652d6_27 x :=
  basis_iff check_c502f98652d6_27 x
example : tests check_c502f98652d6_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第七条（节选）　市或者区人民政府可以通过接受捐赠、资助和社会集资等渠道筹集公园建设、养护、管理经费。
主体许可行为
-/
def check_90f9289fdf52_7 : Rule := ⟨.may, none, some "市或者区人民政府", "通过接受捐赠、资助和社会集资等渠道筹集公园建设、养护、管理经费"⟩
theorem rule_90f9289fdf52_7 (x : Request) :
    basis check_90f9289fdf52_7 x = .allowed ↔ established check_90f9289fdf52_7 x :=
  basis_iff check_90f9289fdf52_7 x
example : tests check_90f9289fdf52_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第三十九条（节选）　公安机关依法承担赔偿责任后，有权向故意或者有重大过失的辅警进行追偿。
条件权利行使
-/
def check_69c4d6e20a33_39 : Rule := ⟨.right, some "公安机关依法承担赔偿责任后", none, "向故意或者有重大过失的辅警进行追偿"⟩
theorem rule_69c4d6e20a33_39 (x : Request) :
    basis check_69c4d6e20a33_39 x = .entitled ↔ established check_69c4d6e20a33_39 x :=
  basis_iff check_69c4d6e20a33_39 x
example : tests check_69c4d6e20a33_39 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第十四条（节选）　公路建设确需征收房屋、土地的，可以依法征收。
条件许可行为
-/
def check_a738fb39af4d_14 : Rule := ⟨.may, some "公路建设确需征收房屋、土地的", none, "依法征收"⟩
theorem rule_a738fb39af4d_14 (x : Request) :
    basis check_a738fb39af4d_14 x = .allowed ↔ established check_a738fb39af4d_14 x :=
  basis_iff check_a738fb39af4d_14 x
example : tests check_a738fb39af4d_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第四十六条（节选）　对违法超限运输的，市、区交通行政管理部门有权要求当事人提供超限运输货物源头信息；
条件权利行使
-/
def check_a738fb39af4d_46 : Rule := ⟨.right, some "对违法超限运输的", some "市、区交通行政管理部门", "要求当事人提供超限运输货物源头信息"⟩
theorem rule_a738fb39af4d_46 (x : Request) :
    basis check_a738fb39af4d_46 x = .entitled ↔ established check_a738fb39af4d_46 x :=
  basis_iff check_a738fb39af4d_46 x
example : tests check_a738fb39af4d_46 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第三十一条（节选）　任何单位和个人有权对违法养犬行为进行批评、劝阻、举报、投诉。
主体权利行使
-/
def check_bd4abe27c286_31 : Rule := ⟨.right, none, some "任何单位和个人", "对违法养犬行为进行批评、劝阻、举报、投诉"⟩
theorem rule_bd4abe27c286_31 (x : Request) :
    basis check_bd4abe27c286_31 x = .entitled ↔ established check_bd4abe27c286_31 x :=
  basis_iff check_bd4abe27c286_31 x
example : tests check_bd4abe27c286_31 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第八十六条（节选）　养老服务机构投保责任保险的，可以获得相应的补贴。
条件许可行为
-/
def check_47edc0560861_86 : Rule := ⟨.may, some "养老服务机构投保责任保险的", none, "获得相应的补贴"⟩
theorem rule_47edc0560861_86 (x : Request) :
    basis check_47edc0560861_86 x = .allowed ↔ established check_47edc0560861_86 x :=
  basis_iff check_47edc0560861_86 x
example : tests check_47edc0560861_86 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第四十条（节选）　农村集体经济组织及相关人员对市、区农业农村部门或者乡镇人民政府的行政行为不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_9bb66f7a66d1_40 : Rule := ⟨.may, some "农村集体经济组织及相关人员对市、区农业农村部门或者乡镇人民政府的行政行为不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_9bb66f7a66d1_40 (x : Request) :
    basis check_9bb66f7a66d1_40 x = .allowed ↔ established check_9bb66f7a66d1_40 x :=
  basis_iff check_9bb66f7a66d1_40 x
example : tests check_9bb66f7a66d1_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第四十九条（节选）　情节严重的，可以责令其暂停营业十五天以下。
条件许可行为
-/
def check_b73823c17155_49 : Rule := ⟨.may, some "情节严重的", none, "责令其暂停营业十五天以下"⟩
theorem rule_b73823c17155_49 (x : Request) :
    basis check_b73823c17155_49 x = .allowed ↔ established check_b73823c17155_49 x :=
  basis_iff check_b73823c17155_49 x
example : tests check_b73823c17155_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第八十一条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_46784262d050_81 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者法规中有关规定进行立法后评估"⟩
theorem rule_46784262d050_81 (x : Request) :
    basis check_46784262d050_81 x = .allowed ↔ established check_46784262d050_81 x :=
  basis_iff check_46784262d050_81 x
example : tests check_46784262d050_81 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第十四条（节选）　劳动合同当事人可以对由用人单位出资招用、培训或者提供其他特殊待遇的劳动者的服务期作出约定。
主体许可行为
-/
def check_0c5515efa38c_14 : Rule := ⟨.may, none, some "劳动合同当事人", "对由用人单位出资招用、培训或者提供其他特殊待遇的劳动者的服务期作出约定"⟩
theorem rule_0c5515efa38c_14 (x : Request) :
    basis check_0c5515efa38c_14 x = .allowed ↔ established check_0c5515efa38c_14 x :=
  basis_iff check_0c5515efa38c_14 x
example : tests check_0c5515efa38c_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第四十九条（节选）　非全日制劳动合同当事人可以对劳动时间、工作内容、劳动报酬及支付形式、保守用人单位商业秘密等内容进行约定。
主体许可行为
-/
def check_0c5515efa38c_49 : Rule := ⟨.may, none, some "非全日制劳动合同当事人", "对劳动时间、工作内容、劳动报酬及支付形式、保守用人单位商业秘密等内容进行约定"⟩
theorem rule_0c5515efa38c_49 (x : Request) :
    basis check_0c5515efa38c_49 x = .allowed ↔ established check_0c5515efa38c_49 x :=
  basis_iff check_0c5515efa38c_49 x
example : tests check_0c5515efa38c_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第十六条（节选）　区人大常委会认为必要的，可以对相关工作报告作出决议或者将有关问题列入区人大常委会的监督工作计划。
条件许可行为
-/
def check_6922a75821e5_16 : Rule := ⟨.may, some "区人大常委会认为必要的", none, "对相关工作报告作出决议或者将有关问题列入区人大常委会的监督工作计划"⟩
theorem rule_6922a75821e5_16 (x : Request) :
    basis check_6922a75821e5_16 x = .allowed ↔ established check_6922a75821e5_16 x :=
  basis_iff check_6922a75821e5_16 x
example : tests check_6922a75821e5_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第十五条（节选）　用人单位和职工按照规定缴纳职工基本医疗保险费的，职工可以享受基本医疗保险待遇；
条件许可行为
-/
def check_ce5b2d44e722_15 : Rule := ⟨.may, some "用人单位和职工按照规定缴纳职工基本医疗保险费的", some "职工", "享受基本医疗保险待遇"⟩
theorem rule_ce5b2d44e722_15 (x : Request) :
    basis check_ce5b2d44e722_15 x = .allowed ↔ established check_ce5b2d44e722_15 x :=
  basis_iff check_ce5b2d44e722_15 x
example : tests check_ce5b2d44e722_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第十六条（节选）　未达到规定年限的，可以缴费至规定年限后享受退休人员基本医疗保险待遇。
条件许可行为
-/
def check_ce5b2d44e722_16 : Rule := ⟨.may, some "未达到规定年限的", none, "缴费至规定年限后享受退休人员基本医疗保险待遇"⟩
theorem rule_ce5b2d44e722_16 (x : Request) :
    basis check_ce5b2d44e722_16 x = .allowed ↔ established check_ce5b2d44e722_16 x :=
  basis_iff check_ce5b2d44e722_16 x
example : tests check_ce5b2d44e722_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第十八条（节选）　城乡居民基本医疗保险、职工基本医疗保险的参保人员可以申请按照规定享受城乡居民大病保险、职工大额医疗费用补助。
主体许可行为
-/
def check_ce5b2d44e722_18 : Rule := ⟨.may, none, some "城乡居民基本医疗保险、职工基本医疗保险的参保人员", "申请按照规定享受城乡居民大病保险、职工大额医疗费用补助"⟩
theorem rule_ce5b2d44e722_18 (x : Request) :
    basis check_ce5b2d44e722_18 x = .allowed ↔ established check_ce5b2d44e722_18 x :=
  basis_iff check_ce5b2d44e722_18 x
example : tests check_ce5b2d44e722_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第二十四条（节选）　职工基本医疗保险参保人员可以使用医保个人账户历年结余资金为本人以及近亲属购买符合条件的商业健康保险产品。
主体许可行为
-/
def check_ce5b2d44e722_24 : Rule := ⟨.may, none, some "职工基本医疗保险参保人员", "使用医保个人账户历年结余资金为本人以及近亲属购买符合条件的商业健康保险产品"⟩
theorem rule_ce5b2d44e722_24 (x : Request) :
    basis check_ce5b2d44e722_24 x = .allowed ↔ established check_ce5b2d44e722_24 x :=
  basis_iff check_ce5b2d44e722_24 x
example : tests check_ce5b2d44e722_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第五十条（节选）　参保人员的医保电子诊疗数据经本人授权后，可以用于商业健康保险产品理赔。
条件许可行为
-/
def check_ce5b2d44e722_50 : Rule := ⟨.may, some "参保人员的医保电子诊疗数据经本人授权后", none, "用于商业健康保险产品理赔"⟩
theorem rule_ce5b2d44e722_50 (x : Request) :
    basis check_ce5b2d44e722_50 x = .allowed ↔ established check_ce5b2d44e722_50 x :=
  basis_iff check_ce5b2d44e722_50 x
example : tests check_ce5b2d44e722_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第五十九条（节选）　医疗保障部门可以聘请社会监督员参与医疗保障基金监督工作。
主体许可行为
-/
def check_ce5b2d44e722_59 : Rule := ⟨.may, none, some "医疗保障部门", "聘请社会监督员参与医疗保障基金监督工作"⟩
theorem rule_ce5b2d44e722_59 (x : Request) :
    basis check_ce5b2d44e722_59 x = .allowed ↔ established check_ce5b2d44e722_59 x :=
  basis_iff check_ce5b2d44e722_59 x
example : tests check_ce5b2d44e722_59 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第十三条（节选）　达到法定领取条件时，可以按照国家和本市规定享受相应的养老保险待遇。
条件许可行为
-/
def check_16b1c498444e_13 : Rule := ⟨.may, some "达到法定领取条件时", none, "按照国家和本市规定享受相应的养老保险待遇"⟩
theorem rule_16b1c498444e_13 (x : Request) :
    basis check_16b1c498444e_13 x = .allowed ↔ established check_16b1c498444e_13 x :=
  basis_iff check_16b1c498444e_13 x
example : tests check_16b1c498444e_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第八条（节选）　消费者权益保护委员会提起公益诉讼的，人民检察院可以支持起诉。
条件许可行为
-/
def check_99fe222c87bb_8 : Rule := ⟨.may, some "消费者权益保护委员会提起公益诉讼的", some "人民检察院", "支持起诉"⟩
theorem rule_99fe222c87bb_8 (x : Request) :
    basis check_99fe222c87bb_8 x = .allowed ↔ established check_99fe222c87bb_8 x :=
  basis_iff check_99fe222c87bb_8 x
example : tests check_99fe222c87bb_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第二十六条（节选）　被侵害的经营者合法权益受到不正当竞争行为损害的，可以向人民法院提起诉讼。
条件许可行为
-/
def check_e8af45c92c0a_26 : Rule := ⟨.may, some "被侵害的经营者合法权益受到不正当竞争行为损害的", none, "向人民法院提起诉讼"⟩
theorem rule_e8af45c92c0a_26 (x : Request) :
    basis check_e8af45c92c0a_26 x = .allowed ↔ established check_e8af45c92c0a_26 x :=
  basis_iff check_e8af45c92c0a_26 x
example : tests check_e8af45c92c0a_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第十九条（节选）　单位和个人自主采购绿色技术和产品的，可以按照国家和本市规定享受相关优惠政策。
条件许可行为
-/
def check_0805a830aefd_19 : Rule := ⟨.may, some "单位和个人自主采购绿色技术和产品的", none, "按照国家和本市规定享受相关优惠政策"⟩
theorem rule_0805a830aefd_19 (x : Request) :
    basis check_0805a830aefd_19 x = .allowed ↔ established check_0805a830aefd_19 x :=
  basis_iff check_0805a830aefd_19 x
example : tests check_0805a830aefd_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第十七条（节选）　捐资、认养古树、名木和古树后续资源的单位和个人可以在古树、名木和古树后续资源标牌中享有一定期限的署名权。
主体许可行为
-/
def check_494cf19965a3_17 : Rule := ⟨.may, none, some "捐资、认养古树、名木和古树后续资源的单位和个人", "在古树、名木和古树后续资源标牌中享有一定期限的署名权"⟩
theorem rule_494cf19965a3_17 (x : Request) :
    basis check_494cf19965a3_17 x = .allowed ↔ established check_494cf19965a3_17 x :=
  basis_iff check_494cf19965a3_17 x
example : tests check_494cf19965a3_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第二十五条（节选）　办案机关对司法鉴定机构作出的司法鉴定人是否回避决定有异议的，可以撤销司法鉴定委托。
条件许可行为
-/
def check_48d2c42b3aa9_25 : Rule := ⟨.may, some "办案机关对司法鉴定机构作出的司法鉴定人是否回避决定有异议的", none, "撤销司法鉴定委托"⟩
theorem rule_48d2c42b3aa9_25 (x : Request) :
    basis check_48d2c42b3aa9_25 x = .allowed ↔ established check_48d2c42b3aa9_25 x :=
  basis_iff check_48d2c42b3aa9_25 x
example : tests check_48d2c42b3aa9_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第五十二条（节选）　其所在的司法鉴定机构承担赔偿责任后，可以依法向有过错的司法鉴定人追偿。
条件许可行为
-/
def check_48d2c42b3aa9_52 : Rule := ⟨.may, some "其所在的司法鉴定机构承担赔偿责任后", none, "依法向有过错的司法鉴定人追偿"⟩
theorem rule_48d2c42b3aa9_52 (x : Request) :
    basis check_48d2c42b3aa9_52 x = .allowed ↔ established check_48d2c42b3aa9_52 x :=
  basis_iff check_48d2c42b3aa9_52 x
example : tests check_48d2c42b3aa9_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第三十九条（节选）　执法检查开始前，有关专门委员会或者常务委员会有关工作机构可以对重点问题开展专题调查研究。
条件许可行为
-/
def check_c63def2813fc_39 : Rule := ⟨.may, some "执法检查开始前", some "有关专门委员会或者常务委员会有关工作机构", "对重点问题开展专题调查研究"⟩
theorem rule_c63def2813fc_39 (x : Request) :
    basis check_c63def2813fc_39 x = .allowed ↔ established check_c63def2813fc_39 x :=
  basis_iff check_c63def2813fc_39 x
example : tests check_c63def2813fc_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第五十六条（节选）　常务委员会组成人员可以依法向常务委员会提出对本级人民政府及其部门和监察委员会、人民法院、人民检察院的质询案。
主体许可行为
-/
def check_c63def2813fc_56 : Rule := ⟨.may, none, some "常务委员会组成人员", "依法向常务委员会提出对本级人民政府及其部门和监察委员会、人民法院、人民检察院的质询案"⟩
theorem rule_c63def2813fc_56 (x : Request) :
    basis check_c63def2813fc_56 x = .allowed ↔ established check_c63def2813fc_56 x :=
  basis_iff check_c63def2813fc_56 x
example : tests check_c63def2813fc_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第五十九条（节选）　常务委员会在本级人民代表大会闭会期间，可以依法决定撤销监督法规定的有关人员的职务。
条件许可行为
-/
def check_c63def2813fc_59 : Rule := ⟨.may, some "常务委员会在本级人民代表大会闭会期间", none, "依法决定撤销监督法规定的有关人员的职务"⟩
theorem rule_c63def2813fc_59 (x : Request) :
    basis check_c63def2813fc_59 x = .allowed ↔ established check_c63def2813fc_59 x :=
  basis_iff check_c63def2813fc_59 x
example : tests check_c63def2813fc_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第十条（节选）　市市场监督管理部门可以参与合同示范文本的制定。
主体许可行为
-/
def check_c6cf1b4271b6_10 : Rule := ⟨.may, none, some "市市场监督管理部门", "参与合同示范文本的制定"⟩
theorem rule_c6cf1b4271b6_10 (x : Request) :
    basis check_c6cf1b4271b6_10 x = .allowed ↔ established check_c6cf1b4271b6_10 x :=
  basis_iff check_c6cf1b4271b6_10 x
example : tests check_c6cf1b4271b6_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第十九条（节选）　市场监督管理部门对格式条款进行监督时，可以提请有关行政主管部门或者行业组织协助进行监督、指导和处理。
条件许可行为
-/
def check_c6cf1b4271b6_19 : Rule := ⟨.may, some "市场监督管理部门对格式条款进行监督时", none, "提请有关行政主管部门或者行业组织协助进行监督、指导和处理"⟩
theorem rule_c6cf1b4271b6_19 (x : Request) :
    basis check_c6cf1b4271b6_19 x = .allowed ↔ established check_c6cf1b4271b6_19 x :=
  basis_iff check_c6cf1b4271b6_19 x
example : tests check_c6cf1b4271b6_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第二十三条（节选）　侵犯消费者合法权益的场内经营者已经撤离商品交易市场的，消费者可以向市场经营管理者要求赔偿。
条件许可行为
-/
def check_4f1af66b8aff_23 : Rule := ⟨.may, some "侵犯消费者合法权益的场内经营者已经撤离商品交易市场的", some "消费者", "向市场经营管理者要求赔偿"⟩
theorem rule_4f1af66b8aff_23 (x : Request) :
    basis check_4f1af66b8aff_23 x = .allowed ↔ established check_4f1af66b8aff_23 x :=
  basis_iff check_4f1af66b8aff_23 x
example : tests check_4f1af66b8aff_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市商品包装物减量若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5
原文节选
第五条（节选）　对国家尚未制定限制商品过度包装标准的，市市场监督管理部门可以会同相关行政管理部门以及行业协会制定商品包装的指导性规范。
条件许可行为
-/
def check_53a8a738416f_5 : Rule := ⟨.may, some "对国家尚未制定限制商品过度包装标准的", some "市市场监督管理部门", "会同相关行政管理部门以及行业协会制定商品包装的指导性规范"⟩
theorem rule_53a8a738416f_5 (x : Request) :
    basis check_53a8a738416f_5 x = .allowed ↔ established check_53a8a738416f_5 x :=
  basis_iff check_53a8a738416f_5 x
example : tests check_53a8a738416f_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第三十一条（节选）　本市各级人民政府及其有关部门可以根据实际情况组织实施土壤污染风险管控和修复。
主体许可行为
-/
def check_8b94bdea824c_31 : Rule := ⟨.may, none, some "本市各级人民政府及其有关部门", "根据实际情况组织实施土壤污染风险管控和修复"⟩
theorem rule_8b94bdea824c_31 (x : Request) :
    basis check_8b94bdea824c_31 x = .allowed ↔ established check_8b94bdea824c_31 x :=
  basis_iff check_8b94bdea824c_31 x
example : tests check_8b94bdea824c_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第五十四条（节选）　磋商未达成一致的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_8b94bdea824c_54 : Rule := ⟨.may, some "磋商未达成一致的", none, "依法向人民法院提起诉讼"⟩
theorem rule_8b94bdea824c_54 (x : Request) :
    basis check_8b94bdea824c_54 x = .allowed ↔ established check_8b94bdea824c_54 x :=
  basis_iff check_8b94bdea824c_54 x
example : tests check_8b94bdea824c_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第二十二条（节选）　集中开发区域的管理机构可以对地下空间实施整体设计、统一建设；
主体许可行为
-/
def check_4e0a855a74b7_22 : Rule := ⟨.may, none, some "集中开发区域的管理机构", "对地下空间实施整体设计、统一建设"⟩
theorem rule_4e0a855a74b7_22 (x : Request) :
    basis check_4e0a855a74b7_22 x = .allowed ↔ established check_4e0a855a74b7_22 x :=
  basis_iff check_4e0a855a74b7_22 x
example : tests check_4e0a855a74b7_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第十七条（节选）　地方金融组织可以将控股股东或者实际控制人是否承诺承担剩余风险责任的情况向社会公示。
主体许可行为
-/
def check_973b23b2ff80_17 : Rule := ⟨.may, none, some "地方金融组织", "将控股股东或者实际控制人是否承诺承担剩余风险责任的情况向社会公示"⟩
theorem rule_973b23b2ff80_17 (x : Request) :
    basis check_973b23b2ff80_17 x = .allowed ↔ established check_973b23b2ff80_17 x :=
  basis_iff check_973b23b2ff80_17 x
example : tests check_973b23b2ff80_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第三十三条（节选）　地方金融组织的重大风险已经消除且恢复正常经营能力的，可以继续经营金融业务。
条件许可行为
-/
def check_973b23b2ff80_33 : Rule := ⟨.may, some "地方金融组织的重大风险已经消除且恢复正常经营能力的", none, "继续经营金融业务"⟩
theorem rule_973b23b2ff80_33 (x : Request) :
    basis check_973b23b2ff80_33 x = .allowed ↔ established check_973b23b2ff80_33 x :=
  basis_iff check_973b23b2ff80_33 x
example : tests check_973b23b2ff80_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第十八条（节选）　规划行政管理部门可以依据控制性详细规划组织编制修建性详细规划。
主体许可行为
-/
def check_f9563f9fdfd6_18 : Rule := ⟨.may, none, some "规划行政管理部门", "依据控制性详细规划组织编制修建性详细规划"⟩
theorem rule_f9563f9fdfd6_18 (x : Request) :
    basis check_f9563f9fdfd6_18 x = .allowed ↔ established check_f9563f9fdfd6_18 x :=
  basis_iff check_f9563f9fdfd6_18 x
example : tests check_f9563f9fdfd6_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第四十三条（节选）　城市更新项目实施过程中新增不可移动文物、优秀历史建筑以及需要保留的历史建筑的，可以给予容积率奖励。
条件许可行为
-/
def check_6b4826a0ef79_43 : Rule := ⟨.may, some "城市更新项目实施过程中新增不可移动文物、优秀历史建筑以及需要保留的历史建筑的", none, "给予容积率奖励"⟩
theorem rule_6b4826a0ef79_43 (x : Request) :
    basis check_6b4826a0ef79_43 x = .allowed ↔ established check_6b4826a0ef79_43 x :=
  basis_iff check_6b4826a0ef79_43 x
example : tests check_6b4826a0ef79_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第四十七条（节选）　城市更新活动涉及居民安置的，可以按照规定统筹使用保障性房源。
条件许可行为
-/
def check_6b4826a0ef79_47 : Rule := ⟨.may, some "城市更新活动涉及居民安置的", none, "按照规定统筹使用保障性房源"⟩
theorem rule_6b4826a0ef79_47 (x : Request) :
    basis check_6b4826a0ef79_47 x = .allowed ↔ established check_6b4826a0ef79_47 x :=
  basis_iff check_6b4826a0ef79_47 x
example : tests check_6b4826a0ef79_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第五十五条（节选）　条件成熟时，可以在全市推广。
条件许可行为
-/
def check_6b4826a0ef79_55 : Rule := ⟨.may, some "条件成熟时", none, "在全市推广"⟩
theorem rule_6b4826a0ef79_55 (x : Request) :
    basis check_6b4826a0ef79_55 x = .allowed ↔ established check_6b4826a0ef79_55 x :=
  basis_iff check_6b4826a0ef79_55 x
example : tests check_6b4826a0ef79_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第十五条（节选）　市城管执法部门可以对社会影响重大的违法行为直接进行查处；
主体许可行为
-/
def check_36f69333fd7f_15 : Rule := ⟨.may, none, some "市城管执法部门", "对社会影响重大的违法行为直接进行查处"⟩
theorem rule_36f69333fd7f_15 (x : Request) :
    basis check_36f69333fd7f_15 x = .allowed ↔ established check_36f69333fd7f_15 x :=
  basis_iff check_36f69333fd7f_15 x
example : tests check_36f69333fd7f_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第十七条（节选）　本市举办重大活动时，市城管执法部门可以组织区城管执法部门以及街道、乡镇综合行政执法机构进行集中巡查。
条件许可行为
-/
def check_36f69333fd7f_17 : Rule := ⟨.may, some "本市举办重大活动时", some "市城管执法部门", "组织区城管执法部门以及街道、乡镇综合行政执法机构进行集中巡查"⟩
theorem rule_36f69333fd7f_17 (x : Request) :
    basis check_36f69333fd7f_17 x = .allowed ↔ established check_36f69333fd7f_17 x :=
  basis_iff check_36f69333fd7f_17 x
example : tests check_36f69333fd7f_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第二十五条（节选）　采用公告送达的，城管执法部门以及街道办事处、乡镇人民政府可以通过其政府网站和公告栏进行。
条件许可行为
-/
def check_36f69333fd7f_25 : Rule := ⟨.may, some "采用公告送达的", some "城管执法部门以及街道办事处、乡镇人民政府", "通过其政府网站和公告栏进行"⟩
theorem rule_36f69333fd7f_25 (x : Request) :
    basis check_36f69333fd7f_25 x = .allowed ↔ established check_36f69333fd7f_25 x :=
  basis_iff check_36f69333fd7f_25 x
example : tests check_36f69333fd7f_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第四十条（节选）　市建设行政管理部门可以在其法定权限范围内委托市市管处实施行政处罚。
主体许可行为
-/
def check_228b198d9dc6_40 : Rule := ⟨.may, none, some "市建设行政管理部门", "在其法定权限范围内委托市市管处实施行政处罚"⟩
theorem rule_228b198d9dc6_40 (x : Request) :
    basis check_228b198d9dc6_40 x = .allowed ↔ established check_228b198d9dc6_40 x :=
  basis_iff check_228b198d9dc6_40 x
example : tests check_228b198d9dc6_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第二十一条（节选）　跨国公司在沪总部及功能性机构可以享受资金资助和人员出入境、人才引进、资金结算、贸易物流、物品通关等便利化政策。
主体许可行为
-/
def check_c9d2e14e3855_21 : Rule := ⟨.may, none, some "跨国公司在沪总部及功能性机构", "享受资金资助和人员出入境、人才引进、资金结算、贸易物流、物品通关等便利化政策"⟩
theorem rule_c9d2e14e3855_21 (x : Request) :
    basis check_c9d2e14e3855_21 x = .allowed ↔ established check_c9d2e14e3855_21 x :=
  basis_iff check_c9d2e14e3855_21 x
example : tests check_c9d2e14e3855_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第三十五条（节选）　外商投资企业可以推荐代表参加本市相关专业标准化技术委员会。
主体许可行为
-/
def check_c9d2e14e3855_35 : Rule := ⟨.may, none, some "外商投资企业", "推荐代表参加本市相关专业标准化技术委员会"⟩
theorem rule_c9d2e14e3855_35 (x : Request) :
    basis check_c9d2e14e3855_35 x = .allowed ↔ established check_c9d2e14e3855_35 x :=
  basis_iff check_c9d2e14e3855_35 x
example : tests check_c9d2e14e3855_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第四十四条（节选）　公安交通管理部门、海事部门可以会同生态环境部门对在道路上行驶的机动车和在通航水域内行驶的机动船的污染物排放状况进行监督抽测。
主体许可行为
-/
def check_8cf39f0bccc5_44 : Rule := ⟨.may, none, some "公安交通管理部门、海事部门", "会同生态环境部门对在道路上行驶的机动车和在通航水域内行驶的机动船的污染物排放状况进行监督抽测"⟩
theorem rule_8cf39f0bccc5_44 (x : Request) :
    basis check_8cf39f0bccc5_44 x = .allowed ↔ established check_8cf39f0bccc5_44 x :=
  basis_iff check_8cf39f0bccc5_44 x
example : tests check_8cf39f0bccc5_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第十三条（节选）　妇女和妇女组织有权向各级国家机关提出妇女权益保障方面的意见和建议。
主体权利行使
-/
def check_60170d42a2fb_13 : Rule := ⟨.right, none, some "妇女和妇女组织", "向各级国家机关提出妇女权益保障方面的意见和建议"⟩
theorem rule_60170d42a2fb_13 (x : Request) :
    basis check_60170d42a2fb_13 x = .entitled ↔ established check_60170d42a2fb_13 x :=
  basis_iff check_60170d42a2fb_13 x
example : tests check_60170d42a2fb_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第二十三条（节选）　妇女遭受上述侵害或者面临上述侵害现实危险的，可以向人民法院申请人身安全保护令。
条件许可行为
-/
def check_60170d42a2fb_23 : Rule := ⟨.may, some "妇女遭受上述侵害或者面临上述侵害现实危险的", none, "向人民法院申请人身安全保护令"⟩
theorem rule_60170d42a2fb_23 (x : Request) :
    basis check_60170d42a2fb_23 x = .allowed ↔ established check_60170d42a2fb_23 x :=
  basis_iff check_60170d42a2fb_23 x
example : tests check_60170d42a2fb_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第四十五条（节选）　女职工在孕期或者哺乳期不适应原工作岗位的，可以与用人单位协商调整该期间的工作岗位或者改善相应的工作条件。
条件许可行为
-/
def check_60170d42a2fb_45 : Rule := ⟨.may, some "女职工在孕期或者哺乳期不适应原工作岗位的", none, "与用人单位协商调整该期间的工作岗位或者改善相应的工作条件"⟩
theorem rule_60170d42a2fb_45 (x : Request) :
    basis check_60170d42a2fb_45 x = .allowed ↔ established check_60170d42a2fb_45 x :=
  basis_iff check_60170d42a2fb_45 x
example : tests check_60170d42a2fb_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第二十二条（节选）　政府可以向民办幼儿园购买普惠性学前教育服务。
主体许可行为
-/
def check_c1af9d7fab8a_22 : Rule := ⟨.may, none, some "政府", "向民办幼儿园购买普惠性学前教育服务"⟩
theorem rule_c1af9d7fab8a_22 (x : Request) :
    basis check_c1af9d7fab8a_22 x = .allowed ↔ established check_c1af9d7fab8a_22 x :=
  basis_iff check_c1af9d7fab8a_22 x
example : tests check_c1af9d7fab8a_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文节选
第四条（节选）　社会帮教组织可以动员公民、法人和其他组织开展形式多样的社会帮教活动。
主体许可行为
-/
def check_892a2dba3afb_4 : Rule := ⟨.may, none, some "社会帮教组织", "动员公民、法人和其他组织开展形式多样的社会帮教活动"⟩
theorem rule_892a2dba3afb_4 (x : Request) :
    basis check_892a2dba3afb_4 x = .allowed ↔ established check_892a2dba3afb_4 x :=
  basis_iff check_892a2dba3afb_4 x
example : tests check_892a2dba3afb_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第四十五条（节选）　宗教团体、宗教院校、宗教活动场所、宗教教职人员可以依法开展公益慈善活动。
主体许可行为
-/
def check_d24e8c610dab_45 : Rule := ⟨.may, none, some "宗教团体、宗教院校、宗教活动场所、宗教教职人员", "依法开展公益慈善活动"⟩
theorem rule_d24e8c610dab_45 (x : Request) :
    basis check_d24e8c610dab_45 x = .allowed ↔ established check_d24e8c610dab_45 x :=
  basis_iff check_d24e8c610dab_45 x
example : tests check_d24e8c610dab_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第十九条（节选）　代表参加本级人民代表大会的各项选举时，有权依照法律规定对选举的人选提出意见。
条件权利行使
-/
def check_862463fa6200_19 : Rule := ⟨.right, some "代表参加本级人民代表大会的各项选举时", none, "依照法律规定对选举的人选提出意见"⟩
theorem rule_862463fa6200_19 (x : Request) :
    basis check_862463fa6200_19 x = .entitled ↔ established check_862463fa6200_19 x :=
  basis_iff check_862463fa6200_19 x
example : tests check_862463fa6200_19 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第二十六条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_862463fa6200_26 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_862463fa6200_26 (x : Request) :
    basis check_862463fa6200_26 x = .entitled ↔ established check_862463fa6200_26 x :=
  basis_iff check_862463fa6200_26 x
example : tests check_862463fa6200_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第二十八条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_862463fa6200_28 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_862463fa6200_28 (x : Request) :
    basis check_862463fa6200_28 x = .allowed ↔ established check_862463fa6200_28 x :=
  basis_iff check_862463fa6200_28 x
example : tests check_862463fa6200_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第三十六条（节选）　区人民代表大会代表可以列席原选区所在的乡、镇人民代表大会会议。
主体许可行为
-/
def check_862463fa6200_36 : Rule := ⟨.may, none, some "区人民代表大会代表", "列席原选区所在的乡、镇人民代表大会会议"⟩
theorem rule_862463fa6200_36 (x : Request) :
    basis check_862463fa6200_36 x = .allowed ↔ established check_862463fa6200_36 x :=
  basis_iff check_862463fa6200_36 x
example : tests check_862463fa6200_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第三十九条（节选）　代表在本级人民代表大会闭会期间，有权按照规定提出议案或者建议、批评和意见。
条件权利行使
-/
def check_862463fa6200_39 : Rule := ⟨.right, some "代表在本级人民代表大会闭会期间", none, "按照规定提出议案或者建议、批评和意见"⟩
theorem rule_862463fa6200_39 (x : Request) :
    basis check_862463fa6200_39 x = .entitled ↔ established check_862463fa6200_39 x :=
  basis_iff check_862463fa6200_39 x
example : tests check_862463fa6200_39 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第六十四条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_862463fa6200_64 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_862463fa6200_64 (x : Request) :
    basis check_862463fa6200_64 x = .entitled ↔ established check_862463fa6200_64 x :=
  basis_iff check_862463fa6200_64 x
example : tests check_862463fa6200_64 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第二十条（节选）　农民专业合作社接受他人捐赠的，可以按照捐赠协议享有所捐赠财产的权利。
条件许可行为
-/
def check_e04cbaf9dbe2_20 : Rule := ⟨.may, some "农民专业合作社接受他人捐赠的", none, "按照捐赠协议享有所捐赠财产的权利"⟩
theorem rule_e04cbaf9dbe2_20 (x : Request) :
    basis check_e04cbaf9dbe2_20 x = .allowed ↔ established check_e04cbaf9dbe2_20 x :=
  basis_iff check_e04cbaf9dbe2_20 x
example : tests check_e04cbaf9dbe2_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第三十条（节选）　符合本市落户政策规定的，可以申办本市常住户口。
条件许可行为
-/
def check_e04cbaf9dbe2_30 : Rule := ⟨.may, some "符合本市落户政策规定的", none, "申办本市常住户口"⟩
theorem rule_e04cbaf9dbe2_30 (x : Request) :
    basis check_e04cbaf9dbe2_30 x = .allowed ↔ established check_e04cbaf9dbe2_30 x :=
  basis_iff check_e04cbaf9dbe2_30 x
example : tests check_e04cbaf9dbe2_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第三十五条（节选）　农民专业合作社从事农产品初加工或者符合其他相关规定的，可以申请农业生产分时电价优惠。
条件许可行为
-/
def check_e04cbaf9dbe2_35 : Rule := ⟨.may, some "农民专业合作社从事农产品初加工或者符合其他相关规定的", none, "申请农业生产分时电价优惠"⟩
theorem rule_e04cbaf9dbe2_35 (x : Request) :
    basis check_e04cbaf9dbe2_35 x = .allowed ↔ established check_e04cbaf9dbe2_35 x :=
  basis_iff check_e04cbaf9dbe2_35 x
example : tests check_e04cbaf9dbe2_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第二十七条（节选）　市、区人民政府可以委托专门机构对储备土地进行管护。
主体许可行为
-/
def check_0a5e96b40015_27 : Rule := ⟨.may, none, some "市、区人民政府", "委托专门机构对储备土地进行管护"⟩
theorem rule_0a5e96b40015_27 (x : Request) :
    basis check_0a5e96b40015_27 x = .allowed ↔ established check_0a5e96b40015_27 x :=
  basis_iff check_0a5e96b40015_27 x
example : tests check_0a5e96b40015_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第二十九条（节选）　规划资源部门可以采取长期租赁、先租赁后出让、弹性年期出让等适宜的方式供应土地。
主体许可行为
-/
def check_0a5e96b40015_29 : Rule := ⟨.may, none, some "规划资源部门", "采取长期租赁、先租赁后出让、弹性年期出让等适宜的方式供应土地"⟩
theorem rule_0a5e96b40015_29 (x : Request) :
    basis check_0a5e96b40015_29 x = .allowed ↔ established check_0a5e96b40015_29 x :=
  basis_iff check_0a5e96b40015_29 x
example : tests check_0a5e96b40015_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第二十五条（节选）　本村五分之一以上有选举权的村民或者三分之一以上的村民代表认为村务监督委员会成员不称职或者不能履行职责的，可以按原推选方式予以罢免。
条件许可行为
-/
def check_0fb7a48fcc14_25 : Rule := ⟨.may, some "本村五分之一以上有选举权的村民或者三分之一以上的村民代表认为村务监督委员会成员不称职或者不能履行职责的", none, "按原推选方式予以罢免"⟩
theorem rule_0fb7a48fcc14_25 (x : Request) :
    basis check_0fb7a48fcc14_25 x = .allowed ↔ established check_0fb7a48fcc14_25 x :=
  basis_iff check_0fb7a48fcc14_25 x
example : tests check_0fb7a48fcc14_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第十三条（节选）　集会、游行、示威的负责人在提出申请后接到主管机关通知前，可以撤回申请；
条件许可行为
-/
def check_eb353d980f9d_13 : Rule := ⟨.may, some "集会、游行、示威的负责人在提出申请后接到主管机关通知前", none, "撤回申请"⟩
theorem rule_eb353d980f9d_13 (x : Request) :
    basis check_eb353d980f9d_13 x = .allowed ↔ established check_eb353d980f9d_13 x :=
  basis_iff check_eb353d980f9d_13 x
example : tests check_eb353d980f9d_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第七条（节选）　审计机关实施审计和专项审计调查时，可以一并对社会审计机构为依法属于审计机关审计监督对象的单位出具的相关审计报告进行核查。
条件许可行为
-/
def check_6bc15019d46f_7 : Rule := ⟨.may, some "审计机关实施审计和专项审计调查时", none, "一并对社会审计机构为依法属于审计机关审计监督对象的单位出具的相关审计报告进行核查"⟩
theorem rule_6bc15019d46f_7 (x : Request) :
    basis check_6bc15019d46f_7 x = .allowed ↔ established check_6bc15019d46f_7 x :=
  basis_iff check_6bc15019d46f_7 x
example : tests check_6bc15019d46f_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第十六条（节选）　审计机关选择绩效审计评价标准时，可以听取被审计单位、专家学者、政府部门、行业协会及社会公众的意见。
条件许可行为
-/
def check_6bc15019d46f_16 : Rule := ⟨.may, some "审计机关选择绩效审计评价标准时", none, "听取被审计单位、专家学者、政府部门、行业协会及社会公众的意见"⟩
theorem rule_6bc15019d46f_16 (x : Request) :
    basis check_6bc15019d46f_16 x = .allowed ↔ established check_6bc15019d46f_16 x :=
  basis_iff check_6bc15019d46f_16 x
example : tests check_6bc15019d46f_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第二十条（节选）　未设置符合标准的数据接口的，审计机关有权要求被审计单位及时将数据转换成能够读取的格式输出。
条件权利行使
-/
def check_6bc15019d46f_20 : Rule := ⟨.right, some "未设置符合标准的数据接口的", some "审计机关", "要求被审计单位及时将数据转换成能够读取的格式输出"⟩
theorem rule_6bc15019d46f_20 (x : Request) :
    basis check_6bc15019d46f_20 x = .entitled ↔ established check_6bc15019d46f_20 x :=
  basis_iff check_6bc15019d46f_20 x
example : tests check_6bc15019d46f_20 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第二十一条（节选）　审计机关实施审计和专项审计调查时，有权对被审计单位运用计算机管理财政收支、财务收支以及与审计事项相关的业务活动的信息系统进行检查。
条件权利行使
-/
def check_6bc15019d46f_21 : Rule := ⟨.right, some "审计机关实施审计和专项审计调查时", none, "对被审计单位运用计算机管理财政收支、财务收支以及与审计事项相关的业务活动的信息系统进行检查"⟩
theorem rule_6bc15019d46f_21 (x : Request) :
    basis check_6bc15019d46f_21 x = .entitled ↔ established check_6bc15019d46f_21 x :=
  basis_iff check_6bc15019d46f_21 x
example : tests check_6bc15019d46f_21 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第二十二条（节选）　审计机关实施审计和专项审计调查时，可以利用经核实确认的内部审计机构或者社会审计机构的审计结果。
条件许可行为
-/
def check_6bc15019d46f_22 : Rule := ⟨.may, some "审计机关实施审计和专项审计调查时", none, "利用经核实确认的内部审计机构或者社会审计机构的审计结果"⟩
theorem rule_6bc15019d46f_22 (x : Request) :
    basis check_6bc15019d46f_22 x = .allowed ↔ established check_6bc15019d46f_22 x :=
  basis_iff check_6bc15019d46f_22 x
example : tests check_6bc15019d46f_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第十三条（节选）　家政服务人员有权拒绝可能危及其人身安全的家政服务。
主体权利行使
-/
def check_473182527b7b_13 : Rule := ⟨.right, none, some "家政服务人员", "拒绝可能危及其人身安全的家政服务"⟩
theorem rule_473182527b7b_13 (x : Request) :
    basis check_473182527b7b_13 x = .entitled ↔ established check_473182527b7b_13 x :=
  basis_iff check_473182527b7b_13 x
example : tests check_473182527b7b_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第二十八条（节选）　在家政服务管理平台上备案的家政服务人员购买家政服务相关保险产品的，可以按照有关规定申请补贴。
条件许可行为
-/
def check_473182527b7b_28 : Rule := ⟨.may, some "在家政服务管理平台上备案的家政服务人员购买家政服务相关保险产品的", none, "按照有关规定申请补贴"⟩
theorem rule_473182527b7b_28 (x : Request) :
    basis check_473182527b7b_28 x = .allowed ↔ established check_473182527b7b_28 x :=
  basis_iff check_473182527b7b_28 x
example : tests check_473182527b7b_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第三十条（节选）　家政服务人员自行租赁房屋居住且符合有关规定的，可以申请租赁补贴。
条件许可行为
-/
def check_473182527b7b_30 : Rule := ⟨.may, some "家政服务人员自行租赁房屋居住且符合有关规定的", none, "申请租赁补贴"⟩
theorem rule_473182527b7b_30 (x : Request) :
    basis check_473182527b7b_30 x = .allowed ↔ established check_473182527b7b_30 x :=
  basis_iff check_473182527b7b_30 x
example : tests check_473182527b7b_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第三十三条（节选）　家政服务人员有权加入工会组织。
主体权利行使
-/
def check_473182527b7b_33 : Rule := ⟨.right, none, some "家政服务人员", "加入工会组织"⟩
theorem rule_473182527b7b_33 (x : Request) :
    basis check_473182527b7b_33 x = .entitled ↔ established check_473182527b7b_33 x :=
  basis_iff check_473182527b7b_33 x
example : tests check_473182527b7b_33 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第五十九条（节选）　通过公益性岗位安置就业困难人员就业的，可以按照规定享受相应的岗位补贴和社会保险补贴。
条件许可行为
-/
def check_cec54cbf2876_59 : Rule := ⟨.may, some "通过公益性岗位安置就业困难人员就业的", none, "按照规定享受相应的岗位补贴和社会保险补贴"⟩
theorem rule_cec54cbf2876_59 (x : Request) :
    basis check_cec54cbf2876_59 x = .allowed ↔ established check_cec54cbf2876_59 x :=
  basis_iff check_cec54cbf2876_59 x
example : tests check_cec54cbf2876_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第六十八条（节选）　灵活就业人员参加职业技能培训和评价的，可以按照规定享受相应补贴。
条件许可行为
-/
def check_cec54cbf2876_68 : Rule := ⟨.may, some "灵活就业人员参加职业技能培训和评价的", none, "按照规定享受相应补贴"⟩
theorem rule_cec54cbf2876_68 (x : Request) :
    basis check_cec54cbf2876_68 x = .allowed ↔ established check_cec54cbf2876_68 x :=
  basis_iff check_cec54cbf2876_68 x
example : tests check_cec54cbf2876_68 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第五十四条（节选）　因突发事件造成生活垃圾、装修垃圾无法及时运输、处置的，市绿化市容部门可以对区域内生活垃圾、装修垃圾投放、驳运、收集、运输、处置方式及时间、场所等作出临时调整。
条件许可行为
-/
def check_99d08ad3a950_54 : Rule := ⟨.may, some "因突发事件造成生活垃圾、装修垃圾无法及时运输、处置的", some "市绿化市容部门", "对区域内生活垃圾、装修垃圾投放、驳运、收集、运输、处置方式及时间、场所等作出临时调整"⟩
theorem rule_99d08ad3a950_54 (x : Request) :
    basis check_99d08ad3a950_54 x = .allowed ↔ established check_99d08ad3a950_54 x :=
  basis_iff check_99d08ad3a950_54 x
example : tests check_99d08ad3a950_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文节选
第十三条（节选）　市人大常委会可以就预算外资金的收支计划及其执行情况组织专题调查或者进行专题审议。
主体许可行为
-/
def check_ac82bcee2ac5_13 : Rule := ⟨.may, none, some "市人大常委会", "就预算外资金的收支计划及其执行情况组织专题调查或者进行专题审议"⟩
theorem rule_ac82bcee2ac5_13 (x : Request) :
    basis check_ac82bcee2ac5_13 x = .allowed ↔ established check_ac82bcee2ac5_13 x :=
  basis_iff check_ac82bcee2ac5_13 x
example : tests check_ac82bcee2ac5_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第二十条（节选）　具备勘察、设计或者施工资质的单位自行投资建设工程的，可以在其资质许可范围内承担相应的工作。
条件许可行为
-/
def check_0520e5e1d2ae_20 : Rule := ⟨.may, some "具备勘察、设计或者施工资质的单位自行投资建设工程的", none, "在其资质许可范围内承担相应的工作"⟩
theorem rule_0520e5e1d2ae_20 (x : Request) :
    basis check_0520e5e1d2ae_20 x = .allowed ↔ established check_0520e5e1d2ae_20 x :=
  basis_iff check_0520e5e1d2ae_20 x
example : tests check_0520e5e1d2ae_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第三十一条（节选）　需要市、区人民政府表彰、奖励的，有关部门可以向市、区人民政府提出建议。
条件许可行为
-/
def check_bfa4b7a34e12_31 : Rule := ⟨.may, some "需要市、区人民政府表彰、奖励的", some "有关部门", "向市、区人民政府提出建议"⟩
theorem rule_bfa4b7a34e12_31 (x : Request) :
    basis check_bfa4b7a34e12_31 x = .allowed ↔ established check_bfa4b7a34e12_31 x :=
  basis_iff check_bfa4b7a34e12_31 x
example : tests check_bfa4b7a34e12_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第五十条（节选）　救护车执行急救任务时，可以使用警报器、标志灯具；
条件许可行为
-/
def check_28c4a859cadc_50 : Rule := ⟨.may, some "救护车执行急救任务时", none, "使用警报器、标志灯具"⟩
theorem rule_28c4a859cadc_50 (x : Request) :
    basis check_28c4a859cadc_50 x = .allowed ↔ established check_28c4a859cadc_50 x :=
  basis_iff check_28c4a859cadc_50 x
example : tests check_28c4a859cadc_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第十条（节选）　慈善组织可以采取基金会、社会团体、社会服务机构等组织形式。
主体许可行为
-/
def check_c72788648042_10 : Rule := ⟨.may, none, some "慈善组织", "采取基金会、社会团体、社会服务机构等组织形式"⟩
theorem rule_c72788648042_10 (x : Request) :
    basis check_c72788648042_10 x = .allowed ↔ established check_c72788648042_10 x :=
  basis_iff check_c72788648042_10 x
example : tests check_c72788648042_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第十九条（节选）　受益人未按照与慈善组织签订的协议使用慈善财产或者有其他严重违反协议情形的，慈善组织有权要求其改正；
条件权利行使
-/
def check_c72788648042_19 : Rule := ⟨.right, some "受益人未按照与慈善组织签订的协议使用慈善财产或者有其他严重违反协议情形的", some "慈善组织", "要求其改正"⟩
theorem rule_c72788648042_19 (x : Request) :
    basis check_c72788648042_19 x = .entitled ↔ established check_c72788648042_19 x :=
  basis_iff check_c72788648042_19 x
example : tests check_c72788648042_19 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第三十条（节选）　市、区水务部门可以委托专业的排水监测机构进行监测。
主体许可行为
-/
def check_efc9d9465cf8_30 : Rule := ⟨.may, none, some "市、区水务部门", "委托专业的排水监测机构进行监测"⟩
theorem rule_efc9d9465cf8_30 (x : Request) :
    basis check_efc9d9465cf8_30 x = .allowed ↔ established check_efc9d9465cf8_30 x :=
  basis_iff check_efc9d9465cf8_30 x
example : tests check_efc9d9465cf8_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第三十九条（节选）　有创新实践经验的企业家和企业科研人员可以到科研事业单位兼职。
主体许可行为
-/
def check_4201e9beaee2_39 : Rule := ⟨.may, none, some "有创新实践经验的企业家和企业科研人员", "到科研事业单位兼职"⟩
theorem rule_4201e9beaee2_39 (x : Request) :
    basis check_4201e9beaee2_39 x = .allowed ↔ established check_4201e9beaee2_39 x :=
  basis_iff check_4201e9beaee2_39 x
example : tests check_4201e9beaee2_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第十五条（节选）　自然人、法人和非法人组织可以依法开展数据交易活动。
主体许可行为
-/
def check_73ae098bb7c2_15 : Rule := ⟨.may, none, some "自然人、法人和非法人组织", "依法开展数据交易活动"⟩
theorem rule_73ae098bb7c2_15 (x : Request) :
    basis check_73ae098bb7c2_15 x = .allowed ↔ established check_73ae098bb7c2_15 x :=
  basis_iff check_73ae098bb7c2_15 x
example : tests check_73ae098bb7c2_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第三十九条（节选）　当事人对文化行政管理部门或者市社会文化管理处的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定申请复议或者提起诉讼。
条件许可行为
-/
def check_108575d75441_39 : Rule := ⟨.may, some "当事人对文化行政管理部门或者市社会文化管理处的具体行政行为不服的", none, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定申请复议或者提起诉讼"⟩
theorem rule_108575d75441_39 (x : Request) :
    basis check_108575d75441_39 x = .allowed ↔ established check_108575d75441_39 x :=
  basis_iff check_108575d75441_39 x
example : tests check_108575d75441_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市新建住宅交付使用许可规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1
原文节选
第八条（节选）　任何单位和居民发现交付使用的新建住宅不符合本规定第五条规定的交付使用条件的，有权向市房屋行政管理部门或者区房屋行政管理部门举报。
条件权利行使
-/
def check_9f837567d3ad_8 : Rule := ⟨.right, some "任何单位和居民发现交付使用的新建住宅不符合本规定第五条规定的交付使用条件的", none, "向市房屋行政管理部门或者区房屋行政管理部门举报"⟩
theorem rule_9f837567d3ad_8 (x : Request) :
    basis check_9f837567d3ad_8 x = .entitled ↔ established check_9f837567d3ad_8 x :=
  basis_iff check_9f837567d3ad_8 x
example : tests check_9f837567d3ad_8 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第七条（节选）　旅游经营者可以依法成立或者加入相关行业协会。
主体许可行为
-/
def check_e522a675232f_7 : Rule := ⟨.may, none, some "旅游经营者", "依法成立或者加入相关行业协会"⟩
theorem rule_e522a675232f_7 (x : Request) :
    basis check_e522a675232f_7 x = .allowed ↔ established check_e522a675232f_7 x :=
  basis_iff check_e522a675232f_7 x
example : tests check_e522a675232f_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第九条（节选）　市、区人民政府及其有关部门可以采取对接会、推介会等多种形式推广进口博览会；
主体许可行为
-/
def check_ef47906d77e0_9 : Rule := ⟨.may, none, some "市、区人民政府及其有关部门", "采取对接会、推介会等多种形式推广进口博览会"⟩
theorem rule_ef47906d77e0_9 (x : Request) :
    basis check_ef47906d77e0_9 x = .allowed ↔ established check_ef47906d77e0_9 x :=
  basis_iff check_ef47906d77e0_9 x
example : tests check_ef47906d77e0_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第十九条（节选）　未成年人遭受父母或者其他监护人遗弃、虐待的，可以向公安、民政、教育等有关主管部门以及所在学校、居民委员会、村民委员会、共产主义青年团、妇女联合会请求保护。
条件许可行为
-/
def check_c997d5bb5253_19 : Rule := ⟨.may, some "未成年人遭受父母或者其他监护人遗弃、虐待的", none, "向公安、民政、教育等有关主管部门以及所在学校、居民委员会、村民委员会、共产主义青年团、妇女联合会请求保护"⟩
theorem rule_c997d5bb5253_19 (x : Request) :
    basis check_c997d5bb5253_19 x = .allowed ↔ established check_c997d5bb5253_19 x :=
  basis_iff check_c997d5bb5253_19 x
example : tests check_c997d5bb5253_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第七十条（节选）　涉及公共利益的，人民检察院有权提起公益诉讼。
条件权利行使
-/
def check_c997d5bb5253_70 : Rule := ⟨.right, some "涉及公共利益的", some "人民检察院", "提起公益诉讼"⟩
theorem rule_c997d5bb5253_70 (x : Request) :
    basis check_c997d5bb5253_70 x = .entitled ↔ established check_c997d5bb5253_70 x :=
  basis_iff check_c997d5bb5253_70 x
example : tests check_c997d5bb5253_70 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第十四条（节选）　企业、社会团体之外的教育、科研机构等单位制定本单位产品、服务、管理标准的，可以参照企业标准的有关规定执行。
条件许可行为
-/
def check_d4b3f4024383_14 : Rule := ⟨.may, some "企业、社会团体之外的教育、科研机构等单位制定本单位产品、服务、管理标准的", none, "参照企业标准的有关规定执行"⟩
theorem rule_d4b3f4024383_14 (x : Request) :
    basis check_d4b3f4024383_14 x = .allowed ↔ established check_d4b3f4024383_14 x :=
  basis_iff check_d4b3f4024383_14 x
example : tests check_d4b3f4024383_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第三十四条（节选）　市标准化行政主管部门可以委托相关标准化专业机构对地方标准化技术委员会进行考核评价。
主体许可行为
-/
def check_d4b3f4024383_34 : Rule := ⟨.may, none, some "市标准化行政主管部门", "委托相关标准化专业机构对地方标准化技术委员会进行考核评价"⟩
theorem rule_d4b3f4024383_34 (x : Request) :
    basis check_d4b3f4024383_34 x = .allowed ↔ established check_d4b3f4024383_34 x :=
  basis_iff check_d4b3f4024383_34 x
example : tests check_d4b3f4024383_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第四十一条（节选）　情节严重的，市标准化行政主管部门可以调整或者撤销该地方标准化技术委员会。
条件许可行为
-/
def check_d4b3f4024383_41 : Rule := ⟨.may, some "情节严重的", some "市标准化行政主管部门", "调整或者撤销该地方标准化技术委员会"⟩
theorem rule_d4b3f4024383_41 (x : Request) :
    basis check_d4b3f4024383_41 x = .allowed ↔ established check_d4b3f4024383_41 x :=
  basis_iff check_d4b3f4024383_41 x
example : tests check_d4b3f4024383_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第十八条（节选）　男女双方在接受婚前医学检查时，有权拒绝回答与检查无关的问题。
条件权利行使
-/
def check_014077948906_18 : Rule := ⟨.right, some "男女双方在接受婚前医学检查时", none, "拒绝回答与检查无关的问题"⟩
theorem rule_014077948906_18 (x : Request) :
    basis check_014077948906_18 x = .entitled ↔ established check_014077948906_18 x :=
  basis_iff check_014077948906_18 x
example : tests check_014077948906_18 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第六十五条（节选）　民营经济组织及其经营者符合信用修复条件的，可以申请信用修复。
条件许可行为
-/
def check_c452535b2b0c_65 : Rule := ⟨.may, some "民营经济组织及其经营者符合信用修复条件的", none, "申请信用修复"⟩
theorem rule_c452535b2b0c_65 (x : Request) :
    basis check_c452535b2b0c_65 x = .allowed ↔ established check_c452535b2b0c_65 x :=
  basis_iff check_c452535b2b0c_65 x
example : tests check_c452535b2b0c_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第三十条（节选）　水上搜救行动已经获得成功或者水上险情已经不复存在的，可以直接终止水上搜救行动。
条件许可行为
-/
def check_c2f81e80b2e6_30 : Rule := ⟨.may, some "水上搜救行动已经获得成功或者水上险情已经不复存在的", none, "直接终止水上搜救行动"⟩
theorem rule_c2f81e80b2e6_30 (x : Request) :
    basis check_c2f81e80b2e6_30 x = .allowed ↔ established check_c2f81e80b2e6_30 x :=
  basis_iff check_c2f81e80b2e6_30 x
example : tests check_c2f81e80b2e6_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第二十一条（节选）　水务行政管理部门可以委托第三方机构实施河湖健康评估。
主体许可行为
-/
def check_fd9a52212196_21 : Rule := ⟨.may, none, some "水务行政管理部门", "委托第三方机构实施河湖健康评估"⟩
theorem rule_fd9a52212196_21 (x : Request) :
    basis check_fd9a52212196_21 x = .allowed ↔ established check_fd9a52212196_21 x :=
  basis_iff check_fd9a52212196_21 x
example : tests check_fd9a52212196_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第四十六条（节选）　当事人对市、区、县水路运输行政管理部门和市航务处、区、县航管署（所）的具体行政行为不服的，可以依照《中华人民共和国行政复议法》、《中华人民共和国行政诉讼法》的规定申请复议或者提起诉讼。
条件许可行为
-/
def check_8e8be50d9280_46 : Rule := ⟨.may, some "当事人对市、区、县水路运输行政管理部门和市航务处、区、县航管署（所）的具体行政行为不服的", none, "依照《中华人民共和国行政复议法》、《中华人民共和国行政诉讼法》的规定申请复议或者提起诉讼"⟩
theorem rule_8e8be50d9280_46 (x : Request) :
    basis check_8e8be50d9280_46 x = .allowed ↔ established check_8e8be50d9280_46 x :=
  basis_iff check_8e8be50d9280_46 x
example : tests check_8e8be50d9280_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第九条（节选）　法律援助机构可以在人民法院、人民检察院和看守所等场所派驻值班律师。
主体许可行为
-/
def check_3d46e120560d_9 : Rule := ⟨.may, none, some "法律援助机构", "在人民法院、人民检察院和看守所等场所派驻值班律师"⟩
theorem rule_3d46e120560d_9 (x : Request) :
    basis check_3d46e120560d_9 x = .allowed ↔ established check_3d46e120560d_9 x :=
  basis_iff check_3d46e120560d_9 x
example : tests check_3d46e120560d_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第十条（节选）　消费者有权要求经营者提供的商品和服务符合保障人身、财产安全的要求。
主体权利行使
-/
def check_f4f5dee5a30b_10 : Rule := ⟨.right, none, some "消费者", "要求经营者提供的商品和服务符合保障人身、财产安全的要求"⟩
theorem rule_f4f5dee5a30b_10 (x : Request) :
    basis check_f4f5dee5a30b_10 x = .entitled ↔ established check_f4f5dee5a30b_10 x :=
  basis_iff check_f4f5dee5a30b_10 x
example : tests check_f4f5dee5a30b_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第十二条（节选）　消费者在自主选择商品或者服务时，有权进行比较、鉴别和挑选。
条件权利行使
-/
def check_f4f5dee5a30b_12 : Rule := ⟨.right, some "消费者在自主选择商品或者服务时", none, "进行比较、鉴别和挑选"⟩
theorem rule_f4f5dee5a30b_12 (x : Request) :
    basis check_f4f5dee5a30b_12 x = .entitled ↔ established check_f4f5dee5a30b_12 x :=
  basis_iff check_f4f5dee5a30b_12 x
example : tests check_f4f5dee5a30b_12 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第十八条（节选）　消费者有权对行业组织制定的行业规则、相关标准、示范合同文本或者经营者共同约定的事项中有关消费者权益的内容提出意见和建议。
主体权利行使
-/
def check_f4f5dee5a30b_18 : Rule := ⟨.right, none, some "消费者", "对行业组织制定的行业规则、相关标准、示范合同文本或者经营者共同约定的事项中有关消费者权益的内容提出意见和建议"⟩
theorem rule_f4f5dee5a30b_18 (x : Request) :
    basis check_f4f5dee5a30b_18 x = .entitled ↔ established check_f4f5dee5a30b_18 x :=
  basis_iff check_f4f5dee5a30b_18 x
example : tests check_f4f5dee5a30b_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第五十七条（节选）　市消保委起诉的，人民检察院可以支持起诉。
条件许可行为
-/
def check_f4f5dee5a30b_57 : Rule := ⟨.may, some "市消保委起诉的", some "人民检察院", "支持起诉"⟩
theorem rule_f4f5dee5a30b_57 (x : Request) :
    basis check_f4f5dee5a30b_57 x = .allowed ↔ established check_f4f5dee5a30b_57 x :=
  basis_iff check_f4f5dee5a30b_57 x
example : tests check_f4f5dee5a30b_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
