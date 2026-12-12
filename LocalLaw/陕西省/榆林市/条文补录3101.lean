import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第九条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市地方性法规的部分规定。
可选决策程序
-/
def check_ddab9aed31ca_9 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市地方性法规的部分规定"⟩
theorem rule_ddab9aed31ca_9 (e : Evidence) (c : Claim) :
    review check_ddab9aed31ca_9 e c = .supported ↔ supported check_ddab9aed31ca_9 e c :=
  supported_iff check_ddab9aed31ca_9 e c
example : tests check_ddab9aed31ca_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第十七条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_ddab9aed31ca_17 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_ddab9aed31ca_17 (e : Evidence) (c : Claim) :
    review check_ddab9aed31ca_17 e c = .supported ↔ supported check_ddab9aed31ca_17 e c :=
  supported_iff check_ddab9aed31ca_17 e c
example : tests check_ddab9aed31ca_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第十九条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_ddab9aed31ca_19 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_ddab9aed31ca_19 (e : Evidence) (c : Claim) :
    review check_ddab9aed31ca_19 e c = .supported ↔ supported check_ddab9aed31ca_19 e c :=
  supported_iff check_ddab9aed31ca_19 e c
example : tests check_ddab9aed31ca_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第二十四条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_ddab9aed31ca_24 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_ddab9aed31ca_24 (e : Evidence) (c : Claim) :
    review check_ddab9aed31ca_24 e c = .supported ↔ supported check_ddab9aed31ca_24 e c :=
  supported_iff check_ddab9aed31ca_24 e c
example : tests check_ddab9aed31ca_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第三十八条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_ddab9aed31ca_38 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_ddab9aed31ca_38 (e : Evidence) (c : Claim) :
    review check_ddab9aed31ca_38 e c = .supported ↔ supported check_ddab9aed31ca_38 e c :=
  supported_iff check_ddab9aed31ca_38 e c
example : tests check_ddab9aed31ca_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第十七条（节选）　市、县（市、区）人民政府根据车辆停放需求可以组织协调利用待建土地、空闲厂区、边角空地等闲置场所设置临时停车场。
可选组织及规划
-/
def check_1e93dbdc540a_17 : Rule := ⟨"市、县（市、区）人民政府根据车辆停放需求", none, none, .organization, "组织", "协调利用待建土地、空闲厂区、边角空地等闲置场所设置临时停车场"⟩
theorem rule_1e93dbdc540a_17 (e : Evidence) (c : Claim) :
    review check_1e93dbdc540a_17 e c = .supported ↔ supported check_1e93dbdc540a_17 e c :=
  supported_iff check_1e93dbdc540a_17 e c
example : tests check_1e93dbdc540a_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第十二条（节选）　重点单位可以根据气象灾害防御需求，设置相关的气象要素监测设施设备，
可选组织及规划
-/
def check_bfac67d6177d_12 : Rule := ⟨"重点单位", none, some "根据气象灾害防御需求", .organization, "设置", "相关的气象要素监测设施设备"⟩
theorem rule_bfac67d6177d_12 (e : Evidence) (c : Claim) :
    review check_bfac67d6177d_12 e c = .supported ↔ supported check_bfac67d6177d_12 e c :=
  supported_iff check_bfac67d6177d_12 e c
example : tests check_bfac67d6177d_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
