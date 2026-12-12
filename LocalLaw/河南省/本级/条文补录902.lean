import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第二十四条（节选）　修复为耕地的，可以按照国家规定将新增耕地指标在全省范围内有偿调剂使用；
条件许可行为
-/
def check_b8bf1e4c36dc_24 : Rule := ⟨.may, some "修复为耕地的", none, "按照国家规定将新增耕地指标在全省范围内有偿调剂使用"⟩
theorem rule_b8bf1e4c36dc_24 (x : Request) :
    basis check_b8bf1e4c36dc_24 x = .allowed ↔ established check_b8bf1e4c36dc_24 x :=
  basis_iff check_b8bf1e4c36dc_24 x
example : tests check_b8bf1e4c36dc_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第十七条（节选）　县级以上人民政府可以从本级非物质文化遗产代表性项目名录中向上一级人民政府推荐列入上一级非物质文化遗产代表性项目名录的项目。
主体许可行为
-/
def check_29e69fa4323d_17 : Rule := ⟨.may, none, some "县级以上人民政府", "从本级非物质文化遗产代表性项目名录中向上一级人民政府推荐列入上一级非物质文化遗产代表性项目名录的项目"⟩
theorem rule_29e69fa4323d_17 (x : Request) :
    basis check_29e69fa4323d_17 x = .allowed ↔ established check_29e69fa4323d_17 x :=
  basis_iff check_29e69fa4323d_17 x
example : tests check_29e69fa4323d_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第四十八条（节选）　逾期不改正的，县级以上人民政府文化主管部门可以取消其保护单位资格。
条件许可行为
-/
def check_29e69fa4323d_48 : Rule := ⟨.may, some "逾期不改正的", some "县级以上人民政府文化主管部门", "取消其保护单位资格"⟩
theorem rule_29e69fa4323d_48 (x : Request) :
    basis check_29e69fa4323d_48 x = .allowed ↔ established check_29e69fa4323d_48 x :=
  basis_iff check_29e69fa4323d_48 x
example : tests check_29e69fa4323d_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第十二条（节选）　有关单位和个人可以向文物行政部门提出革命文物认定申请。
主体许可行为
-/
def check_79fafb9e3bc0_12 : Rule := ⟨.may, none, some "有关单位和个人", "向文物行政部门提出革命文物认定申请"⟩
theorem rule_79fafb9e3bc0_12 (x : Request) :
    basis check_79fafb9e3bc0_12 x = .allowed ↔ established check_79fafb9e3bc0_12 x :=
  basis_iff check_79fafb9e3bc0_12 x
example : tests check_79fafb9e3bc0_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第五条（节选）　县级以上人民代表大会有关专门委员会和常务委员会预算审查监督工作机构在履行职责时，可以聘请有专业能力的社会中介机构、有关专家提供咨询和技术服务。
条件许可行为
-/
def check_cf2a0aa1c7dd_5 : Rule := ⟨.may, some "县级以上人民代表大会有关专门委员会和常务委员会预算审查监督工作机构在履行职责时", none, "聘请有专业能力的社会中介机构、有关专家提供咨询和技术服务"⟩
theorem rule_cf2a0aa1c7dd_5 (x : Request) :
    basis check_cf2a0aa1c7dd_5 x = .allowed ↔ established check_cf2a0aa1c7dd_5 x :=
  basis_iff check_cf2a0aa1c7dd_5 x
example : tests check_cf2a0aa1c7dd_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第十七条（节选）　县级以上人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构可以有重点地对本级部门预算草案进行初步审查。
主体许可行为
-/
def check_cf2a0aa1c7dd_17 : Rule := ⟨.may, none, some "县级以上人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构", "有重点地对本级部门预算草案进行初步审查"⟩
theorem rule_cf2a0aa1c7dd_17 (x : Request) :
    basis check_cf2a0aa1c7dd_17 x = .allowed ↔ established check_cf2a0aa1c7dd_17 x :=
  basis_iff check_cf2a0aa1c7dd_17 x
example : tests check_cf2a0aa1c7dd_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第三十六条（节选）　县级以上人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构可以有重点地对本级部门决算草案进行初步审查。
主体许可行为
-/
def check_cf2a0aa1c7dd_36 : Rule := ⟨.may, none, some "县级以上人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构", "有重点地对本级部门决算草案进行初步审查"⟩
theorem rule_cf2a0aa1c7dd_36 (x : Request) :
    basis check_cf2a0aa1c7dd_36 x = .allowed ↔ established check_cf2a0aa1c7dd_36 x :=
  basis_iff check_cf2a0aa1c7dd_36 x
example : tests check_cf2a0aa1c7dd_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第二十三条（节选）　公安机关高速公路交通管理部门可以采取限制车速、限制车型、调换车道等交通管制措施。
主体许可行为
-/
def check_36a9e4726305_23 : Rule := ⟨.may, none, some "公安机关高速公路交通管理部门", "采取限制车速、限制车型、调换车道等交通管制措施"⟩
theorem rule_36a9e4726305_23 (x : Request) :
    basis check_36a9e4726305_23 x = .allowed ↔ established check_36a9e4726305_23 x :=
  basis_iff check_36a9e4726305_23 x
example : tests check_36a9e4726305_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第三十四条（节选）　融资租赁机构可以探索上市和发行企业债券、公司债券等直接融资渠道。
主体许可行为
-/
def check_06a9b1e47c9b_34 : Rule := ⟨.may, none, some "融资租赁机构", "探索上市和发行企业债券、公司债券等直接融资渠道"⟩
theorem rule_06a9b1e47c9b_34 (x : Request) :
    basis check_06a9b1e47c9b_34 x = .allowed ↔ established check_06a9b1e47c9b_34 x :=
  basis_iff check_06a9b1e47c9b_34 x
example : tests check_06a9b1e47c9b_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
