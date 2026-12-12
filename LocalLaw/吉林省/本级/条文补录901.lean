import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第二十一条（节选）　研究开发机构、高等院校及其他组织可以选派优秀专利相关人才到园区、企业开展专利服务及专利的实施和运用活动。
主体许可行为
-/
def check_8ba98cc32898_21 : Rule := ⟨.may, none, some "研究开发机构、高等院校及其他组织", "选派优秀专利相关人才到园区、企业开展专利服务及专利的实施和运用活动"⟩
theorem rule_8ba98cc32898_21 (x : Request) :
    basis check_8ba98cc32898_21 x = .allowed ↔ established check_8ba98cc32898_21 x :=
  basis_iff check_8ba98cc32898_21 x
example : tests check_8ba98cc32898_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第二十八条（节选）　专利权人或者利害关系人有证据证明用户利用网络、电视等服务侵犯其专利权或者假冒专利的，可以通知网络、电视等服务提供者采取删除、屏蔽、断开链接等必要措施予以制止。
条件许可行为
-/
def check_8ba98cc32898_28 : Rule := ⟨.may, some "专利权人或者利害关系人有证据证明用户利用网络、电视等服务侵犯其专利权或者假冒专利的", none, "通知网络、电视等服务提供者采取删除、屏蔽、断开链接等必要措施予以制止"⟩
theorem rule_8ba98cc32898_28 (x : Request) :
    basis check_8ba98cc32898_28 x = .allowed ↔ established check_8ba98cc32898_28 x :=
  basis_iff check_8ba98cc32898_28 x
example : tests check_8ba98cc32898_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第十二条（节选）　不同选区选出的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_337714c0de42_12 : Rule := ⟨.may, none, some "不同选区选出的代表", "酝酿、联合提出候选人"⟩
theorem rule_337714c0de42_12 (x : Request) :
    basis check_337714c0de42_12 x = .allowed ↔ established check_337714c0de42_12 x :=
  basis_iff check_337714c0de42_12 x
example : tests check_337714c0de42_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第三十二条（节选）　人参检验检测机构可以按照国家有关规定开展人参鉴定。
主体许可行为
-/
def check_2e4d9cf7473b_32 : Rule := ⟨.may, none, some "人参检验检测机构", "按照国家有关规定开展人参鉴定"⟩
theorem rule_2e4d9cf7473b_32 (x : Request) :
    basis check_2e4d9cf7473b_32 x = .allowed ↔ established check_2e4d9cf7473b_32 x :=
  basis_iff check_2e4d9cf7473b_32 x
example : tests check_2e4d9cf7473b_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第五十条（节选）　县级以上人民政府相关部门可以按照规定通过政府购买服务方式为高层次人才提供便利服务。
主体许可行为
-/
def check_50c38a60dc92_50 : Rule := ⟨.may, none, some "县级以上人民政府相关部门", "按照规定通过政府购买服务方式为高层次人才提供便利服务"⟩
theorem rule_50c38a60dc92_50 (x : Request) :
    basis check_50c38a60dc92_50 x = .allowed ↔ established check_50c38a60dc92_50 x :=
  basis_iff check_50c38a60dc92_50 x
example : tests check_50c38a60dc92_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第三十二条（节选）　专门委员会举行会议时，可以根据需要邀请省人民代表大会代表、专家学者、有关部门负责人或者相关人员列席会议。
条件许可行为
-/
def check_3f7a809d3a08_32 : Rule := ⟨.may, some "专门委员会举行会议时", none, "根据需要邀请省人民代表大会代表、专家学者、有关部门负责人或者相关人员列席会议"⟩
theorem rule_3f7a809d3a08_32 (x : Request) :
    basis check_3f7a809d3a08_32 x = .allowed ↔ established check_3f7a809d3a08_32 x :=
  basis_iff check_3f7a809d3a08_32 x
example : tests check_3f7a809d3a08_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第六条（节选）　在省人民代表大会闭会期间，可以任免省人大专门委员会的个别副主任委员和部分委员。
条件许可行为
-/
def check_9dd387639822_6 : Rule := ⟨.may, some "在省人民代表大会闭会期间", none, "任免省人大专门委员会的个别副主任委员和部分委员"⟩
theorem rule_9dd387639822_6 (x : Request) :
    basis check_9dd387639822_6 x = .allowed ↔ established check_9dd387639822_6 x :=
  basis_iff check_9dd387639822_6 x
example : tests check_9dd387639822_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第五条（节选）　有特殊需要时，可以临时召集会议。
条件许可行为
-/
def check_f38deb8c9401_5 : Rule := ⟨.may, some "有特殊需要时", none, "临时召集会议"⟩
theorem rule_f38deb8c9401_5 (x : Request) :
    basis check_f38deb8c9401_5 x = .allowed ↔ established check_f38deb8c9401_5 x :=
  basis_iff check_f38deb8c9401_5 x
example : tests check_f38deb8c9401_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第六十条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_d63fdf5fb53d_60 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_d63fdf5fb53d_60 (x : Request) :
    basis check_d63fdf5fb53d_60 x = .allowed ↔ established check_d63fdf5fb53d_60 x :=
  basis_iff check_d63fdf5fb53d_60 x
example : tests check_d63fdf5fb53d_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第二十一条（节选）　企业经济效益增长的，可以通过工资集体协商适度增加职工工资。
条件许可行为
-/
def check_044effc70ce4_21 : Rule := ⟨.may, some "企业经济效益增长的", none, "通过工资集体协商适度增加职工工资"⟩
theorem rule_044effc70ce4_21 (x : Request) :
    basis check_044effc70ce4_21 x = .allowed ↔ established check_044effc70ce4_21 x :=
  basis_iff check_044effc70ce4_21 x
example : tests check_044effc70ce4_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第四十二条（节选）　争议双方不愿协商、协商不成或者达成和解协议后不履行的，可以依法提请调解、申请仲裁、提起诉讼。
条件许可行为
-/
def check_044effc70ce4_42 : Rule := ⟨.may, some "争议双方不愿协商、协商不成或者达成和解协议后不履行的", none, "依法提请调解、申请仲裁、提起诉讼"⟩
theorem rule_044effc70ce4_42 (x : Request) :
    basis check_044effc70ce4_42 x = .allowed ↔ established check_044effc70ce4_42 x :=
  basis_iff check_044effc70ce4_42 x
example : tests check_044effc70ce4_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第十七条（节选）　经营主体因自然灾害、事故灾难、公共卫生事件、社会安全事件等原因造成经营困难的，可以按照国家有关规定向登记机关办理歇业备案。
条件许可行为
-/
def check_f3f86511181f_17 : Rule := ⟨.may, some "经营主体因自然灾害、事故灾难、公共卫生事件、社会安全事件等原因造成经营困难的", none, "按照国家有关规定向登记机关办理歇业备案"⟩
theorem rule_f3f86511181f_17 (x : Request) :
    basis check_f3f86511181f_17 x = .allowed ↔ established check_f3f86511181f_17 x :=
  basis_iff check_f3f86511181f_17 x
example : tests check_f3f86511181f_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第九十一条（节选）　对存在损害营商环境行为的，县级以上人民政府营商环境建设主管部门可以责令同级部门或者下级人民政府有关部门改正；
条件许可行为
-/
def check_f3f86511181f_91 : Rule := ⟨.may, some "对存在损害营商环境行为的", some "县级以上人民政府营商环境建设主管部门", "责令同级部门或者下级人民政府有关部门改正"⟩
theorem rule_f3f86511181f_91 (x : Request) :
    basis check_f3f86511181f_91 x = .allowed ↔ established check_f3f86511181f_91 x :=
  basis_iff check_f3f86511181f_91 x
example : tests check_f3f86511181f_91 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第五十三条（节选）　中小企业可以向社会公开收费和罚款单据等信息。
主体许可行为
-/
def check_29f2b5dcb97a_53 : Rule := ⟨.may, none, some "中小企业", "向社会公开收费和罚款单据等信息"⟩
theorem rule_29f2b5dcb97a_53 (x : Request) :
    basis check_29f2b5dcb97a_53 x = .allowed ↔ established check_29f2b5dcb97a_53 x :=
  basis_iff check_29f2b5dcb97a_53 x
example : tests check_29f2b5dcb97a_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第三十条（节选）　县级以上人民政府卫生主管部门可以采取巡查、抽查等方式对本行政区域内保健用品生产经营活动进行监督检查。
主体许可行为
-/
def check_ab354f853351_30 : Rule := ⟨.may, none, some "县级以上人民政府卫生主管部门", "采取巡查、抽查等方式对本行政区域内保健用品生产经营活动进行监督检查"⟩
theorem rule_ab354f853351_30 (x : Request) :
    basis check_ab354f853351_30 x = .allowed ↔ established check_ab354f853351_30 x :=
  basis_iff check_ab354f853351_30 x
