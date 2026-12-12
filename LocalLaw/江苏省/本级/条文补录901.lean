import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第三十三条（节选）　试验区内企业和金融机构可以根据国家有关规定在境外发行本外币债券。
主体许可行为
-/
def check_7fc69fc23cde_33 : Rule := ⟨.may, none, some "试验区内企业和金融机构", "根据国家有关规定在境外发行本外币债券"⟩
theorem rule_7fc69fc23cde_33 (x : Request) :
    basis check_7fc69fc23cde_33 x = .allowed ↔ established check_7fc69fc23cde_33 x :=
  basis_iff check_7fc69fc23cde_33 x
example : tests check_7fc69fc23cde_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第一百零三条（节选）　不动产登记机构可以运用互联网技术、设置自助查询终端等方式为查询人提供便利。
主体许可行为
-/
def check_4b6702646b86_103 : Rule := ⟨.may, none, some "不动产登记机构", "运用互联网技术、设置自助查询终端等方式为查询人提供便利"⟩
theorem rule_4b6702646b86_103 (x : Request) :
    basis check_4b6702646b86_103 x = .allowed ↔ established check_4b6702646b86_103 x :=
  basis_iff check_4b6702646b86_103 x
example : tests check_4b6702646b86_103 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第十条（节选）　电视、广播、网络、报刊等相关媒体及图书馆、科技馆等社会公共文化机构积极参与制作、传播继续教育内容的，政府可以给予经费补助。
条件许可行为
-/
def check_f57fb986f099_10 : Rule := ⟨.may, some "电视、广播、网络、报刊等相关媒体及图书馆、科技馆等社会公共文化机构积极参与制作、传播继续教育内容的", some "政府", "给予经费补助"⟩
theorem rule_f57fb986f099_10 (x : Request) :
    basis check_f57fb986f099_10 x = .allowed ↔ established check_f57fb986f099_10 x :=
  basis_iff check_f57fb986f099_10 x
example : tests check_f57fb986f099_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第十七条（节选）　转让专利权或者许可他人实施专利的，可以依法享受税收优惠。
条件许可行为
-/
def check_7a93a91a588b_17 : Rule := ⟨.may, some "转让专利权或者许可他人实施专利的", none, "依法享受税收优惠"⟩
theorem rule_7a93a91a588b_17 (x : Request) :
    basis check_7a93a91a588b_17 x = .allowed ↔ established check_7a93a91a588b_17 x :=
  basis_iff check_7a93a91a588b_17 x
example : tests check_7a93a91a588b_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第二十九条（节选）　专利行政管理部门受理的专利侵权纠纷涉及新产品制造方法专利的，可以在调查中要求被调查人进行现场演示或者以其他方式证明其制造方法不同于专利方法。
条件许可行为
-/
def check_7a93a91a588b_29 : Rule := ⟨.may, some "专利行政管理部门受理的专利侵权纠纷涉及新产品制造方法专利的", none, "在调查中要求被调查人进行现场演示或者以其他方式证明其制造方法不同于专利方法"⟩
theorem rule_7a93a91a588b_29 (x : Request) :
    basis check_7a93a91a588b_29 x = .allowed ↔ established check_7a93a91a588b_29 x :=
  basis_iff check_7a93a91a588b_29 x
example : tests check_7a93a91a588b_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第三十三条（节选）　不能达成协议的，专利行政管理部门可以责令侵权人销毁或者拆解侵权产品。
条件许可行为
-/
def check_7a93a91a588b_33 : Rule := ⟨.may, some "不能达成协议的", some "专利行政管理部门", "责令侵权人销毁或者拆解侵权产品"⟩
theorem rule_7a93a91a588b_33 (x : Request) :
    basis check_7a93a91a588b_33 x = .allowed ↔ established check_7a93a91a588b_33 x :=
  basis_iff check_7a93a91a588b_33 x
example : tests check_7a93a91a588b_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第六十四条（节选）　中医药主管部门可以对中医医疗服务价格的动态调整提出建议。
主体许可行为
-/
def check_ce5961234a58_64 : Rule := ⟨.may, none, some "中医药主管部门", "对中医医疗服务价格的动态调整提出建议"⟩
theorem rule_ce5961234a58_64 (x : Request) :
    basis check_ce5961234a58_64 x = .allowed ↔ established check_ce5961234a58_64 x :=
  basis_iff check_ce5961234a58_64 x
example : tests check_ce5961234a58_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第三十五条（节选）　学生对学生伤害事故负有责任的，学校可以依据学籍管理的规定给予相应的处分。
条件许可行为
-/
def check_14effadbe613_35 : Rule := ⟨.may, some "学生对学生伤害事故负有责任的", some "学校", "依据学籍管理的规定给予相应的处分"⟩
theorem rule_14effadbe613_35 (x : Request) :
    basis check_14effadbe613_35 x = .allowed ↔ established check_14effadbe613_35 x :=
  basis_iff check_14effadbe613_35 x
example : tests check_14effadbe613_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第三十五条（节选）　专门委员会举行会议时，可以根据需要邀请省人民代表大会代表、有关专家列席会议；
条件许可行为
-/
def check_e2fabd448f96_35 : Rule := ⟨.may, some "专门委员会举行会议时", none, "根据需要邀请省人民代表大会代表、有关专家列席会议"⟩
theorem rule_e2fabd448f96_35 (x : Request) :
    basis check_e2fabd448f96_35 x = .allowed ↔ established check_e2fabd448f96_35 x :=
  basis_iff check_e2fabd448f96_35 x
example : tests check_e2fabd448f96_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第十条（节选）　代表可以撤回本人提出的建议、批评和意见。
主体许可行为
-/
def check_dc69ed600c13_10 : Rule := ⟨.may, none, some "代表", "撤回本人提出的建议、批评和意见"⟩
theorem rule_dc69ed600c13_10 (x : Request) :
    basis check_dc69ed600c13_10 x = .allowed ↔ established check_dc69ed600c13_10 x :=
  basis_iff check_dc69ed600c13_10 x
example : tests check_dc69ed600c13_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第二十三条（节选）　省人民代表大会常务委员会可以组织对承办单位办理代表建议、批评和意见情况进行视察。
主体许可行为
-/
def check_dc69ed600c13_23 : Rule := ⟨.may, none, some "省人民代表大会常务委员会", "组织对承办单位办理代表建议、批评和意见情况进行视察"⟩
theorem rule_dc69ed600c13_23 (x : Request) :
    basis check_dc69ed600c13_23 x = .allowed ↔ established check_dc69ed600c13_23 x :=
  basis_iff check_dc69ed600c13_23 x
example : tests check_dc69ed600c13_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第九条（节选）　对不符合第二条、第三条、第四条、第五条规定的议案基本要求的，可以建议代表修改完善后重新提出或者改作建议、批评和意见提出。
条件许可行为
-/
def check_c1245f747905_9 : Rule := ⟨.may, some "对不符合第二条、第三条、第四条、第五条规定的议案基本要求的", none, "建议代表修改完善后重新提出或者改作建议、批评和意见提出"⟩
theorem rule_c1245f747905_9 (x : Request) :
    basis check_c1245f747905_9 x = .allowed ↔ established check_c1245f747905_9 x :=
  basis_iff check_c1245f747905_9 x
example : tests check_c1245f747905_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第十条（节选）　对不符合议案基本要求的，可以建议代表修改完善后重新提出或者改作建议、批评和意见提出。
条件许可行为
-/
def check_c1245f747905_10 : Rule := ⟨.may, some "对不符合议案基本要求的", none, "建议代表修改完善后重新提出或者改作建议、批评和意见提出"⟩
theorem rule_c1245f747905_10 (x : Request) :
    basis check_c1245f747905_10 x = .allowed ↔ established check_c1245f747905_10 x :=
  basis_iff check_c1245f747905_10 x
example : tests check_c1245f747905_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第七条（节选）　省人民代表大会举行前，省人大常委会可以召开情况通报会。
条件许可行为
-/
def check_9923312a773f_7 : Rule := ⟨.may, some "省人民代表大会举行前", some "省人大常委会", "召开情况通报会"⟩
theorem rule_9923312a773f_7 (x : Request) :
    basis check_9923312a773f_7 x = .allowed ↔ established check_9923312a773f_7 x :=
  basis_iff check_9923312a773f_7 x
example : tests check_9923312a773f_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第十八条（节选）　设区的市召开常委会会议时，可以邀请当地省人大代表列席。
条件许可行为
-/
def check_9923312a773f_18 : Rule := ⟨.may, some "设区的市召开常委会会议时", none, "邀请当地省人大代表列席"⟩
theorem rule_9923312a773f_18 (x : Request) :
    basis check_9923312a773f_18 x = .allowed ↔ established check_9923312a773f_18 x :=
  basis_iff check_9923312a773f_18 x
example : tests check_9923312a773f_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第六条（节选）　有特殊需要时，可以临时召集会议。
条件许可行为
-/
def check_4ed353778875_6 : Rule := ⟨.may, some "有特殊需要时", none, "临时召集会议"⟩
theorem rule_4ed353778875_6 (x : Request) :
    basis check_4ed353778875_6 x = .allowed ↔ established check_4ed353778875_6 x :=
  basis_iff check_4ed353778875_6 x
example : tests check_4ed353778875_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第二十九条（节选）　分组会议时，有关专门委员会和工作委员会可以汇报对议案的审议、审查意见。
条件许可行为
-/
def check_4ed353778875_29 : Rule := ⟨.may, some "分组会议时", some "有关专门委员会和工作委员会", "汇报对议案的审议、审查意见"⟩
theorem rule_4ed353778875_29 (x : Request) :
    basis check_4ed353778875_29 x = .allowed ↔ established check_4ed353778875_29 x :=
  basis_iff check_4ed353778875_29 x
