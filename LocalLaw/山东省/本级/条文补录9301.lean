import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第四十二条（节选）　自贸试验区应当加快拓展国际船舶管理服务，发展船舶管理、航运交易、航运信息、航运保险、航运仲裁、海损理算等国际航运现代服务产业，优化航运发展服务环境，采取下列措施，提升国际航运服务能力：（一）依法开展船舶等航运要素交易和国际范围船舶交易；（二）设立国际中转集拼货物多功能集拼仓库；（三）开展外籍邮轮船舶维修业务；（四）建立以一单制为核心的多式联运服务体系，完善本省中欧班列运营平台。
按项核对办理要求
-/
def check_4568229a5cfb_42 : Rule :=
  ⟨"自贸试验区应当加快拓展国际船舶管理服务，发展船舶管理、航运交易、航运信息、航运保险、航运仲裁、海损理算等国际航运现代服务产业，优化航运发展服务环境，采取下列措施，提升国际航运服务能力：", .duty, ["依法开展船舶等航运要素交易和国际范围船舶交易", "设立国际中转集拼货物多功能集拼仓库", "开展外籍邮轮船舶维修业务", "建立以一单制为核心的多式联运服务体系，完善本省中欧班列运营平台"]⟩
theorem rule_4568229a5cfb_42 (i : Nat) (e : Evidence) :
    review check_4568229a5cfb_42 i e = positive check_4568229a5cfb_42.mode ↔
    e.scope check_4568229a5cfb_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4568229a5cfb_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4568229a5cfb_42 i e
example : tests check_4568229a5cfb_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第九条（节选）　乡镇人民代表大会主席团在其成员中推选大会全体会议的执行主席，并决定下列事项：（一）会议日程；（二）表决议案的办法；（三）代表提出议案的截止日期；（四）列席会议人员名单；（五）其他有关事项。
按项核对审议与决定事项
-/
def check_f76d631a3164_9 : Rule :=
  ⟨"乡镇人民代表大会主席团在其成员中推选大会全体会议的执行主席，并决定下列事项：", .agenda, ["会议日程", "表决议案的办法", "代表提出议案的截止日期", "列席会议人员名单", "其他有关事项"]⟩
theorem rule_f76d631a3164_9 (i : Nat) (e : Evidence) :
    review check_f76d631a3164_9 i e = positive check_f76d631a3164_9.mode ↔
    e.scope check_f76d631a3164_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f76d631a3164_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f76d631a3164_9 i e
example : tests check_f76d631a3164_9 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第二十七条（节选）　乡镇人民代表大会主席团在本级人民代表大会闭会期间,根据需要开展下列工作:（一）有计划地安排代表听取和讨论本级人民政府的专项工作报告,组织代表评议本级人民政府的工作,并可以受委托组织上一级人民代表大会代表评议县(市、区)驻本乡镇的有关部门的工作;（二）对法律、法规实施情况进行检查;（三）组织代表开展视察、调研和其他活动;（四）密切同人大代表的联系,通过各种形式听取、反映代表和群众对本级人民政府工作的建议、批评和意见,并督促办理;（五）听取代表建议、批评和意见办理情况的报告,并印发下一次人民代表大会会议;（六）定期组织代表向原选区选民报告履职情况;（七）受理代表对乡镇人民政府及基层国家工作人员的申诉,并负责转交有关机关和组织处理;（八）协助县乡两级选举委员会做好基层换届选举的有关服务和组织工作;（九）为代表执行职务提供必要的条件和服务;（十）乡镇人民代表大会闭会期间的其他工作。
按项核对列明工作
-/
def check_f76d631a3164_27 : Rule :=
  ⟨"乡镇人民代表大会主席团在本级人民代表大会闭会期间,根据需要开展下列工作:", .task, ["有计划地安排代表听取和讨论本级人民政府的专项工作报告,组织代表评议本级人民政府的工作,并可以受委托组织上一级人民代表大会代表评议县(市、区)驻本乡镇的有关部门的工作", "对法律、法规实施情况进行检查", "组织代表开展视察、调研和其他活动", "密切同人大代表的联系,通过各种形式听取、反映代表和群众对本级人民政府工作的建议、批评和意见,并督促办理", "听取代表建议、批评和意见办理情况的报告,并印发下一次人民代表大会会议", "定期组织代表向原选区选民报告履职情况", "受理代表对乡镇人民政府及基层国家工作人员的申诉,并负责转交有关机关和组织处理", "协助县乡两级选举委员会做好基层换届选举的有关服务和组织工作", "为代表执行职务提供必要的条件和服务", "乡镇人民代表大会闭会期间的其他工作"]⟩
theorem rule_f76d631a3164_27 (i : Nat) (e : Evidence) :
    review check_f76d631a3164_27 i e = positive check_f76d631a3164_27.mode ↔
    e.scope check_f76d631a3164_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f76d631a3164_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f76d631a3164_27 i e
example : tests check_f76d631a3164_27 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第三十九条（节选）　人才评价应当结合岗位特点，按照下列标准分类实施：（一）基础研究领域，人才评价以同行学术评价为主，注重研究成果质量以及社会影响力；（二）应用研究和技术开发领域，人才评价突出市场评价和社会评价，注重创新能力、创新成果、专利创造和运用；（三）哲学社会科学领域，人才评价重在同行认可和社会评价，注重研究成果的学术原创性和实际应用价值；（四）科技成果转化领域，人才评价重点关注知识价值和市场评价，注重经济效益、社会效益和生态效益；（五）企业经营管理人才评价注重市场和出资者认可以及经营管理业绩考核，对其中的企业家评价还应当突出创新发展、服务社会等方面的成效;（六）技能人才评价以技艺技能评价为主，注重操作水平和工作业绩。
按项核对办理要求
-/
def check_1322f8e03c76_39 : Rule :=
  ⟨"人才评价应当结合岗位特点，按照下列标准分类实施：", .duty, ["基础研究领域，人才评价以同行学术评价为主，注重研究成果质量以及社会影响力", "应用研究和技术开发领域，人才评价突出市场评价和社会评价，注重创新能力、创新成果、专利创造和运用", "哲学社会科学领域，人才评价重在同行认可和社会评价，注重研究成果的学术原创性和实际应用价值", "科技成果转化领域，人才评价重点关注知识价值和市场评价，注重经济效益、社会效益和生态效益", "企业经营管理人才评价注重市场和出资者认可以及经营管理业绩考核，对其中的企业家评价还应当突出创新发展、服务社会等方面的成效", "技能人才评价以技艺技能评价为主，注重操作水平和工作业绩"]⟩
theorem rule_1322f8e03c76_39 (i : Nat) (e : Evidence) :
    review check_1322f8e03c76_39 i e = positive check_1322f8e03c76_39.mode ↔
    e.scope check_1322f8e03c76_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1322f8e03c76_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1322f8e03c76_39 i e
