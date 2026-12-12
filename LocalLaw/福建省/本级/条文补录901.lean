import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第十四条（节选）　台港澳居民可以在实验区依法参与各类社会组织活动。
主体许可行为
-/
def check_f566009be44a_14 : Rule := ⟨.may, none, some "台港澳居民", "在实验区依法参与各类社会组织活动"⟩
theorem rule_f566009be44a_14 (x : Request) :
    basis check_f566009be44a_14 x = .allowed ↔ established check_f566009be44a_14 x :=
  basis_iff check_f566009be44a_14 x
example : tests check_f566009be44a_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第三十五条（节选）　符合条件的银行业金融机构可以在实验区内依照国家有关规定开展离岸金融业务。
主体许可行为
-/
def check_f566009be44a_35 : Rule := ⟨.may, none, some "符合条件的银行业金融机构", "在实验区内依照国家有关规定开展离岸金融业务"⟩
theorem rule_f566009be44a_35 (x : Request) :
    basis check_f566009be44a_35 x = .allowed ↔ established check_f566009be44a_35 x :=
  basis_iff check_f566009be44a_35 x
example : tests check_f566009be44a_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第三十六条（节选）　金融要素市场、金融机构可以根据国家规定进行实验区金融产品、业务、服务和风险管理等方面的创新。
主体许可行为
-/
def check_f566009be44a_36 : Rule := ⟨.may, none, some "金融要素市场、金融机构", "根据国家规定进行实验区金融产品、业务、服务和风险管理等方面的创新"⟩
theorem rule_f566009be44a_36 (x : Request) :
    basis check_f566009be44a_36 x = .allowed ↔ established check_f566009be44a_36 x :=
  basis_iff check_f566009be44a_36 x
example : tests check_f566009be44a_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第十二条（节选）　专利申请权转让合同、专利权转让合同、专利实施许可合同经依法登记或者备案的，可以依法享受税收优惠。
条件许可行为
-/
def check_cb3d125c8f0f_12 : Rule := ⟨.may, some "专利申请权转让合同、专利权转让合同、专利实施许可合同经依法登记或者备案的", none, "依法享受税收优惠"⟩
theorem rule_cb3d125c8f0f_12 (x : Request) :
    basis check_cb3d125c8f0f_12 x = .allowed ↔ established check_cb3d125c8f0f_12 x :=
  basis_iff check_cb3d125c8f0f_12 x
example : tests check_cb3d125c8f0f_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第三十二条（节选）　达成调解协议的，双方当事人可以依法向有管辖权的人民法院申请司法确认。
条件许可行为
-/
def check_cb3d125c8f0f_32 : Rule := ⟨.may, some "达成调解协议的", some "双方当事人", "依法向有管辖权的人民法院申请司法确认"⟩
theorem rule_cb3d125c8f0f_32 (x : Request) :
    basis check_cb3d125c8f0f_32 x = .allowed ↔ established check_cb3d125c8f0f_32 x :=
  basis_iff check_cb3d125c8f0f_32 x
example : tests check_cb3d125c8f0f_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第三十四条（节选）　任何单位和个人有权向管理专利工作的部门举报涉嫌假冒专利等违法行为。
主体权利行使
-/
def check_cb3d125c8f0f_34 : Rule := ⟨.right, none, some "任何单位和个人", "向管理专利工作的部门举报涉嫌假冒专利等违法行为"⟩
theorem rule_cb3d125c8f0f_34 (x : Request) :
    basis check_cb3d125c8f0f_34 x = .entitled ↔ established check_cb3d125c8f0f_34 x :=
  basis_iff check_cb3d125c8f0f_34 x
example : tests check_cb3d125c8f0f_34 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第四条（节选）　县级以上地方人民政府可以根据本地实际决定免收其他费用。
主体许可行为
-/
def check_6d460a97e7f6_4 : Rule := ⟨.may, none, some "县级以上地方人民政府", "根据本地实际决定免收其他费用"⟩
theorem rule_6d460a97e7f6_4 (x : Request) :
    basis check_6d460a97e7f6_4 x = .allowed ↔ established check_6d460a97e7f6_4 x :=
  basis_iff check_6d460a97e7f6_4 x
example : tests check_6d460a97e7f6_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第十条（节选）　县级以上地方人民政府教育行政部门可以通过政务网查询适龄儿童、少年的人口信息。
主体许可行为
-/
def check_6d460a97e7f6_10 : Rule := ⟨.may, none, some "县级以上地方人民政府教育行政部门", "通过政务网查询适龄儿童、少年的人口信息"⟩
theorem rule_6d460a97e7f6_10 (x : Request) :
    basis check_6d460a97e7f6_10 x = .allowed ↔ established check_6d460a97e7f6_10 x :=
  basis_iff check_6d460a97e7f6_10 x
example : tests check_6d460a97e7f6_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第二十五条（节选）　农村集体经济组织可以根据实际情况提供相关福利待遇。
主体许可行为
-/
def check_08a28d5b3716_25 : Rule := ⟨.may, none, some "农村集体经济组织", "根据实际情况提供相关福利待遇"⟩
theorem rule_08a28d5b3716_25 (x : Request) :
    basis check_08a28d5b3716_25 x = .allowed ↔ established check_08a28d5b3716_25 x :=
  basis_iff check_08a28d5b3716_25 x
example : tests check_08a28d5b3716_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省乡镇人民代表大会主席团工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff1c364056
原文节选
第六条（节选）　主席团召开会议时，可以要求乡镇人民政府和有关单位负责人列席会议。
条件许可行为
-/
def check_69dc0f3d9009_6 : Rule := ⟨.may, some "主席团召开会议时", none, "要求乡镇人民政府和有关单位负责人列席会议"⟩
theorem rule_69dc0f3d9009_6 (x : Request) :
    basis check_69dc0f3d9009_6 x = .allowed ↔ established check_69dc0f3d9009_6 x :=
  basis_iff check_69dc0f3d9009_6 x
example : tests check_69dc0f3d9009_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第五条（节选）　当事人对人事争议仲裁裁决不服的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_5182caef76ce_5 : Rule := ⟨.may, some "当事人对人事争议仲裁裁决不服的", none, "依法向人民法院提起诉讼"⟩
theorem rule_5182caef76ce_5 (x : Request) :
    basis check_5182caef76ce_5 x = .allowed ↔ established check_5182caef76ce_5 x :=
  basis_iff check_5182caef76ce_5 x
example : tests check_5182caef76ce_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第二十一条（节选）　被申请人经书面通知无正当理由不到庭或者未经许可中途退庭的，可以缺席仲裁。
条件许可行为
-/
def check_5182caef76ce_21 : Rule := ⟨.may, some "被申请人经书面通知无正当理由不到庭或者未经许可中途退庭的", none, "缺席仲裁"⟩
theorem rule_5182caef76ce_21 (x : Request) :
    basis check_5182caef76ce_21 x = .allowed ↔ established check_5182caef76ce_21 x :=
  basis_iff check_5182caef76ce_21 x
example : tests check_5182caef76ce_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第十一条（节选）　代表提出建议、批评和意见前，可以事先与有关机关和组织沟通联系。
条件许可行为
-/
def check_99fcf72dac5d_11 : Rule := ⟨.may, some "代表提出建议、批评和意见前", none, "事先与有关机关和组织沟通联系"⟩
theorem rule_99fcf72dac5d_11 (x : Request) :
    basis check_99fcf72dac5d_11 x = .allowed ↔ established check_99fcf72dac5d_11 x :=
  basis_iff check_99fcf72dac5d_11 x
example : tests check_99fcf72dac5d_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第三十五条（节选）　代表有权了解承办单位办理代表建议、批评和意见的情况。
主体权利行使
-/
def check_99fcf72dac5d_35 : Rule := ⟨.right, none, some "代表", "了解承办单位办理代表建议、批评和意见的情况"⟩
theorem rule_99fcf72dac5d_35 (x : Request) :
    basis check_99fcf72dac5d_35 x = .entitled ↔ established check_99fcf72dac5d_35 x :=
  basis_iff check_99fcf72dac5d_35 x
example : tests check_99fcf72dac5d_35 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第二十三条（节选）　常务委员会审议法规案时，提案人或者常务委员会有关工作机构可以根据需要对法规草案拟解决的主要问题、确立的主要制度、重大问题的协调情况等内容进行解读。
条件许可行为
-/
def check_a8dc95d80edd_23 : Rule := ⟨.may, some "常务委员会审议法规案时", some "提案人或者常务委员会有关工作机构", "根据需要对法规草案拟解决的主要问题、确立的主要制度、重大问题的协调情况等内容进行解读"⟩
theorem rule_a8dc95d80edd_23 (x : Request) :
    basis check_a8dc95d80edd_23 x = .allowed ↔ established check_a8dc95d80edd_23 x :=
  basis_iff check_a8dc95d80edd_23 x
example : tests check_a8dc95d80edd_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第三十五条（节选）　省人民政府、省人民代表大会专门委员会可以向省人民代表大会常务委员会提出法规解释要求或者提出相关法规案。
主体许可行为
-/
def check_a8dc95d80edd_35 : Rule := ⟨.may, none, some "省人民政府、省人民代表大会专门委员会", "向省人民代表大会常务委员会提出法规解释要求或者提出相关法规案"⟩
theorem rule_a8dc95d80edd_35 (x : Request) :
    basis check_a8dc95d80edd_35 x = .allowed ↔ established check_a8dc95d80edd_35 x :=
  basis_iff check_a8dc95d80edd_35 x
example : tests check_a8dc95d80edd_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第三十七条（节选）　如果主任会议认为报请批准的地方性法规存在合法性问题需要进一步研究的，可以建议报请批准机关修改后再向常务委员会报请批准。
条件许可行为
-/
def check_a8dc95d80edd_37 : Rule := ⟨.may, some "如果主任会议认为报请批准的地方性法规存在合法性问题需要进一步研究的", none, "建议报请批准机关修改后再向常务委员会报请批准"⟩
theorem rule_a8dc95d80edd_37 (x : Request) :
    basis check_a8dc95d80edd_37 x = .allowed ↔ established check_a8dc95d80edd_37 x :=
  basis_iff check_a8dc95d80edd_37 x
