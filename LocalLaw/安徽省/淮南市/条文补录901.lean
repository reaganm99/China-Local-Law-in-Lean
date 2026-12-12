import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第二十二条（节选）　当事人不愿协商、调解或者协商、调解不成的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_328fb01f80c8_22 : Rule := ⟨.may, some "当事人不愿协商、调解或者协商、调解不成的", none, "依法向人民法院提起诉讼"⟩
theorem rule_328fb01f80c8_22 (x : Request) :
    basis check_328fb01f80c8_22 x = .allowed ↔ established check_328fb01f80c8_22 x :=
  basis_iff check_328fb01f80c8_22 x
example : tests check_328fb01f80c8_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第三十五条（节选）　学生对学生人身伤害事故负有责任的，学校可以按照学籍管理的规定给予相应的处分；
条件许可行为
-/
def check_328fb01f80c8_35 : Rule := ⟨.may, some "学生对学生人身伤害事故负有责任的", some "学校", "按照学籍管理的规定给予相应的处分"⟩
theorem rule_328fb01f80c8_35 (x : Request) :
    basis check_328fb01f80c8_35 x = .allowed ↔ established check_328fb01f80c8_35 x :=
  basis_iff check_328fb01f80c8_35 x
example : tests check_328fb01f80c8_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第二十二条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_d12bfe2853d5_22 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_d12bfe2853d5_22 (x : Request) :
    basis check_d12bfe2853d5_22 x = .allowed ↔ established check_d12bfe2853d5_22 x :=
  basis_iff check_d12bfe2853d5_22 x
example : tests check_d12bfe2853d5_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第五条（节选）　县、区人民政府及其部门和省级以上开发区（园区）、社会发展综合实验区的管理机构可以依法实施由市人民政府及其部门实施的行政审批事项。
主体许可行为
-/
def check_0e9bc235eedd_5 : Rule := ⟨.may, none, some "县、区人民政府及其部门和省级以上开发区（园区）、社会发展综合实验区的管理机构", "依法实施由市人民政府及其部门实施的行政审批事项"⟩
theorem rule_0e9bc235eedd_5 (x : Request) :
    basis check_0e9bc235eedd_5 x = .allowed ↔ established check_0e9bc235eedd_5 x :=
  basis_iff check_0e9bc235eedd_5 x
example : tests check_0e9bc235eedd_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第三十九条（节选）　住房和城乡建设管理部门、业主、建设单位、物业服务企业可以委托第三方评估机构对物业项目交接和承接查验、物业服务标准、物业服务质量、物业服务费用测算、参与社区治理情况等事项进行评估。
主体许可行为
-/
def check_07db8bafcc31_39 : Rule := ⟨.may, none, some "住房和城乡建设管理部门、业主、建设单位、物业服务企业", "委托第三方评估机构对物业项目交接和承接查验、物业服务标准、物业服务质量、物业服务费用测算、参与社区治理情况等事项进行评估"⟩
theorem rule_07db8bafcc31_39 (x : Request) :
    basis check_07db8bafcc31_39 x = .allowed ↔ established check_07db8bafcc31_39 x :=
  basis_iff check_07db8bafcc31_39 x
example : tests check_07db8bafcc31_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第四十条（节选）　在物业管理区域内发现违反法律、法规、规章以及管理规约行为的，业主、物业使用人有权劝阻、制止、投诉、举报。
条件权利行使
-/
def check_07db8bafcc31_40 : Rule := ⟨.right, some "在物业管理区域内发现违反法律、法规、规章以及管理规约行为的", some "业主、物业使用人", "劝阻、制止、投诉、举报"⟩
theorem rule_07db8bafcc31_40 (x : Request) :
    basis check_07db8bafcc31_40 x = .entitled ↔ established check_07db8bafcc31_40 x :=
  basis_iff check_07db8bafcc31_40 x
example : tests check_07db8bafcc31_40 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第二十三条（节选）　捐赠的社会组织和个人有权了解捐赠资金的使用情况。
主体权利行使
-/
def check_9043f43d9c55_23 : Rule := ⟨.right, none, some "捐赠的社会组织和个人", "了解捐赠资金的使用情况"⟩
theorem rule_9043f43d9c55_23 (x : Request) :
    basis check_9043f43d9c55_23 x = .entitled ↔ established check_9043f43d9c55_23 x :=
  basis_iff check_9043f43d9c55_23 x
example : tests check_9043f43d9c55_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第十八条（节选）　公共资源交易竞争主体或者其他利害关系人对异议的答复不满意的，可以依法向公共资源交易监督管理机构投诉。
条件许可行为
-/
def check_ce3e65f7da7d_18 : Rule := ⟨.may, some "公共资源交易竞争主体或者其他利害关系人对异议的答复不满意的", none, "依法向公共资源交易监督管理机构投诉"⟩
theorem rule_ce3e65f7da7d_18 (x : Request) :
    basis check_ce3e65f7da7d_18 x = .allowed ↔ established check_ce3e65f7da7d_18 x :=
  basis_iff check_ce3e65f7da7d_18 x
