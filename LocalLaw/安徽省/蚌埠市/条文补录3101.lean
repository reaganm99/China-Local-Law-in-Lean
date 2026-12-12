import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第十三条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_8ec3d3110e81_13 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_8ec3d3110e81_13 (e : Evidence) (c : Claim) :
    review check_8ec3d3110e81_13 e c = .supported ↔ supported check_8ec3d3110e81_13 e c :=
  supported_iff check_8ec3d3110e81_13 e c
example : tests check_8ec3d3110e81_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第十五条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_8ec3d3110e81_15 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_8ec3d3110e81_15 (e : Evidence) (c : Claim) :
    review check_8ec3d3110e81_15 e c = .supported ↔ supported check_8ec3d3110e81_15 e c :=
  supported_iff check_8ec3d3110e81_15 e c
example : tests check_8ec3d3110e81_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第十八条（节选）　业主大会可以根据业主委员会成员的工作情况，决定给予其适当补贴。
可选决策程序
-/
def check_95f0f617c283_18 : Rule := ⟨"业主大会", none, some "根据业主委员会成员的工作情况", .decision, "决定", "给予其适当补贴"⟩
theorem rule_95f0f617c283_18 (e : Evidence) (c : Claim) :
    review check_95f0f617c283_18 e c = .supported ↔ supported check_95f0f617c283_18 e c :=
  supported_iff check_95f0f617c283_18 e c
example : tests check_95f0f617c283_18 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第三十九条（节选）　既有住宅小区内，经业主大会或者其授权的业主委员会同意，可以通过改造、加装等方式建设车辆充电设施，
可选办理方式
-/
def check_95f0f617c283_39 : Rule := ⟨"既有住宅小区内，经业主大会或者其授权的业主委员会同意，", none, none, .method, "通过", "改造、加装等方式建设车辆充电设施"⟩
theorem rule_95f0f617c283_39 (e : Evidence) (c : Claim) :
    review check_95f0f617c283_39 e c = .supported ↔ supported check_95f0f617c283_39 e c :=
  supported_iff check_95f0f617c283_39 e c
example : tests check_95f0f617c283_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第十一条（节选）　居住小区内规划的车位、车库不能满足业主停车需求的，在不影响道路通行、消防安全和不损坏绿化等前提下，依法经业主同意，可以利用业主共有的道路和其他场地设置临时停车泊位。
可选办理方式
-/
def check_ee42c72bc1f9_11 : Rule := ⟨"居住小区内规划的车位、车库不能满足业主停车需求的，在不影响道路通行、消防安全和不损坏绿化等前提下，依法经业主同意，", none, none, .method, "利用", "业主共有的道路和其他场地设置临时停车泊位"⟩
theorem rule_ee42c72bc1f9_11 (e : Evidence) (c : Claim) :
    review check_ee42c72bc1f9_11 e c = .supported ↔ supported check_ee42c72bc1f9_11 e c :=
  supported_iff check_ee42c72bc1f9_11 e c
example : tests check_ee42c72bc1f9_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第十三条（节选）　边角空地、高架桥下、未投入使用的道路等场所，城市管理行政执法部门可以设置临时公共停车设施。
可选组织及规划
-/
def check_ee42c72bc1f9_13 : Rule := ⟨"边角空地、高架桥下、未投入使用的道路等场所，城市管理行政执法部门", none, none, .organization, "设置", "临时公共停车设施"⟩
theorem rule_ee42c72bc1f9_13 (e : Evidence) (c : Claim) :
    review check_ee42c72bc1f9_13 e c = .supported ↔ supported check_ee42c72bc1f9_13 e c :=
  supported_iff check_ee42c72bc1f9_13 e c
example : tests check_ee42c72bc1f9_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
