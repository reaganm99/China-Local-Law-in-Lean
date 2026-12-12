import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第六十七条（节选）　镇人民代表大会主席团在镇人民代表大会闭会期间，可以通过安排代表听取专项工作报告、执法检查、组织代表视察、调研等方式，对优化营商环境工作进行监督。
许可条件与方式
-/
def check_6933ba02e798_67 : Rule := ⟨.may, some "镇人民代表大会主席团在镇人民代表大会闭会期间", none, .method "通过安排代表听取专项工作报告、执法检查、组织代表视察、调研等方式", "对优化营商环境工作进行监督"⟩
theorem rule_6933ba02e798_67 (e : Evidence) :
    review check_6933ba02e798_67 e = .allowed ↔ established check_6933ba02e798_67 e :=
  established_iff check_6933ba02e798_67 e
example : tests check_6933ba02e798_67 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第四条（节选）　市、县（市、区）人民政府根据工作需要，可以建立工作推进机制，协调解决秸秆综合利用中的重大问题，推进秸秆综合利用。
许可条件与完整事项
-/
def check_d2944538e56a_4 : Rule := ⟨.may, some "市、县（市、区）人民政府根据工作需要", none, .none, "建立工作推进机制，协调解决秸秆综合利用中的重大问题，推进秸秆综合利用"⟩
theorem rule_d2944538e56a_4 (e : Evidence) :
    review check_d2944538e56a_4 e = .allowed ↔ established check_d2944538e56a_4 e :=
  established_iff check_d2944538e56a_4 e
example : tests check_d2944538e56a_4 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第二十一条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_3cc0e546483a_21 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_3cc0e546483a_21 (e : Evidence) :
    review check_3cc0e546483a_21 e = .allowed ↔ established check_3cc0e546483a_21 e :=
  established_iff check_3cc0e546483a_21 e
example : tests check_3cc0e546483a_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第六十条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目；
许可条件与完整事项
-/
def check_3cc0e546483a_60 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_3cc0e546483a_60 (e : Evidence) :
    review check_3cc0e546483a_60 e = .allowed ↔ established check_3cc0e546483a_60 e :=
  established_iff check_3cc0e546483a_60 e
example : tests check_3cc0e546483a_60 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第六十二条（节选）　市人民代表大会常务委员会和省内其他设区的市人民代表大会常务委员会可以建立区域协同立法工作机制，联合开展协同立法项目立项论证、调研起草、草案修改和法规通过后的新闻发布、执法检查、立法后评估等工作，提高协同立法的针对性、实效性，推动协同制定的地方性法规全面有效实施和及时修改完善。
许可条件与完整事项
-/
def check_3cc0e546483a_62 : Rule := ⟨.may, none, some "市人民代表大会常务委员会和省内其他设区的市人民代表大会常务委员会", .none, "建立区域协同立法工作机制，联合开展协同立法项目立项论证、调研起草、草案修改和法规通过后的新闻发布、执法检查、立法后评估等工作，提高协同立法的针对性、实效性，推动协同制定的地方性法规全面有效实施和及时修改完善"⟩
theorem rule_3cc0e546483a_62 (e : Evidence) :
    review check_3cc0e546483a_62 e = .allowed ↔ established check_3cc0e546483a_62 e :=
  established_iff check_3cc0e546483a_62 e
example : tests check_3cc0e546483a_62 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第十七条（节选）　市、县（市、区）人民政府及其城市管理等部门可以根据本地实际情况，依法建立非居民厨余垃圾处理计量收费制度，促进厨余垃圾源头减量。
许可条件与依据
-/
def check_fed31ad9f2e7_17 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其城市管理等部门", .basis "根据本地实际情况", "依法建立非居民厨余垃圾处理计量收费制度，促进厨余垃圾源头减量"⟩
theorem rule_fed31ad9f2e7_17 (e : Evidence) :
    review check_fed31ad9f2e7_17 e = .allowed ↔ established check_fed31ad9f2e7_17 e :=
  established_iff check_fed31ad9f2e7_17 e
example : tests check_fed31ad9f2e7_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第十三条（节选）　市、县（市）人民政府城乡规划主管部门和镇人民政府可以根据城市景观、城市空间特色、自然和历史风貌保护等需要，依据城市总体规划和控制性详细规划组织编制重要地块的修建性详细规划。
许可条件与依据
-/
def check_28c886dec12c_13 : Rule := ⟨.may, none, some "市、县（市）人民政府城乡规划主管部门和镇人民政府", .basis "根据城市景观、城市空间特色、自然和历史风貌保护等需要", "依据城市总体规划和控制性详细规划组织编制重要地块的修建性详细规划"⟩
theorem rule_28c886dec12c_13 (e : Evidence) :
    review check_28c886dec12c_13 e = .allowed ↔ established check_28c886dec12c_13 e :=
  established_iff check_28c886dec12c_13 e
example : tests check_28c886dec12c_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第十一条（节选）　市、县（市、区）人民政府可以根据旅游发展规划，组织编制旅游资源开发利用的专项规划。
许可条件与依据
-/
def check_823df23ae0bf_11 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .basis "根据旅游发展规划", "组织编制旅游资源开发利用的专项规划"⟩
theorem rule_823df23ae0bf_11 (e : Evidence) :
    review check_823df23ae0bf_11 e = .allowed ↔ established check_823df23ae0bf_11 e :=
  established_iff check_823df23ae0bf_11 e
example : tests check_823df23ae0bf_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门可以依托森林、温泉等生态资源和优质医疗卫生资源，建设综合性康养旅游基地，开发高端医疗、养老、康养、休闲养生等健康旅游。
许可条件与完整事项
-/
def check_823df23ae0bf_19 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其有关部门", .none, "依托森林、温泉等生态资源和优质医疗卫生资源，建设综合性康养旅游基地，开发高端医疗、养老、康养、休闲养生等健康旅游"⟩
theorem rule_823df23ae0bf_19 (e : Evidence) :
    review check_823df23ae0bf_19 e = .allowed ↔ established check_823df23ae0bf_19 e :=
  established_iff check_823df23ae0bf_19 e
example : tests check_823df23ae0bf_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第三十六条（节选）　消防救援部门有权根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失。
行使条件与完整事项
-/
def check_95551916b0be_36 : Rule := ⟨.right, none, some "消防救援部门", .none, "根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失"⟩
theorem rule_95551916b0be_36 (e : Evidence) :
    review check_95551916b0be_36 e = .entitled ↔ established check_95551916b0be_36 e :=
  established_iff check_95551916b0be_36 e
example : tests check_95551916b0be_36 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第二十一条（节选）　业主户数超过三百户的，可以设立业主代表大会，履行业主大会的职责。
许可条件与完整事项
-/
def check_f185a5f37f86_21 : Rule := ⟨.may, some "业主户数超过三百户的", none, .none, "设立业主代表大会，履行业主大会的职责"⟩
theorem rule_f185a5f37f86_21 (e : Evidence) :
    review check_f185a5f37f86_21 e = .allowed ↔ established check_f185a5f37f86_21 e :=
  established_iff check_f185a5f37f86_21 e
example : tests check_f185a5f37f86_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
