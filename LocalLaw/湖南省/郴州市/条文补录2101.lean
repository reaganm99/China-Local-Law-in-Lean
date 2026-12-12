import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第二十四条（节选）　根据需要，可以要求有关机关、组织派人说明情况。
许可条件与完整事项
-/
def check_a4f0c10d137c_24 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派人说明情况"⟩
theorem rule_a4f0c10d137c_24 (e : Evidence) :
    review check_a4f0c10d137c_24 e = .allowed ↔ established check_a4f0c10d137c_24 e :=
  established_iff check_a4f0c10d137c_24 e
example : tests check_a4f0c10d137c_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第三十六条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_a4f0c10d137c_36 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及各县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_a4f0c10d137c_36 (e : Evidence) :
    review check_a4f0c10d137c_36 e = .allowed ↔ established check_a4f0c10d137c_36 e :=
  established_iff check_a4f0c10d137c_36 e
example : tests check_a4f0c10d137c_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第三十三条（节选）　经自愿协商一致，农村集体经济组织可以依法通过以新宅基地置换原宅基地、宅基地互换、合作入股、租赁等方式，在保护好历史建筑的前提下实行统一利用。
许可条件与完整事项
-/
def check_4b5aa0d8d87f_33 : Rule := ⟨.may, some "经自愿协商一致", some "农村集体经济组织", .none, "依法通过以新宅基地置换原宅基地、宅基地互换、合作入股、租赁等方式，在保护好历史建筑的前提下实行统一利用"⟩
theorem rule_4b5aa0d8d87f_33 (e : Evidence) :
    review check_4b5aa0d8d87f_33 e = .allowed ↔ established check_4b5aa0d8d87f_33 e :=
  established_iff check_4b5aa0d8d87f_33 e
example : tests check_4b5aa0d8d87f_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关单位可以通过购买服务、招募志愿者等方式，组建社会文明促进队伍，协助做好文明行为的宣传、引导和不文明行为的劝阻、制止等工作。
许可条件与方式
-/
def check_d2315485ce1c_25 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其有关单位", .method "通过购买服务、招募志愿者等方式", "组建社会文明促进队伍，协助做好文明行为的宣传、引导和不文明行为的劝阻、制止等工作"⟩
theorem rule_d2315485ce1c_25 (e : Evidence) :
    review check_d2315485ce1c_25 e = .allowed ↔ established check_d2315485ce1c_25 e :=
  established_iff check_d2315485ce1c_25 e
example : tests check_d2315485ce1c_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