example : tests check_4ed353778875_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第三十八条（节选）　分组审议时，有关专门委员会或者常务委员会工作机构可以简要介绍会前调研、检查情况或者汇报审议、审查意见。
条件许可行为
-/
def check_4ed353778875_38 : Rule := ⟨.may, some "分组审议时", some "有关专门委员会或者常务委员会工作机构", "简要介绍会前调研、检查情况或者汇报审议、审查意见"⟩
theorem rule_4ed353778875_38 (x : Request) :
    basis check_4ed353778875_38 x = .allowed ↔ established check_4ed353778875_38 x :=
  basis_iff check_4ed353778875_38 x
example : tests check_4ed353778875_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第五十三条（节选）　省人民代表大会闭会期间，省人民代表大会常务委员会可以决定个别副省长的任免。
条件许可行为
-/
def check_294b2a91c307_53 : Rule := ⟨.may, some "省人民代表大会闭会期间", some "省人民代表大会常务委员会", "决定个别副省长的任免"⟩
theorem rule_294b2a91c307_53 (x : Request) :
    basis check_294b2a91c307_53 x = .allowed ↔ established check_294b2a91c307_53 x :=
  basis_iff check_294b2a91c307_53 x
example : tests check_294b2a91c307_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第五十八条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_294b2a91c307_58 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_294b2a91c307_58 (x : Request) :
    basis check_294b2a91c307_58 x = .allowed ↔ established check_294b2a91c307_58 x :=
  basis_iff check_294b2a91c307_58 x
example : tests check_294b2a91c307_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第二十九条（节选）　地方各级人民政府对获得省部级以上技术进步相关荣誉的企业可以给予一定奖励。
主体许可行为
-/
def check_7dea78ae7455_29 : Rule := ⟨.may, none, some "地方各级人民政府对获得省部级以上技术进步相关荣誉的企业", "给予一定奖励"⟩
theorem rule_7dea78ae7455_29 (x : Request) :
    basis check_7dea78ae7455_29 x = .allowed ↔ established check_7dea78ae7455_29 x :=
  basis_iff check_7dea78ae7455_29 x
example : tests check_7dea78ae7455_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第四十六条（节选）　依照法定程序报经同意后，可以对经评估的低风险工程建设项目不进行施工图设计文件审查。
条件许可行为
-/
def check_db1269d466ad_46 : Rule := ⟨.may, some "依照法定程序报经同意后", none, "对经评估的低风险工程建设项目不进行施工图设计文件审查"⟩
theorem rule_db1269d466ad_46 (x : Request) :
    basis check_db1269d466ad_46 x = .allowed ↔ established check_db1269d466ad_46 x :=
  basis_iff check_db1269d466ad_46 x
example : tests check_db1269d466ad_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第六十二条（节选）　对市场主体违法行为情节轻微的，可以依法从轻、减轻行政处罚；
条件许可行为
-/
def check_db1269d466ad_62 : Rule := ⟨.may, some "对市场主体违法行为情节轻微的", none, "依法从轻、减轻行政处罚"⟩
theorem rule_db1269d466ad_62 (x : Request) :
    basis check_db1269d466ad_62 x = .allowed ↔ established check_db1269d466ad_62 x :=
  basis_iff check_db1269d466ad_62 x
example : tests check_db1269d466ad_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第十一条（节选）　外商投资企业可以依法自行制定或者与其他企业联合制定企业标准。
主体许可行为
-/
def check_1c670f310d5c_11 : Rule := ⟨.may, none, some "外商投资企业", "依法自行制定或者与其他企业联合制定企业标准"⟩
theorem rule_1c670f310d5c_11 (x : Request) :
    basis check_1c670f310d5c_11 x = .allowed ↔ established check_1c670f310d5c_11 x :=
  basis_iff check_1c670f310d5c_11 x
example : tests check_1c670f310d5c_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第三十三条（节选）　外国投资者、外商投资企业符合条件的，可以享受法律和税收协定规定的税收优惠。
条件许可行为
-/
def check_1c670f310d5c_33 : Rule := ⟨.may, some "外国投资者、外商投资企业符合条件的", none, "享受法律和税收协定规定的税收优惠"⟩
theorem rule_1c670f310d5c_33 (x : Request) :
    basis check_1c670f310d5c_33 x = .allowed ↔ established check_1c670f310d5c_33 x :=
  basis_iff check_1c670f310d5c_33 x
example : tests check_1c670f310d5c_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第十四条（节选）　将科技成果转让、许可或者作价投资的，可以自主决定是否进行资产评估。
条件许可行为
-/
def check_dffa907e08c8_14 : Rule := ⟨.may, some "将科技成果转让、许可或者作价投资的", none, "自主决定是否进行资产评估"⟩
theorem rule_dffa907e08c8_14 (x : Request) :
    basis check_dffa907e08c8_14 x = .allowed ↔ established check_dffa907e08c8_14 x :=
  basis_iff check_dffa907e08c8_14 x
example : tests check_dffa907e08c8_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第十九条（节选）　华侨投资者办理金融、教育、医疗、交通、电信、社会保险、财产登记、工商登记、住宿登记、机动车驾驶证申领等事务需要提供身份证明的，可以凭本人的护照证明其身份。
条件许可行为
-/
def check_1787c6279cac_19 : Rule := ⟨.may, some "华侨投资者办理金融、教育、医疗、交通、电信、社会保险、财产登记、工商登记、住宿登记、机动车驾驶证申领等事务需要提供身份证明的", none, "凭本人的护照证明其身份"⟩
theorem rule_1787c6279cac_19 (x : Request) :
    basis check_1787c6279cac_19 x = .allowed ↔ established check_1787c6279cac_19 x :=
  basis_iff check_1787c6279cac_19 x
example : tests check_1787c6279cac_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第二十二条（节选）　已经取得境外有效机动车驾驶证的，可以按照规定申请相应准驾车型的机动车驾驶证。
条件许可行为
-/
def check_1787c6279cac_22 : Rule := ⟨.may, some "已经取得境外有效机动车驾驶证的", none, "按照规定申请相应准驾车型的机动车驾驶证"⟩
theorem rule_1787c6279cac_22 (x : Request) :
    basis check_1787c6279cac_22 x = .allowed ↔ established check_1787c6279cac_22 x :=
  basis_iff check_1787c6279cac_22 x
example : tests check_1787c6279cac_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第十六条（节选）　台湾同胞投资企业可以依法申请认定高新技术企业。
主体许可行为
-/
def check_0ceedc21338d_16 : Rule := ⟨.may, none, some "台湾同胞投资企业", "依法申请认定高新技术企业"⟩
theorem rule_0ceedc21338d_16 (x : Request) :
    basis check_0ceedc21338d_16 x = .allowed ↔ established check_0ceedc21338d_16 x :=
  basis_iff check_0ceedc21338d_16 x
example : tests check_0ceedc21338d_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第十六条（节选）　香港特别行政区、澳门特别行政区演出经纪机构可以在本省设立分支机构。
主体许可行为
-/
def check_9387840c209b_16 : Rule := ⟨.may, none, some "香港特别行政区、澳门特别行政区演出经纪机构", "在本省设立分支机构"⟩
theorem rule_9387840c209b_16 (x : Request) :
    basis check_9387840c209b_16 x = .allowed ↔ established check_9387840c209b_16 x :=
  basis_iff check_9387840c209b_16 x
example : tests check_9387840c209b_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第十七条（节选）　香港特别行政区、澳门特别行政区会展企业可以在本省设立分支机构。
主体许可行为
-/
def check_9387840c209b_17 : Rule := ⟨.may, none, some "香港特别行政区、澳门特别行政区会展企业", "在本省设立分支机构"⟩
theorem rule_9387840c209b_17 (x : Request) :
    basis check_9387840c209b_17 x = .allowed ↔ established check_9387840c209b_17 x :=
  basis_iff check_9387840c209b_17 x
example : tests check_9387840c209b_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第三十八条（节选）　港澳投资企业可以依法申报认定高新技术企业等。
主体许可行为
-/
def check_9387840c209b_38 : Rule := ⟨.may, none, some "港澳投资企业", "依法申报认定高新技术企业等"⟩
theorem rule_9387840c209b_38 (x : Request) :
    basis check_9387840c209b_38 x = .allowed ↔ established check_9387840c209b_38 x :=
  basis_iff check_9387840c209b_38 x
example : tests check_9387840c209b_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第四十三条（节选）　已取得香港特别行政区、澳门特别行政区有效机动车驾驶证的，可以按照相关规定申请相应准驾车型的机动车驾驶证。
条件许可行为
-/
def check_9387840c209b_43 : Rule := ⟨.may, some "已取得香港特别行政区、澳门特别行政区有效机动车驾驶证的", none, "按照相关规定申请相应准驾车型的机动车驾驶证"⟩
theorem rule_9387840c209b_43 (x : Request) :
    basis check_9387840c209b_43 x = .allowed ↔ established check_9387840c209b_43 x :=
  basis_iff check_9387840c209b_43 x
example : tests check_9387840c209b_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第四十八条（节选）　省、设区的市和港澳投资集中的县（市、区）的港澳投资企业可以依法成立商会、协会。
主体许可行为
-/
def check_9387840c209b_48 : Rule := ⟨.may, none, some "省、设区的市和港澳投资集中的县（市、区）的港澳投资企业", "依法成立商会、协会"⟩
theorem rule_9387840c209b_48 (x : Request) :
    basis check_9387840c209b_48 x = .allowed ↔ established check_9387840c209b_48 x :=
  basis_iff check_9387840c209b_48 x
