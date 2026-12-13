import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第二十五条（节选）　主席团在乡镇人民代表大会闭会期间，选择关系本地区群众切身利益和社会普遍关注的问题，开展下列工作：（一）有计划地安排代表听取和讨论本级人民政府的专项工作报告；（二）有计划地安排代表对法律、法规实施情况进行检查；（三）有计划地安排代表开展视察、调研等活动；（四）依法开展民生实事建议项目征集工作；（五）听取和反映代表和群众对本级人民政府工作的建议、批评和意见，并督促办理；（六）听取代表建议、批评和意见办理情况的报告，并印发下一次人民代表大会会议；（七）定期组织代表向原选区选民报告履职情况；（八）组织代表培训，为代表执行职务提供必要的条件和服务；（九）指导代表小组开展活动，负责代表联络站建设和管理；（十）上级人民代表大会常务委员会委托的工作和法律、法规规定的乡镇人民代表大会闭会期间主席团的其他工作。
按项核对列明工作
-/
def check_3a51a5bc3d4f_25 : Rule :=
  ⟨"主席团在乡镇人民代表大会闭会期间，选择关系本地区群众切身利益和社会普遍关注的问题，开展下列工作：", .task, ["有计划地安排代表听取和讨论本级人民政府的专项工作报告", "有计划地安排代表对法律、法规实施情况进行检查", "有计划地安排代表开展视察、调研等活动", "依法开展民生实事建议项目征集工作", "听取和反映代表和群众对本级人民政府工作的建议、批评和意见，并督促办理", "听取代表建议、批评和意见办理情况的报告，并印发下一次人民代表大会会议", "定期组织代表向原选区选民报告履职情况", "组织代表培训，为代表执行职务提供必要的条件和服务", "指导代表小组开展活动，负责代表联络站建设和管理", "上级人民代表大会常务委员会委托的工作和法律、法规规定的乡镇人民代表大会闭会期间主席团的其他工作"]⟩
theorem rule_3a51a5bc3d4f_25 (i : Nat) (e : Evidence) :
    review check_3a51a5bc3d4f_25 i e = positive check_3a51a5bc3d4f_25.mode ↔
    e.scope check_3a51a5bc3d4f_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a51a5bc3d4f_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a51a5bc3d4f_25 i e
example : tests check_3a51a5bc3d4f_25 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第十七条（节选）　禁止生产、销售下列产品：（一）不符合保障人体健康，人身、财产安全标准的；（二）失效、变质的；（三）伪造或者冒用认证标志、名优标志、条码标志、生产许可证标志、产品标准代号、产品质量证明的；（四）伪造、冒用或者隐匿产地、厂名、厂址或冒用产品监制单位的；（五）伪造生产或失效日期的；（六）以不足含量冒充明示含量或以不合格品冒充合格品的；（七）掺杂使假、以假充真、以次充好、以旧充新的；（八）国家明令淘汰和有关法律、法规禁止的。
按项核对明列禁止
-/
def check_e3da6f85d14c_17 : Rule :=
  ⟨"禁止生产、销售下列产品：", .ban, ["不符合保障人体健康，人身、财产安全标准的", "失效、变质的", "伪造或者冒用认证标志、名优标志、条码标志、生产许可证标志、产品标准代号、产品质量证明的", "伪造、冒用或者隐匿产地、厂名、厂址或冒用产品监制单位的", "伪造生产或失效日期的", "以不足含量冒充明示含量或以不合格品冒充合格品的", "掺杂使假、以假充真、以次充好、以旧充新的", "国家明令淘汰和有关法律、法规禁止的"]⟩
theorem rule_e3da6f85d14c_17 (i : Nat) (e : Evidence) :
    review check_e3da6f85d14c_17 i e = positive check_e3da6f85d14c_17.mode ↔
    e.scope check_e3da6f85d14c_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e3da6f85d14c_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e3da6f85d14c_17 i e
example : tests check_e3da6f85d14c_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第三十五条（节选）　经营性人力资源服务机构应当在服务场所明示下列事项，并接受人力资源社会保障行政部门和市场监督管理、价格等主管部门的监督检查：（一）营业执照；（二）服务项目及业务流程；（三）收费标准；（四）监督机关和监督电话等。
按项核对办理要求
-/
def check_0d5e7ec4a0ea_35 : Rule :=
  ⟨"经营性人力资源服务机构应当在服务场所明示下列事项，并接受人力资源社会保障行政部门和市场监督管理、价格等主管部门的监督检查：", .duty, ["营业执照", "服务项目及业务流程", "收费标准", "监督机关和监督电话等"]⟩
theorem rule_0d5e7ec4a0ea_35 (i : Nat) (e : Evidence) :
    review check_0d5e7ec4a0ea_35 i e = positive check_0d5e7ec4a0ea_35.mode ↔
    e.scope check_0d5e7ec4a0ea_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0d5e7ec4a0ea_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0d5e7ec4a0ea_35 i e
example : tests check_0d5e7ec4a0ea_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第四条（节选）　下列重大事项，应当提请省人民代表大会常务委员会审议，并由省人民代表大会常务委员会作出相应的决议或者决定：（一）保证宪法、法律、行政法规和全国人民代表大会及其常务委员会决议、决定在本省遵守和执行的重大措施；（二）加强和推进社会主义民主法治建设的重大决策和部署；（三）省人民代表大会授权省人民代表大会常务委员会讨论、决定的重大事项；（四）本级和下级人民代表大会代表选举、地方政权建设、基层群众自治等社会主义民主政治建设的重大事项；（五）事关本省经济建设和社会发展全局的重大措施、重大改革举措，重大民生工程、重大建设项目、重大生态环境建设等涉及全省人民切身利益的重大事项；（六）本省国民经济和社会发展规划、计划的部分变更；（七）省级财政预算的调整方案和决算；（八）撤销设区的市人民代表大会及其常务委员会不适当的决议、决定；（九）撤销省人民政府不适当的决定、命令；（十）省人民检察院检察长因不同意检察委员会多数人决定而报请省人民代表大会常务委员会决定的重大事项；（十一）授予或者撤销省级荣誉称号；（十二）法律、法规规定由省人民代表大会常务委员会讨论、决定的其他重大事项。
按项核对办理要求
-/
def check_27f331869016_4 : Rule :=
  ⟨"下列重大事项，应当提请省人民代表大会常务委员会审议，并由省人民代表大会常务委员会作出相应的决议或者决定：", .duty, ["保证宪法、法律、行政法规和全国人民代表大会及其常务委员会决议、决定在本省遵守和执行的重大措施", "加强和推进社会主义民主法治建设的重大决策和部署", "省人民代表大会授权省人民代表大会常务委员会讨论、决定的重大事项", "本级和下级人民代表大会代表选举、地方政权建设、基层群众自治等社会主义民主政治建设的重大事项", "事关本省经济建设和社会发展全局的重大措施、重大改革举措，重大民生工程、重大建设项目、重大生态环境建设等涉及全省人民切身利益的重大事项", "本省国民经济和社会发展规划、计划的部分变更", "省级财政预算的调整方案和决算", "撤销设区的市人民代表大会及其常务委员会不适当的决议、决定", "撤销省人民政府不适当的决定、命令", "省人民检察院检察长因不同意检察委员会多数人决定而报请省人民代表大会常务委员会决定的重大事项", "授予或者撤销省级荣誉称号", "法律、法规规定由省人民代表大会常务委员会讨论、决定的其他重大事项"]⟩
theorem rule_27f331869016_4 (i : Nat) (e : Evidence) :
    review check_27f331869016_4 i e = positive check_27f331869016_4.mode ↔
    e.scope check_27f331869016_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_27f331869016_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_27f331869016_4 i e
example : tests check_27f331869016_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第八条（节选）　决定、报告、备案重大事项按照下列程序进行：（一）提请省人民代表大会常务委员会决定重大事项的议案，由省人民代表大会常务委员会主任会议决定提交省人民代表大会常务委员会会议审议，或者先由有关的专门委员会、工作委员会审议、审查，提出报告，再由常务委员会主任会议决定提交省人民代表大会常务委员会会议审议；（二）向省人民代表大会常务委员会报告重大事项的报告，由省人民代表大会常务委员会主任会议决定是否提交省人民代表大会常务委员会会议审议，或者先由有关的专门委员会、工作委员会审议、审查，提出报告，再由常务委员会主任会议决定提交省人民代表大会常务委员会会议审议或者印送常务委员会组成人员；（三）向省人民代表大会常务委员会备案的重大事项的报告，由常务委员会办事机构印送常务委员会组成人员，并交有关的专门委员会或者工作委员会审议、审查，必要时，提出报告，由常务委员会主任会议决定是否提交省人民代表大会常务委员会会议审议。
按项核对办理规定
-/
def check_27f331869016_8 : Rule :=
  ⟨"决定、报告、备案重大事项按照下列程序进行：", .standard, ["提请省人民代表大会常务委员会决定重大事项的议案，由省人民代表大会常务委员会主任会议决定提交省人民代表大会常务委员会会议审议，或者先由有关的专门委员会、工作委员会审议、审查，提出报告，再由常务委员会主任会议决定提交省人民代表大会常务委员会会议审议", "向省人民代表大会常务委员会报告重大事项的报告，由省人民代表大会常务委员会主任会议决定是否提交省人民代表大会常务委员会会议审议，或者先由有关的专门委员会、工作委员会审议、审查，提出报告，再由常务委员会主任会议决定提交省人民代表大会常务委员会会议审议或者印送常务委员会组成人员", "向省人民代表大会常务委员会备案的重大事项的报告，由常务委员会办事机构印送常务委员会组成人员，并交有关的专门委员会或者工作委员会审议、审查，必要时，提出报告，由常务委员会主任会议决定是否提交省人民代表大会常务委员会会议审议"]⟩
