import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_1a654801c6bd_18 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_1a654801c6bd_18 (e : Evidence) (c : Claim) :
    review check_1a654801c6bd_18 e c = .supported ↔ supported check_1a654801c6bd_18 e c :=
  supported_iff check_1a654801c6bd_18 e c
example : tests check_1a654801c6bd_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第二十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_1a654801c6bd_20 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_1a654801c6bd_20 (e : Evidence) (c : Claim) :
    review check_1a654801c6bd_20 e c = .supported ↔ supported check_1a654801c6bd_20 e c :=
  supported_iff check_1a654801c6bd_20 e c
example : tests check_1a654801c6bd_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第三十一条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_1a654801c6bd_31 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_1a654801c6bd_31 (e : Evidence) (c : Claim) :
    review check_1a654801c6bd_31 e c = .supported ↔ supported check_1a654801c6bd_31 e c :=
  supported_iff check_1a654801c6bd_31 e c
example : tests check_1a654801c6bd_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第四十二条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_1a654801c6bd_42 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_1a654801c6bd_42 (e : Evidence) (c : Claim) :
    review check_1a654801c6bd_42 e c = .supported ↔ supported check_1a654801c6bd_42 e c :=
  supported_iff check_1a654801c6bd_42 e c
example : tests check_1a654801c6bd_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第二十四条（节选）　符合国家和省有关规定的单一产权的产业项目，在确保安全且具备独立使用功能的前提下，可以开展分期、分幢规划许可和验收工作；
可选组织及规划
-/
def check_ffaaabdffade_24 : Rule := ⟨"符合国家和省有关规定的单一产权的产业项目，在确保安全且具备独立使用功能的前提下，", none, none, .organization, "开展", "分期、分幢规划许可和验收工作"⟩
theorem rule_ffaaabdffade_24 (e : Evidence) (c : Claim) :
    review check_ffaaabdffade_24 e c = .supported ↔ supported check_ffaaabdffade_24 e c :=
  supported_iff check_ffaaabdffade_24 e c
example : tests check_ffaaabdffade_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第八条（节选）　行业协会、商会、消保委等社会组织，在行业主管部门的指导下，可以根据行业、专业领域矛盾纠纷情况和特点设立调解组织，
可选组织及规划
-/
def check_eaa655a05615_8 : Rule := ⟨"行业协会、商会、消保委等社会组织，在行业主管部门的指导下，", none, some "根据行业、专业领域矛盾纠纷情况和特点", .organization, "设立", "调解组织"⟩
theorem rule_eaa655a05615_8 (e : Evidence) (c : Claim) :
    review check_eaa655a05615_8 e c = .supported ↔ supported check_eaa655a05615_8 e c :=
  supported_iff check_eaa655a05615_8 e c
example : tests check_eaa655a05615_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