example : tests check_ab354f853351_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第三十六条（节选）　公共体育设施管理单位在提供服务过程中有服务成本开支的，可以适当收取成本费用。
条件许可行为
-/
def check_1924b68527be_36 : Rule := ⟨.may, some "公共体育设施管理单位在提供服务过程中有服务成本开支的", none, "适当收取成本费用"⟩
theorem rule_1924b68527be_36 (x : Request) :
    basis check_1924b68527be_36 x = .allowed ↔ established check_1924b68527be_36 x :=
  basis_iff check_1924b68527be_36 x
example : tests check_1924b68527be_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第十四条（节选）　公证机构可以办理公证法第十一条、第十二条规定的公证事项和事务。
主体许可行为
-/
def check_250f28f7f8c9_14 : Rule := ⟨.may, none, some "公证机构", "办理公证法第十一条、第十二条规定的公证事项和事务"⟩
theorem rule_250f28f7f8c9_14 (x : Request) :
    basis check_250f28f7f8c9_14 x = .allowed ↔ established check_250f28f7f8c9_14 x :=
  basis_iff check_250f28f7f8c9_14 x
example : tests check_250f28f7f8c9_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第二十九条（节选）　当事人因为特殊情况不能亲自到公证机构办理公证的，公证机构可以根据实际情况指派公证员到现场为其办理公证。
条件许可行为
-/
def check_250f28f7f8c9_29 : Rule := ⟨.may, some "当事人因为特殊情况不能亲自到公证机构办理公证的", some "公证机构", "根据实际情况指派公证员到现场为其办理公证"⟩
theorem rule_250f28f7f8c9_29 (x : Request) :
    basis check_250f28f7f8c9_29 x = .allowed ↔ established check_250f28f7f8c9_29 x :=
  basis_iff check_250f28f7f8c9_29 x
example : tests check_250f28f7f8c9_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第三十四条（节选）　当事人、公证事项的利害关系人认为公证书有错误的，可以向出具公证书的公证机构提出复查。
条件许可行为
-/
def check_250f28f7f8c9_34 : Rule := ⟨.may, some "当事人、公证事项的利害关系人认为公证书有错误的", none, "向出具公证书的公证机构提出复查"⟩
theorem rule_250f28f7f8c9_34 (x : Request) :
    basis check_250f28f7f8c9_34 x = .allowed ↔ established check_250f28f7f8c9_34 x :=
  basis_iff check_250f28f7f8c9_34 x
example : tests check_250f28f7f8c9_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第六十八条（节选）　当事人自行消除违法状态确有困难的，可以委托第三人或者交通运输主管部门协助消除违法状态。
条件许可行为
-/
def check_7a7bb120f123_68 : Rule := ⟨.may, some "当事人自行消除违法状态确有困难的", none, "委托第三人或者交通运输主管部门协助消除违法状态"⟩
theorem rule_7a7bb120f123_68 (x : Request) :
    basis check_7a7bb120f123_68 x = .allowed ↔ established check_7a7bb120f123_68 x :=
  basis_iff check_7a7bb120f123_68 x
example : tests check_7a7bb120f123_68 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_d11e8bc92dbf_26 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_d11e8bc92dbf_26 (x : Request) :
    basis check_d11e8bc92dbf_26 x = .allowed ↔ established check_d11e8bc92dbf_26 x :=
  basis_iff check_d11e8bc92dbf_26 x
example : tests check_d11e8bc92dbf_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第十八条（节选）　县级人民政府民政部门可以按照有关规定将城镇居住区配套建设、配置的社区养老服务设施通过公开竞争等方式无偿或者低价有偿委托养老服务组织运营。
主体许可行为
-/
def check_7b8e5a0b6768_18 : Rule := ⟨.may, none, some "县级人民政府民政部门", "按照有关规定将城镇居住区配套建设、配置的社区养老服务设施通过公开竞争等方式无偿或者低价有偿委托养老服务组织运营"⟩
theorem rule_7b8e5a0b6768_18 (x : Request) :
    basis check_7b8e5a0b6768_18 x = .allowed ↔ established check_7b8e5a0b6768_18 x :=
  basis_iff check_7b8e5a0b6768_18 x
example : tests check_7b8e5a0b6768_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第二十条（节选）　申请者具备试验能力且试验品种是自有品种的，可以按照国务院农业农村主管部门有关规定自行开展品种试验。
条件许可行为
-/
def check_77ac511e913e_20 : Rule := ⟨.may, some "申请者具备试验能力且试验品种是自有品种的", none, "按照国务院农业农村主管部门有关规定自行开展品种试验"⟩
theorem rule_77ac511e913e_20 (x : Request) :
    basis check_77ac511e913e_20 x = .allowed ↔ established check_77ac511e913e_20 x :=
  basis_iff check_77ac511e913e_20 x
example : tests check_77ac511e913e_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第十四条（节选）　县级农村审计机构可以组织对村民委员会成员进行任期和离任经济责任审计。
主体许可行为
-/
def check_533c0384460f_14 : Rule := ⟨.may, none, some "县级农村审计机构", "组织对村民委员会成员进行任期和离任经济责任审计"⟩
theorem rule_533c0384460f_14 (x : Request) :
    basis check_533c0384460f_14 x = .allowed ↔ established check_533c0384460f_14 x :=
  basis_iff check_533c0384460f_14 x
example : tests check_533c0384460f_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第三十二条（节选）　被审计单位和个人对农村审计机构作出的审计结论和处理决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_533c0384460f_32 : Rule := ⟨.may, some "被审计单位和个人对农村审计机构作出的审计结论和处理决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_533c0384460f_32 (x : Request) :
    basis check_533c0384460f_32 x = .allowed ↔ established check_533c0384460f_32 x :=
  basis_iff check_533c0384460f_32 x
example : tests check_533c0384460f_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第二十五条（节选）　内部成员均不接受转包或者转让的，可以向本集体经济组织之外转包或者转让。
条件许可行为
-/
def check_4d9ebb1a4ac5_25 : Rule := ⟨.may, some "内部成员均不接受转包或者转让的", none, "向本集体经济组织之外转包或者转让"⟩
theorem rule_4d9ebb1a4ac5_25 (x : Request) :
    basis check_4d9ebb1a4ac5_25 x = .allowed ↔ established check_4d9ebb1a4ac5_25 x :=
  basis_iff check_4d9ebb1a4ac5_25 x
example : tests check_4d9ebb1a4ac5_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第四条（节选）　县级以上人民政府劳动保障主管部门可以委托符合监察执法条件的组织实施劳动保障监察。
主体许可行为
-/
def check_83574a9fca6b_4 : Rule := ⟨.may, none, some "县级以上人民政府劳动保障主管部门", "委托符合监察执法条件的组织实施劳动保障监察"⟩
theorem rule_83574a9fca6b_4 (x : Request) :
    basis check_83574a9fca6b_4 x = .allowed ↔ established check_83574a9fca6b_4 x :=
  basis_iff check_83574a9fca6b_4 x
example : tests check_83574a9fca6b_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第二十条（节选）　用人单位和就业中介服务机构逾期不履行行政处罚决定的，劳动保障主管部门可以依法申请人民法院强制执行。
条件许可行为
-/
def check_83574a9fca6b_20 : Rule := ⟨.may, some "用人单位和就业中介服务机构逾期不履行行政处罚决定的", some "劳动保障主管部门", "依法申请人民法院强制执行"⟩
theorem rule_83574a9fca6b_20 (x : Request) :
    basis check_83574a9fca6b_20 x = .allowed ↔ established check_83574a9fca6b_20 x :=
  basis_iff check_83574a9fca6b_20 x
example : tests check_83574a9fca6b_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第十二条（节选）　因特殊原因法定代表人或者主要负责人不能签字的，可以书面委托他人代签。
条件许可行为
-/
def check_3d8c3a79e706_12 : Rule := ⟨.may, some "因特殊原因法定代表人或者主要负责人不能签字的", none, "书面委托他人代签"⟩
theorem rule_3d8c3a79e706_12 (x : Request) :
    basis check_3d8c3a79e706_12 x = .allowed ↔ established check_3d8c3a79e706_12 x :=
  basis_iff check_3d8c3a79e706_12 x
example : tests check_3d8c3a79e706_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第三十七条（节选）　县级以上人民政府可以从保护资金中对历史建筑的维护和修缮给予补助。
主体许可行为
-/
def check_cb72b751a051_37 : Rule := ⟨.may, none, some "县级以上人民政府", "从保护资金中对历史建筑的维护和修缮给予补助"⟩
theorem rule_cb72b751a051_37 (x : Request) :
    basis check_cb72b751a051_37 x = .allowed ↔ established check_cb72b751a051_37 x :=
  basis_iff check_cb72b751a051_37 x
