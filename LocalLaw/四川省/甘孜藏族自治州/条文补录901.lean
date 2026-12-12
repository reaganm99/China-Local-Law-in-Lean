import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第八条（节选）　国家机关、社会组织、企业事业单位以及公民可以向自治州人民代表大会常务委员会提出制定、修改或者废止法规的建议。
主体许可行为
-/
def check_a74a7de74706_8 : Rule := ⟨.may, none, some "国家机关、社会组织、企业事业单位以及公民", "向自治州人民代表大会常务委员会提出制定、修改或者废止法规的建议"⟩
theorem rule_a74a7de74706_8 (x : Request) :
    basis check_a74a7de74706_8 x = .allowed ↔ established check_a74a7de74706_8 x :=
  basis_iff check_a74a7de74706_8 x
example : tests check_a74a7de74706_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第四十四条（节选）　自治州人民代表大会常务委员会可以选取高等院校、科研院所等建立立法协作基地。
主体许可行为
-/
def check_a74a7de74706_44 : Rule := ⟨.may, none, some "自治州人民代表大会常务委员会", "选取高等院校、科研院所等建立立法协作基地"⟩
theorem rule_a74a7de74706_44 (x : Request) :
    basis check_a74a7de74706_44 x = .allowed ↔ established check_a74a7de74706_44 x :=
  basis_iff check_a74a7de74706_44 x
example : tests check_a74a7de74706_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第二十条（节选）　县（市）人民政府水行政主管部门可以委托具备水利工程建设监理相应资质的监理单位对河道采砂活动实施监督管理。
主体许可行为
-/
def check_6a4b5f84a57c_20 : Rule := ⟨.may, none, some "县（市）人民政府水行政主管部门", "委托具备水利工程建设监理相应资质的监理单位对河道采砂活动实施监督管理"⟩
theorem rule_6a4b5f84a57c_20 (x : Request) :
    basis check_6a4b5f84a57c_20 x = .allowed ↔ established check_6a4b5f84a57c_20 x :=
  basis_iff check_6a4b5f84a57c_20 x
example : tests check_6a4b5f84a57c_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
