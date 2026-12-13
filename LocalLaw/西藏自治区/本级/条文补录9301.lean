import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第七条（节选）　人大地区工作委员会根据自治区人民代表大会常务委员会的安排，结合本地区实际开展下列工作：(一)检查宪法、法律、法规和全国人民代表大会及其常务委员会、自治区人民代表大会及其常务委员会决议、决定在本地区的贯彻实施情况。(二)听取和讨论关于本地区政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族、宗教等工作的汇报，提出意见和建议。(三)听取和讨论关于本地区国民经济和社会发展五年规划及年度计划、财政预算和决算工作的汇报，提出意见和建议。(四)对本地区行政公署不适当的规范性文件，县级人民代表大会及其常务委员会的不适当的决议、决定及其他规范性文件，提出意见和建议。(五)对自治区人民代表大会代表在闭会期间提出的关于本地区工作的建议、批评和意见交由有关部门办理，并检查办理情况。（六）联系在本地区的全国人民代表大会代表和自治区人民代表大会代表，组织在本地区的自治区人民代表大会代表开展视察和培训，向代表通报有关情况，为代表履行职务提供服务。(七)开展信访工作，将公民、法人或者其他组织对本地区行政、审判、检察机关及其工作人员的申诉、控告、检举和建议、意见交有关部门办理，并检查办理情况。(八)对拟列入自治区人民代表大会常务委员会会议审议的有关事项，在本地区进行调查研究，提出意见和建议。(九)参加自治区人民代表大会常务委员会组织的视察、检查、调研等活动。（十）指导本地区县、乡两级人民代表大会换届选举工作和自治区人民代表大会代表选举工作。(十一)指导本地区县级人民代表大会常务委员会的工作，培训基层人大干部。(十二)承办自治区人民代表大会常务委员会交办和自治区人民代表大会专门委员会及自治区人民代表大会常务委员会工作机构、办事机构委托的其他事项。
按项核对列明工作
-/
def check_0e96f363da99_7 : Rule :=
  ⟨"人大地区工作委员会根据自治区人民代表大会常务委员会的安排，结合本地区实际开展下列工作：", .task, ["检查宪法、法律、法规和全国人民代表大会及其常务委员会、自治区人民代表大会及其常务委员会决议、决定在本地区的贯彻实施情况", "听取和讨论关于本地区政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族、宗教等工作的汇报，提出意见和建议", "听取和讨论关于本地区国民经济和社会发展五年规划及年度计划、财政预算和决算工作的汇报，提出意见和建议", "对本地区行政公署不适当的规范性文件，县级人民代表大会及其常务委员会的不适当的决议、决定及其他规范性文件，提出意见和建议", "对自治区人民代表大会代表在闭会期间提出的关于本地区工作的建议、批评和意见交由有关部门办理，并检查办理情况", "联系在本地区的全国人民代表大会代表和自治区人民代表大会代表，组织在本地区的自治区人民代表大会代表开展视察和培训，向代表通报有关情况，为代表履行职务提供服务", "开展信访工作，将公民、法人或者其他组织对本地区行政、审判、检察机关及其工作人员的申诉、控告、检举和建议、意见交有关部门办理，并检查办理情况", "对拟列入自治区人民代表大会常务委员会会议审议的有关事项，在本地区进行调查研究，提出意见和建议", "参加自治区人民代表大会常务委员会组织的视察、检查、调研等活动", "指导本地区县、乡两级人民代表大会换届选举工作和自治区人民代表大会代表选举工作", "指导本地区县级人民代表大会常务委员会的工作，培训基层人大干部", "承办自治区人民代表大会常务委员会交办和自治区人民代表大会专门委员会及自治区人民代表大会常务委员会工作机构、办事机构委托的其他事项"]⟩
theorem rule_0e96f363da99_7 (i : Nat) (e : Evidence) :
    review check_0e96f363da99_7 i e = positive check_0e96f363da99_7.mode ↔
    e.scope check_0e96f363da99_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e96f363da99_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0e96f363da99_7 i e
example : tests check_0e96f363da99_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第四条（节选）　下列重大事项应当提请自治区人民代表大会常务委员会讨论、决定：（一）保证宪法、法律、行政法规或全国人民代表大会及其常务委员会决议决定、自治区人民代表大会决议决定的遵守和执行的重要部署或者重大措施；（二）维护国家统一、加强民族团结、维护社会稳定的重大措施；（三）保障和促进自治区经济社会又好又快发展的重大措施；（四）自治区财政决算；（五）自治区国民经济和社会发展计划、预算的调整方案；（六）自治区国民经济和社会发展五年规划纲要的调整方案；（七）撤销本级人民政府不适当的规章、决定、命令和下一级人民代表大会及其常务委员会不适当的决议决定；（八）自治区人民代表大会授权常务委员会讨论、决定的重大事项；（九）法律规定应当由自治区人民代表大会常务委员会讨论、决定的其他重大事项。
按项核对办理要求
-/
def check_b64dcdc4c1c4_4 : Rule :=
  ⟨"下列重大事项应当提请自治区人民代表大会常务委员会讨论、决定：", .duty, ["保证宪法、法律、行政法规或全国人民代表大会及其常务委员会决议决定、自治区人民代表大会决议决定的遵守和执行的重要部署或者重大措施", "维护国家统一、加强民族团结、维护社会稳定的重大措施", "保障和促进自治区经济社会又好又快发展的重大措施", "自治区财政决算", "自治区国民经济和社会发展计划、预算的调整方案", "自治区国民经济和社会发展五年规划纲要的调整方案", "撤销本级人民政府不适当的规章、决定、命令和下一级人民代表大会及其常务委员会不适当的决议决定", "自治区人民代表大会授权常务委员会讨论、决定的重大事项", "法律规定应当由自治区人民代表大会常务委员会讨论、决定的其他重大事项"]⟩
