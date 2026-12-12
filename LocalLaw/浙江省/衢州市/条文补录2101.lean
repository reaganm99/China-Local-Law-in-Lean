import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第二十七条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_d830d133f043_27 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_d830d133f043_27 (e : Evidence) :
    review check_d830d133f043_27 e = .allowed ↔ established check_d830d133f043_27 e :=
  established_iff check_d830d133f043_27 e
example : tests check_d830d133f043_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前，可以将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见。
许可条件与完整事项
-/
def check_d830d133f043_43 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前", none, .none, "将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_d830d133f043_43 (e : Evidence) :
    review check_d830d133f043_43 e = .allowed ↔ established check_d830d133f043_43 e :=
  established_iff check_d830d133f043_43 e
example : tests check_d830d133f043_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第九条（节选）　市、县（市、区）人民政府可以根据本地产业发展需求，与高等学校、科研机构、企业等开展合作，在本行政区域内利用财政性资金设立科创平台。
许可条件与依据
-/
def check_0cd8da420cc0_9 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .basis "根据本地产业发展需求", "与高等学校、科研机构、企业等开展合作，在本行政区域内利用财政性资金设立科创平台"⟩
theorem rule_0cd8da420cc0_9 (e : Evidence) :
    review check_0cd8da420cc0_9 e = .allowed ↔ established check_0cd8da420cc0_9 e :=
  established_iff check_0cd8da420cc0_9 e
example : tests check_0cd8da420cc0_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
