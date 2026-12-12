import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第十八条（节选）　中小企业开展技术创新、符合国家和省市技术创新等规定的，可以向政府相关部门申请中小企业创新资金支持。
条件许可行为
-/
def check_3f46e00aabba_18 : Rule := ⟨.may, some "中小企业开展技术创新、符合国家和省市技术创新等规定的", none, "向政府相关部门申请中小企业创新资金支持"⟩
theorem rule_3f46e00aabba_18 (x : Request) :
    basis check_3f46e00aabba_18 x = .allowed ↔ established check_3f46e00aabba_18 x :=
  basis_iff check_3f46e00aabba_18 x
example : tests check_3f46e00aabba_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第二十二条（节选）　对于举报属实的，可以给予表彰奖励。
条件许可行为
-/
def check_3672ba66ac04_22 : Rule := ⟨.may, some "对于举报属实的", none, "给予表彰奖励"⟩
theorem rule_3672ba66ac04_22 (x : Request) :
    basis check_3672ba66ac04_22 x = .allowed ↔ established check_3672ba66ac04_22 x :=
  basis_iff check_3672ba66ac04_22 x
example : tests check_3672ba66ac04_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第二十二条（节选）　对超越法定职权作出决定或者违法违规决策造成重大损失、严重负面影响的，市人大常委会可以根据具体情况责令变更、依法撤销有关机关越权作出的决定。
条件许可行为
-/
def check_e38eebb4a9e8_22 : Rule := ⟨.may, some "对超越法定职权作出决定或者违法违规决策造成重大损失、严重负面影响的", some "市人大常委会", "根据具体情况责令变更、依法撤销有关机关越权作出的决定"⟩
theorem rule_e38eebb4a9e8_22 (x : Request) :
    basis check_e38eebb4a9e8_22 x = .allowed ↔ established check_e38eebb4a9e8_22 x :=
  basis_iff check_e38eebb4a9e8_22 x
example : tests check_e38eebb4a9e8_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第十七条（节选）　如果主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_d80fd827f5dc_17 : Rule := ⟨.may, some "如果主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_d80fd827f5dc_17 (x : Request) :
    basis check_d80fd827f5dc_17 x = .allowed ↔ established check_d80fd827f5dc_17 x :=
  basis_iff check_d80fd827f5dc_17 x
example : tests check_d80fd827f5dc_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第十五条（节选）　供热单位拒不测温或者双方对测温结果存在争议的，可以申请供热行政主管部门或者委托具有室温检测资质的第三方机构进行检测。
条件许可行为
-/
def check_d01c37a854c2_15 : Rule := ⟨.may, some "供热单位拒不测温或者双方对测温结果存在争议的", none, "申请供热行政主管部门或者委托具有室温检测资质的第三方机构进行检测"⟩
theorem rule_d01c37a854c2_15 (x : Request) :
    basis check_d01c37a854c2_15 x = .allowed ↔ established check_d01c37a854c2_15 x :=
  basis_iff check_d01c37a854c2_15 x
example : tests check_d01c37a854c2_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第三十三条（节选）　房屋修缮责任人可以依法委托房屋管理单位或物业服务企业修缮房屋。
主体许可行为
-/
def check_20d1ccc376ad_33 : Rule := ⟨.may, none, some "房屋修缮责任人", "依法委托房屋管理单位或物业服务企业修缮房屋"⟩
theorem rule_20d1ccc376ad_33 (x : Request) :
    basis check_20d1ccc376ad_33 x = .allowed ↔ established check_20d1ccc376ad_33 x :=
  basis_iff check_20d1ccc376ad_33 x
example : tests check_20d1ccc376ad_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第二十四条（节选）　产权为业主共有的，业主委员会可以委托物业服务企业或停车场经营企业经营管理；
条件许可行为
-/
def check_e342a16ff523_24 : Rule := ⟨.may, some "产权为业主共有的", some "业主委员会", "委托物业服务企业或停车场经营企业经营管理"⟩
theorem rule_e342a16ff523_24 (x : Request) :
    basis check_e342a16ff523_24 x = .allowed ↔ established check_e342a16ff523_24 x :=
  basis_iff check_e342a16ff523_24 x