example : tests check_9387840c209b_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第四十九条（节选）　港澳投资者和港澳投资企业、个体工商户认为行政机关及其工作人员的行政行为侵犯其合法权益的，可以按照国家和本省规定的投诉工作机制申请协调解决。
条件许可行为
-/
def check_9387840c209b_49 : Rule := ⟨.may, some "港澳投资者和港澳投资企业、个体工商户认为行政机关及其工作人员的行政行为侵犯其合法权益的", none, "按照国家和本省规定的投诉工作机制申请协调解决"⟩
theorem rule_9387840c209b_49 (x : Request) :
    basis check_9387840c209b_49 x = .allowed ↔ established check_9387840c209b_49 x :=
  basis_iff check_9387840c209b_49 x
example : tests check_9387840c209b_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第二十条（节选）　政府设立的公共图书馆制定年度采购计划时，可以征求社会公众和相关行业组织对文献信息采购类别、数量等方面的意见。
条件许可行为
-/
def check_4e288de2f90d_20 : Rule := ⟨.may, some "政府设立的公共图书馆制定年度采购计划时", none, "征求社会公众和相关行业组织对文献信息采购类别、数量等方面的意见"⟩
theorem rule_4e288de2f90d_20 (x : Request) :
    basis check_4e288de2f90d_20 x = .allowed ↔ established check_4e288de2f90d_20 x :=
  basis_iff check_4e288de2f90d_20 x
example : tests check_4e288de2f90d_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第三十二条（节选）　公证协会可以根据需要设立公证质量专业评定委员会。
主体许可行为
-/
def check_0b7b3c3720a4_32 : Rule := ⟨.may, none, some "公证协会", "根据需要设立公证质量专业评定委员会"⟩
theorem rule_0b7b3c3720a4_32 (x : Request) :
    basis check_0b7b3c3720a4_32 x = .allowed ↔ established check_0b7b3c3720a4_32 x :=
  basis_iff check_0b7b3c3720a4_32 x
example : tests check_0b7b3c3720a4_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第七十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_e1ae4f51926f_74 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_e1ae4f51926f_74 (x : Request) :
    basis check_e1ae4f51926f_74 x = .allowed ↔ established check_e1ae4f51926f_74 x :=
  basis_iff check_e1ae4f51926f_74 x
example : tests check_e1ae4f51926f_74 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第五十二条（节选）　有条件的医疗卫生机构可以举办养老机构。
主体许可行为
-/
def check_56e31841522b_52 : Rule := ⟨.may, none, some "有条件的医疗卫生机构", "举办养老机构"⟩
theorem rule_56e31841522b_52 (x : Request) :
    basis check_56e31841522b_52 x = .allowed ↔ established check_56e31841522b_52 x :=
  basis_iff check_56e31841522b_52 x
example : tests check_56e31841522b_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_65d92ce3a959_36 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_65d92ce3a959_36 (x : Request) :
    basis check_65d92ce3a959_36 x = .allowed ↔ established check_65d92ce3a959_36 x :=
  basis_iff check_65d92ce3a959_36 x
example : tests check_65d92ce3a959_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第三十七条（节选）　当事人对处理决定不服的，可以向人民法院提起诉讼。
条件许可行为
-/
def check_65d92ce3a959_37 : Rule := ⟨.may, some "当事人对处理决定不服的", none, "向人民法院提起诉讼"⟩
theorem rule_65d92ce3a959_37 (x : Request) :
    basis check_65d92ce3a959_37 x = .allowed ↔ established check_65d92ce3a959_37 x :=
  basis_iff check_65d92ce3a959_37 x
example : tests check_65d92ce3a959_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第五十六条（节选）　任何单位和个人有权对农产品质量安全违法行为进行检举控告、投诉举报。
主体权利行使
-/
def check_712c51b3bf79_56 : Rule := ⟨.right, none, some "任何单位和个人", "对农产品质量安全违法行为进行检举控告、投诉举报"⟩
theorem rule_712c51b3bf79_56 (x : Request) :
    basis check_712c51b3bf79_56 x = .entitled ↔ established check_712c51b3bf79_56 x :=
  basis_iff check_712c51b3bf79_56 x
example : tests check_712c51b3bf79_56 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第十七条（节选）　土地承包经营权互换、转让的，当事人可以向登记机构申请登记；
条件许可行为
-/
def check_39d80c234802_17 : Rule := ⟨.may, some "土地承包经营权互换、转让的", some "当事人", "向登记机构申请登记"⟩
theorem rule_39d80c234802_17 (x : Request) :
    basis check_39d80c234802_17 x = .allowed ↔ established check_39d80c234802_17 x :=
  basis_iff check_39d80c234802_17 x
example : tests check_39d80c234802_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第六条（节选）　任何单位和个人有权对侵占、损毁农村水利工程设施的行为进行制止和举报。
主体权利行使
-/
def check_f9e081984c0b_6 : Rule := ⟨.right, none, some "任何单位和个人", "对侵占、损毁农村水利工程设施的行为进行制止和举报"⟩
theorem rule_f9e081984c0b_6 (x : Request) :
    basis check_f9e081984c0b_6 x = .entitled ↔ established check_f9e081984c0b_6 x :=
  basis_iff check_f9e081984c0b_6 x
example : tests check_f9e081984c0b_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第八条（节选）　省人民政府标准化行政主管部门、水行政主管部门可以依照法定程序和权限组织制定农村水利设计标准、建设标准、运行维护与管理技术规范等地方标准。
主体许可行为
-/
def check_f9e081984c0b_8 : Rule := ⟨.may, none, some "省人民政府标准化行政主管部门、水行政主管部门", "依照法定程序和权限组织制定农村水利设计标准、建设标准、运行维护与管理技术规范等地方标准"⟩
theorem rule_f9e081984c0b_8 (x : Request) :
    basis check_f9e081984c0b_8 x = .allowed ↔ established check_f9e081984c0b_8 x :=
  basis_iff check_f9e081984c0b_8 x
example : tests check_f9e081984c0b_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第二十四条（节选）　村民委员会可以依法通过筹资筹劳等方式组织开展村庄河塘清淤。
主体许可行为
-/
def check_f9e081984c0b_24 : Rule := ⟨.may, none, some "村民委员会", "依法通过筹资筹劳等方式组织开展村庄河塘清淤"⟩
theorem rule_f9e081984c0b_24 (x : Request) :
    basis check_f9e081984c0b_24 x = .allowed ↔ established check_f9e081984c0b_24 x :=
  basis_iff check_f9e081984c0b_24 x
example : tests check_f9e081984c0b_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第二十四条（节选）　协商不成的，可以向乡镇人民政府或者县级农村集体资产主管部门申请调解。
条件许可行为
-/
def check_59d375b99fa9_24 : Rule := ⟨.may, some "协商不成的", none, "向乡镇人民政府或者县级农村集体资产主管部门申请调解"⟩
theorem rule_59d375b99fa9_24 (x : Request) :
    basis check_59d375b99fa9_24 x = .allowed ↔ established check_59d375b99fa9_24 x :=
  basis_iff check_59d375b99fa9_24 x
example : tests check_59d375b99fa9_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第五十八条（节选）　农村集体经济组织成员认为农村集体经济组织作出的决定侵害其合法权益的，可以依法向人民法院起诉。
条件许可行为
-/
def check_59d375b99fa9_58 : Rule := ⟨.may, some "农村集体经济组织成员认为农村集体经济组织作出的决定侵害其合法权益的", none, "依法向人民法院起诉"⟩
theorem rule_59d375b99fa9_58 (x : Request) :
    basis check_59d375b99fa9_58 x = .allowed ↔ established check_59d375b99fa9_58 x :=
  basis_iff check_59d375b99fa9_58 x
example : tests check_59d375b99fa9_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第十五条（节选）　不具备配备会计人员条件的，可以委托有关机构代理财务管理、会计核算或者聘任兼职会计人员。
条件许可行为
-/
def check_fdf7ffda665f_15 : Rule := ⟨.may, some "不具备配备会计人员条件的", none, "委托有关机构代理财务管理、会计核算或者聘任兼职会计人员"⟩
theorem rule_fdf7ffda665f_15 (x : Request) :
    basis check_fdf7ffda665f_15 x = .allowed ↔ established check_fdf7ffda665f_15 x :=
  basis_iff check_fdf7ffda665f_15 x
example : tests check_fdf7ffda665f_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第四十六条（节选）　拒不改正的，可以视其情节追缴部分或者全部财政补助资金。
条件许可行为
-/
def check_fdf7ffda665f_46 : Rule := ⟨.may, some "拒不改正的", none, "视其情节追缴部分或者全部财政补助资金"⟩
theorem rule_fdf7ffda665f_46 (x : Request) :
    basis check_fdf7ffda665f_46 x = .allowed ↔ established check_fdf7ffda665f_46 x :=
  basis_iff check_fdf7ffda665f_46 x
example : tests check_fdf7ffda665f_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第三十八条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_b6c8d2f959a6_38 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_b6c8d2f959a6_38 (x : Request) :
    basis check_b6c8d2f959a6_38 x = .allowed ↔ established check_b6c8d2f959a6_38 x :=
  basis_iff check_b6c8d2f959a6_38 x
example : tests check_b6c8d2f959a6_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第九十条（节选）　专门委员会、常务委员会工作机构可以组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_b6c8d2f959a6_90 : Rule := ⟨.may, none, some "专门委员会、常务委员会工作机构", "组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_b6c8d2f959a6_90 (x : Request) :
    basis check_b6c8d2f959a6_90 x = .allowed ↔ established check_b6c8d2f959a6_90 x :=
  basis_iff check_b6c8d2f959a6_90 x
example : tests check_b6c8d2f959a6_90 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第三十八条（节选）　基本医疗保险基金先行支付后，有权向第三人追偿。
条件权利行使
-/
def check_270edf5e71bd_38 : Rule := ⟨.right, some "基本医疗保险基金先行支付后", none, "向第三人追偿"⟩
theorem rule_270edf5e71bd_38 (x : Request) :
    basis check_270edf5e71bd_38 x = .entitled ↔ established check_270edf5e71bd_38 x :=
  basis_iff check_270edf5e71bd_38 x
