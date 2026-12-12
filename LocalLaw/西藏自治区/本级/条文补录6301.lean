import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第二十条（节选）　高危行业、领域生产经营单位的主要负责人、分管安全生产的负责人或者安全总监以及其他安全生产管理人员，应当按照规定经主管的负有安全生产监督管理职责的部门考核合格。
明示办理依据核对
-/
def check_c565314c7ae0_20 : Rule :=
  ⟨"高危行业、领域生产经营单位的主要负责人、分管安全生产的负责人或者安全总监以及其他安全生产管理人员，应当", false, "按照规定", "经主管的负有安全生产监督管理职责的部门考核合格", .rules, false⟩
theorem rule_c565314c7ae0_20 (e : Evidence) :
    review check_c565314c7ae0_20 e = .met ↔ observed check_c565314c7ae0_20 e :=
  met_iff check_c565314c7ae0_20 e
example : tests check_c565314c7ae0_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第二十五条（节选）　凡国家明确规定向社会放开经营的电信业务，开办单位必须按规定向邮电通信主管部门申报或申请，
明示办理依据核对
-/
def check_c351da1cef2c_25 : Rule :=
  ⟨"凡国家明确规定向社会放开经营的电信业务，开办单位必须", false, "按规定", "向邮电通信主管部门申报或申请", .rules, false⟩
theorem rule_c351da1cef2c_25 (e : Evidence) :
    review check_c351da1cef2c_25 e = .met ↔ observed check_c351da1cef2c_25 e :=
  met_iff check_c351da1cef2c_25 e
example : tests check_c351da1cef2c_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
