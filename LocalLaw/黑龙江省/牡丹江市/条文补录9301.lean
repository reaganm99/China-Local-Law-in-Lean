import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第十二条（节选）　市人民代表大会及其常务委员会对前条规定的事项制定地方性法规，可以就下列事项作出规定：（一）为执行法律、行政法规的规定，需要根据本市的实际情况作具体规定的事项；（二）属于本市地方性事务需要制定地方性法规的事项。
按项核对可选方式
-/
def check_6a4070e826e5_12 : Rule :=
  ⟨"市人民代表大会及其常务委员会对前条规定的事项制定地方性法规，可以就下列事项作出规定：", .option, ["为执行法律、行政法规的规定，需要根据本市的实际情况作具体规定的事项", "属于本市地方性事务需要制定地方性法规的事项"]⟩
theorem rule_6a4070e826e5_12 (i : Nat) (e : Evidence) :
    review check_6a4070e826e5_12 i e = positive check_6a4070e826e5_12.mode ↔
    e.scope check_6a4070e826e5_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a4070e826e5_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6a4070e826e5_12 i e
example : tests check_6a4070e826e5_12 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第三十条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）市人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）市人民政府关于国有资产管理情况的报告；（五）市人民政府关于债务管理情况的报告；（六）常务委员会执法检查组提出的执法检查报告；（七）专门委员会关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（八）常务委员会法制工作委员会关于备案审查工作情况的报告；（九）关于市人民代表大会会议代表建议、批评和意见办理情况的报告；（十）其他报告。
按项核对审议与决定事项
-/
def check_10f051256158_30 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "市人民政府关于年度环境状况和环境保护目标完成情况的报告", "市人民政府关于国有资产管理情况的报告", "市人民政府关于债务管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "关于市人民代表大会会议代表建议、批评和意见办理情况的报告", "其他报告"]⟩
theorem rule_10f051256158_30 (i : Nat) (e : Evidence) :
    review check_10f051256158_30 i e = positive check_10f051256158_30.mode ↔
    e.scope check_10f051256158_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_10f051256158_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_10f051256158_30 i e
example : tests check_10f051256158_30 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第八条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_4644d65bf309_8 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_4644d65bf309_8 (i : Nat) (e : Evidence) :
    review check_4644d65bf309_8 i e = positive check_4644d65bf309_8.mode ↔
    e.scope check_4644d65bf309_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4644d65bf309_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4644d65bf309_8 i e
example : tests check_4644d65bf309_8 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第十三条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_4644d65bf309_13 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_4644d65bf309_13 (i : Nat) (e : Evidence) :
    review check_4644d65bf309_13 i e = positive check_4644d65bf309_13.mode ↔
    e.scope check_4644d65bf309_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4644d65bf309_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4644d65bf309_13 i e
example : tests check_4644d65bf309_13 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第七条（节选）　建设单位应当向物业所在地街道办事处、乡镇人民政府提供召开首次业主大会会议所需要的下列资料：（一）经备案的物业管理区域划分文件；（二）物业管理区域内建筑物、构筑物及配套设施设备和相关场地明细；（三）业主名册；（四）建筑规划总平面图；（五）共用设施设备交付使用情况；（六）物业服务用房配置情况；（七）召开首次业主大会会议必需的其他资料。
按项核对办理要求
-/
def check_e0f78c6b535f_7 : Rule :=
  ⟨"建设单位应当向物业所在地街道办事处、乡镇人民政府提供召开首次业主大会会议所需要的下列资料：", .duty, ["经备案的物业管理区域划分文件", "物业管理区域内建筑物、构筑物及配套设施设备和相关场地明细", "业主名册", "建筑规划总平面图", "共用设施设备交付使用情况", "物业服务用房配置情况", "召开首次业主大会会议必需的其他资料"]⟩
theorem rule_e0f78c6b535f_7 (i : Nat) (e : Evidence) :
    review check_e0f78c6b535f_7 i e = positive check_e0f78c6b535f_7.mode ↔
    e.scope check_e0f78c6b535f_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e0f78c6b535f_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e0f78c6b535f_7 i e
example : tests check_e0f78c6b535f_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第十一条（节选）　产生餐厨废弃物的单位和其他生产经营者应当遵守下列规定：（一）将餐厨废弃物单独投放于取得特许经营权的餐厨废弃物收运企业（以下简称餐厨废弃物收运企业）提供的专用收集容器内，保持专用收集容器完好、密闭，不得将餐厨废弃物裸露存放。（二）不得将非餐厨废弃物与餐厨废弃物混合投放于专用收集容器内。（三）不得将餐厨废弃物排入湖泊、河道、公共排水设施、公共厕所等地点和其他生活垃圾收集设施中。（四）不得将餐厨废弃物交给未取得特许经营权的企业收运、处置。（五）法律、法规规定的其他要求。
按项核对办理要求
-/
def check_124fd57301a6_11 : Rule :=
  ⟨"产生餐厨废弃物的单位和其他生产经营者应当遵守下列规定：", .duty, ["将餐厨废弃物单独投放于取得特许经营权的餐厨废弃物收运企业（以下简称餐厨废弃物收运企业）提供的专用收集容器内，保持专用收集容器完好、密闭，不得将餐厨废弃物裸露存放", "不得将非餐厨废弃物与餐厨废弃物混合投放于专用收集容器内", "不得将餐厨废弃物排入湖泊、河道、公共排水设施、公共厕所等地点和其他生活垃圾收集设施中", "不得将餐厨废弃物交给未取得特许经营权的企业收运、处置", "法律、法规规定的其他要求"]⟩
theorem rule_124fd57301a6_11 (i : Nat) (e : Evidence) :
    review check_124fd57301a6_11 i e = positive check_124fd57301a6_11.mode ↔
    e.scope check_124fd57301a6_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_124fd57301a6_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_124fd57301a6_11 i e
example : tests check_124fd57301a6_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第十三条（节选）　餐厨废弃物处置企业应当遵守下列规定：（一）按照国家有关规定和标准配备餐厨废弃物处置设施、设备，并定期维护，保证其正常运行。（二）按照国家有关规定和标准处置餐厨废弃物，按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止污染环境。（三）对接收的餐厨废弃物自行集中处置。（四）对接收的餐厨废弃物准确称重计量。（五）法律、法规规定的其他要求。
按项核对办理要求
-/
def check_124fd57301a6_13 : Rule :=
  ⟨"餐厨废弃物处置企业应当遵守下列规定：", .duty, ["按照国家有关规定和标准配备餐厨废弃物处置设施、设备，并定期维护，保证其正常运行", "按照国家有关规定和标准处置餐厨废弃物，按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止污染环境", "对接收的餐厨废弃物自行集中处置", "对接收的餐厨废弃物准确称重计量", "法律、法规规定的其他要求"]⟩
theorem rule_124fd57301a6_13 (i : Nat) (e : Evidence) :
    review check_124fd57301a6_13 i e = positive check_124fd57301a6_13.mode ↔
    e.scope check_124fd57301a6_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_124fd57301a6_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_124fd57301a6_13 i e
example : tests check_124fd57301a6_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