example : tests check_cb72b751a051_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第三十一条（节选）　各政党、各人民团体可以联合或者单独推荐代表候选人；
主体许可行为
-/
def check_b609e7393bec_31 : Rule := ⟨.may, none, some "各政党、各人民团体", "联合或者单独推荐代表候选人"⟩
theorem rule_b609e7393bec_31 (x : Request) :
    basis check_b609e7393bec_31 x = .allowed ↔ established check_b609e7393bec_31 x :=
  basis_iff check_b609e7393bec_31 x
example : tests check_b609e7393bec_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第三十九条（节选）　选民如果是文盲或者因残疾不能写选票的，可以委托他信任的人代写。
条件许可行为
-/
def check_b609e7393bec_39 : Rule := ⟨.may, some "选民如果是文盲或者因残疾不能写选票的", none, "委托他信任的人代写"⟩
theorem rule_b609e7393bec_39 (x : Request) :
    basis check_b609e7393bec_39 x = .allowed ↔ established check_b609e7393bec_39 x :=
  basis_iff check_b609e7393bec_39 x
example : tests check_b609e7393bec_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第九条（节选）　单位和个人认捐、认养保护古树名木的，可以在一定期限内标注、署名。
条件许可行为
-/
def check_0a1b5ce57a17_9 : Rule := ⟨.may, some "单位和个人认捐、认养保护古树名木的", none, "在一定期限内标注、署名"⟩
theorem rule_0a1b5ce57a17_9 (x : Request) :
    basis check_0a1b5ce57a17_9 x = .allowed ↔ established check_0a1b5ce57a17_9 x :=
  basis_iff check_0a1b5ce57a17_9 x
example : tests check_0a1b5ce57a17_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第十五条（节选）　人民政府、监察委员会、人民法院、人民检察院对人大常委会就重大事项作出的决议、决定和提出的审议意见不执行、不办理的，人大常委会可以依法实施监督。
条件许可行为
-/
def check_f34db8474072_15 : Rule := ⟨.may, some "人民政府、监察委员会、人民法院、人民检察院对人大常委会就重大事项作出的决议、决定和提出的审议意见不执行、不办理的", some "人大常委会", "依法实施监督"⟩
theorem rule_f34db8474072_15 (x : Request) :
    basis check_f34db8474072_15 x = .allowed ↔ established check_f34db8474072_15 x :=
  basis_iff check_f34db8474072_15 x
example : tests check_f34db8474072_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第十四条（节选）　上级土地行政主管部门可以处理下级土地行政主管部门和乡（镇）人民政府管辖的案件；
主体许可行为
-/
def check_f912aa76fab2_14 : Rule := ⟨.may, none, some "上级土地行政主管部门", "处理下级土地行政主管部门和乡（镇）人民政府管辖的案件"⟩
theorem rule_f912aa76fab2_14 (x : Request) :
    basis check_f912aa76fab2_14 x = .allowed ↔ established check_f912aa76fab2_14 x :=
  basis_iff check_f912aa76fab2_14 x
example : tests check_f912aa76fab2_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第二十条（节选）　监察人员可以收集、调取与案件有关的原始凭证。
主体许可行为
-/
def check_f912aa76fab2_20 : Rule := ⟨.may, none, some "监察人员", "收集、调取与案件有关的原始凭证"⟩
theorem rule_f912aa76fab2_20 (x : Request) :
    basis check_f912aa76fab2_20 x = .allowed ↔ established check_f912aa76fab2_20 x :=
  basis_iff check_f912aa76fab2_20 x
example : tests check_f912aa76fab2_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第二十七条（节选）　采取上述方式无法送达的，可以邮寄送达或者公告送达。
条件许可行为
-/
def check_f912aa76fab2_27 : Rule := ⟨.may, some "采取上述方式无法送达的", none, "邮寄送达或者公告送达"⟩
theorem rule_f912aa76fab2_27 (x : Request) :
    basis check_f912aa76fab2_27 x = .allowed ↔ established check_f912aa76fab2_27 x :=
  basis_iff check_f912aa76fab2_27 x
example : tests check_f912aa76fab2_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第三十三条（节选）　当事人对土地行政主管部门作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_f912aa76fab2_33 : Rule := ⟨.may, some "当事人对土地行政主管部门作出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_f912aa76fab2_33 (x : Request) :
    basis check_f912aa76fab2_33 x = .allowed ↔ established check_f912aa76fab2_33 x :=
  basis_iff check_f912aa76fab2_33 x
example : tests check_f912aa76fab2_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第四十七条（节选）　设区的市、自治州人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_cd18224d19e5_47 : Rule := ⟨.may, none, some "设区的市、自治州人民代表大会及其常务委员会", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_cd18224d19e5_47 (x : Request) :
    basis check_cd18224d19e5_47 x = .allowed ↔ established check_cd18224d19e5_47 x :=
  basis_iff check_cd18224d19e5_47 x
example : tests check_cd18224d19e5_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第六十三条（节选）　立法项目库中的立法项目条件成熟时，可以纳入立法规划和立法计划。
条件许可行为
-/
def check_cd18224d19e5_63 : Rule := ⟨.may, some "立法项目库中的立法项目条件成熟时", none, "纳入立法规划和立法计划"⟩
theorem rule_cd18224d19e5_63 (x : Request) :
    basis check_cd18224d19e5_63 x = .allowed ↔ established check_cd18224d19e5_63 x :=
  basis_iff check_cd18224d19e5_63 x
example : tests check_cd18224d19e5_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第七十六条（节选）　有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_cd18224d19e5_76 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_cd18224d19e5_76 (x : Request) :
    basis check_cd18224d19e5_76 x = .allowed ↔ established check_cd18224d19e5_76 x :=
  basis_iff check_cd18224d19e5_76 x
example : tests check_cd18224d19e5_76 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第十九条（节选）　城市交通运输主管部门可以通过招投标或者直接许可的方式确定城市公共汽电车客运线路经营者。
主体许可行为
-/
def check_4f7b9d5e80c3_19 : Rule := ⟨.may, none, some "城市交通运输主管部门", "通过招投标或者直接许可的方式确定城市公共汽电车客运线路经营者"⟩
theorem rule_4f7b9d5e80c3_19 (x : Request) :
    basis check_4f7b9d5e80c3_19 x = .allowed ↔ established check_4f7b9d5e80c3_19 x :=
  basis_iff check_4f7b9d5e80c3_19 x
example : tests check_4f7b9d5e80c3_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第二十六条（节选）　就劳动、人事关系发生争议的，可以向依法设立在企业、乡镇、街道的具有劳动争议调解职能的组织申请调解。
条件许可行为
-/
def check_7e9aa5386f95_26 : Rule := ⟨.may, some "就劳动、人事关系发生争议的", none, "向依法设立在企业、乡镇、街道的具有劳动争议调解职能的组织申请调解"⟩
theorem rule_7e9aa5386f95_26 (x : Request) :
    basis check_7e9aa5386f95_26 x = .allowed ↔ established check_7e9aa5386f95_26 x :=
  basis_iff check_7e9aa5386f95_26 x
example : tests check_7e9aa5386f95_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第二十八条（节选）　发生农村土地承包经营纠纷的，可以向农村土地承包仲裁委员会申请仲裁；
条件许可行为
-/
def check_7e9aa5386f95_28 : Rule := ⟨.may, some "发生农村土地承包经营纠纷的", none, "向农村土地承包仲裁委员会申请仲裁"⟩
theorem rule_7e9aa5386f95_28 (x : Request) :
    basis check_7e9aa5386f95_28 x = .allowed ↔ established check_7e9aa5386f95_28 x :=
  basis_iff check_7e9aa5386f95_28 x
example : tests check_7e9aa5386f95_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第三十一条（节选）　和解协议、调解协议具有给付内容的，双方当事人可以向公证机构申请办理具有强制执行效力的债权文书公证。
条件许可行为
-/
def check_7e9aa5386f95_31 : Rule := ⟨.may, some "和解协议、调解协议具有给付内容的", some "双方当事人", "向公证机构申请办理具有强制执行效力的债权文书公证"⟩
theorem rule_7e9aa5386f95_31 (x : Request) :
    basis check_7e9aa5386f95_31 x = .allowed ↔ established check_7e9aa5386f95_31 x :=
  basis_iff check_7e9aa5386f95_31 x
example : tests check_7e9aa5386f95_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第三十八条（节选）　当事人对民商事仲裁裁决不服的，可以依法申请人民法院撤销或者不予执行；
条件许可行为
-/
def check_7e9aa5386f95_38 : Rule := ⟨.may, some "当事人对民商事仲裁裁决不服的", none, "依法申请人民法院撤销或者不予执行"⟩
theorem rule_7e9aa5386f95_38 (x : Request) :
    basis check_7e9aa5386f95_38 x = .allowed ↔ established check_7e9aa5386f95_38 x :=
  basis_iff check_7e9aa5386f95_38 x
