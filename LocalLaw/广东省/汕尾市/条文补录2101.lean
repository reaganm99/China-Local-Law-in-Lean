import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第二十四条（节选）　负有海洋生态环境保护监督管理职责的部门、机构有权对从事影响海洋生态环境活动的单位定期进行检查，监督其及时排除风险隐患。
行使条件与完整事项
-/
def check_413127287423_24 : Rule := ⟨.right, none, some "负有海洋生态环境保护监督管理职责的部门、机构", .none, "对从事影响海洋生态环境活动的单位定期进行检查，监督其及时排除风险隐患"⟩
theorem rule_413127287423_24 (e : Evidence) :
    review check_413127287423_24 e = .entitled ↔ established check_413127287423_24 e :=
  established_iff check_413127287423_24 e
example : tests check_413127287423_24 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第十一条（节选）　市、县级人民政府可以根据实际推行市场化服务，鼓励和引导社会资本参与城乡生活垃圾分类投放、收集、运输、处理、回收利用的建设和运营。
许可条件与完整事项
-/
def check_6bcbf1f710e4_11 : Rule := ⟨.may, none, some "市、县级人民政府", .none, "根据实际推行市场化服务，鼓励和引导社会资本参与城乡生活垃圾分类投放、收集、运输、处理、回收利用的建设和运营"⟩
theorem rule_6bcbf1f710e4_11 (e : Evidence) :
    review check_6bcbf1f710e4_11 e = .allowed ↔ established check_6bcbf1f710e4_11 e :=
  established_iff check_6bcbf1f710e4_11 e
example : tests check_6bcbf1f710e4_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第十七条（节选）　生活垃圾分类投放管理责任人可以聘请生活垃圾分类指导员，宣传生活垃圾分类知识，指导开展生活垃圾分类投放。
许可条件与完整事项
-/
def check_6bcbf1f710e4_17 : Rule := ⟨.may, none, some "生活垃圾分类投放管理责任人", .none, "聘请生活垃圾分类指导员，宣传生活垃圾分类知识，指导开展生活垃圾分类投放"⟩
theorem rule_6bcbf1f710e4_17 (e : Evidence) :
    review check_6bcbf1f710e4_17 e = .allowed ↔ established check_6bcbf1f710e4_17 e :=
  established_iff check_6bcbf1f710e4_17 e
example : tests check_6bcbf1f710e4_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第二十八条（节选）　镇人民政府、街道办事处可以根据方便群众、布局合理、监管有序的原则划定临时摊贩经营的时间、区域和业态，根据需要和有关规定配套设置供水、供电和污水、垃圾收集、油烟处理等必要设施，确定管理责任人。
许可条件与完整事项
-/
def check_a24f30ef88c4_28 : Rule := ⟨.may, none, some "镇人民政府、街道办事处", .none, "根据方便群众、布局合理、监管有序的原则划定临时摊贩经营的时间、区域和业态，根据需要和有关规定配套设置供水、供电和污水、垃圾收集、油烟处理等必要设施，确定管理责任人"⟩
theorem rule_a24f30ef88c4_28 (e : Evidence) :
    review check_a24f30ef88c4_28 e = .allowed ↔ established check_a24f30ef88c4_28 e :=
  established_iff check_a24f30ef88c4_28 e
example : tests check_a24f30ef88c4_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第十三条（节选）　市、县级人民政府可以根据本地经济发展水平和重大疾病发生情况、突发公共卫生事件预防处置需要等突出的公共卫生问题，在国家、省规定的基本公共卫生服务项目内增加服务内容，并组织实施。
许可条件与完整事项
-/
def check_e4d13a3da7b5_13 : Rule := ⟨.may, none, some "市、县级人民政府", .none, "根据本地经济发展水平和重大疾病发生情况、突发公共卫生事件预防处置需要等突出的公共卫生问题，在国家、省规定的基本公共卫生服务项目内增加服务内容，并组织实施"⟩
theorem rule_e4d13a3da7b5_13 (e : Evidence) :
    review check_e4d13a3da7b5_13 e = .allowed ↔ established check_e4d13a3da7b5_13 e :=
  established_iff check_e4d13a3da7b5_13 e
example : tests check_e4d13a3da7b5_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