example : tests check_1322f8e03c76_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第四条（节选）　下列事项应当提请省人民代表大会常务委员会讨论、决定：（一）为保证宪法、法律、行政法规、全国人民代表大会及其常务委员会和省人民代表大会决议、决定的遵守和执行所采取的重大举措；（二）全国人民代表大会常务委员会或者省人民代表大会授权省人民代表大会常务委员会讨论决定的事项；（三）省国民经济和社会发展年度计划的调整方案；（四）省级预算调整方案及决算草案；（五）本省行政区域内加强社会主义民主法治建设的重大举措，以及城镇建设、重大改革举措、重大民生工程、重大建设项目等重大事项；（六）全省各级人民代表大会换届选举工作中的有关重大事项；（七）撤销设区的市人民代表大会及其常务委员会的不适当的决议、决定；（八）撤销省人民政府的不适当的规章、决定和命令；（九）授予或者撤销地方的荣誉称号；（十）法律、法规规定由省人民代表大会常务委员会讨论、决定的其他事项。
按项核对办理要求
-/
def check_015d39ae1895_4 : Rule :=
  ⟨"下列事项应当提请省人民代表大会常务委员会讨论、决定：", .duty, ["为保证宪法、法律、行政法规、全国人民代表大会及其常务委员会和省人民代表大会决议、决定的遵守和执行所采取的重大举措", "全国人民代表大会常务委员会或者省人民代表大会授权省人民代表大会常务委员会讨论决定的事项", "省国民经济和社会发展年度计划的调整方案", "省级预算调整方案及决算草案", "本省行政区域内加强社会主义民主法治建设的重大举措，以及城镇建设、重大改革举措、重大民生工程、重大建设项目等重大事项", "全省各级人民代表大会换届选举工作中的有关重大事项", "撤销设区的市人民代表大会及其常务委员会的不适当的决议、决定", "撤销省人民政府的不适当的规章、决定和命令", "授予或者撤销地方的荣誉称号", "法律、法规规定由省人民代表大会常务委员会讨论、决定的其他事项"]⟩
theorem rule_015d39ae1895_4 (i : Nat) (e : Evidence) :
    review check_015d39ae1895_4 i e = positive check_015d39ae1895_4.mode ↔
    e.scope check_015d39ae1895_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_015d39ae1895_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_015d39ae1895_4 i e
example : tests check_015d39ae1895_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第二十条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）省人民政府关于国有资产管理情况的报告；（四）省人民政府关于地方政府债务管理情况的报告；（五）省人民政府关于年度环境状况和环境保护目标完成情况的报告；（六）常务委员会执法检查组提出的执法检查报告；（七）专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（八）常务委员会法制工作委员会关于备案审查工作情况的报告；（九）常务委员会代表工作委员会关于省人民代表大会代表建议、批评和意见办理情况的报告；（十）其他报告。
按项核对审议与决定事项
-/
def check_0328901fc30f_20 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "省人民政府关于国有资产管理情况的报告", "省人民政府关于地方政府债务管理情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "常务委员会代表工作委员会关于省人民代表大会代表建议、批评和意见办理情况的报告", "其他报告"]⟩
theorem rule_0328901fc30f_20 (i : Nat) (e : Evidence) :
    review check_0328901fc30f_20 i e = positive check_0328901fc30f_20.mode ↔
    e.scope check_0328901fc30f_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0328901fc30f_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0328901fc30f_20 i e
example : tests check_0328901fc30f_20 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第十五条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）表决议案的办法；（四）代表提出议案的截止时间；（五）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_54d1c01650ec_15 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "表决议案的办法", "代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_54d1c01650ec_15 (i : Nat) (e : Evidence) :
    review check_54d1c01650ec_15 i e = positive check_54d1c01650ec_15.mode ↔
    e.scope check_54d1c01650ec_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_54d1c01650ec_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_54d1c01650ec_15 i e
example : tests check_54d1c01650ec_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第九条（节选）　进行下列涉路工程建设，建设单位应当向交通运输主管部门提出许可申请：（一）因修建铁路、机场、供电、水利、通信等建设工程需要占用、挖掘公路、公路用地或者使公路改线；（二）跨越、穿越公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施；（三）在公路用地范围内架设、埋设管线、电缆等设施；（四）利用公路桥梁、公路隧道、涵洞铺设电缆等设施；（五）在公路上增设或者改造平面交叉道口。
按项核对办理要求
-/
def check_2dc39b38b2df_9 : Rule :=
  ⟨"进行下列涉路工程建设，建设单位应当向交通运输主管部门提出许可申请：", .duty, ["因修建铁路、机场、供电、水利、通信等建设工程需要占用、挖掘公路、公路用地或者使公路改线", "跨越、穿越公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施", "在公路用地范围内架设、埋设管线、电缆等设施", "利用公路桥梁、公路隧道、涵洞铺设电缆等设施", "在公路上增设或者改造平面交叉道口"]⟩
theorem rule_2dc39b38b2df_9 (i : Nat) (e : Evidence) :
    review check_2dc39b38b2df_9 i e = positive check_2dc39b38b2df_9.mode ↔
    e.scope check_2dc39b38b2df_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2dc39b38b2df_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2dc39b38b2df_9 i e
example : tests check_2dc39b38b2df_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第二十四条（节选）　县级以上人民政府应当采取下列措施，引导社会力量开展居家社区养老服务：（一）鼓励单位和个人利用居住区附近闲置的场所和设施，依法开展嵌入式养老服务；（二）鼓励家政、物业等企业发挥自身优势，为老年人提供多样化养老服务；（三）鼓励养老机构利用自身设施、服务资源和服务队伍，开展专业化养老服务；（四）鼓励机关、团体和企业事业单位开放所属服务场所，为老年人提供就餐、文化、娱乐、健身等服务；（五）鼓励农村集体经济组织和个人利用农村幸福院、村民委员会办公场所等，开展养老服务；（六）鼓励支持设立家庭照护床位，由专业养老服务组织以及其他组织和个人提供上门照护服务。
按项核对办理要求
-/
def check_04240c5e77a3_24 : Rule :=
  ⟨"县级以上人民政府应当采取下列措施，引导社会力量开展居家社区养老服务：", .duty, ["鼓励单位和个人利用居住区附近闲置的场所和设施，依法开展嵌入式养老服务", "鼓励家政、物业等企业发挥自身优势，为老年人提供多样化养老服务", "鼓励养老机构利用自身设施、服务资源和服务队伍，开展专业化养老服务", "鼓励机关、团体和企业事业单位开放所属服务场所，为老年人提供就餐、文化、娱乐、健身等服务", "鼓励农村集体经济组织和个人利用农村幸福院、村民委员会办公场所等，开展养老服务", "鼓励支持设立家庭照护床位，由专业养老服务组织以及其他组织和个人提供上门照护服务"]⟩
