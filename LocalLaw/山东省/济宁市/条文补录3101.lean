import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第十二条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_0d01e7fd8e81_12 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_0d01e7fd8e81_12 (e : Evidence) (c : Claim) :
    review check_0d01e7fd8e81_12 e c = .supported ↔ supported check_0d01e7fd8e81_12 e c :=
  supported_iff check_0d01e7fd8e81_12 e c
example : tests check_0d01e7fd8e81_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第十七条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_0d01e7fd8e81_17 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_0d01e7fd8e81_17 (e : Evidence) (c : Claim) :
    review check_0d01e7fd8e81_17 e c = .supported ↔ supported check_0d01e7fd8e81_17 e c :=
  supported_iff check_0d01e7fd8e81_17 e c
example : tests check_0d01e7fd8e81_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第十九条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_0d01e7fd8e81_19 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_0d01e7fd8e81_19 (e : Evidence) (c : Claim) :
    review check_0d01e7fd8e81_19 e c = .supported ↔ supported check_0d01e7fd8e81_19 e c :=
  supported_iff check_0d01e7fd8e81_19 e c
example : tests check_0d01e7fd8e81_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第二十六条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_0d01e7fd8e81_26 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_0d01e7fd8e81_26 (e : Evidence) (c : Claim) :
    review check_0d01e7fd8e81_26 e c = .supported ↔ supported check_0d01e7fd8e81_26 e c :=
  supported_iff check_0d01e7fd8e81_26 e c
example : tests check_0d01e7fd8e81_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第四十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_0d01e7fd8e81_40 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_0d01e7fd8e81_40 (e : Evidence) (c : Claim) :
    review check_0d01e7fd8e81_40 e c = .supported ↔ supported check_0d01e7fd8e81_40 e c :=
  supported_iff check_0d01e7fd8e81_40 e c
example : tests check_0d01e7fd8e81_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第九条（节选）　任何单位和个人发现与大运河相关的文化遗产，可以提出列入保护名录建议，
可选申请及提议
-/
def check_1f90e138c4ab_9 : Rule := ⟨"任何单位和个人发现与大运河相关的文化遗产，", none, none, .request, "提出", "列入保护名录建议"⟩
theorem rule_1f90e138c4ab_9 (e : Evidence) (c : Claim) :
    review check_1f90e138c4ab_9 e c = .supported ↔ supported check_1f90e138c4ab_9 e c :=
  supported_iff check_1f90e138c4ab_9 e c
example : tests check_1f90e138c4ab_9 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第三十七条（节选）　市、县（市、区）人民政府组织开展火灾事故调查处理，可以授权本级消防救援机构牵头组织成立火灾事故调查组，
可选委托、授权及邀请
-/
def check_63a70e1be7d2_37 : Rule := ⟨"市、县（市、区）人民政府组织开展火灾事故调查处理，", none, none, .entrust, "授权", "本级消防救援机构牵头组织成立火灾事故调查组"⟩
theorem rule_63a70e1be7d2_37 (e : Evidence) (c : Claim) :
    review check_63a70e1be7d2_37 e c = .supported ↔ supported check_63a70e1be7d2_37 e c :=
  supported_iff check_63a70e1be7d2_37 e c
example : tests check_63a70e1be7d2_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
