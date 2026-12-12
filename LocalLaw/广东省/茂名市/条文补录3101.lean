import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_ef6133525b40_33 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_ef6133525b40_33 (e : Evidence) (c : Claim) :
    review check_ef6133525b40_33 e c = .supported ↔ supported check_ef6133525b40_33 e c :=
  supported_iff check_ef6133525b40_33 e c
example : tests check_ef6133525b40_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第三十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_ef6133525b40_34 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_ef6133525b40_34 (e : Evidence) (c : Claim) :
    review check_ef6133525b40_34 e c = .supported ↔ supported check_ef6133525b40_34 e c :=
  supported_iff check_ef6133525b40_34 e c
example : tests check_ef6133525b40_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第四十八条（节选）　市人民代表大会法制委员会和有关的专门委员会审议地方性法规案时，可以邀请其他相关的专门委员会或者常务委员会有关的工作机构的成员列席会议，
可选委托、授权及邀请
-/
def check_ef6133525b40_48 : Rule := ⟨"市人民代表大会法制委员会和有关的专门委员会审议地方性法规案时，", none, none, .entrust, "邀请", "其他相关的专门委员会或者常务委员会有关的工作机构的成员列席会议"⟩
theorem rule_ef6133525b40_48 (e : Evidence) (c : Claim) :
    review check_ef6133525b40_48 e c = .supported ↔ supported check_ef6133525b40_48 e c :=
  supported_iff check_ef6133525b40_48 e c
example : tests check_ef6133525b40_48 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第五十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_ef6133525b40_56 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_ef6133525b40_56 (e : Evidence) (c : Claim) :
    review check_ef6133525b40_56 e c = .supported ↔ supported check_ef6133525b40_56 e c :=
  supported_iff check_ef6133525b40_56 e c
example : tests check_ef6133525b40_56 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第七十四条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托教学科研单位、社会组织等进行，
可选委托、授权及邀请
-/
def check_ef6133525b40_74 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "教学科研单位、社会组织等进行"⟩
theorem rule_ef6133525b40_74 (e : Evidence) (c : Claim) :
    review check_ef6133525b40_74 e c = .supported ↔ supported check_ef6133525b40_74 e c :=
  supported_iff check_ef6133525b40_74 e c
example : tests check_ef6133525b40_74 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