example : tests check_a8dc95d80edd_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第四十三条（节选）　其他国家机关和社会团体、企业事业组织以及公民认为省人民政府规章、设区的市的人民政府规章同宪法、法律、行政法规和省级地方性法规相抵触的，可以向省人民代表大会常务委员会书面提出进行审查的建议。
条件许可行为
-/
def check_a8dc95d80edd_43 : Rule := ⟨.may, some "其他国家机关和社会团体、企业事业组织以及公民认为省人民政府规章、设区的市的人民政府规章同宪法、法律、行政法规和省级地方性法规相抵触的", none, "向省人民代表大会常务委员会书面提出进行审查的建议"⟩
theorem rule_a8dc95d80edd_43 (x : Request) :
    basis check_a8dc95d80edd_43 x = .allowed ↔ established check_a8dc95d80edd_43 x :=
  basis_iff check_a8dc95d80edd_43 x
example : tests check_a8dc95d80edd_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第四十五条（节选）　法制委员会审查认为省人民政府规章、设区的市的人民政府规章同宪法、法律、行政法规和省级地方性法规相抵触或者存在合法性问题的，可以向制定机关提出书面审查意见。
条件许可行为
-/
def check_a8dc95d80edd_45 : Rule := ⟨.may, some "法制委员会审查认为省人民政府规章、设区的市的人民政府规章同宪法、法律、行政法规和省级地方性法规相抵触或者存在合法性问题的", none, "向制定机关提出书面审查意见"⟩
theorem rule_a8dc95d80edd_45 (x : Request) :
    basis check_a8dc95d80edd_45 x = .allowed ↔ established check_a8dc95d80edd_45 x :=
  basis_iff check_a8dc95d80edd_45 x
example : tests check_a8dc95d80edd_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第六十二条（节选）　省人民代表大会常务委员会可以对设区的市开展协同立法工作给予指导。
主体许可行为
-/
def check_a8dc95d80edd_62 : Rule := ⟨.may, none, some "省人民代表大会常务委员会", "对设区的市开展协同立法工作给予指导"⟩
theorem rule_a8dc95d80edd_62 (x : Request) :
    basis check_a8dc95d80edd_62 x = .allowed ↔ established check_a8dc95d80edd_62 x :=
  basis_iff check_a8dc95d80edd_62 x
example : tests check_a8dc95d80edd_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第三条（节选）　省人大常委会可以依法对设立在本行政区域内负有执法责任而又不属于本级人民政府管理的国家机关和有关组织的执法情况进行检查监督。
主体许可行为
-/
def check_7567bd1001b7_3 : Rule := ⟨.may, none, some "省人大常委会", "依法对设立在本行政区域内负有执法责任而又不属于本级人民政府管理的国家机关和有关组织的执法情况进行检查监督"⟩
theorem rule_7567bd1001b7_3 (x : Request) :
    basis check_7567bd1001b7_3 x = .allowed ↔ established check_7567bd1001b7_3 x :=
  basis_iff check_7567bd1001b7_3 x
example : tests check_7567bd1001b7_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第十一条（节选）　省人大常委会组成人员可以就执法检查监督中发现的重要问题依法提出质询案。
主体许可行为
-/
def check_7567bd1001b7_11 : Rule := ⟨.may, none, some "省人大常委会组成人员", "就执法检查监督中发现的重要问题依法提出质询案"⟩
theorem rule_7567bd1001b7_11 (x : Request) :
    basis check_7567bd1001b7_11 x = .allowed ↔ established check_7567bd1001b7_11 x :=
  basis_iff check_7567bd1001b7_11 x
example : tests check_7567bd1001b7_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第十八条（节选）　省人大常委会办事机构可以就执法检查监督工作举行新闻发布会。
主体许可行为
-/
def check_7567bd1001b7_18 : Rule := ⟨.may, none, some "省人大常委会办事机构", "就执法检查监督工作举行新闻发布会"⟩
theorem rule_7567bd1001b7_18 (x : Request) :
    basis check_7567bd1001b7_18 x = .allowed ↔ established check_7567bd1001b7_18 x :=
  basis_iff check_7567bd1001b7_18 x
example : tests check_7567bd1001b7_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第三十九条（节选）　常务委员会会议听取和审议各项报告后，可以形成审议意见或者作出决议、决定。
条件许可行为
-/
def check_4a0f2003a56d_39 : Rule := ⟨.may, some "常务委员会会议听取和审议各项报告后", none, "形成审议意见或者作出决议、决定"⟩
theorem rule_4a0f2003a56d_39 (x : Request) :
    basis check_4a0f2003a56d_39 x = .allowed ↔ established check_4a0f2003a56d_39 x :=
  basis_iff check_4a0f2003a56d_39 x
example : tests check_4a0f2003a56d_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第五十八条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_5c39907991c8_58 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_5c39907991c8_58 (x : Request) :
    basis check_5c39907991c8_58 x = .allowed ↔ established check_5c39907991c8_58 x :=
  basis_iff check_5c39907991c8_58 x
example : tests check_5c39907991c8_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第十二条（节选）　企业认为县级以上地方人民政府行政管理部门制定的规范性文件侵犯其合法权益的，可以向同级人民政府提出审查建议；
条件许可行为
-/
def check_88be323fca16_12 : Rule := ⟨.may, some "企业认为县级以上地方人民政府行政管理部门制定的规范性文件侵犯其合法权益的", none, "向同级人民政府提出审查建议"⟩
theorem rule_88be323fca16_12 (x : Request) :
    basis check_88be323fca16_12 x = .allowed ↔ established check_88be323fca16_12 x :=
  basis_iff check_88be323fca16_12 x
example : tests check_88be323fca16_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第三十二条（节选）　任何组织和个人有权举报、投诉侵害企业和企业经营管理者合法权益的行为。
主体权利行使
-/
def check_88be323fca16_32 : Rule := ⟨.right, none, some "任何组织和个人", "举报、投诉侵害企业和企业经营管理者合法权益的行为"⟩
theorem rule_88be323fca16_32 (x : Request) :
    basis check_88be323fca16_32 x = .entitled ↔ established check_88be323fca16_32 x :=
  basis_iff check_88be323fca16_32 x
example : tests check_88be323fca16_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第二十三条（节选）　企业对行政处罚不服的，有权依法申请复议或提起诉讼。
条件权利行使
-/
def check_f623fb229e98_23 : Rule := ⟨.right, some "企业对行政处罚不服的", none, "依法申请复议或提起诉讼"⟩
theorem rule_f623fb229e98_23 (x : Request) :
    basis check_f623fb229e98_23 x = .entitled ↔ established check_f623fb229e98_23 x :=
  basis_iff check_f623fb229e98_23 x
example : tests check_f623fb229e98_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第二十七条（节选）　设区的市、县（市、区）人民政府可以采取收购、产权置换等方式对传统风貌建筑进行保护利用。
主体许可行为
-/
def check_541ff0189d65_27 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", "采取收购、产权置换等方式对传统风貌建筑进行保护利用"⟩
theorem rule_541ff0189d65_27 (x : Request) :
    basis check_541ff0189d65_27 x = .allowed ↔ established check_541ff0189d65_27 x :=
  basis_iff check_541ff0189d65_27 x
example : tests check_541ff0189d65_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第三十八条（节选）　经调查属实的，可以对举报人予以奖励。
条件许可行为
-/
def check_541ff0189d65_38 : Rule := ⟨.may, some "经调查属实的", none, "对举报人予以奖励"⟩
theorem rule_541ff0189d65_38 (x : Request) :
    basis check_541ff0189d65_38 x = .allowed ↔ established check_541ff0189d65_38 x :=
  basis_iff check_541ff0189d65_38 x
example : tests check_541ff0189d65_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第四十七条（节选）　县级以上地方人民政府及有关行政管理部门可以采取购买服务的方式委托行业协会、商会、市场中介组织等社会组织为中小企业提供公共服务。
主体许可行为
-/
def check_26a4d8af53d9_47 : Rule := ⟨.may, none, some "县级以上地方人民政府及有关行政管理部门", "采取购买服务的方式委托行业协会、商会、市场中介组织等社会组织为中小企业提供公共服务"⟩
theorem rule_26a4d8af53d9_47 (x : Request) :
    basis check_26a4d8af53d9_47 x = .allowed ↔ established check_26a4d8af53d9_47 x :=
  basis_iff check_26a4d8af53d9_47 x
example : tests check_26a4d8af53d9_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第三十七条（节选）　农业研究开发和技术推广机构、院校科技人员可以依法经营销售包括种子在内的自行或者合作研究开发的产品。
主体许可行为
-/
def check_36b1793e431f_37 : Rule := ⟨.may, none, some "农业研究开发和技术推广机构、院校科技人员", "依法经营销售包括种子在内的自行或者合作研究开发的产品"⟩
theorem rule_36b1793e431f_37 (x : Request) :
    basis check_36b1793e431f_37 x = .allowed ↔ established check_36b1793e431f_37 x :=
  basis_iff check_36b1793e431f_37 x
example : tests check_36b1793e431f_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第二十七条（节选）　需要使用其他农村集体土地的，可以通过招标、拍卖、公开协商等方式取得荒山、荒滩等土地承包经营权。
条件许可行为
-/
def check_ef0f175013c2_27 : Rule := ⟨.may, some "需要使用其他农村集体土地的", none, "通过招标、拍卖、公开协商等方式取得荒山、荒滩等土地承包经营权"⟩
theorem rule_ef0f175013c2_27 (x : Request) :
    basis check_ef0f175013c2_27 x = .allowed ↔ established check_ef0f175013c2_27 x :=
  basis_iff check_ef0f175013c2_27 x
example : tests check_ef0f175013c2_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第二十八条（节选）　闽台农业合作项目需要使用海域的，可以依法申请取得海域使用权。
条件许可行为
-/
def check_ef0f175013c2_28 : Rule := ⟨.may, some "闽台农业合作项目需要使用海域的", none, "依法申请取得海域使用权"⟩
theorem rule_ef0f175013c2_28 (x : Request) :
    basis check_ef0f175013c2_28 x = .allowed ↔ established check_ef0f175013c2_28 x :=
  basis_iff check_ef0f175013c2_28 x
