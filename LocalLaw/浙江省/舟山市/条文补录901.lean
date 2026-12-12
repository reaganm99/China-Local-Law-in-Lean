import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第二十六条（节选）　主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_f406f8e72cc4_26 : Rule := ⟨.may, some "主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_f406f8e72cc4_26 (x : Request) :
    basis check_f406f8e72cc4_26 x = .allowed ↔ established check_f406f8e72cc4_26 x :=
  basis_iff check_f406f8e72cc4_26 x
example : tests check_f406f8e72cc4_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第五十五条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_f406f8e72cc4_55 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_f406f8e72cc4_55 (x : Request) :
    basis check_f406f8e72cc4_55 x = .allowed ↔ established check_f406f8e72cc4_55 x :=
  basis_iff check_f406f8e72cc4_55 x
example : tests check_f406f8e72cc4_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第十一条（节选）　保护区管理机构可以在保护区各功能分区边界的显著位置设置界标。
主体许可行为
-/
def check_8ea69aa23dd1_11 : Rule := ⟨.may, none, some "保护区管理机构", "在保护区各功能分区边界的显著位置设置界标"⟩
theorem rule_8ea69aa23dd1_11 (x : Request) :
    basis check_8ea69aa23dd1_11 x = .allowed ↔ established check_8ea69aa23dd1_11 x :=
  basis_iff check_8ea69aa23dd1_11 x
example : tests check_8ea69aa23dd1_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第三十条（节选）　因客观原因未能选举产生业主委员会的，街道办事处、乡（镇）人民政府可以指导和监督社区居（村）民委员会代行业主委员会的相关职责。
条件许可行为
-/
def check_74c4a0b62f43_30 : Rule := ⟨.may, some "因客观原因未能选举产生业主委员会的", some "街道办事处、乡（镇）人民政府", "指导和监督社区居（村）民委员会代行业主委员会的相关职责"⟩
theorem rule_74c4a0b62f43_30 (x : Request) :
    basis check_74c4a0b62f43_30 x = .allowed ↔ established check_74c4a0b62f43_30 x :=
  basis_iff check_74c4a0b62f43_30 x
example : tests check_74c4a0b62f43_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第三十四条（节选）　业主认为业主大会、业主委员会作出的决定违反法律、法规规定的，可以向物业所在地县（区）物业管理行政主管部门或者街道办事处、乡（镇）人民政府提出书面撤销申请。
条件许可行为
-/
def check_74c4a0b62f43_34 : Rule := ⟨.may, some "业主认为业主大会、业主委员会作出的决定违反法律、法规规定的", none, "向物业所在地县（区）物业管理行政主管部门或者街道办事处、乡（镇）人民政府提出书面撤销申请"⟩
theorem rule_74c4a0b62f43_34 (x : Request) :
    basis check_74c4a0b62f43_34 x = .allowed ↔ established check_74c4a0b62f43_34 x :=
  basis_iff check_74c4a0b62f43_34 x
example : tests check_74c4a0b62f43_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第十三条（节选）　住宅小区的电梯需要进行修理、改造、更新的，可以按照规定申请使用物业专项维修资金。
条件许可行为
-/
def check_c08b5b96b71b_13 : Rule := ⟨.may, some "住宅小区的电梯需要进行修理、改造、更新的", none, "按照规定申请使用物业专项维修资金"⟩
theorem rule_c08b5b96b71b_13 (x : Request) :
    basis check_c08b5b96b71b_13 x = .allowed ↔ established check_c08b5b96b71b_13 x :=
  basis_iff check_c08b5b96b71b_13 x
example : tests check_c08b5b96b71b_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第二十七条（节选）　单位和个人可以通过网格化服务管理信息平台、网格化服务管理人员等提出网格化服务管理需求。
主体许可行为
-/
def check_17ccaf099dbb_27 : Rule := ⟨.may, none, some "单位和个人", "通过网格化服务管理信息平台、网格化服务管理人员等提出网格化服务管理需求"⟩
theorem rule_17ccaf099dbb_27 (x : Request) :
    basis check_17ccaf099dbb_27 x = .allowed ↔ established check_17ccaf099dbb_27 x :=
  basis_iff check_17ccaf099dbb_27 x
example : tests check_17ccaf099dbb_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第三十五条（节选）　其他类型的网格化服务管理人员可以按照规定发放适当工作补贴。
主体许可行为
-/
def check_17ccaf099dbb_35 : Rule := ⟨.may, none, some "其他类型的网格化服务管理人员", "按照规定发放适当工作补贴"⟩
theorem rule_17ccaf099dbb_35 (x : Request) :
    basis check_17ccaf099dbb_35 x = .allowed ↔ established check_17ccaf099dbb_35 x :=
  basis_iff check_17ccaf099dbb_35 x
example : tests check_17ccaf099dbb_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第三十九条（节选）　各级人民政府可以通过购买服务、公益创投等方式,培育引导社会组织实施具有特色的网格化服务项目。
主体许可行为
-/
def check_17ccaf099dbb_39 : Rule := ⟨.may, none, some "各级人民政府", "通过购买服务、公益创投等方式,培育引导社会组织实施具有特色的网格化服务项目"⟩
theorem rule_17ccaf099dbb_39 (x : Request) :
    basis check_17ccaf099dbb_39 x = .allowed ↔ established check_17ccaf099dbb_39 x :=
  basis_iff check_17ccaf099dbb_39 x
example : tests check_17ccaf099dbb_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《舟山市陆源污水间接排放海洋管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340
原文节选
第八条（节选）　排污单位可以委托具有处理能力的其他单位对工业废水进行预处理。
主体许可行为
-/
def check_46095584ded9_8 : Rule := ⟨.may, none, some "排污单位", "委托具有处理能力的其他单位对工业废水进行预处理"⟩
theorem rule_46095584ded9_8 (x : Request) :
    basis check_46095584ded9_8 x = .allowed ↔ established check_46095584ded9_8 x :=
  basis_iff check_46095584ded9_8 x
example : tests check_46095584ded9_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