theorem rule_04240c5e77a3_24 (i : Nat) (e : Evidence) :
    review check_04240c5e77a3_24 i e = positive check_04240c5e77a3_24.mode ↔
    e.scope check_04240c5e77a3_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_04240c5e77a3_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_04240c5e77a3_24 i e
example : tests check_04240c5e77a3_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第十八条（节选）　下列事项必须经集体经济组织成员大会或者成员代表大会讨论通过：（一）年度财务预、决算方案；（二）年度成员依法承担费用和劳务的预、决算方案；（三）集体资产经营方式的确定及变更；（四）重要资产的处置和重大项目的投资；（五）年度收益分配方案；（六）其他重要事项。
按项核对办理要求
-/
def check_d4b877a29718_18 : Rule :=
  ⟨"下列事项必须经集体经济组织成员大会或者成员代表大会讨论通过：", .duty, ["年度财务预、决算方案", "年度成员依法承担费用和劳务的预、决算方案", "集体资产经营方式的确定及变更", "重要资产的处置和重大项目的投资", "年度收益分配方案", "其他重要事项"]⟩
theorem rule_d4b877a29718_18 (i : Nat) (e : Evidence) :
    review check_d4b877a29718_18 i e = positive check_d4b877a29718_18.mode ↔
    e.scope check_d4b877a29718_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4b877a29718_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4b877a29718_18 i e
example : tests check_d4b877a29718_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第二十七条（节选）　可分配盈余按照下列规定返还或者分配给成员，具体分配办法按照章程规定或者经成员大会决议确定：（一）按成员与本社的交易量或者交易额比例返还，返还总额不得低于可分配盈余的百分之六十；（二）按前项规定返还后的剩余部分，以成员账户中记载的出资额和公积金份额，以及本社接受国家财政直接补助和他人捐赠形成的财产平均量化到成员的份额，按比例分配给本社成员。
按项核对办理规定
-/
def check_902dd3cdc014_27 : Rule :=
  ⟨"可分配盈余按照下列规定返还或者分配给成员，具体分配办法按照章程规定或者经成员大会决议确定：", .standard, ["按成员与本社的交易量或者交易额比例返还，返还总额不得低于可分配盈余的百分之六十", "按前项规定返还后的剩余部分，以成员账户中记载的出资额和公积金份额，以及本社接受国家财政直接补助和他人捐赠形成的财产平均量化到成员的份额，按比例分配给本社成员"]⟩
theorem rule_902dd3cdc014_27 (i : Nat) (e : Evidence) :
    review check_902dd3cdc014_27 i e = positive check_902dd3cdc014_27.mode ↔
    e.scope check_902dd3cdc014_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_902dd3cdc014_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_902dd3cdc014_27 i e
example : tests check_902dd3cdc014_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第九条（节选）　发生劳动人事争议，当事人可以到下列调解组织申请调解：（一）用人单位劳动人事争议调解组织；（二）行业性、区域性劳动人事争议调解组织；（三）在乡镇、街道设立的具有劳动人事争议调解职能的组织；（四）依法设立的人民调解组织；（五）其他具有劳动人事争议调解职能的组织。
按项核对可选方式
-/
def check_ad20becafe1b_9 : Rule :=
  ⟨"发生劳动人事争议，当事人可以到下列调解组织申请调解：", .option, ["用人单位劳动人事争议调解组织", "行业性、区域性劳动人事争议调解组织", "在乡镇、街道设立的具有劳动人事争议调解职能的组织", "依法设立的人民调解组织", "其他具有劳动人事争议调解职能的组织"]⟩
theorem rule_ad20becafe1b_9 (i : Nat) (e : Evidence) :
    review check_ad20becafe1b_9 i e = positive check_ad20becafe1b_9.mode ↔
    e.scope check_ad20becafe1b_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad20becafe1b_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ad20becafe1b_9 i e
example : tests check_ad20becafe1b_9 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第十四条（节选）　依照本条例实行厂务公开的国有企业、国有控股企业和其他公有制企业，下列事项应当每年至少向职工代表大会报告一次，并由职工代表大会进行审议：（一）民主评议本单位中层以上管理人员的述职、述廉情况；（二）集体合同履行情况；（三）职工福利费的提取和使用情况；（四）业务招待费使用情况。
按项核对办理要求
-/
def check_fedf9fe73e64_14 : Rule :=
  ⟨"依照本条例实行厂务公开的国有企业、国有控股企业和其他公有制企业，下列事项应当每年至少向职工代表大会报告一次，并由职工代表大会进行审议：", .duty, ["民主评议本单位中层以上管理人员的述职、述廉情况", "集体合同履行情况", "职工福利费的提取和使用情况", "业务招待费使用情况"]⟩
theorem rule_fedf9fe73e64_14 (i : Nat) (e : Evidence) :
    review check_fedf9fe73e64_14 i e = positive check_fedf9fe73e64_14.mode ↔
    e.scope check_fedf9fe73e64_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fedf9fe73e64_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fedf9fe73e64_14 i e
example : tests check_fedf9fe73e64_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第九条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省人民政府、设区的市人民政府制定的规章；（二）地方性法规明确要求有关国家机关对专门事项作出的配套具体规定；（三）县级以上人民政府及其办公室（厅）制定的规范性文件；（四）县级以上监察委员会、人民法院、人民检察院制定的规范性文件；（五）依法应当报送备案的其他规范性文件。
按项核对办理要求
-/
def check_3e603cd6703c_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省人民政府、设区的市人民政府制定的规章", "地方性法规明确要求有关国家机关对专门事项作出的配套具体规定", "县级以上人民政府及其办公室（厅）制定的规范性文件", "县级以上监察委员会、人民法院、人民检察院制定的规范性文件", "依法应当报送备案的其他规范性文件"]⟩
theorem rule_3e603cd6703c_9 (i : Nat) (e : Evidence) :
    review check_3e603cd6703c_9 i e = positive check_3e603cd6703c_9.mode ↔
    e.scope check_3e603cd6703c_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3e603cd6703c_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3e603cd6703c_9 i e
example : tests check_3e603cd6703c_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）设区的市人民政府制定的规章；（二）设区的市、县（市、区）人民代表大会及其常务委员会作出的决议、决定等规范性文件；（三）乡镇人民代表大会作出的决议、决定等规范性文件；（四）依法应当报送备案的其他规范性文件。
按项核对办理要求
-/
def check_3e603cd6703c_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["设区的市人民政府制定的规章", "设区的市、县（市、区）人民代表大会及其常务委员会作出的决议、决定等规范性文件", "乡镇人民代表大会作出的决议、决定等规范性文件", "依法应当报送备案的其他规范性文件"]⟩
theorem rule_3e603cd6703c_10 (i : Nat) (e : Evidence) :
    review check_3e603cd6703c_10 i e = positive check_3e603cd6703c_10.mode ↔
    e.scope check_3e603cd6703c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3e603cd6703c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3e603cd6703c_10 i e
