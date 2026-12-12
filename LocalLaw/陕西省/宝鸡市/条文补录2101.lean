import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第十三条（节选）　备案审查机构根据需要，可以对涉及党中央决策部署、国家重大改革、重要法律实施、人民群众切身利益等方面的规范性文件进行专项审查，解决规范性文件中普遍存在的问题。
许可条件与完整事项
-/
def check_f87f02e04862_13 : Rule := ⟨.may, some "备案审查机构根据需要", none, .none, "对涉及党中央决策部署、国家重大改革、重要法律实施、人民群众切身利益等方面的规范性文件进行专项审查，解决规范性文件中普遍存在的问题"⟩
theorem rule_f87f02e04862_13 (e : Evidence) :
    review check_f87f02e04862_13 e = .allowed ↔ established check_f87f02e04862_13 e :=
  established_iff check_f87f02e04862_13 e
example : tests check_f87f02e04862_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第二十五条（节选）　社区居民委员会、村民委员会、业主委员会可以根据实际状况，划定本居住区遛犬区域，并设置明显标识。
许可条件与依据
-/
def check_15b3136bd09d_25 : Rule := ⟨.may, none, some "社区居民委员会、村民委员会、业主委员会", .basis "根据实际状况", "划定本居住区遛犬区域，并设置明显标识"⟩
theorem rule_15b3136bd09d_25 (e : Evidence) :
    review check_15b3136bd09d_25 e = .allowed ↔ established check_15b3136bd09d_25 e :=
  established_iff check_15b3136bd09d_25 e
example : tests check_15b3136bd09d_25 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_b74a5cc24ea3_6 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_b74a5cc24ea3_6 (e : Evidence) :
    review check_b74a5cc24ea3_6 e = .allowed ↔ established check_b74a5cc24ea3_6 e :=
  established_iff check_b74a5cc24ea3_6 e
example : tests check_b74a5cc24ea3_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_b74a5cc24ea3_12 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_b74a5cc24ea3_12 (e : Evidence) :
    review check_b74a5cc24ea3_12 e = .allowed ↔ established check_b74a5cc24ea3_12 e :=
  established_iff check_b74a5cc24ea3_12 e
example : tests check_b74a5cc24ea3_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第二十八条（节选）　有关的专门委员会审议和工作委员会审查法规案时，可以邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见。
许可条件与完整事项
-/
def check_b74a5cc24ea3_28 : Rule := ⟨.may, some "有关的专门委员会审议和工作委员会审查法规案时", none, .none, "邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见"⟩
theorem rule_b74a5cc24ea3_28 (e : Evidence) :
    review check_b74a5cc24ea3_28 e = .allowed ↔ established check_b74a5cc24ea3_28 e :=
  established_iff check_b74a5cc24ea3_28 e
example : tests check_b74a5cc24ea3_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第四十二条（节选）　市人民代表大会常务委员会可以授权常务委员会主任会议根据省人民代表大会常务委员会的审查意见，对报请批准法规中同宪法、法律、行政法规和省地方性法规相抵触的部分以及有关文字作必要修改。
许可条件与完整事项
-/
def check_b74a5cc24ea3_42 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "授权常务委员会主任会议根据省人民代表大会常务委员会的审查意见，对报请批准法规中同宪法、法律、行政法规和省地方性法规相抵触的部分以及有关文字作必要修改"⟩
theorem rule_b74a5cc24ea3_42 (e : Evidence) :
    review check_b74a5cc24ea3_42 e = .allowed ↔ established check_b74a5cc24ea3_42 e :=
  established_iff check_b74a5cc24ea3_42 e
example : tests check_b74a5cc24ea3_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第六十一条（节选）　市地方性法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_b74a5cc24ea3_61 : Rule := ⟨.may, some "市地方性法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_b74a5cc24ea3_61 (e : Evidence) :
    review check_b74a5cc24ea3_61 e = .allowed ↔ established check_b74a5cc24ea3_61 e :=
  established_iff check_b74a5cc24ea3_61 e
example : tests check_b74a5cc24ea3_61 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第六十八条（节选）　市人民政府可以根据法律、行政法规和省市地方性法规，制定政府规章。
许可条件与完整事项
-/
def check_b74a5cc24ea3_68 : Rule := ⟨.may, none, some "市人民政府", .none, "根据法律、行政法规和省市地方性法规，制定政府规章"⟩
theorem rule_b74a5cc24ea3_68 (e : Evidence) :
    review check_b74a5cc24ea3_68 e = .allowed ↔ established check_b74a5cc24ea3_68 e :=
  established_iff check_b74a5cc24ea3_68 e
example : tests check_b74a5cc24ea3_68 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