theorem rule_b64dcdc4c1c4_4 (i : Nat) (e : Evidence) :
    review check_b64dcdc4c1c4_4 i e = positive check_b64dcdc4c1c4_4.mode ↔
    e.scope check_b64dcdc4c1c4_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b64dcdc4c1c4_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b64dcdc4c1c4_4 i e
example : tests check_b64dcdc4c1c4_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第五条（节选）　下列事项应当向自治区人民代表大会常务委员会报告，经自治区人民代表大会常务委员会审议，必要时可作出相应的决议、决定：（一）自治区经济建设、政治建设、文化建设、社会建设的重要情况；（二）自治区国民经济和社会发展计划、财政预算的执行情况；（三）自治区高级人民法院、自治区人民检察院对全区有重大影响的审判、检察工作及法院、检察院工作的重大改革事项；（四）人大代表、人民群众反映的突出问题的处理情况；（五）自治区人民代表大会常务委员会依法组织关于特定问题调查委员会的报告及关于特定问题的调查报告；（六）法律、法规规定自治区人民政府、自治区高级人民法院、自治区人民检察院应当向自治区人民代表大会常务委员会报告，或者自治区人民代表大会常务委员会认为需要报告的其他重大事项。
按项核对办理要求
-/
def check_b64dcdc4c1c4_5 : Rule :=
  ⟨"下列事项应当向自治区人民代表大会常务委员会报告，经自治区人民代表大会常务委员会审议，必要时可作出相应的决议、决定：", .duty, ["自治区经济建设、政治建设、文化建设、社会建设的重要情况", "自治区国民经济和社会发展计划、财政预算的执行情况", "自治区高级人民法院、自治区人民检察院对全区有重大影响的审判、检察工作及法院、检察院工作的重大改革事项", "人大代表、人民群众反映的突出问题的处理情况", "自治区人民代表大会常务委员会依法组织关于特定问题调查委员会的报告及关于特定问题的调查报告", "法律、法规规定自治区人民政府、自治区高级人民法院、自治区人民检察院应当向自治区人民代表大会常务委员会报告，或者自治区人民代表大会常务委员会认为需要报告的其他重大事项"]⟩
theorem rule_b64dcdc4c1c4_5 (i : Nat) (e : Evidence) :
    review check_b64dcdc4c1c4_5 i e = positive check_b64dcdc4c1c4_5.mode ↔
    e.scope check_b64dcdc4c1c4_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b64dcdc4c1c4_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b64dcdc4c1c4_5 i e
example : tests check_b64dcdc4c1c4_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第二十五条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）自治区人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）自治区人民政府关于全国民族团结进步模范区创建工作情况的报告；（五）自治区人民政府关于高原经济高质量发展先行区创建工作情况的报告；（六）自治区人民政府关于国家生态文明高地创建工作情况的报告；（七）自治区人民政府关于国家固边兴边富民行动示范区创建工作情况的报告；（八）自治区人民政府关于国有资产管理情况的报告；（九）自治区人民政府关于债务管理情况的报告；（十）常务委员会执法检查组提出的执法检查报告；（十一）专门委员会关于人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（十二）常务委员会办公厅和有关部门关于人民代表大会会议代表建议、批评和意见办理情况的报告；（十三）关于备案审查工作情况的报告；（十四）其他报告。
按项核对审议与决定事项
-/
def check_fa0928595963_25 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "自治区人民政府关于年度环境状况和环境保护目标完成情况的报告", "自治区人民政府关于全国民族团结进步模范区创建工作情况的报告", "自治区人民政府关于高原经济高质量发展先行区创建工作情况的报告", "自治区人民政府关于国家生态文明高地创建工作情况的报告", "自治区人民政府关于国家固边兴边富民行动示范区创建工作情况的报告", "自治区人民政府关于国有资产管理情况的报告", "自治区人民政府关于债务管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "常务委员会办公厅和有关部门关于人民代表大会会议代表建议、批评和意见办理情况的报告", "关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_fa0928595963_25 (i : Nat) (e : Evidence) :
    review check_fa0928595963_25 i e = positive check_fa0928595963_25.mode ↔
    e.scope check_fa0928595963_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa0928595963_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fa0928595963_25 i e
example : tests check_fa0928595963_25 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第十三条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_e0f536742ce6_13 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_e0f536742ce6_13 (i : Nat) (e : Evidence) :
    review check_e0f536742ce6_13 i e = positive check_e0f536742ce6_13.mode ↔
    e.scope check_e0f536742ce6_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e0f536742ce6_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e0f536742ce6_13 i e
example : tests check_e0f536742ce6_13 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第三十八条（节选）　调解纠纷一般按照下列程序进行：（一）告知当事人调解规则；（二）充分听取当事人陈述；（三）向当事人讲解相关法律法规和国家政策；（四）根据需要向有关方面询问或者核实情况；（五）在当事人平等协商、互谅互让的基础上提出纠纷解决方案，帮助当事人自愿达成调解协议。
按项核对办理规定
-/
def check_396b79cd5006_38 : Rule :=
  ⟨"调解纠纷一般按照下列程序进行：", .standard, ["告知当事人调解规则", "充分听取当事人陈述", "向当事人讲解相关法律法规和国家政策", "根据需要向有关方面询问或者核实情况", "在当事人平等协商、互谅互让的基础上提出纠纷解决方案，帮助当事人自愿达成调解协议"]⟩
theorem rule_396b79cd5006_38 (i : Nat) (e : Evidence) :
    review check_396b79cd5006_38 i e = positive check_396b79cd5006_38.mode ↔
    e.scope check_396b79cd5006_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_396b79cd5006_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_396b79cd5006_38 i e
