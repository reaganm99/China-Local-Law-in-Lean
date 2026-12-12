import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第三十八条（节选）　各级人民政府可以聘请社会监督员，对河（湖）长及有关部门履行河道和水库监管职责情况进行监督和评价。
许可条件与完整事项
-/
def check_2d43a677dec4_38 : Rule := ⟨.may, none, some "各级人民政府", .none, "聘请社会监督员，对河（湖）长及有关部门履行河道和水库监管职责情况进行监督和评价"⟩
theorem rule_2d43a677dec4_38 (e : Evidence) :
    review check_2d43a677dec4_38 e = .allowed ↔ established check_2d43a677dec4_38 e :=
  established_iff check_2d43a677dec4_38 e
example : tests check_2d43a677dec4_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第八条（节选）　县级人民政府可以在市人民政府的领导下，根据生活垃圾跨区域处理量与有关的同级人民政府协商，收取生活垃圾处理环境补偿费用，主要用于弥补生活垃圾处理费用不足和处理设施周边区域环境治理。
许可条件与完整事项
-/
def check_1f51a4a674b7_8 : Rule := ⟨.may, none, some "县级人民政府", .none, "在市人民政府的领导下，根据生活垃圾跨区域处理量与有关的同级人民政府协商，收取生活垃圾处理环境补偿费用，主要用于弥补生活垃圾处理费用不足和处理设施周边区域环境治理"⟩
theorem rule_1f51a4a674b7_8 (e : Evidence) :
    review check_1f51a4a674b7_8 e = .allowed ↔ established check_1f51a4a674b7_8 e :=
  established_iff check_1f51a4a674b7_8 e
example : tests check_1f51a4a674b7_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