example : tests check_7e9aa5386f95_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第三十九条（节选）　当事人对行政机关裁决不服的，可以依法申请行政复议或者向人民法院提起行政诉讼；
条件许可行为
-/
def check_7e9aa5386f95_39 : Rule := ⟨.may, some "当事人对行政机关裁决不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_7e9aa5386f95_39 (x : Request) :
    basis check_7e9aa5386f95_39 x = .allowed ↔ established check_7e9aa5386f95_39 x :=
  basis_iff check_7e9aa5386f95_39 x
example : tests check_7e9aa5386f95_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第四十条（节选）　人民法院可以会同相关部门建立健全诉讼案件特邀调解工作机制。
主体许可行为
-/
def check_7e9aa5386f95_40 : Rule := ⟨.may, none, some "人民法院", "会同相关部门建立健全诉讼案件特邀调解工作机制"⟩
theorem rule_7e9aa5386f95_40 (x : Request) :
    basis check_7e9aa5386f95_40 x = .allowed ↔ established check_7e9aa5386f95_40 x :=
  basis_iff check_7e9aa5386f95_40 x
example : tests check_7e9aa5386f95_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第十四条（节选）　县级以上人民政府可以通过购买服务、以奖代补、减免租金、鼓励公办教师到民办、合办学前教育机构支教等方式扶持民办、合办学前教育的发展。
主体许可行为
-/
def check_fa9cb7ce2361_14 : Rule := ⟨.may, none, some "县级以上人民政府", "通过购买服务、以奖代补、减免租金、鼓励公办教师到民办、合办学前教育机构支教等方式扶持民办、合办学前教育的发展"⟩
theorem rule_fa9cb7ce2361_14 (x : Request) :
    basis check_fa9cb7ce2361_14 x = .allowed ↔ established check_fa9cb7ce2361_14 x :=
  basis_iff check_fa9cb7ce2361_14 x
example : tests check_fa9cb7ce2361_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第三十四条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_1ad0fbf75278_34 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1ad0fbf75278_34 (x : Request) :
    basis check_1ad0fbf75278_34 x = .allowed ↔ established check_1ad0fbf75278_34 x :=
  basis_iff check_1ad0fbf75278_34 x
example : tests check_1ad0fbf75278_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第十条（节选）　代表在本级人民代表大会审议各项议案、报告和其他议题时，可以就审议内容的相关问题向本级有关国家机关提出询问。
条件许可行为
-/
def check_1ff4c66268bc_10 : Rule := ⟨.may, some "代表在本级人民代表大会审议各项议案、报告和其他议题时", none, "就审议内容的相关问题向本级有关国家机关提出询问"⟩
theorem rule_1ff4c66268bc_10 (x : Request) :
    basis check_1ff4c66268bc_10 x = .allowed ↔ established check_1ff4c66268bc_10 x :=
  basis_iff check_1ff4c66268bc_10 x
example : tests check_1ff4c66268bc_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第十四条（节选）　县级以上地方各级人民代表大会代表有权依照法定程序提出对本级人民代表大会常务委员会组成人员、人民政府组成人员、人民法院院长、人民检察院检察长以及本级人民代表大会选出的上一级人民代表大会代表的罢免案。
主体权利行使
-/
def check_1ff4c66268bc_14 : Rule := ⟨.right, none, some "县级以上地方各级人民代表大会代表", "依照法定程序提出对本级人民代表大会常务委员会组成人员、人民政府组成人员、人民法院院长、人民检察院检察长以及本级人民代表大会选出的上一级人民代表大会代表的罢免案"⟩
theorem rule_1ff4c66268bc_14 (x : Request) :
    basis check_1ff4c66268bc_14 x = .entitled ↔ established check_1ff4c66268bc_14 x :=
  basis_iff check_1ff4c66268bc_14 x
example : tests check_1ff4c66268bc_14 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第十六条（节选）　县级以上地方各级人民代表大会代表有权依法提议组织关于特定问题的调查委员会。
主体权利行使
-/
def check_1ff4c66268bc_16 : Rule := ⟨.right, none, some "县级以上地方各级人民代表大会代表", "依法提议组织关于特定问题的调查委员会"⟩
theorem rule_1ff4c66268bc_16 (x : Request) :
    basis check_1ff4c66268bc_16 x = .entitled ↔ established check_1ff4c66268bc_16 x :=
  basis_iff check_1ff4c66268bc_16 x
example : tests check_1ff4c66268bc_16 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第二十九条（节选）　县级以上地方各级人民代表大会代表视察时，可以提出约见本级或者下级国家机关负责人。
条件许可行为
-/
def check_1ff4c66268bc_29 : Rule := ⟨.may, some "县级以上地方各级人民代表大会代表视察时", none, "提出约见本级或者下级国家机关负责人"⟩
theorem rule_1ff4c66268bc_29 (x : Request) :
    basis check_1ff4c66268bc_29 x = .allowed ↔ established check_1ff4c66268bc_29 x :=
  basis_iff check_1ff4c66268bc_29 x
example : tests check_1ff4c66268bc_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第四十三条（节选）　下级人民代表大会代表可以参加上级人民代表大会常务委员会组织的代表履职学习。
主体许可行为
-/
def check_1ff4c66268bc_43 : Rule := ⟨.may, none, some "下级人民代表大会代表", "参加上级人民代表大会常务委员会组织的代表履职学习"⟩
theorem rule_1ff4c66268bc_43 (x : Request) :
    basis check_1ff4c66268bc_43 x = .allowed ↔ established check_1ff4c66268bc_43 x :=
  basis_iff check_1ff4c66268bc_43 x
example : tests check_1ff4c66268bc_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文节选
第十四条（节选）　违反规定的，公安机关等相关单位可以依法实施干扰、截控、捕获和摧毁等安全防范措施。
条件许可行为
-/
def check_78b7ebe0ec96_14 : Rule := ⟨.may, some "违反规定的", some "公安机关等相关单位", "依法实施干扰、截控、捕获和摧毁等安全防范措施"⟩
theorem rule_78b7ebe0ec96_14 (x : Request) :
    basis check_78b7ebe0ec96_14 x = .allowed ↔ established check_78b7ebe0ec96_14 x :=
  basis_iff check_78b7ebe0ec96_14 x
example : tests check_78b7ebe0ec96_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第三十九条（节选）　参加执法检查的人民代表大会代表可以列席会议。
主体许可行为
-/
def check_8c311be551e7_39 : Rule := ⟨.may, none, some "参加执法检查的人民代表大会代表", "列席会议"⟩
theorem rule_8c311be551e7_39 (x : Request) :
    basis check_8c311be551e7_39 x = .allowed ↔ established check_8c311be551e7_39 x :=
  basis_iff check_8c311be551e7_39 x
example : tests check_8c311be551e7_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第九条（节选）　被派遣劳动者可以加入劳务派遣单位的工会或者用工单位的工会。
主体许可行为
-/
def check_bef7a32f49c4_9 : Rule := ⟨.may, none, some "被派遣劳动者", "加入劳务派遣单位的工会或者用工单位的工会"⟩
theorem rule_bef7a32f49c4_9 (x : Request) :
    basis check_bef7a32f49c4_9 x = .allowed ↔ established check_bef7a32f49c4_9 x :=
  basis_iff check_bef7a32f49c4_9 x
example : tests check_bef7a32f49c4_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第十一条（节选）　职工人数较多的，可以配备专职工会主席。
条件许可行为
-/
def check_bef7a32f49c4_11 : Rule := ⟨.may, some "职工人数较多的", none, "配备专职工会主席"⟩
theorem rule_bef7a32f49c4_11 (x : Request) :
    basis check_bef7a32f49c4_11 x = .allowed ↔ established check_bef7a32f49c4_11 x :=
  basis_iff check_bef7a32f49c4_11 x
example : tests check_bef7a32f49c4_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第十七条（节选）　发现企业、事业单位、社会组织的劳动条件、安全卫生设施和劳动保护用品的配备不符合规定的，有权提出意见。
条件权利行使
-/
def check_bef7a32f49c4_17 : Rule := ⟨.right, some "发现企业、事业单位、社会组织的劳动条件、安全卫生设施和劳动保护用品的配备不符合规定的", none, "提出意见"⟩
theorem rule_bef7a32f49c4_17 (x : Request) :
    basis check_bef7a32f49c4_17 x = .entitled ↔ established check_bef7a32f49c4_17 x :=
  basis_iff check_bef7a32f49c4_17 x
example : tests check_bef7a32f49c4_17 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第十三条（节选）　村民代表可以连选连任。
主体许可行为
-/
def check_0b03233960e6_13 : Rule := ⟨.may, none, some "村民代表", "连选连任"⟩
theorem rule_0b03233960e6_13 (x : Request) :
    basis check_0b03233960e6_13 x = .allowed ↔ established check_0b03233960e6_13 x :=
  basis_iff check_0b03233960e6_13 x
