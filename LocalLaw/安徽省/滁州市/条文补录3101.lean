import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_9138bc4f11fe_12 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_9138bc4f11fe_12 (e : Evidence) (c : Claim) :
    review check_9138bc4f11fe_12 e c = .supported ↔ supported check_9138bc4f11fe_12 e c :=
  supported_iff check_9138bc4f11fe_12 e c
example : tests check_9138bc4f11fe_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第十九条（节选）　投标人少于三个或者建筑面积五万平方米以下的住宅物业，经物业管理行政主管部门批准，可以采用协议方式选聘物业服务企业。
可选办理方式
-/
def check_a25b383dc692_19 : Rule := ⟨"投标人少于三个或者建筑面积五万平方米以下的住宅物业，经物业管理行政主管部门批准，", some "经物业管理行政主管部门批准", none, .method, "采用", "协议方式选聘物业服务企业"⟩
theorem rule_a25b383dc692_19 (e : Evidence) (c : Claim) :
    review check_a25b383dc692_19 e c = .supported ↔ supported check_a25b383dc692_19 e c :=
  supported_iff check_a25b383dc692_19 e c
example : tests check_a25b383dc692_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