example : tests check_ef0f175013c2_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第八条（节选）　华侨房屋承租人拒绝按本规定与房屋出租人签订租赁合同的，出租人有权收回房屋。
条件权利行使
-/
def check_6e78ac9ad7a7_8 : Rule := ⟨.right, some "华侨房屋承租人拒绝按本规定与房屋出租人签订租赁合同的", some "出租人", "收回房屋"⟩
theorem rule_6e78ac9ad7a7_8 (x : Request) :
    basis check_6e78ac9ad7a7_8 x = .entitled ↔ established check_6e78ac9ad7a7_8 x :=
  basis_iff check_6e78ac9ad7a7_8 x
example : tests check_6e78ac9ad7a7_8 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第九条（节选）　承租人违反租赁合同的，出租人有权提前终止合同。
条件权利行使
-/
def check_6e78ac9ad7a7_9 : Rule := ⟨.right, some "承租人违反租赁合同的", some "出租人", "提前终止合同"⟩
theorem rule_6e78ac9ad7a7_9 (x : Request) :
    basis check_6e78ac9ad7a7_9 x = .entitled ↔ established check_6e78ac9ad7a7_9 x :=
  basis_iff check_6e78ac9ad7a7_9 x
example : tests check_6e78ac9ad7a7_9 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第十五条（节选）　华侨投资企业有权拒付法律、法规和规章规定以外的收费。
主体权利行使
-/
def check_00e72ec6a4c3_15 : Rule := ⟨.right, none, some "华侨投资企业", "拒付法律、法规和规章规定以外的收费"⟩
theorem rule_00e72ec6a4c3_15 (x : Request) :
    basis check_00e72ec6a4c3_15 x = .entitled ↔ established check_00e72ec6a4c3_15 x :=
  basis_iff check_00e72ec6a4c3_15 x
example : tests check_00e72ec6a4c3_15 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第二十三条（节选）　情节严重的，可以暂扣由交通主管部门发放的证件。
条件许可行为
-/
def check_aafcd7199ffd_23 : Rule := ⟨.may, some "情节严重的", none, "暂扣由交通主管部门发放的证件"⟩
theorem rule_aafcd7199ffd_23 (x : Request) :
    basis check_aafcd7199ffd_23 x = .allowed ↔ established check_aafcd7199ffd_23 x :=
  basis_iff check_aafcd7199ffd_23 x
example : tests check_aafcd7199ffd_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第十二条（节选）　地方各级人民政府对开发、引进、推广先进适用农业机械的，可以安排专项资金予以补助或者奖励。
条件许可行为
-/
def check_258f51bbffcd_12 : Rule := ⟨.may, some "地方各级人民政府对开发、引进、推广先进适用农业机械的", none, "安排专项资金予以补助或者奖励"⟩
theorem rule_258f51bbffcd_12 (x : Request) :
    basis check_258f51bbffcd_12 x = .allowed ↔ established check_258f51bbffcd_12 x :=
  basis_iff check_258f51bbffcd_12 x
example : tests check_258f51bbffcd_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第九条（节选）　任何单位和个人有权对破坏华侨历史文化遗存的行为进行劝阻、举报。
主体权利行使
-/
def check_b7c73e090ffa_9 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏华侨历史文化遗存的行为进行劝阻、举报"⟩
theorem rule_b7c73e090ffa_9 (x : Request) :
    basis check_b7c73e090ffa_9 x = .entitled ↔ established check_b7c73e090ffa_9 x :=
  basis_iff check_b7c73e090ffa_9 x
example : tests check_b7c73e090ffa_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第三十四条（节选）　设区的市、县（市、区）人民政府可以依法通过购买、产权置换、租赁等方式对华侨历史文化遗存进行保护利用。
主体许可行为
-/
def check_b7c73e090ffa_34 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", "依法通过购买、产权置换、租赁等方式对华侨历史文化遗存进行保护利用"⟩
theorem rule_b7c73e090ffa_34 (x : Request) :
    basis check_b7c73e090ffa_34 x = .allowed ↔ established check_b7c73e090ffa_34 x :=
  basis_iff check_b7c73e090ffa_34 x
example : tests check_b7c73e090ffa_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第八条（节选）　县级以上地方人民代表大会可以邀请华侨列席会议。
主体许可行为
-/
def check_adcfa1acd905_8 : Rule := ⟨.may, none, some "县级以上地方人民代表大会", "邀请华侨列席会议"⟩
theorem rule_adcfa1acd905_8 (x : Request) :
    basis check_adcfa1acd905_8 x = .allowed ↔ established check_adcfa1acd905_8 x :=
  basis_iff check_adcfa1acd905_8 x
example : tests check_adcfa1acd905_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第二十一条（节选）　在本省离休、退休后出国定居的华侨回本省就医的，可以按照国家和本省规定享受医疗或者医疗保险待遇。
条件许可行为
-/
def check_adcfa1acd905_21 : Rule := ⟨.may, some "在本省离休、退休后出国定居的华侨回本省就医的", none, "按照国家和本省规定享受医疗或者医疗保险待遇"⟩
theorem rule_adcfa1acd905_21 (x : Request) :
    basis check_adcfa1acd905_21 x = .allowed ↔ established check_adcfa1acd905_21 x :=
  basis_iff check_adcfa1acd905_21 x
example : tests check_adcfa1acd905_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第二十四条（节选）　其所承包土地无力耕种的，可以委托代耕或者通过转包、出租、转让等形式依法流转土地承包经营权。
条件许可行为
-/
def check_adcfa1acd905_24 : Rule := ⟨.may, some "其所承包土地无力耕种的", none, "委托代耕或者通过转包、出租、转让等形式依法流转土地承包经营权"⟩
theorem rule_adcfa1acd905_24 (x : Request) :
    basis check_adcfa1acd905_24 x = .allowed ↔ established check_adcfa1acd905_24 x :=
  basis_iff check_adcfa1acd905_24 x
example : tests check_adcfa1acd905_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第五十条（节选）　建议未被采纳的，可以报经省人民政府同意后确定为历史建筑并通报所在地城市、县人民政府。
条件许可行为
-/
def check_87beb5c038b7_50 : Rule := ⟨.may, some "建议未被采纳的", none, "报经省人民政府同意后确定为历史建筑并通报所在地城市、县人民政府"⟩
theorem rule_87beb5c038b7_50 (x : Request) :
    basis check_87beb5c038b7_50 x = .allowed ↔ established check_87beb5c038b7_50 x :=
  basis_iff check_87beb5c038b7_50 x
example : tests check_87beb5c038b7_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第二十一条（节选）　人口少不能产生一名代表的，可以与邻近的村民、居民组织合并划为一个选区。
条件许可行为
-/
def check_27c48bbf3fdd_21 : Rule := ⟨.may, some "人口少不能产生一名代表的", none, "与邻近的村民、居民组织合并划为一个选区"⟩
theorem rule_27c48bbf3fdd_21 (x : Request) :
    basis check_27c48bbf3fdd_21 x = .allowed ↔ established check_27c48bbf3fdd_21 x :=
  basis_iff check_27c48bbf3fdd_21 x
example : tests check_27c48bbf3fdd_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第四十条（节选）　国家安全机关依法对违法人员作出行政拘留处罚决定后，可以送设区的市直属拘留所执行。
条件许可行为
-/
def check_d97fede34703_40 : Rule := ⟨.may, some "国家安全机关依法对违法人员作出行政拘留处罚决定后", none, "送设区的市直属拘留所执行"⟩
theorem rule_d97fede34703_40 (x : Request) :
    basis check_d97fede34703_40 x = .allowed ↔ established check_d97fede34703_40 x :=
  basis_iff check_d97fede34703_40 x
example : tests check_d97fede34703_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第三十七条（节选）　有关人大专门委员会、人大常委会工作机构在办理审查要求或者审查建议时，可以听取提出审查要求或者审查建议的国家机关、社会组织、企业事业单位或者公民的意见。
条件许可行为
-/
def check_74d45ed4ac3e_37 : Rule := ⟨.may, some "有关人大专门委员会、人大常委会工作机构在办理审查要求或者审查建议时", none, "听取提出审查要求或者审查建议的国家机关、社会组织、企业事业单位或者公民的意见"⟩
theorem rule_74d45ed4ac3e_37 (x : Request) :
    basis check_74d45ed4ac3e_37 x = .allowed ↔ established check_74d45ed4ac3e_37 x :=
  basis_iff check_74d45ed4ac3e_37 x
example : tests check_74d45ed4ac3e_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第六条（节选）　人民政府、监察委员会、人民法院、人民检察院可以向本级人大常委会提出有关重大事项的报告。
主体许可行为
-/
def check_08c489470381_6 : Rule := ⟨.may, none, some "人民政府、监察委员会、人民法院、人民检察院", "向本级人大常委会提出有关重大事项的报告"⟩
theorem rule_08c489470381_6 (x : Request) :
    basis check_08c489470381_6 x = .allowed ↔ established check_08c489470381_6 x :=
  basis_iff check_08c489470381_6 x
example : tests check_08c489470381_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第十八条（节选）　对不执行决议、决定或者执行不力造成严重后果的，人大常委会可以通过询问、质询、特定问题调查等方式加强监督。
条件许可行为
-/
def check_08c489470381_18 : Rule := ⟨.may, some "对不执行决议、决定或者执行不力造成严重后果的", some "人大常委会", "通过询问、质询、特定问题调查等方式加强监督"⟩
theorem rule_08c489470381_18 (x : Request) :
    basis check_08c489470381_18 x = .allowed ↔ established check_08c489470381_18 x :=
  basis_iff check_08c489470381_18 x
example : tests check_08c489470381_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第四条（节选）　当事人对人民政府处理决定不服的，可以依法向上一级人民政府申请复议或向人民法院提起诉讼。
条件许可行为
-/
def check_e799d3fb3980_4 : Rule := ⟨.may, some "当事人对人民政府处理决定不服的", none, "依法向上一级人民政府申请复议或向人民法院提起诉讼"⟩
theorem rule_e799d3fb3980_4 (x : Request) :
    basis check_e799d3fb3980_4 x = .allowed ↔ established check_e799d3fb3980_4 x :=
  basis_iff check_e799d3fb3980_4 x
example : tests check_e799d3fb3980_4 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第四条（节选）　上级登记部门可以将其负责的土地登记工作委托下级登记部门办理。
主体许可行为
-/
def check_2e6325da2d62_4 : Rule := ⟨.may, none, some "上级登记部门", "将其负责的土地登记工作委托下级登记部门办理"⟩
theorem rule_2e6325da2d62_4 (x : Request) :
    basis check_2e6325da2d62_4 x = .allowed ↔ established check_2e6325da2d62_4 x :=
  basis_iff check_2e6325da2d62_4 x