theorem rule_27f331869016_8 (i : Nat) (e : Evidence) :
    review check_27f331869016_8 i e = positive check_27f331869016_8.mode ↔
    e.scope check_27f331869016_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_27f331869016_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_27f331869016_8 i e
example : tests check_27f331869016_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第三十三条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）省人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）省人民政府关于国有资产管理情况的报告；（五）常务委员会执法检查组提出的执法检查报告；（六）专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（七）关于省人民代表大会会议代表建议、批评和意见办理情况的报告；（八）常务委员会法制工作委员会关于备案审查工作情况的报告；（九）其他报告。
按项核对审议与决定事项
-/
def check_52d9ef2a5f71_33 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告", "省人民政府关于国有资产管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "关于省人民代表大会会议代表建议、批评和意见办理情况的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_52d9ef2a5f71_33 (i : Nat) (e : Evidence) :
    review check_52d9ef2a5f71_33 i e = positive check_52d9ef2a5f71_33.mode ↔
    e.scope check_52d9ef2a5f71_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52d9ef2a5f71_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_52d9ef2a5f71_33 i e
example : tests check_52d9ef2a5f71_33 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第七条（节选）　常务委员会在省人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_39dd36ea59f5_7 : Rule :=
  ⟨"常务委员会在省人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_39dd36ea59f5_7 (i : Nat) (e : Evidence) :
    review check_39dd36ea59f5_7 i e = positive check_39dd36ea59f5_7.mode ↔
    e.scope check_39dd36ea59f5_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_39dd36ea59f5_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_39dd36ea59f5_7 i e
example : tests check_39dd36ea59f5_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第十三条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）大会副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案、质询案的截止时间；（四）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_39dd36ea59f5_13 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["大会副秘书长的人选", "会议日程", "会议期间代表提出议案、质询案的截止时间", "其他需要决定的事项"]⟩
theorem rule_39dd36ea59f5_13 (i : Nat) (e : Evidence) :
    review check_39dd36ea59f5_13 i e = positive check_39dd36ea59f5_13.mode ↔
    e.scope check_39dd36ea59f5_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_39dd36ea59f5_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_39dd36ea59f5_13 i e
example : tests check_39dd36ea59f5_13 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第三十三条（节选）　人民调解委员会实行庭式调解，按照下列规定进行：（一）人民调解员核对纠纷当事人和代理人身份，告知调解规则、人民调解员回避事项、当事人权利义务和注意事项，并询问纠纷当事人是否自愿参加调解和申请回避；（二）纠纷当事人陈述事实、请求及理由，提供证据；（三）人民调解员询问纠纷当事人，查明事实，分清责任；（四）人民调解员劝导纠纷当事人，组织商定和解协议；（五）签订书面调解协议。
按项核对办理规定
-/
def check_5f75d21c9deb_33 : Rule :=
  ⟨"人民调解委员会实行庭式调解，按照下列规定进行：", .standard, ["人民调解员核对纠纷当事人和代理人身份，告知调解规则、人民调解员回避事项、当事人权利义务和注意事项，并询问纠纷当事人是否自愿参加调解和申请回避", "纠纷当事人陈述事实、请求及理由，提供证据", "人民调解员询问纠纷当事人，查明事实，分清责任", "人民调解员劝导纠纷当事人，组织商定和解协议", "签订书面调解协议"]⟩
theorem rule_5f75d21c9deb_33 (i : Nat) (e : Evidence) :
    review check_5f75d21c9deb_33 i e = positive check_5f75d21c9deb_33.mode ↔
    e.scope check_5f75d21c9deb_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f75d21c9deb_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5f75d21c9deb_33 i e
example : tests check_5f75d21c9deb_33 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第十五条（节选）　经营者不得有下列违反公平、自愿原则，迫使交易方接受高价商品或者服务，非法牟利的价格行为：（一）利用对交易方不利的条件、环境等，迫使交易方接受高价商品或者服务；（二）以指定种类、数量、范围等限定方式，迫使交易方接受高价商品或者服务；（三）以搭售或者附加条件等限定方式，迫使交易方接受高价商品或者服务；（四）以视同交易方默认接受等方式，变相迫使交易方接受高价商品或者服务；（五）借助行政性权力，迫使交易方接受高价商品或者服务；（六）其他迫使交易方接受高价商品或者服务的行为。
按项核对明列禁止
-/
def check_1a4f310e09fc_15 : Rule :=
  ⟨"经营者不得有下列违反公平、自愿原则，迫使交易方接受高价商品或者服务，非法牟利的价格行为：", .ban, ["利用对交易方不利的条件、环境等，迫使交易方接受高价商品或者服务", "以指定种类、数量、范围等限定方式，迫使交易方接受高价商品或者服务", "以搭售或者附加条件等限定方式，迫使交易方接受高价商品或者服务", "以视同交易方默认接受等方式，变相迫使交易方接受高价商品或者服务", "借助行政性权力，迫使交易方接受高价商品或者服务", "其他迫使交易方接受高价商品或者服务的行为"]⟩
theorem rule_1a4f310e09fc_15 (i : Nat) (e : Evidence) :
    review check_1a4f310e09fc_15 i e = positive check_1a4f310e09fc_15.mode ↔
    e.scope check_1a4f310e09fc_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a4f310e09fc_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1a4f310e09fc_15 i e
example : tests check_1a4f310e09fc_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第十四条（节选）　用人单位安排劳动者在法定工作时间以外工作的,应当按照下列标准支付劳动者加班工资:(一)工作日延长工作时间的,按照不低于劳动者本人工资的百分之一百五十支付加班工资;(二)休息日工作不能安排同等时间补休的,按照不低于劳动者本人工资的百分之二百支付加班工资;(三)法定节假日工作的,按照不低于劳动者本人工资的百分之三百支付加班工资。
按项核对办理要求
-/
def check_0abbfd823baa_14 : Rule :=
  ⟨"用人单位安排劳动者在法定工作时间以外工作的,应当按照下列标准支付劳动者加班工资:", .duty, ["工作日延长工作时间的,按照不低于劳动者本人工资的百分之一百五十支付加班工资", "休息日工作不能安排同等时间补休的,按照不低于劳动者本人工资的百分之二百支付加班工资", "法定节假日工作的,按照不低于劳动者本人工资的百分之三百支付加班工资"]⟩
theorem rule_0abbfd823baa_14 (i : Nat) (e : Evidence) :
    review check_0abbfd823baa_14 i e = positive check_0abbfd823baa_14.mode ↔
    e.scope check_0abbfd823baa_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0abbfd823baa_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0abbfd823baa_14 i e
example : tests check_0abbfd823baa_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第十九条（节选）　协商确定工资水平应当参考下列因素：（一）地区、行业、企业的人工成本水平和职工工资水平；（二）企业劳动生产率、经济效益和上年度职工工资总额；（三）省人民政府发布的年度企业工资指导线和当地人民政府发布的年度劳动力市场工资指导价位；（四）当地城市居民消费价格指数；（五）当地劳动力市场供求状况；（六）其他与工资集体协商有关的因素。
按项核对办理要求
-/
def check_99a20e2e8c05_19 : Rule :=
  ⟨"协商确定工资水平应当参考下列因素：", .duty, ["地区、行业、企业的人工成本水平和职工工资水平", "企业劳动生产率、经济效益和上年度职工工资总额", "省人民政府发布的年度企业工资指导线和当地人民政府发布的年度劳动力市场工资指导价位", "当地城市居民消费价格指数", "当地劳动力市场供求状况", "其他与工资集体协商有关的因素"]⟩
theorem rule_99a20e2e8c05_19 (i : Nat) (e : Evidence) :
    review check_99a20e2e8c05_19 i e = positive check_99a20e2e8c05_19.mode ↔
    e.scope check_99a20e2e8c05_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99a20e2e8c05_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_99a20e2e8c05_19 i e