example : tests check_e342a16ff523_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第十三条（节选）　市水行政主管部门可以依照相关规定调度景区内拦河坝和电站蓄水、排水。
主体许可行为
-/
def check_a96037fe70b4_13 : Rule := ⟨.may, none, some "市水行政主管部门", "依照相关规定调度景区内拦河坝和电站蓄水、排水"⟩
theorem rule_a96037fe70b4_13 (x : Request) :
    basis check_a96037fe70b4_13 x = .allowed ↔ established check_a96037fe70b4_13 x :=
  basis_iff check_a96037fe70b4_13 x
example : tests check_a96037fe70b4_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第三十六条（节选）　生产经营单位或者当事人对负有安全生产监督管理责任部门的行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_65ffe5cd980a_36 : Rule := ⟨.may, some "生产经营单位或者当事人对负有安全生产监督管理责任部门的行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_65ffe5cd980a_36 (x : Request) :
    basis check_65ffe5cd980a_36 x = .allowed ↔ established check_65ffe5cd980a_36 x :=
  basis_iff check_65ffe5cd980a_36 x
example : tests check_65ffe5cd980a_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第五十条（节选）　当事人对市政设施行政主管部门、综合执法部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_e302e78354fc_50 : Rule := ⟨.may, some "当事人对市政设施行政主管部门、综合执法部门作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_e302e78354fc_50 (x : Request) :
    basis check_e302e78354fc_50 x = .allowed ↔ established check_e302e78354fc_50 x :=
  basis_iff check_e302e78354fc_50 x
example : tests check_e302e78354fc_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第三十条（节选）　经有关主管部门同意并完成相应社会服务的，可以依法减免罚款金额。
条件许可行为
-/
def check_757fea11c5aa_30 : Rule := ⟨.may, some "经有关主管部门同意并完成相应社会服务的", none, "依法减免罚款金额"⟩
theorem rule_757fea11c5aa_30 (x : Request) :
    basis check_757fea11c5aa_30 x = .allowed ↔ established check_757fea11c5aa_30 x :=
  basis_iff check_757fea11c5aa_30 x
example : tests check_757fea11c5aa_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第四十二条（节选）　拒不改正的，可以强制执行。
条件许可行为
-/
def check_8e4aec44149c_42 : Rule := ⟨.may, some "拒不改正的", none, "强制执行"⟩
theorem rule_8e4aec44149c_42 (x : Request) :
    basis check_8e4aec44149c_42 x = .allowed ↔ established check_8e4aec44149c_42 x :=
  basis_iff check_8e4aec44149c_42 x
example : tests check_8e4aec44149c_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第十八条（节选）　没有独立排污口且排污管网不能区分污染物性质的，环境保护行政主管部门可以设定临时取样地点。
条件许可行为
-/
def check_cc71a3922a2c_18 : Rule := ⟨.may, some "没有独立排污口且排污管网不能区分污染物性质的", some "环境保护行政主管部门", "设定临时取样地点"⟩
theorem rule_cc71a3922a2c_18 (x : Request) :
    basis check_cc71a3922a2c_18 x = .allowed ↔ established check_cc71a3922a2c_18 x :=
  basis_iff check_cc71a3922a2c_18 x
example : tests check_cc71a3922a2c_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第六十二条（节选）　当事人对相关行政主管部门的处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼；
条件许可行为
-/
def check_aebbb4524b01_62 : Rule := ⟨.may, some "当事人对相关行政主管部门的处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_aebbb4524b01_62 (x : Request) :
    basis check_aebbb4524b01_62 x = .allowed ↔ established check_aebbb4524b01_62 x :=
  basis_iff check_aebbb4524b01_62 x
example : tests check_aebbb4524b01_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