example : tests check_2e6325da2d62_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第十一条（节选）　逾期拒不纠正的，有权依法予以撤销或变更。
条件权利行使
-/
def check_358088361cfc_11 : Rule := ⟨.right, some "逾期拒不纠正的", none, "依法予以撤销或变更"⟩
theorem rule_358088361cfc_11 (x : Request) :
    basis check_358088361cfc_11 x = .entitled ↔ established check_358088361cfc_11 x :=
  basis_iff check_358088361cfc_11 x
example : tests check_358088361cfc_11 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第十五条（节选）　上级土地管理部门可以处理下级土地管理部门管辖的土地违法案件；
主体许可行为
-/
def check_358088361cfc_15 : Rule := ⟨.may, none, some "上级土地管理部门", "处理下级土地管理部门管辖的土地违法案件"⟩
theorem rule_358088361cfc_15 (x : Request) :
    basis check_358088361cfc_15 x = .allowed ↔ established check_358088361cfc_15 x :=
  basis_iff check_358088361cfc_15 x
example : tests check_358088361cfc_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第三十五条（节选）　原土地使用权人对收回土地使用权行为和补偿金额有异议的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_a6764ba02342_35 : Rule := ⟨.may, some "原土地使用权人对收回土地使用权行为和补偿金额有异议的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_a6764ba02342_35 (x : Request) :
    basis check_a6764ba02342_35 x = .allowed ↔ established check_a6764ba02342_35 x :=
  basis_iff check_a6764ba02342_35 x
example : tests check_a6764ba02342_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第二十六条（节选）　地方金融监管部门发现地方金融组织存在违反监督管理规定的行为或者风险隐患的，可以采取监管谈话、出具警示函、向利益相关人进行风险提示等措施。
条件许可行为
-/
def check_1559be5bd051_26 : Rule := ⟨.may, some "地方金融监管部门发现地方金融组织存在违反监督管理规定的行为或者风险隐患的", none, "采取监管谈话、出具警示函、向利益相关人进行风险提示等措施"⟩
theorem rule_1559be5bd051_26 (x : Request) :
    basis check_1559be5bd051_26 x = .allowed ↔ established check_1559be5bd051_26 x :=
  basis_iff check_1559be5bd051_26 x
example : tests check_1559be5bd051_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第三十二条（节选）　任何单位和个人有权对地方金融组织的违法违规行为进行举报。
主体权利行使
-/
def check_1559be5bd051_32 : Rule := ⟨.right, none, some "任何单位和个人", "对地方金融组织的违法违规行为进行举报"⟩
theorem rule_1559be5bd051_32 (x : Request) :
    basis check_1559be5bd051_32 x = .entitled ↔ established check_1559be5bd051_32 x :=
  basis_iff check_1559be5bd051_32 x
example : tests check_1559be5bd051_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第三十七条（节选）　地方金融组织存在重大风险隐患的，地方金融监管部门可以依法采取责令暂停相关业务、责令停止增设分支机构等控制风险扩大的措施。
条件许可行为
-/
def check_1559be5bd051_37 : Rule := ⟨.may, some "地方金融组织存在重大风险隐患的", some "地方金融监管部门", "依法采取责令暂停相关业务、责令停止增设分支机构等控制风险扩大的措施"⟩
theorem rule_1559be5bd051_37 (x : Request) :
    basis check_1559be5bd051_37 x = .allowed ↔ established check_1559be5bd051_37 x :=
  basis_iff check_1559be5bd051_37 x
example : tests check_1559be5bd051_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第二十六条（节选）　农村生活垃圾无法按照第二十四条规定分类投放的，可以先分为厨余垃圾与其他类型生活垃圾两类进行投放。
条件许可行为
-/
def check_d29a035b8004_26 : Rule := ⟨.may, some "农村生活垃圾无法按照第二十四条规定分类投放的", none, "先分为厨余垃圾与其他类型生活垃圾两类进行投放"⟩
theorem rule_d29a035b8004_26 (x : Request) :
    basis check_d29a035b8004_26 x = .allowed ↔ established check_d29a035b8004_26 x :=
  basis_iff check_d29a035b8004_26 x
example : tests check_d29a035b8004_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第五十六条（节选）　设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门可以委托专业机构、行业协会等对生活垃圾处理情况进行评估或者社会满意度测评。
主体许可行为
-/
def check_d29a035b8004_56 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门", "委托专业机构、行业协会等对生活垃圾处理情况进行评估或者社会满意度测评"⟩
theorem rule_d29a035b8004_56 (x : Request) :
    basis check_d29a035b8004_56 x = .allowed ↔ established check_d29a035b8004_56 x :=
  basis_iff check_d29a035b8004_56 x
example : tests check_d29a035b8004_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第三十三条（节选）　当事人对处罚决定不服的，可以依法申请复议或向人民法院起诉。
条件许可行为
-/
def check_a67a2579b4a4_33 : Rule := ⟨.may, some "当事人对处罚决定不服的", none, "依法申请复议或向人民法院起诉"⟩
theorem rule_a67a2579b4a4_33 (x : Request) :
    basis check_a67a2579b4a4_33 x = .allowed ↔ established check_a67a2579b4a4_33 x :=
  basis_iff check_a67a2579b4a4_33 x
example : tests check_a67a2579b4a4_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第十八条（节选）　声明发布后满九十日无异议的，可以申请补发房屋产权证书。
条件许可行为
-/
def check_ce545c71258e_18 : Rule := ⟨.may, some "声明发布后满九十日无异议的", none, "申请补发房屋产权证书"⟩
theorem rule_ce545c71258e_18 (x : Request) :
    basis check_ce545c71258e_18 x = .allowed ↔ established check_ce545c71258e_18 x :=
  basis_iff check_ce545c71258e_18 x
example : tests check_ce545c71258e_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第二十一条（节选）　企业、职工和城镇个体劳动者有权向社会劳动保险机构查询。
主体权利行使
-/
def check_ba140424a521_21 : Rule := ⟨.right, none, some "企业、职工和城镇个体劳动者", "向社会劳动保险机构查询"⟩
theorem rule_ba140424a521_21 (x : Request) :
    basis check_ba140424a521_21 x = .entitled ↔ established check_ba140424a521_21 x :=
  basis_iff check_ba140424a521_21 x
example : tests check_ba140424a521_21 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第十三条（节选）　外商投资企业职工总数二百人以上的，可以设专职工会主席。
条件许可行为
-/
def check_397580c0f0a6_13 : Rule := ⟨.may, some "外商投资企业职工总数二百人以上的", none, "设专职工会主席"⟩
theorem rule_397580c0f0a6_13 (x : Request) :
    basis check_397580c0f0a6_13 x = .allowed ↔ established check_397580c0f0a6_13 x :=
  basis_iff check_397580c0f0a6_13 x
example : tests check_397580c0f0a6_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第二十条（节选）　调解不成的，当事人可以依法提起仲裁、行政裁决、行政复议、诉讼等方式解决纠纷。
条件许可行为
-/
def check_9f21feb486e4_20 : Rule := ⟨.may, some "调解不成的", some "当事人", "依法提起仲裁、行政裁决、行政复议、诉讼等方式解决纠纷"⟩
theorem rule_9f21feb486e4_20 (x : Request) :
    basis check_9f21feb486e4_20 x = .allowed ↔ established check_9f21feb486e4_20 x :=
  basis_iff check_9f21feb486e4_20 x
example : tests check_9f21feb486e4_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第三十二条（节选）　民商事仲裁委员会对纠纷作出裁决前，可以引导当事人和解或者调解。
条件许可行为
-/
def check_9f21feb486e4_32 : Rule := ⟨.may, some "民商事仲裁委员会对纠纷作出裁决前", none, "引导当事人和解或者调解"⟩
theorem rule_9f21feb486e4_32 (x : Request) :
    basis check_9f21feb486e4_32 x = .allowed ↔ established check_9f21feb486e4_32 x :=
  basis_iff check_9f21feb486e4_32 x
example : tests check_9f21feb486e4_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第三十四条（节选）　对符合法定条件的，可以进行调解；
条件许可行为
-/
def check_9f21feb486e4_34 : Rule := ⟨.may, some "对符合法定条件的", none, "进行调解"⟩
theorem rule_9f21feb486e4_34 (x : Request) :
    basis check_9f21feb486e4_34 x = .allowed ↔ established check_9f21feb486e4_34 x :=
  basis_iff check_9f21feb486e4_34 x
example : tests check_9f21feb486e4_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第四十二条（节选）　当事人就协议内容、效力、履行产生争议的，可以依法向仲裁机构申请仲裁或者向人民法院提起诉讼。
条件许可行为
-/
def check_9f21feb486e4_42 : Rule := ⟨.may, some "当事人就协议内容、效力、履行产生争议的", none, "依法向仲裁机构申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_9f21feb486e4_42 (x : Request) :
    basis check_9f21feb486e4_42 x = .allowed ↔ established check_9f21feb486e4_42 x :=
  basis_iff check_9f21feb486e4_42 x
example : tests check_9f21feb486e4_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第二十五条（节选）　本省内城镇失业人员可以选择在原单位所在地或者户籍所在地享受失业保险待遇。
主体许可行为
-/
def check_0bf2f3cfdc27_25 : Rule := ⟨.may, none, some "本省内城镇失业人员", "选择在原单位所在地或者户籍所在地享受失业保险待遇"⟩
theorem rule_0bf2f3cfdc27_25 (x : Request) :
    basis check_0bf2f3cfdc27_25 x = .allowed ↔ established check_0bf2f3cfdc27_25 x :=
  basis_iff check_0bf2f3cfdc27_25 x
example : tests check_0bf2f3cfdc27_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第三十五条（节选）　对失业保险经办机构发放失业保险金、生活补助费及其他失业保险补助费用有争议的，可以要求社会保障主管部门协调处理；
条件许可行为
-/
def check_0bf2f3cfdc27_35 : Rule := ⟨.may, some "对失业保险经办机构发放失业保险金、生活补助费及其他失业保险补助费用有争议的", none, "要求社会保障主管部门协调处理"⟩
theorem rule_0bf2f3cfdc27_35 (x : Request) :
    basis check_0bf2f3cfdc27_35 x = .allowed ↔ established check_0bf2f3cfdc27_35 x :=
  basis_iff check_0bf2f3cfdc27_35 x