example : tests check_396b79cd5006_38 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第三十条（节选）　司法鉴定机构在鉴定过程中，有下列情形之一的，可以终止鉴定：（一）发现有本条例第二十四条第二项至第七项规定情形的；（二）鉴定材料发生耗损，委托人不能补充提供的；（三）委托人拒不履行司法鉴定委托书规定的义务、被鉴定人拒不配合或者鉴定活动受到严重干扰，致使鉴定无法继续进行的；（四）委托人主动撤销鉴定委托或者拒绝支付鉴定费用的；（五）因不可抗力致使鉴定无法继续进行的；（六）其他需要终止鉴定的情形。
按项核对择一事由
-/
def check_81acc089d611_30 : Rule :=
  ⟨"司法鉴定机构在鉴定过程中，有下列情形之一的，可以终止鉴定：", .trigger, ["发现有本条例第二十四条第二项至第七项规定情形的", "鉴定材料发生耗损，委托人不能补充提供的", "委托人拒不履行司法鉴定委托书规定的义务、被鉴定人拒不配合或者鉴定活动受到严重干扰，致使鉴定无法继续进行的", "委托人主动撤销鉴定委托或者拒绝支付鉴定费用的", "因不可抗力致使鉴定无法继续进行的", "其他需要终止鉴定的情形"]⟩
theorem rule_81acc089d611_30 (i : Nat) (e : Evidence) :
    review check_81acc089d611_30 i e = positive check_81acc089d611_30.mode ↔
    e.scope check_81acc089d611_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_81acc089d611_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_81acc089d611_30 i e
example : tests check_81acc089d611_30 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第十五条（节选）　科技成果持有者可以采用下列方式进行科技成果转化：(一)自行投资实施转化；(二)向他人转让该科技成果；(三)许可他人使用该科技成果；(四)以该科技成果作为合作条件，与他人共同实施转化；(五)以该科技成果作价投资，折算股份或者出资比例；(六)其他协商确定的方式。
按项核对可选方式
-/
def check_62a7c8aac3fc_15 : Rule :=
  ⟨"科技成果持有者可以采用下列方式进行科技成果转化：", .option, ["自行投资实施转化", "向他人转让该科技成果", "许可他人使用该科技成果", "以该科技成果作为合作条件，与他人共同实施转化", "以该科技成果作价投资，折算股份或者出资比例", "其他协商确定的方式"]⟩
theorem rule_62a7c8aac3fc_15 (i : Nat) (e : Evidence) :
    review check_62a7c8aac3fc_15 i e = positive check_62a7c8aac3fc_15.mode ↔
    e.scope check_62a7c8aac3fc_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_62a7c8aac3fc_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_62a7c8aac3fc_15 i e
example : tests check_62a7c8aac3fc_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第八条（节选）　农牧民专业合作社成员可以用货币出资，也可以依法用下列财产出资：（一）自有的经营性房屋、设施设备、农牧机械、牲畜等实物；（二）土地经营权、林权、知识产权等可以用货币估价并可以依法转让的非货币财产；（三）章程规定的其他财产。
按项核对可选方式
-/
def check_d65b11640eb8_8 : Rule :=
  ⟨"农牧民专业合作社成员可以用货币出资，也可以依法用下列财产出资：", .option, ["自有的经营性房屋、设施设备、农牧机械、牲畜等实物", "土地经营权、林权、知识产权等可以用货币估价并可以依法转让的非货币财产", "章程规定的其他财产"]⟩
theorem rule_d65b11640eb8_8 (i : Nat) (e : Evidence) :
    review check_d65b11640eb8_8 i e = positive check_d65b11640eb8_8.mode ↔
    e.scope check_d65b11640eb8_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d65b11640eb8_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d65b11640eb8_8 i e
example : tests check_d65b11640eb8_8 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第十五条（节选）　人大常委会组成人员审议专项工作报告，重点审议下列内容：（一）报告机关是否依法开展有关专项工作；（二）报告的情况是否客观真实；（三）工作成效、存在的问题和原因；（四）解决问题和改进工作的措施；（五）其他需要重点审议的内容。
按项核对审议与决定事项
-/
def check_f88e84215aea_15 : Rule :=
  ⟨"人大常委会组成人员审议专项工作报告，重点审议下列内容：", .agenda, ["报告机关是否依法开展有关专项工作", "报告的情况是否客观真实", "工作成效、存在的问题和原因", "解决问题和改进工作的措施", "其他需要重点审议的内容"]⟩
theorem rule_f88e84215aea_15 (i : Nat) (e : Evidence) :
    review check_f88e84215aea_15 i e = positive check_f88e84215aea_15.mode ↔
    e.scope check_f88e84215aea_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f88e84215aea_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f88e84215aea_15 i e
example : tests check_f88e84215aea_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第五十条（节选）　人大常委会行使监督职权中的下列事项，应当向本级人大代表通报并依法向社会公布：（一）常委会年度监督工作计划；（二）常委会听取和审议的专项工作报告、财政经济工作监督有关报告、执法检查报告、常委会组成人员对相关报告的审议意见以及专题调研报告；（三）常委会作出的决议、决定；（四）人民政府、监察委员会、人民法院或者人民检察院对常委会审议意见研究处理情况或者执行决议情况；（五）其他应当通报或者公布的事项。
按项核对办理要求
-/
def check_f88e84215aea_50 : Rule :=
  ⟨"人大常委会行使监督职权中的下列事项，应当向本级人大代表通报并依法向社会公布：", .duty, ["常委会年度监督工作计划", "常委会听取和审议的专项工作报告、财政经济工作监督有关报告、执法检查报告、常委会组成人员对相关报告的审议意见以及专题调研报告", "常委会作出的决议、决定", "人民政府、监察委员会、人民法院或者人民检察院对常委会审议意见研究处理情况或者执行决议情况", "其他应当通报或者公布的事项"]⟩
theorem rule_f88e84215aea_50 (i : Nat) (e : Evidence) :
    review check_f88e84215aea_50 i e = positive check_f88e84215aea_50.mode ↔
    e.scope check_f88e84215aea_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f88e84215aea_50 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f88e84215aea_50 i e
