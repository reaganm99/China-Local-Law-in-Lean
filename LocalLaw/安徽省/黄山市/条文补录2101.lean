import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第三十二条（节选）　市、县两级人民代表大会常务委员会可以采取听取专项工作报告、开展执法检查、专题询问、质询、作出决议决定等方式，督促同级人民政府以及有关部门依法履职，推动营商环境不断优化。
许可条件与方式
-/
def check_8c9207a71c16_32 : Rule := ⟨.may, none, some "市、县两级人民代表大会常务委员会", .method "采取听取专项工作报告、开展执法检查、专题询问、质询、作出决议决定等方式", "督促同级人民政府以及有关部门依法履职，推动营商环境不断优化"⟩
theorem rule_8c9207a71c16_32 (e : Evidence) :
    review check_8c9207a71c16_32 e = .allowed ↔ established check_8c9207a71c16_32 e :=
  established_iff check_8c9207a71c16_32 e
example : tests check_8c9207a71c16_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第十一条（节选）　保护责任人承担维修费用确有困难的，可以提出申请，经所在地县（区）文物主管部门审核，报本级人民政府批准后，从古建筑保护专项资金中给予适当补助。
许可条件与完整事项
-/
def check_3fbcb742542d_11 : Rule := ⟨.may, some "保护责任人承担维修费用确有困难的", none, .none, "提出申请，经所在地县（区）文物主管部门审核，报本级人民政府批准后，从古建筑保护专项资金中给予适当补助"⟩
theorem rule_3fbcb742542d_11 (e : Evidence) :
    review check_3fbcb742542d_11 e = .allowed ↔ established check_3fbcb742542d_11 e :=
  established_iff check_3fbcb742542d_11 e
example : tests check_3fbcb742542d_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第十条（节选）　公民、法人和其他组织可以依法收藏徽州文书档案，其收藏的徽州文书档案的合法权利受法律保护。
许可条件与完整事项
-/
def check_29a86f92f04e_10 : Rule := ⟨.may, none, some "公民、法人和其他组织", .none, "依法收藏徽州文书档案，其收藏的徽州文书档案的合法权利受法律保护"⟩
theorem rule_29a86f92f04e_10 (e : Evidence) :
    review check_29a86f92f04e_10 e = .allowed ↔ established check_29a86f92f04e_10 e :=
  established_iff check_29a86f92f04e_10 e
example : tests check_29a86f92f04e_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