example : tests check_0bf2f3cfdc27_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第十三条（节选）　妇女和妇女组织有权向各级国家机关提出妇女权益保障方面的意见和建议。
主体权利行使
-/
def check_6b6067f62677_13 : Rule := ⟨.right, none, some "妇女和妇女组织", "向各级国家机关提出妇女权益保障方面的意见和建议"⟩
theorem rule_6b6067f62677_13 (x : Request) :
    basis check_6b6067f62677_13 x = .entitled ↔ established check_6b6067f62677_13 x :=
  basis_iff check_6b6067f62677_13 x
example : tests check_6b6067f62677_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第三十六条（节选）　女职工在孕期、哺乳期、更年期不适应原工作岗位的，可以与用人单位协商调整该期间的工作岗位或者改善相应的工作条件。
条件许可行为
-/
def check_6b6067f62677_36 : Rule := ⟨.may, some "女职工在孕期、哺乳期、更年期不适应原工作岗位的", none, "与用人单位协商调整该期间的工作岗位或者改善相应的工作条件"⟩
theorem rule_6b6067f62677_36 (x : Request) :
    basis check_6b6067f62677_36 x = .allowed ↔ established check_6b6067f62677_36 x :=
  basis_iff check_6b6067f62677_36 x
example : tests check_6b6067f62677_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第三十八条（节选）　县级以上地方人民政府可以建立对依法保障职工生育权益用人单位的激励机制。
主体许可行为
-/
def check_6b6067f62677_38 : Rule := ⟨.may, none, some "县级以上地方人民政府", "建立对依法保障职工生育权益用人单位的激励机制"⟩
theorem rule_6b6067f62677_38 (x : Request) :
    basis check_6b6067f62677_38 x = .allowed ↔ established check_6b6067f62677_38 x :=
  basis_iff check_6b6067f62677_38 x
example : tests check_6b6067f62677_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第四十六条（节选）　女方因抚育子女、照顾老人、协助男方工作等负担较多义务的，有权在离婚时要求男方予以补偿。
条件权利行使
-/
def check_6b6067f62677_46 : Rule := ⟨.right, some "女方因抚育子女、照顾老人、协助男方工作等负担较多义务的", none, "在离婚时要求男方予以补偿"⟩
theorem rule_6b6067f62677_46 (x : Request) :
    basis check_6b6067f62677_46 x = .entitled ↔ established check_6b6067f62677_46 x :=
  basis_iff check_6b6067f62677_46 x
example : tests check_6b6067f62677_46 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第五十八条（节选）　符合法定情形的，检察机关可以依法提起公益诉讼。
条件许可行为
-/
def check_6b6067f62677_58 : Rule := ⟨.may, some "符合法定情形的", some "检察机关", "依法提起公益诉讼"⟩
theorem rule_6b6067f62677_58 (x : Request) :
    basis check_6b6067f62677_58 x = .allowed ↔ established check_6b6067f62677_58 x :=
  basis_iff check_6b6067f62677_58 x
example : tests check_6b6067f62677_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第十四条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_79188b42c64e_14 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_79188b42c64e_14 (x : Request) :
    basis check_79188b42c64e_14 x = .allowed ↔ established check_79188b42c64e_14 x :=
  basis_iff check_79188b42c64e_14 x
example : tests check_79188b42c64e_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第十六条（节选）　乡、民族乡、镇的人民代表大会代表有权依照法律、法规规定的程序提出对本级人民政府的质询案。
主体权利行使
-/
def check_79188b42c64e_16 : Rule := ⟨.right, none, some "乡、民族乡、镇的人民代表大会代表", "依照法律、法规规定的程序提出对本级人民政府的质询案"⟩
theorem rule_79188b42c64e_16 (x : Request) :
    basis check_79188b42c64e_16 x = .entitled ↔ established check_79188b42c64e_16 x :=
  basis_iff check_79188b42c64e_16 x
example : tests check_79188b42c64e_16 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第十七条（节选）　代表有权依照法律、法规规定的程序提出罢免案。
主体权利行使
-/
def check_79188b42c64e_17 : Rule := ⟨.right, none, some "代表", "依照法律、法规规定的程序提出罢免案"⟩
theorem rule_79188b42c64e_17 (x : Request) :
    basis check_79188b42c64e_17 x = .entitled ↔ established check_79188b42c64e_17 x :=
  basis_iff check_79188b42c64e_17 x
example : tests check_79188b42c64e_17 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第二十三条（节选）　县级以上的地方各级人民代表大会常务委员会经上一级人民代表大会常务委员会同意后，可以组织上一级人民代表大会代表在本行政区域内跨原选举单位进行视察。
条件许可行为
-/
def check_79188b42c64e_23 : Rule := ⟨.may, some "县级以上的地方各级人民代表大会常务委员会经上一级人民代表大会常务委员会同意后", none, "组织上一级人民代表大会代表在本行政区域内跨原选举单位进行视察"⟩
theorem rule_79188b42c64e_23 (x : Request) :
    basis check_79188b42c64e_23 x = .allowed ↔ established check_79188b42c64e_23 x :=
  basis_iff check_79188b42c64e_23 x
example : tests check_79188b42c64e_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第二十五条（节选）　县级以上的地方各级人民代表大会常务委员会经上一级人民代表大会常务委员会同意后，可以组织上一级人民代表大会代表在本行政区域内跨原选举单位开展专题调研。
条件许可行为
-/
def check_79188b42c64e_25 : Rule := ⟨.may, some "县级以上的地方各级人民代表大会常务委员会经上一级人民代表大会常务委员会同意后", none, "组织上一级人民代表大会代表在本行政区域内跨原选举单位开展专题调研"⟩
theorem rule_79188b42c64e_25 (x : Request) :
    basis check_79188b42c64e_25 x = .allowed ↔ established check_79188b42c64e_25 x :=
  basis_iff check_79188b42c64e_25 x
example : tests check_79188b42c64e_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第二十七条（节选）　县级以上的地方各级人民代表大会代表可以应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议；
主体许可行为
-/
def check_79188b42c64e_27 : Rule := ⟨.may, none, some "县级以上的地方各级人民代表大会代表", "应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议"⟩
theorem rule_79188b42c64e_27 (x : Request) :
    basis check_79188b42c64e_27 x = .allowed ↔ established check_79188b42c64e_27 x :=
  basis_iff check_79188b42c64e_27 x
example : tests check_79188b42c64e_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第四十四条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_79188b42c64e_44 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_79188b42c64e_44 (x : Request) :
    basis check_79188b42c64e_44 x = .entitled ↔ established check_79188b42c64e_44 x :=
  basis_iff check_79188b42c64e_44 x
example : tests check_79188b42c64e_44 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第四十五条（节选）　县级人民代表大会代表可以向本级人民代表大会常务委员会书面提出辞职。
主体许可行为
-/
def check_79188b42c64e_45 : Rule := ⟨.may, none, some "县级人民代表大会代表", "向本级人民代表大会常务委员会书面提出辞职"⟩
theorem rule_79188b42c64e_45 (x : Request) :
    basis check_79188b42c64e_45 x = .allowed ↔ established check_79188b42c64e_45 x :=
  basis_iff check_79188b42c64e_45 x
example : tests check_79188b42c64e_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第十六条（节选）　从本省口岸入境的，可以向所在地口岸签证机关办理《台湾居民来往大陆通行证》以及签注。
条件许可行为
-/
def check_c72ec35c080a_16 : Rule := ⟨.may, some "从本省口岸入境的", none, "向所在地口岸签证机关办理《台湾居民来往大陆通行证》以及签注"⟩
theorem rule_c72ec35c080a_16 (x : Request) :
    basis check_c72ec35c080a_16 x = .allowed ↔ established check_c72ec35c080a_16 x :=
  basis_iff check_c72ec35c080a_16 x
example : tests check_c72ec35c080a_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第二十条（节选）　台湾地区相关资格证书经本省有关部门依法确认的，可以在本省适用。
条件许可行为
-/
def check_c72ec35c080a_20 : Rule := ⟨.may, some "台湾地区相关资格证书经本省有关部门依法确认的", none, "在本省适用"⟩
theorem rule_c72ec35c080a_20 (x : Request) :
    basis check_c72ec35c080a_20 x = .allowed ↔ established check_c72ec35c080a_20 x :=
  basis_iff check_c72ec35c080a_20 x
example : tests check_c72ec35c080a_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第二十六条（节选）　台湾同胞投资企业可以依照国务院《社会团体登记管理条例》的规定在其所在设区的市以及台湾同胞投资相对集中的县（市、区）成立台湾同胞投资企业协会。
主体许可行为
-/
def check_c72ec35c080a_26 : Rule := ⟨.may, none, some "台湾同胞投资企业", "依照国务院《社会团体登记管理条例》的规定在其所在设区的市以及台湾同胞投资相对集中的县（市、区）成立台湾同胞投资企业协会"⟩
theorem rule_c72ec35c080a_26 (x : Request) :
    basis check_c72ec35c080a_26 x = .allowed ↔ established check_c72ec35c080a_26 x :=
  basis_iff check_c72ec35c080a_26 x
example : tests check_c72ec35c080a_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第十一条（节选）　常务委员会办事机构可以通过常务委员会网站、基层联系点、代表联络站或者新闻媒体等公开征集监督议题建议。
主体许可行为
-/
def check_0b08bedcdc43_11 : Rule := ⟨.may, none, some "常务委员会办事机构", "通过常务委员会网站、基层联系点、代表联络站或者新闻媒体等公开征集监督议题建议"⟩
theorem rule_0b08bedcdc43_11 (x : Request) :
    basis check_0b08bedcdc43_11 x = .allowed ↔ established check_0b08bedcdc43_11 x :=
  basis_iff check_0b08bedcdc43_11 x
example : tests check_0b08bedcdc43_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第三十一条（节选）　执法检查前，有关专门委员会或者常务委员会有关工作机构可以对重点问题开展专题调查研究。
条件许可行为
-/
def check_0b08bedcdc43_31 : Rule := ⟨.may, some "执法检查前", some "有关专门委员会或者常务委员会有关工作机构", "对重点问题开展专题调查研究"⟩
theorem rule_0b08bedcdc43_31 (x : Request) :
    basis check_0b08bedcdc43_31 x = .allowed ↔ established check_0b08bedcdc43_31 x :=
  basis_iff check_0b08bedcdc43_31 x
