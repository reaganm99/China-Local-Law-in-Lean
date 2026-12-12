import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第四条（节选）　市、县级人民政府可以根据需要，组织有关部门建立养犬管理协调机制，协调解决养犬管理中的重要问题。
许可条件与完整事项
-/
def check_3d12b3eb342e_4 : Rule := ⟨.may, none, some "市、县级人民政府", .none, "根据需要，组织有关部门建立养犬管理协调机制，协调解决养犬管理中的重要问题"⟩
theorem rule_3d12b3eb342e_4 (e : Evidence) :
    review check_3d12b3eb342e_4 e = .allowed ↔ established check_3d12b3eb342e_4 e :=
  established_iff check_3d12b3eb342e_4 e
example : tests check_3d12b3eb342e_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第十条（节选）　居（村）民委员会可以根据实际需要，依据法律和国家政策规定设立各委员会。
许可条件与依据
-/
def check_81363e7a7b78_10 : Rule := ⟨.may, none, some "居（村）民委员会", .basis "根据实际需要", "依据法律和国家政策规定设立各委员会"⟩
theorem rule_81363e7a7b78_10 (e : Evidence) :
    review check_81363e7a7b78_10 e = .allowed ↔ established check_81363e7a7b78_10 e :=
  established_iff check_81363e7a7b78_10 e
example : tests check_81363e7a7b78_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第二十七条（节选）　因意外事件或不可抗力等原因致使树木发生危及管线、交通、人身和建筑物等安全的紧急情况时，有关单位和个人可以先行修剪、扶正或砍伐，并同时向城市绿化行政主管部门和绿地管理单位报告。
许可条件与完整事项
-/
def check_d5bbabc1c327_27 : Rule := ⟨.may, some "因意外事件或不可抗力等原因致使树木发生危及管线、交通、人身和建筑物等安全的紧急情况时", some "有关单位和个人", .none, "先行修剪、扶正或砍伐，并同时向城市绿化行政主管部门和绿地管理单位报告"⟩
theorem rule_d5bbabc1c327_27 (e : Evidence) :
    review check_d5bbabc1c327_27 e = .allowed ↔ established check_d5bbabc1c327_27 e :=
  established_iff check_d5bbabc1c327_27 e
example : tests check_d5bbabc1c327_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
原文节选
第七条（节选）　市人民代表大会常务委员会可以与毗邻市人民代表大会常务委员会协同开展执法检查、视察、专题调研等活动，加强对涉及辽河流域水环境保护法律法规、政策措施实施情况的监督。
许可条件与完整事项
-/
def check_a357b84ef0d0_7 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "与毗邻市人民代表大会常务委员会协同开展执法检查、视察、专题调研等活动，加强对涉及辽河流域水环境保护法律法规、政策措施实施情况的监督"⟩
theorem rule_a357b84ef0d0_7 (e : Evidence) :
    review check_a357b84ef0d0_7 e = .allowed ↔ established check_a357b84ef0d0_7 e :=
  established_iff check_a357b84ef0d0_7 e
example : tests check_a357b84ef0d0_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