example : tests check_3e603cd6703c_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第三十四条（节选）　制定机关未按照书面审查意见、处理计划修改或者废止规范性文件的，人民代表大会有关专门委员会、常务委员会有关工作机构可以依法提出下列议案、建议，由主任会议决定提请人民代表大会常务委员会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）依法予以撤销。
按项核对可选方式
-/
def check_3e603cd6703c_34 : Rule :=
  ⟨"制定机关未按照书面审查意见、处理计划修改或者废止规范性文件的，人民代表大会有关专门委员会、常务委员会有关工作机构可以依法提出下列议案、建议，由主任会议决定提请人民代表大会常务委员会会议审议：", .option, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "依法予以撤销"]⟩
theorem rule_3e603cd6703c_34 (i : Nat) (e : Evidence) :
    review check_3e603cd6703c_34 i e = positive check_3e603cd6703c_34.mode ↔
    e.scope check_3e603cd6703c_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3e603cd6703c_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3e603cd6703c_34 i e
example : tests check_3e603cd6703c_34 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第三十条（节选）　土地整治项目后期管护资金可以通过下列途径筹集：（一）承包、租赁、拍卖项目工程使用权取得的收入；（二）乡（镇）人民政府、街道办事处和村（居）民委员会自筹资金；（三）经财政部门批准可以用于后期管护的资金。
按项核对可选方式
-/
def check_e93f5c3223c4_30 : Rule :=
  ⟨"土地整治项目后期管护资金可以通过下列途径筹集：", .option, ["承包、租赁、拍卖项目工程使用权取得的收入", "乡（镇）人民政府、街道办事处和村（居）民委员会自筹资金", "经财政部门批准可以用于后期管护的资金"]⟩
theorem rule_e93f5c3223c4_30 (i : Nat) (e : Evidence) :
    review check_e93f5c3223c4_30 i e = positive check_e93f5c3223c4_30.mode ↔
    e.scope check_e93f5c3223c4_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e93f5c3223c4_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e93f5c3223c4_30 i e
example : tests check_e93f5c3223c4_30 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第十七条（节选）　编制下列涉及土地利用的规划时，应当依法进行生态环境影响评价，明确对土壤以及地下水可能造成的不良影响和相应的预防措施：（一）国土空间规划；（二）区域、流域、海域的建设、开发利用的规划；（三）工业、农业、林业、能源、水利、交通、城市建设、旅游、自然资源开发的有关专项规划；（四）国家和省确定的其他规划。
按项核对办理要求
-/
def check_3bab600ae07f_17 : Rule :=
  ⟨"编制下列涉及土地利用的规划时，应当依法进行生态环境影响评价，明确对土壤以及地下水可能造成的不良影响和相应的预防措施：", .duty, ["国土空间规划", "区域、流域、海域的建设、开发利用的规划", "工业、农业、林业、能源、水利、交通、城市建设、旅游、自然资源开发的有关专项规划", "国家和省确定的其他规划"]⟩
theorem rule_3bab600ae07f_17 (i : Nat) (e : Evidence) :
    review check_3bab600ae07f_17 i e = positive check_3bab600ae07f_17.mode ↔
    e.scope check_3bab600ae07f_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bab600ae07f_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bab600ae07f_17 i e
example : tests check_3bab600ae07f_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第十二条（节选）　省人民代表大会及其常务委员会可以就下列事项制定地方性法规：（一）为执行法律、行政法规，需要根据本行政区域的实际情况作出规定的事项；（二）属于地方性事务需要制定地方性法规的事项。
按项核对地方立法事项
-/
def check_0a3ad8d73c99_12 : Rule :=
  ⟨"省人民代表大会及其常务委员会可以就下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规，需要根据本行政区域的实际情况作出规定的事项", "属于地方性事务需要制定地方性法规的事项"]⟩
theorem rule_0a3ad8d73c99_12 (i : Nat) (e : Evidence) :
    review check_0a3ad8d73c99_12 i e = positive check_0a3ad8d73c99_12.mode ↔
    e.scope check_0a3ad8d73c99_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a3ad8d73c99_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0a3ad8d73c99_12 i e
example : tests check_0a3ad8d73c99_12 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第三十五条（节选）　开展农民专业合作社信用互助业务的，应当具备下列条件，并经所在地县（市、区）人民政府地方金融监管机构批准：（一）已经依法办理工商注册登记手续，且具有法人资格；（二）固定资产五十万元以上；（三）理事、监事、高级管理人员应当具备履行职责所需的专业能力和良好诚信记录；（四）有健全的业务操作规范和内部控制、风险管理制度；（五）法律、行政法规规定的其他条件。
按项核对办理要求
-/
def check_071ecaa0feff_35 : Rule :=
  ⟨"开展农民专业合作社信用互助业务的，应当具备下列条件，并经所在地县（市、区）人民政府地方金融监管机构批准：", .duty, ["已经依法办理工商注册登记手续，且具有法人资格", "固定资产五十万元以上", "理事、监事、高级管理人员应当具备履行职责所需的专业能力和良好诚信记录", "有健全的业务操作规范和内部控制、风险管理制度", "法律、行政法规规定的其他条件"]⟩
theorem rule_071ecaa0feff_35 (i : Nat) (e : Evidence) :
    review check_071ecaa0feff_35 i e = positive check_071ecaa0feff_35.mode ↔
    e.scope check_071ecaa0feff_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_071ecaa0feff_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_071ecaa0feff_35 i e
example : tests check_071ecaa0feff_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第四十条（节选）　涉及宗教内容的出版物和互联网宗教信息服务，不得含有下列内容：（一）破坏信教公民与不信教公民和睦相处的；（二）破坏不同宗教之间和睦以及宗教内部和睦的；（三）歧视、侮辱信教公民或者不信教公民的；（四）宣扬宗教极端主义的；（五）违背宗教的独立自主自办原则的；（六）其他法律、法规规定禁止的内容。
按项核对明列禁止
-/
def check_7c497a7af6eb_40 : Rule :=
  ⟨"涉及宗教内容的出版物和互联网宗教信息服务，不得含有下列内容：", .ban, ["破坏信教公民与不信教公民和睦相处的", "破坏不同宗教之间和睦以及宗教内部和睦的", "歧视、侮辱信教公民或者不信教公民的", "宣扬宗教极端主义的", "违背宗教的独立自主自办原则的", "其他法律、法规规定禁止的内容"]⟩