example : tests check_270edf5e71bd_38 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第五十六条（节选）　有其他特殊情况的，参保人员可以向医疗保障经办机构申请手工、零星报销。
条件许可行为
-/
def check_270edf5e71bd_56 : Rule := ⟨.may, some "有其他特殊情况的", some "参保人员", "向医疗保障经办机构申请手工、零星报销"⟩
theorem rule_270edf5e71bd_56 (x : Request) :
    basis check_270edf5e71bd_56 x = .allowed ↔ established check_270edf5e71bd_56 x :=
  basis_iff check_270edf5e71bd_56 x
example : tests check_270edf5e71bd_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第六十四条（节选）　任何组织和个人有权对侵害医疗保障基金的违法违规行为进行举报、投诉。
主体权利行使
-/
def check_270edf5e71bd_64 : Rule := ⟨.right, none, some "任何组织和个人", "对侵害医疗保障基金的违法违规行为进行举报、投诉"⟩
theorem rule_270edf5e71bd_64 (x : Request) :
    basis check_270edf5e71bd_64 x = .entitled ↔ established check_270edf5e71bd_64 x :=
  basis_iff check_270edf5e71bd_64 x
example : tests check_270edf5e71bd_64 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第六十五条（节选）　参保人员涉嫌骗取医疗保障基金支出且拒不配合调查的，医疗保障行政部门可以要求医疗保障经办机构暂停其医疗费用联网结算。
条件许可行为
-/
def check_270edf5e71bd_65 : Rule := ⟨.may, some "参保人员涉嫌骗取医疗保障基金支出且拒不配合调查的", some "医疗保障行政部门", "要求医疗保障经办机构暂停其医疗费用联网结算"⟩
theorem rule_270edf5e71bd_65 (x : Request) :
    basis check_270edf5e71bd_65 x = .allowed ↔ established check_270edf5e71bd_65 x :=
  basis_iff check_270edf5e71bd_65 x
example : tests check_270edf5e71bd_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第四十条（节选）　在医疗纠纷诉讼过程中，人民法院可以根据当事人的申请或者依职权委托医疗损害鉴定。
条件许可行为
-/
def check_140d761491b5_40 : Rule := ⟨.may, some "在医疗纠纷诉讼过程中", some "人民法院", "根据当事人的申请或者依职权委托医疗损害鉴定"⟩
theorem rule_140d761491b5_40 (x : Request) :
    basis check_140d761491b5_40 x = .allowed ↔ established check_140d761491b5_40 x :=
  basis_iff check_140d761491b5_40 x
example : tests check_140d761491b5_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第四十三条（节选）　当事人对医学会出具的医疗损害鉴定意见有异议的，可以在诉讼过程中向人民法院申请重新鉴定。
条件许可行为
-/
def check_140d761491b5_43 : Rule := ⟨.may, some "当事人对医学会出具的医疗损害鉴定意见有异议的", none, "在诉讼过程中向人民法院申请重新鉴定"⟩
theorem rule_140d761491b5_43 (x : Request) :
    basis check_140d761491b5_43 x = .allowed ↔ established check_140d761491b5_43 x :=
  basis_iff check_140d761491b5_43 x
example : tests check_140d761491b5_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第四十五条（节选）　专家库中的专家不能满足需要的，可以邀请其他符合条件的专家参与鉴定。
条件许可行为
-/
def check_140d761491b5_45 : Rule := ⟨.may, some "专家库中的专家不能满足需要的", none, "邀请其他符合条件的专家参与鉴定"⟩
theorem rule_140d761491b5_45 (x : Request) :
    basis check_140d761491b5_45 x = .allowed ↔ established check_140d761491b5_45 x :=
  basis_iff check_140d761491b5_45 x
example : tests check_140d761491b5_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第四十七条（节选）　人民法院可以对出庭作证的专家采取不暴露外貌、真实声音等保护性措施。
主体许可行为
-/
def check_140d761491b5_47 : Rule := ⟨.may, none, some "人民法院", "对出庭作证的专家采取不暴露外貌、真实声音等保护性措施"⟩
theorem rule_140d761491b5_47 (x : Request) :
    basis check_140d761491b5_47 x = .allowed ↔ established check_140d761491b5_47 x :=
  basis_iff check_140d761491b5_47 x
example : tests check_140d761491b5_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第三十九条（节选）　人民检察院可以依法支持有关个人或者组织起诉撤销监护人资格。
主体许可行为
-/
def check_dd8c7fba045f_39 : Rule := ⟨.may, none, some "人民检察院", "依法支持有关个人或者组织起诉撤销监护人资格"⟩
theorem rule_dd8c7fba045f_39 (x : Request) :
    basis check_dd8c7fba045f_39 x = .allowed ↔ established check_dd8c7fba045f_39 x :=
  basis_iff check_dd8c7fba045f_39 x
example : tests check_dd8c7fba045f_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第四十八条（节选）　被申请人违反人身安全保护令的，申请人可以向人民法院报告或者向公安机关报案。
条件许可行为
-/
def check_dd8c7fba045f_48 : Rule := ⟨.may, some "被申请人违反人身安全保护令的", some "申请人", "向人民法院报告或者向公安机关报案"⟩
theorem rule_dd8c7fba045f_48 (x : Request) :
    basis check_dd8c7fba045f_48 x = .allowed ↔ established check_dd8c7fba045f_48 x :=
  basis_iff check_dd8c7fba045f_48 x
example : tests check_dd8c7fba045f_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第四十七条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_84326c0042c0_47 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_84326c0042c0_47 (x : Request) :
    basis check_84326c0042c0_47 x = .allowed ↔ established check_84326c0042c0_47 x :=
  basis_iff check_84326c0042c0_47 x
example : tests check_84326c0042c0_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第八条（节选）　鉴定人和鉴定机构可以依法组建或者参加司法鉴定行业协会。
主体许可行为
-/
def check_8fa0cd95c18d_8 : Rule := ⟨.may, none, some "鉴定人和鉴定机构", "依法组建或者参加司法鉴定行业协会"⟩
theorem rule_8fa0cd95c18d_8 (x : Request) :
    basis check_8fa0cd95c18d_8 x = .allowed ↔ established check_8fa0cd95c18d_8 x :=
  basis_iff check_8fa0cd95c18d_8 x
example : tests check_8fa0cd95c18d_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第四十九条（节选）　其所在的鉴定机构承担赔偿责任后，可以向有过错的鉴定人追偿。
条件许可行为
-/
def check_8fa0cd95c18d_49 : Rule := ⟨.may, some "其所在的鉴定机构承担赔偿责任后", none, "向有过错的鉴定人追偿"⟩
theorem rule_8fa0cd95c18d_49 (x : Request) :
    basis check_8fa0cd95c18d_49 x = .allowed ↔ established check_8fa0cd95c18d_49 x :=
  basis_iff check_8fa0cd95c18d_49 x
example : tests check_8fa0cd95c18d_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第二十条（节选）　正职领导人因特殊情况不能到会说明时，可以委托一位副职领导人到会代为说明。
条件许可行为
-/
def check_b945cfbd49e3_20 : Rule := ⟨.may, some "正职领导人因特殊情况不能到会说明时", none, "委托一位副职领导人到会代为说明"⟩
theorem rule_b945cfbd49e3_20 (x : Request) :
    basis check_b945cfbd49e3_20 x = .allowed ↔ established check_b945cfbd49e3_20 x :=
  basis_iff check_b945cfbd49e3_20 x
example : tests check_b945cfbd49e3_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第二十四条（节选）　备案审查工作机构在移送审查建议时，可以提出研究处理的意见和建议。
条件许可行为
-/
def check_9e5d8d8cfb92_24 : Rule := ⟨.may, some "备案审查工作机构在移送审查建议时", none, "提出研究处理的意见和建议"⟩
theorem rule_9e5d8d8cfb92_24 (x : Request) :
    basis check_9e5d8d8cfb92_24 x = .allowed ↔ established check_9e5d8d8cfb92_24 x :=
  basis_iff check_9e5d8d8cfb92_24 x
example : tests check_9e5d8d8cfb92_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第二十三条（节选）　人口少的，可以和邻近单位划为一个选区。
条件许可行为
-/
def check_85a0262c198f_23 : Rule := ⟨.may, some "人口少的", none, "和邻近单位划为一个选区"⟩
theorem rule_85a0262c198f_23 (x : Request) :
    basis check_85a0262c198f_23 x = .allowed ↔ established check_85a0262c198f_23 x :=
  basis_iff check_85a0262c198f_23 x
example : tests check_85a0262c198f_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第二十四条（节选）　人口少的，可以和邻近的单位划为一个选区。
条件许可行为
-/
def check_85a0262c198f_24 : Rule := ⟨.may, some "人口少的", none, "和邻近的单位划为一个选区"⟩
theorem rule_85a0262c198f_24 (x : Request) :
    basis check_85a0262c198f_24 x = .allowed ↔ established check_85a0262c198f_24 x :=
  basis_iff check_85a0262c198f_24 x
example : tests check_85a0262c198f_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第五十九条（节选）　选民或者选举单位有权罢免自己选出的代表。
主体权利行使
-/
def check_85a0262c198f_59 : Rule := ⟨.right, none, some "选民或者选举单位", "罢免自己选出的代表"⟩
theorem rule_85a0262c198f_59 (x : Request) :
    basis check_85a0262c198f_59 x = .entitled ↔ established check_85a0262c198f_59 x :=
  basis_iff check_85a0262c198f_59 x
