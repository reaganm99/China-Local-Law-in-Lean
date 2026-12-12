import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第二十八条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_0bcc604ae9f4_28 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_0bcc604ae9f4_28 (e : Evidence) :
    review check_0bcc604ae9f4_28 e = .allowed ↔ established check_0bcc604ae9f4_28 e :=
  established_iff check_0bcc604ae9f4_28 e
example : tests check_0bcc604ae9f4_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第四十七条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见。
许可条件与完整事项
-/
def check_0bcc604ae9f4_47 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见"⟩
theorem rule_0bcc604ae9f4_47 (e : Evidence) :
    review check_0bcc604ae9f4_47 e = .allowed ↔ established check_0bcc604ae9f4_47 e :=
  established_iff check_0bcc604ae9f4_47 e
example : tests check_0bcc604ae9f4_47 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第六十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、各专门委员会、各县（市）区人民代表大会常务委员会可以向常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_0bcc604ae9f4_63 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、各专门委员会、各县（市）区人民代表大会常务委员会", .none, "向常务委员会提出地方性法规解释的要求"⟩
theorem rule_0bcc604ae9f4_63 (e : Evidence) :
    review check_0bcc604ae9f4_63 e = .allowed ↔ established check_0bcc604ae9f4_63 e :=
  established_iff check_0bcc604ae9f4_63 e
example : tests check_0bcc604ae9f4_63 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第七十九条（节选）　市人民代表大会及常务委员会根据区域协调发展的需要，可以会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规。
许可条件与完整事项
-/
def check_0bcc604ae9f4_79 : Rule := ⟨.may, some "市人民代表大会及常务委员会根据区域协调发展的需要", none, .none, "会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规"⟩
theorem rule_0bcc604ae9f4_79 (e : Evidence) :
    review check_0bcc604ae9f4_79 e = .allowed ↔ established check_0bcc604ae9f4_79 e :=
  established_iff check_0bcc604ae9f4_79 e
example : tests check_0bcc604ae9f4_79 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第三十五条（节选）　各级行政机关、司法机关可以采用案例宣传、提出司法建议等形式，指导民营经济组织规范内部治理，提高风险防范能力。
许可条件与方式
-/
def check_f29c50d73e8b_35 : Rule := ⟨.may, none, some "各级行政机关、司法机关", .method "采用案例宣传、提出司法建议等形式", "指导民营经济组织规范内部治理，提高风险防范能力"⟩
theorem rule_f29c50d73e8b_35 (e : Evidence) :
    review check_f29c50d73e8b_35 e = .allowed ↔ established check_f29c50d73e8b_35 e :=
  established_iff check_f29c50d73e8b_35 e
example : tests check_f29c50d73e8b_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第六十四条（节选）　市民政主管部门可以委托第三方评估机构根据相关标准，定期对养老服务机构的设施设备配置、专业人员配备、运营管理水平、服务质量等进行综合评定，并向社会公布评定结果。
许可条件与完整事项
-/
def check_55da72512b7b_64 : Rule := ⟨.may, none, some "市民政主管部门", .none, "委托第三方评估机构根据相关标准，定期对养老服务机构的设施设备配置、专业人员配备、运营管理水平、服务质量等进行综合评定，并向社会公布评定结果"⟩
theorem rule_55da72512b7b_64 (e : Evidence) :
    review check_55da72512b7b_64 e = .allowed ↔ established check_55da72512b7b_64 e :=
  established_iff check_55da72512b7b_64 e
example : tests check_55da72512b7b_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第十四条（节选）　业主委员会可以依法在银行开立账户管理业主共有资金，建立规范的财务、印章、档案监督管理制度，妥善保管财务原始凭证、相关会计资料及档案。
许可条件与完整事项
-/
def check_c3e7ee6c0924_14 : Rule := ⟨.may, none, some "业主委员会", .none, "依法在银行开立账户管理业主共有资金，建立规范的财务、印章、档案监督管理制度，妥善保管财务原始凭证、相关会计资料及档案"⟩
theorem rule_c3e7ee6c0924_14 (e : Evidence) :
    review check_c3e7ee6c0924_14 e = .allowed ↔ established check_c3e7ee6c0924_14 e :=
  established_iff check_c3e7ee6c0924_14 e
example : tests check_c3e7ee6c0924_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第三十六条（节选）　经业主大会、相关业主、物业服务人同意，可以利用共用部位、共用设施设备从事经营性活动。
许可条件与完整事项
-/
def check_c3e7ee6c0924_36 : Rule := ⟨.may, some "经业主大会、相关业主、物业服务人同意", none, .none, "利用共用部位、共用设施设备从事经营性活动"⟩
theorem rule_c3e7ee6c0924_36 (e : Evidence) :
    review check_c3e7ee6c0924_36 e = .allowed ↔ established check_c3e7ee6c0924_36 e :=
  established_iff check_c3e7ee6c0924_36 e
example : tests check_c3e7ee6c0924_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第三十一条（节选）　市人民政府及相关部门可以通过政策引导、费用减免、资金扶持等方式吸引社会资本投入辽河老街历史文化街区的保护和利用，促进不可移动文物和传统风貌建筑的合理利用。
许可条件与完整事项
-/
def check_02d0249ae2b0_31 : Rule := ⟨.may, none, some "市人民政府及相关部门", .none, "通过政策引导、费用减免、资金扶持等方式吸引社会资本投入辽河老街历史文化街区的保护和利用，促进不可移动文物和传统风貌建筑的合理利用"⟩
theorem rule_02d0249ae2b0_31 (e : Evidence) :
    review check_02d0249ae2b0_31 e = .allowed ↔ established check_02d0249ae2b0_31 e :=
  established_iff check_02d0249ae2b0_31 e
example : tests check_02d0249ae2b0_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
