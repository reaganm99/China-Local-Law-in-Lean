import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第十四条（节选）　市人民代表大会审议法规案，必要时，主席团常务主席可以召开各代表团团长会议就法规案中的重大问题进行讨论，
可选议事与提交程序
-/
def check_de56739a2c3a_14 : Rule := ⟨"市人民代表大会审议法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议就法规案中的重大问题进行讨论"⟩
theorem rule_de56739a2c3a_14 (e : Evidence) (c : Claim) :
    review check_de56739a2c3a_14 e c = .supported ↔ supported check_de56739a2c3a_14 e c :=
  supported_iff check_de56739a2c3a_14 e c
example : tests check_de56739a2c3a_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第十六条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_de56739a2c3a_16 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_de56739a2c3a_16 (e : Evidence) (c : Claim) :
    review check_de56739a2c3a_16 e c = .supported ↔ supported check_de56739a2c3a_16 e c :=
  supported_iff check_de56739a2c3a_16 e c
example : tests check_de56739a2c3a_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第二十八条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_de56739a2c3a_28 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_de56739a2c3a_28 (e : Evidence) (c : Claim) :
    review check_de56739a2c3a_28 e c = .supported ↔ supported check_de56739a2c3a_28 e c :=
  supported_iff check_de56739a2c3a_28 e c
example : tests check_de56739a2c3a_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第三十一条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_de56739a2c3a_31 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_de56739a2c3a_31 (e : Evidence) (c : Claim) :
    review check_de56739a2c3a_31 e c = .supported ↔ supported check_de56739a2c3a_31 e c :=
  supported_iff check_de56739a2c3a_31 e c
example : tests check_de56739a2c3a_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第二十一条（节选）　市人民政府自然资源部门可以邀请相关专业人员、村民代表参与村庄规划草案技术审查，
可选委托、授权及邀请
-/
def check_d03d68c0bed9_21 : Rule := ⟨"市人民政府自然资源部门", none, none, .entrust, "邀请", "相关专业人员、村民代表参与村庄规划草案技术审查"⟩
theorem rule_d03d68c0bed9_21 (e : Evidence) (c : Claim) :
    review check_d03d68c0bed9_21 e c = .supported ↔ supported check_d03d68c0bed9_21 e c :=
  supported_iff check_d03d68c0bed9_21 e c
example : tests check_d03d68c0bed9_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第二十六条（节选）　县级人民政府文化行政主管部门对无人看护的红色文化遗址，可以采取购买服务及其他方式委托相关组织或者个人进行日常保护。
可选办理方式
-/
def check_7dbe70dc532a_26 : Rule := ⟨"县级人民政府文化行政主管部门对无人看护的红色文化遗址，", none, none, .method, "采取", "购买服务及其他方式委托相关组织或者个人进行日常保护"⟩
theorem rule_7dbe70dc532a_26 (e : Evidence) (c : Claim) :
    review check_7dbe70dc532a_26 e c = .supported ↔ supported check_7dbe70dc532a_26 e c :=
  supported_iff check_7dbe70dc532a_26 e c
example : tests check_7dbe70dc532a_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
