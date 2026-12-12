import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第十四条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_22728c35aecf_14 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_22728c35aecf_14 (e : Evidence) (c : Claim) :
    review check_22728c35aecf_14 e c = .supported ↔ supported check_22728c35aecf_14 e c :=
  supported_iff check_22728c35aecf_14 e c
example : tests check_22728c35aecf_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第十六条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_22728c35aecf_16 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_22728c35aecf_16 (e : Evidence) (c : Claim) :
    review check_22728c35aecf_16 e c = .supported ↔ supported check_22728c35aecf_16 e c :=
  supported_iff check_22728c35aecf_16 e c
example : tests check_22728c35aecf_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第二十一条（节选）　为公共利益的需要，集体土地上的古民居可以按照法律规定进行征收。
可选办理方式
-/
def check_3fbcb742542d_21 : Rule := ⟨"为公共利益的需要，集体土地上的古民居", none, some "按照法律规定", .method, "进行", "征收"⟩
theorem rule_3fbcb742542d_21 (e : Evidence) (c : Claim) :
    review check_3fbcb742542d_21 e c = .supported ↔ supported check_3fbcb742542d_21 e c :=
  supported_iff check_3fbcb742542d_21 e c
example : tests check_3fbcb742542d_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第二十二条（节选）　向馆藏机构移交、捐赠、寄存徽州文书档案的公民、法人和其他组织，可以优先利用该档案。
可选办理方式
-/
def check_29a86f92f04e_22 : Rule := ⟨"向馆藏机构移交、捐赠、寄存徽州文书档案的公民、法人和其他组织，", none, some "优先", .method, "利用", "该档案"⟩
theorem rule_29a86f92f04e_22 (e : Evidence) (c : Claim) :
    review check_29a86f92f04e_22 e c = .supported ↔ supported check_29a86f92f04e_22 e c :=
  supported_iff check_29a86f92f04e_22 e c
example : tests check_29a86f92f04e_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