theorem rule_7c497a7af6eb_40 (i : Nat) (e : Evidence) :
    review check_7c497a7af6eb_40 i e = positive check_7c497a7af6eb_40.mode ↔
    e.scope check_7c497a7af6eb_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c497a7af6eb_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c497a7af6eb_40 i e
example : tests check_7c497a7af6eb_40 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第九条（节选）　土地利用总体规划按下列规定审批：（一）省土地利用总体规划，报国务院批准；（二）省人民政府所在地的市、人口在一百万以上的城市以及国务院指定的城市的土地利用总体规划，经省人民政府审查同意后，报国务院批准；（三）本条第一项、第二项规定以外的土地利用总体规划，逐级报省人民政府批准。
按项核对办理规定
-/
def check_feb9c044a4c4_9 : Rule :=
  ⟨"土地利用总体规划按下列规定审批：", .standard, ["省土地利用总体规划，报国务院批准", "省人民政府所在地的市、人口在一百万以上的城市以及国务院指定的城市的土地利用总体规划，经省人民政府审查同意后，报国务院批准", "本条第一项、第二项规定以外的土地利用总体规划，逐级报省人民政府批准"]⟩
theorem rule_feb9c044a4c4_9 (i : Nat) (e : Evidence) :
    review check_feb9c044a4c4_9 i e = positive check_feb9c044a4c4_9.mode ↔
    e.scope check_feb9c044a4c4_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_feb9c044a4c4_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_feb9c044a4c4_9 i e
example : tests check_feb9c044a4c4_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第十六条（节选）　耕地开垦费按下列标准缴纳：（一）经批准占用基本农田的，按被占用耕地前三年平均年产值的十至十二倍缴纳；（二）经批准占用基本农田以外的耕地的，按被占用耕地前三年平均年产值的八至十倍缴纳。
按项核对办理规定
-/
def check_feb9c044a4c4_16 : Rule :=
  ⟨"耕地开垦费按下列标准缴纳：", .standard, ["经批准占用基本农田的，按被占用耕地前三年平均年产值的十至十二倍缴纳", "经批准占用基本农田以外的耕地的，按被占用耕地前三年平均年产值的八至十倍缴纳"]⟩
theorem rule_feb9c044a4c4_16 (i : Nat) (e : Evidence) :
    review check_feb9c044a4c4_16 i e = positive check_feb9c044a4c4_16.mode ↔
    e.scope check_feb9c044a4c4_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_feb9c044a4c4_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_feb9c044a4c4_16 i e
example : tests check_feb9c044a4c4_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第二十五条（节选）　征用土地按下列标准进行补偿：（一）征用城市规划区范围内的耕地（含园地、鱼塘、藕塘，下同），土地补偿费标准为该耕地被征用前三年平均年产值的八至十倍；（二）征用城市规划区范围外的耕地，土地补偿费标准为该耕地被征用前三年平均年产值的六至八倍；（三）征用林地、牧草地、苇塘、水面等农用地，土地补偿费标准为邻近一般耕地前三年平均年产值的五至六倍；（四）征用乡（镇）、村公共设施或者公益事业、乡镇企业和农村村民住宅占用的集体所有土地，土地补偿费标准为邻近一般耕地前三年平均年产值的五至七倍；（五）征用未利用地，土地补偿费标准为邻近一般耕地前三年平均年产值的三倍。
按项核对办理规定
-/
def check_feb9c044a4c4_25 : Rule :=
  ⟨"征用土地按下列标准进行补偿：", .standard, ["征用城市规划区范围内的耕地（含园地、鱼塘、藕塘，下同），土地补偿费标准为该耕地被征用前三年平均年产值的八至十倍", "征用城市规划区范围外的耕地，土地补偿费标准为该耕地被征用前三年平均年产值的六至八倍", "征用林地、牧草地、苇塘、水面等农用地，土地补偿费标准为邻近一般耕地前三年平均年产值的五至六倍", "征用乡（镇）、村公共设施或者公益事业、乡镇企业和农村村民住宅占用的集体所有土地，土地补偿费标准为邻近一般耕地前三年平均年产值的五至七倍", "征用未利用地，土地补偿费标准为邻近一般耕地前三年平均年产值的三倍"]⟩
theorem rule_feb9c044a4c4_25 (i : Nat) (e : Evidence) :
    review check_feb9c044a4c4_25 i e = positive check_feb9c044a4c4_25.mode ↔
    e.scope check_feb9c044a4c4_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_feb9c044a4c4_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_feb9c044a4c4_25 i e
example : tests check_feb9c044a4c4_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第二十七条（节选）　居民会议讨论和决定下列事项：（一）制定或者修改居民自治章程、居民公约；（二）审议居民委员会的年度工作报告，评议居民委员会成员的工作；（三）接受社会捐赠等资金、物资的管理使用方案；（四）社区服务项目实施方案；（五）社区公共空间改造、公共服务设施完善等项目实施方案；（六）其他涉及全体居民利益的重要事项。
按项核对审议与决定事项
-/
def check_4af06e34dada_27 : Rule :=
  ⟨"居民会议讨论和决定下列事项：", .agenda, ["制定或者修改居民自治章程、居民公约", "审议居民委员会的年度工作报告，评议居民委员会成员的工作", "接受社会捐赠等资金、物资的管理使用方案", "社区服务项目实施方案", "社区公共空间改造、公共服务设施完善等项目实施方案", "其他涉及全体居民利益的重要事项"]⟩
theorem rule_4af06e34dada_27 (i : Nat) (e : Evidence) :
    review check_4af06e34dada_27 i e = positive check_4af06e34dada_27.mode ↔
    e.scope check_4af06e34dada_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4af06e34dada_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4af06e34dada_27 i e
example : tests check_4af06e34dada_27 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第七条（节选）　教师资格按下列规定认定：（一）小学、幼儿园教师资格由县（市、区）教育行政部门认定；（二）中学、职业高中、职业中专教师资格由市（地）教育行政部门认定；（三）中等专业学校教师资格由省教育行政部门组织有关部门认定；（四）技工学校教师资格由省教育行政部门会同劳动行政部门认定；（五）省属普通高等院校教师资格由省教育行政部门认定或者委托高等院校认定；（六）中央驻本省院校教师资格由其主管部门认定。
按项核对办理规定
-/
def check_cf515eb8c550_7 : Rule :=
  ⟨"教师资格按下列规定认定：", .standard, ["小学、幼儿园教师资格由县（市、区）教育行政部门认定", "中学、职业高中、职业中专教师资格由市（地）教育行政部门认定", "中等专业学校教师资格由省教育行政部门组织有关部门认定", "技工学校教师资格由省教育行政部门会同劳动行政部门认定", "省属普通高等院校教师资格由省教育行政部门认定或者委托高等院校认定", "中央驻本省院校教师资格由其主管部门认定"]⟩
