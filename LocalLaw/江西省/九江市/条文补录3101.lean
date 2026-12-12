import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第二十三条（节选）　既有居住区配套设施的改造，可以利用历史文化资源改造为文化活动中心（站）、文化长廊、博物馆、美术馆、剧院等设施。
可选办理方式
-/
def check_dc5044daa8a9_23 : Rule := ⟨"既有居住区配套设施的改造，", none, none, .method, "利用", "历史文化资源改造为文化活动中心（站）、文化长廊、博物馆、美术馆、剧院等设施"⟩
theorem rule_dc5044daa8a9_23 (e : Evidence) (c : Claim) :
    review check_dc5044daa8a9_23 e c = .supported ↔ supported check_dc5044daa8a9_23 e c :=
  supported_iff check_dc5044daa8a9_23 e c
example : tests check_dc5044daa8a9_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第十八条（节选）　专门委员会和市人民代表大会常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_ea03e2b1a720_18 : Rule := ⟨"专门委员会和市人民代表大会常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_ea03e2b1a720_18 (e : Evidence) (c : Claim) :
    review check_ea03e2b1a720_18 e c = .supported ↔ supported check_ea03e2b1a720_18 e c :=
  supported_iff check_ea03e2b1a720_18 e c
example : tests check_ea03e2b1a720_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第三十四条（节选）　市人民代表大会常务委员会审议地方性法规草案过程中，根据需要可以征求省人民代表大会常务委员会法制工作机构的意见。
可选办理方式
-/
def check_ea03e2b1a720_34 : Rule := ⟨"市人民代表大会常务委员会审议地方性法规草案过程中，根据需要", some "根据需要", none, .method, "征求", "省人民代表大会常务委员会法制工作机构的意见"⟩
theorem rule_ea03e2b1a720_34 (e : Evidence) (c : Claim) :
    review check_ea03e2b1a720_34 e c = .supported ↔ supported check_ea03e2b1a720_34 e c :=
  supported_iff check_ea03e2b1a720_34 e c
example : tests check_ea03e2b1a720_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第三十六条（节选）　市人民代表大会常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_ea03e2b1a720_36 : Rule := ⟨"市人民代表大会常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_ea03e2b1a720_36 (e : Evidence) (c : Claim) :
    review check_ea03e2b1a720_36 e c = .supported ↔ supported check_ea03e2b1a720_36 e c :=
  supported_iff check_ea03e2b1a720_36 e c
example : tests check_ea03e2b1a720_36 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
