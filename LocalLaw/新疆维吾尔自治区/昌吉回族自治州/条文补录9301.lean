import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第十一条（节选）　自治州人民代表大会及其常务委员会制定地方性法规可以就下列事项作出规定：（一）对执行法律、行政法规或者自治区地方性法规需要作出具体规定的事项；（二）除国家专属立法权以外尚未制定法律、行政法规和自治区地方性法规的事项；（三）属于地方性事务需要制定地方性法规的事项；（四）其他应当制定地方性法规的事项。
按项核对可选方式
-/
def check_5618bb46c001_11 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会制定地方性法规可以就下列事项作出规定：", .option, ["对执行法律、行政法规或者自治区地方性法规需要作出具体规定的事项", "除国家专属立法权以外尚未制定法律、行政法规和自治区地方性法规的事项", "属于地方性事务需要制定地方性法规的事项", "其他应当制定地方性法规的事项"]⟩
theorem rule_5618bb46c001_11 (i : Nat) (e : Evidence) :
    review check_5618bb46c001_11 i e = positive check_5618bb46c001_11.mode ↔
    e.scope check_5618bb46c001_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5618bb46c001_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5618bb46c001_11 i e
example : tests check_5618bb46c001_11 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第九条（节选）　自治州人民代表大会常务委员会在自治州人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程；（二）审议通过自治州人大常委会工作报告；（三）提出主席团秘书长、副秘书长名单草案；（四）提出主席团常务主席、执行主席名单草案；（五）决定列席会议人员名单；（六）根据代表资格审查委员会的审查报告确认代表的资格；（七）听取和审议自治州人民代表大会代表建议、批评和意见办理情况的报告；（八）会议的其他准备事项。
按项核对列明工作
-/
def check_6c7a4130b23d_9 : Rule :=
  ⟨"自治州人民代表大会常务委员会在自治州人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程", "审议通过自治州人大常委会工作报告", "提出主席团秘书长、副秘书长名单草案", "提出主席团常务主席、执行主席名单草案", "决定列席会议人员名单", "根据代表资格审查委员会的审查报告确认代表的资格", "听取和审议自治州人民代表大会代表建议、批评和意见办理情况的报告", "会议的其他准备事项"]⟩
theorem rule_6c7a4130b23d_9 (i : Nat) (e : Evidence) :
    review check_6c7a4130b23d_9 i e = positive check_6c7a4130b23d_9.mode ↔
    e.scope check_6c7a4130b23d_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c7a4130b23d_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6c7a4130b23d_9 i e
example : tests check_6c7a4130b23d_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第十八条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人轮流担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_6c7a4130b23d_18 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人轮流担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_6c7a4130b23d_18 (i : Nat) (e : Evidence) :
    review check_6c7a4130b23d_18 i e = positive check_6c7a4130b23d_18.mode ↔
    e.scope check_6c7a4130b23d_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c7a4130b23d_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6c7a4130b23d_18 i e
example : tests check_6c7a4130b23d_18 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第十三条（节选）　城市和县人民政府所在地镇控制性详细规划编制涉及下列区域的，应当进行城市设计：（一）城市的公共中心和县人民政府所在地镇的中心区；（二）主要街道两侧、城市出入口和广场周边；（三）总体规划中确定的重要功能地段、重点景观区域、文物保护区和历史街区；（四）其他影响规划区景观和风貌特色的区域。
按项核对办理要求
-/
def check_da8b8b846083_13 : Rule :=
  ⟨"城市和县人民政府所在地镇控制性详细规划编制涉及下列区域的，应当进行城市设计：", .duty, ["城市的公共中心和县人民政府所在地镇的中心区", "主要街道两侧、城市出入口和广场周边", "总体规划中确定的重要功能地段、重点景观区域、文物保护区和历史街区", "其他影响规划区景观和风貌特色的区域"]⟩
theorem rule_da8b8b846083_13 (i : Nat) (e : Evidence) :
    review check_da8b8b846083_13 i e = positive check_da8b8b846083_13.mode ↔
    e.scope check_da8b8b846083_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_da8b8b846083_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_da8b8b846083_13 i e
example : tests check_da8b8b846083_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第二十二条（节选）　在天山天池风景名胜区内进行下列活动，应当经天池管委会审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_0ca042374963_22 : Rule :=
  ⟨"在天山天池风景名胜区内进行下列活动，应当经天池管委会审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_0ca042374963_22 (i : Nat) (e : Evidence) :
    review check_0ca042374963_22 i e = positive check_0ca042374963_22.mode ↔
    e.scope check_0ca042374963_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0ca042374963_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0ca042374963_22 i e
example : tests check_0ca042374963_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