example : tests check_f88e84215aea_50 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第三十条（节选）　建设项目需要占用国土空间规划确定的国有未利用地的，根据土地利用年度计划确定的控制指标，按照下列规定审批：（一）占用土地不足两公顷的，由县（区、市）人民政府批准，报设区的市（地区）人民政府（行署）备案；（二）占用土地两公顷以上不足五公顷的，由设区的市（地区）人民政府（行署）批准，报自治区人民政府备案；（三）占用土地五公顷以上的，由自治区人民政府批准。
按项核对办理规定
-/
def check_b0e19c782bc7_30 : Rule :=
  ⟨"建设项目需要占用国土空间规划确定的国有未利用地的，根据土地利用年度计划确定的控制指标，按照下列规定审批：", .standard, ["占用土地不足两公顷的，由县（区、市）人民政府批准，报设区的市（地区）人民政府（行署）备案", "占用土地两公顷以上不足五公顷的，由设区的市（地区）人民政府（行署）批准，报自治区人民政府备案", "占用土地五公顷以上的，由自治区人民政府批准"]⟩
theorem rule_b0e19c782bc7_30 (i : Nat) (e : Evidence) :
    review check_b0e19c782bc7_30 i e = positive check_b0e19c782bc7_30.mode ↔
    e.scope check_b0e19c782bc7_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0e19c782bc7_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0e19c782bc7_30 i e
example : tests check_b0e19c782bc7_30 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第六十四条（节选）　自治区行政区域内的就业困难人员可以得到下列援助：（一）免费进行职业培训和职业技能鉴定；（二）优先安排到政府开发的公益性岗位就业，并给予社会保险补贴和岗位补贴；（三）从事个体经营的，有关部门免收登记类、管理类、证照类行政事业性收费；（四）国家和自治区规定的其他扶持政策。
按项核对可选方式
-/
def check_c2c340bb3ca0_64 : Rule :=
  ⟨"自治区行政区域内的就业困难人员可以得到下列援助：", .option, ["免费进行职业培训和职业技能鉴定", "优先安排到政府开发的公益性岗位就业，并给予社会保险补贴和岗位补贴", "从事个体经营的，有关部门免收登记类、管理类、证照类行政事业性收费", "国家和自治区规定的其他扶持政策"]⟩
theorem rule_c2c340bb3ca0_64 (i : Nat) (e : Evidence) :
    review check_c2c340bb3ca0_64 i e = positive check_c2c340bb3ca0_64.mode ↔
    e.scope check_c2c340bb3ca0_64.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2c340bb3ca0_64 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c2c340bb3ca0_64 i e
example : tests check_c2c340bb3ca0_64 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第九条（节选）　教师资格按下列规定认定：(一)幼儿教师、小学教师的教师资格由县教育行政部门认定；(二)初中教师的教师资格由地(市)教育行政部门认定；(三)高中教师、中等职业学校教师、中等职业学校实习指导教师、高等学校教师资格由自治区教育行政部门认定。
按项核对办理规定
-/
def check_6ebbc5830e5a_9 : Rule :=
  ⟨"教师资格按下列规定认定：", .standard, ["幼儿教师、小学教师的教师资格由县教育行政部门认定", "初中教师的教师资格由地(市)教育行政部门认定", "高中教师、中等职业学校教师、中等职业学校实习指导教师、高等学校教师资格由自治区教育行政部门认定"]⟩
theorem rule_6ebbc5830e5a_9 (i : Nat) (e : Evidence) :
    review check_6ebbc5830e5a_9 i e = positive check_6ebbc5830e5a_9.mode ↔
    e.scope check_6ebbc5830e5a_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ebbc5830e5a_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ebbc5830e5a_9 i e
example : tests check_6ebbc5830e5a_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第三十一条（节选）　国家机关、社会团体、企业事业单位及其他组织应当按照下列规定移交档案：（一）属于自治区综合档案馆收集范围的档案，自形成之日起10年内移交；（二）属于市（地）、县级综合档案馆收集范围的档案，自形成之日起5年内移交；（三）属于专门档案馆收集范围的档案，按照国家专门档案管理的相关规定移交；（四）重大活动的举办单位应当自活动结束之日起3个月内，按照隶属关系将形成的档案向县级以上综合档案馆移交。
按项核对办理要求
-/
def check_2baa97a9bbce_31 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位及其他组织应当按照下列规定移交档案：", .duty, ["属于自治区综合档案馆收集范围的档案，自形成之日起10年内移交", "属于市（地）、县级综合档案馆收集范围的档案，自形成之日起5年内移交", "属于专门档案馆收集范围的档案，按照国家专门档案管理的相关规定移交", "重大活动的举办单位应当自活动结束之日起3个月内，按照隶属关系将形成的档案向县级以上综合档案馆移交"]⟩
theorem rule_2baa97a9bbce_31 (i : Nat) (e : Evidence) :
    review check_2baa97a9bbce_31 i e = positive check_2baa97a9bbce_31.mode ↔
    e.scope check_2baa97a9bbce_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2baa97a9bbce_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2baa97a9bbce_31 i e
example : tests check_2baa97a9bbce_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第十九条（节选）　网络交易平台提供者应当对进入平台销售商品或者提供服务的各类主体进行身份信息审查和登记，并在相关主体从事经营活动的主页面显著位置标明下列信息：（一）法人、其他经济组织、个体工商户的营业执照和相关许可证信息，或者营业执照的电子链接标识；（二）自然人身份信息标识。
按项核对办理要求
-/
def check_eb986fca3ed3_19 : Rule :=
  ⟨"网络交易平台提供者应当对进入平台销售商品或者提供服务的各类主体进行身份信息审查和登记，并在相关主体从事经营活动的主页面显著位置标明下列信息：", .duty, ["法人、其他经济组织、个体工商户的营业执照和相关许可证信息，或者营业执照的电子链接标识", "自然人身份信息标识"]⟩
theorem rule_eb986fca3ed3_19 (i : Nat) (e : Evidence) :
    review check_eb986fca3ed3_19 i e = positive check_eb986fca3ed3_19.mode ↔
    e.scope check_eb986fca3ed3_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb986fca3ed3_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb986fca3ed3_19 i e
