import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第五十条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出法规解释要求。
许可条件与完整事项
-/
def check_b974e8d83f89_50 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会书面提出法规解释要求"⟩
theorem rule_b974e8d83f89_50 (e : Evidence) :
    review check_b974e8d83f89_50 e = .allowed ↔ established check_b974e8d83f89_50 e :=
  established_iff check_b974e8d83f89_50 e
example : tests check_b974e8d83f89_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第六十一条（节选）　法制委员会与有关专门委员会、常务委员会有关工作机构可以召开联合审查会议，听取市人民政府有关情况说明；
许可条件与完整事项
-/
def check_b974e8d83f89_61 : Rule := ⟨.may, none, some "法制委员会与有关专门委员会、常务委员会有关工作机构", .none, "召开联合审查会议，听取市人民政府有关情况说明"⟩
theorem rule_b974e8d83f89_61 (e : Evidence) :
    review check_b974e8d83f89_61 e = .allowed ↔ established check_b974e8d83f89_61 e :=
  established_iff check_b974e8d83f89_61 e
example : tests check_b974e8d83f89_61 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第六十八条（节选）　常务委员会可以根据需要，组织对相关法规开展执法检查，了解法规的执行情况，提出完善法规的意见。
许可条件与完整事项
-/
def check_b974e8d83f89_68 : Rule := ⟨.may, none, some "常务委员会", .none, "根据需要，组织对相关法规开展执法检查，了解法规的执行情况，提出完善法规的意见"⟩
theorem rule_b974e8d83f89_68 (e : Evidence) :
    review check_b974e8d83f89_68 e = .allowed ↔ established check_b974e8d83f89_68 e :=
  established_iff check_b974e8d83f89_68 e
example : tests check_b974e8d83f89_68 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第三十五条（节选）　符合条件的港澳台地区人员可以申报非物质文化遗产代表性项目的代表性传承人，享受与本市非物质文化遗产代表性项目的代表性传承人同等的待遇。
许可条件与完整事项
-/
def check_c731c0733e39_35 : Rule := ⟨.may, none, some "符合条件的港澳台地区人员", .none, "申报非物质文化遗产代表性项目的代表性传承人，享受与本市非物质文化遗产代表性项目的代表性传承人同等的待遇"⟩
theorem rule_c731c0733e39_35 (e : Evidence) :
    review check_c731c0733e39_35 e = .allowed ↔ established check_c731c0733e39_35 e :=
  established_iff check_c731c0733e39_35 e
example : tests check_c731c0733e39_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第四十一条（节选）　市、县（市、区）人民代表大会常务委员会可以与周边市、县（市、区）人民代表大会常务委员会，通过组织代表联合调研、视察、执法检查等方式，加强对暴雨灾害预警与响应工作的监督。
许可条件与完整事项
-/
def check_26d719a891ec_41 : Rule := ⟨.may, none, some "市、县（市、区）人民代表大会常务委员会", .none, "与周边市、县（市、区）人民代表大会常务委员会，通过组织代表联合调研、视察、执法检查等方式，加强对暴雨灾害预警与响应工作的监督"⟩
theorem rule_26d719a891ec_41 (e : Evidence) :
    review check_26d719a891ec_41 e = .allowed ↔ established check_26d719a891ec_41 e :=
  established_iff check_26d719a891ec_41 e
example : tests check_26d719a891ec_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
