import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第二十六条（节选）　高校、科研院所科研人员经所在单位同意，可以在科技型企业兼职创业、从业并按照规定获得报酬。
许可条件与完整事项
-/
def check_34d62b761880_26 : Rule := ⟨.may, some "高校、科研院所科研人员经所在单位同意", none, .none, "在科技型企业兼职创业、从业并按照规定获得报酬"⟩
theorem rule_34d62b761880_26 (e : Evidence) :
    review check_34d62b761880_26 e = .allowed ↔ established check_34d62b761880_26 e :=
  established_iff check_34d62b761880_26 e
example : tests check_34d62b761880_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第二十七条（节选）　市、县（市、区）人民政府可以制定政策，鼓励机关、事业单位人员到基层一线和企业创新创业。
许可条件与完整事项
-/
def check_34d62b761880_27 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "制定政策，鼓励机关、事业单位人员到基层一线和企业创新创业"⟩
theorem rule_34d62b761880_27 (e : Evidence) :
    review check_34d62b761880_27 e = .allowed ↔ established check_34d62b761880_27 e :=
  established_iff check_34d62b761880_27 e
example : tests check_34d62b761880_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第二十一条（节选）　在市人民代表大会闭会期间，可以在市人民代表大会代表中提出任免专门委员会的个别副主任委员和部分委员人选名单草案，提请常务委员会会议通过。
许可条件与完整事项
-/
def check_9b4706e3e2e7_21 : Rule := ⟨.may, some "在市人民代表大会闭会期间", none, .none, "在市人民代表大会代表中提出任免专门委员会的个别副主任委员和部分委员人选名单草案，提请常务委员会会议通过"⟩
theorem rule_9b4706e3e2e7_21 (e : Evidence) :
    review check_9b4706e3e2e7_21 e = .allowed ↔ established check_9b4706e3e2e7_21 e :=
  established_iff check_9b4706e3e2e7_21 e
example : tests check_9b4706e3e2e7_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第三十五条（节选）　根据需要，可以听取市人民政府、市监察委员会、市中级人民法院、市人民检察院的专题汇报，提出建议；
许可条件与完整事项
-/
def check_9b4706e3e2e7_35 : Rule := ⟨.may, some "根据需要", none, .none, "听取市人民政府、市监察委员会、市中级人民法院、市人民检察院的专题汇报，提出建议"⟩
theorem rule_9b4706e3e2e7_35 (e : Evidence) :
    review check_9b4706e3e2e7_35 e = .allowed ↔ established check_9b4706e3e2e7_35 e :=
  established_iff check_9b4706e3e2e7_35 e
example : tests check_9b4706e3e2e7_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第十八条（节选）　主任会议根据工作需要，可以委托常务委员会办事机构、工作机构代主任会议拟订议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_f389d2a4726d_18 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会办事机构、工作机构代主任会议拟订议案草案，并向常务委员会会议作说明"⟩
theorem rule_f389d2a4726d_18 (e : Evidence) :
    review check_f389d2a4726d_18 e = .allowed ↔ established check_f389d2a4726d_18 e :=
  established_iff check_f389d2a4726d_18 e
example : tests check_f389d2a4726d_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第十八条（节选）　主席团会议可以对会议日程作必要的调整。
许可条件与完整事项
-/
def check_cad2e06e1f75_18 : Rule := ⟨.may, none, some "主席团会议", .none, "对会议日程作必要的调整"⟩
theorem rule_cad2e06e1f75_18 (e : Evidence) :
    review check_cad2e06e1f75_18 e = .allowed ↔ established check_cad2e06e1f75_18 e :=
  established_iff check_cad2e06e1f75_18 e
example : tests check_cad2e06e1f75_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第十九条（节选）　举办大型活动期间，市、县两级人民政府可以划定犬只临时禁入区域，并设置犬只禁入标识。
许可条件与完整事项
-/
def check_d1a1f976935f_19 : Rule := ⟨.may, some "举办大型活动期间", some "市、县两级人民政府", .none, "划定犬只临时禁入区域，并设置犬只禁入标识"⟩
theorem rule_d1a1f976935f_19 (e : Evidence) :
    review check_d1a1f976935f_19 e = .allowed ↔ established check_d1a1f976935f_19 e :=
  established_iff check_d1a1f976935f_19 e
example : tests check_d1a1f976935f_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第二十条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_1eeca84e8c15_20 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_1eeca84e8c15_20 (e : Evidence) :
    review check_1eeca84e8c15_20 e = .allowed ↔ established check_1eeca84e8c15_20 e :=
  established_iff check_1eeca84e8c15_20 e
example : tests check_1eeca84e8c15_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第五十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_1eeca84e8c15_55 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_1eeca84e8c15_55 (e : Evidence) :
    review check_1eeca84e8c15_55 e = .allowed ↔ established check_1eeca84e8c15_55 e :=
  established_iff check_1eeca84e8c15_55 e
example : tests check_1eeca84e8c15_55 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第十四条（节选）　市人民政府城市市容和环境卫生主管部门可以会同有关部门，结合本地实际情况，制定严于国家规定的城市容貌标准。
许可条件与完整事项
-/
def check_9af5cc345bba_14 : Rule := ⟨.may, none, some "市人民政府城市市容和环境卫生主管部门", .none, "会同有关部门，结合本地实际情况，制定严于国家规定的城市容貌标准"⟩
theorem rule_9af5cc345bba_14 (e : Evidence) :
    review check_9af5cc345bba_14 e = .allowed ↔ established check_9af5cc345bba_14 e :=
  established_iff check_9af5cc345bba_14 e
example : tests check_9af5cc345bba_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
