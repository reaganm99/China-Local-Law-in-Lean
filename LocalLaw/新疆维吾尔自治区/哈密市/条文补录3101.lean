import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第二十二条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_0e16491dc8bb_22 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_0e16491dc8bb_22 (e : Evidence) (c : Claim) :
    review check_0e16491dc8bb_22 e c = .supported ↔ supported check_0e16491dc8bb_22 e c :=
  supported_iff check_0e16491dc8bb_22 e c
example : tests check_0e16491dc8bb_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_0e16491dc8bb_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_0e16491dc8bb_26 (e : Evidence) (c : Claim) :
    review check_0e16491dc8bb_26 e c = .supported ↔ supported check_0e16491dc8bb_26 e c :=
  supported_iff check_0e16491dc8bb_26 e c
example : tests check_0e16491dc8bb_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第二十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_0e16491dc8bb_28 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_0e16491dc8bb_28 (e : Evidence) (c : Claim) :
    review check_0e16491dc8bb_28 e c = .supported ↔ supported check_0e16491dc8bb_28 e c :=
  supported_iff check_0e16491dc8bb_28 e c
example : tests check_0e16491dc8bb_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第三十八条（节选）　常务委员会会议审议地方性法规案，经主任会议决定，可以邀请本市选举的自治区人民代表大会代表列席，
可选委托、授权及邀请
-/
def check_0e16491dc8bb_38 : Rule := ⟨"常务委员会会议审议地方性法规案，经主任会议决定，", some "经主任会议决定", none, .entrust, "邀请", "本市选举的自治区人民代表大会代表列席"⟩
theorem rule_0e16491dc8bb_38 (e : Evidence) (c : Claim) :
    review check_0e16491dc8bb_38 e c = .supported ↔ supported check_0e16491dc8bb_38 e c :=
  supported_iff check_0e16491dc8bb_38 e c
example : tests check_0e16491dc8bb_38 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第四十二条（节选）　列入常务委员会会议议程审议的地方性法规案，因存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_0e16491dc8bb_42 : Rule := ⟨"列入常务委员会会议议程审议的地方性法规案，因存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_0e16491dc8bb_42 (e : Evidence) (c : Claim) :
    review check_0e16491dc8bb_42 e c = .supported ↔ supported check_0e16491dc8bb_42 e c :=
  supported_iff check_0e16491dc8bb_42 e c
example : tests check_0e16491dc8bb_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第二十条（节选）　根据当地天气变化情况，区（县）人民政府可以决定提前或者延长供热时间。
可选决策程序
-/
def check_6b3f4aedbbce_20 : Rule := ⟨"根据当地天气变化情况，区（县）人民政府", none, none, .decision, "决定", "提前或者延长供热时间"⟩
theorem rule_6b3f4aedbbce_20 (e : Evidence) (c : Claim) :
    review check_6b3f4aedbbce_20 e c = .supported ↔ supported check_6b3f4aedbbce_20 e c :=
  supported_iff check_6b3f4aedbbce_20 e c
example : tests check_6b3f4aedbbce_20 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第二十九条（节选）　对优抚对象、享受居民最低生活保障待遇的家庭和其他特殊困难群体，可以给予热费补助，
可选办理方式
-/
def check_6b3f4aedbbce_29 : Rule := ⟨"对优抚对象、享受居民最低生活保障待遇的家庭和其他特殊困难群体，", none, none, .method, "给予", "热费补助"⟩
theorem rule_6b3f4aedbbce_29 (e : Evidence) (c : Claim) :
    review check_6b3f4aedbbce_29 e c = .supported ↔ supported check_6b3f4aedbbce_29 e c :=
  supported_iff check_6b3f4aedbbce_29 e c
example : tests check_6b3f4aedbbce_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