example : tests check_ce3e65f7da7d_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第三十九条（节选）　公民、法人或者其他组织有权向城乡规划主管部门、城市管理行政执法部门或者其他有关部门举报违反城乡规划管理的行为。
主体权利行使
-/
def check_52f23aa4c87d_39 : Rule := ⟨.right, none, some "公民、法人或者其他组织", "向城乡规划主管部门、城市管理行政执法部门或者其他有关部门举报违反城乡规划管理的行为"⟩
theorem rule_52f23aa4c87d_39 (x : Request) :
    basis check_52f23aa4c87d_39 x = .entitled ↔ established check_52f23aa4c87d_39 x :=
  basis_iff check_52f23aa4c87d_39 x
example : tests check_52f23aa4c87d_39 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第十六条（节选）　双方有争议的，可以协商解决；
条件许可行为
-/
def check_62594e7cd1ca_16 : Rule := ⟨.may, some "双方有争议的", none, "协商解决"⟩
theorem rule_62594e7cd1ca_16 (x : Request) :
    basis check_62594e7cd1ca_16 x = .allowed ↔ established check_62594e7cd1ca_16 x :=
  basis_iff check_62594e7cd1ca_16 x
example : tests check_62594e7cd1ca_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第二十一条（节选）　用户对水表准确度有异议的，可以向法定检测机构申请检测。
条件许可行为
-/
def check_62594e7cd1ca_21 : Rule := ⟨.may, some "用户对水表准确度有异议的", none, "向法定检测机构申请检测"⟩
theorem rule_62594e7cd1ca_21 (x : Request) :
    basis check_62594e7cd1ca_21 x = .allowed ↔ established check_62594e7cd1ca_21 x :=
  basis_iff check_62594e7cd1ca_21 x
example : tests check_62594e7cd1ca_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第九条（节选）　违法行为人拒不承担代履行费用的，城管执法机构可以依法申请人民法院强制执行。
条件许可行为
-/
def check_8c9f6a70c9f2_9 : Rule := ⟨.may, some "违法行为人拒不承担代履行费用的", some "城管执法机构", "依法申请人民法院强制执行"⟩
theorem rule_8c9f6a70c9f2_9 (x : Request) :
    basis check_8c9f6a70c9f2_9 x = .allowed ↔ established check_8c9f6a70c9f2_9 x :=
  basis_iff check_8c9f6a70c9f2_9 x
example : tests check_8c9f6a70c9f2_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第十八条（节选）　市城市建设档案管理机构可以通过征集、接受捐赠等方式丰富馆藏档案；
主体许可行为
-/
def check_55060b2510ec_18 : Rule := ⟨.may, none, some "市城市建设档案管理机构", "通过征集、接受捐赠等方式丰富馆藏档案"⟩
theorem rule_55060b2510ec_18 (x : Request) :
    basis check_55060b2510ec_18 x = .allowed ↔ established check_55060b2510ec_18 x :=
  basis_iff check_55060b2510ec_18 x
example : tests check_55060b2510ec_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第二十条（节选）　学前教育机构为在学儿童提供就餐服务的，可以收取伙食费。
条件许可行为
-/
def check_ce006ee71984_20 : Rule := ⟨.may, some "学前教育机构为在学儿童提供就餐服务的", none, "收取伙食费"⟩
theorem rule_ce006ee71984_20 (x : Request) :
    basis check_ce006ee71984_20 x = .allowed ↔ established check_ce006ee71984_20 x :=
  basis_iff check_ce006ee71984_20 x
example : tests check_ce006ee71984_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第二十八条（节选）　行政执法人员在查处违法不文明行为时，有权依法要求违法行为人出示有关身份证明文件证实其身份。
条件权利行使
-/
def check_8331c10064b1_28 : Rule := ⟨.right, some "行政执法人员在查处违法不文明行为时", none, "依法要求违法行为人出示有关身份证明文件证实其身份"⟩
theorem rule_8331c10064b1_28 (x : Request) :
    basis check_8331c10064b1_28 x = .entitled ↔ established check_8331c10064b1_28 x :=
  basis_iff check_8331c10064b1_28 x
example : tests check_8331c10064b1_28 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第三十二条（节选）　意见或者建议被采纳的，可以给予表扬、奖励。
条件许可行为
-/
def check_8331c10064b1_32 : Rule := ⟨.may, some "意见或者建议被采纳的", none, "给予表扬、奖励"⟩
theorem rule_8331c10064b1_32 (x : Request) :
    basis check_8331c10064b1_32 x = .allowed ↔ established check_8331c10064b1_32 x :=
  basis_iff check_8331c10064b1_32 x
example : tests check_8331c10064b1_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