example : tests check_85a0262c198f_59 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第六十三条（节选）　在县级以上的地方各级人民代表大会常务委员会会议上补选上一级人民代表大会代表时，各政党、各人民团体可以联合或者单独向本级人民代表大会常务委员会推荐代表候选人；
条件许可行为
-/
def check_85a0262c198f_63 : Rule := ⟨.may, some "在县级以上的地方各级人民代表大会常务委员会会议上补选上一级人民代表大会代表时", some "各政党、各人民团体", "联合或者单独向本级人民代表大会常务委员会推荐代表候选人"⟩
theorem rule_85a0262c198f_63 (x : Request) :
    basis check_85a0262c198f_63 x = .allowed ↔ established check_85a0262c198f_63 x :=
  basis_iff check_85a0262c198f_63 x
example : tests check_85a0262c198f_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第六十七条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_85a0262c198f_67 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_85a0262c198f_67 (x : Request) :
    basis check_85a0262c198f_67 x = .allowed ↔ established check_85a0262c198f_67 x :=
  basis_iff check_85a0262c198f_67 x
example : tests check_85a0262c198f_67 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第四十五条（节选）　对拒不处理、逾期不处理或者处理不符合有关规定的，省有关部门和单位可以约谈所在单位主要负责人。
条件许可行为
-/
def check_2d0a2d9c3018_45 : Rule := ⟨.may, some "对拒不处理、逾期不处理或者处理不符合有关规定的", some "省有关部门和单位", "约谈所在单位主要负责人"⟩
theorem rule_2d0a2d9c3018_45 (x : Request) :
    basis check_2d0a2d9c3018_45 x = .allowed ↔ established check_2d0a2d9c3018_45 x :=
  basis_iff check_2d0a2d9c3018_45 x
example : tests check_2d0a2d9c3018_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第二十二条（节选）　工业固体废物符合国家和省有关规定的，可以进入生活垃圾焚烧设施以及其他工业窑炉进行协同处置。
条件许可行为
-/
def check_b3896a6eb331_22 : Rule := ⟨.may, some "工业固体废物符合国家和省有关规定的", none, "进入生活垃圾焚烧设施以及其他工业窑炉进行协同处置"⟩
theorem rule_b3896a6eb331_22 (x : Request) :
    basis check_b3896a6eb331_22 x = .allowed ↔ established check_b3896a6eb331_22 x :=
  basis_iff check_b3896a6eb331_22 x
example : tests check_b3896a6eb331_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第三十三条（节选）　省人民政府可以授权设区的市人民政府批准县（市、区）人民政府拟订的农用地转用方案。
主体许可行为
-/
def check_9ab3ca9b6267_33 : Rule := ⟨.may, none, some "省人民政府", "授权设区的市人民政府批准县（市、区）人民政府拟订的农用地转用方案"⟩
theorem rule_9ab3ca9b6267_33 (x : Request) :
    basis check_9ab3ca9b6267_33 x = .allowed ↔ established check_9ab3ca9b6267_33 x :=
  basis_iff check_9ab3ca9b6267_33 x
example : tests check_9ab3ca9b6267_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第五十二条（节选）　设区的市、县（市）人民政府可以探索采取先租赁后出让、在法定出让最高年期内合理确定出让年期等方式出让工业用地。
主体许可行为
-/
def check_9ab3ca9b6267_52 : Rule := ⟨.may, none, some "设区的市、县（市）人民政府", "探索采取先租赁后出让、在法定出让最高年期内合理确定出让年期等方式出让工业用地"⟩
theorem rule_9ab3ca9b6267_52 (x : Request) :
    basis check_9ab3ca9b6267_52 x = .allowed ↔ established check_9ab3ca9b6267_52 x :=
  basis_iff check_9ab3ca9b6267_52 x
example : tests check_9ab3ca9b6267_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第三十三条（节选）　地方各级人民政府和有关部门可以根据实际情况组织实施土壤污染风险管控和修复。
主体许可行为
-/
def check_0a2b1f5bf235_33 : Rule := ⟨.may, none, some "地方各级人民政府和有关部门", "根据实际情况组织实施土壤污染风险管控和修复"⟩
theorem rule_0a2b1f5bf235_33 (x : Request) :
    basis check_0a2b1f5bf235_33 x = .allowed ↔ established check_0a2b1f5bf235_33 x :=
  basis_iff check_0a2b1f5bf235_33 x
example : tests check_0a2b1f5bf235_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第七十一条（节选）　任何组织和个人有权举报土壤污染行为。
主体权利行使
-/
def check_0a2b1f5bf235_71 : Rule := ⟨.right, none, some "任何组织和个人", "举报土壤污染行为"⟩
theorem rule_0a2b1f5bf235_71 (x : Request) :
    basis check_0a2b1f5bf235_71 x = .entitled ↔ established check_0a2b1f5bf235_71 x :=
  basis_iff check_0a2b1f5bf235_71 x
example : tests check_0a2b1f5bf235_71 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第三十条（节选）　地方金融监督管理部门发现地方金融组织涉嫌违法违规或者存在风险隐患的，可以采取责令限期改正、向利益相关人进行风险提示等措施。
条件许可行为
-/
def check_76758f2bcbd7_30 : Rule := ⟨.may, some "地方金融监督管理部门发现地方金融组织涉嫌违法违规或者存在风险隐患的", none, "采取责令限期改正、向利益相关人进行风险提示等措施"⟩
theorem rule_76758f2bcbd7_30 (x : Request) :
    basis check_76758f2bcbd7_30 x = .allowed ↔ established check_76758f2bcbd7_30 x :=
  basis_iff check_76758f2bcbd7_30 x
example : tests check_76758f2bcbd7_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第十四条（节选）　城市、县城乡规划主管部门和镇人民政府可以组织编制重要地块的修建性详细规划。
主体许可行为
-/
def check_29cc7912d1b1_14 : Rule := ⟨.may, none, some "城市、县城乡规划主管部门和镇人民政府", "组织编制重要地块的修建性详细规划"⟩
theorem rule_29cc7912d1b1_14 (x : Request) :
    basis check_29cc7912d1b1_14 x = .allowed ↔ established check_29cc7912d1b1_14 x :=
  basis_iff check_29cc7912d1b1_14 x
example : tests check_29cc7912d1b1_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第七条（节选）　房地产交易当事人有权拒绝不合法的收费。
主体权利行使
-/
def check_6f9de4c4238f_7 : Rule := ⟨.right, none, some "房地产交易当事人", "拒绝不合法的收费"⟩
theorem rule_6f9de4c4238f_7 (x : Request) :
    basis check_6f9de4c4238f_7 x = .entitled ↔ established check_6f9de4c4238f_7 x :=
  basis_iff check_6f9de4c4238f_7 x
example : tests check_6f9de4c4238f_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第三十八条（节选）　招聘全科、妇产、儿科、中医、影像、康复、公共卫生、精神卫生等紧缺专业的，可以简化招聘程序。
条件许可行为
-/
def check_cbe0ac9e59a3_38 : Rule := ⟨.may, some "招聘全科、妇产、儿科、中医、影像、康复、公共卫生、精神卫生等紧缺专业的", none, "简化招聘程序"⟩
theorem rule_cbe0ac9e59a3_38 (x : Request) :
    basis check_cbe0ac9e59a3_38 x = .allowed ↔ established check_cbe0ac9e59a3_38 x :=
  basis_iff check_cbe0ac9e59a3_38 x
example : tests check_cbe0ac9e59a3_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_34af40edb745_36 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_34af40edb745_36 (x : Request) :
    basis check_34af40edb745_36 x = .allowed ↔ established check_34af40edb745_36 x :=
  basis_iff check_34af40edb745_36 x
example : tests check_34af40edb745_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第二十四条（节选）　公民、法人和其他组织发现任何单位和个人有污染大气环境行为的，有权向生态环境主管部门或者其他负有大气环境保护监督管理职责的部门举报、投诉。
条件权利行使
-/
def check_30fd59594ff7_24 : Rule := ⟨.right, some "公民、法人和其他组织发现任何单位和个人有污染大气环境行为的", none, "向生态环境主管部门或者其他负有大气环境保护监督管理职责的部门举报、投诉"⟩
theorem rule_30fd59594ff7_24 (x : Request) :
    basis check_30fd59594ff7_24 x = .entitled ↔ established check_30fd59594ff7_24 x :=
  basis_iff check_30fd59594ff7_24 x
example : tests check_30fd59594ff7_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第八十五条（节选）　当事人对生态环境主管部门和其他负有大气环境保护监督管理职责部门的行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_30fd59594ff7_85 : Rule := ⟨.may, some "当事人对生态环境主管部门和其他负有大气环境保护监督管理职责部门的行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_30fd59594ff7_85 (x : Request) :
    basis check_30fd59594ff7_85 x = .allowed ↔ established check_30fd59594ff7_85 x :=
  basis_iff check_30fd59594ff7_85 x
example : tests check_30fd59594ff7_85 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第十三条（节选）　省人民政府可以制定严于长江流域水环境质量标准的地方水环境质量标准。
主体许可行为
-/
def check_f5c26ac4078e_13 : Rule := ⟨.may, none, some "省人民政府", "制定严于长江流域水环境质量标准的地方水环境质量标准"⟩
theorem rule_f5c26ac4078e_13 (x : Request) :
    basis check_f5c26ac4078e_13 x = .allowed ↔ established check_f5c26ac4078e_13 x :=
  basis_iff check_f5c26ac4078e_13 x
example : tests check_f5c26ac4078e_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第三十九条（节选）　逾期仍不查处的，省管理机构可以依法查处。
条件许可行为
-/
def check_7cb34833cf75_39 : Rule := ⟨.may, some "逾期仍不查处的", some "省管理机构", "依法查处"⟩
theorem rule_7cb34833cf75_39 (x : Request) :
    basis check_7cb34833cf75_39 x = .allowed ↔ established check_7cb34833cf75_39 x :=
  basis_iff check_7cb34833cf75_39 x