example : tests check_0b03233960e6_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第五十四条（节选）　当事人对行政处罚决定不服的，可以在法定期限内申请行政复议或者提起诉讼。
条件许可行为
-/
def check_6661b50fcd3a_54 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "在法定期限内申请行政复议或者提起诉讼"⟩
theorem rule_6661b50fcd3a_54 (x : Request) :
    basis check_6661b50fcd3a_54 x = .allowed ↔ established check_6661b50fcd3a_54 x :=
  basis_iff check_6661b50fcd3a_54 x
example : tests check_6661b50fcd3a_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第十条（节选）　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以依法申请行政复议。
条件许可行为
-/
def check_2a25dc7ad2b1_10 : Rule := ⟨.may, some "集会、游行、示威的负责人对主管机关不许可的决定不服的", none, "依法申请行政复议"⟩
theorem rule_2a25dc7ad2b1_10 (x : Request) :
    basis check_2a25dc7ad2b1_10 x = .allowed ↔ established check_2a25dc7ad2b1_10 x :=
  basis_iff check_2a25dc7ad2b1_10 x
example : tests check_2a25dc7ad2b1_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第三十一条（节选）　公共就业服务机构可以按照规定申请公共就业服务专项扶持经费。
主体许可行为
-/
def check_e90f7417c287_31 : Rule := ⟨.may, none, some "公共就业服务机构", "按照规定申请公共就业服务专项扶持经费"⟩
theorem rule_e90f7417c287_31 (x : Request) :
    basis check_e90f7417c287_31 x = .allowed ↔ established check_e90f7417c287_31 x :=
  basis_iff check_e90f7417c287_31 x
example : tests check_e90f7417c287_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第四条（节选）　住房和城乡建设主管部门可以依法委托其所属的有关机构具体实施对工程质量、安全生产、勘察设计、招标投标、工程抗震、造价、施工、散装水泥、墙体改革、城建档案等事项的监督管理工作。
主体许可行为
-/
def check_251b2e9bf458_4 : Rule := ⟨.may, none, some "住房和城乡建设主管部门", "依法委托其所属的有关机构具体实施对工程质量、安全生产、勘察设计、招标投标、工程抗震、造价、施工、散装水泥、墙体改革、城建档案等事项的监督管理工作"⟩
theorem rule_251b2e9bf458_4 (x : Request) :
    basis check_251b2e9bf458_4 x = .allowed ↔ established check_251b2e9bf458_4 x :=
  basis_iff check_251b2e9bf458_4 x
example : tests check_251b2e9bf458_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第九条（节选）　具备勘察、设计或者施工资质的单位自行投资工程项目的，可以承担其资质许可范围内的业务。
条件许可行为
-/
def check_251b2e9bf458_9 : Rule := ⟨.may, some "具备勘察、设计或者施工资质的单位自行投资工程项目的", none, "承担其资质许可范围内的业务"⟩
theorem rule_251b2e9bf458_9 (x : Request) :
    basis check_251b2e9bf458_9 x = .allowed ↔ established check_251b2e9bf458_9 x :=
  basis_iff check_251b2e9bf458_9 x
example : tests check_251b2e9bf458_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第四十二条（节选）　对从业后资质条件发生变化的，可以按照规定权限和程序调整其资质等级或者注销其资质证书。
条件许可行为
-/
def check_35b941641280_42 : Rule := ⟨.may, some "对从业后资质条件发生变化的", none, "按照规定权限和程序调整其资质等级或者注销其资质证书"⟩
theorem rule_35b941641280_42 (x : Request) :
    basis check_35b941641280_42 x = .allowed ↔ established check_35b941641280_42 x :=
  basis_iff check_35b941641280_42 x
example : tests check_35b941641280_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第二十四条（节选）　志愿服务组织可以按照国家有关规定开展国内外志愿服务交流活动。
主体许可行为
-/
def check_00447b73b3b8_24 : Rule := ⟨.may, none, some "志愿服务组织", "按照国家有关规定开展国内外志愿服务交流活动"⟩
theorem rule_00447b73b3b8_24 (x : Request) :
    basis check_00447b73b3b8_24 x = .allowed ↔ established check_00447b73b3b8_24 x :=
  basis_iff check_00447b73b3b8_24 x
example : tests check_00447b73b3b8_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第三十一条（节选）　各级人民政府、有关部门、社会团体和企业事业单位可以对表现突出的志愿服务组织、志愿者以及对志愿服务活动有突出贡献的组织、个人进行表彰奖励。
主体许可行为
-/
def check_00447b73b3b8_31 : Rule := ⟨.may, none, some "各级人民政府、有关部门、社会团体和企业事业单位", "对表现突出的志愿服务组织、志愿者以及对志愿服务活动有突出贡献的组织、个人进行表彰奖励"⟩
theorem rule_00447b73b3b8_31 (x : Request) :
    basis check_00447b73b3b8_31 x = .allowed ↔ established check_00447b73b3b8_31 x :=
  basis_iff check_00447b73b3b8_31 x
example : tests check_00447b73b3b8_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第三十六条（节选）　发生纠纷的当事人可以通过协商解决或者向人民法院提起诉讼。
主体许可行为
-/
def check_00447b73b3b8_36 : Rule := ⟨.may, none, some "发生纠纷的当事人", "通过协商解决或者向人民法院提起诉讼"⟩
theorem rule_00447b73b3b8_36 (x : Request) :
    basis check_00447b73b3b8_36 x = .allowed ↔ established check_00447b73b3b8_36 x :=
  basis_iff check_00447b73b3b8_36 x
example : tests check_00447b73b3b8_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第九条（节选）　慈善组织可以按照规定申请公益性捐赠税前扣除票据资格。
主体许可行为
-/
def check_5fa4f7e55716_9 : Rule := ⟨.may, none, some "慈善组织", "按照规定申请公益性捐赠税前扣除票据资格"⟩
theorem rule_5fa4f7e55716_9 (x : Request) :
    basis check_5fa4f7e55716_9 x = .allowed ↔ established check_5fa4f7e55716_9 x :=
  basis_iff check_5fa4f7e55716_9 x
example : tests check_5fa4f7e55716_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第十二条（节选）　城乡社区组织、单位开展群众性互助互济活动的，可以依法委托慈善组织进行财产和项目管理或者设立慈善信托。
条件许可行为
-/
def check_5fa4f7e55716_12 : Rule := ⟨.may, some "城乡社区组织、单位开展群众性互助互济活动的", none, "依法委托慈善组织进行财产和项目管理或者设立慈善信托"⟩
theorem rule_5fa4f7e55716_12 (x : Request) :
    basis check_5fa4f7e55716_12 x = .allowed ↔ established check_5fa4f7e55716_12 x :=
  basis_iff check_5fa4f7e55716_12 x
example : tests check_5fa4f7e55716_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第二十七条（节选）　慈善组织可以根据需要与受益人签订资助或者服务协议。
主体许可行为
-/
def check_5fa4f7e55716_27 : Rule := ⟨.may, none, some "慈善组织", "根据需要与受益人签订资助或者服务协议"⟩
theorem rule_5fa4f7e55716_27 (x : Request) :
    basis check_5fa4f7e55716_27 x = .allowed ↔ established check_5fa4f7e55716_27 x :=
  basis_iff check_5fa4f7e55716_27 x
example : tests check_5fa4f7e55716_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第五十条（节选）　任何单位和个人发现慈善组织、慈善信托有违法行为的，可以向县级以上人民政府民政部门、其他有关部门或者慈善行业组织投诉、举报。
条件许可行为
-/
def check_5fa4f7e55716_50 : Rule := ⟨.may, some "任何单位和个人发现慈善组织、慈善信托有违法行为的", none, "向县级以上人民政府民政部门、其他有关部门或者慈善行业组织投诉、举报"⟩
theorem rule_5fa4f7e55716_50 (x : Request) :
    basis check_5fa4f7e55716_50 x = .allowed ↔ established check_5fa4f7e55716_50 x :=
  basis_iff check_5fa4f7e55716_50 x
example : tests check_5fa4f7e55716_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第三十五条（节选）　研究开发机构、高等院校所建立的科技成果转化、信息咨询等技术交易服务机构和知识产权服务机构可以按规定享受相关优惠政策。
主体许可行为
-/
def check_aa89eb196cb2_35 : Rule := ⟨.may, none, some "研究开发机构、高等院校所建立的科技成果转化、信息咨询等技术交易服务机构和知识产权服务机构", "按规定享受相关优惠政策"⟩
theorem rule_aa89eb196cb2_35 (x : Request) :
    basis check_aa89eb196cb2_35 x = .allowed ↔ established check_aa89eb196cb2_35 x :=
  basis_iff check_aa89eb196cb2_35 x
example : tests check_aa89eb196cb2_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第二十条（节选）　县级以上人民政府可以组织建立有地方特色的博物馆、纪念馆、陈列馆。
主体许可行为
-/
def check_79b0a8d5c013_20 : Rule := ⟨.may, none, some "县级以上人民政府", "组织建立有地方特色的博物馆、纪念馆、陈列馆"⟩
theorem rule_79b0a8d5c013_20 (x : Request) :
    basis check_79b0a8d5c013_20 x = .allowed ↔ established check_79b0a8d5c013_20 x :=
  basis_iff check_79b0a8d5c013_20 x