example : tests check_eb986fca3ed3_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第十五条（节选）　矿山开采必须有以下图纸资料：（一）地质图（包括水文地质图和工程地质图）；（二）矿山总布置图和矿坑（井）上下对照图；（三）矿井、巷道、采场布置图；（四）矿山生产和安全保障的主要系统图。
按项核对办理要求
-/
def check_6dd67b2d6b66_15 : Rule :=
  ⟨"矿山开采必须有以下图纸资料：", .duty, ["地质图（包括水文地质图和工程地质图）", "矿山总布置图和矿坑（井）上下对照图", "矿井、巷道、采场布置图", "矿山生产和安全保障的主要系统图"]⟩
theorem rule_6dd67b2d6b66_15 (i : Nat) (e : Evidence) :
    review check_6dd67b2d6b66_15 i e = positive check_6dd67b2d6b66_15.mode ↔
    e.scope check_6dd67b2d6b66_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6dd67b2d6b66_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6dd67b2d6b66_15 i e
example : tests check_6dd67b2d6b66_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第十条（节选）　县级以上人民政府应当对下列种质资源予以重点保护：（一）列入国家和自治区重点保护农作物特色种质资源目录的；（二）列入国家和自治区重点野生植物名录和名特优经济林树种的；（三）珍稀、濒危的；（四）自治区特有的或者具有特殊价值的；（五）其他需要保护的。
按项核对办理要求
-/
def check_ff32757226c4_10 : Rule :=
  ⟨"县级以上人民政府应当对下列种质资源予以重点保护：", .duty, ["列入国家和自治区重点保护农作物特色种质资源目录的", "列入国家和自治区重点野生植物名录和名特优经济林树种的", "珍稀、濒危的", "自治区特有的或者具有特殊价值的", "其他需要保护的"]⟩
theorem rule_ff32757226c4_10 (i : Nat) (e : Evidence) :
    review check_ff32757226c4_10 i e = positive check_ff32757226c4_10.mode ↔
    e.scope check_ff32757226c4_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff32757226c4_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ff32757226c4_10 i e
example : tests check_ff32757226c4_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第四十八条（节选）　财政性科学技术资金可以用于下列事项的投入：（一）重大科技成果的引进、转化，包括中试、示范、应用和推广；（二）科学技术研究开发机构、高等学校、企业科技创新能力建设；（三）重大科技创新平台、科技创新基地、重大科技基础设施建设；（四）区域创新体系建设；（五）科学技术基础条件平台和公共科技服务平台建设；（六）科学技术发展规划与政策研究；（七）科学技术奖励；（八）科学技术普及；（九）其他与科技创新相关的事项。
按项核对可选方式
-/
def check_54079843570b_48 : Rule :=
  ⟨"财政性科学技术资金可以用于下列事项的投入：", .option, ["重大科技成果的引进、转化，包括中试、示范、应用和推广", "科学技术研究开发机构、高等学校、企业科技创新能力建设", "重大科技创新平台、科技创新基地、重大科技基础设施建设", "区域创新体系建设", "科学技术基础条件平台和公共科技服务平台建设", "科学技术发展规划与政策研究", "科学技术奖励", "科学技术普及", "其他与科技创新相关的事项"]⟩
theorem rule_54079843570b_48 (i : Nat) (e : Evidence) :
    review check_54079843570b_48 i e = positive check_54079843570b_48.mode ↔
    e.scope check_54079843570b_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_54079843570b_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_54079843570b_48 i e
example : tests check_54079843570b_48 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第二十一条（节选）　地方统计调查项目应当按照下列规定审批：（一）自治区人民政府统计机构单独制定或者和有关部门共同制定的统计调查项目，报国家统计局审批；（二）市（地）、县人民政府统计机构单独或者与有关部门共同制定的统计调查项目，报自治区人民政府统计机构审批；（三）自治区、市（地）、县人民政府有关部门单独制定的统计调查项目，报本级人民政府统计机构审批。
按项核对办理要求
-/
def check_e43192586c54_21 : Rule :=
  ⟨"地方统计调查项目应当按照下列规定审批：", .duty, ["自治区人民政府统计机构单独制定或者和有关部门共同制定的统计调查项目，报国家统计局审批", "市（地）、县人民政府统计机构单独或者与有关部门共同制定的统计调查项目，报自治区人民政府统计机构审批", "自治区、市（地）、县人民政府有关部门单独制定的统计调查项目，报本级人民政府统计机构审批"]⟩
theorem rule_e43192586c54_21 (i : Nat) (e : Evidence) :
    review check_e43192586c54_21 i e = positive check_e43192586c54_21.mode ↔
    e.scope check_e43192586c54_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e43192586c54_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e43192586c54_21 i e
example : tests check_e43192586c54_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第十六条（节选）　村民委员会成员候选人员应当具备以下条件：(一)拥护中国共产党领导、热爱社会主义祖国、维护祖国统一和民族团结、反对分裂；(二)遵守宪法、法律、法规和政策；(三)公正廉洁，作风正派，办事公道，热心为村民服务；(四)熟悉村情，有较强的组织领导能力，能带领村民共同致富。
按项核对办理要求
-/
def check_86caae73d734_16 : Rule :=
  ⟨"村民委员会成员候选人员应当具备以下条件：", .duty, ["拥护中国共产党领导、热爱社会主义祖国、维护祖国统一和民族团结、反对分裂", "遵守宪法、法律、法规和政策", "公正廉洁，作风正派，办事公道，热心为村民服务", "熟悉村情，有较强的组织领导能力，能带领村民共同致富"]⟩
theorem rule_86caae73d734_16 (i : Nat) (e : Evidence) :
    review check_86caae73d734_16 i e = positive check_86caae73d734_16.mode ↔
    e.scope check_86caae73d734_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_86caae73d734_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_86caae73d734_16 i e
