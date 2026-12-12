import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第三十二条（节选）　单位可以制定奖励和报酬规定或者与科研人员约定奖励和报酬的方式、数额和时限。
主体许可行为
-/
def check_dc288d5eb02b_32 : Rule := ⟨.may, none, some "单位", "制定奖励和报酬规定或者与科研人员约定奖励和报酬的方式、数额和时限"⟩
theorem rule_dc288d5eb02b_32 (x : Request) :
    basis check_dc288d5eb02b_32 x = .allowed ↔ established check_dc288d5eb02b_32 x :=
  basis_iff check_dc288d5eb02b_32 x
example : tests check_dc288d5eb02b_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第九条（节选）　对不符合议案基本要求的，可以建议代表修改完善后重新提出或者改作建议、批评和意见提出。
条件许可行为
-/
def check_c2046ba81427_9 : Rule := ⟨.may, some "对不符合议案基本要求的", none, "建议代表修改完善后重新提出或者改作建议、批评和意见提出"⟩
theorem rule_c2046ba81427_9 (x : Request) :
    basis check_c2046ba81427_9 x = .allowed ↔ established check_c2046ba81427_9 x :=
  basis_iff check_c2046ba81427_9 x
example : tests check_c2046ba81427_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第十条（节选）　对不符合议案基本要求的，可以建议代表修改完善后重新提出或者改作建议、批评和意见提出。
条件许可行为
-/
def check_c2046ba81427_10 : Rule := ⟨.may, some "对不符合议案基本要求的", none, "建议代表修改完善后重新提出或者改作建议、批评和意见提出"⟩
theorem rule_c2046ba81427_10 (x : Request) :
    basis check_c2046ba81427_10 x = .allowed ↔ established check_c2046ba81427_10 x :=
  basis_iff check_c2046ba81427_10 x
example : tests check_c2046ba81427_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第十条（节选）　农村集体经济组织可以依法以集体经营性建设用地使用权入股、联营等方式与其他单位和个人共同建设养老服务设施。
主体许可行为
-/
def check_0b0128ef2a8e_10 : Rule := ⟨.may, none, some "农村集体经济组织", "依法以集体经营性建设用地使用权入股、联营等方式与其他单位和个人共同建设养老服务设施"⟩
theorem rule_0b0128ef2a8e_10 (x : Request) :
    basis check_0b0128ef2a8e_10 x = .allowed ↔ established check_0b0128ef2a8e_10 x :=
  basis_iff check_0b0128ef2a8e_10 x
example : tests check_0b0128ef2a8e_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第四十条（节选）　符合条件的养老服务组织可以按照规定申请创业担保贷款。
主体许可行为
-/
def check_0b0128ef2a8e_40 : Rule := ⟨.may, none, some "符合条件的养老服务组织", "按照规定申请创业担保贷款"⟩
theorem rule_0b0128ef2a8e_40 (x : Request) :
    basis check_0b0128ef2a8e_40 x = .allowed ↔ established check_0b0128ef2a8e_40 x :=
  basis_iff check_0b0128ef2a8e_40 x
example : tests check_0b0128ef2a8e_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第三十一条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_87603b381bc0_31 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_87603b381bc0_31 (x : Request) :
    basis check_87603b381bc0_31 x = .allowed ↔ established check_87603b381bc0_31 x :=
  basis_iff check_87603b381bc0_31 x
example : tests check_87603b381bc0_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第六十七条（节选）　专门委员会、常务委员会工作机构可以组织对地方性法规或者其中有关规定进行立法后评估。
主体许可行为
-/
def check_87603b381bc0_67 : Rule := ⟨.may, none, some "专门委员会、常务委员会工作机构", "组织对地方性法规或者其中有关规定进行立法后评估"⟩
theorem rule_87603b381bc0_67 (x : Request) :
    basis check_87603b381bc0_67 x = .allowed ↔ established check_87603b381bc0_67 x :=
  basis_iff check_87603b381bc0_67 x
