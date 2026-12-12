import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第二十五条（节选）　主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_1a654801c6bd_25 : Rule := ⟨.may, some "主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_1a654801c6bd_25 (x : Request) :
    basis check_1a654801c6bd_25 x = .allowed ↔ established check_1a654801c6bd_25 x :=
  basis_iff check_1a654801c6bd_25 x
example : tests check_1a654801c6bd_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第五十三条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_1a654801c6bd_53 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_1a654801c6bd_53 (x : Request) :
    basis check_1a654801c6bd_53 x = .allowed ↔ established check_1a654801c6bd_53 x :=
  basis_iff check_1a654801c6bd_53 x
example : tests check_1a654801c6bd_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第二十四条（节选）　业主共同决定事项采用电子投票表决的，可以通过市物业主管部门建立或者认定的电子投票系统进行。
条件许可行为
-/
def check_4b20664d0edc_24 : Rule := ⟨.may, some "业主共同决定事项采用电子投票表决的", none, "通过市物业主管部门建立或者认定的电子投票系统进行"⟩
theorem rule_4b20664d0edc_24 (x : Request) :
    basis check_4b20664d0edc_24 x = .allowed ↔ established check_4b20664d0edc_24 x :=
  basis_iff check_4b20664d0edc_24 x
example : tests check_4b20664d0edc_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第九条（节选）　银行业金融机构可以围绕绿色生产、消费、流通等环节,创新开发绿色信贷产品,降低绿色信贷融资成本,扩大绿色信贷规模,提供绿色信贷便利。
主体许可行为
-/
def check_27125dec9468_9 : Rule := ⟨.may, none, some "银行业金融机构", "围绕绿色生产、消费、流通等环节,创新开发绿色信贷产品,降低绿色信贷融资成本,扩大绿色信贷规模,提供绿色信贷便利"⟩
theorem rule_27125dec9468_9 (x : Request) :
    basis check_27125dec9468_9 x = .allowed ↔ established check_27125dec9468_9 x :=
  basis_iff check_27125dec9468_9 x
example : tests check_27125dec9468_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第十二条（节选）　保险业金融机构可以围绕环境保护、安全生产、防灾减灾、农业生产等方面创新绿色保险产品,规范和优化保险服务,促进投保主体加强风险管理。
主体许可行为
-/
def check_27125dec9468_12 : Rule := ⟨.may, none, some "保险业金融机构", "围绕环境保护、安全生产、防灾减灾、农业生产等方面创新绿色保险产品,规范和优化保险服务,促进投保主体加强风险管理"⟩
theorem rule_27125dec9468_12 (x : Request) :
    basis check_27125dec9468_12 x = .allowed ↔ established check_27125dec9468_12 x :=
  basis_iff check_27125dec9468_12 x
example : tests check_27125dec9468_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第十五条（节选）　银行业金融机构可以设立绿色专营机构,在融资额度、利率定价、审批通道、绩效考核、产品研发等方面实施专项管理。
主体许可行为
-/
def check_27125dec9468_15 : Rule := ⟨.may, none, some "银行业金融机构", "设立绿色专营机构,在融资额度、利率定价、审批通道、绩效考核、产品研发等方面实施专项管理"⟩
theorem rule_27125dec9468_15 (x : Request) :
    basis check_27125dec9468_15 x = .allowed ↔ established check_27125dec9468_15 x :=
  basis_iff check_27125dec9468_15 x
example : tests check_27125dec9468_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第三十一条（节选）　当事人经调解达成调解协议的，可以依法申请有管辖权的人民法院确认调解协议的效力。
条件许可行为
-/
def check_eaa655a05615_31 : Rule := ⟨.may, some "当事人经调解达成调解协议的", none, "依法申请有管辖权的人民法院确认调解协议的效力"⟩
theorem rule_eaa655a05615_31 (x : Request) :
    basis check_eaa655a05615_31 x = .allowed ↔ established check_eaa655a05615_31 x :=
  basis_iff check_eaa655a05615_31 x
example : tests check_eaa655a05615_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
