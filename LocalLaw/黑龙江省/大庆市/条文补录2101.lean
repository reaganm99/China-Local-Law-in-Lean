import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第六十三条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和常务委员会法制工作机构的有关人员列席会议，发表意见。
许可条件与完整事项
-/
def check_11d725c005da_63 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和常务委员会法制工作机构的有关人员列席会议，发表意见"⟩
theorem rule_11d725c005da_63 (e : Evidence) :
    review check_11d725c005da_63 e = .allowed ↔ established check_11d725c005da_63 e :=
  established_iff check_11d725c005da_63 e
example : tests check_11d725c005da_63 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第九十七条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_11d725c005da_97 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_11d725c005da_97 (e : Evidence) :
    review check_11d725c005da_97 e = .allowed ↔ established check_11d725c005da_97 e :=
  established_iff check_11d725c005da_97 e
example : tests check_11d725c005da_97 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第三十四条（节选）　市、县（区）人民政府可以探索设立数据产业领域的投资基金，支持金融机构创新数据有关的金融产品和金融服务，引导数据企业进入多层次资本市场进行融资，拓宽融资渠道。
许可条件与完整事项
-/
def check_b7eb3b047e78_34 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "探索设立数据产业领域的投资基金，支持金融机构创新数据有关的金融产品和金融服务，引导数据企业进入多层次资本市场进行融资，拓宽融资渠道"⟩
theorem rule_b7eb3b047e78_34 (e : Evidence) :
    review check_b7eb3b047e78_34 e = .allowed ↔ established check_b7eb3b047e78_34 e :=
  established_iff check_b7eb3b047e78_34 e
example : tests check_b7eb3b047e78_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第十一条（节选）　县（区）人民政府可以根据实际情况，调整经营时间；
许可条件与依据
-/
def check_c74c73cc40bd_11 : Rule := ⟨.may, none, some "县（区）人民政府", .basis "根据实际情况", "调整经营时间"⟩
theorem rule_c74c73cc40bd_11 (e : Evidence) :
    review check_c74c73cc40bd_11 e = .allowed ↔ established check_c74c73cc40bd_11 e :=
  established_iff check_c74c73cc40bd_11 e
example : tests check_c74c73cc40bd_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