example : tests check_0b08bedcdc43_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第四十条（节选）　常务委员会进行专题询问后，可以在本次常务委员会会议上对被询问机关的专项工作进行满意度测评。
条件许可行为
-/
def check_0b08bedcdc43_40 : Rule := ⟨.may, some "常务委员会进行专题询问后", none, "在本次常务委员会会议上对被询问机关的专项工作进行满意度测评"⟩
theorem rule_0b08bedcdc43_40 (x : Request) :
    basis check_0b08bedcdc43_40 x = .allowed ↔ established check_0b08bedcdc43_40 x :=
  basis_iff check_0b08bedcdc43_40 x
example : tests check_0b08bedcdc43_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第四十六条（节选）　常务委员会可以作出相应的决议、决定。
主体许可行为
-/
def check_0b08bedcdc43_46 : Rule := ⟨.may, none, some "常务委员会", "作出相应的决议、决定"⟩
theorem rule_0b08bedcdc43_46 (x : Request) :
    basis check_0b08bedcdc43_46 x = .allowed ↔ established check_0b08bedcdc43_46 x :=
  basis_iff check_0b08bedcdc43_46 x
example : tests check_0b08bedcdc43_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第十三条（节选）　用人单位未依法成立工会的，劳动者可以加入工作地的乡镇、街道、工业园区、村、社区工会或者区域性、行业性工会联合会、联合工会。
条件许可行为
-/
def check_e6a3cf3b0c02_13 : Rule := ⟨.may, some "用人单位未依法成立工会的", some "劳动者", "加入工作地的乡镇、街道、工业园区、村、社区工会或者区域性、行业性工会联合会、联合工会"⟩
theorem rule_e6a3cf3b0c02_13 (x : Request) :
    basis check_e6a3cf3b0c02_13 x = .allowed ↔ established check_e6a3cf3b0c02_13 x :=
  basis_iff check_e6a3cf3b0c02_13 x
example : tests check_e6a3cf3b0c02_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第七条（节选）　对办理《中华人民共和国残疾人证》有异议的，可以向上一级残疾人联合会申诉。
条件许可行为
-/
def check_1b7ae0a399a8_7 : Rule := ⟨.may, some "对办理《中华人民共和国残疾人证》有异议的", none, "向上一级残疾人联合会申诉"⟩
theorem rule_1b7ae0a399a8_7 (x : Request) :
    basis check_1b7ae0a399a8_7 x = .allowed ↔ established check_1b7ae0a399a8_7 x :=
  basis_iff check_1b7ae0a399a8_7 x
example : tests check_1b7ae0a399a8_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第二十九条（节选）　盲人医疗按摩人员可以按照规定申报评审专业技术职务任职资格。
主体许可行为
-/
def check_1b7ae0a399a8_29 : Rule := ⟨.may, none, some "盲人医疗按摩人员", "按照规定申报评审专业技术职务任职资格"⟩
theorem rule_1b7ae0a399a8_29 (x : Request) :
    basis check_1b7ae0a399a8_29 x = .allowed ↔ established check_1b7ae0a399a8_29 x :=
  basis_iff check_1b7ae0a399a8_29 x
example : tests check_1b7ae0a399a8_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第二十四条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_66e0ce365311_24 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_66e0ce365311_24 (x : Request) :
    basis check_66e0ce365311_24 x = .allowed ↔ established check_66e0ce365311_24 x :=
  basis_iff check_66e0ce365311_24 x
example : tests check_66e0ce365311_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第七条（节选）　消费者有权要求经营者提供商品的价格、产地、生产者、用途、性能、规格、等级、主要成分、生产日期、有效期限、检验合格证明、使用说明和售后服务等信息；
主体权利行使
-/
def check_daa5c4dc28a9_7 : Rule := ⟨.right, none, some "消费者", "要求经营者提供商品的价格、产地、生产者、用途、性能、规格、等级、主要成分、生产日期、有效期限、检验合格证明、使用说明和售后服务等信息"⟩
theorem rule_daa5c4dc28a9_7 (x : Request) :
    basis check_daa5c4dc28a9_7 x = .entitled ↔ established check_daa5c4dc28a9_7 x :=
  basis_iff check_daa5c4dc28a9_7 x
example : tests check_daa5c4dc28a9_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第十二条（节选）　消费者有权获得有关消费者的权利、经营者的义务以及消费权益争议处理方式等消费者合法权益保护方面的知识。
主体权利行使
-/
def check_daa5c4dc28a9_12 : Rule := ⟨.right, none, some "消费者", "获得有关消费者的权利、经营者的义务以及消费权益争议处理方式等消费者合法权益保护方面的知识"⟩
theorem rule_daa5c4dc28a9_12 (x : Request) :
    basis check_daa5c4dc28a9_12 x = .entitled ↔ established check_daa5c4dc28a9_12 x :=
  basis_iff check_daa5c4dc28a9_12 x
example : tests check_daa5c4dc28a9_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第十三条（节选）　消费者有权对消费者权益保护委员会的工作提出意见和建议。
主体权利行使
-/
def check_daa5c4dc28a9_13 : Rule := ⟨.right, none, some "消费者", "对消费者权益保护委员会的工作提出意见和建议"⟩
theorem rule_daa5c4dc28a9_13 (x : Request) :
    basis check_daa5c4dc28a9_13 x = .entitled ↔ established check_daa5c4dc28a9_13 x :=
  basis_iff check_daa5c4dc28a9_13 x
example : tests check_daa5c4dc28a9_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第五十六条（节选）　消费者申请仲裁或者提起诉讼时，可以向消费者权益保护委员会或者依法成立的其他调解组织申请帮助。
条件许可行为
-/
def check_daa5c4dc28a9_56 : Rule := ⟨.may, some "消费者申请仲裁或者提起诉讼时", none, "向消费者权益保护委员会或者依法成立的其他调解组织申请帮助"⟩
theorem rule_daa5c4dc28a9_56 (x : Request) :
    basis check_daa5c4dc28a9_56 x = .allowed ↔ established check_daa5c4dc28a9_56 x :=
  basis_iff check_daa5c4dc28a9_56 x
example : tests check_daa5c4dc28a9_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第五十八条（节选）　因商品或者服务质量问题有争议需要进行检测、鉴定的，消费者与经营者可以根据双方约定进行检测、鉴定；
条件许可行为
-/
def check_daa5c4dc28a9_58 : Rule := ⟨.may, some "因商品或者服务质量问题有争议需要进行检测、鉴定的", some "消费者与经营者", "根据双方约定进行检测、鉴定"⟩
theorem rule_daa5c4dc28a9_58 (x : Request) :
    basis check_daa5c4dc28a9_58 x = .allowed ↔ established check_daa5c4dc28a9_58 x :=
  basis_iff check_daa5c4dc28a9_58 x
example : tests check_daa5c4dc28a9_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第四条（节选）　公安部门可以在重点渔业水域和渔区设置派出机构。
主体许可行为
-/
def check_8324ad2d5752_4 : Rule := ⟨.may, none, some "公安部门", "在重点渔业水域和渔区设置派出机构"⟩
theorem rule_8324ad2d5752_4 (x : Request) :
    basis check_8324ad2d5752_4 x = .allowed ↔ established check_8324ad2d5752_4 x :=
  basis_iff check_8324ad2d5752_4 x
example : tests check_8324ad2d5752_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第十七条（节选）　申请小型汽车、小型自动档汽车、摩托车准驾车型的，可以自带车辆参加考试。
条件许可行为
-/
def check_cfc84faa2a5f_17 : Rule := ⟨.may, some "申请小型汽车、小型自动档汽车、摩托车准驾车型的", none, "自带车辆参加考试"⟩
theorem rule_cfc84faa2a5f_17 (x : Request) :
    basis check_cfc84faa2a5f_17 x = .allowed ↔ established check_cfc84faa2a5f_17 x :=
  basis_iff check_cfc84faa2a5f_17 x
example : tests check_cfc84faa2a5f_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第四十三条（节选）　发生自然灾害、灾害性天气、道路交通事故等严重影响道路交通安全的情形时，公安机关交通管理部门可以依法作出限制车速、调换车道、暂时中断通行、关闭高速公路等交通管制措施的决定。
条件许可行为
-/
def check_cfc84faa2a5f_43 : Rule := ⟨.may, some "发生自然灾害、灾害性天气、道路交通事故等严重影响道路交通安全的情形时", some "公安机关交通管理部门", "依法作出限制车速、调换车道、暂时中断通行、关闭高速公路等交通管制措施的决定"⟩
theorem rule_cfc84faa2a5f_43 (x : Request) :
    basis check_cfc84faa2a5f_43 x = .allowed ↔ established check_cfc84faa2a5f_43 x :=
  basis_iff check_cfc84faa2a5f_43 x
example : tests check_cfc84faa2a5f_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第六十二条（节选）　机动车所有人、管理人或者驾驶人可以在违法行为发生地或者本省的机动车号牌核发地缴纳罚款。
主体许可行为
-/
def check_cfc84faa2a5f_62 : Rule := ⟨.may, none, some "机动车所有人、管理人或者驾驶人", "在违法行为发生地或者本省的机动车号牌核发地缴纳罚款"⟩
theorem rule_cfc84faa2a5f_62 (x : Request) :
    basis check_cfc84faa2a5f_62 x = .allowed ↔ established check_cfc84faa2a5f_62 x :=
  basis_iff check_cfc84faa2a5f_62 x
example : tests check_cfc84faa2a5f_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第八条（节选）　对不具备划定自然保护地条件的，县级以上地方人民政府可以采取划定禁猎（渔）区、规定禁猎（渔）期等其他形式予以保护。
条件许可行为
-/
def check_428e7be28098_8 : Rule := ⟨.may, some "对不具备划定自然保护地条件的", some "县级以上地方人民政府", "采取划定禁猎（渔）区、规定禁猎（渔）期等其他形式予以保护"⟩
theorem rule_428e7be28098_8 (x : Request) :
    basis check_428e7be28098_8 x = .allowed ↔ established check_428e7be28098_8 x :=
  basis_iff check_428e7be28098_8 x
