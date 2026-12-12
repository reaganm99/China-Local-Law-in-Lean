import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第二十六条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_bf0f55f0c6b3_26 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_bf0f55f0c6b3_26 (e : Evidence) (c : Claim) :
    review check_bf0f55f0c6b3_26 e c = .supported ↔ supported check_bf0f55f0c6b3_26 e c :=
  supported_iff check_bf0f55f0c6b3_26 e c
example : tests check_bf0f55f0c6b3_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第三十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_bf0f55f0c6b3_31 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_bf0f55f0c6b3_31 (e : Evidence) (c : Claim) :
    review check_bf0f55f0c6b3_31 e c = .supported ↔ supported check_bf0f55f0c6b3_31 e c :=
  supported_iff check_bf0f55f0c6b3_31 e c
example : tests check_bf0f55f0c6b3_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第三十八条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_bf0f55f0c6b3_38 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_bf0f55f0c6b3_38 (e : Evidence) (c : Claim) :
    review check_bf0f55f0c6b3_38 e c = .supported ↔ supported check_bf0f55f0c6b3_38 e c :=
  supported_iff check_bf0f55f0c6b3_38 e c
example : tests check_bf0f55f0c6b3_38 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第五十三条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_bf0f55f0c6b3_53 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_bf0f55f0c6b3_53 (e : Evidence) (c : Claim) :
    review check_bf0f55f0c6b3_53 e c = .supported ↔ supported check_bf0f55f0c6b3_53 e c :=
  supported_iff check_bf0f55f0c6b3_53 e c
example : tests check_bf0f55f0c6b3_53 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第五十四条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对该法规制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_bf0f55f0c6b3_54 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对该法规制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_bf0f55f0c6b3_54 (e : Evidence) (c : Claim) :
    review check_bf0f55f0c6b3_54 e c = .supported ↔ supported check_bf0f55f0c6b3_54 e c :=
  supported_iff check_bf0f55f0c6b3_54 e c
example : tests check_bf0f55f0c6b3_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第十条（节选）　市和区（市、县）人民政府依法可以采用以固定期限出让、长期租赁、先租后让、弹性年期供应等方式供应工业用地。
可选办理方式
-/
def check_493a3e7989c6_10 : Rule := ⟨"市和区（市、县）人民政府依法", none, none, .method, "采用", "以固定期限出让、长期租赁、先租后让、弹性年期供应等方式供应工业用地"⟩
theorem rule_493a3e7989c6_10 (e : Evidence) (c : Claim) :
    review check_493a3e7989c6_10 e c = .supported ↔ supported check_493a3e7989c6_10 e c :=
  supported_iff check_493a3e7989c6_10 e c
example : tests check_493a3e7989c6_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第十八条（节选）　符合国家规定条件的市场主体可以按照简易注销程序办理注销登记。
可选组织及规划
-/
def check_493a3e7989c6_18 : Rule := ⟨"符合国家规定条件的市场主体", none, some "按照简易注销程序", .organization, "办理", "注销登记"⟩
theorem rule_493a3e7989c6_18 (e : Evidence) (c : Claim) :
    review check_493a3e7989c6_18 e c = .supported ↔ supported check_493a3e7989c6_18 e c :=
  supported_iff check_493a3e7989c6_18 e c
example : tests check_493a3e7989c6_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第四十八条（节选）　本市与其他城市、本市行政区域内的区（市、县）以及乡镇（街道）之间，可以建立协同机制，
可选组织及规划
-/
def check_493a3e7989c6_48 : Rule := ⟨"本市与其他城市、本市行政区域内的区（市、县）以及乡镇（街道）之间，", none, none, .organization, "建立", "协同机制"⟩
theorem rule_493a3e7989c6_48 (e : Evidence) (c : Claim) :
    review check_493a3e7989c6_48 e c = .supported ↔ supported check_493a3e7989c6_48 e c :=
  supported_iff check_493a3e7989c6_48 e c
example : tests check_493a3e7989c6_48 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
