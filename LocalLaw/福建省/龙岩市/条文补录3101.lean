import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第十七条（节选）　有关专门委员会审议法规案的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_b974e8d83f89_17 : Rule := ⟨"有关专门委员会审议法规案的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_b974e8d83f89_17 (e : Evidence) (c : Claim) :
    review check_b974e8d83f89_17 e c = .supported ↔ supported check_b974e8d83f89_17 e c :=
  supported_iff check_b974e8d83f89_17 e c
example : tests check_b974e8d83f89_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_b974e8d83f89_27 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_b974e8d83f89_27 (e : Evidence) (c : Claim) :
    review check_b974e8d83f89_27 e c = .supported ↔ supported check_b974e8d83f89_27 e c :=
  supported_iff check_b974e8d83f89_27 e c
example : tests check_b974e8d83f89_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第二十九条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_b974e8d83f89_29 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_b974e8d83f89_29 (e : Evidence) (c : Claim) :
    review check_b974e8d83f89_29 e c = .supported ↔ supported check_b974e8d83f89_29 e c :=
  supported_iff check_b974e8d83f89_29 e c
example : tests check_b974e8d83f89_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第三十一条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_b974e8d83f89_31 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_b974e8d83f89_31 (e : Evidence) (c : Claim) :
    review check_b974e8d83f89_31 e c = .supported ↔ supported check_b974e8d83f89_31 e c :=
  supported_iff check_b974e8d83f89_31 e c
example : tests check_b974e8d83f89_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第四十一条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，
可选决策程序
-/
def check_b974e8d83f89_41 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将法规草案表决稿交付表决"⟩
theorem rule_b974e8d83f89_41 (e : Evidence) (c : Claim) :
    review check_b974e8d83f89_41 e c = .supported ↔ supported check_b974e8d83f89_41 e c :=
  supported_iff check_b974e8d83f89_41 e c
example : tests check_b974e8d83f89_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第四十三条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_b974e8d83f89_43 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_b974e8d83f89_43 (e : Evidence) (c : Claim) :
    review check_b974e8d83f89_43 e c = .supported ↔ supported check_b974e8d83f89_43 e c :=
  supported_iff check_b974e8d83f89_43 e c
example : tests check_b974e8d83f89_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第二十二条（节选）　公共建筑、工业建筑、居住建筑以及其他建筑物、构筑物可以根据适宜性原则，实施屋顶绿化、垂直绿化等多种形式的立体绿化。
可选办理方式
-/
def check_27b322dc3cb1_22 : Rule := ⟨"公共建筑、工业建筑、居住建筑以及其他建筑物、构筑物", none, some "根据适宜性原则", .method, "实施", "屋顶绿化、垂直绿化等多种形式的立体绿化"⟩
theorem rule_27b322dc3cb1_22 (e : Evidence) (c : Claim) :
    review check_27b322dc3cb1_22 e c = .supported ↔ supported check_27b322dc3cb1_22 e c :=
  supported_iff check_27b322dc3cb1_22 e c
example : tests check_27b322dc3cb1_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第七条（节选）　市、县（市、区）设立林长和副林长，乡镇（街道）、村（社区）可以根据实际情况设立林长和副林长。
可选组织及规划
-/
def check_76674ea6bbe2_7 : Rule := ⟨"市、县（市、区）设立林长和副林长，乡镇（街道）、村（社区）", none, some "根据实际情况", .organization, "设立", "林长和副林长"⟩
theorem rule_76674ea6bbe2_7 (e : Evidence) (c : Claim) :
    review check_76674ea6bbe2_7 e c = .supported ↔ supported check_76674ea6bbe2_7 e c :=
  supported_iff check_76674ea6bbe2_7 e c
example : tests check_76674ea6bbe2_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第十九条（节选）　大型户外广告在设置许可有效期内，因户外广告设置专项规划调整、公共基础设施建设等涉及公共利益需要拆除的，城市管理主管部门可以撤回设置许可，
可选决策程序
-/
def check_3da722b0da77_19 : Rule := ⟨"大型户外广告在设置许可有效期内，因户外广告设置专项规划调整、公共基础设施建设等涉及公共利益需要拆除的，城市管理主管部门", none, none, .decision, "撤回", "设置许可"⟩
theorem rule_3da722b0da77_19 (e : Evidence) (c : Claim) :
    review check_3da722b0da77_19 e c = .supported ↔ supported check_3da722b0da77_19 e c :=
  supported_iff check_3da722b0da77_19 e c
example : tests check_3da722b0da77_19 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第三十八条（节选）　属于重点治理清单的不文明行为，行政执法部门可以依法采用拍照、录像、视频监控、笔录等方式予以取证。
可选办理方式
-/
def check_6e514d429798_38 : Rule := ⟨"属于重点治理清单的不文明行为，行政执法部门", none, some "依法", .method, "采用", "拍照、录像、视频监控、笔录等方式予以取证"⟩
theorem rule_6e514d429798_38 (e : Evidence) (c : Claim) :
    review check_6e514d429798_38 e c = .supported ↔ supported check_6e514d429798_38 e c :=
  supported_iff check_6e514d429798_38 e c
example : tests check_6e514d429798_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