example : tests check_428e7be28098_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第十七条（节选）　财政部门可以给予贷款贴息。
主体许可行为
-/
def check_1c6b2fd5b196_17 : Rule := ⟨.may, none, some "财政部门", "给予贷款贴息"⟩
theorem rule_1c6b2fd5b196_17 (x : Request) :
    basis check_1c6b2fd5b196_17 x = .allowed ↔ established check_1c6b2fd5b196_17 x :=
  basis_iff check_1c6b2fd5b196_17 x
example : tests check_1c6b2fd5b196_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第十六条（节选）　职工或者用人单位发现工会劳动法律监督员利用职务便利损害其合法权益的，可以向本级或者上级工会举报投诉。
条件许可行为
-/
def check_65c6174df4a3_16 : Rule := ⟨.may, some "职工或者用人单位发现工会劳动法律监督员利用职务便利损害其合法权益的", none, "向本级或者上级工会举报投诉"⟩
theorem rule_65c6174df4a3_16 (x : Request) :
    basis check_65c6174df4a3_16 x = .allowed ↔ established check_65c6174df4a3_16 x :=
  basis_iff check_65c6174df4a3_16 x
example : tests check_65c6174df4a3_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第十三条（节选）　逾期不处理的，广播电视设施管理单位可以无偿剪除其影响部分。
条件许可行为
-/
def check_568a48b678f6_13 : Rule := ⟨.may, some "逾期不处理的", some "广播电视设施管理单位", "无偿剪除其影响部分"⟩
theorem rule_568a48b678f6_13 (x : Request) :
    basis check_568a48b678f6_13 x = .allowed ↔ established check_568a48b678f6_13 x :=
  basis_iff check_568a48b678f6_13 x
example : tests check_568a48b678f6_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第四十条（节选）　县级以上地方人民政府建设行政主管部门和交通、水利等有关行政主管部门可以委托建设工程质量监督机构对建设工程质量进行监督。
主体许可行为
-/
def check_e9cdd2da3691_40 : Rule := ⟨.may, none, some "县级以上地方人民政府建设行政主管部门和交通、水利等有关行政主管部门", "委托建设工程质量监督机构对建设工程质量进行监督"⟩
theorem rule_e9cdd2da3691_40 (x : Request) :
    basis check_e9cdd2da3691_40 x = .allowed ↔ established check_e9cdd2da3691_40 x :=
  basis_iff check_e9cdd2da3691_40 x
example : tests check_e9cdd2da3691_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第四十二条（节选）　对鉴定结论有异议的，可以申请省级建设工程质量协会组织专家重新鉴定。
条件许可行为
-/
def check_e9cdd2da3691_42 : Rule := ⟨.may, some "对鉴定结论有异议的", none, "申请省级建设工程质量协会组织专家重新鉴定"⟩
theorem rule_e9cdd2da3691_42 (x : Request) :
    basis check_e9cdd2da3691_42 x = .allowed ↔ established check_e9cdd2da3691_42 x :=
  basis_iff check_e9cdd2da3691_42 x
example : tests check_e9cdd2da3691_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第十二条（节选）　志愿服务组织可以依法采取社会团体、社会服务机构、基金会等组织形式进行登记。
主体许可行为
-/
def check_6a930fcade2b_12 : Rule := ⟨.may, none, some "志愿服务组织", "依法采取社会团体、社会服务机构、基金会等组织形式进行登记"⟩
theorem rule_6a930fcade2b_12 (x : Request) :
    basis check_6a930fcade2b_12 x = .allowed ↔ established check_6a930fcade2b_12 x :=
  basis_iff check_6a930fcade2b_12 x
example : tests check_6a930fcade2b_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第二十九条（节选）　县级以上精神文明建设指导机构、民政部门可以会同有关部门和单位对志愿服务组织负责人开展培训。
主体许可行为
-/
def check_6a930fcade2b_29 : Rule := ⟨.may, none, some "县级以上精神文明建设指导机构、民政部门", "会同有关部门和单位对志愿服务组织负责人开展培训"⟩
theorem rule_6a930fcade2b_29 (x : Request) :
    basis check_6a930fcade2b_29 x = .allowed ↔ established check_6a930fcade2b_29 x :=
  basis_iff check_6a930fcade2b_29 x
example : tests check_6a930fcade2b_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第三十六条（节选）　公务员考录、事业单位招聘时，可以将志愿服务情况纳入考察内容。
条件许可行为
-/
def check_6a930fcade2b_36 : Rule := ⟨.may, some "公务员考录、事业单位招聘时", none, "将志愿服务情况纳入考察内容"⟩
theorem rule_6a930fcade2b_36 (x : Request) :
    basis check_6a930fcade2b_36 x = .allowed ↔ established check_6a930fcade2b_36 x :=
  basis_iff check_6a930fcade2b_36 x
example : tests check_6a930fcade2b_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第二十一条（节选）　拒不停止危害房屋使用安全行为的，可以依法采取查封、扣押等相关措施。
条件许可行为
-/
def check_acc8978a5a84_21 : Rule := ⟨.may, some "拒不停止危害房屋使用安全行为的", none, "依法采取查封、扣押等相关措施"⟩
theorem rule_acc8978a5a84_21 (x : Request) :
    basis check_acc8978a5a84_21 x = .allowed ↔ established check_acc8978a5a84_21 x :=
  basis_iff check_acc8978a5a84_21 x
example : tests check_acc8978a5a84_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第四十七条（节选）　县级以上地方人民政府可以依法对危险房屋实施征收或者对危险房屋予以购买、置换。
主体许可行为
-/
def check_acc8978a5a84_47 : Rule := ⟨.may, none, some "县级以上地方人民政府", "依法对危险房屋实施征收或者对危险房屋予以购买、置换"⟩
theorem rule_acc8978a5a84_47 (x : Request) :
    basis check_acc8978a5a84_47 x = .allowed ↔ established check_acc8978a5a84_47 x :=
  basis_iff check_acc8978a5a84_47 x
example : tests check_acc8978a5a84_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第五条（节选）　各级消费者委员会、大众传播媒介、其他组织和个人有权对损害房屋消费者合法权益的行为进行监督。
主体权利行使
-/
def check_63ac0f9702a5_5 : Rule := ⟨.right, none, some "各级消费者委员会、大众传播媒介、其他组织和个人", "对损害房屋消费者合法权益的行为进行监督"⟩
theorem rule_63ac0f9702a5_5 (x : Request) :
    basis check_63ac0f9702a5_5 x = .entitled ↔ established check_63ac0f9702a5_5 x :=
  basis_iff check_63ac0f9702a5_5 x
example : tests check_63ac0f9702a5_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第六条（节选）　消费者在获得房屋前，有权知悉房屋及其相关物业的真实情况。
条件权利行使
-/
def check_63ac0f9702a5_6 : Rule := ⟨.right, some "消费者在获得房屋前", none, "知悉房屋及其相关物业的真实情况"⟩
theorem rule_63ac0f9702a5_6 (x : Request) :
    basis check_63ac0f9702a5_6 x = .entitled ↔ established check_63ac0f9702a5_6 x :=
  basis_iff check_63ac0f9702a5_6 x
example : tests check_63ac0f9702a5_6 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第十四条（节选）　消费者认为房屋面积不足、分摊的共有面积不合理时，可以委托房屋测量机构检验测定；
条件许可行为
-/
def check_63ac0f9702a5_14 : Rule := ⟨.may, some "消费者认为房屋面积不足、分摊的共有面积不合理时", none, "委托房屋测量机构检验测定"⟩
theorem rule_63ac0f9702a5_14 (x : Request) :
    basis check_63ac0f9702a5_14 x = .allowed ↔ established check_63ac0f9702a5_14 x :=
  basis_iff check_63ac0f9702a5_14 x
example : tests check_63ac0f9702a5_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第十五条（节选）　省人民政府有关部门可以依法建立评标专家库。
主体许可行为
-/
def check_e6718b0a6d5c_15 : Rule := ⟨.may, none, some "省人民政府有关部门", "依法建立评标专家库"⟩
theorem rule_e6718b0a6d5c_15 (x : Request) :
    basis check_e6718b0a6d5c_15 x = .allowed ↔ established check_e6718b0a6d5c_15 x :=
  basis_iff check_e6718b0a6d5c_15 x
example : tests check_e6718b0a6d5c_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第三十二条（节选）　教育督导机构可以委托具有教育评估监测能力的专业机构对已经确定评估监测的对象实施评估监测。
主体许可行为
-/
def check_96bc2f7f8a28_32 : Rule := ⟨.may, none, some "教育督导机构", "委托具有教育评估监测能力的专业机构对已经确定评估监测的对象实施评估监测"⟩
theorem rule_96bc2f7f8a28_32 (x : Request) :
    basis check_96bc2f7f8a28_32 x = .allowed ↔ established check_96bc2f7f8a28_32 x :=
  basis_iff check_96bc2f7f8a28_32 x
example : tests check_96bc2f7f8a28_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第六条（节选）　旅游经营者可以依法成立或者自愿加入旅游行业组织。
主体许可行为
-/
def check_50df47bf24e8_6 : Rule := ⟨.may, none, some "旅游经营者", "依法成立或者自愿加入旅游行业组织"⟩
theorem rule_50df47bf24e8_6 (x : Request) :
    basis check_50df47bf24e8_6 x = .allowed ↔ established check_50df47bf24e8_6 x :=
  basis_iff check_50df47bf24e8_6 x
example : tests check_50df47bf24e8_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第三十三条（节选）　旅游者合法权益受到损害的，有权依法获得赔偿。
条件权利行使
-/
def check_50df47bf24e8_33 : Rule := ⟨.right, some "旅游者合法权益受到损害的", none, "依法获得赔偿"⟩
theorem rule_50df47bf24e8_33 (x : Request) :
    basis check_50df47bf24e8_33 x = .entitled ↔ established check_50df47bf24e8_33 x :=
  basis_iff check_50df47bf24e8_33 x
example : tests check_50df47bf24e8_33 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第三十七条（节选）　旅游经营者有权拒绝违反法律、法规规定的收费、摊派和检查；
主体权利行使
-/
def check_50df47bf24e8_37 : Rule := ⟨.right, none, some "旅游经营者", "拒绝违反法律、法规规定的收费、摊派和检查"⟩
theorem rule_50df47bf24e8_37 (x : Request) :
    basis check_50df47bf24e8_37 x = .entitled ↔ established check_50df47bf24e8_37 x :=
  basis_iff check_50df47bf24e8_37 x
