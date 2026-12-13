import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第三十八条（节选）　县级以上人民政府农业农村主管部门根据需要，可以在乡镇、农产品生产基地、农产品批发市场、农产品生产经营企业和设施农业集中区设立农产品质量安全临时监测点。
许可条件与完整事项
-/
def check_06422e514f3a_38 : Rule := ⟨.may, some "县级以上人民政府农业农村主管部门根据需要", none, .none, "在乡镇、农产品生产基地、农产品批发市场、农产品生产经营企业和设施农业集中区设立农产品质量安全临时监测点"⟩
theorem rule_06422e514f3a_38 (e : Evidence) :
    review check_06422e514f3a_38 e = .allowed ↔ established check_06422e514f3a_38 e :=
  established_iff check_06422e514f3a_38 e
example : tests check_06422e514f3a_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第十八条（节选）　对符合听证条件的，有权要求听证。
行使条件与完整事项
-/
def check_19302e142b0f_18 : Rule := ⟨.right, some "对符合听证条件的", none, .none, "要求听证"⟩
theorem rule_19302e142b0f_18 (e : Evidence) :
    review check_19302e142b0f_18 e = .entitled ↔ established check_19302e142b0f_18 e :=
  established_iff check_19302e142b0f_18 e
example : tests check_19302e142b0f_18 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
