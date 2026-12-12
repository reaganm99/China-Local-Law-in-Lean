import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第十三条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就行政管理等领域的特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定。
可选决策程序
-/
def check_d1e809aaf680_13 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就行政管理等领域的特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定"⟩
theorem rule_d1e809aaf680_13 (e : Evidence) (c : Claim) :
    review check_d1e809aaf680_13 e c = .supported ↔ supported check_d1e809aaf680_13 e c :=
  supported_iff check_d1e809aaf680_13 e c
example : tests check_d1e809aaf680_13 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第三十一条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关代表参加。
可选委托、授权及邀请
-/
def check_d1e809aaf680_31 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关代表参加"⟩
theorem rule_d1e809aaf680_31 (e : Evidence) (c : Claim) :
    review check_d1e809aaf680_31 e c = .supported ↔ supported check_d1e809aaf680_31 e c :=
  supported_iff check_d1e809aaf680_31 e c
example : tests check_d1e809aaf680_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第三十三条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_d1e809aaf680_33 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_d1e809aaf680_33 (e : Evidence) (c : Claim) :
    review check_d1e809aaf680_33 e c = .supported ↔ supported check_d1e809aaf680_33 e c :=
  supported_iff check_d1e809aaf680_33 e c
example : tests check_d1e809aaf680_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第三十七条（节选）　市人民代表大会会议审议法规案时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d1e809aaf680_37 : Rule := ⟨"市人民代表大会会议审议法规案时，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d1e809aaf680_37 (e : Evidence) (c : Claim) :
    review check_d1e809aaf680_37 e c = .supported ↔ supported check_d1e809aaf680_37 e c :=
  supported_iff check_d1e809aaf680_37 e c
example : tests check_d1e809aaf680_37 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第五十五条（节选）　法规草案表决前，主任会议根据组成人员的审议情况，可以决定将个别意见分歧较大的条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_d1e809aaf680_55 : Rule := ⟨"法规草案表决前，主任会议根据组成人员的审议情况，", none, none, .decision, "决定", "将个别意见分歧较大的条款提请常务委员会会议单独表决"⟩
theorem rule_d1e809aaf680_55 (e : Evidence) (c : Claim) :
    review check_d1e809aaf680_55 e c = .supported ↔ supported check_d1e809aaf680_55 e c :=
  supported_iff check_d1e809aaf680_55 e c
example : tests check_d1e809aaf680_55 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第五十六条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_d1e809aaf680_56 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_d1e809aaf680_56 (e : Evidence) (c : Claim) :
    review check_d1e809aaf680_56 e c = .supported ↔ supported check_d1e809aaf680_56 e c :=
  supported_iff check_d1e809aaf680_56 e c
example : tests check_d1e809aaf680_56 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第五十七条（节选）　搁置满两年的，或者因暂不付表决满两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_d1e809aaf680_57 : Rule := ⟨"搁置满两年的，或者因暂不付表决满两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_d1e809aaf680_57 (e : Evidence) (c : Claim) :
    review check_d1e809aaf680_57 e c = .supported ↔ supported check_d1e809aaf680_57 e c :=
  supported_iff check_d1e809aaf680_57 e c
example : tests check_d1e809aaf680_57 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第六条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_b1cd00625b3f_6 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_b1cd00625b3f_6 (e : Evidence) (c : Claim) :
    review check_b1cd00625b3f_6 e c = .supported ↔ supported check_b1cd00625b3f_6 e c :=
  supported_iff check_b1cd00625b3f_6 e c
example : tests check_b1cd00625b3f_6 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第十一条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选决策程序
-/
def check_b1cd00625b3f_11 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_b1cd00625b3f_11 (e : Evidence) (c : Claim) :
    review check_b1cd00625b3f_11 e c = .supported ↔ supported check_b1cd00625b3f_11 e c :=
  supported_iff check_b1cd00625b3f_11 e c
example : tests check_b1cd00625b3f_11 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第二十条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_b1cd00625b3f_20 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_b1cd00625b3f_20 (e : Evidence) (c : Claim) :
    review check_b1cd00625b3f_20 e c = .supported ↔ supported check_b1cd00625b3f_20 e c :=
  supported_iff check_b1cd00625b3f_20 e c
example : tests check_b1cd00625b3f_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第三十条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织常务委员会组成人员和市人民代表大会代表，
可选组织及规划
-/
def check_b1cd00625b3f_30 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "常务委员会组成人员和市人民代表大会代表"⟩
theorem rule_b1cd00625b3f_30 (e : Evidence) (c : Claim) :
    review check_b1cd00625b3f_30 e c = .supported ↔ supported check_b1cd00625b3f_30 e c :=
  supported_iff check_b1cd00625b3f_30 e c
example : tests check_b1cd00625b3f_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第三十四条（节选）　特殊情况下可以委托有关部门或者单位主要负责人到会报告。
可选委托、授权及邀请
-/
def check_b1cd00625b3f_34 : Rule := ⟨"特殊情况下", none, none, .entrust, "委托", "有关部门或者单位主要负责人到会报告"⟩
theorem rule_b1cd00625b3f_34 (e : Evidence) (c : Claim) :
    review check_b1cd00625b3f_34 e c = .supported ↔ supported check_b1cd00625b3f_34 e c :=
  supported_iff check_b1cd00625b3f_34 e c
example : tests check_b1cd00625b3f_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第三十七条（节选）　主任会议可以根据工作报告中的建议、常务委员会组成人员的审议意见，提出有关法规问题或者重大问题的决定的议案，
可选申请及提议
-/
def check_b1cd00625b3f_37 : Rule := ⟨"主任会议", none, some "根据工作报告中的建议、常务委员会组成人员的审议意见", .request, "提出", "有关法规问题或者重大问题的决定的议案"⟩
theorem rule_b1cd00625b3f_37 (e : Evidence) (c : Claim) :
    review check_b1cd00625b3f_37 e c = .supported ↔ supported check_b1cd00625b3f_37 e c :=
  supported_iff check_b1cd00625b3f_37 e c
example : tests check_b1cd00625b3f_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第四条（节选）　市、县（市）人民政府可以根据气象情况，决定提前供热或者延期停热，
可选决策程序
-/
def check_1ea02266a5bf_4 : Rule := ⟨"市、县（市）人民政府", none, some "根据气象情况", .decision, "决定", "提前供热或者延期停热"⟩
theorem rule_1ea02266a5bf_4 (e : Evidence) (c : Claim) :
    review check_1ea02266a5bf_4 e c = .supported ↔ supported check_1ea02266a5bf_4 e c :=
  supported_iff check_1ea02266a5bf_4 e c
example : tests check_1ea02266a5bf_4 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第十条（节选）　一个网格建立一个党支部或者党小组，不具备单独组建条件的，可以成立联合党支部。
可选组织及规划
-/
def check_0b076f2f1946_10 : Rule := ⟨"一个网格建立一个党支部或者党小组，不具备单独组建条件的，", none, none, .organization, "成立", "联合党支部"⟩
theorem rule_0b076f2f1946_10 (e : Evidence) (c : Claim) :
    review check_0b076f2f1946_10 e c = .supported ↔ supported check_0b076f2f1946_10 e c :=
  supported_iff check_0b076f2f1946_10 e c
example : tests check_0b076f2f1946_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
