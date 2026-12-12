import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第三十七条（节选）　协商不成的，可以申请供热主管部门调解，
可选申请及提议
-/
def check_48a761f06ac4_37 : Rule := ⟨"协商不成的，", none, none, .request, "申请", "供热主管部门调解"⟩
theorem rule_48a761f06ac4_37 (e : Evidence) (c : Claim) :
    review check_48a761f06ac4_37 e c = .supported ↔ supported check_48a761f06ac4_37 e c :=
  supported_iff check_48a761f06ac4_37 e c
example : tests check_48a761f06ac4_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第三十三条（节选）　养老服务组织接受委托，利用社区养老服务设施开展养老服务的，市、县（区）人民政府可以给予适当补助。
可选办理方式
-/
def check_dfa819ccc36d_33 : Rule := ⟨"养老服务组织接受委托，利用社区养老服务设施开展养老服务的，市、县（区）人民政府", none, none, .method, "给予", "适当补助"⟩
theorem rule_dfa819ccc36d_33 (e : Evidence) (c : Claim) :
    review check_dfa819ccc36d_33 e c = .supported ↔ supported check_dfa819ccc36d_33 e c :=
  supported_iff check_dfa819ccc36d_33 e c
example : tests check_dfa819ccc36d_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第十条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_a839ff582847_10 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_a839ff582847_10 (e : Evidence) (c : Claim) :
    review check_a839ff582847_10 e c = .supported ↔ supported check_a839ff582847_10 e c :=
  supported_iff check_a839ff582847_10 e c
example : tests check_a839ff582847_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第十一条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_a839ff582847_11 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_a839ff582847_11 (e : Evidence) (c : Claim) :
    review check_a839ff582847_11 e c = .supported ↔ supported check_a839ff582847_11 e c :=
  supported_iff check_a839ff582847_11 e c
example : tests check_a839ff582847_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_a839ff582847_16 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_a839ff582847_16 (e : Evidence) (c : Claim) :
    review check_a839ff582847_16 e c = .supported ↔ supported check_a839ff582847_16 e c :=
  supported_iff check_a839ff582847_16 e c
example : tests check_a839ff582847_16 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_a839ff582847_18 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_a839ff582847_18 (e : Evidence) (c : Claim) :
    review check_a839ff582847_18 e c = .supported ↔ supported check_a839ff582847_18 e c :=
  supported_iff check_a839ff582847_18 e c
example : tests check_a839ff582847_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第二十四条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_a839ff582847_24 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_a839ff582847_24 (e : Evidence) (c : Claim) :
    review check_a839ff582847_24 e c = .supported ↔ supported check_a839ff582847_24 e c :=
  supported_iff check_a839ff582847_24 e c
example : tests check_a839ff582847_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第三十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_a839ff582847_38 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_a839ff582847_38 (e : Evidence) (c : Claim) :
    review check_a839ff582847_38 e c = .supported ↔ supported check_a839ff582847_38 e c :=
  supported_iff check_a839ff582847_38 e c
example : tests check_a839ff582847_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第十九条（节选）　献血者献全血的，每次可以选择献二百毫升、三百毫升或者四百毫升血液；
可选办理方式
-/
def check_ac1a5c626e46_19 : Rule := ⟨"献血者献全血的，每次", none, none, .method, "选择", "献二百毫升、三百毫升或者四百毫升血液"⟩
theorem rule_ac1a5c626e46_19 (e : Evidence) (c : Claim) :
    review check_ac1a5c626e46_19 e c = .supported ↔ supported check_ac1a5c626e46_19 e c :=
  supported_iff check_ac1a5c626e46_19 e c
example : tests check_ac1a5c626e46_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第二十五条（节选）　鼓励单位和个人将收藏的列入保护名录的可移动红色文化物质资源捐赠或者出借给政府设立的收藏研究机构，收藏研究机构可以给予捐赠人或者出借人一定的补偿。
可选办理方式
-/
def check_8f262eb76525_25 : Rule := ⟨"鼓励单位和个人将收藏的列入保护名录的可移动红色文化物质资源捐赠或者出借给政府设立的收藏研究机构，收藏研究机构", none, none, .method, "给予", "捐赠人或者出借人一定的补偿"⟩
theorem rule_8f262eb76525_25 (e : Evidence) (c : Claim) :
    review check_8f262eb76525_25 e c = .supported ↔ supported check_8f262eb76525_25 e c :=
  supported_iff check_8f262eb76525_25 e c
example : tests check_8f262eb76525_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第十条（节选）　有条件的县（区），可以开展区域联网供水。
可选组织及规划
-/
def check_24b216551924_10 : Rule := ⟨"有条件的县（区），", none, none, .organization, "开展", "区域联网供水"⟩
theorem rule_24b216551924_10 (e : Evidence) (c : Claim) :
    review check_24b216551924_10 e c = .supported ↔ supported check_24b216551924_10 e c :=
  supported_iff check_24b216551924_10 e c
example : tests check_24b216551924_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
