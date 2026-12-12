import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第七十九条（节选）　省人民代表大会专门委员会、常务委员会工作机构可以组织对有关法规或者法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_797d3d25c0f4_79 : Rule := ⟨.may, none, some "省人民代表大会专门委员会、常务委员会工作机构", "组织对有关法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_797d3d25c0f4_79 (x : Request) :
    basis check_797d3d25c0f4_79 x = .allowed ↔ established check_797d3d25c0f4_79 x :=
  basis_iff check_797d3d25c0f4_79 x
example : tests check_797d3d25c0f4_79 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第三十一条（节选）　在设区的市级以上人民政府劳动保障行政部门组织或者联合其他部门组织的职业技能竞赛中取得特别优异成绩的，劳动保障行政部门可以直接核发相应等级的职业资格证书。
条件许可行为
-/
def check_1ca409835cf5_31 : Rule := ⟨.may, some "在设区的市级以上人民政府劳动保障行政部门组织或者联合其他部门组织的职业技能竞赛中取得特别优异成绩的", some "劳动保障行政部门", "直接核发相应等级的职业资格证书"⟩
theorem rule_1ca409835cf5_31 (x : Request) :
    basis check_1ca409835cf5_31 x = .allowed ↔ established check_1ca409835cf5_31 x :=
  basis_iff check_1ca409835cf5_31 x
example : tests check_1ca409835cf5_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第二十条（节选）　职工有权监督和罢免本单位的职工代表。
主体权利行使
-/
def check_e4717c4274ad_20 : Rule := ⟨.right, none, some "职工", "监督和罢免本单位的职工代表"⟩
theorem rule_e4717c4274ad_20 (x : Request) :
    basis check_e4717c4274ad_20 x = .entitled ↔ established check_e4717c4274ad_20 x :=
  basis_iff check_e4717c4274ad_20 x
example : tests check_e4717c4274ad_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第七条（节选）　下级人民政府财政主管部门可以将其管辖的财政监督事项提请上级人民政府财政主管部门实施财政监督。
主体许可行为
-/
def check_423aa4a7cf33_7 : Rule := ⟨.may, none, some "下级人民政府财政主管部门", "将其管辖的财政监督事项提请上级人民政府财政主管部门实施财政监督"⟩
theorem rule_423aa4a7cf33_7 (x : Request) :
    basis check_423aa4a7cf33_7 x = .allowed ↔ established check_423aa4a7cf33_7 x :=
  basis_iff check_423aa4a7cf33_7 x
example : tests check_423aa4a7cf33_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第十八条（节选）　对拒不执行的，财政主管部门可以暂停财政拨款或者停止拨付与财政违法行为直接有关的款项；
条件许可行为
-/
def check_423aa4a7cf33_18 : Rule := ⟨.may, some "对拒不执行的", some "财政主管部门", "暂停财政拨款或者停止拨付与财政违法行为直接有关的款项"⟩
theorem rule_423aa4a7cf33_18 (x : Request) :
    basis check_423aa4a7cf33_18 x = .allowed ↔ established check_423aa4a7cf33_18 x :=
  basis_iff check_423aa4a7cf33_18 x
example : tests check_423aa4a7cf33_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第二十五条（节选）　被监督对象对行政处理、行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_423aa4a7cf33_25 : Rule := ⟨.may, some "被监督对象对行政处理、行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_423aa4a7cf33_25 (x : Request) :
    basis check_423aa4a7cf33_25 x = .allowed ↔ established check_423aa4a7cf33_25 x :=
  basis_iff check_423aa4a7cf33_25 x
example : tests check_423aa4a7cf33_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第二十条（节选）　从废石、废渣和尾矿中回收矿产品的，可以依法减免矿产资源补偿费。
条件许可行为
-/
def check_2df9c29578e6_20 : Rule := ⟨.may, some "从废石、废渣和尾矿中回收矿产品的", none, "依法减免矿产资源补偿费"⟩
theorem rule_2df9c29578e6_20 (x : Request) :
    basis check_2df9c29578e6_20 x = .allowed ↔ established check_2df9c29578e6_20 x :=
  basis_iff check_2df9c29578e6_20 x
example : tests check_2df9c29578e6_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第二十九条（节选）　巡游车客运经营者可以通过电信、互联网等方式提供电召服务。
主体许可行为
-/
def check_27675f8628bd_29 : Rule := ⟨.may, none, some "巡游车客运经营者", "通过电信、互联网等方式提供电召服务"⟩
theorem rule_27675f8628bd_29 (x : Request) :
    basis check_27675f8628bd_29 x = .allowed ↔ established check_27675f8628bd_29 x :=
  basis_iff check_27675f8628bd_29 x
example : tests check_27675f8628bd_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第四十五条（节选）　尚无标准的，可以参照机动车生产企业提供的维修手册、使用说明书和有关技术资料进行维修。
条件许可行为
-/
def check_27675f8628bd_45 : Rule := ⟨.may, some "尚无标准的", none, "参照机动车生产企业提供的维修手册、使用说明书和有关技术资料进行维修"⟩
theorem rule_27675f8628bd_45 (x : Request) :
    basis check_27675f8628bd_45 x = .allowed ↔ established check_27675f8628bd_45 x :=
  basis_iff check_27675f8628bd_45 x
