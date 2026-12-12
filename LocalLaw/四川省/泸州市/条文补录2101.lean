import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第七条（节选）　法律规定的国家机关和符合条件的社会组织可以依法对破坏山体生态环境的违法行为提起公益诉讼。
许可条件与完整事项
-/
def check_351d3dfb8959_7 : Rule := ⟨.may, none, some "法律规定的国家机关和符合条件的社会组织", .none, "依法对破坏山体生态环境的违法行为提起公益诉讼"⟩
theorem rule_351d3dfb8959_7 (e : Evidence) :
    review check_351d3dfb8959_7 e = .allowed ↔ established check_351d3dfb8959_7 e :=
  established_iff check_351d3dfb8959_7 e
example : tests check_351d3dfb8959_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第十五条（节选）　市人民代表大会常务委员会可以根据征集的立法选题、立法项目建议、人大代表议案和建议，建立立法项目库，并根据实际予以调整。
许可条件与依据
-/
def check_27c17fb32b75_15 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .basis "根据征集的立法选题、立法项目建议、人大代表议案和建议", "建立立法项目库，并根据实际予以调整"⟩
theorem rule_27c17fb32b75_15 (e : Evidence) :
    review check_27c17fb32b75_15 e = .allowed ↔ established check_27c17fb32b75_15 e :=
  established_iff check_27c17fb32b75_15 e
example : tests check_27c17fb32b75_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第十九条（节选）　市、县（区）人民政府可以通过政府购买服务、公开竞争等方式，培育引导城乡社区服务等社会组织实施网格化服务。
许可条件与方式
-/
def check_d6dd2227706e_19 : Rule := ⟨.may, none, some "市、县（区）人民政府", .method "通过政府购买服务、公开竞争等方式", "培育引导城乡社区服务等社会组织实施网格化服务"⟩
theorem rule_d6dd2227706e_19 (e : Evidence) :
    review check_d6dd2227706e_19 e = .allowed ↔ established check_d6dd2227706e_19 e :=
  established_iff check_d6dd2227706e_19 e
example : tests check_d6dd2227706e_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第二十二条（节选）　业主委员会可以委托相关专业机构协助进行物业查验，所产生的费用由全体业主承担。
许可条件与完整事项
-/
def check_a28ed77b1bf1_22 : Rule := ⟨.may, none, some "业主委员会", .none, "委托相关专业机构协助进行物业查验，所产生的费用由全体业主承担"⟩
theorem rule_a28ed77b1bf1_22 (e : Evidence) :
    review check_a28ed77b1bf1_22 e = .allowed ↔ established check_a28ed77b1bf1_22 e :=
  established_iff check_a28ed77b1bf1_22 e
example : tests check_a28ed77b1bf1_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第二十六条（节选）　对拆除技术难度不大的，可以由具有强制拆除权的机关实施。
许可条件与完整事项
-/
def check_c33ddbb2cd12_26 : Rule := ⟨.may, some "对拆除技术难度不大的", none, .none, "由具有强制拆除权的机关实施"⟩
theorem rule_c33ddbb2cd12_26 (e : Evidence) :
    review check_c33ddbb2cd12_26 e = .allowed ↔ established check_c33ddbb2cd12_26 e :=
  established_iff check_c33ddbb2cd12_26 e
example : tests check_c33ddbb2cd12_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