example : tests check_7cb34833cf75_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第十九条（节选）　妇女遭受上述侵害或者面临上述侵害现实危险的，可以向人民法院申请人身安全保护令。
条件许可行为
-/
def check_d09616cdb5f5_19 : Rule := ⟨.may, some "妇女遭受上述侵害或者面临上述侵害现实危险的", none, "向人民法院申请人身安全保护令"⟩
theorem rule_d09616cdb5f5_19 (x : Request) :
    basis check_d09616cdb5f5_19 x = .allowed ↔ established check_d09616cdb5f5_19 x :=
  basis_iff check_d09616cdb5f5_19 x
example : tests check_d09616cdb5f5_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第五十条（节选）　女方因抚育子女、照料老人、协助男方工作等负担较多义务的，有权在离婚时要求男方予以补偿。
条件权利行使
-/
def check_d09616cdb5f5_50 : Rule := ⟨.right, some "女方因抚育子女、照料老人、协助男方工作等负担较多义务的", none, "在离婚时要求男方予以补偿"⟩
theorem rule_d09616cdb5f5_50 (x : Request) :
    basis check_d09616cdb5f5_50 x = .entitled ↔ established check_d09616cdb5f5_50 x :=
  basis_iff check_d09616cdb5f5_50 x
example : tests check_d09616cdb5f5_50 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第五十六条（节选）　符合法定情形的，检察机关可以依法提起公益诉讼。
条件许可行为
-/
def check_d09616cdb5f5_56 : Rule := ⟨.may, some "符合法定情形的", some "检察机关", "依法提起公益诉讼"⟩
theorem rule_d09616cdb5f5_56 (x : Request) :
    basis check_d09616cdb5f5_56 x = .allowed ↔ established check_d09616cdb5f5_56 x :=
  basis_iff check_d09616cdb5f5_56 x
example : tests check_d09616cdb5f5_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第五十九条（节选）　村民委员会或者村民委员会成员作出的决定侵害女性村民合法权益的，受侵害的女性村民可以请求人民法院予以撤销。
条件许可行为
-/
def check_d09616cdb5f5_59 : Rule := ⟨.may, some "村民委员会或者村民委员会成员作出的决定侵害女性村民合法权益的", some "受侵害的女性村民", "请求人民法院予以撤销"⟩
theorem rule_d09616cdb5f5_59 (x : Request) :
    basis check_d09616cdb5f5_59 x = .allowed ↔ established check_d09616cdb5f5_59 x :=
  basis_iff check_d09616cdb5f5_59 x
example : tests check_d09616cdb5f5_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第四十九条（节选）　情节严重的，可以对学校校长予以撤职或者解除聘用关系。
条件许可行为
-/
def check_d8eb20f487d2_49 : Rule := ⟨.may, some "情节严重的", none, "对学校校长予以撤职或者解除聘用关系"⟩
theorem rule_d8eb20f487d2_49 (x : Request) :
    basis check_d8eb20f487d2_49 x = .allowed ↔ established check_d8eb20f487d2_49 x :=
  basis_iff check_d8eb20f487d2_49 x
example : tests check_d8eb20f487d2_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_51d89eaec1fd_37 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_51d89eaec1fd_37 (x : Request) :
    basis check_51d89eaec1fd_37 x = .allowed ↔ established check_51d89eaec1fd_37 x :=
  basis_iff check_51d89eaec1fd_37 x
example : tests check_51d89eaec1fd_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第三十八条（节选）　人防主管部门可以委托符合法定条件的组织实施行政处罚。
主体许可行为
-/
def check_51d89eaec1fd_38 : Rule := ⟨.may, none, some "人防主管部门", "委托符合法定条件的组织实施行政处罚"⟩
theorem rule_51d89eaec1fd_38 (x : Request) :
    basis check_51d89eaec1fd_38 x = .allowed ↔ established check_51d89eaec1fd_38 x :=
  basis_iff check_51d89eaec1fd_38 x
example : tests check_51d89eaec1fd_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第十一条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_082aca1a2496_11 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_082aca1a2496_11 (x : Request) :
    basis check_082aca1a2496_11 x = .allowed ↔ established check_082aca1a2496_11 x :=
  basis_iff check_082aca1a2496_11 x
example : tests check_082aca1a2496_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第十四条（节选）　在人民代表大会会议期间，县级以上的地方各级人民代表大会代表有权依法提出对本级人民政府及其所属各部门、监察委员会、人民法院、人民检察院的质询案。
条件权利行使
-/
def check_082aca1a2496_14 : Rule := ⟨.right, some "在人民代表大会会议期间", some "县级以上的地方各级人民代表大会代表", "依法提出对本级人民政府及其所属各部门、监察委员会、人民法院、人民检察院的质询案"⟩
theorem rule_082aca1a2496_14 (x : Request) :
    basis check_082aca1a2496_14 x = .entitled ↔ established check_082aca1a2496_14 x :=
  basis_iff check_082aca1a2496_14 x
example : tests check_082aca1a2496_14 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第十五条（节选）　在人民代表大会会议期间，县级以上的地方各级人民代表大会代表有权依法提出对本级人民代表大会常务委员会组成人员、人民政府组成人员、监察委员会主任、人民法院院长、人民检察院检察长的罢免案；
条件权利行使
-/
def check_082aca1a2496_15 : Rule := ⟨.right, some "在人民代表大会会议期间", some "县级以上的地方各级人民代表大会代表", "依法提出对本级人民代表大会常务委员会组成人员、人民政府组成人员、监察委员会主任、人民法院院长、人民检察院检察长的罢免案"⟩
theorem rule_082aca1a2496_15 (x : Request) :
    basis check_082aca1a2496_15 x = .entitled ↔ established check_082aca1a2496_15 x :=
  basis_iff check_082aca1a2496_15 x
example : tests check_082aca1a2496_15 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第十六条（节选）　在人民代表大会会议期间，县级以上的地方各级人民代表大会代表有权依法提议组织关于特定问题的调查委员会。
条件权利行使
-/
def check_082aca1a2496_16 : Rule := ⟨.right, some "在人民代表大会会议期间", some "县级以上的地方各级人民代表大会代表", "依法提议组织关于特定问题的调查委员会"⟩
theorem rule_082aca1a2496_16 (x : Request) :
    basis check_082aca1a2496_16 x = .entitled ↔ established check_082aca1a2496_16 x :=
  basis_iff check_082aca1a2496_16 x
example : tests check_082aca1a2496_16 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第十八条（节选）　在人民代表大会会议期间，代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_082aca1a2496_18 : Rule := ⟨.right, some "在人民代表大会会议期间", some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_082aca1a2496_18 (x : Request) :
    basis check_082aca1a2496_18 x = .entitled ↔ established check_082aca1a2496_18 x :=
  basis_iff check_082aca1a2496_18 x
example : tests check_082aca1a2496_18 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第二十条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_082aca1a2496_20 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_082aca1a2496_20 (x : Request) :
    basis check_082aca1a2496_20 x = .allowed ↔ established check_082aca1a2496_20 x :=
  basis_iff check_082aca1a2496_20 x
example : tests check_082aca1a2496_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第二十二条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_082aca1a2496_22 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_082aca1a2496_22 (x : Request) :
    basis check_082aca1a2496_22 x = .allowed ↔ established check_082aca1a2496_22 x :=
  basis_iff check_082aca1a2496_22 x
example : tests check_082aca1a2496_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第二十六条（节选）　省、设区的市的人民代表大会代表可以列席原选举单位的人民代表大会及其常务委员会会议。
主体许可行为
-/
def check_082aca1a2496_26 : Rule := ⟨.may, none, some "省、设区的市的人民代表大会代表", "列席原选举单位的人民代表大会及其常务委员会会议"⟩
theorem rule_082aca1a2496_26 (x : Request) :
    basis check_082aca1a2496_26 x = .allowed ↔ established check_082aca1a2496_26 x :=
  basis_iff check_082aca1a2496_26 x
example : tests check_082aca1a2496_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第二十七条（节选）　在人民代表大会闭会期间，代表有权向本级人民代表大会常务委员会或者乡级人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_082aca1a2496_27 : Rule := ⟨.right, some "在人民代表大会闭会期间", some "代表", "向本级人民代表大会常务委员会或者乡级人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_082aca1a2496_27 (x : Request) :
    basis check_082aca1a2496_27 x = .entitled ↔ established check_082aca1a2496_27 x :=
  basis_iff check_082aca1a2496_27 x
example : tests check_082aca1a2496_27 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第三十二条（节选）　当事人对监督检查部门作出的处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_25d9b6c42f86_32 : Rule := ⟨.may, some "当事人对监督检查部门作出的处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_25d9b6c42f86_32 (x : Request) :
    basis check_25d9b6c42f86_32 x = .allowed ↔ established check_25d9b6c42f86_32 x :=
  basis_iff check_25d9b6c42f86_32 x
example : tests check_25d9b6c42f86_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第七条（节选）　新就业形态劳动者可以加入平台企业或者平台用工合作企业工会；
主体许可行为
-/
def check_7c677d2a6b44_7 : Rule := ⟨.may, none, some "新就业形态劳动者", "加入平台企业或者平台用工合作企业工会"⟩
theorem rule_7c677d2a6b44_7 (x : Request) :
    basis check_7c677d2a6b44_7 x = .allowed ↔ established check_7c677d2a6b44_7 x :=
  basis_iff check_7c677d2a6b44_7 x
example : tests check_7c677d2a6b44_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第十四条（节选）　集会、游行、示威的负责人对主管机关不许可决定不服的，可以依法申请复议。
条件许可行为
-/
def check_222e627e9f62_14 : Rule := ⟨.may, some "集会、游行、示威的负责人对主管机关不许可决定不服的", none, "依法申请复议"⟩
theorem rule_222e627e9f62_14 (x : Request) :
    basis check_222e627e9f62_14 x = .allowed ↔ established check_222e627e9f62_14 x :=
  basis_iff check_222e627e9f62_14 x
