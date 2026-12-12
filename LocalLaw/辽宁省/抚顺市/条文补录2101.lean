import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第三十条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_b5313527971d_30 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_b5313527971d_30 (e : Evidence) :
    review check_b5313527971d_30 e = .allowed ↔ established check_b5313527971d_30 e :=
  established_iff check_b5313527971d_30 e
example : tests check_b5313527971d_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第十三条（节选）　市人民政府可以采用多种形式筹集城市公共供水工程建设资金，鼓励供水工程建设投资多元化。
许可条件与完整事项
-/
def check_80292d0d0b18_13 : Rule := ⟨.may, none, some "市人民政府", .none, "采用多种形式筹集城市公共供水工程建设资金，鼓励供水工程建设投资多元化"⟩
theorem rule_80292d0d0b18_13 (e : Evidence) :
    review check_80292d0d0b18_13 e = .allowed ↔ established check_80292d0d0b18_13 e :=
  established_iff check_80292d0d0b18_13 e
example : tests check_80292d0d0b18_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第十九条（节选）　县（区）民政部门、乡（镇）人民政府和街道办事处可以通过政府购买服务、组织志愿服务等方式，定期对高龄、空巢、独居、残疾、失能、失智、计划生育特殊家庭等老年人进行探访，提供关爱服务。
许可条件与方式
-/
def check_2adb98857260_19 : Rule := ⟨.may, none, some "县（区）民政部门、乡（镇）人民政府和街道办事处", .method "通过政府购买服务、组织志愿服务等方式", "定期对高龄、空巢、独居、残疾、失能、失智、计划生育特殊家庭等老年人进行探访，提供关爱服务"⟩
theorem rule_2adb98857260_19 (e : Evidence) :
    review check_2adb98857260_19 e = .allowed ↔ established check_2adb98857260_19 e :=
  established_iff check_2adb98857260_19 e
example : tests check_2adb98857260_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第十一条（节选）　市、县排水主管部门可以将新建和既有的排水设施，委托给专门机构进行运营、管理和维护。
许可条件与完整事项
-/
def check_dab99ad0a425_11 : Rule := ⟨.may, none, some "市、县排水主管部门", .none, "将新建和既有的排水设施，委托给专门机构进行运营、管理和维护"⟩
theorem rule_dab99ad0a425_11 (e : Evidence) :
    review check_dab99ad0a425_11 e = .allowed ↔ established check_dab99ad0a425_11 e :=
  established_iff check_dab99ad0a425_11 e
example : tests check_dab99ad0a425_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第十六条（节选）　业主可以以幢、单元为单位，共同决定本单位范围内的物业管理事项，事项范围和决定程序由业主大会议事规则规定。
许可条件与完整事项
-/
def check_59f22f234ef8_16 : Rule := ⟨.may, none, some "业主", .none, "以幢、单元为单位，共同决定本单位范围内的物业管理事项，事项范围和决定程序由业主大会议事规则规定"⟩
theorem rule_59f22f234ef8_16 (e : Evidence) :
    review check_59f22f234ef8_16 e = .allowed ↔ established check_59f22f234ef8_16 e :=
  established_iff check_59f22f234ef8_16 e
example : tests check_59f22f234ef8_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第五十四条（节选）　业主、物业服务人、建设单位和有关部门可以委托物业服务评估监理机构，就物业服务质量、服务费用和物业共用部分管理状况等进行评估和监理。
许可条件与完整事项
-/
def check_59f22f234ef8_54 : Rule := ⟨.may, none, some "业主、物业服务人、建设单位和有关部门", .none, "委托物业服务评估监理机构，就物业服务质量、服务费用和物业共用部分管理状况等进行评估和监理"⟩
theorem rule_59f22f234ef8_54 (e : Evidence) :
    review check_59f22f234ef8_54 e = .allowed ↔ established check_59f22f234ef8_54 e :=
  established_iff check_59f22f234ef8_54 e
example : tests check_59f22f234ef8_54 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第五十六条（节选）　尚不具备引入专业物业服务条件的，业主可以在居（村）民委员会的指导下，实行住宅区自我管理、自我服务，并承担相应的费用。
许可条件与完整事项
-/
def check_59f22f234ef8_56 : Rule := ⟨.may, some "尚不具备引入专业物业服务条件的", some "业主", .none, "在居（村）民委员会的指导下，实行住宅区自我管理、自我服务，并承担相应的费用"⟩
theorem rule_59f22f234ef8_56 (e : Evidence) :
    review check_59f22f234ef8_56 e = .allowed ↔ established check_59f22f234ef8_56 e :=
  established_iff check_59f22f234ef8_56 e
example : tests check_59f22f234ef8_56 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第二十二条（节选）　节能检验测试单位在从事节能检验测试时，可以收取测试费，收费标准、范围按照省物价主管部门的规定执行。
许可条件与完整事项
-/
def check_8cf206011961_22 : Rule := ⟨.may, some "节能检验测试单位在从事节能检验测试时", none, .none, "收取测试费，收费标准、范围按照省物价主管部门的规定执行"⟩
theorem rule_8cf206011961_22 (e : Evidence) :
    review check_8cf206011961_22 e = .allowed ↔ established check_8cf206011961_22 e :=
  established_iff check_8cf206011961_22 e
example : tests check_8cf206011961_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
