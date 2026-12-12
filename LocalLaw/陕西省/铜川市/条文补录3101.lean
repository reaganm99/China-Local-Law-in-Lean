import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第九条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市地方性法规的部分规定。
可选决策程序
-/
def check_75f8636c416e_9 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市地方性法规的部分规定"⟩
theorem rule_75f8636c416e_9 (e : Evidence) (c : Claim) :
    review check_75f8636c416e_9 e c = .supported ↔ supported check_75f8636c416e_9 e c :=
  supported_iff check_75f8636c416e_9 e c
example : tests check_75f8636c416e_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第十二条（节选）　专门委员会和工作委员会进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_75f8636c416e_12 : Rule := ⟨"专门委员会和工作委员会进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_75f8636c416e_12 (e : Evidence) (c : Claim) :
    review check_75f8636c416e_12 e c = .supported ↔ supported check_75f8636c416e_12 e c :=
  supported_iff check_75f8636c416e_12 e c
example : tests check_75f8636c416e_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第十七条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_75f8636c416e_17 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_75f8636c416e_17 (e : Evidence) (c : Claim) :
    review check_75f8636c416e_17 e c = .supported ↔ supported check_75f8636c416e_17 e c :=
  supported_iff check_75f8636c416e_17 e c
example : tests check_75f8636c416e_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第十九条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_75f8636c416e_19 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_75f8636c416e_19 (e : Evidence) (c : Claim) :
    review check_75f8636c416e_19 e c = .supported ↔ supported check_75f8636c416e_19 e c :=
  supported_iff check_75f8636c416e_19 e c
example : tests check_75f8636c416e_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第二十四条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_75f8636c416e_24 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_75f8636c416e_24 (e : Evidence) (c : Claim) :
    review check_75f8636c416e_24 e c = .supported ↔ supported check_75f8636c416e_24 e c :=
  supported_iff check_75f8636c416e_24 e c
example : tests check_75f8636c416e_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第三十八条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_75f8636c416e_38 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_75f8636c416e_38 (e : Evidence) (c : Claim) :
    review check_75f8636c416e_38 e c = .supported ↔ supported check_75f8636c416e_38 e c :=
  supported_iff check_75f8636c416e_38 e c
example : tests check_75f8636c416e_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第十七条（节选）　县（区）人民政府对因地势等原因限制大型垃圾收集运输车辆等开展作业的，可以根据需要建设生活垃圾暂存点或者转运站，
可选组织及规划
-/
def check_b3e9e3a88205_17 : Rule := ⟨"县（区）人民政府对因地势等原因限制大型垃圾收集运输车辆等开展作业的，", none, some "根据需要", .organization, "建设", "生活垃圾暂存点或者转运站"⟩
theorem rule_b3e9e3a88205_17 (e : Evidence) (c : Claim) :
    review check_b3e9e3a88205_17 e c = .supported ↔ supported check_b3e9e3a88205_17 e c :=
  supported_iff check_b3e9e3a88205_17 e c
example : tests check_b3e9e3a88205_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第十条（节选）　地处偏远、没有利用单位的魏长城段落，宜君县人民政府及其文物主管部门可以聘请长城保护员对魏长城进行巡查、看护，
可选委托、授权及邀请
-/
def check_81a53972a5c9_10 : Rule := ⟨"地处偏远、没有利用单位的魏长城段落，宜君县人民政府及其文物主管部门", none, none, .entrust, "聘请", "长城保护员对魏长城进行巡查、看护"⟩
theorem rule_81a53972a5c9_10 (e : Evidence) (c : Claim) :
    review check_81a53972a5c9_10 e c = .supported ↔ supported check_81a53972a5c9_10 e c :=
  supported_iff check_81a53972a5c9_10 e c
example : tests check_81a53972a5c9_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
