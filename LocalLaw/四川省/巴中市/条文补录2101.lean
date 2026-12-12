import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第六十六条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以根据具体情况，适时向基层立法联系点反馈立法建议意见采纳情况。
许可条件与依据
-/
def check_a86a5b2b49ea_66 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", .basis "根据具体情况", "适时向基层立法联系点反馈立法建议意见采纳情况"⟩
theorem rule_a86a5b2b49ea_66 (e : Evidence) :
    review check_a86a5b2b49ea_66 e = .allowed ↔ established check_a86a5b2b49ea_66 e :=
  established_iff check_a86a5b2b49ea_66 e
example : tests check_a86a5b2b49ea_66 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第十九条（节选）　机关事业单位和企业可以在符合土地利用规划、不改变土地用途性质的前提下，利用已经取得的建设用地建设公共停车场。
许可条件与完整事项
-/
def check_489506208185_19 : Rule := ⟨.may, none, some "机关事业单位和企业", .none, "在符合土地利用规划、不改变土地用途性质的前提下，利用已经取得的建设用地建设公共停车场"⟩
theorem rule_489506208185_19 (e : Evidence) :
    review check_489506208185_19 e = .allowed ↔ established check_489506208185_19 e :=
  established_iff check_489506208185_19 e
example : tests check_489506208185_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
