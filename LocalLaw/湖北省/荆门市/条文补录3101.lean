import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表的会议，
可选议事与提交程序
-/
def check_fcaf3647d60e_24 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表的会议"⟩
theorem rule_fcaf3647d60e_24 (e : Evidence) (c : Claim) :
    review check_fcaf3647d60e_24 e c = .supported ↔ supported check_fcaf3647d60e_24 e c :=
  supported_iff check_fcaf3647d60e_24 e c
example : tests check_fcaf3647d60e_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第二十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据市人民代表大会代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_fcaf3647d60e_26 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据市人民代表大会代表的意见进一步审议"⟩
theorem rule_fcaf3647d60e_26 (e : Evidence) (c : Claim) :
    review check_fcaf3647d60e_26 e c = .supported ↔ supported check_fcaf3647d60e_26 e c :=
  supported_iff check_fcaf3647d60e_26 e c
example : tests check_fcaf3647d60e_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第四十七条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的重要条款提请常务委员会会议单独表决；
可选决策程序
-/
def check_fcaf3647d60e_47 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_fcaf3647d60e_47 (e : Evidence) (c : Claim) :
    review check_fcaf3647d60e_47 e c = .supported ↔ supported check_fcaf3647d60e_47 e c :=
  supported_iff check_fcaf3647d60e_47 e c
example : tests check_fcaf3647d60e_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第四十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_fcaf3647d60e_48 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_fcaf3647d60e_48 (e : Evidence) (c : Claim) :
    review check_fcaf3647d60e_48 e c = .supported ↔ supported check_fcaf3647d60e_48 e c :=
  supported_iff check_fcaf3647d60e_48 e c
example : tests check_fcaf3647d60e_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第五十一条（节选）　人民检察院或者法律规定的社会组织对污染沮漳河流域水环境、破坏沮漳河流域水生态，损害社会公共利益的行为，可以依法提起诉讼。
可选申请及提议
-/
def check_ba0116bd5c90_51 : Rule := ⟨"人民检察院或者法律规定的社会组织对污染沮漳河流域水环境、破坏沮漳河流域水生态，损害社会公共利益的行为，", none, some "依法", .request, "提起", "诉讼"⟩
theorem rule_ba0116bd5c90_51 (e : Evidence) (c : Claim) :
    review check_ba0116bd5c90_51 e c = .supported ↔ supported check_ba0116bd5c90_51 e c :=
  supported_iff check_ba0116bd5c90_51 e c
example : tests check_ba0116bd5c90_51 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第十条（节选）　人民检察院或者法律规定的社会组织对污染长湖流域水环境、破坏长湖流域水生态等损害社会公共利益的行为，可以依法提起诉讼。
可选申请及提议
-/
def check_855748727ad2_10 : Rule := ⟨"人民检察院或者法律规定的社会组织对污染长湖流域水环境、破坏长湖流域水生态等损害社会公共利益的行为，", none, some "依法", .request, "提起", "诉讼"⟩
theorem rule_855748727ad2_10 (e : Evidence) (c : Claim) :
    review check_855748727ad2_10 e c = .supported ↔ supported check_855748727ad2_10 e c :=
  supported_iff check_855748727ad2_10 e c
example : tests check_855748727ad2_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