theorem rule_cf515eb8c550_7 (i : Nat) (e : Evidence) :
    review check_cf515eb8c550_7 i e = positive check_cf515eb8c550_7.mode ↔
    e.scope check_cf515eb8c550_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cf515eb8c550_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cf515eb8c550_7 i e
example : tests check_cf515eb8c550_7 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第十三条（节选）　井下开采必须具有以下图纸资料：（一）地质说明书及地质图；（二）矿井总布置图和矿井上下对照图；（三）矿井井巷、采场布置图；（四）矿井通风、排水、供电系统图；（五）国家规定的其他图纸。
按项核对办理要求
-/
def check_79f283f17670_13 : Rule :=
  ⟨"井下开采必须具有以下图纸资料：", .duty, ["地质说明书及地质图", "矿井总布置图和矿井上下对照图", "矿井井巷、采场布置图", "矿井通风、排水、供电系统图", "国家规定的其他图纸"]⟩
theorem rule_79f283f17670_13 (i : Nat) (e : Evidence) :
    review check_79f283f17670_13 i e = positive check_79f283f17670_13.mode ↔
    e.scope check_79f283f17670_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_79f283f17670_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_79f283f17670_13 i e
example : tests check_79f283f17670_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第十四条（节选）　综合督导和专项督导按照下列程序实施：（一）确定教育督导目的、内容，提前向被督导单位发出书面通知；（二）督促、指导被督导单位进行自查并提出自查报告；（三）对被督导单位进行检查或者评估，必要时可以进行复查；（四）向被督导单位通报督导结论，提出整改意见；（五）向本级人民政府和上一级教育督导机构提出督导报告，必要时可以将督导结论在本行政区域内通报或者向社会公布。
按项核对办理规定
-/
def check_f565d27448f3_14 : Rule :=
  ⟨"综合督导和专项督导按照下列程序实施：", .standard, ["确定教育督导目的、内容，提前向被督导单位发出书面通知", "督促、指导被督导单位进行自查并提出自查报告", "对被督导单位进行检查或者评估，必要时可以进行复查", "向被督导单位通报督导结论，提出整改意见", "向本级人民政府和上一级教育督导机构提出督导报告，必要时可以将督导结论在本行政区域内通报或者向社会公布"]⟩
theorem rule_f565d27448f3_14 (i : Nat) (e : Evidence) :
    review check_f565d27448f3_14 i e = positive check_f565d27448f3_14.mode ↔
    e.scope check_f565d27448f3_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f565d27448f3_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f565d27448f3_14 i e
example : tests check_f565d27448f3_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第十一条（节选）　村务公开应当按照下列程序进行：（一）村民委员会依法提出村务公开的具体方案；（二）村务监督委员会对具体方案进行审查并提出意见；（三）村党组织和村民委员会召开联席会议，讨论确定公开方案；（四）村民委员会对公开方案确定的内容按照规定的形式和时间予以公布。
按项核对办理要求
-/
def check_73c4da83116c_11 : Rule :=
  ⟨"村务公开应当按照下列程序进行：", .duty, ["村民委员会依法提出村务公开的具体方案", "村务监督委员会对具体方案进行审查并提出意见", "村党组织和村民委员会召开联席会议，讨论确定公开方案", "村民委员会对公开方案确定的内容按照规定的形式和时间予以公布"]⟩
theorem rule_73c4da83116c_11 (i : Nat) (e : Evidence) :
    review check_73c4da83116c_11 i e = positive check_73c4da83116c_11.mode ↔
    e.scope check_73c4da83116c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_73c4da83116c_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_73c4da83116c_11 i e
example : tests check_73c4da83116c_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第二十七条（节选）　海域使用权最高期限，按照下列规定执行：（一）增殖、养殖用海十五年；（二）拆船用海二十年；（三）旅游、娱乐用海二十五年；（四）盐业、矿业用海三十年；（五）公益事业用海四十年；（六）港口、修造船厂等建设工程用海五十年。
按项核对办理规定
-/
def check_26f07fd0c6c7_27 : Rule :=
  ⟨"海域使用权最高期限，按照下列规定执行：", .standard, ["增殖、养殖用海十五年", "拆船用海二十年", "旅游、娱乐用海二十五年", "盐业、矿业用海三十年", "公益事业用海四十年", "港口、修造船厂等建设工程用海五十年"]⟩
theorem rule_26f07fd0c6c7_27 (i : Nat) (e : Evidence) :
    review check_26f07fd0c6c7_27 i e = positive check_26f07fd0c6c7_27.mode ↔
    e.scope check_26f07fd0c6c7_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_26f07fd0c6c7_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_26f07fd0c6c7_27 i e
example : tests check_26f07fd0c6c7_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第七十一条（节选）　消费者也可以选择下列途径解决争议：（一）请求消费者协会或者依法成立的其他调解组织调解；（二）向有关部门投诉；（三）根据与经营者达成的仲裁协议提请仲裁机构仲裁；（四）向人民法院提起诉讼。
按项核对可选方式
-/
def check_4ff885f9e29d_71 : Rule :=
  ⟨"消费者也可以选择下列途径解决争议：", .option, ["请求消费者协会或者依法成立的其他调解组织调解", "向有关部门投诉", "根据与经营者达成的仲裁协议提请仲裁机构仲裁", "向人民法院提起诉讼"]⟩
theorem rule_4ff885f9e29d_71 (i : Nat) (e : Evidence) :
    review check_4ff885f9e29d_71 i e = positive check_4ff885f9e29d_71.mode ↔
    e.scope check_4ff885f9e29d_71.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4ff885f9e29d_71 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4ff885f9e29d_71 i e
example : tests check_4ff885f9e29d_71 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第十二条（节选）　涉案财物价格认定，按照下列程序进行：（一）价格认定提出机关提出协助申请；（二）价格认定机构受理；（三）价格认定机构对涉案财物调查、勘验、测算、论证；（四）价格认定机构出具价格认定结论书。
按项核对办理规定
-/
def check_34e1f9b0d3fe_12 : Rule :=
  ⟨"涉案财物价格认定，按照下列程序进行：", .standard, ["价格认定提出机关提出协助申请", "价格认定机构受理", "价格认定机构对涉案财物调查、勘验、测算、论证", "价格认定机构出具价格认定结论书"]⟩
theorem rule_34e1f9b0d3fe_12 (i : Nat) (e : Evidence) :
    review check_34e1f9b0d3fe_12 i e = positive check_34e1f9b0d3fe_12.mode ↔
    e.scope check_34e1f9b0d3fe_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_34e1f9b0d3fe_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_34e1f9b0d3fe_12 i e