example : tests check_99a20e2e8c05_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第十五条（节选）　集体合同一般包括以下内容：（一）劳动报酬；（二）工作时间；（三）休息休假；（四）职业技能培训；（五）社会保险和福利；（六）女职工及未成年工的特殊保护；（七）劳动安全卫生；（八）经济性裁员的程序和条件；（九）劳动纪律；（十）合同期限；（十一）变更、解除、终止集体合同的协商程序；（十二）双方履行集体合同的权利和义务；（十三）履行集体合同发生争议时协商处理的约定；（十四）违约责任；（十五）双方约定的其他事项。
按项核对列明范围
-/
def check_2ad3164c83ee_15 : Rule :=
  ⟨"集体合同一般包括以下内容：", .includeItem, ["劳动报酬", "工作时间", "休息休假", "职业技能培训", "社会保险和福利", "女职工及未成年工的特殊保护", "劳动安全卫生", "经济性裁员的程序和条件", "劳动纪律", "合同期限", "变更、解除、终止集体合同的协商程序", "双方履行集体合同的权利和义务", "履行集体合同发生争议时协商处理的约定", "违约责任", "双方约定的其他事项"]⟩
theorem rule_2ad3164c83ee_15 (i : Nat) (e : Evidence) :
    review check_2ad3164c83ee_15 i e = positive check_2ad3164c83ee_15.mode ↔
    e.scope check_2ad3164c83ee_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ad3164c83ee_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2ad3164c83ee_15 i e
example : tests check_2ad3164c83ee_15 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第七十条（节选）　县级以上人民政府及其有关部门应当加强市场监管，维护市场秩序，根据职责权限和分工查处下列违法行为:（一）制售假冒伪劣商品等危害生产经营秩序的；（二）偷税、骗税、骗汇、制贩假币、非法集资等危害金融税收秩序的；（三）在工程建设中弄虚作假，转包、违法分包等危害建筑市场秩序的；（四）侵犯专利权、商标权、版权等知识产权的；（五）采取不正当竞争或者垄断等行为破坏市场秩序的；（六）其他侵害市场主体合法权益、破坏市场秩序的。
按项核对办理要求
-/
def check_7d5f79c19065_70 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当加强市场监管，维护市场秩序，根据职责权限和分工查处下列违法行为:", .duty, ["制售假冒伪劣商品等危害生产经营秩序的", "偷税、骗税、骗汇、制贩假币、非法集资等危害金融税收秩序的", "在工程建设中弄虚作假，转包、违法分包等危害建筑市场秩序的", "侵犯专利权、商标权、版权等知识产权的", "采取不正当竞争或者垄断等行为破坏市场秩序的", "其他侵害市场主体合法权益、破坏市场秩序的"]⟩
theorem rule_7d5f79c19065_70 (i : Nat) (e : Evidence) :
    review check_7d5f79c19065_70 i e = positive check_7d5f79c19065_70.mode ↔
    e.scope check_7d5f79c19065_70.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7d5f79c19065_70 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7d5f79c19065_70 i e
example : tests check_7d5f79c19065_70 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第二十条（节选）　〔信息提供〕有关机关和组织按照下列规定提供公共信用信息：（一）县级行政机关向设区的市行政机关提供；（二）省、设区的市行政机关、司法机关向本级公共信用信息工作机构提供；（三）行使管理公共事务职能的组织向其行政主管部门或者省、设区的市公共信用信息工作机构提供。
按项核对办理规定
-/
def check_dc5012fa6e24_20 : Rule :=
  ⟨"〔信息提供〕有关机关和组织按照下列规定提供公共信用信息：", .standard, ["县级行政机关向设区的市行政机关提供", "省、设区的市行政机关、司法机关向本级公共信用信息工作机构提供", "行使管理公共事务职能的组织向其行政主管部门或者省、设区的市公共信用信息工作机构提供"]⟩
theorem rule_dc5012fa6e24_20 (i : Nat) (e : Evidence) :
    review check_dc5012fa6e24_20 i e = positive check_dc5012fa6e24_20.mode ↔
    e.scope check_dc5012fa6e24_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc5012fa6e24_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc5012fa6e24_20 i e
example : tests check_dc5012fa6e24_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第四十条（节选）　下列超限运输不可解体物品的车辆，应当制定护送方案：（一）车货总高度从地面算起超过4.5米；（二）总宽度超过3.75米，或者总长度超过28米；（三）车货总质量超过100000千克；（四）其他可能严重影响公路完好、安全、畅通情形的。
按项核对办理要求
-/
def check_d932bb9df816_40 : Rule :=
  ⟨"下列超限运输不可解体物品的车辆，应当制定护送方案：", .duty, ["车货总高度从地面算起超过4.5米", "总宽度超过3.75米，或者总长度超过28米", "车货总质量超过100000千克", "其他可能严重影响公路完好、安全、畅通情形的"]⟩
theorem rule_d932bb9df816_40 (i : Nat) (e : Evidence) :
    review check_d932bb9df816_40 i e = positive check_d932bb9df816_40.mode ↔
    e.scope check_d932bb9df816_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d932bb9df816_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d932bb9df816_40 i e
example : tests check_d932bb9df816_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第二十四条（节选）　承运不可解体物资、设备的超限运输车辆，需要在公路上行驶的，承运人应当持有关资料向始发地交通运输主管部门提出书面申请，由交通运输主管部门按照下列规定，办理《超限运输车辆通行证》，实行一证通行：（一）在县（市、区）行政区域内行驶的，由县（市、区）交通运输主管部门审核发证；（二）跨县（市、区）行政区域行驶的，由设区的市交通运输主管部门审核发证；（三）跨设区的市行政区域、跨省（自治区、直辖市）行驶的，由省交通运输主管部门审核发证。
按项核对办理要求
-/
def check_ac112346eb59_24 : Rule :=
  ⟨"承运不可解体物资、设备的超限运输车辆，需要在公路上行驶的，承运人应当持有关资料向始发地交通运输主管部门提出书面申请，由交通运输主管部门按照下列规定，办理《超限运输车辆通行证》，实行一证通行：", .duty, ["在县（市、区）行政区域内行驶的，由县（市、区）交通运输主管部门审核发证", "跨县（市、区）行政区域行驶的，由设区的市交通运输主管部门审核发证", "跨设区的市行政区域、跨省（自治区、直辖市）行驶的，由省交通运输主管部门审核发证"]⟩
theorem rule_ac112346eb59_24 (i : Nat) (e : Evidence) :
    review check_ac112346eb59_24 i e = positive check_ac112346eb59_24.mode ↔
    e.scope check_ac112346eb59_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac112346eb59_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ac112346eb59_24 i e
example : tests check_ac112346eb59_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第二十三条（节选）　在华山风景名胜区内进行下列活动，应当经华山风景名胜区管理机构审核后，依照有关法律、法规的规定，报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_c4b4f35d218b_23 : Rule :=
  ⟨"在华山风景名胜区内进行下列活动，应当经华山风景名胜区管理机构审核后，依照有关法律、法规的规定，报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_c4b4f35d218b_23 (i : Nat) (e : Evidence) :
    review check_c4b4f35d218b_23 i e = positive check_c4b4f35d218b_23.mode ↔
    e.scope check_c4b4f35d218b_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4b4f35d218b_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c4b4f35d218b_23 i e
example : tests check_c4b4f35d218b_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第三十一条（节选）　在历史文化名城、名镇、名村，以及历史文化街区、历史地段和传统村落保护范围内进行下列活动，应当制订保护方案，并依照有关法律、法规的规定办理相关手续：（一）改变园林绿地、河湖水系等自然状态的活动；（二）在核心保护范围内进行影视摄制、举办大型群众性活动；（三）其他影响传统格局、历史风貌或者历史建筑的活动。
按项核对办理要求
-/
def check_d3e0ed22b841_31 : Rule :=
  ⟨"在历史文化名城、名镇、名村，以及历史文化街区、历史地段和传统村落保护范围内进行下列活动，应当制订保护方案，并依照有关法律、法规的规定办理相关手续：", .duty, ["改变园林绿地、河湖水系等自然状态的活动", "在核心保护范围内进行影视摄制、举办大型群众性活动", "其他影响传统格局、历史风貌或者历史建筑的活动"]⟩
theorem rule_d3e0ed22b841_31 (i : Nat) (e : Evidence) :
    review check_d3e0ed22b841_31 i e = positive check_d3e0ed22b841_31.mode ↔
    e.scope check_d3e0ed22b841_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3e0ed22b841_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3e0ed22b841_31 i e
example : tests check_d3e0ed22b841_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第十二条（节选）　对古树按照下列标准实行分级保护：（一）树龄五百年以上的，实行一级保护；（二）树龄三百年以上不满五百年的，实行二级保护；（三）树龄一百年以上不满三百年的，实行三级保护。
按项核对办理规定
-/
def check_b81869629ec6_12 : Rule :=
  ⟨"对古树按照下列标准实行分级保护：", .standard, ["树龄五百年以上的，实行一级保护", "树龄三百年以上不满五百年的，实行二级保护", "树龄一百年以上不满三百年的，实行三级保护"]⟩
theorem rule_b81869629ec6_12 (i : Nat) (e : Evidence) :
    review check_b81869629ec6_12 i e = positive check_b81869629ec6_12.mode ↔
    e.scope check_b81869629ec6_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b81869629ec6_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b81869629ec6_12 i e