example : tests check_50df47bf24e8_37 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第六十三条（节选）　涉及公共利益的，人民检察院有权提起公益诉讼。
条件权利行使
-/
def check_db4030f7699c_63 : Rule := ⟨.right, some "涉及公共利益的", some "人民检察院", "提起公益诉讼"⟩
theorem rule_db4030f7699c_63 (x : Request) :
    basis check_db4030f7699c_63 x = .entitled ↔ established check_db4030f7699c_63 x :=
  basis_iff check_db4030f7699c_63 x
example : tests check_db4030f7699c_63 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第三十四条（节选）　当事人对处罚决定不服的，可以依法申请复议或者向人民法院起诉。
条件许可行为
-/
def check_75a7ddc08d4e_34 : Rule := ⟨.may, some "当事人对处罚决定不服的", none, "依法申请复议或者向人民法院起诉"⟩
theorem rule_75a7ddc08d4e_34 (x : Request) :
    basis check_75a7ddc08d4e_34 x = .allowed ↔ established check_75a7ddc08d4e_34 x :=
  basis_iff check_75a7ddc08d4e_34 x
example : tests check_75a7ddc08d4e_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第二十五条（节选）　当事人认为调处人员与林木林地权属争议有利害关系或者有其他关系可能影响公正处理的，可以提出回避申请。
条件许可行为
-/
def check_4d05489d519a_25 : Rule := ⟨.may, some "当事人认为调处人员与林木林地权属争议有利害关系或者有其他关系可能影响公正处理的", none, "提出回避申请"⟩
theorem rule_4d05489d519a_25 (x : Request) :
    basis check_4d05489d519a_25 x = .allowed ↔ established check_4d05489d519a_25 x :=
  basis_iff check_4d05489d519a_25 x
example : tests check_4d05489d519a_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第二十九条（节选）　当事人对林木林地权属争议调解书有异议的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_4d05489d519a_29 : Rule := ⟨.may, some "当事人对林木林地权属争议调解书有异议的", none, "依法向人民法院提起诉讼"⟩
theorem rule_4d05489d519a_29 (x : Request) :
    basis check_4d05489d519a_29 x = .allowed ↔ established check_4d05489d519a_29 x :=
  basis_iff check_4d05489d519a_29 x
example : tests check_4d05489d519a_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第十五条（节选）　《中华人民共和国林权证》遗失的，林权权利人可以向原发证机关申请补发。
条件许可行为
-/
def check_b1c0ba6a5e92_15 : Rule := ⟨.may, some "《中华人民共和国林权证》遗失的", some "林权权利人", "向原发证机关申请补发"⟩
theorem rule_b1c0ba6a5e92_15 (x : Request) :
    basis check_b1c0ba6a5e92_15 x = .allowed ↔ established check_b1c0ba6a5e92_15 x :=
  basis_iff check_b1c0ba6a5e92_15 x
example : tests check_b1c0ba6a5e92_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或向人民法院提起行政诉讼；
条件许可行为
-/
def check_8c2a5e439b99_42 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或向人民法院提起行政诉讼"⟩
theorem rule_8c2a5e439b99_42 (x : Request) :
    basis check_8c2a5e439b99_42 x = .allowed ↔ established check_8c2a5e439b99_42 x :=
  basis_iff check_8c2a5e439b99_42 x
example : tests check_8c2a5e439b99_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第三十六条（节选）　其他森林、林木、林地经营者可以根据需要建立专业或者群众森林火灾扑救队伍。
主体许可行为
-/
def check_7241dc953955_36 : Rule := ⟨.may, none, some "其他森林、林木、林地经营者", "根据需要建立专业或者群众森林火灾扑救队伍"⟩
theorem rule_7241dc953955_36 (x : Request) :
    basis check_7241dc953955_36 x = .allowed ↔ established check_7241dc953955_36 x :=
  basis_iff check_7241dc953955_36 x
example : tests check_7241dc953955_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第五十三条（节选）　武夷山国家公园所在地司法机关可以与江西省有关司法机关协同建立健全国家公园保护司法协作机制。
主体许可行为
-/
def check_3111ea86d4ef_53 : Rule := ⟨.may, none, some "武夷山国家公园所在地司法机关", "与江西省有关司法机关协同建立健全国家公园保护司法协作机制"⟩
theorem rule_3111ea86d4ef_53 (x : Request) :
    basis check_3111ea86d4ef_53 x = .allowed ↔ established check_3111ea86d4ef_53 x :=
  basis_iff check_3111ea86d4ef_53 x
example : tests check_3111ea86d4ef_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第九条（节选）　上级水行政主管部门有权处理下级水行政主管部门管辖的水事违法案件。
主体权利行使
-/
def check_5bae0adced72_9 : Rule := ⟨.right, none, some "上级水行政主管部门", "处理下级水行政主管部门管辖的水事违法案件"⟩
theorem rule_5bae0adced72_9 (x : Request) :
    basis check_5bae0adced72_9 x = .entitled ↔ established check_5bae0adced72_9 x :=
  basis_iff check_5bae0adced72_9 x
example : tests check_5bae0adced72_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第十条（节选）　逾期不纠正的，有权依法予以撤销或者变更。
条件权利行使
-/
def check_5bae0adced72_10 : Rule := ⟨.right, some "逾期不纠正的", none, "依法予以撤销或者变更"⟩
theorem rule_5bae0adced72_10 (x : Request) :
    basis check_5bae0adced72_10 x = .entitled ↔ established check_5bae0adced72_10 x :=
  basis_iff check_5bae0adced72_10 x
example : tests check_5bae0adced72_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第四十条（节选）　排污单位可以委托有治理能力的第三方代其运营水污染防治设施或者实施水污染治理。
主体许可行为
-/
def check_b68f96ee18c7_40 : Rule := ⟨.may, none, some "排污单位", "委托有治理能力的第三方代其运营水污染防治设施或者实施水污染治理"⟩
theorem rule_b68f96ee18c7_40 (x : Request) :
    basis check_b68f96ee18c7_40 x = .allowed ↔ established check_b68f96ee18c7_40 x :=
  basis_iff check_b68f96ee18c7_40 x
example : tests check_b68f96ee18c7_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第二十八条（节选）　交通运输综合执法机构和公安机关交通管理部门可以在高速公路重点收费站设立联合驻勤点。
主体许可行为
-/
def check_a068e8f87dec_28 : Rule := ⟨.may, none, some "交通运输综合执法机构和公安机关交通管理部门", "在高速公路重点收费站设立联合驻勤点"⟩
theorem rule_a068e8f87dec_28 (x : Request) :
    basis check_a068e8f87dec_28 x = .allowed ↔ established check_a068e8f87dec_28 x :=
  basis_iff check_a068e8f87dec_28 x
example : tests check_a068e8f87dec_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第十八条（节选）　当事人对人民政府处理决定不服的，可以依法向上一级人民政府申请复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_c9b5488f0aca_18 : Rule := ⟨.may, some "当事人对人民政府处理决定不服的", none, "依法向上一级人民政府申请复议或者向人民法院提起诉讼"⟩
theorem rule_c9b5488f0aca_18 (x : Request) :
    basis check_c9b5488f0aca_18 x = .allowed ↔ established check_c9b5488f0aca_18 x :=
  basis_iff check_c9b5488f0aca_18 x
example : tests check_c9b5488f0aca_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第二十一条（节选）　省人民政府测绘地理信息主管部门可以委托设区的市人民政府测绘地理信息主管部门负责本行政区域内测绘资质的受理、审查和发放测绘资质证书工作。
主体许可行为
-/
def check_5ca802163610_21 : Rule := ⟨.may, none, some "省人民政府测绘地理信息主管部门", "委托设区的市人民政府测绘地理信息主管部门负责本行政区域内测绘资质的受理、审查和发放测绘资质证书工作"⟩
theorem rule_5ca802163610_21 (x : Request) :
    basis check_5ca802163610_21 x = .allowed ↔ established check_5ca802163610_21 x :=
  basis_iff check_5ca802163610_21 x
example : tests check_5ca802163610_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第二十三条（节选）　搜寻救助现场出现严重危及遇险人员安全的情况时，沿海县级以上地方人民政府可以采取疏散、撤离遇险人员等措施。
条件许可行为
-/
def check_f310a655a25c_23 : Rule := ⟨.may, some "搜寻救助现场出现严重危及遇险人员安全的情况时", some "沿海县级以上地方人民政府", "采取疏散、撤离遇险人员等措施"⟩
theorem rule_f310a655a25c_23 (x : Request) :
    basis check_f310a655a25c_23 x = .allowed ↔ established check_f310a655a25c_23 x :=
  basis_iff check_f310a655a25c_23 x
example : tests check_f310a655a25c_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第二十五条（节选）　海洋环境污染已经得到控制的，可以终止环境救助。
条件许可行为
-/
def check_f310a655a25c_25 : Rule := ⟨.may, some "海洋环境污染已经得到控制的", none, "终止环境救助"⟩
theorem rule_f310a655a25c_25 (x : Request) :
    basis check_f310a655a25c_25 x = .allowed ↔ established check_f310a655a25c_25 x :=
  basis_iff check_f310a655a25c_25 x
example : tests check_f310a655a25c_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第四十五条（节选）　国家综合性消防救援队的消防员经执法资格考试合格后，可以从事消防执法活动。
条件许可行为
-/
def check_ef8e53219b83_45 : Rule := ⟨.may, some "国家综合性消防救援队的消防员经执法资格考试合格后", none, "从事消防执法活动"⟩
theorem rule_ef8e53219b83_45 (x : Request) :
    basis check_ef8e53219b83_45 x = .allowed ↔ established check_ef8e53219b83_45 x :=
  basis_iff check_ef8e53219b83_45 x
example : tests check_ef8e53219b83_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第十一条（节选）　投资渔港建设的，可以成立渔港建设经济组织。
条件许可行为
-/
def check_e15f6fdb746a_11 : Rule := ⟨.may, some "投资渔港建设的", none, "成立渔港建设经济组织"⟩
theorem rule_e15f6fdb746a_11 (x : Request) :
    basis check_e15f6fdb746a_11 x = .allowed ↔ established check_e15f6fdb746a_11 x :=
  basis_iff check_e15f6fdb746a_11 x
example : tests check_e15f6fdb746a_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
