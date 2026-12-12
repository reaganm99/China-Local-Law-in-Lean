import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第十六条（节选）　市、旗区人民政府应当按照属地管理、分级负责、全面覆盖、责任到人的原则，建立和完善市、旗区、苏木乡镇、嘎查村多层管理的网格化生态环境监管制度，
依明示要求办理
-/
def check_b092dfed780c_16 : Rule := ⟨"市、旗区人民政府", .instruction, "按照属地管理、分级负责、全面覆盖、责任到人的原则", "建立和完善市、旗区、苏木乡镇、嘎查村多层管理的网格化生态环境监管制度"⟩
theorem rule_b092dfed780c_16 (e : Evidence) :
    review check_b092dfed780c_16 e = .missing ↔ gap check_b092dfed780c_16 e :=
  gap_iff check_b092dfed780c_16 e
example : tests check_b092dfed780c_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第十九条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当按照国家规定，设置大气污染物排放口及其标志。
依明示要求办理
-/
def check_b092dfed780c_19 : Rule := ⟨"向大气排放污染物的企业事业单位和其他生产经营者，", .instruction, "按照国家规定", "设置大气污染物排放口及其标志"⟩
theorem rule_b092dfed780c_19 (e : Evidence) :
    review check_b092dfed780c_19 e = .missing ↔ gap check_b092dfed780c_19 e :=
  gap_iff check_b092dfed780c_19 e
example : tests check_b092dfed780c_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第七条（节选）　机关、团体、企业、事业等单位，应当结合本单位职责和工作特点，积极开展消防宣传教育，
结合特定情况办理
-/
def check_15495d608bd7_7 : Rule := ⟨"机关、团体、企业、事业等单位，", .consider, "结合本单位职责和工作特点", "积极开展消防宣传教育"⟩
theorem rule_15495d608bd7_7 (e : Evidence) :
    review check_15495d608bd7_7 e = .missing ↔ gap check_15495d608bd7_7 e :=
  gap_iff check_15495d608bd7_7 e
example : tests check_15495d608bd7_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第八条（节选）　平安建设组织协调机构应当根据工作需要，制定平安建设年度工作目标。
根据实际情况办理
-/
def check_3d709e33ad1e_8 : Rule := ⟨"平安建设组织协调机构", .circumstance, "根据工作需要", "制定平安建设年度工作目标"⟩
theorem rule_3d709e33ad1e_8 (e : Evidence) :
    review check_3d709e33ad1e_8 e = .missing ↔ gap check_3d709e33ad1e_8 e :=
  gap_iff check_3d709e33ad1e_8 e
example : tests check_3d709e33ad1e_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第十一条（节选）　市、旗区人民政府应当按照防沙治沙规划，组织有关部门、单位和个人，
依明示要求办理
-/
def check_d1405020d9d6_11 : Rule := ⟨"市、旗区人民政府", .instruction, "按照防沙治沙规划", "组织有关部门、单位和个人"⟩
theorem rule_d1405020d9d6_11 (e : Evidence) :
    review check_d1405020d9d6_11 e = .missing ↔ gap check_d1405020d9d6_11 e :=
  gap_iff check_d1405020d9d6_11 e
example : tests check_d1405020d9d6_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第六条（节选）　市、旗区有关部门、人民团体和具有管理公共事务职能的组织应当按照各自职责，共同做好文明行为促进工作。
依明示要求办理
-/
def check_23258f84f155_6 : Rule := ⟨"市、旗区有关部门、人民团体和具有管理公共事务职能的组织", .instruction, "按照各自职责", "共同做好文明行为促进工作"⟩
theorem rule_23258f84f155_6 (e : Evidence) :
    review check_23258f84f155_6 e = .missing ↔ gap check_23258f84f155_6 e :=
  gap_iff check_23258f84f155_6 e
example : tests check_23258f84f155_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第十九条（节选）　智能网联汽车基础设施产权所有人、管理人应当按照有关技术规范和标准，及时开展维护保养和升级改造，
依明示要求办理
-/
def check_f34818534d4b_19 : Rule := ⟨"智能网联汽车基础设施产权所有人、管理人", .instruction, "按照有关技术规范和标准", "及时开展维护保养和升级改造"⟩
theorem rule_f34818534d4b_19 (e : Evidence) :
    review check_f34818534d4b_19 e = .missing ↔ gap check_f34818534d4b_19 e :=
  gap_iff check_f34818534d4b_19 e
example : tests check_f34818534d4b_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第三十七条（节选）　智能网联汽车以及功能型无人车的应用主体应当按照数据安全相关法律、法规要求，建立健全数据安全管理制度，
依明示要求办理
-/
def check_f34818534d4b_37 : Rule := ⟨"智能网联汽车以及功能型无人车的应用主体", .instruction, "按照数据安全相关法律、法规要求", "建立健全数据安全管理制度"⟩
theorem rule_f34818534d4b_37 (e : Evidence) :
    review check_f34818534d4b_37 e = .missing ↔ gap check_f34818534d4b_37 e :=
  gap_iff check_f34818534d4b_37 e
example : tests check_f34818534d4b_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第三十条（节选）　市、旗区人民政府应当按不同的水质标准和防护要求，提出集中式饮用水水源保护区划定方案，
依明示要求办理
-/
def check_acf0f3999ed2_30 : Rule := ⟨"市、旗区人民政府", .instruction, "按不同的水质标准和防护要求", "提出集中式饮用水水源保护区划定方案"⟩
theorem rule_acf0f3999ed2_30 (e : Evidence) :
    review check_acf0f3999ed2_30 e = .missing ↔ gap check_acf0f3999ed2_30 e :=
  gap_iff check_acf0f3999ed2_30 e
example : tests check_acf0f3999ed2_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第十五条（节选）　石油、天然气开采企业应当根据油气资源赋存状况、生态环境特征等条件，科学合理确定开发方案。
根据实际情况办理
-/
def check_4a2dd4f781f3_15 : Rule := ⟨"石油、天然气开采企业", .circumstance, "根据油气资源赋存状况、生态环境特征等条件", "科学合理确定开发方案"⟩
theorem rule_4a2dd4f781f3_15 (e : Evidence) :
    review check_4a2dd4f781f3_15 e = .missing ↔ gap check_4a2dd4f781f3_15 e :=
  gap_iff check_4a2dd4f781f3_15 e
example : tests check_4a2dd4f781f3_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