example : tests check_87603b381bc0_67 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第二十二条（节选）　对危险房屋采取维修加固、拆除等解危措施的，可以提取住房公积金；
条件许可行为
-/
def check_e2a012d66b7d_22 : Rule := ⟨.may, some "对危险房屋采取维修加固、拆除等解危措施的", none, "提取住房公积金"⟩
theorem rule_e2a012d66b7d_22 (x : Request) :
    basis check_e2a012d66b7d_22 x = .allowed ↔ established check_e2a012d66b7d_22 x :=
  basis_iff check_e2a012d66b7d_22 x
example : tests check_e2a012d66b7d_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文节选
第十四条（节选）　对查证属实的，有关行政主管部门可以给予举报人适当奖励。
条件许可行为
-/
def check_c4bf616964bd_14 : Rule := ⟨.may, some "对查证属实的", some "有关行政主管部门", "给予举报人适当奖励"⟩
theorem rule_c4bf616964bd_14 (x : Request) :
    basis check_c4bf616964bd_14 x = .allowed ↔ established check_c4bf616964bd_14 x :=
  basis_iff check_c4bf616964bd_14 x
example : tests check_c4bf616964bd_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文节选
第七条（节选）　赔偿权利人指定的部门或者机构在生态环境损害调查过程中，可以根据相关规定委托或者与赔偿义务人共同委托符合条件的鉴定评估机构出具鉴定意见或者鉴定评估报告。
条件许可行为
-/
def check_7e454b7ad512_7 : Rule := ⟨.may, some "赔偿权利人指定的部门或者机构在生态环境损害调查过程中", none, "根据相关规定委托或者与赔偿义务人共同委托符合条件的鉴定评估机构出具鉴定意见或者鉴定评估报告"⟩
theorem rule_7e454b7ad512_7 (x : Request) :
    basis check_7e454b7ad512_7 x = .allowed ↔ established check_7e454b7ad512_7 x :=
  basis_iff check_7e454b7ad512_7 x
example : tests check_7e454b7ad512_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文节选
第十六条（节选）　生态环境损害无法修复的，赔偿义务人可以按照有关规定开展补植复绿、增殖放流、认购碳汇、提高清洁生产水平等替代修复。
条件许可行为
-/
def check_7e454b7ad512_16 : Rule := ⟨.may, some "生态环境损害无法修复的", some "赔偿义务人", "按照有关规定开展补植复绿、增殖放流、认购碳汇、提高清洁生产水平等替代修复"⟩
theorem rule_7e454b7ad512_16 (x : Request) :
    basis check_7e454b7ad512_16 x = .allowed ↔ established check_7e454b7ad512_16 x :=
  basis_iff check_7e454b7ad512_16 x
example : tests check_7e454b7ad512_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第三十四条（节选）　知识产权纠纷经过依法设立的调解组织调解达成具有民事合同性质协议的，当事人可以依法向人民法院申请确认其效力。
条件许可行为
-/
def check_6d630212b1b1_34 : Rule := ⟨.may, some "知识产权纠纷经过依法设立的调解组织调解达成具有民事合同性质协议的", some "当事人", "依法向人民法院申请确认其效力"⟩
theorem rule_6d630212b1b1_34 (x : Request) :
    basis check_6d630212b1b1_34 x = .allowed ↔ established check_6d630212b1b1_34 x :=
  basis_iff check_6d630212b1b1_34 x
example : tests check_6d630212b1b1_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文节选
第十三条（节选）　食品安全监督管理部门可以依法定期通报第三方平台提供者和入网餐饮服务提供者履行食品安全义务的情况。
主体许可行为
-/
def check_c4a38278fade_13 : Rule := ⟨.may, none, some "食品安全监督管理部门", "依法定期通报第三方平台提供者和入网餐饮服务提供者履行食品安全义务的情况"⟩
theorem rule_c4a38278fade_13 (x : Request) :
    basis check_c4a38278fade_13 x = .allowed ↔ established check_c4a38278fade_13 x :=
  basis_iff check_c4a38278fade_13 x
example : tests check_c4a38278fade_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