example : tests check_b81869629ec6_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第三十七条（节选）　省、设区的市司法行政部门应当就下列事项，对司法鉴定机构和司法鉴定人进行监督、检查：（一）遵守司法鉴定管理法律法规的情况；（二）执行司法鉴定程序规则、技术标准和操作规范情况；（三）业务开展和鉴定质量情况；（四）遵守职业道德和执业纪律情况；（五）制定和执行管理制度情况；（六）法律法规规定的其他事项。
按项核对办理要求
-/
def check_081fce7e2528_37 : Rule :=
  ⟨"省、设区的市司法行政部门应当就下列事项，对司法鉴定机构和司法鉴定人进行监督、检查：", .duty, ["遵守司法鉴定管理法律法规的情况", "执行司法鉴定程序规则、技术标准和操作规范情况", "业务开展和鉴定质量情况", "遵守职业道德和执业纪律情况", "制定和执行管理制度情况", "法律法规规定的其他事项"]⟩
theorem rule_081fce7e2528_37 (i : Nat) (e : Evidence) :
    review check_081fce7e2528_37 i e = positive check_081fce7e2528_37.mode ↔
    e.scope check_081fce7e2528_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_081fce7e2528_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_081fce7e2528_37 i e
example : tests check_081fce7e2528_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第二十条（节选）　对规范性文件进行审查，发现存在下列明显不适当情形的，应当提出意见：（一）明显违背社会主义核心价值观和公序良俗；（二）对公民、法人或者其他组织的权利义务的规定明显不合理；（三）采取的措施与其目的不符合比例原则；（四）因现实情况发生重大变化而不宜继续施行；（五）其他明显不适当的情形。
按项核对办理要求
-/
def check_94ecc577ad9b_20 : Rule :=
  ⟨"对规范性文件进行审查，发现存在下列明显不适当情形的，应当提出意见：", .duty, ["明显违背社会主义核心价值观和公序良俗", "对公民、法人或者其他组织的权利义务的规定明显不合理", "采取的措施与其目的不符合比例原则", "因现实情况发生重大变化而不宜继续施行", "其他明显不适当的情形"]⟩
theorem rule_94ecc577ad9b_20 (i : Nat) (e : Evidence) :
    review check_94ecc577ad9b_20 i e = positive check_94ecc577ad9b_20.mode ↔
    e.scope check_94ecc577ad9b_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94ecc577ad9b_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_94ecc577ad9b_20 i e
example : tests check_94ecc577ad9b_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第二十四条（节选）　制定机关未按照审查意见或者处理计划对规范性文件予以修改、废止的，备案审查机构应当依法向常委会主任会议提出下列议案、建议，由常委会主任会议决定提请常委会审议决定：（一）要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善，或者要求制定机关进行清理；（三）依法予以撤销；（四）依法作出解释。
按项核对办理要求
-/
def check_94ecc577ad9b_24 : Rule :=
  ⟨"制定机关未按照审查意见或者处理计划对规范性文件予以修改、废止的，备案审查机构应当依法向常委会主任会议提出下列议案、建议，由常委会主任会议决定提请常委会审议决定：", .duty, ["要求制定机关限期修改或者废止", "要求制定机关自行修改完善，或者要求制定机关进行清理", "依法予以撤销", "依法作出解释"]⟩
theorem rule_94ecc577ad9b_24 (i : Nat) (e : Evidence) :
    review check_94ecc577ad9b_24 i e = positive check_94ecc577ad9b_24.mode ↔
    e.scope check_94ecc577ad9b_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94ecc577ad9b_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_94ecc577ad9b_24 i e
example : tests check_94ecc577ad9b_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第七条（节选）　省人民代表大会及其常务委员会可以就下列事项制定地方性法规：（一）为执行法律、行政法规，需要根据本省实际情况作具体规定的事项；（二）法律规定由省人民代表大会或者省人民代表大会常务委员会作出规定的事项；（三）属于地方性事务需要制定地方性法规的事项；（四）除《中华人民共和国立法法》第十一条规定的事项外，其他尚未制定法律、行政法规，根据需要可以先行制定地方性法规的事项。
按项核对地方立法事项
-/
def check_83bf6fcfef56_7 : Rule :=
  ⟨"省人民代表大会及其常务委员会可以就下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规，需要根据本省实际情况作具体规定的事项", "法律规定由省人民代表大会或者省人民代表大会常务委员会作出规定的事项", "属于地方性事务需要制定地方性法规的事项", "除《中华人民共和国立法法》第十一条规定的事项外，其他尚未制定法律、行政法规，根据需要可以先行制定地方性法规的事项"]⟩
theorem rule_83bf6fcfef56_7 (i : Nat) (e : Evidence) :
    review check_83bf6fcfef56_7 i e = positive check_83bf6fcfef56_7.mode ↔
    e.scope check_83bf6fcfef56_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_83bf6fcfef56_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_83bf6fcfef56_7 i e
example : tests check_83bf6fcfef56_7 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第八条（节选）　下列事项，由省人民代表大会制定地方性法规：（一）法律规定应当由省人民代表大会制定地方性法规的事项；（二）涉及省人民代表大会职权的事项；（三）涉及本省行政区域特别重大事项。
按项核对地方立法事项
-/
def check_83bf6fcfef56_8 : Rule :=
  ⟨"下列事项，由省人民代表大会制定地方性法规：", .legislation, ["法律规定应当由省人民代表大会制定地方性法规的事项", "涉及省人民代表大会职权的事项", "涉及本省行政区域特别重大事项"]⟩
theorem rule_83bf6fcfef56_8 (i : Nat) (e : Evidence) :
    review check_83bf6fcfef56_8 i e = positive check_83bf6fcfef56_8.mode ↔
    e.scope check_83bf6fcfef56_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_83bf6fcfef56_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_83bf6fcfef56_8 i e
example : tests check_83bf6fcfef56_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第三十条（节选）　总体规划审批机关应当对近期建设规划是否符合下列要求进行审查：（一）城乡一体化建设规划、城市总体规划、镇总体规划、土地利用总体规划和年度计划的要求；（二）优先安排基础设施、公共服务设施和保障性住房的建设；（三）保护自然资源、生态环境和历史文化遗产的要求；（四）国家规定的其他强制性内容的要求。
按项核对办理要求
-/
def check_ec7ce2025d74_30 : Rule :=
  ⟨"总体规划审批机关应当对近期建设规划是否符合下列要求进行审查：", .duty, ["城乡一体化建设规划、城市总体规划、镇总体规划、土地利用总体规划和年度计划的要求", "优先安排基础设施、公共服务设施和保障性住房的建设", "保护自然资源、生态环境和历史文化遗产的要求", "国家规定的其他强制性内容的要求"]⟩
theorem rule_ec7ce2025d74_30 (i : Nat) (e : Evidence) :
    review check_ec7ce2025d74_30 i e = positive check_ec7ce2025d74_30.mode ↔
    e.scope check_ec7ce2025d74_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ec7ce2025d74_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ec7ce2025d74_30 i e
example : tests check_ec7ce2025d74_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第十二条（节选）　其他实行城市管理综合执法的事项，应当同时符合以下条件：（一）与群众生产生活密切相关的；（二）执法频率高的；（三）多部门执法扰民问题突出的；（四）专业技术要求适宜的；（五）与城市管理密切相关且需要集中行使的。
按项核对办理要求
-/
def check_472d861e4bd9_12 : Rule :=
  ⟨"其他实行城市管理综合执法的事项，应当同时符合以下条件：", .duty, ["与群众生产生活密切相关的", "执法频率高的", "多部门执法扰民问题突出的", "专业技术要求适宜的", "与城市管理密切相关且需要集中行使的"]⟩
theorem rule_472d861e4bd9_12 (i : Nat) (e : Evidence) :
    review check_472d861e4bd9_12 i e = positive check_472d861e4bd9_12.mode ↔
    e.scope check_472d861e4bd9_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_472d861e4bd9_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_472d861e4bd9_12 i e
example : tests check_472d861e4bd9_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第二十三条（节选）　职工、城镇个体劳动者或者退休人员死亡后，基本养老保险费个人缴纳部分可以依法由继承人按下列规定继承：（一）职工死亡的，其基本养老保险费个人缴纳部分及利息可以全额继承；（二）城镇个体劳动者在达到职工法定退休年龄前死亡的，其缴纳的基本养老保险费及利息可以全额继承；（三）按月领取基本养老金的退休人员和城镇个体劳动者死亡的，其个人账户储存额中个人缴纳部分及利息的余额可以继承。
按项核对可选方式
-/
def check_2445d4f8a228_23 : Rule :=
  ⟨"职工、城镇个体劳动者或者退休人员死亡后，基本养老保险费个人缴纳部分可以依法由继承人按下列规定继承：", .option, ["职工死亡的，其基本养老保险费个人缴纳部分及利息可以全额继承", "城镇个体劳动者在达到职工法定退休年龄前死亡的，其缴纳的基本养老保险费及利息可以全额继承", "按月领取基本养老金的退休人员和城镇个体劳动者死亡的，其个人账户储存额中个人缴纳部分及利息的余额可以继承"]⟩
