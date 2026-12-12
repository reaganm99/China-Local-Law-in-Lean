import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第二十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_3ff67212623f_25 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_3ff67212623f_25 (e : Evidence) (c : Claim) :
    review check_3ff67212623f_25 e c = .supported ↔ supported check_3ff67212623f_25 e c :=
  supported_iff check_3ff67212623f_25 e c
example : tests check_3ff67212623f_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_3ff67212623f_30 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_3ff67212623f_30 (e : Evidence) (c : Claim) :
    review check_3ff67212623f_30 e c = .supported ↔ supported check_3ff67212623f_30 e c :=
  supported_iff check_3ff67212623f_30 e c
example : tests check_3ff67212623f_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第三十二条（节选）　地方性法规案在审议中有重大问题需进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进行审议，
可选委托、授权及邀请
-/
def check_3ff67212623f_32 : Rule := ⟨"地方性法规案在审议中有重大问题需进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进行审议"⟩
theorem rule_3ff67212623f_32 (e : Evidence) (c : Claim) :
    review check_3ff67212623f_32 e c = .supported ↔ supported check_3ff67212623f_32 e c :=
  supported_iff check_3ff67212623f_32 e c
example : tests check_3ff67212623f_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第五十四条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_3ff67212623f_54 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_3ff67212623f_54 (e : Evidence) (c : Claim) :
    review check_3ff67212623f_54 e c = .supported ↔ supported check_3ff67212623f_54 e c :=
  supported_iff check_3ff67212623f_54 e c
example : tests check_3ff67212623f_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第五十五条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决，
可选决策程序
-/
def check_3ff67212623f_55 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_3ff67212623f_55 (e : Evidence) (c : Claim) :
    review check_3ff67212623f_55 e c = .supported ↔ supported check_3ff67212623f_55 e c :=
  supported_iff check_3ff67212623f_55 e c
example : tests check_3ff67212623f_55 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第五十六条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_3ff67212623f_56 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_3ff67212623f_56 (e : Evidence) (c : Claim) :
    review check_3ff67212623f_56 e c = .supported ↔ supported check_3ff67212623f_56 e c :=
  supported_iff check_3ff67212623f_56 e c
example : tests check_3ff67212623f_56 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第八条（节选）　对本市经济社会发展作出突出贡献的企业和企业家，可以按照有关规定给予奖励，
可选办理方式
-/
def check_3940ffaaecd4_8 : Rule := ⟨"对本市经济社会发展作出突出贡献的企业和企业家，", none, some "按照有关规定", .method, "给予", "奖励"⟩
theorem rule_3940ffaaecd4_8 (e : Evidence) (c : Claim) :
    review check_3940ffaaecd4_8 e c = .supported ↔ supported check_3940ffaaecd4_8 e c :=
  supported_iff check_3940ffaaecd4_8 e c
example : tests check_3940ffaaecd4_8 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第九条（节选）　对无人看护的红色文化遗存，县级人民政府可以采取购买服务等方式委托单位或者个人进行日常维护。
可选办理方式
-/
def check_79bd50ab3973_9 : Rule := ⟨"对无人看护的红色文化遗存，县级人民政府", none, none, .method, "采取", "购买服务等方式委托单位或者个人进行日常维护"⟩
theorem rule_79bd50ab3973_9 (e : Evidence) (c : Claim) :
    review check_79bd50ab3973_9 e c = .supported ↔ supported check_79bd50ab3973_9 e c :=
  supported_iff check_79bd50ab3973_9 e c
example : tests check_79bd50ab3973_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第十一条（节选）　市、县（市、区）人民政府对集中分布的野生药用植物天然种质资源区域，可以依法申请设立地方自然保护区，
可选申请及提议
-/
def check_545de03d9714_11 : Rule := ⟨"市、县（市、区）人民政府对集中分布的野生药用植物天然种质资源区域，", none, some "依法", .request, "申请", "设立地方自然保护区"⟩
theorem rule_545de03d9714_11 (e : Evidence) (c : Claim) :
    review check_545de03d9714_11 e c = .supported ↔ supported check_545de03d9714_11 e c :=
  supported_iff check_545de03d9714_11 e c
example : tests check_545de03d9714_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