example : tests check_222e627e9f62_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第十五条（节选）　集会、游行、示威的负责人在提出申请后接到主管机关决定书前，可以撤回申请；
条件许可行为
-/
def check_222e627e9f62_15 : Rule := ⟨.may, some "集会、游行、示威的负责人在提出申请后接到主管机关决定书前", none, "撤回申请"⟩
theorem rule_222e627e9f62_15 (x : Request) :
    basis check_222e627e9f62_15 x = .allowed ↔ established check_222e627e9f62_15 x :=
  basis_iff check_222e627e9f62_15 x
example : tests check_222e627e9f62_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第四十四条（节选）　父母或者其他监护人被有关机关责令接受家庭教育指导无正当理由拒不参加的，作出决定的机关可以依法对其进行训诫。
条件许可行为
-/
def check_fe8beeab724c_44 : Rule := ⟨.may, some "父母或者其他监护人被有关机关责令接受家庭教育指导无正当理由拒不参加的", some "作出决定的机关", "依法对其进行训诫"⟩
theorem rule_fe8beeab724c_44 (x : Request) :
    basis check_fe8beeab724c_44 x = .allowed ↔ established check_fe8beeab724c_44 x :=
  basis_iff check_fe8beeab724c_44 x
example : tests check_fe8beeab724c_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第二十一条（节选）　台湾地区金融机构和企业可以按照国家有关规定在本省发起设立或者参与设立小额贷款公司、融资担保公司和融资租赁公司等地方金融组织。
主体许可行为
-/
def check_d012392b9e7c_21 : Rule := ⟨.may, none, some "台湾地区金融机构和企业", "按照国家有关规定在本省发起设立或者参与设立小额贷款公司、融资担保公司和融资租赁公司等地方金融组织"⟩
theorem rule_d012392b9e7c_21 (x : Request) :
    basis check_d012392b9e7c_21 x = .allowed ↔ established check_d012392b9e7c_21 x :=
  basis_iff check_d012392b9e7c_21 x
example : tests check_d012392b9e7c_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第二十二条（节选）　符合条件的台湾同胞投资企业可以按照规定申请本省各类产业发展专项资金。
主体许可行为
-/
def check_d012392b9e7c_22 : Rule := ⟨.may, none, some "符合条件的台湾同胞投资企业", "按照规定申请本省各类产业发展专项资金"⟩
theorem rule_d012392b9e7c_22 (x : Request) :
    basis check_d012392b9e7c_22 x = .allowed ↔ established check_d012392b9e7c_22 x :=
  basis_iff check_d012392b9e7c_22 x
example : tests check_d012392b9e7c_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第二十六条（节选）　台湾同胞、台湾同胞投资企业可以按照规定申报国家、省艺术基金项目。
主体许可行为
-/
def check_d012392b9e7c_26 : Rule := ⟨.may, none, some "台湾同胞、台湾同胞投资企业", "按照规定申报国家、省艺术基金项目"⟩
theorem rule_d012392b9e7c_26 (x : Request) :
    basis check_d012392b9e7c_26 x = .allowed ↔ established check_d012392b9e7c_26 x :=
  basis_iff check_d012392b9e7c_26 x
example : tests check_d012392b9e7c_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第三十四条（节选）　台湾同胞、台湾同胞投资企业、台湾地区慈善组织、台湾地区志愿服务组织可以参加江苏慈善奖评选。
主体许可行为
-/
def check_d012392b9e7c_34 : Rule := ⟨.may, none, some "台湾同胞、台湾同胞投资企业、台湾地区慈善组织、台湾地区志愿服务组织", "参加江苏慈善奖评选"⟩
theorem rule_d012392b9e7c_34 (x : Request) :
    basis check_d012392b9e7c_34 x = .allowed ↔ established check_d012392b9e7c_34 x :=
  basis_iff check_d012392b9e7c_34 x
example : tests check_d012392b9e7c_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第三十七条（节选）　在本省高等学校就读的台湾地区学生符合条件的，可以申报各类奖学金、助学金。
条件许可行为
-/
def check_d012392b9e7c_37 : Rule := ⟨.may, some "在本省高等学校就读的台湾地区学生符合条件的", none, "申报各类奖学金、助学金"⟩
theorem rule_d012392b9e7c_37 (x : Request) :
    basis check_d012392b9e7c_37 x = .allowed ↔ established check_d012392b9e7c_37 x :=
  basis_iff check_d012392b9e7c_37 x
example : tests check_d012392b9e7c_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第五十四条（节选）　地方各级人民政府可以通过政府购买服务等方式支持经营性人力资源服务机构以及其他社会组织提供公益性人力资源服务。
主体许可行为
-/
def check_496d2491ef89_54 : Rule := ⟨.may, none, some "地方各级人民政府", "通过政府购买服务等方式支持经营性人力资源服务机构以及其他社会组织提供公益性人力资源服务"⟩
theorem rule_496d2491ef89_54 (x : Request) :
    basis check_496d2491ef89_54 x = .allowed ↔ established check_496d2491ef89_54 x :=
  basis_iff check_496d2491ef89_54 x
example : tests check_496d2491ef89_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第八条（节选）　基层工会会员不足二十五人的，可以设立劳动法律监督员。
条件许可行为
-/
def check_9ceba6c05c3d_8 : Rule := ⟨.may, some "基层工会会员不足二十五人的", none, "设立劳动法律监督员"⟩
theorem rule_9ceba6c05c3d_8 (x : Request) :
    basis check_9ceba6c05c3d_8 x = .allowed ↔ established check_9ceba6c05c3d_8 x :=
  basis_iff check_9ceba6c05c3d_8 x
example : tests check_9ceba6c05c3d_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第五十五条（节选）　逾期不改正的，可以责令给予劳动者工资损失的一倍以上二倍以下的赔偿。
条件许可行为
-/
def check_3a48a7636af6_55 : Rule := ⟨.may, some "逾期不改正的", none, "责令给予劳动者工资损失的一倍以上二倍以下的赔偿"⟩
theorem rule_3a48a7636af6_55 (x : Request) :
    basis check_3a48a7636af6_55 x = .allowed ↔ established check_3a48a7636af6_55 x :=
  basis_iff check_3a48a7636af6_55 x
example : tests check_3a48a7636af6_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第十三条（节选）　街道辖区内的上级人民代表大会代表可以在工作平台联系、接待人民群众。
主体许可行为
-/
def check_123c48696ff8_13 : Rule := ⟨.may, none, some "街道辖区内的上级人民代表大会代表", "在工作平台联系、接待人民群众"⟩
theorem rule_123c48696ff8_13 (x : Request) :
    basis check_123c48696ff8_13 x = .allowed ↔ established check_123c48696ff8_13 x :=
  basis_iff check_123c48696ff8_13 x
example : tests check_123c48696ff8_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第三十四条（节选）　符合条件的广告企业可以依照有关规定申请认定为高新技术企业。
主体许可行为
-/
def check_48cf6f57df5d_34 : Rule := ⟨.may, none, some "符合条件的广告企业", "依照有关规定申请认定为高新技术企业"⟩
theorem rule_48cf6f57df5d_34 (x : Request) :
    basis check_48cf6f57df5d_34 x = .allowed ↔ established check_48cf6f57df5d_34 x :=
  basis_iff check_48cf6f57df5d_34 x
example : tests check_48cf6f57df5d_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第三十五条（节选）　符合条件的广告企业可以依照有关规定享受现代服务业、文化产业的扶持政策。
主体许可行为
-/
def check_48cf6f57df5d_35 : Rule := ⟨.may, none, some "符合条件的广告企业", "依照有关规定享受现代服务业、文化产业的扶持政策"⟩
theorem rule_48cf6f57df5d_35 (x : Request) :
    basis check_48cf6f57df5d_35 x = .allowed ↔ established check_48cf6f57df5d_35 x :=
  basis_iff check_48cf6f57df5d_35 x
example : tests check_48cf6f57df5d_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第五十四条（节选）　公民、法人或者其他组织对建设行政主管部门和其他有关部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_1c8035c2d78a_54 : Rule := ⟨.may, some "公民、法人或者其他组织对建设行政主管部门和其他有关部门作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1c8035c2d78a_54 (x : Request) :
    basis check_1c8035c2d78a_54 x = .allowed ↔ established check_1c8035c2d78a_54 x :=
  basis_iff check_1c8035c2d78a_54 x
example : tests check_1c8035c2d78a_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第十四条（节选）　志愿服务组织可以依法采取社会团体、社会服务机构、基金会等组织形式。
主体许可行为
-/
def check_1baaeea07f40_14 : Rule := ⟨.may, none, some "志愿服务组织", "依法采取社会团体、社会服务机构、基金会等组织形式"⟩
theorem rule_1baaeea07f40_14 (x : Request) :
    basis check_1baaeea07f40_14 x = .allowed ↔ established check_1baaeea07f40_14 x :=
  basis_iff check_1baaeea07f40_14 x
example : tests check_1baaeea07f40_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第十八条（节选）　志愿服务组织可以依法成立行业组织。
主体许可行为
-/
def check_1baaeea07f40_18 : Rule := ⟨.may, none, some "志愿服务组织", "依法成立行业组织"⟩
theorem rule_1baaeea07f40_18 (x : Request) :
    basis check_1baaeea07f40_18 x = .allowed ↔ established check_1baaeea07f40_18 x :=
  basis_iff check_1baaeea07f40_18 x
example : tests check_1baaeea07f40_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第二十八条（节选）　承担大型社会公益活动志愿服务的志愿服务组织可以联合其他志愿服务组织共同开展志愿服务。
主体许可行为
-/
def check_1baaeea07f40_28 : Rule := ⟨.may, none, some "承担大型社会公益活动志愿服务的志愿服务组织", "联合其他志愿服务组织共同开展志愿服务"⟩
theorem rule_1baaeea07f40_28 (x : Request) :
    basis check_1baaeea07f40_28 x = .allowed ↔ established check_1baaeea07f40_28 x :=
  basis_iff check_1baaeea07f40_28 x