example : tests check_27675f8628bd_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第三十八条（节选）　邮政管理部门和有关部门可以要求经营国际快递业务的企业提供报关数据。
主体许可行为
-/
def check_16f0dc247c9c_38 : Rule := ⟨.may, none, some "邮政管理部门和有关部门", "要求经营国际快递业务的企业提供报关数据"⟩
theorem rule_16f0dc247c9c_38 (x : Request) :
    basis check_16f0dc247c9c_38 x = .allowed ↔ established check_16f0dc247c9c_38 x :=
  basis_iff check_16f0dc247c9c_38 x
example : tests check_16f0dc247c9c_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第二十五条（节选）　设区的市、县（市、区）人民政府总磷污染防治工作不力的，上级人民政府和省人民政府生态环境主管部门可以对其主要负责人进行约谈。
条件许可行为
-/
def check_cee3b18c0e6e_25 : Rule := ⟨.may, some "设区的市、县（市、区）人民政府总磷污染防治工作不力的", some "上级人民政府和省人民政府生态环境主管部门", "对其主要负责人进行约谈"⟩
theorem rule_cee3b18c0e6e_25 (x : Request) :
    basis check_cee3b18c0e6e_25 x = .allowed ↔ established check_cee3b18c0e6e_25 x :=
  basis_iff check_cee3b18c0e6e_25 x
example : tests check_cee3b18c0e6e_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第十五条（节选）　具备条件的，可以自行对接收的船舶污染物进行预处理和再利用。
条件许可行为
-/
def check_9105903affcf_15 : Rule := ⟨.may, some "具备条件的", none, "自行对接收的船舶污染物进行预处理和再利用"⟩
theorem rule_9105903affcf_15 (x : Request) :
    basis check_9105903affcf_15 x = .allowed ↔ established check_9105903affcf_15 x :=
  basis_iff check_9105903affcf_15 x
example : tests check_9105903affcf_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第六条（节选）　县级以上人民代表大会财政经济委员会、常务委员会预算工作委员会开展初步审查、预先审查时，可以邀请本级人民代表大会有关专门委员会和常务委员会有关工作机构参加。
条件许可行为
-/
def check_3bed69c150c6_6 : Rule := ⟨.may, some "县级以上人民代表大会财政经济委员会、常务委员会预算工作委员会开展初步审查、预先审查时", none, "邀请本级人民代表大会有关专门委员会和常务委员会有关工作机构参加"⟩
theorem rule_3bed69c150c6_6 (x : Request) :
    basis check_3bed69c150c6_6 x = .allowed ↔ established check_3bed69c150c6_6 x :=
  basis_iff check_3bed69c150c6_6 x
example : tests check_3bed69c150c6_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第九条（节选）　县级以上人民代表大会常务委员会可以运用听取和审议专项工作报告、执法检查、规范性文件备案审查、询问、质询、特定问题调查、视察、调研等方式开展预算审查监督。
主体许可行为
-/
def check_3bed69c150c6_9 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", "运用听取和审议专项工作报告、执法检查、规范性文件备案审查、询问、质询、特定问题调查、视察、调研等方式开展预算审查监督"⟩
theorem rule_3bed69c150c6_9 (x : Request) :
    basis check_3bed69c150c6_9 x = .allowed ↔ established check_3bed69c150c6_9 x :=
  basis_iff check_3bed69c150c6_9 x
example : tests check_3bed69c150c6_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第十四条（节选）　县级以上人民代表大会财政经济委员会、常务委员会预算工作委员会可以组织人大代表、专家对重点审查的事项进行专题审议、集中审核。
主体许可行为
-/
def check_3bed69c150c6_14 : Rule := ⟨.may, none, some "县级以上人民代表大会财政经济委员会、常务委员会预算工作委员会", "组织人大代表、专家对重点审查的事项进行专题审议、集中审核"⟩
theorem rule_3bed69c150c6_14 (x : Request) :
    basis check_3bed69c150c6_14 x = .allowed ↔ established check_3bed69c150c6_14 x :=
  basis_iff check_3bed69c150c6_14 x
example : tests check_3bed69c150c6_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第二十九条（节选）　县级以上人民代表大会财政经济委员会、常务委员会预算工作委员会可以运用听取汇报、专题调研、预算联网监督等方式开展预算执行日常监督。
主体许可行为
-/
def check_3bed69c150c6_29 : Rule := ⟨.may, none, some "县级以上人民代表大会财政经济委员会、常务委员会预算工作委员会", "运用听取汇报、专题调研、预算联网监督等方式开展预算执行日常监督"⟩
theorem rule_3bed69c150c6_29 (x : Request) :
    basis check_3bed69c150c6_29 x = .allowed ↔ established check_3bed69c150c6_29 x :=
  basis_iff check_3bed69c150c6_29 x
example : tests check_3bed69c150c6_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第五十一条（节选）　审计查出的问题涉及下级人民政府的，可以与下级人民代表大会常务委员会协同开展监督。
条件许可行为
-/
def check_3bed69c150c6_51 : Rule := ⟨.may, some "审计查出的问题涉及下级人民政府的", none, "与下级人民代表大会常务委员会协同开展监督"⟩
theorem rule_3bed69c150c6_51 (x : Request) :
    basis check_3bed69c150c6_51 x = .allowed ↔ established check_3bed69c150c6_51 x :=
  basis_iff check_3bed69c150c6_51 x
example : tests check_3bed69c150c6_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