example : tests check_86caae73d734_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第六十三条（节选）　在机场内从事下列活动的，应当经民航管理机构批准，并办理相关手续：（一）散发广告、宣传品；（二）组织展览、问卷调查、咨询、文娱、体育等活动；（三）举办商业展销会、促销会；（四）设摊经营；（五）开展募捐活动；（六）拍摄影视片；（七）应当由民航管理机构批准的其他活动。
按项核对办理要求
-/
def check_655d09f74285_63 : Rule :=
  ⟨"在机场内从事下列活动的，应当经民航管理机构批准，并办理相关手续：", .duty, ["散发广告、宣传品", "组织展览、问卷调查、咨询、文娱、体育等活动", "举办商业展销会、促销会", "设摊经营", "开展募捐活动", "拍摄影视片", "应当由民航管理机构批准的其他活动"]⟩
theorem rule_655d09f74285_63 (i : Nat) (e : Evidence) :
    review check_655d09f74285_63 i e = positive check_655d09f74285_63.mode ↔
    e.scope check_655d09f74285_63.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_655d09f74285_63 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_655d09f74285_63 i e
example : tests check_655d09f74285_63 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第三十二条（节选）　县级以上气象主管机构应当组织对与气候条件密切相关的下列规划和建设项目进行气候可行性论证:（一）城乡规划、重点领域或者区域发展建设规划；（二）重大基础设施、公共工程和大型工程建设项目；（三）重大区域性经济开发、区域农（牧）业结构调整建设项目；（四）大型太阳能、风能等气候资源开发利用建设项目；（五）其他依法应当进行气候可行性论证的规划和建设项目。
按项核对办理要求
-/
def check_94a51d5fa0e1_32 : Rule :=
  ⟨"县级以上气象主管机构应当组织对与气候条件密切相关的下列规划和建设项目进行气候可行性论证:", .duty, ["城乡规划、重点领域或者区域发展建设规划", "重大基础设施、公共工程和大型工程建设项目", "重大区域性经济开发、区域农（牧）业结构调整建设项目", "大型太阳能、风能等气候资源开发利用建设项目", "其他依法应当进行气候可行性论证的规划和建设项目"]⟩
theorem rule_94a51d5fa0e1_32 (i : Nat) (e : Evidence) :
    review check_94a51d5fa0e1_32 i e = positive check_94a51d5fa0e1_32.mode ↔
    e.scope check_94a51d5fa0e1_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94a51d5fa0e1_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_94a51d5fa0e1_32 i e
example : tests check_94a51d5fa0e1_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第三十六条（节选）　气候可行性论证报告应当包括下列内容:（一）规划或者建设项目概况；（二）基础资料来源及其代表性、可靠性说明，通过现场探测所取得的资料，还应当对探测仪器、探测方法和探测环境进行说明；（三）气候可行性论证所依据的标准、规范、规程和方法；（四）规划或者建设项目所在区域的气候背景分析；（五）气候适应性、风险性以及可能对局地气候产生影响的评估，极端天气气候事件出现概率；（六）预防或者减轻影响的对策和建议；（七）论证结论和适用性说明；（八）其他有关内容。
按项核对办理要求
-/
def check_94a51d5fa0e1_36 : Rule :=
  ⟨"气候可行性论证报告应当包括下列内容:", .duty, ["规划或者建设项目概况", "基础资料来源及其代表性、可靠性说明，通过现场探测所取得的资料，还应当对探测仪器、探测方法和探测环境进行说明", "气候可行性论证所依据的标准、规范、规程和方法", "规划或者建设项目所在区域的气候背景分析", "气候适应性、风险性以及可能对局地气候产生影响的评估，极端天气气候事件出现概率", "预防或者减轻影响的对策和建议", "论证结论和适用性说明", "其他有关内容"]⟩
theorem rule_94a51d5fa0e1_36 (i : Nat) (e : Evidence) :
    review check_94a51d5fa0e1_36 i e = positive check_94a51d5fa0e1_36.mode ↔
    e.scope check_94a51d5fa0e1_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94a51d5fa0e1_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_94a51d5fa0e1_36 i e
example : tests check_94a51d5fa0e1_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第七条（节选）　下列重要气象设施建设项目，在项目建议书和可行性研究报告报批前，应当征求国务院气象主管机构或者自治区气象主管机构的意见：（一）气象雷达、气象卫星地面接收系统等大型气象探测设施；（二）卫星通信等大型气象信息专用传输设施；（三）国务院气象主管机构或者自治区气象主管机构规定的其他重要气象设施。
按项核对办理要求
-/
def check_dab0a617fa17_7 : Rule :=
  ⟨"下列重要气象设施建设项目，在项目建议书和可行性研究报告报批前，应当征求国务院气象主管机构或者自治区气象主管机构的意见：", .duty, ["气象雷达、气象卫星地面接收系统等大型气象探测设施", "卫星通信等大型气象信息专用传输设施", "国务院气象主管机构或者自治区气象主管机构规定的其他重要气象设施"]⟩
theorem rule_dab0a617fa17_7 (i : Nat) (e : Evidence) :
    review check_dab0a617fa17_7 i e = positive check_dab0a617fa17_7.mode ↔
    e.scope check_dab0a617fa17_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dab0a617fa17_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dab0a617fa17_7 i e
example : tests check_dab0a617fa17_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第十条（节选）　水利工程建设方案，应当按下列规定审查：（一）大、中型水利工程，由自治区人民政府水行政主管部门审查；（二）小型水利工程，由市（地）人民政府水行政主管部门审查；（三）跨行政区域的水利工程，由共同的上一级人民政府水行政主管部门审查。
按项核对办理要求
-/
def check_f40b13485c62_10 : Rule :=
  ⟨"水利工程建设方案，应当按下列规定审查：", .duty, ["大、中型水利工程，由自治区人民政府水行政主管部门审查", "小型水利工程，由市（地）人民政府水行政主管部门审查", "跨行政区域的水利工程，由共同的上一级人民政府水行政主管部门审查"]⟩
theorem rule_f40b13485c62_10 (i : Nat) (e : Evidence) :
    review check_f40b13485c62_10 i e = positive check_f40b13485c62_10.mode ↔
    e.scope check_f40b13485c62_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f40b13485c62_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f40b13485c62_10 i e