example : tests check_1baaeea07f40_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第三十六条（节选）　高等学校、中等职业学校可以将学生参加志愿服务活动纳入实践学分管理。
主体许可行为
-/
def check_1baaeea07f40_36 : Rule := ⟨.may, none, some "高等学校、中等职业学校", "将学生参加志愿服务活动纳入实践学分管理"⟩
theorem rule_1baaeea07f40_36 (x : Request) :
    basis check_1baaeea07f40_36 x = .allowed ↔ established check_1baaeea07f40_36 x :=
  basis_iff check_1baaeea07f40_36 x
example : tests check_1baaeea07f40_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第三十九条（节选）　志愿服务组织可以建立志愿服务时间储蓄制度。
主体许可行为
-/
def check_1baaeea07f40_39 : Rule := ⟨.may, none, some "志愿服务组织", "建立志愿服务时间储蓄制度"⟩
theorem rule_1baaeea07f40_39 (x : Request) :
    basis check_1baaeea07f40_39 x = .allowed ↔ established check_1baaeea07f40_39 x :=
  basis_iff check_1baaeea07f40_39 x
example : tests check_1baaeea07f40_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第三十二条（节选）　当事人对具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_afb0a8326d07_32 : Rule := ⟨.may, some "当事人对具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_afb0a8326d07_32 (x : Request) :
    basis check_afb0a8326d07_32 x = .allowed ↔ established check_afb0a8326d07_32 x :=
  basis_iff check_afb0a8326d07_32 x
example : tests check_afb0a8326d07_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第十四条（节选）　招标人可以依法对建设工程的勘察、设计、施工、货物采购等全部或者部分实行工程总承包招标。
主体许可行为
-/
def check_1f012bf1d8d5_14 : Rule := ⟨.may, none, some "招标人", "依法对建设工程的勘察、设计、施工、货物采购等全部或者部分实行工程总承包招标"⟩
theorem rule_1f012bf1d8d5_14 (x : Request) :
    basis check_1f012bf1d8d5_14 x = .allowed ↔ established check_1f012bf1d8d5_14 x :=
  basis_iff check_1f012bf1d8d5_14 x
example : tests check_1f012bf1d8d5_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第四十条（节选）　具备条件的，可以利用可变情报板、可变交通标志等进行发布。
条件许可行为
-/
def check_1fe930c4113d_40 : Rule := ⟨.may, some "具备条件的", none, "利用可变情报板、可变交通标志等进行发布"⟩
theorem rule_1fe930c4113d_40 (x : Request) :
    basis check_1fe930c4113d_40 x = .allowed ↔ established check_1fe930c4113d_40 x :=
  basis_iff check_1fe930c4113d_40 x
example : tests check_1fe930c4113d_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第四十八条（节选）　任何单位和个人有权对公安、交通运输等部门及其工作人员不严格执法以及违法违纪行为进行检举、控告。
主体权利行使
-/
def check_1fe930c4113d_48 : Rule := ⟨.right, none, some "任何单位和个人", "对公安、交通运输等部门及其工作人员不严格执法以及违法违纪行为进行检举、控告"⟩
theorem rule_1fe930c4113d_48 (x : Request) :
    basis check_1fe930c4113d_48 x = .entitled ↔ established check_1fe930c4113d_48 x :=
  basis_iff check_1fe930c4113d_48 x
example : tests check_1fe930c4113d_48 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第二十八条（节选）　文物收藏单位可以根据其收藏的性质和任务搜集藏品。
主体许可行为
-/
def check_42e7901bd425_28 : Rule := ⟨.may, none, some "文物收藏单位", "根据其收藏的性质和任务搜集藏品"⟩
theorem rule_42e7901bd425_28 (x : Request) :
    basis check_42e7901bd425_28 x = .allowed ↔ established check_42e7901bd425_28 x :=
  basis_iff check_42e7901bd425_28 x
example : tests check_42e7901bd425_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第四十二条（节选）　无线电管理部门可以依法委托符合规定条件的无线电监测机构实施行政处罚。
主体许可行为
-/
def check_e2af60b177f9_42 : Rule := ⟨.may, none, some "无线电管理部门", "依法委托符合规定条件的无线电监测机构实施行政处罚"⟩
theorem rule_e2af60b177f9_42 (x : Request) :
    basis check_e2af60b177f9_42 x = .allowed ↔ established check_e2af60b177f9_42 x :=
  basis_iff check_e2af60b177f9_42 x
example : tests check_e2af60b177f9_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第四十五条（节选）　未成年人的合法权益受到侵害时，任何单位和个人有权予以制止。
条件权利行使
-/
def check_46d6ebc11c89_45 : Rule := ⟨.right, some "未成年人的合法权益受到侵害时", some "任何单位和个人", "予以制止"⟩
theorem rule_46d6ebc11c89_45 (x : Request) :
    basis check_46d6ebc11c89_45 x = .entitled ↔ established check_46d6ebc11c89_45 x :=
  basis_iff check_46d6ebc11c89_45 x
example : tests check_46d6ebc11c89_45 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第三十五条（节选）　省生态环境主管部门可以委托设区的市生态环境主管部门对新生产、销售机动车、非道路移动机械及其发动机大气污染物排放状况、排放控制系统运行情况实施监督检查。
主体许可行为
-/
def check_8efdf5b0b9d4_35 : Rule := ⟨.may, none, some "省生态环境主管部门", "委托设区的市生态环境主管部门对新生产、销售机动车、非道路移动机械及其发动机大气污染物排放状况、排放控制系统运行情况实施监督检查"⟩
theorem rule_8efdf5b0b9d4_35 (x : Request) :
    basis check_8efdf5b0b9d4_35 x = .allowed ↔ established check_8efdf5b0b9d4_35 x :=
  basis_iff check_8efdf5b0b9d4_35 x
example : tests check_8efdf5b0b9d4_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第十三条（节选）　当事人签订书面维修合同的，可以参照省交通运输主管部门推荐的示范文本。
条件许可行为
-/
def check_dfc0bd9a91ff_13 : Rule := ⟨.may, some "当事人签订书面维修合同的", none, "参照省交通运输主管部门推荐的示范文本"⟩
theorem rule_dfc0bd9a91ff_13 (x : Request) :
    basis check_dfc0bd9a91ff_13 x = .allowed ↔ established check_dfc0bd9a91ff_13 x :=
  basis_iff check_dfc0bd9a91ff_13 x
example : tests check_dfc0bd9a91ff_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第二十五条（节选）　交通运输主管部门可以采取抽样检测、检验的方法监督机动车维修质量。
主体许可行为
-/
def check_dfc0bd9a91ff_25 : Rule := ⟨.may, none, some "交通运输主管部门", "采取抽样检测、检验的方法监督机动车维修质量"⟩
theorem rule_dfc0bd9a91ff_25 (x : Request) :
    basis check_dfc0bd9a91ff_25 x = .allowed ↔ established check_dfc0bd9a91ff_25 x :=
  basis_iff check_dfc0bd9a91ff_25 x
example : tests check_dfc0bd9a91ff_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第五十三条（节选）　县级以上地方人民政府及其林业主管部门可以向具备专业技术条件的林业有害生物社会化防治组织购买监测和防治服务。
主体许可行为
-/
def check_e69e766c658f_53 : Rule := ⟨.may, none, some "县级以上地方人民政府及其林业主管部门", "向具备专业技术条件的林业有害生物社会化防治组织购买监测和防治服务"⟩
theorem rule_e69e766c658f_53 (x : Request) :
    basis check_e69e766c658f_53 x = .allowed ↔ established check_e69e766c658f_53 x :=
  basis_iff check_e69e766c658f_53 x
example : tests check_e69e766c658f_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第三十一条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_09d692cefa33_31 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_09d692cefa33_31 (x : Request) :
    basis check_09d692cefa33_31 x = .allowed ↔ established check_09d692cefa33_31 x :=
  basis_iff check_09d692cefa33_31 x
example : tests check_09d692cefa33_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第二十九条（节选）　符合继续盘问条件的，可以依法将相关人员带至公安机关盘问。
条件许可行为
-/
def check_0ff3dfd51d73_29 : Rule := ⟨.may, some "符合继续盘问条件的", none, "依法将相关人员带至公安机关盘问"⟩
theorem rule_0ff3dfd51d73_29 (x : Request) :
    basis check_0ff3dfd51d73_29 x = .allowed ↔ established check_0ff3dfd51d73_29 x :=
  basis_iff check_0ff3dfd51d73_29 x
example : tests check_0ff3dfd51d73_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第三十二条（节选）　任何单位和个人有权检举、控告破坏和污染水资源的行为。
主体权利行使
-/
def check_2ec49ccdef84_32 : Rule := ⟨.right, none, some "任何单位和个人", "检举、控告破坏和污染水资源的行为"⟩
theorem rule_2ec49ccdef84_32 (x : Request) :
    basis check_2ec49ccdef84_32 x = .entitled ↔ established check_2ec49ccdef84_32 x :=
  basis_iff check_2ec49ccdef84_32 x
example : tests check_2ec49ccdef84_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第八条（节选）　任何单位和个人有权对违反河道管理法律、法规的行为进行制止和举报。
主体权利行使
-/
def check_8acff79b0580_8 : Rule := ⟨.right, none, some "任何单位和个人", "对违反河道管理法律、法规的行为进行制止和举报"⟩
theorem rule_8acff79b0580_8 (x : Request) :
    basis check_8acff79b0580_8 x = .entitled ↔ established check_8acff79b0580_8 x :=
  basis_iff check_8acff79b0580_8 x
example : tests check_8acff79b0580_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