theorem rule_2445d4f8a228_23 (i : Nat) (e : Evidence) :
    review check_2445d4f8a228_23 i e = positive check_2445d4f8a228_23.mode ↔
    e.scope check_2445d4f8a228_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2445d4f8a228_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2445d4f8a228_23 i e
example : tests check_2445d4f8a228_23 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第二十条（节选）　常务委员会对国民经济和社会发展计划的执行情况重点监督下列内容：（一）国民经济和社会发展计划主要指标的完成情况；（二）国民经济和社会发展的主要措施的落实情况；（三）城乡居民收入和社会保障情况；（四）重大建设项目的进展情况；（五）生态建设和环境保护主要指标的完成情况；（六）资源开发利用和节能降耗情况；（七）法律法规和全国人民代表大会常务委员会、省人民代表大会常务委员会有关决定规定的其他需要重点监督的内容；（八）常务委员会认为应当重点监督的内容。
按项核对审议与决定事项
-/
def check_221747cf4789_20 : Rule :=
  ⟨"常务委员会对国民经济和社会发展计划的执行情况重点监督下列内容：", .agenda, ["国民经济和社会发展计划主要指标的完成情况", "国民经济和社会发展的主要措施的落实情况", "城乡居民收入和社会保障情况", "重大建设项目的进展情况", "生态建设和环境保护主要指标的完成情况", "资源开发利用和节能降耗情况", "法律法规和全国人民代表大会常务委员会、省人民代表大会常务委员会有关决定规定的其他需要重点监督的内容", "常务委员会认为应当重点监督的内容"]⟩
theorem rule_221747cf4789_20 (i : Nat) (e : Evidence) :
    review check_221747cf4789_20 i e = positive check_221747cf4789_20.mode ↔
    e.scope check_221747cf4789_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_221747cf4789_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_221747cf4789_20 i e
example : tests check_221747cf4789_20 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第六十六条（节选）　常务委员会行使监督职权中的下列事项，应当向本级人大代表通报并向社会公布：（一）常务委员会年度监督工作计划；（二）常务委员会听取的专项工作报告、财政经济的有关报告、执法检查报告及审议意见；（三）常务委员会作出的有关决议、决定；（四）人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况、执法检查报告研究处理情况或者执行决议情况的报告；（五）其他应当通报并公布的事项。
按项核对办理要求
-/
def check_221747cf4789_66 : Rule :=
  ⟨"常务委员会行使监督职权中的下列事项，应当向本级人大代表通报并向社会公布：", .duty, ["常务委员会年度监督工作计划", "常务委员会听取的专项工作报告、财政经济的有关报告、执法检查报告及审议意见", "常务委员会作出的有关决议、决定", "人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况、执法检查报告研究处理情况或者执行决议情况的报告", "其他应当通报并公布的事项"]⟩
theorem rule_221747cf4789_66 (i : Nat) (e : Evidence) :
    review check_221747cf4789_66 i e = positive check_221747cf4789_66.mode ↔
    e.scope check_221747cf4789_66.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_221747cf4789_66 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_221747cf4789_66 i e
example : tests check_221747cf4789_66 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第四十七条（节选）　工会组织合并、分立或者依法撤销，其财产、经费按照下列情形处理：（一）工会组织合并的，归合并后的工会所有；（二）工会组织分立的，按照规定比例合理分配；（三）工会组织依法撤销的，应当进行清算，剩余部分移交上一级工会处置。
按项核对办理规定
-/
def check_1e5dcf0eaa52_47 : Rule :=
  ⟨"工会组织合并、分立或者依法撤销，其财产、经费按照下列情形处理：", .standard, ["工会组织合并的，归合并后的工会所有", "工会组织分立的，按照规定比例合理分配", "工会组织依法撤销的，应当进行清算，剩余部分移交上一级工会处置"]⟩
theorem rule_1e5dcf0eaa52_47 (i : Nat) (e : Evidence) :
    review check_1e5dcf0eaa52_47 i e = positive check_1e5dcf0eaa52_47.mode ↔
    e.scope check_1e5dcf0eaa52_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e5dcf0eaa52_47 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e5dcf0eaa52_47 i e
example : tests check_1e5dcf0eaa52_47 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第六条（节选）　在本省行政区域内进行下列工程建设项目，包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，达到本办法第十二条、第十三条、第十四条规定的规模标准的，必须进行招标：（一）关系社会公共利益、公众安全的基础建设项目和公共事业项目；（二）使用国有资金投资或者国家融资的项目；（三）使用国际组织或者外国政府资金的项目。
按项核对办理要求
-/
def check_cea0dbc5abea_6 : Rule :=
  ⟨"在本省行政区域内进行下列工程建设项目，包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，达到本办法第十二条、第十三条、第十四条规定的规模标准的，必须进行招标：", .duty, ["关系社会公共利益、公众安全的基础建设项目和公共事业项目", "使用国有资金投资或者国家融资的项目", "使用国际组织或者外国政府资金的项目"]⟩
theorem rule_cea0dbc5abea_6 (i : Nat) (e : Evidence) :
    review check_cea0dbc5abea_6 i e = positive check_cea0dbc5abea_6.mode ↔
    e.scope check_cea0dbc5abea_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cea0dbc5abea_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cea0dbc5abea_6 i e
example : tests check_cea0dbc5abea_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第二十七条（节选）　下列事项应当由村民小组会议讨论决定:（一）村民小组集体所有土地的承包、调整方案；（二）村民小组集体经济所得收益的分配和使用；（三）村民小组集体所有土地征地补偿费的使用、分配方案；（四）村民小组所属的企业和其他财产的经营管理；（五）需要村民小组会议讨论决定的其他涉及本组村民利益的事项。
按项核对办理要求
-/
def check_30bb1f1dd100_27 : Rule :=
  ⟨"下列事项应当由村民小组会议讨论决定:", .duty, ["村民小组集体所有土地的承包、调整方案", "村民小组集体经济所得收益的分配和使用", "村民小组集体所有土地征地补偿费的使用、分配方案", "村民小组所属的企业和其他财产的经营管理", "需要村民小组会议讨论决定的其他涉及本组村民利益的事项"]⟩
theorem rule_30bb1f1dd100_27 (i : Nat) (e : Evidence) :
    review check_30bb1f1dd100_27 i e = positive check_30bb1f1dd100_27.mode ↔
    e.scope check_30bb1f1dd100_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_30bb1f1dd100_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_30bb1f1dd100_27 i e
example : tests check_30bb1f1dd100_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第十七条（节选）　农村集体经济组织在其农民集体所有土地上修建小型水库，应当符合所在流域、区域的水资源综合规划，按照以下规定向水行政主管部门提出申请，经审查批准后方可开工建设：（一）水库库容在十万立方米以上一百万立方米以下的，由县（市、区）水行政主管部门审查批准，并报设区的市水行政主管部门备案；（二）水库库容在一百万立方米以上一千万立方米以下的，由设区的市水行政主管部门审查批准，并报省水行政主管部门备案。
按项核对办理要求
-/
def check_c8ac1cd755d4_17 : Rule :=
  ⟨"农村集体经济组织在其农民集体所有土地上修建小型水库，应当符合所在流域、区域的水资源综合规划，按照以下规定向水行政主管部门提出申请，经审查批准后方可开工建设：", .duty, ["水库库容在十万立方米以上一百万立方米以下的，由县（市、区）水行政主管部门审查批准，并报设区的市水行政主管部门备案", "水库库容在一百万立方米以上一千万立方米以下的，由设区的市水行政主管部门审查批准，并报省水行政主管部门备案"]⟩
theorem rule_c8ac1cd755d4_17 (i : Nat) (e : Evidence) :
    review check_c8ac1cd755d4_17 i e = positive check_c8ac1cd755d4_17.mode ↔
    e.scope check_c8ac1cd755d4_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8ac1cd755d4_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c8ac1cd755d4_17 i e
example : tests check_c8ac1cd755d4_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第三十六条（节选）　在草原上修建直接为保护草原和畜牧业生产服务的工程设施确需使用草原的，依照下列规定的权限办理：（一）使用草原二十公顷以上的，由省草原行政主管部门审批；（二）使用草原五公顷以上不足二十公顷的，由设区的市草原行政主管部门审批；（三）使用草原不足五公顷的，由县级草原行政主管部门审批。
按项核对办理规定
-/
def check_f7d01ea47b07_36 : Rule :=
  ⟨"在草原上修建直接为保护草原和畜牧业生产服务的工程设施确需使用草原的，依照下列规定的权限办理：", .standard, ["使用草原二十公顷以上的，由省草原行政主管部门审批", "使用草原五公顷以上不足二十公顷的，由设区的市草原行政主管部门审批", "使用草原不足五公顷的，由县级草原行政主管部门审批"]⟩
theorem rule_f7d01ea47b07_36 (i : Nat) (e : Evidence) :
    review check_f7d01ea47b07_36 i e = positive check_f7d01ea47b07_36.mode ↔
    e.scope check_f7d01ea47b07_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7d01ea47b07_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f7d01ea47b07_36 i e