example : tests check_f40b13485c62_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第八条（节选）　下列事项可以由自治区人民代表大会制定地方性法规：（一）规定自治区特别重大事项的；（二）规定自治区人民代表大会及其常务委员会立法程序的；（三）对自治区人民代表大会的法定职责、议事程序作出具体规定的；（四）其他必须由自治区人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_53969ad9ee78_8 : Rule :=
  ⟨"下列事项可以由自治区人民代表大会制定地方性法规：", .legislation, ["规定自治区特别重大事项的", "规定自治区人民代表大会及其常务委员会立法程序的", "对自治区人民代表大会的法定职责、议事程序作出具体规定的", "其他必须由自治区人民代表大会制定地方性法规的"]⟩
theorem rule_53969ad9ee78_8 (i : Nat) (e : Evidence) :
    review check_53969ad9ee78_8 i e = positive check_53969ad9ee78_8.mode ↔
    e.scope check_53969ad9ee78_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53969ad9ee78_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_53969ad9ee78_8 i e
example : tests check_53969ad9ee78_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第九条（节选）　下列事项可以由自治区人民代表大会常务委员会制定地方性法规：（一）为实施法律、行政法规，需要由地方性法规作出具体规定的；（二）属于地方事务，需要制定地方性法规的；（三）国家专属立法权限外，尚未制定法律、行政法规的；（四）法律授权由自治区人民代表大会常务委员会作出规定的；（五）自治区人民代表大会常务委员会职权范围内的其他事项。
按项核对地方立法事项
-/
def check_53969ad9ee78_9 : Rule :=
  ⟨"下列事项可以由自治区人民代表大会常务委员会制定地方性法规：", .legislation, ["为实施法律、行政法规，需要由地方性法规作出具体规定的", "属于地方事务，需要制定地方性法规的", "国家专属立法权限外，尚未制定法律、行政法规的", "法律授权由自治区人民代表大会常务委员会作出规定的", "自治区人民代表大会常务委员会职权范围内的其他事项"]⟩
theorem rule_53969ad9ee78_9 (i : Nat) (e : Evidence) :
    review check_53969ad9ee78_9 i e = positive check_53969ad9ee78_9.mode ↔
    e.scope check_53969ad9ee78_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53969ad9ee78_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_53969ad9ee78_9 i e
example : tests check_53969ad9ee78_9 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第十条（节选）　自治区鼓励公民、法人和其他组织制作、传播下列信息：（一）宣传习近平新时代中国特色社会主义思想，宣传党的理论、路线、方针、政策和新时代党的治藏方略的；（二）宣传中国共产党党史、新中国史、改革开放史、社会主义发展史、中华民族发展史、西藏地方与祖国关系史的；（三）弘扬社会主义核心价值观，宣传中华优秀传统文化、革命文化和社会主义先进文化的；（四）铸牢中华民族共同体意识，建设中华民族共有精神家园的；（五）展示真实、立体、全面的西藏，反映西藏新发展、新生活、新面貌的；（六）展现各族人民昂扬向上的精神风貌，宣传模范典型和先进事迹的；（七）有效回应社会关切，解疑释惑，析事明理，有助于引导各族人民形成共识的；（八）宣传法律、法规，普及科学文化知识，倡导科学文明健康生活方式的；（九）其他讴歌真善美、促进民族团结进步等弘扬正气、传播正能量的。
按项核对政策支持
-/
def check_40f5add89353_10 : Rule :=
  ⟨"自治区鼓励公民、法人和其他组织制作、传播下列信息：", .support, ["宣传习近平新时代中国特色社会主义思想，宣传党的理论、路线、方针、政策和新时代党的治藏方略的", "宣传中国共产党党史、新中国史、改革开放史、社会主义发展史、中华民族发展史、西藏地方与祖国关系史的", "弘扬社会主义核心价值观，宣传中华优秀传统文化、革命文化和社会主义先进文化的", "铸牢中华民族共同体意识，建设中华民族共有精神家园的", "展示真实、立体、全面的西藏，反映西藏新发展、新生活、新面貌的", "展现各族人民昂扬向上的精神风貌，宣传模范典型和先进事迹的", "有效回应社会关切，解疑释惑，析事明理，有助于引导各族人民形成共识的", "宣传法律、法规，普及科学文化知识，倡导科学文明健康生活方式的", "其他讴歌真善美、促进民族团结进步等弘扬正气、传播正能量的"]⟩
theorem rule_40f5add89353_10 (i : Nat) (e : Evidence) :
    review check_40f5add89353_10 i e = positive check_40f5add89353_10.mode ↔
    e.scope check_40f5add89353_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_40f5add89353_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_40f5add89353_10 i e
example : tests check_40f5add89353_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第八条（节选）　财政部门依法监督下列事项：（一）各预算部门及其所属单位预算编制、执行、调整和决算情况；（二）应向财政解缴预算收入的单位解缴预算收入情况，以及本级各预算收入征收机关征收预算收入情况；（三）所在地国库办理预算收入的收纳、划分、留解、退付和预算支出的拨付情况；（四）预算外资金的征收、管理和使用情况；（五）专项资金的收支管理情况；（六）国有资产收益、毁损情况，国有资产产权登记、资产评估、产权界定及国有股权管理情况；（七）政府采购资金管理使用情况；（八）社会保障资金的管理使用情况；（九）会计信息质量和会计师事务所执业质量情况；（十）财务会计制度的执行情况；（十一）法律、法规规定的其他事项。
按项核对审议与决定事项
-/
def check_0ca0e597db78_8 : Rule :=
  ⟨"财政部门依法监督下列事项：", .agenda, ["各预算部门及其所属单位预算编制、执行、调整和决算情况", "应向财政解缴预算收入的单位解缴预算收入情况，以及本级各预算收入征收机关征收预算收入情况", "所在地国库办理预算收入的收纳、划分、留解、退付和预算支出的拨付情况", "预算外资金的征收、管理和使用情况", "专项资金的收支管理情况", "国有资产收益、毁损情况，国有资产产权登记、资产评估、产权界定及国有股权管理情况", "政府采购资金管理使用情况", "社会保障资金的管理使用情况", "会计信息质量和会计师事务所执业质量情况", "财务会计制度的执行情况", "法律、法规规定的其他事项"]⟩
