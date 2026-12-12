import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第十七条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_c2820e8b8453_17 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_c2820e8b8453_17 (e : Evidence) (c : Claim) :
    review check_c2820e8b8453_17 e c = .supported ↔ supported check_c2820e8b8453_17 e c :=
  supported_iff check_c2820e8b8453_17 e c
example : tests check_c2820e8b8453_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第十九条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_c2820e8b8453_19 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_c2820e8b8453_19 (e : Evidence) (c : Claim) :
    review check_c2820e8b8453_19 e c = .supported ↔ supported check_c2820e8b8453_19 e c :=
  supported_iff check_c2820e8b8453_19 e c
example : tests check_c2820e8b8453_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第二十四条（节选）　常务委员会会议审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_c2820e8b8453_24 : Rule := ⟨"常务委员会会议审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_c2820e8b8453_24 (e : Evidence) (c : Claim) :
    review check_c2820e8b8453_24 e c = .supported ↔ supported check_c2820e8b8453_24 e c :=
  supported_iff check_c2820e8b8453_24 e c
example : tests check_c2820e8b8453_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第三十八条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_c2820e8b8453_38 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_c2820e8b8453_38 (e : Evidence) (c : Claim) :
    review check_c2820e8b8453_38 e c = .supported ↔ supported check_c2820e8b8453_38 e c :=
  supported_iff check_c2820e8b8453_38 e c
example : tests check_c2820e8b8453_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第四十条（节选）　对报请省人民代表大会常务委员会批准的法规，市人民代表大会常务委员会可以授权法制委员会根据省人民代表大会常务委员会法制工作委员会、省人民代表大会法制委员会、省人民代表大会常务委员会的审查意见，
可选委托、授权及邀请
-/
def check_c2820e8b8453_40 : Rule := ⟨"对报请省人民代表大会常务委员会批准的法规，市人民代表大会常务委员会", none, none, .entrust, "授权", "法制委员会根据省人民代表大会常务委员会法制工作委员会、省人民代表大会法制委员会、省人民代表大会常务委员会的审查意见"⟩
theorem rule_c2820e8b8453_40 (e : Evidence) (c : Claim) :
    review check_c2820e8b8453_40 e c = .supported ↔ supported check_c2820e8b8453_40 e c :=
  supported_iff check_c2820e8b8453_40 e c
example : tests check_c2820e8b8453_40 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第十条（节选）　地处偏远、没有利用单位的魏长城段落，所在地县（市）人民政府或者其文物主管部门可以聘请长城保护员对魏长城进行巡查、看护，
可选委托、授权及邀请
-/
def check_96824477e22c_10 : Rule := ⟨"地处偏远、没有利用单位的魏长城段落，所在地县（市）人民政府或者其文物主管部门", none, none, .entrust, "聘请", "长城保护员对魏长城进行巡查、看护"⟩
theorem rule_96824477e22c_10 (e : Evidence) (c : Claim) :
    review check_96824477e22c_10 e c = .supported ↔ supported check_96824477e22c_10 e c :=
  supported_iff check_96824477e22c_10 e c
example : tests check_96824477e22c_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