example : tests check_f7d01ea47b07_36 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第九条（节选）　已注册登记的机动车加装其他燃料系统申请变更登记时，应当提交下列证明，并交验机动车：（一）机动车所有人的身份证明；（二）机动车登记证书；（三）机动车行驶证；（四）加装其他燃料系统的合格证明。
按项核对办理要求
-/
def check_d4eb0b0ee6bd_9 : Rule :=
  ⟨"已注册登记的机动车加装其他燃料系统申请变更登记时，应当提交下列证明，并交验机动车：", .duty, ["机动车所有人的身份证明", "机动车登记证书", "机动车行驶证", "加装其他燃料系统的合格证明"]⟩
theorem rule_d4eb0b0ee6bd_9 (i : Nat) (e : Evidence) :
    review check_d4eb0b0ee6bd_9 i e = positive check_d4eb0b0ee6bd_9.mode ↔
    e.scope check_d4eb0b0ee6bd_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4eb0b0ee6bd_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4eb0b0ee6bd_9 i e
example : tests check_d4eb0b0ee6bd_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第二十八条（节选）　设置道路限速标志应当符合国家标准和道路交通安全、畅通的要求，并遵守下列规定：(一)不划道路中心线的道路，最高时速城市道路为每小时30公里，公路为每小时40公里；(二)同方向只有1条机动车道的道路，最高时速城市道路为每小时50公里，公路为每小时70公里；(三)同方向有2条以上机动车车道的道路，最高时速城市道路为每小时70公里，公路为每小时80公里；(四)高速公路同方向2条车道的，左侧车道的最低时速为每小时100公里；(五)高速公路同方向3条以上车道的，最左侧车道的最低时速为每小时110公里，中间车道的最低时速为每小时90公里。
按项核对办理要求
-/
def check_d4eb0b0ee6bd_28 : Rule :=
  ⟨"设置道路限速标志应当符合国家标准和道路交通安全、畅通的要求，并遵守下列规定：", .duty, ["不划道路中心线的道路，最高时速城市道路为每小时30公里，公路为每小时40公里", "同方向只有1条机动车道的道路，最高时速城市道路为每小时50公里，公路为每小时70公里", "同方向有2条以上机动车车道的道路，最高时速城市道路为每小时70公里，公路为每小时80公里", "高速公路同方向2条车道的，左侧车道的最低时速为每小时100公里", "高速公路同方向3条以上车道的，最左侧车道的最低时速为每小时110公里，中间车道的最低时速为每小时90公里"]⟩
theorem rule_d4eb0b0ee6bd_28 (i : Nat) (e : Evidence) :
    review check_d4eb0b0ee6bd_28 i e = positive check_d4eb0b0ee6bd_28.mode ↔
    e.scope check_d4eb0b0ee6bd_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4eb0b0ee6bd_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4eb0b0ee6bd_28 i e
example : tests check_d4eb0b0ee6bd_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第十二条（节选）　县级以上人民政府鼓励企业增加就业岗位，扶持失业人员和残疾人就业，对下列企业、人员依法给予税收优惠：（一）吸纳符合国家规定条件的失业人员达到规定要求的企业；（二）失业人员创办的中小企业；（三）安置残疾人员达到规定比例或者集中使用残疾人的企业；（四）从事个体经营的符合国家规定条件的失业人员；（五）从事个体经营的残疾人；（六）国务院规定给予税收优惠的其他企业、人员。
按项核对政策支持
-/
def check_561be661a124_12 : Rule :=
  ⟨"县级以上人民政府鼓励企业增加就业岗位，扶持失业人员和残疾人就业，对下列企业、人员依法给予税收优惠：", .support, ["吸纳符合国家规定条件的失业人员达到规定要求的企业", "失业人员创办的中小企业", "安置残疾人员达到规定比例或者集中使用残疾人的企业", "从事个体经营的符合国家规定条件的失业人员", "从事个体经营的残疾人", "国务院规定给予税收优惠的其他企业、人员"]⟩
theorem rule_561be661a124_12 (i : Nat) (e : Evidence) :
    review check_561be661a124_12 i e = positive check_561be661a124_12.mode ↔
    e.scope check_561be661a124_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_561be661a124_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_561be661a124_12 i e
example : tests check_561be661a124_12 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第十一条（节选）　从事下列建筑活动的单位，必须具备相应的条件，按规定向住房和城乡建设主管部门申请并取得相应的资质证书：（一）建设工程的勘察、设计；（二）建筑施工；（三）建设工程监理。
按项核对办理要求
-/
def check_7e62a9b07b49_11 : Rule :=
  ⟨"从事下列建筑活动的单位，必须具备相应的条件，按规定向住房和城乡建设主管部门申请并取得相应的资质证书：", .duty, ["建设工程的勘察、设计", "建筑施工", "建设工程监理"]⟩
theorem rule_7e62a9b07b49_11 (i : Nat) (e : Evidence) :
    review check_7e62a9b07b49_11 i e = positive check_7e62a9b07b49_11.mode ↔
    e.scope check_7e62a9b07b49_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7e62a9b07b49_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7e62a9b07b49_11 i e
example : tests check_7e62a9b07b49_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第二十二条（节选）　森林公园内不得从事下列建设活动：（一）建设损害森林风景资源、妨碍游览、污染环境的工程设施，设立各类开发区，修建别墅；（二）在森林公园生态保护区和游览区内修建宾馆、疗养院以及与森林风景资源保护无关的其他建筑物；(三)擅自修建人造景观或者景点；(四)其他损害森林风景资源的建设活动。
按项核对明列禁止
-/
def check_47c4715ba7f8_22 : Rule :=
  ⟨"森林公园内不得从事下列建设活动：", .ban, ["建设损害森林风景资源、妨碍游览、污染环境的工程设施，设立各类开发区，修建别墅", "在森林公园生态保护区和游览区内修建宾馆、疗养院以及与森林风景资源保护无关的其他建筑物", "擅自修建人造景观或者景点", "其他损害森林风景资源的建设活动"]⟩
theorem rule_47c4715ba7f8_22 (i : Nat) (e : Evidence) :
    review check_47c4715ba7f8_22 i e = positive check_47c4715ba7f8_22.mode ↔
    e.scope check_47c4715ba7f8_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_47c4715ba7f8_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_47c4715ba7f8_22 i e
example : tests check_47c4715ba7f8_22 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第二十三条（节选）　气候可行性论证应当客观、真实、完整，包括下列内容：（一）规划或者建设项目概况和技术要求；（二）基础资料来源及其代表性、可靠性说明，现场探测所取得的资料及探测仪器、探测方法、探测环境和探测数据有效性的说明；（三）气候可行性论证所依据的标准、规范和方法；（四）规划或者建设项目所在地的气候背景分析；（五）气候适宜性、风险性以及可能对局地气候产生影响的评估，极端天气气候事件出现概率；（六）预防或者减轻气候影响的对策和建议；（七）论证结论和适用性说明；（八）其他有关内容。
按项核对办理要求
-/
def check_d97334135891_23 : Rule :=
  ⟨"气候可行性论证应当客观、真实、完整，包括下列内容：", .duty, ["规划或者建设项目概况和技术要求", "基础资料来源及其代表性、可靠性说明，现场探测所取得的资料及探测仪器、探测方法、探测环境和探测数据有效性的说明", "气候可行性论证所依据的标准、规范和方法", "规划或者建设项目所在地的气候背景分析", "气候适宜性、风险性以及可能对局地气候产生影响的评估，极端天气气候事件出现概率", "预防或者减轻气候影响的对策和建议", "论证结论和适用性说明", "其他有关内容"]⟩
theorem rule_d97334135891_23 (i : Nat) (e : Evidence) :
    review check_d97334135891_23 i e = positive check_d97334135891_23.mode ↔
    e.scope check_d97334135891_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d97334135891_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d97334135891_23 i e
example : tests check_d97334135891_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第十八条（节选）　在渭河干流及其支流河道管理范围内建设水工程，应当符合流域综合规划和相关专项规划，建设单位按照下列规定提出规划同意书申请：（一）在渭河干流及其重要支流上建设水工程，属黄河流域管理机构审查权限范围的，报黄河流域管理机构审查；（二）在渭河干流及其重要支流上建设其他水工程，报省水行政主管部门审查；（三）在渭河其他支流上建设水工程的，按照管理权限报设区的市、县（市、区）水行政主管部门审查。
按项核对办理要求
-/
def check_872bf1468634_18 : Rule :=
  ⟨"在渭河干流及其支流河道管理范围内建设水工程，应当符合流域综合规划和相关专项规划，建设单位按照下列规定提出规划同意书申请：", .duty, ["在渭河干流及其重要支流上建设水工程，属黄河流域管理机构审查权限范围的，报黄河流域管理机构审查", "在渭河干流及其重要支流上建设其他水工程，报省水行政主管部门审查", "在渭河其他支流上建设水工程的，按照管理权限报设区的市、县（市、区）水行政主管部门审查"]⟩