example : tests check_34e1f9b0d3fe_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第十九条（节选）　建设单位应当在物业主管部门、街道办事处、乡镇人民政府的监督下，按照规定向前期物业服务人移交物业服务用房和下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图、分户验收等竣工验收资料；（二）设施设备的安装、使用和维护保养等技术资料；（三）物业质量保修文件和物业使用说明文件；（四）业主名册；（五）物业管理必需的其他资料。
按项核对办理要求
-/
def check_4a45af942e52_19 : Rule :=
  ⟨"建设单位应当在物业主管部门、街道办事处、乡镇人民政府的监督下，按照规定向前期物业服务人移交物业服务用房和下列资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图、分户验收等竣工验收资料", "设施设备的安装、使用和维护保养等技术资料", "物业质量保修文件和物业使用说明文件", "业主名册", "物业管理必需的其他资料"]⟩
theorem rule_4a45af942e52_19 (i : Nat) (e : Evidence) :
    review check_4a45af942e52_19 i e = positive check_4a45af942e52_19.mode ↔
    e.scope check_4a45af942e52_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4a45af942e52_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4a45af942e52_19 i e
example : tests check_4a45af942e52_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第十六条（节选）　单位和个人从事下列活动，应当制定安全措施并经县级以上人民政府电力管理部门批准：（一）在架空电力线路保护区内进行农田水利基本建设工程以及打桩、钻探、开挖等作业；（二）起重机械的任何部位进入架空电力线路保护区进行施工；（三）与架空电力导线的垂直距离小于导线距穿越物体之间的安全距离，通过架空电力线路保护区；（四）在电力电缆线路保护区内进行作业。
按项核对办理要求
-/
def check_eb386d22c9e8_16 : Rule :=
  ⟨"单位和个人从事下列活动，应当制定安全措施并经县级以上人民政府电力管理部门批准：", .duty, ["在架空电力线路保护区内进行农田水利基本建设工程以及打桩、钻探、开挖等作业", "起重机械的任何部位进入架空电力线路保护区进行施工", "与架空电力导线的垂直距离小于导线距穿越物体之间的安全距离，通过架空电力线路保护区", "在电力电缆线路保护区内进行作业"]⟩
theorem rule_eb386d22c9e8_16 (i : Nat) (e : Evidence) :
    review check_eb386d22c9e8_16 i e = positive check_eb386d22c9e8_16.mode ↔
    e.scope check_eb386d22c9e8_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb386d22c9e8_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb386d22c9e8_16 i e
example : tests check_eb386d22c9e8_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第十七条（节选）　省政府应当将下列事项及时报省人大常委会备案：（一）省政府制定的关于预算方面的规章、决定和命令；（二）省级预算与各市预算有关收入和支出项目的划分、各市向省上解收入、省对下级返还或者体制补助的具体办法；（三）上报国家的预算收支总表和批复的省级一级预算部门、单位的预算收支表；（四）省对下级转移支付表；（五）省人大常委会认为应当报备案的其他事项。
按项核对办理要求
-/
def check_effea198ecce_17 : Rule :=
  ⟨"省政府应当将下列事项及时报省人大常委会备案：", .duty, ["省政府制定的关于预算方面的规章、决定和命令", "省级预算与各市预算有关收入和支出项目的划分、各市向省上解收入、省对下级返还或者体制补助的具体办法", "上报国家的预算收支总表和批复的省级一级预算部门、单位的预算收支表", "省对下级转移支付表", "省人大常委会认为应当报备案的其他事项"]⟩
theorem rule_effea198ecce_17 (i : Nat) (e : Evidence) :
    review check_effea198ecce_17 i e = positive check_effea198ecce_17.mode ↔
    e.scope check_effea198ecce_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_effea198ecce_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_effea198ecce_17 i e
example : tests check_effea198ecce_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第九条（节选）　对下列种质资源应当予以重点保护：（一）列入国家和省重点保护天然种质资源目录的；（二）珍稀、濒危的；（三）本省特有的和需要保护的地方特色农作物、乡土树种等；（四）其他具有特殊价值需要重点保护的。
按项核对办理要求
-/
def check_d9e5e12fe0d8_9 : Rule :=
  ⟨"对下列种质资源应当予以重点保护：", .duty, ["列入国家和省重点保护天然种质资源目录的", "珍稀、濒危的", "本省特有的和需要保护的地方特色农作物、乡土树种等", "其他具有特殊价值需要重点保护的"]⟩
theorem rule_d9e5e12fe0d8_9 (i : Nat) (e : Evidence) :
    review check_d9e5e12fe0d8_9 i e = positive check_d9e5e12fe0d8_9.mode ↔
    e.scope check_d9e5e12fe0d8_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d9e5e12fe0d8_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d9e5e12fe0d8_9 i e
example : tests check_d9e5e12fe0d8_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第三十七条（节选）　鼓励和支持公民、法人和其他组织按照有关规定，通过下列方式参与红色文化保护传承活动：（一）通过捐赠、开展志愿服务和提供技术支持等方式参与红色文化保护传承；（二）开展红色文化收集整理、调查研究和学术研讨；（三）创作红色文化题材文学艺术作品；（四）建设红色文化主题博物馆、纪念馆等。
按项核对政策支持
-/
def check_da4d6a09815e_37 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织按照有关规定，通过下列方式参与红色文化保护传承活动：", .support, ["通过捐赠、开展志愿服务和提供技术支持等方式参与红色文化保护传承", "开展红色文化收集整理、调查研究和学术研讨", "创作红色文化题材文学艺术作品", "建设红色文化主题博物馆、纪念馆等"]⟩
theorem rule_da4d6a09815e_37 (i : Nat) (e : Evidence) :
    review check_da4d6a09815e_37 i e = positive check_da4d6a09815e_37.mode ↔
    e.scope check_da4d6a09815e_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_da4d6a09815e_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_da4d6a09815e_37 i e
example : tests check_da4d6a09815e_37 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第十二条（节选）　胶东调水工程的保护范围，按照下列标准划定：（一）沉沙池、渠道、倒虹、渡槽管理范围边缘向外延伸一百米的区域；（二）隧洞垂直中心线两侧水平方向各二百米的区域；（三）地下输水管道、暗渠、涵洞垂直中心线两侧水平方向各五十米的区域；（四）泵站、水闸管理范围边缘向外延伸五十米的区域；（五）调蓄工程管理范围边缘向外延伸三百米的区域；（六）穿越河道的输水工程中心线向河道上游延伸五百米、下游延伸一千米的区域。
按项核对办理规定
-/
def check_9575b7730ced_12 : Rule :=
  ⟨"胶东调水工程的保护范围，按照下列标准划定：", .standard, ["沉沙池、渠道、倒虹、渡槽管理范围边缘向外延伸一百米的区域", "隧洞垂直中心线两侧水平方向各二百米的区域", "地下输水管道、暗渠、涵洞垂直中心线两侧水平方向各五十米的区域", "泵站、水闸管理范围边缘向外延伸五十米的区域", "调蓄工程管理范围边缘向外延伸三百米的区域", "穿越河道的输水工程中心线向河道上游延伸五百米、下游延伸一千米的区域"]⟩
