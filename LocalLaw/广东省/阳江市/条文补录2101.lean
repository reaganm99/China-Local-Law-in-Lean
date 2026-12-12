import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第二十七条（节选）　新建社会投资简易低风险工程建设项目的建设单位可以同步申请竣工联合验收和不动产登记，一次性获取联合验收意见书和不动产权证。
许可条件与完整事项
-/
def check_04431e27f7f3_27 : Rule := ⟨.may, none, some "新建社会投资简易低风险工程建设项目的建设单位", .none, "同步申请竣工联合验收和不动产登记，一次性获取联合验收意见书和不动产权证"⟩
theorem rule_04431e27f7f3_27 (e : Evidence) :
    review check_04431e27f7f3_27 e = .allowed ↔ established check_04431e27f7f3_27 e :=
  established_iff check_04431e27f7f3_27 e
example : tests check_04431e27f7f3_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第十二条（节选）　村民委员会可以根据村民自治原则，通过村民会议决定聘请保洁员负责本村的保洁工作，就保洁区域、分类收集和作业要求等内容与保洁员签订协议。
许可条件与依据
-/
def check_aa080c3b1eb4_12 : Rule := ⟨.may, none, some "村民委员会", .basis "根据村民自治原则", "通过村民会议决定聘请保洁员负责本村的保洁工作，就保洁区域、分类收集和作业要求等内容与保洁员签订协议"⟩
theorem rule_aa080c3b1eb4_12 (e : Evidence) :
    review check_aa080c3b1eb4_12 e = .allowed ↔ established check_aa080c3b1eb4_12 e :=
  established_iff check_aa080c3b1eb4_12 e
example : tests check_aa080c3b1eb4_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第二十二条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_39c4f781ddd1_22 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_39c4f781ddd1_22 (e : Evidence) :
    review check_39c4f781ddd1_22 e = .allowed ↔ established check_39c4f781ddd1_22 e :=
  established_iff check_39c4f781ddd1_22 e
example : tests check_39c4f781ddd1_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第四十八条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_39c4f781ddd1_48 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_39c4f781ddd1_48 (e : Evidence) :
    review check_39c4f781ddd1_48 e = .allowed ↔ established check_39c4f781ddd1_48 e :=
  established_iff check_39c4f781ddd1_48 e
example : tests check_39c4f781ddd1_48 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第六十四条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会和各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_39c4f781ddd1_64 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会和各县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_39c4f781ddd1_64 (e : Evidence) :
    review check_39c4f781ddd1_64 e = .allowed ↔ established check_39c4f781ddd1_64 e :=
  established_iff check_39c4f781ddd1_64 e
example : tests check_39c4f781ddd1_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第七条（节选）　市人民政府可以根据特定区域环境保护和大气污染防治的需要划定扬尘污染防治重点区域，加强对城市建成区等人口密集区域的扬尘污染防治管理。
许可条件与完整事项
-/
def check_d72094e7abe1_7 : Rule := ⟨.may, none, some "市人民政府", .none, "根据特定区域环境保护和大气污染防治的需要划定扬尘污染防治重点区域，加强对城市建成区等人口密集区域的扬尘污染防治管理"⟩
theorem rule_d72094e7abe1_7 (e : Evidence) :
    review check_d72094e7abe1_7 e = .allowed ↔ established check_d72094e7abe1_7 e :=
  established_iff check_d72094e7abe1_7 e
example : tests check_d72094e7abe1_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第三十一条（节选）　市人民政府可以根据实际情况，适时依法申请变更春砂仁地理标志产品产地范围。
许可条件与依据
-/
def check_d2e7cee29fa4_31 : Rule := ⟨.may, none, some "市人民政府", .basis "根据实际情况", "适时依法申请变更春砂仁地理标志产品产地范围"⟩
theorem rule_d2e7cee29fa4_31 (e : Evidence) :
    review check_d2e7cee29fa4_31 e = .allowed ↔ established check_d2e7cee29fa4_31 e :=
  established_iff check_d2e7cee29fa4_31 e
example : tests check_d2e7cee29fa4_31 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
