import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第七条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出制定地方性法规的建议和意见。
主体许可行为
-/
def check_661ebb005e7d_7 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出制定地方性法规的建议和意见"⟩
theorem rule_661ebb005e7d_7 (x : Request) :
    basis check_661ebb005e7d_7 x = .allowed ↔ established check_661ebb005e7d_7 x :=
  basis_iff check_661ebb005e7d_7 x
example : tests check_661ebb005e7d_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第二十八条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_661ebb005e7d_28 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_661ebb005e7d_28 (x : Request) :
    basis check_661ebb005e7d_28 x = .allowed ↔ established check_661ebb005e7d_28 x :=
  basis_iff check_661ebb005e7d_28 x
example : tests check_661ebb005e7d_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第四十四条（节选）　市人民政府、市中级人民法院、市人民检察院、专门委员会以及下级人民代表大会常务委员会可以向常务委员会提出法规解释要求。
主体许可行为
-/
def check_661ebb005e7d_44 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、专门委员会以及下级人民代表大会常务委员会", "向常务委员会提出法规解释要求"⟩
theorem rule_661ebb005e7d_44 (x : Request) :
    basis check_661ebb005e7d_44 x = .allowed ↔ established check_661ebb005e7d_44 x :=
  basis_iff check_661ebb005e7d_44 x
example : tests check_661ebb005e7d_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第三十六条（节选）　物业服务人可以委托专业性服务组织或者其他第三人承担特种设备管理和养护、清洁卫生、园林绿化、工程施工等专项服务事项。
主体许可行为
-/
def check_e2d60c21cc54_36 : Rule := ⟨.may, none, some "物业服务人", "委托专业性服务组织或者其他第三人承担特种设备管理和养护、清洁卫生、园林绿化、工程施工等专项服务事项"⟩
theorem rule_e2d60c21cc54_36 (x : Request) :
    basis check_e2d60c21cc54_36 x = .allowed ↔ established check_e2d60c21cc54_36 x :=
  basis_iff check_e2d60c21cc54_36 x
example : tests check_e2d60c21cc54_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