theorem rule_0ca0e597db78_8 (i : Nat) (e : Evidence) :
    review check_0ca0e597db78_8 i e = positive check_0ca0e597db78_8.mode ↔
    e.scope check_0ca0e597db78_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0ca0e597db78_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0ca0e597db78_8 i e
example : tests check_0ca0e597db78_8 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第十六条（节选）　县级以上人民代表大会财政经济委员会对预算草案初步方案及上一年度预算执行情况重点审查下列内容：（一）预算安排是否符合有关法律、法规的规定；（二）上一年度预算执行情况是否符合本级人民代表大会批准预算决议的要求；（三）预算安排是否符合年度经济社会发展目标、国家宏观调控总体要求、国民经济和社会发展相关规划，支出预算和政策是否体现党中央重大方针政策和决策部署要求;（四）政府性基金预算、国有资本经营预算与一般公共预算的统筹、衔接情况；（五）重点支出、重大投资项目的预算安排情况；（六）转移支付安排情况；（七）部门预算草案；（八）预算编制完整、细化情况；（九）政府债务的限额、余额、结构、使用、偿还等情况；（十）重要预算绩效目标、绩效评价结果；（十一）预备费的规模、预算稳定调节基金、预算周转金的安排情况;（十二）与预算有关重要事项的说明是否清晰。
按项核对审议与决定事项
-/
def check_fff913ea8e78_16 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会对预算草案初步方案及上一年度预算执行情况重点审查下列内容：", .agenda, ["预算安排是否符合有关法律、法规的规定", "上一年度预算执行情况是否符合本级人民代表大会批准预算决议的要求", "预算安排是否符合年度经济社会发展目标、国家宏观调控总体要求、国民经济和社会发展相关规划，支出预算和政策是否体现党中央重大方针政策和决策部署要求", "政府性基金预算、国有资本经营预算与一般公共预算的统筹、衔接情况", "重点支出、重大投资项目的预算安排情况", "转移支付安排情况", "部门预算草案", "预算编制完整、细化情况", "政府债务的限额、余额、结构、使用、偿还等情况", "重要预算绩效目标、绩效评价结果", "预备费的规模、预算稳定调节基金、预算周转金的安排情况", "与预算有关重要事项的说明是否清晰"]⟩
theorem rule_fff913ea8e78_16 (i : Nat) (e : Evidence) :
    review check_fff913ea8e78_16 i e = positive check_fff913ea8e78_16.mode ↔
    e.scope check_fff913ea8e78_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fff913ea8e78_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fff913ea8e78_16 i e
example : tests check_fff913ea8e78_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第三十条（节选）　县级以上人民代表大会常务委员会对预算调整方案重点审查下列内容：（一）预算调整是否符合法律、法规的规定；（二）预算调整的理由和依据是否充分，是否符合当地经济社会发展实际；（三）预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源；（四）预算调整提出增加举借政府债务的，是否符合政府债务管理的有关规定，是否有切实可行的偿还计划和稳定的偿还资金来源；（五）与预算调整有关的说明是否清晰。
按项核对审议与决定事项
-/
def check_fff913ea8e78_30 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对预算调整方案重点审查下列内容：", .agenda, ["预算调整是否符合法律、法规的规定", "预算调整的理由和依据是否充分，是否符合当地经济社会发展实际", "预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源", "预算调整提出增加举借政府债务的，是否符合政府债务管理的有关规定，是否有切实可行的偿还计划和稳定的偿还资金来源", "与预算调整有关的说明是否清晰"]⟩
theorem rule_fff913ea8e78_30 (i : Nat) (e : Evidence) :
    review check_fff913ea8e78_30 i e = positive check_fff913ea8e78_30.mode ↔
    e.scope check_fff913ea8e78_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fff913ea8e78_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fff913ea8e78_30 i e
example : tests check_fff913ea8e78_30 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第三十七条（节选）　县级以上人民代表大会常务委员会对本级决算草案重点审查下列内容：（一）决算编制是否符合有关法律、法规的规定；（二）本级人民代表大会批准的预算决议落实情况；（三）预算收支总体情况；（四）支出政策执行情况；（五）重点支出使用及绩效情况；（六）财政专户资金情况；（七）重大投资项目完成及绩效情况；（八）政府债务规模、结构、使用和偿还等情况；（九）部门预算执行及决算情况；（十）超收收入的安排情况、结转结余资金、预备费、预算稳定调节基金、预算周转金的安排和使用情况；（十一）财政转移支付安排执行情况；（十二）预算调整情况；（十三）其他与决算有关的情况。
按项核对审议与决定事项
-/
def check_fff913ea8e78_37 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对本级决算草案重点审查下列内容：", .agenda, ["决算编制是否符合有关法律、法规的规定", "本级人民代表大会批准的预算决议落实情况", "预算收支总体情况", "支出政策执行情况", "重点支出使用及绩效情况", "财政专户资金情况", "重大投资项目完成及绩效情况", "政府债务规模、结构、使用和偿还等情况", "部门预算执行及决算情况", "超收收入的安排情况、结转结余资金、预备费、预算稳定调节基金、预算周转金的安排和使用情况", "财政转移支付安排执行情况", "预算调整情况", "其他与决算有关的情况"]⟩
theorem rule_fff913ea8e78_37 (i : Nat) (e : Evidence) :
    review check_fff913ea8e78_37 i e = positive check_fff913ea8e78_37.mode ↔
    e.scope check_fff913ea8e78_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fff913ea8e78_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fff913ea8e78_37 i e
example : tests check_fff913ea8e78_37 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
