import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第三条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_3ff67212623f_3 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_3ff67212623f_3 (x : Request) :
    basis check_3ff67212623f_3 x = .allowed ↔ established check_3ff67212623f_3 x :=
  basis_iff check_3ff67212623f_3 x
example : tests check_3ff67212623f_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第十四条（节选）　国家机关、社会组织、企业事业单位以及公民可以向常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_3ff67212623f_14 : Rule := ⟨.may, none, some "国家机关、社会组织、企业事业单位以及公民", "向常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_3ff67212623f_14 (x : Request) :
    basis check_3ff67212623f_14 x = .allowed ↔ established check_3ff67212623f_14 x :=
  basis_iff check_3ff67212623f_14 x
example : tests check_3ff67212623f_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第六十二条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织市人民代表大会代表、专家学者、执法部门等对地方性法规或者法规中的重要制度进行立法后评估。
主体许可行为
-/
def check_3ff67212623f_62 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织市人民代表大会代表、专家学者、执法部门等对地方性法规或者法规中的重要制度进行立法后评估"⟩
theorem rule_3ff67212623f_62 (x : Request) :
    basis check_3ff67212623f_62 x = .allowed ↔ established check_3ff67212623f_62 x :=
  basis_iff check_3ff67212623f_62 x
example : tests check_3ff67212623f_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第三十三条（节选）　传统村落的村民可以房屋、资金、劳务和农村土地（林地）经营权等入股的方式参与传统村落保护与利用。
主体许可行为
-/
def check_d2db3588535e_33 : Rule := ⟨.may, none, some "传统村落的村民", "房屋、资金、劳务和农村土地（林地）经营权等入股的方式参与传统村落保护与利用"⟩
theorem rule_d2db3588535e_33 (x : Request) :
    basis check_d2db3588535e_33 x = .allowed ↔ established check_d2db3588535e_33 x :=
  basis_iff check_d2db3588535e_33 x
example : tests check_d2db3588535e_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第三十条（节选）　乘客与运营企业对运营服务质量有争议时，可以申请市、县级道路运输管理机构或者依法成立的其他调解组织主持调解。
条件许可行为
-/
def check_a1349aab887a_30 : Rule := ⟨.may, some "乘客与运营企业对运营服务质量有争议时", none, "申请市、县级道路运输管理机构或者依法成立的其他调解组织主持调解"⟩
theorem rule_a1349aab887a_30 (x : Request) :
    basis check_a1349aab887a_30 x = .allowed ↔ established check_a1349aab887a_30 x :=
  basis_iff check_a1349aab887a_30 x
example : tests check_a1349aab887a_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第三十一条（节选）　国家机关、基层群众性自治组织、公共场所管理单位可以招募志愿者或者聘请文明引导员协助做好文明行为促进工作。
主体许可行为
-/
def check_18b744163704_31 : Rule := ⟨.may, none, some "国家机关、基层群众性自治组织、公共场所管理单位", "招募志愿者或者聘请文明引导员协助做好文明行为促进工作"⟩
theorem rule_18b744163704_31 (x : Request) :
    basis check_18b744163704_31 x = .allowed ↔ established check_18b744163704_31 x :=
  basis_iff check_18b744163704_31 x
example : tests check_18b744163704_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第三十四条（节选）　国家机关、企事业单位、社会团体、基层群众性自治组织和其他组织可以对本单位在文明行为促进工作中作出突出贡献的人员和文明行为先进人物进行表扬和奖励。
主体许可行为
-/
def check_18b744163704_34 : Rule := ⟨.may, none, some "国家机关、企事业单位、社会团体、基层群众性自治组织和其他组织", "对本单位在文明行为促进工作中作出突出贡献的人员和文明行为先进人物进行表扬和奖励"⟩
theorem rule_18b744163704_34 (x : Request) :
    basis check_18b744163704_34 x = .allowed ↔ established check_18b744163704_34 x :=
  basis_iff check_18b744163704_34 x
example : tests check_18b744163704_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第十五条（节选）　确有需要的，可以划定一定范围的建设控制地带。
条件许可行为
-/
def check_79bd50ab3973_15 : Rule := ⟨.may, some "确有需要的", none, "划定一定范围的建设控制地带"⟩
theorem rule_79bd50ab3973_15 (x : Request) :
    basis check_79bd50ab3973_15 x = .allowed ↔ established check_79bd50ab3973_15 x :=
  basis_iff check_79bd50ab3973_15 x
example : tests check_79bd50ab3973_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