theorem rule_9575b7730ced_12 (i : Nat) (e : Evidence) :
    review check_9575b7730ced_12 i e = positive check_9575b7730ced_12.mode ↔
    e.scope check_9575b7730ced_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9575b7730ced_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9575b7730ced_12 i e
example : tests check_9575b7730ced_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第二十三条（节选）　著作权行政管理部门根据当事人的申请，可以对下列著作权纠纷进行调解：（一）著作权侵权纠纷；（二）著作权合同纠纷；（三）可以由著作权行政管理部门调解的其他著作权纠纷。
按项核对可选方式
-/
def check_db26ec271489_23 : Rule :=
  ⟨"著作权行政管理部门根据当事人的申请，可以对下列著作权纠纷进行调解：", .option, ["著作权侵权纠纷", "著作权合同纠纷", "可以由著作权行政管理部门调解的其他著作权纠纷"]⟩
theorem rule_db26ec271489_23 (i : Nat) (e : Evidence) :
    review check_db26ec271489_23 i e = positive check_db26ec271489_23.mode ↔
    e.scope check_db26ec271489_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_db26ec271489_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_db26ec271489_23 i e
example : tests check_db26ec271489_23 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第十二条（节选）　有关生态环境影响的篇章或者说明应当符合生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等分区管控要求，并包括下列内容：（一）规划实施对生态环境可能造成影响的分析、预测和评估，主要包括资源环境承载能力分析、不良生态环境影响的分析和预测、生态保护目标以及与相关规划的生态环境协调性分析；（二）预防或者减轻不良生态环境影响的对策和措施，主要包括预防或者减轻不良生态环境影响的政策、管理或者技术等措施。
按项核对办理要求
-/
def check_93c4d81f64b3_12 : Rule :=
  ⟨"有关生态环境影响的篇章或者说明应当符合生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等分区管控要求，并包括下列内容：", .duty, ["规划实施对生态环境可能造成影响的分析、预测和评估，主要包括资源环境承载能力分析、不良生态环境影响的分析和预测、生态保护目标以及与相关规划的生态环境协调性分析", "预防或者减轻不良生态环境影响的对策和措施，主要包括预防或者减轻不良生态环境影响的政策、管理或者技术等措施"]⟩
theorem rule_93c4d81f64b3_12 (i : Nat) (e : Evidence) :
    review check_93c4d81f64b3_12 i e = positive check_93c4d81f64b3_12.mode ↔
    e.scope check_93c4d81f64b3_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93c4d81f64b3_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_93c4d81f64b3_12 i e
example : tests check_93c4d81f64b3_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第十八条（节选）　生态环境主管部门应当依照下列规定对生态环境影响报告书组织审查：（一）省人民政府及其有关部门审批的专项规划，其生态环境影响报告书由省人民政府生态环境主管部门组织审查；（二）设区的市人民政府及其有关部门、县（市、区）人民政府审批的专项规划，其生态环境影响报告书由设区的市人民政府生态环境主管部门组织审查。
按项核对办理要求
-/
def check_93c4d81f64b3_18 : Rule :=
  ⟨"生态环境主管部门应当依照下列规定对生态环境影响报告书组织审查：", .duty, ["省人民政府及其有关部门审批的专项规划，其生态环境影响报告书由省人民政府生态环境主管部门组织审查", "设区的市人民政府及其有关部门、县（市、区）人民政府审批的专项规划，其生态环境影响报告书由设区的市人民政府生态环境主管部门组织审查"]⟩
theorem rule_93c4d81f64b3_18 (i : Nat) (e : Evidence) :
    review check_93c4d81f64b3_18 i e = positive check_93c4d81f64b3_18.mode ↔
    e.scope check_93c4d81f64b3_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93c4d81f64b3_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_93c4d81f64b3_18 i e
example : tests check_93c4d81f64b3_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第二十一条（节选）　生态环境影响报告书符合下列规定要求的，审查小组应当出具通过审查的意见：（一）基础资料、数据真实；（二）评价方法适当；（三）生态环境影响分析、预测和评估准确、可靠；（四）符合区域生态环境分区管控要求，预防或者减轻不良生态环境影响的对策和措施合理、有效；（五）对征求意见的采纳与不采纳情况进行了合理说明；（六）内容完备，不存在重大缺陷或者遗漏；（七）生态环境影响评价结论科学。
按项核对办理要求
-/
def check_93c4d81f64b3_21 : Rule :=
  ⟨"生态环境影响报告书符合下列规定要求的，审查小组应当出具通过审查的意见：", .duty, ["基础资料、数据真实", "评价方法适当", "生态环境影响分析、预测和评估准确、可靠", "符合区域生态环境分区管控要求，预防或者减轻不良生态环境影响的对策和措施合理、有效", "对征求意见的采纳与不采纳情况进行了合理说明", "内容完备，不存在重大缺陷或者遗漏", "生态环境影响评价结论科学"]⟩
theorem rule_93c4d81f64b3_21 (i : Nat) (e : Evidence) :
    review check_93c4d81f64b3_21 i e = positive check_93c4d81f64b3_21.mode ↔
    e.scope check_93c4d81f64b3_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93c4d81f64b3_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_93c4d81f64b3_21 i e
example : tests check_93c4d81f64b3_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第二十七条（节选）　在风景名胜区内修建缆车、索道、水库、铁路、高等级公路等重大建设工程，在依照本条例第二十六条规定报经风景名胜区管理机构审核前，应当按照下列规定进行项目选址方案核准：（一）在国家级风景名胜区内修建重大建设工程，报省住房城乡建设主管部门核准；（二）在省级风景名胜区内修建重大建设工程，报设区的市风景名胜区主管部门核准。
按项核对办理要求
-/
def check_9e65b85b63f3_27 : Rule :=
  ⟨"在风景名胜区内修建缆车、索道、水库、铁路、高等级公路等重大建设工程，在依照本条例第二十六条规定报经风景名胜区管理机构审核前，应当按照下列规定进行项目选址方案核准：", .duty, ["在国家级风景名胜区内修建重大建设工程，报省住房城乡建设主管部门核准", "在省级风景名胜区内修建重大建设工程，报设区的市风景名胜区主管部门核准"]⟩
theorem rule_9e65b85b63f3_27 (i : Nat) (e : Evidence) :
    review check_9e65b85b63f3_27 i e = positive check_9e65b85b63f3_27.mode ↔
    e.scope check_9e65b85b63f3_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e65b85b63f3_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9e65b85b63f3_27 i e
example : tests check_9e65b85b63f3_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