theorem rule_872bf1468634_18 (i : Nat) (e : Evidence) :
    review check_872bf1468634_18 i e = positive check_872bf1468634_18.mode ↔
    e.scope check_872bf1468634_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_872bf1468634_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_872bf1468634_18 i e
example : tests check_872bf1468634_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第五十六条（节选）　在渭河干流及其支流河道管理范围内采砂应当按照下列规定取得采砂许可证，并按照采砂许可证载明的区域、数量、期限及作业方式开采，接受水行政主管部门的监督管理：（一）在渭河干流河道管理范围内采砂的，向省水行政主管部门申领采砂许可证，属于黄河流域管理机构权限管理范围的，向黄河流域管理机构申领采砂许可证；（二）在渭河重要支流河道管理范围内采砂的，向设区的市水行政主管部门申领采砂许可证；（三）在渭河其他支流河道管理范围内采砂的，向县（市、区）水行政主管部门申领采砂许可证。
按项核对办理要求
-/
def check_872bf1468634_56 : Rule :=
  ⟨"在渭河干流及其支流河道管理范围内采砂应当按照下列规定取得采砂许可证，并按照采砂许可证载明的区域、数量、期限及作业方式开采，接受水行政主管部门的监督管理：", .duty, ["在渭河干流河道管理范围内采砂的，向省水行政主管部门申领采砂许可证，属于黄河流域管理机构权限管理范围的，向黄河流域管理机构申领采砂许可证", "在渭河重要支流河道管理范围内采砂的，向设区的市水行政主管部门申领采砂许可证", "在渭河其他支流河道管理范围内采砂的，向县（市、区）水行政主管部门申领采砂许可证"]⟩
theorem rule_872bf1468634_56 (i : Nat) (e : Evidence) :
    review check_872bf1468634_56 i e = positive check_872bf1468634_56.mode ↔
    e.scope check_872bf1468634_56.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_872bf1468634_56 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_872bf1468634_56 i e
example : tests check_872bf1468634_56 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第七十二条（节选）　渭河生态区的外围边界，按照下列规定确定：（一）城市核心区段从渭河河道堤坡脚向外延伸至200米；（二）城市规划区段从渭河河道堤坡脚向外延伸至1000米；（三）农村区段从渭河河道堤坡脚向外延伸至1500米。
按项核对办理规定
-/
def check_872bf1468634_72 : Rule :=
  ⟨"渭河生态区的外围边界，按照下列规定确定：", .standard, ["城市核心区段从渭河河道堤坡脚向外延伸至200米", "城市规划区段从渭河河道堤坡脚向外延伸至1000米", "农村区段从渭河河道堤坡脚向外延伸至1500米"]⟩
theorem rule_872bf1468634_72 (i : Nat) (e : Evidence) :
    review check_872bf1468634_72 i e = positive check_872bf1468634_72.mode ↔
    e.scope check_872bf1468634_72.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_872bf1468634_72 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_872bf1468634_72 i e
example : tests check_872bf1468634_72 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第十五条（节选）　物业服务区域按照下列标准进行具体划分：（一）按照物业项目的建设用地规划许可证确定的红线图范围划定；（二）物业主要配套设施设备和相关场地共用的，应当划分为一个物业服务区域，但其主要配套设施设备和相关场地能够分割并独立使用的，可以划分为不同的物业服务区域；（三）不同物业服务区域地理上自然相连的，可以合并为一个物业服务区域。
按项核对办理规定
-/
def check_8fbd45f5ed53_15 : Rule :=
  ⟨"物业服务区域按照下列标准进行具体划分：", .standard, ["按照物业项目的建设用地规划许可证确定的红线图范围划定", "物业主要配套设施设备和相关场地共用的，应当划分为一个物业服务区域，但其主要配套设施设备和相关场地能够分割并独立使用的，可以划分为不同的物业服务区域", "不同物业服务区域地理上自然相连的，可以合并为一个物业服务区域"]⟩
theorem rule_8fbd45f5ed53_15 (i : Nat) (e : Evidence) :
    review check_8fbd45f5ed53_15 i e = positive check_8fbd45f5ed53_15.mode ↔
    e.scope check_8fbd45f5ed53_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8fbd45f5ed53_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8fbd45f5ed53_15 i e
