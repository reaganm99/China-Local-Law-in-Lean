import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第十条（节选）　自治州人民代表大会及其常务委员会可以就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_5618bb46c001_10 : Rule := ⟨.may, none, some "自治州人民代表大会及其常务委员会", "就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_5618bb46c001_10 (x : Request) :
    basis check_5618bb46c001_10 x = .allowed ↔ established check_5618bb46c001_10 x :=
  basis_iff check_5618bb46c001_10 x
example : tests check_5618bb46c001_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第五十四条（节选）　国家机关、企业事业单位、社会组织和公民可以向自治州人民代表大会常务委员会提出立法建议。
主体许可行为
-/
def check_5618bb46c001_54 : Rule := ⟨.may, none, some "国家机关、企业事业单位、社会组织和公民", "向自治州人民代表大会常务委员会提出立法建议"⟩
theorem rule_5618bb46c001_54 (x : Request) :
    basis check_5618bb46c001_54 x = .allowed ↔ established check_5618bb46c001_54 x :=
  basis_iff check_5618bb46c001_54 x
example : tests check_5618bb46c001_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第六十二条（节选）　自治州制定或者修改的地方性法规、自治条例和单行条例实施满两年的，有关的专门委员会、常务委员会有关工作机构可以自行或者委托第三方进行立法后评估。
条件许可行为
-/
def check_5618bb46c001_62 : Rule := ⟨.may, some "自治州制定或者修改的地方性法规、自治条例和单行条例实施满两年的", some "有关的专门委员会、常务委员会有关工作机构", "自行或者委托第三方进行立法后评估"⟩
theorem rule_5618bb46c001_62 (x : Request) :
    basis check_5618bb46c001_62 x = .allowed ↔ established check_5618bb46c001_62 x :=
  basis_iff check_5618bb46c001_62 x
example : tests check_5618bb46c001_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第三十七条（节选）　自治州人民代表大会可以对涉及区域性重大民生实事项目实施人大代表票决制。
主体许可行为
-/
def check_6c7a4130b23d_37 : Rule := ⟨.may, none, some "自治州人民代表大会", "对涉及区域性重大民生实事项目实施人大代表票决制"⟩
theorem rule_6c7a4130b23d_37 (x : Request) :
    basis check_6c7a4130b23d_37 x = .allowed ↔ established check_6c7a4130b23d_37 x :=
  basis_iff check_6c7a4130b23d_37 x
example : tests check_6c7a4130b23d_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第三十九条（节选）　代表有权向自治州人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_6c7a4130b23d_39 : Rule := ⟨.right, none, some "代表", "向自治州人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_6c7a4130b23d_39 (x : Request) :
    basis check_6c7a4130b23d_39 x = .entitled ↔ established check_6c7a4130b23d_39 x :=
  basis_iff check_6c7a4130b23d_39 x
example : tests check_6c7a4130b23d_39 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第六十八条（节选）　调查委员会可以聘请有关专业人员参加调查工作。
主体许可行为
-/
def check_6c7a4130b23d_68 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专业人员参加调查工作"⟩
theorem rule_6c7a4130b23d_68 (x : Request) :
    basis check_6c7a4130b23d_68 x = .allowed ↔ established check_6c7a4130b23d_68 x :=
  basis_iff check_6c7a4130b23d_68 x
example : tests check_6c7a4130b23d_68 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第二十条（节选）　自治州各级人民政府和有关部门可以通过购买服务、扶持设立公益组织、补贴奖励、设立公益项目等方式开展公益活动。
主体许可行为
-/
def check_503b1aa3c4d5_20 : Rule := ⟨.may, none, some "自治州各级人民政府和有关部门", "通过购买服务、扶持设立公益组织、补贴奖励、设立公益项目等方式开展公益活动"⟩
theorem rule_503b1aa3c4d5_20 (x : Request) :
    basis check_503b1aa3c4d5_20 x = .allowed ↔ established check_503b1aa3c4d5_20 x :=
  basis_iff check_503b1aa3c4d5_20 x
example : tests check_503b1aa3c4d5_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第四十一条（节选）　城乡规划主管部门可以依法委托具备相应条件的乡、镇人民政府核发乡村建设规划许可证。
主体许可行为
-/
def check_da8b8b846083_41 : Rule := ⟨.may, none, some "城乡规划主管部门", "依法委托具备相应条件的乡、镇人民政府核发乡村建设规划许可证"⟩
theorem rule_da8b8b846083_41 (x : Request) :
    basis check_da8b8b846083_41 x = .allowed ↔ established check_da8b8b846083_41 x :=
  basis_iff check_da8b8b846083_41 x
example : tests check_da8b8b846083_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第四十二条（节选）　对拟并入的乡、村中尚未落实建设用地的，可以在原撤并的乡、村内批准新建临时简易住宅或涉及结构安全的加固改造；
条件许可行为
-/
def check_da8b8b846083_42 : Rule := ⟨.may, some "对拟并入的乡、村中尚未落实建设用地的", none, "在原撤并的乡、村内批准新建临时简易住宅或涉及结构安全的加固改造"⟩
theorem rule_da8b8b846083_42 (x : Request) :
    basis check_da8b8b846083_42 x = .allowed ↔ established check_da8b8b846083_42 x :=
  basis_iff check_da8b8b846083_42 x
example : tests check_da8b8b846083_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
