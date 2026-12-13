import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第八条（节选）　市人民代表大会会议举行前，常务委员会进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长、副秘书长名单草案；（三）提出主席团常务主席、执行主席名单草案；（四）提出需要临时设立的委员会的决定草案和组成人员名单草案；（五）决定列席会议人员名单；（六）审议常务委员会工作报告稿；（七）听取和审议常务委员会代表资格审查委员会关于选举或者补选的市人民代表大会代表资格的审查报告；（八）听取和审议市人民代表大会代表建议、批评和意见办理情况的报告；（九）会议的其他准备事项。
按项核对列明工作
-/
def check_7867c84ff0fc_8 : Rule :=
  ⟨"市人民代表大会会议举行前，常务委员会进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长、副秘书长名单草案", "提出主席团常务主席、执行主席名单草案", "提出需要临时设立的委员会的决定草案和组成人员名单草案", "决定列席会议人员名单", "审议常务委员会工作报告稿", "听取和审议常务委员会代表资格审查委员会关于选举或者补选的市人民代表大会代表资格的审查报告", "听取和审议市人民代表大会代表建议、批评和意见办理情况的报告", "会议的其他准备事项"]⟩
theorem rule_7867c84ff0fc_8 (i : Nat) (e : Evidence) :
    review check_7867c84ff0fc_8 i e = positive check_7867c84ff0fc_8.mode ↔
    e.scope check_7867c84ff0fc_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7867c84ff0fc_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7867c84ff0fc_8 i e
example : tests check_7867c84ff0fc_8 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第七条（节选）　地方性法规可以就下列事项作出规定：（一）为执行法律、行政法规、自治区地方性法规的规定，需要根据本市的实际情况作具体规定的事项；（二）属于本市地方性事务需要制定地方性法规的事项。
按项核对可选方式
-/
def check_cfaec50ad22c_7 : Rule :=
  ⟨"地方性法规可以就下列事项作出规定：", .option, ["为执行法律、行政法规、自治区地方性法规的规定，需要根据本市的实际情况作具体规定的事项", "属于本市地方性事务需要制定地方性法规的事项"]⟩
theorem rule_cfaec50ad22c_7 (i : Nat) (e : Evidence) :
    review check_cfaec50ad22c_7 i e = positive check_cfaec50ad22c_7.mode ↔
    e.scope check_cfaec50ad22c_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cfaec50ad22c_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cfaec50ad22c_7 i e
example : tests check_cfaec50ad22c_7 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第八条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）涉及市人民代表大会职权和本市特别重大的事项；（二）法律和自治区地方性法规规定由市人民代表大会制定地方性法规的事项；（三）其他应当由市人民代表大会制定地方性法规的事项。
按项核对地方立法事项
-/
def check_cfaec50ad22c_8 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["涉及市人民代表大会职权和本市特别重大的事项", "法律和自治区地方性法规规定由市人民代表大会制定地方性法规的事项", "其他应当由市人民代表大会制定地方性法规的事项"]⟩
theorem rule_cfaec50ad22c_8 (i : Nat) (e : Evidence) :
    review check_cfaec50ad22c_8 i e = positive check_cfaec50ad22c_8.mode ↔
    e.scope check_cfaec50ad22c_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cfaec50ad22c_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cfaec50ad22c_8 i e
example : tests check_cfaec50ad22c_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第十八条（节选）　修改城市总体规划的，组织编制机关应当按下列程序进行：（一）组织对修改规划的必要性和可行性进行论证，按照本条例第十六条规定的程序提出评估报告；（二）在本地的主要媒体上公示或者采用其他方式征求公众意见，必要时应当组织听证；（三）向市人民代表大会常务委员会提出修改规划的议案，并经常务委员会审议通过；（四）依法提出修改建议并附论证、公示等相关材料，报原审批机关审查同意。
按项核对办理要求
-/
def check_19c1c03c1a7a_18 : Rule :=
  ⟨"修改城市总体规划的，组织编制机关应当按下列程序进行：", .duty, ["组织对修改规划的必要性和可行性进行论证，按照本条例第十六条规定的程序提出评估报告", "在本地的主要媒体上公示或者采用其他方式征求公众意见，必要时应当组织听证", "向市人民代表大会常务委员会提出修改规划的议案，并经常务委员会审议通过", "依法提出修改建议并附论证、公示等相关材料，报原审批机关审查同意"]⟩
theorem rule_19c1c03c1a7a_18 (i : Nat) (e : Evidence) :
    review check_19c1c03c1a7a_18 i e = positive check_19c1c03c1a7a_18.mode ↔
    e.scope check_19c1c03c1a7a_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_19c1c03c1a7a_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_19c1c03c1a7a_18 i e
example : tests check_19c1c03c1a7a_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第十九条（节选）　修改控制性详细规划的，组织编制机关应当按下列程序进行：（一）组织对修改规划的必要性和可行性进行论证；（二）在本地的主要媒体上公示或者采取其他形式征求规划地段内利害关系人的意见，必要时应当组织听证；（三）提出修改建议，并向原审批机关提出专题报告，经原审批机关同意后，方可编制修改方案；（四）在向原审批机关报批材料中应当附规划地段内利害关系人意见及处理结果。
按项核对办理要求
-/
def check_19c1c03c1a7a_19 : Rule :=
  ⟨"修改控制性详细规划的，组织编制机关应当按下列程序进行：", .duty, ["组织对修改规划的必要性和可行性进行论证", "在本地的主要媒体上公示或者采取其他形式征求规划地段内利害关系人的意见，必要时应当组织听证", "提出修改建议，并向原审批机关提出专题报告，经原审批机关同意后，方可编制修改方案", "在向原审批机关报批材料中应当附规划地段内利害关系人意见及处理结果"]⟩
theorem rule_19c1c03c1a7a_19 (i : Nat) (e : Evidence) :
    review check_19c1c03c1a7a_19 i e = positive check_19c1c03c1a7a_19.mode ↔
    e.scope check_19c1c03c1a7a_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_19c1c03c1a7a_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_19c1c03c1a7a_19 i e
example : tests check_19c1c03c1a7a_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第十七条（节选）　市、区发展和改革部门除通过公共信用信息提供主体归集公共信用信息外，可以采取下列方式收集信息：（一）从媒体公告上获取；（二）从市场信用信息提供主体获取；（三）符合法律、法规和国家规定的其他方式。
按项核对可选方式
-/
def check_7d8aeb5944ad_17 : Rule :=
  ⟨"市、区发展和改革部门除通过公共信用信息提供主体归集公共信用信息外，可以采取下列方式收集信息：", .option, ["从媒体公告上获取", "从市场信用信息提供主体获取", "符合法律、法规和国家规定的其他方式"]⟩
theorem rule_7d8aeb5944ad_17 (i : Nat) (e : Evidence) :
    review check_7d8aeb5944ad_17 i e = positive check_7d8aeb5944ad_17.mode ↔
    e.scope check_7d8aeb5944ad_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7d8aeb5944ad_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7d8aeb5944ad_17 i e
example : tests check_7d8aeb5944ad_17 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
