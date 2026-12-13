import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第三十九条（节选）　生活垃圾分类收集、运输单位应当遵守以下规定：（一）根据服务区域内投放生活垃圾的类别、数量、作业时间等要求，配备相应的作业车辆、设备和作业人员，按照规定安装在线监管装置，作业车辆按照确定的运输路线行驶；（二）作业车辆应当标示明显的分类收集、运输标识标志，并保持功能完好、外观整洁；
按共同前提逐项核对前两项归属
-/
def check_49cfae28f287_39 : Rule :=
  ⟨"生活垃圾分类收集、运输单位应当遵守以下规定", .member, "根据服务区域内投放生活垃圾的类别、数量、作业时间等要求，配备相应的作业车辆、设备和作业人员，按照规定安装在线监管装置，作业车辆按照确定的运输路线行驶", "作业车辆应当标示明显的分类收集、运输标识标志，并保持功能完好、外观整洁"⟩
theorem rule_49cfae28f287_39 (e : Evidence) (i : Position) :
    review check_49cfae28f287_39 e i = .listed ↔
    e.applies check_49cfae28f287_39 i (words check_49cfae28f287_39 i) = .yes ∧
    e.fact check_49cfae28f287_39 i (words check_49cfae28f287_39 i) = .yes :=
  positive_iff check_49cfae28f287_39 e i
example : tests check_49cfae28f287_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第十六条（节选）　电梯使用单位应当对电梯的使用安全负责，并履行下列义务：（一）依法办理电梯使用登记，在电梯显著位置明示并及时更新特种设备使用标志、警示标志和应急救援电话等；（二）按照规定设置电梯安全管理机构或者配备安全管理人员，并制定安全管理人员守则；
按共同前提逐项核对前两项归属
-/
def check_c8d1b7493e21_16 : Rule :=
  ⟨"电梯使用单位应当对电梯的使用安全负责，并履行下列义务", .member, "依法办理电梯使用登记，在电梯显著位置明示并及时更新特种设备使用标志、警示标志和应急救援电话等", "按照规定设置电梯安全管理机构或者配备安全管理人员，并制定安全管理人员守则"⟩
theorem rule_c8d1b7493e21_16 (e : Evidence) (i : Position) :
    review check_c8d1b7493e21_16 e i = .listed ↔
    e.applies check_c8d1b7493e21_16 i (words check_c8d1b7493e21_16 i) = .yes ∧
    e.fact check_c8d1b7493e21_16 i (words check_c8d1b7493e21_16 i) = .yes :=
  positive_iff check_c8d1b7493e21_16 e i
example : tests check_c8d1b7493e21_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第二十三条（节选）　见义勇为专项资金和工作经费的用途：（一）宣传、表彰、奖励、抚恤、慰问见义勇为人员；（二）办理因见义勇为死亡或伤残人员无记名人身保险；
按共同前提逐项核对前两项归属
-/
def check_510a1c28f8af_23 : Rule :=
  ⟨"见义勇为专项资金和工作经费的用途", .member, "宣传、表彰、奖励、抚恤、慰问见义勇为人员", "办理因见义勇为死亡或伤残人员无记名人身保险"⟩
theorem rule_510a1c28f8af_23 (e : Evidence) (i : Position) :
    review check_510a1c28f8af_23 e i = .listed ↔
    e.applies check_510a1c28f8af_23 i (words check_510a1c28f8af_23 i) = .yes ∧
    e.fact check_510a1c28f8af_23 i (words check_510a1c28f8af_23 i) = .yes :=
  positive_iff check_510a1c28f8af_23 e i
example : tests check_510a1c28f8af_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