example : tests check_8fbd45f5ed53_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第二十九条（节选）　业主依法享有下列权利：(一)参加业主大会会议，发表意见，行使投票权；(二)选举业主委员会，并享有被选举权；(三)监督业主委员会或者物业管理委员会的工作和物业服务人履行物业服务合同；(四)对共有部分、共用设施设备和业主共有资金使用管理的知情权、决定权和监督权；(五)就制订或者修改管理规约、业主大会议事规则、物业服务合同及其他物业服务事项提出意见和建议；(六)法律、法规规定的其他权利。
按项核对权利行使
-/
def check_8fbd45f5ed53_29 : Rule :=
  ⟨"业主依法享有下列权利：", .right, ["参加业主大会会议，发表意见，行使投票权", "选举业主委员会，并享有被选举权", "监督业主委员会或者物业管理委员会的工作和物业服务人履行物业服务合同", "对共有部分、共用设施设备和业主共有资金使用管理的知情权、决定权和监督权", "就制订或者修改管理规约、业主大会议事规则、物业服务合同及其他物业服务事项提出意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_8fbd45f5ed53_29 (i : Nat) (e : Evidence) :
    review check_8fbd45f5ed53_29 i e = positive check_8fbd45f5ed53_29.mode ↔
    e.scope check_8fbd45f5ed53_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8fbd45f5ed53_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8fbd45f5ed53_29 i e
example : tests check_8fbd45f5ed53_29 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第十六条（节选）　秦始皇陵保护区域内的下列文物以及秦始皇陵的历史风貌和周边自然环境，应当依法予以保护：（一）封土和地宫；（二）内城、外城及相关遗址，包括内外城垣、寝殿、便殿、道路、园寺吏舍、门阙等相关遗址；（三）陪葬坑，包括兵马俑坑、石铠甲坑、铜车马坑、马厩坑、百戏俑坑、珍禽异兽坑、御府储藏坑等秦始皇陵陪葬坑；（四）陪葬墓、修陵人墓地；（五）陵园附属设施，包括防洪堤遗址、鱼池遗址、石料加工场遗址、丽邑遗址等；（六）陶俑、青铜器、玉器、金属器、陶器等各类遗物；（七）其他应当依法保护的文物。
按项核对办理要求
-/
def check_b8971c3d0208_16 : Rule :=
  ⟨"秦始皇陵保护区域内的下列文物以及秦始皇陵的历史风貌和周边自然环境，应当依法予以保护：", .duty, ["封土和地宫", "内城、外城及相关遗址，包括内外城垣、寝殿、便殿、道路、园寺吏舍、门阙等相关遗址", "陪葬坑，包括兵马俑坑、石铠甲坑、铜车马坑、马厩坑、百戏俑坑、珍禽异兽坑、御府储藏坑等秦始皇陵陪葬坑", "陪葬墓、修陵人墓地", "陵园附属设施，包括防洪堤遗址、鱼池遗址、石料加工场遗址、丽邑遗址等", "陶俑、青铜器、玉器、金属器、陶器等各类遗物", "其他应当依法保护的文物"]⟩
theorem rule_b8971c3d0208_16 (i : Nat) (e : Evidence) :
    review check_b8971c3d0208_16 i e = positive check_b8971c3d0208_16.mode ↔
    e.scope check_b8971c3d0208_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b8971c3d0208_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b8971c3d0208_16 i e
example : tests check_b8971c3d0208_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第三十五条（节选）　县级以上文化旅游行政主管部门可以采取政府购买服务的方式开展以下活动：（一）组织秦腔艺术优秀剧目惠民演出；（二）支持秦腔院团或者秦腔艺术社会组织的公益性演出活动；（三）开展秦腔艺术理论研究；（四）征集、购买优秀秦腔剧本；（五）秦腔艺术保护传承的其他公益性活动。
按项核对可选方式
-/
def check_e4bf013a2fbe_35 : Rule :=
  ⟨"县级以上文化旅游行政主管部门可以采取政府购买服务的方式开展以下活动：", .option, ["组织秦腔艺术优秀剧目惠民演出", "支持秦腔院团或者秦腔艺术社会组织的公益性演出活动", "开展秦腔艺术理论研究", "征集、购买优秀秦腔剧本", "秦腔艺术保护传承的其他公益性活动"]⟩
theorem rule_e4bf013a2fbe_35 (i : Nat) (e : Evidence) :
    review check_e4bf013a2fbe_35 i e = positive check_e4bf013a2fbe_35.mode ↔
    e.scope check_e4bf013a2fbe_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4bf013a2fbe_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e4bf013a2fbe_35 i e
example : tests check_e4bf013a2fbe_35 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第三十条（节选）　股份合作企业的税后利润应当按下列顺序分配：（一）弥补以前年度亏损；（二）提取百分之十的法定公积金，当法定公积金达到注册资本百分之五十时可不再提取；（三）提取百分之五至百分之十的法定公益金；（四）分配优先股股利；（五）经股东会或者股东代表会决议提取任意公积金；（六）分配普通股股利。
按项核对办理要求
-/
def check_10fc39ce3a38_30 : Rule :=
  ⟨"股份合作企业的税后利润应当按下列顺序分配：", .duty, ["弥补以前年度亏损", "提取百分之十的法定公积金，当法定公积金达到注册资本百分之五十时可不再提取", "提取百分之五至百分之十的法定公益金", "分配优先股股利", "经股东会或者股东代表会决议提取任意公积金", "分配普通股股利"]⟩
theorem rule_10fc39ce3a38_30 (i : Nat) (e : Evidence) :
    review check_10fc39ce3a38_30 i e = positive check_10fc39ce3a38_30.mode ↔
    e.scope check_10fc39ce3a38_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_10fc39ce3a38_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_10fc39ce3a38_30 i e
example : tests check_10fc39ce3a38_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第十五条（节选）　辅警招聘工作一般按照下列程序进行：（一）发布招聘公告；（二）组织报名和资格审查；（三）笔试、体能测评和面试；（四）体检；（五）考察；（六）公示拟聘用人员名单。
按项核对办理规定
-/
def check_e4fbd3fe73ca_15 : Rule :=
  ⟨"辅警招聘工作一般按照下列程序进行：", .standard, ["发布招聘公告", "组织报名和资格审查", "笔试、体能测评和面试", "体检", "考察", "公示拟聘用人员名单"]⟩
theorem rule_e4fbd3fe73ca_15 (i : Nat) (e : Evidence) :
    review check_e4fbd3fe73ca_15 i e = positive check_e4fbd3fe73ca_15.mode ↔
    e.scope check_e4fbd3fe73ca_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4fbd3fe73ca_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e4fbd3fe73ca_15 i e
example : tests check_e4fbd3fe73ca_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第十四条（节选）　任何单位或者个人不得制造、销售下列计量器具：（一）国家明令淘汰或者禁止使用的；（二）未经检定或者经检定不合格的；（三）以旧充新、以次充好、以不合格冒充合格的；（四）无检定合格印、证，无《计量器具型式批准证书》标志及编号，无产品标准代号，无生产厂名、厂址的；（五）伪造、冒用《计量器具型式批准证书》标志、编号、生产厂名、厂址的。
按项核对明列禁止
-/
def check_8f2b8b2069c3_14 : Rule :=
  ⟨"任何单位或者个人不得制造、销售下列计量器具：", .ban, ["国家明令淘汰或者禁止使用的", "未经检定或者经检定不合格的", "以旧充新、以次充好、以不合格冒充合格的", "无检定合格印、证，无《计量器具型式批准证书》标志及编号，无产品标准代号，无生产厂名、厂址的", "伪造、冒用《计量器具型式批准证书》标志、编号、生产厂名、厂址的"]⟩
theorem rule_8f2b8b2069c3_14 (i : Nat) (e : Evidence) :
    review check_8f2b8b2069c3_14 i e = positive check_8f2b8b2069c3_14.mode ↔
    e.scope check_8f2b8b2069c3_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f2b8b2069c3_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8f2b8b2069c3_14 i e
example : tests check_8f2b8b2069c3_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第二十五条（节选）　县级以上文化主管部门根据需要，采取下列措施，支持非物质文化遗产代表性传承人开展传承、传播活动：（一）提供必要的传承场所；（二）提供必要的经费，资助其开展授徒、传艺、交流等活动；（三）支持其参加社会公益性活动；（四）支持其开展传承、传播活动的其他措施。
按项核对政策支持
-/
def check_cd97ca87bbe7_25 : Rule :=
  ⟨"县级以上文化主管部门根据需要，采取下列措施，支持非物质文化遗产代表性传承人开展传承、传播活动：", .support, ["提供必要的传承场所", "提供必要的经费，资助其开展授徒、传艺、交流等活动", "支持其参加社会公益性活动", "支持其开展传承、传播活动的其他措施"]⟩
theorem rule_cd97ca87bbe7_25 (i : Nat) (e : Evidence) :
    review check_cd97ca87bbe7_25 i e = positive check_cd97ca87bbe7_25.mode ↔
    e.scope check_cd97ca87bbe7_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cd97ca87bbe7_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cd97ca87bbe7_25 i e
example : tests check_cd97ca87bbe7_25 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第三十四条（节选）　决算报告应当包括下列内容：(一)贯彻落实国家及本地区国民经济和社会发展重大方针政策和决策部署的主要情况;(二)重大收支政策落实情况;(三)收入和支出预算调整及决算情况，收支平衡情况及其与本级人民代表大会审议的年度预算执行报告所反映情况的差异及原因;(四)政府债务规模、结构、使用、偿还及其与本级人民代表大会审议的年度预算执行报告所反映情况的差异及原因，政府债券资金使用绩效总体情况;(五)重点支出和重大投资项目预算的执行情况及资金使用绩效总体情况;(六)财政管理与改革的推进情况;(七)上一年度预算执行和其他财政收支审计查出突出问题整改情况；(八)其他需要报告的事项。
按项核对办理要求
-/
def check_6fa6cdae210a_34 : Rule :=
  ⟨"决算报告应当包括下列内容：", .duty, ["贯彻落实国家及本地区国民经济和社会发展重大方针政策和决策部署的主要情况", "重大收支政策落实情况", "收入和支出预算调整及决算情况，收支平衡情况及其与本级人民代表大会审议的年度预算执行报告所反映情况的差异及原因", "政府债务规模、结构、使用、偿还及其与本级人民代表大会审议的年度预算执行报告所反映情况的差异及原因，政府债券资金使用绩效总体情况", "重点支出和重大投资项目预算的执行情况及资金使用绩效总体情况", "财政管理与改革的推进情况", "上一年度预算执行和其他财政收支审计查出突出问题整改情况", "其他需要报告的事项"]⟩
theorem rule_6fa6cdae210a_34 (i : Nat) (e : Evidence) :
    review check_6fa6cdae210a_34 i e = positive check_6fa6cdae210a_34.mode ↔
    e.scope check_6fa6cdae210a_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6fa6cdae210a_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6fa6cdae210a_34 i e
example : tests check_6fa6cdae210a_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第二十一条（节选）　在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_d47ff023e80b_21 : Rule :=
  ⟨"在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_d47ff023e80b_21 (i : Nat) (e : Evidence) :
    review check_d47ff023e80b_21 i e = positive check_d47ff023e80b_21.mode ↔
    e.scope check_d47ff023e80b_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d47ff023e80b_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d47ff023e80b_21 i e
example : tests check_d47ff023e80b_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第二十条（节选）　禁止食品小作坊生产加工下列食品：（一）专供婴幼儿、孕产妇和其他特定人群的食品；（二）声称具有特定保健功能的食品；（三）乳制品、饮料、冷冻饮品、速冻食品、罐头制品、果冻食品；（四）采用传统酿制工艺以外的其他方法生产酒类、酱油和醋；（五）接受委托生产加工或者分装食品；（六）国家和省人民政府禁止生产加工的其他食品。
按项核对明列禁止
-/
def check_24bcf4fbd2f5_20 : Rule :=
  ⟨"禁止食品小作坊生产加工下列食品：", .ban, ["专供婴幼儿、孕产妇和其他特定人群的食品", "声称具有特定保健功能的食品", "乳制品、饮料、冷冻饮品、速冻食品、罐头制品、果冻食品", "采用传统酿制工艺以外的其他方法生产酒类、酱油和醋", "接受委托生产加工或者分装食品", "国家和省人民政府禁止生产加工的其他食品"]⟩
theorem rule_24bcf4fbd2f5_20 (i : Nat) (e : Evidence) :
    review check_24bcf4fbd2f5_20 i e = positive check_24bcf4fbd2f5_20.mode ↔
    e.scope check_24bcf4fbd2f5_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24bcf4fbd2f5_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_24bcf4fbd2f5_20 i e
example : tests check_24bcf4fbd2f5_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第二十七条（节选）　从事小餐饮经营的应当向所在地县（市、区）市场监督管理部门提出申请，并提供以下材料：（一）申请书；（二）营业执照；（三）经营者身份证复印件；（四）从业人员健康证明；（五）餐饮服务场所平面图及其有权使用证明和设备布局、卫生设施等示意图；（六）保证食品安全的管理制度。
按项核对办理要求
-/
def check_24bcf4fbd2f5_27 : Rule :=
  ⟨"从事小餐饮经营的应当向所在地县（市、区）市场监督管理部门提出申请，并提供以下材料：", .duty, ["申请书", "营业执照", "经营者身份证复印件", "从业人员健康证明", "餐饮服务场所平面图及其有权使用证明和设备布局、卫生设施等示意图", "保证食品安全的管理制度"]⟩
theorem rule_24bcf4fbd2f5_27 (i : Nat) (e : Evidence) :
    review check_24bcf4fbd2f5_27 i e = positive check_24bcf4fbd2f5_27.mode ↔
    e.scope check_24bcf4fbd2f5_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24bcf4fbd2f5_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_24bcf4fbd2f5_27 i e
example : tests check_24bcf4fbd2f5_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