example : tests check_79b0a8d5c013_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第三十九条（节选）　各类经济组织或者个人可以通过拍卖、招投标等形式依法取得国有旅游资源使用权。
主体许可行为
-/
def check_919056f00d1e_39 : Rule := ⟨.may, none, some "各类经济组织或者个人", "通过拍卖、招投标等形式依法取得国有旅游资源使用权"⟩
theorem rule_919056f00d1e_39 (x : Request) :
    basis check_919056f00d1e_39 x = .allowed ↔ established check_919056f00d1e_39 x :=
  basis_iff check_919056f00d1e_39 x
example : tests check_919056f00d1e_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第九条（节选）　对用于经营性业务的，可以依法采用招标、拍卖等方式进行指配。
条件许可行为
-/
def check_f7d5f7ad694b_9 : Rule := ⟨.may, some "对用于经营性业务的", none, "依法采用招标、拍卖等方式进行指配"⟩
theorem rule_f7d5f7ad694b_9 (x : Request) :
    basis check_f7d5f7ad694b_9 x = .allowed ↔ established check_f7d5f7ad694b_9 x :=
  basis_iff check_f7d5f7ad694b_9 x
example : tests check_f7d5f7ad694b_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第二十一条（节选）　机动车所有人或者使用人可以按照国家规定自行选择机动车排放检验机构进行排放检验。
主体许可行为
-/
def check_d42be48565b9_21 : Rule := ⟨.may, none, some "机动车所有人或者使用人", "按照国家规定自行选择机动车排放检验机构进行排放检验"⟩
theorem rule_d42be48565b9_21 (x : Request) :
    basis check_d42be48565b9_21 x = .allowed ↔ established check_d42be48565b9_21 x :=
  basis_iff check_d42be48565b9_21 x
example : tests check_d42be48565b9_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第二十九条（节选）　生态环境主管部门可以在机动车集中停放地、维修地对在用机动车的大气污染物排放状况进行监督抽测。
主体许可行为
-/
def check_d42be48565b9_29 : Rule := ⟨.may, none, some "生态环境主管部门", "在机动车集中停放地、维修地对在用机动车的大气污染物排放状况进行监督抽测"⟩
theorem rule_d42be48565b9_29 (x : Request) :
    basis check_d42be48565b9_29 x = .allowed ↔ established check_d42be48565b9_29 x :=
  basis_iff check_d42be48565b9_29 x
example : tests check_d42be48565b9_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第三十九条（节选）　当事人对林业和草原主管部门的处罚或者具体行政行为有异议的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_ab302f4a14e9_39 : Rule := ⟨.may, some "当事人对林业和草原主管部门的处罚或者具体行政行为有异议的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_ab302f4a14e9_39 (x : Request) :
    basis check_ab302f4a14e9_39 x = .allowed ↔ established check_ab302f4a14e9_39 x :=
  basis_iff check_ab302f4a14e9_39 x
example : tests check_ab302f4a14e9_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第二十五条（节选）　教育机构、科研机构、农民合作社、个体工商户等制定产品、服务标准的，可以参照企业标准的有关规定执行。
条件许可行为
-/
def check_ba6f621dd53e_25 : Rule := ⟨.may, some "教育机构、科研机构、农民合作社、个体工商户等制定产品、服务标准的", none, "参照企业标准的有关规定执行"⟩
theorem rule_ba6f621dd53e_25 (x : Request) :
    basis check_ba6f621dd53e_25 x = .allowed ↔ established check_ba6f621dd53e_25 x :=
  basis_iff check_ba6f621dd53e_25 x
example : tests check_ba6f621dd53e_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第三十七条（节选）　省、市（州）人民政府标准化主管部门和有关部门可以委托第三方机构对地方标准质量和标准实施进行评估。
主体许可行为
-/
def check_ba6f621dd53e_37 : Rule := ⟨.may, none, some "省、市（州）人民政府标准化主管部门和有关部门", "委托第三方机构对地方标准质量和标准实施进行评估"⟩
theorem rule_ba6f621dd53e_37 (x : Request) :
    basis check_ba6f621dd53e_37 x = .allowed ↔ established check_ba6f621dd53e_37 x :=
  basis_iff check_ba6f621dd53e_37 x
example : tests check_ba6f621dd53e_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第四十七条（节选）　市（州）人民政府标准化主管部门未依法对地方标准进行编号、复审或者备案的，省人民政府标准化主管部门可以对其进行约谈并要求改正。
条件许可行为
-/
def check_ba6f621dd53e_47 : Rule := ⟨.may, some "市（州）人民政府标准化主管部门未依法对地方标准进行编号、复审或者备案的", some "省人民政府标准化主管部门", "对其进行约谈并要求改正"⟩
theorem rule_ba6f621dd53e_47 (x : Request) :
    basis check_ba6f621dd53e_47 x = .allowed ↔ established check_ba6f621dd53e_47 x :=
  basis_iff check_ba6f621dd53e_47 x
example : tests check_ba6f621dd53e_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第二十七条（节选）　预报有高温、干旱、大风等高火险天气的，县级以上人民政府可以根据需要发布野外禁火命令；
条件许可行为
-/
def check_016e878c4211_27 : Rule := ⟨.may, some "预报有高温、干旱、大风等高火险天气的", some "县级以上人民政府", "根据需要发布野外禁火命令"⟩
theorem rule_016e878c4211_27 (x : Request) :
    basis check_016e878c4211_27 x = .allowed ↔ established check_016e878c4211_27 x :=
  basis_iff check_016e878c4211_27 x
example : tests check_016e878c4211_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第二十六条（节选）　村（居）民委员会可以利用辖区内服务场所、宣传展板、群众活动中心等开展铸牢中华民族共同体意识宣传教育工作。
主体许可行为
-/
def check_a981f432ac65_26 : Rule := ⟨.may, none, some "村（居）民委员会", "利用辖区内服务场所、宣传展板、群众活动中心等开展铸牢中华民族共同体意识宣传教育工作"⟩
theorem rule_a981f432ac65_26 (x : Request) :
    basis check_a981f432ac65_26 x = .allowed ↔ established check_a981f432ac65_26 x :=
  basis_iff check_a981f432ac65_26 x
example : tests check_a981f432ac65_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第四十五条（节选）　市、县级人民政府水行政主管部门可以根据需要发布本行政区域水土保持公告。
主体许可行为
-/
def check_090c60e210c8_45 : Rule := ⟨.may, none, some "市、县级人民政府水行政主管部门", "根据需要发布本行政区域水土保持公告"⟩
theorem rule_090c60e210c8_45 (x : Request) :
    basis check_090c60e210c8_45 x = .allowed ↔ established check_090c60e210c8_45 x :=
  basis_iff check_090c60e210c8_45 x
example : tests check_090c60e210c8_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第三十四条（节选）　公民、法人和其他组织发现河湖生态环境保护存在问题时，有权向该河湖的河湖长或者河长制办公室投诉、举报。
条件权利行使
-/
def check_9a0e18412545_34 : Rule := ⟨.right, some "公民、法人和其他组织发现河湖生态环境保护存在问题时", none, "向该河湖的河湖长或者河长制办公室投诉、举报"⟩
theorem rule_9a0e18412545_34 (x : Request) :
    basis check_9a0e18412545_34 x = .entitled ↔ established check_9a0e18412545_34 x :=
  basis_iff check_9a0e18412545_34 x
example : tests check_9a0e18412545_34 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第二十八条（节选）　下级司法行政部门所属的法律援助机构受理的法律援助案件超过承办能力的，可以报请上一级司法行政部门所属的法律援助机构协调处理。
条件许可行为
-/
def check_b04da6b8ebff_28 : Rule := ⟨.may, some "下级司法行政部门所属的法律援助机构受理的法律援助案件超过承办能力的", none, "报请上一级司法行政部门所属的法律援助机构协调处理"⟩
theorem rule_b04da6b8ebff_28 (x : Request) :
    basis check_b04da6b8ebff_28 x = .allowed ↔ established check_b04da6b8ebff_28 x :=
  basis_iff check_b04da6b8ebff_28 x
example : tests check_b04da6b8ebff_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第九条（节选）　消费者在购买、使用商品或者接受服务时，有权知悉商品或者服务的真实信息以及交易条件。
条件权利行使
-/
def check_e9cd50e8c94a_9 : Rule := ⟨.right, some "消费者在购买、使用商品或者接受服务时", none, "知悉商品或者服务的真实信息以及交易条件"⟩
theorem rule_e9cd50e8c94a_9 (x : Request) :
    basis check_e9cd50e8c94a_9 x = .entitled ↔ established check_e9cd50e8c94a_9 x :=
  basis_iff check_e9cd50e8c94a_9 x
