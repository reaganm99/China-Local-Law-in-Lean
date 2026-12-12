import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第三十五条（节选）　非国有历史建筑的保护责任人按照国土空间详细规划、保护规划、修缮技术规范、经批准的保护设计方案和施工方案等要求进行修缮并通过验收的，可以由政府给予资金补助。
许可条件与完整事项
-/
def check_336cf44b95eb_35 : Rule := ⟨.may, some "非国有历史建筑的保护责任人按照国土空间详细规划、保护规划、修缮技术规范、经批准的保护设计方案和施工方案等要求进行修缮并通过验收的", none, .none, "由政府给予资金补助"⟩
theorem rule_336cf44b95eb_35 (e : Evidence) :
    review check_336cf44b95eb_35 e = .allowed ↔ established check_336cf44b95eb_35 e :=
  established_iff check_336cf44b95eb_35 e
example : tests check_336cf44b95eb_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第十条（节选）　市文化行政主管部门可以根据认定标准，经组织专家论证直接列入井盐历史文化资源保护名录，向社会公示后，报市人民政府审定公布。
许可条件与依据
-/
def check_15d61d2c412f_10 : Rule := ⟨.may, none, some "市文化行政主管部门", .basis "根据认定标准", "经组织专家论证直接列入井盐历史文化资源保护名录，向社会公示后，报市人民政府审定公布"⟩
theorem rule_15d61d2c412f_10 (e : Evidence) :
    review check_15d61d2c412f_10 e = .allowed ↔ established check_15d61d2c412f_10 e :=
  established_iff check_15d61d2c412f_10 e
example : tests check_15d61d2c412f_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第十条（节选）　开展协同立法经各方协商一致，可以联合开展立法项目论证、调研起草、草案修改和法规通过后的新闻发布、立法后评估等工作。
许可条件与完整事项
-/
def check_ae10cae5e257_10 : Rule := ⟨.may, some "开展协同立法经各方协商一致", none, .none, "联合开展立法项目论证、调研起草、草案修改和法规通过后的新闻发布、立法后评估等工作"⟩
theorem rule_ae10cae5e257_10 (e : Evidence) :
    review check_ae10cae5e257_10 e = .allowed ↔ established check_ae10cae5e257_10 e :=
  established_iff check_ae10cae5e257_10 e
example : tests check_ae10cae5e257_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第二十一条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目；
许可条件与完整事项
-/
def check_ae10cae5e257_21 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_ae10cae5e257_21 (e : Evidence) :
    review check_ae10cae5e257_21 e = .allowed ↔ established check_ae10cae5e257_21 e :=
  established_iff check_ae10cae5e257_21 e
example : tests check_ae10cae5e257_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第十六条（节选）　国家机关、社会团体、企业事业单位以及其他组织可以利用本单位场所设施设立爱心服务点，为环卫工人和其他户外工作人员等提供饮用茶水、加热饭菜、遮风避雨等便利服务。
许可条件与完整事项
-/
def check_268e43b731d9_16 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业单位以及其他组织", .none, "利用本单位场所设施设立爱心服务点，为环卫工人和其他户外工作人员等提供饮用茶水、加热饭菜、遮风避雨等便利服务"⟩
theorem rule_268e43b731d9_16 (e : Evidence) :
    review check_268e43b731d9_16 e = .allowed ↔ established check_268e43b731d9_16 e :=
  established_iff check_268e43b731d9_16 e
example : tests check_268e43b731d9_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
