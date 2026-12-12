import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第三十六条（节选）　市、县（市、区）人民代表大会常务委员会可以通过听取和审议专项工作报告、执法检查、规范性文件备案审查、专题询问、质询、特定问题调查等方式，加强对城市管理综合执法工作的监督。
许可条件与方式
-/
def check_510eb21a9bfa_36 : Rule := ⟨.may, none, some "市、县（市、区）人民代表大会常务委员会", .method "通过听取和审议专项工作报告、执法检查、规范性文件备案审查、专题询问、质询、特定问题调查等方式", "加强对城市管理综合执法工作的监督"⟩
theorem rule_510eb21a9bfa_36 (e : Evidence) :
    review check_510eb21a9bfa_36 e = .allowed ↔ established check_510eb21a9bfa_36 e :=
  established_iff check_510eb21a9bfa_36 e
example : tests check_510eb21a9bfa_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第十二条（节选）　根据城乡发展和保护饮用水水源的需要，市、县（市）、区人民政府可以适时调整水功能区划定方案，按照规定报经批准后实施。
许可条件与完整事项
-/
def check_041fa2996583_12 : Rule := ⟨.may, some "根据城乡发展和保护饮用水水源的需要", some "市、县（市）、区人民政府", .none, "适时调整水功能区划定方案，按照规定报经批准后实施"⟩
theorem rule_041fa2996583_12 (e : Evidence) :
    review check_041fa2996583_12 e = .allowed ↔ established check_041fa2996583_12 e :=
  established_iff check_041fa2996583_12 e
example : tests check_041fa2996583_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第二十七条（节选）　有关主管部门和监督管理机构依法进行监督检查时，可以调阅有关资料，依法查封、扣押相关证据，约见单位负责人和相关人员。
许可条件与完整事项
-/
def check_041fa2996583_27 : Rule := ⟨.may, some "有关主管部门和监督管理机构依法进行监督检查时", none, .none, "调阅有关资料，依法查封、扣押相关证据，约见单位负责人和相关人员"⟩
theorem rule_041fa2996583_27 (e : Evidence) :
    review check_041fa2996583_27 e = .allowed ↔ established check_041fa2996583_27 e :=
  established_iff check_041fa2996583_27 e
example : tests check_041fa2996583_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