example : tests check_e9cd50e8c94a_9 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第十一条（节选）　没有法律、法规规定或者约定的，消费者有权要求经营者按照商业惯例给予赔偿。
条件权利行使
-/
def check_e9cd50e8c94a_11 : Rule := ⟨.right, some "没有法律、法规规定或者约定的", some "消费者", "要求经营者按照商业惯例给予赔偿"⟩
theorem rule_e9cd50e8c94a_11 (x : Request) :
    basis check_e9cd50e8c94a_11 x = .entitled ↔ established check_e9cd50e8c94a_11 x :=
  basis_iff check_e9cd50e8c94a_11 x
example : tests check_e9cd50e8c94a_11 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第十四条（节选）　消费者有权对消费者协会和其他消费者组织的工作提出意见和建议。
主体权利行使
-/
def check_e9cd50e8c94a_14 : Rule := ⟨.right, none, some "消费者", "对消费者协会和其他消费者组织的工作提出意见和建议"⟩
theorem rule_e9cd50e8c94a_14 (x : Request) :
    basis check_e9cd50e8c94a_14 x = .entitled ↔ established check_e9cd50e8c94a_14 x :=
  basis_iff check_e9cd50e8c94a_14 x
example : tests check_e9cd50e8c94a_14 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第六十条（节选）　省消费者协会可以对损害众多消费者合法权益的行为向人民法院提起诉讼。
主体许可行为
-/
def check_e9cd50e8c94a_60 : Rule := ⟨.may, none, some "省消费者协会", "对损害众多消费者合法权益的行为向人民法院提起诉讼"⟩
theorem rule_e9cd50e8c94a_60 (x : Request) :
    basis check_e9cd50e8c94a_60 x = .allowed ↔ established check_e9cd50e8c94a_60 x :=
  basis_iff check_e9cd50e8c94a_60 x
example : tests check_e9cd50e8c94a_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第三十九条（节选）　现役消防员数量达不到城市消防站建设标准的，各级人民政府可以招用合同制消防员补足。
条件许可行为
-/
def check_25a3e998ed82_39 : Rule := ⟨.may, some "现役消防员数量达不到城市消防站建设标准的", some "各级人民政府", "招用合同制消防员补足"⟩
theorem rule_25a3e998ed82_39 (x : Request) :
    basis check_25a3e998ed82_39 x = .allowed ↔ established check_25a3e998ed82_39 x :=
  basis_iff check_25a3e998ed82_39 x
example : tests check_25a3e998ed82_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第三十八条（节选）　省人民政府渔业行政主管部门可以委托相关县级人民政府渔业行政主管部门所属的渔政渔港监督管理机构监督管理。
主体许可行为
-/
def check_cd30c5ab4628_38 : Rule := ⟨.may, none, some "省人民政府渔业行政主管部门", "委托相关县级人民政府渔业行政主管部门所属的渔政渔港监督管理机构监督管理"⟩
theorem rule_cd30c5ab4628_38 (x : Request) :
    basis check_cd30c5ab4628_38 x = .allowed ↔ established check_cd30c5ab4628_38 x :=
  basis_iff check_cd30c5ab4628_38 x
example : tests check_cd30c5ab4628_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第十三条（节选）　配套设施设备和相关场地能够分割并独立使用的，可以划分为不同的物业管理区域；
条件许可行为
-/
def check_98bb4f2a7df6_13 : Rule := ⟨.may, some "配套设施设备和相关场地能够分割并独立使用的", none, "划分为不同的物业管理区域"⟩
theorem rule_98bb4f2a7df6_13 (x : Request) :
    basis check_98bb4f2a7df6_13 x = .allowed ↔ established check_98bb4f2a7df6_13 x :=
  basis_iff check_98bb4f2a7df6_13 x
example : tests check_98bb4f2a7df6_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第五十四条（节选）　业主大会、业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_98bb4f2a7df6_54 : Rule := ⟨.may, some "业主大会、业主委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_98bb4f2a7df6_54 (x : Request) :
    basis check_98bb4f2a7df6_54 x = .allowed ↔ established check_98bb4f2a7df6_54 x :=
  basis_iff check_98bb4f2a7df6_54 x
example : tests check_98bb4f2a7df6_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第四十三条（节选）　企业事业单位和其他生产经营者可以委托环境服务机构运营其污染治理设施或者实施污染治理。
主体许可行为
-/
def check_e8d0998cc9fc_43 : Rule := ⟨.may, none, some "企业事业单位和其他生产经营者", "委托环境服务机构运营其污染治理设施或者实施污染治理"⟩
theorem rule_e8d0998cc9fc_43 (x : Request) :
    basis check_e8d0998cc9fc_43 x = .allowed ↔ established check_e8d0998cc9fc_43 x :=
  basis_iff check_e8d0998cc9fc_43 x
example : tests check_e8d0998cc9fc_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第三十二条（节选）　任何单位和个人有权向县级以上知识产权管理部门投诉、举报知识产权违法行为。
主体权利行使
-/
def check_ac3a896e93af_32 : Rule := ⟨.right, none, some "任何单位和个人", "向县级以上知识产权管理部门投诉、举报知识产权违法行为"⟩
theorem rule_ac3a896e93af_32 (x : Request) :
    basis check_ac3a896e93af_32 x = .entitled ↔ established check_ac3a896e93af_32 x :=
  basis_iff check_ac3a896e93af_32 x
example : tests check_ac3a896e93af_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第四十七条（节选）　知识产权纠纷经依法设立的调解组织调解达成调解协议的，双方当事人可以依法共同向人民法院申请司法确认。
条件许可行为
-/
def check_ac3a896e93af_47 : Rule := ⟨.may, some "知识产权纠纷经依法设立的调解组织调解达成调解协议的", some "双方当事人", "依法共同向人民法院申请司法确认"⟩
theorem rule_ac3a896e93af_47 (x : Request) :
    basis check_ac3a896e93af_47 x = .allowed ↔ established check_ac3a896e93af_47 x :=
  basis_iff check_ac3a896e93af_47 x
example : tests check_ac3a896e93af_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第五十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_14d6367da2ce_56 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_14d6367da2ce_56 (x : Request) :
    basis check_14d6367da2ce_56 x = .allowed ↔ established check_14d6367da2ce_56 x :=
  basis_iff check_14d6367da2ce_56 x
example : tests check_14d6367da2ce_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第三十七条（节选）　自然人、法人和非法人组织有权依法设立科学技术研究开发机构。
主体权利行使
-/
def check_513a1b55672b_37 : Rule := ⟨.right, none, some "自然人、法人和非法人组织", "依法设立科学技术研究开发机构"⟩
theorem rule_513a1b55672b_37 (x : Request) :
    basis check_513a1b55672b_37 x = .entitled ↔ established check_513a1b55672b_37 x :=
  basis_iff check_513a1b55672b_37 x
example : tests check_513a1b55672b_37 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第十一条（节选）　有条件的红十字会基层组织可以设立理事会、监事会。
主体许可行为
-/
def check_bdbe34b4f9a2_11 : Rule := ⟨.may, none, some "有条件的红十字会基层组织", "设立理事会、监事会"⟩
theorem rule_bdbe34b4f9a2_11 (x : Request) :
    basis check_bdbe34b4f9a2_11 x = .allowed ↔ established check_bdbe34b4f9a2_11 x :=
  basis_iff check_bdbe34b4f9a2_11 x
example : tests check_bdbe34b4f9a2_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第十三条（节选）　市（州）人民政府可以结合本地实际提高绿色建筑等级。
主体许可行为
-/
def check_f4c0d6af6ef0_13 : Rule := ⟨.may, none, some "市（州）人民政府", "结合本地实际提高绿色建筑等级"⟩
theorem rule_f4c0d6af6ef0_13 (x : Request) :
    basis check_f4c0d6af6ef0_13 x = .allowed ↔ established check_f4c0d6af6ef0_13 x :=
  basis_iff check_f4c0d6af6ef0_13 x
example : tests check_f4c0d6af6ef0_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第四十条（节选）　县级以上人民政府可以通过补贴保险费等方式给予支持。
主体许可行为
-/
def check_d20e77ef9e0b_40 : Rule := ⟨.may, none, some "县级以上人民政府", "通过补贴保险费等方式给予支持"⟩
theorem rule_d20e77ef9e0b_40 (x : Request) :
    basis check_d20e77ef9e0b_40 x = .allowed ↔ established check_d20e77ef9e0b_40 x :=
  basis_iff check_d20e77ef9e0b_40 x
