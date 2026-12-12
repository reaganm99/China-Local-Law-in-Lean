import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位和其他组织、公民可以向常务委员会提出制定、修改或者废止法规的建议。
主体许可行为
-/
def check_c1a3abfdb4f8_6 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业单位和其他组织、公民", "向常务委员会提出制定、修改或者废止法规的建议"⟩
theorem rule_c1a3abfdb4f8_6 (x : Request) :
    basis check_c1a3abfdb4f8_6 x = .allowed ↔ established check_c1a3abfdb4f8_6 x :=
  basis_iff check_c1a3abfdb4f8_6 x
example : tests check_c1a3abfdb4f8_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第五十条（节选）　市人民政府、市中级人民法院、市人民检察院、专门委员会以及各县（区）人民代表大会常务委员会可以向常务委员会提出法规解释的要求。
主体许可行为
-/
def check_c1a3abfdb4f8_50 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、专门委员会以及各县（区）人民代表大会常务委员会", "向常务委员会提出法规解释的要求"⟩
theorem rule_c1a3abfdb4f8_50 (x : Request) :
    basis check_c1a3abfdb4f8_50 x = .allowed ↔ established check_c1a3abfdb4f8_50 x :=
  basis_iff check_c1a3abfdb4f8_50 x
example : tests check_c1a3abfdb4f8_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第八条（节选）　任何单位和个人有权检举和制止破坏红色文化遗址的行为。
主体权利行使
-/
def check_131dc940e8c6_8 : Rule := ⟨.right, none, some "任何单位和个人", "检举和制止破坏红色文化遗址的行为"⟩
theorem rule_131dc940e8c6_8 (x : Request) :
    basis check_131dc940e8c6_8 x = .entitled ↔ established check_131dc940e8c6_8 x :=
  basis_iff check_131dc940e8c6_8 x
example : tests check_131dc940e8c6_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