example : tests check_d20e77ef9e0b_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第五十四条（节选）　老年人和老年人组织有权向国家机关提出老年人权益保障、老龄事业发展等方面的意见和建议。
主体权利行使
-/
def check_d20e77ef9e0b_54 : Rule := ⟨.right, none, some "老年人和老年人组织", "向国家机关提出老年人权益保障、老龄事业发展等方面的意见和建议"⟩
theorem rule_d20e77ef9e0b_54 (x : Request) :
    basis check_d20e77ef9e0b_54 x = .entitled ↔ established check_d20e77ef9e0b_54 x :=
  basis_iff check_d20e77ef9e0b_54 x
example : tests check_d20e77ef9e0b_54 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第十二条（节选）　企业、行业组织可以采取独资、合资、合作等方式依法参与举办学校。
主体许可行为
-/
def check_0cf2fb8e93ea_12 : Rule := ⟨.may, none, some "企业、行业组织", "采取独资、合资、合作等方式依法参与举办学校"⟩
theorem rule_0cf2fb8e93ea_12 (x : Request) :
    basis check_0cf2fb8e93ea_12 x = .allowed ↔ established check_0cf2fb8e93ea_12 x :=
  basis_iff check_0cf2fb8e93ea_12 x
example : tests check_0cf2fb8e93ea_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起行政诉讼。
条件许可行为
-/
def check_28637dc7c46c_26 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起行政诉讼"⟩
theorem rule_28637dc7c46c_26 (x : Request) :
    basis check_28637dc7c46c_26 x = .allowed ↔ established check_28637dc7c46c_26 x :=
  basis_iff check_28637dc7c46c_26 x
example : tests check_28637dc7c46c_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第二十四条（节选）　省人民政府可以在具有代表性的草原类型、珍稀濒危野生动植物分布区、具有重要生态功能和经济科研价值的草原建立草原自然保护地。
主体许可行为
-/
def check_85509be71e2d_24 : Rule := ⟨.may, none, some "省人民政府", "在具有代表性的草原类型、珍稀濒危野生动植物分布区、具有重要生态功能和经济科研价值的草原建立草原自然保护地"⟩
theorem rule_85509be71e2d_24 (x : Request) :
    basis check_85509be71e2d_24 x = .allowed ↔ established check_85509be71e2d_24 x :=
  basis_iff check_85509be71e2d_24 x
example : tests check_85509be71e2d_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第四十三条（节选）　草原经营权流转的受让方违反法律规定或者合同约定造成草原用途改变、草原资源毁坏的，发包方或者承包方有权收回草原经营权。
条件权利行使
-/
def check_85509be71e2d_43 : Rule := ⟨.right, some "草原经营权流转的受让方违反法律规定或者合同约定造成草原用途改变、草原资源毁坏的", some "发包方或者承包方", "收回草原经营权"⟩
theorem rule_85509be71e2d_43 (x : Request) :
    basis check_85509be71e2d_43 x = .entitled ↔ established check_85509be71e2d_43 x :=
  basis_iff check_85509be71e2d_43 x
example : tests check_85509be71e2d_43 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第十八条（节选）　行政执法监督机关可以针对公民、法人和其他组织的投诉、举报开展行政执法监督。
主体许可行为
-/
def check_bf93147cfd79_18 : Rule := ⟨.may, none, some "行政执法监督机关", "针对公民、法人和其他组织的投诉、举报开展行政执法监督"⟩
theorem rule_bf93147cfd79_18 (x : Request) :
    basis check_bf93147cfd79_18 x = .allowed ↔ established check_bf93147cfd79_18 x :=
  basis_iff check_bf93147cfd79_18 x
example : tests check_bf93147cfd79_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第二十二条（节选）　行政执法监督机关可以委托高等学校、科研院所或者机构、社会组织等第三方机构对行政执法情况进行评估。
主体许可行为
-/
def check_bf93147cfd79_22 : Rule := ⟨.may, none, some "行政执法监督机关", "委托高等学校、科研院所或者机构、社会组织等第三方机构对行政执法情况进行评估"⟩
theorem rule_bf93147cfd79_22 (x : Request) :
    basis check_bf93147cfd79_22 x = .allowed ↔ established check_bf93147cfd79_22 x :=
  basis_iff check_bf93147cfd79_22 x
example : tests check_bf93147cfd79_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第二十五条（节选）　对检测结果仍有异议的，可以向所在地生态环境主管部门投诉。
条件许可行为
-/
def check_f9868d94c22d_25 : Rule := ⟨.may, some "对检测结果仍有异议的", none, "向所在地生态环境主管部门投诉"⟩
theorem rule_f9868d94c22d_25 (x : Request) :
    basis check_f9868d94c22d_25 x = .allowed ↔ established check_f9868d94c22d_25 x :=
  basis_iff check_f9868d94c22d_25 x
example : tests check_f9868d94c22d_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第八条（节选）　市、州邮政管理部门可以根据需要编制本行政区域邮政业发展的相关规划。
主体许可行为
-/
def check_efd5e265efff_8 : Rule := ⟨.may, none, some "市、州邮政管理部门", "根据需要编制本行政区域邮政业发展的相关规划"⟩
theorem rule_efd5e265efff_8 (x : Request) :
    basis check_efd5e265efff_8 x = .allowed ↔ established check_efd5e265efff_8 x :=
  basis_iff check_efd5e265efff_8 x
example : tests check_efd5e265efff_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第二十八条（节选）　出现特殊情况时，省防汛指挥机构有权宣布提前或者延后汛期时间。
条件权利行使
-/
def check_b7f3355d82a7_28 : Rule := ⟨.right, some "出现特殊情况时", some "省防汛指挥机构", "宣布提前或者延后汛期时间"⟩
theorem rule_b7f3355d82a7_28 (x : Request) :
    basis check_b7f3355d82a7_28 x = .entitled ↔ established check_b7f3355d82a7_28 x :=
  basis_iff check_b7f3355d82a7_28 x
example : tests check_b7f3355d82a7_28 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第五十二条（节选）　县级以上人民代表大会常务委员会可以建议本级人民政府审计部门对预算安排的重点资金、重大项目执行情况进行专项审计。
主体许可行为
-/
def check_18f635aab24a_52 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", "建议本级人民政府审计部门对预算安排的重点资金、重大项目执行情况进行专项审计"⟩
theorem rule_18f635aab24a_52 (x : Request) :
    basis check_18f635aab24a_52 x = .allowed ↔ established check_18f635aab24a_52 x :=
  basis_iff check_18f635aab24a_52 x
example : tests check_18f635aab24a_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第六十四条（节选）　县级以上人民代表大会财政经济委员会、常务委员会有关工作机构可以聘请有关专家或者委托专业中介机构参与预算审查监督的具体工作。
主体许可行为
-/
def check_18f635aab24a_64 : Rule := ⟨.may, none, some "县级以上人民代表大会财政经济委员会、常务委员会有关工作机构", "聘请有关专家或者委托专业中介机构参与预算审查监督的具体工作"⟩
theorem rule_18f635aab24a_64 (x : Request) :
    basis check_18f635aab24a_64 x = .allowed ↔ established check_18f635aab24a_64 x :=
  basis_iff check_18f635aab24a_64 x
example : tests check_18f635aab24a_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第九条（节选）　任何组织和个人有权举报食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营中食品安全的违法行为。
主体权利行使
-/
def check_3ca79ad0afe8_9 : Rule := ⟨.right, none, some "任何组织和个人", "举报食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营中食品安全的违法行为"⟩
theorem rule_3ca79ad0afe8_9 (x : Request) :
    basis check_3ca79ad0afe8_9 x = .entitled ↔ established check_3ca79ad0afe8_9 x :=
  basis_iff check_3ca79ad0afe8_9 x
example : tests check_3ca79ad0afe8_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第四十条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营者以及食品行业协会、消费者协会等发现执法人员在执法过程中有违反法律、法规规定的行为以及不规范执法行为的，可以向其本级或者上级人民政府市场监督管理部门或者监察机关投诉、举报。
条件许可行为
-/
def check_3ca79ad0afe8_40 : Rule := ⟨.may, some "食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营者以及食品行业协会、消费者协会等发现执法人员在执法过程中有违反法律、法规规定的行为以及不规范执法行为的", none, "向其本级或者上级人民政府市场监督管理部门或者监察机关投诉、举报"⟩
theorem rule_3ca79ad0afe8_40 (x : Request) :
    basis check_3ca79ad0afe8_40 x = .allowed ↔ established check_3ca79ad0afe8_40 x :=
  basis_iff check_3ca79ad0afe8_40 x
example : tests check_3ca79ad0afe8_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第五条（节选）　开发区内的企业劳动者有权依法组织和参加工会。
主体权利行使
-/
def check_c55ebd8bb030_5 : Rule := ⟨.right, none, some "开发区内的企业劳动者", "依法组织和参加工会"⟩
theorem rule_c55ebd8bb030_5 (x : Request) :
    basis check_c55ebd8bb030_5 x = .entitled ↔ established check_c55ebd8bb030_5 x :=
  basis_iff check_c55ebd8bb030_5 x
example : tests check_c55ebd8bb030_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
