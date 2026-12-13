import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第三十八条（节选）　教师对考核结果有异议的，可以向学校申请复核；对复核结果不服的，可以向学校所在地县级人民政府教育行政部门提出申诉。
两处明示条件及对应事项核对
-/
def check_824ff4829c3a_38 : Rule :=
  ⟨"教师对考核结果有异议的", "可以向学校申请复核", "对复核结果不服的", "可以向学校所在地县级人民政府教育行政部门提出申诉", .independent⟩
theorem rule_824ff4829c3a_38 (e : Evidence) :
    ((review check_824ff4829c3a_38 e).1 = .refer check_824ff4829c3a_38.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_824ff4829c3a_38.first = .yes) ∧
    ((review check_824ff4829c3a_38 e).2 = .refer check_824ff4829c3a_38.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_824ff4829c3a_38.second = .yes ∧ additional check_824ff4829c3a_38 e = .yes) :=
  review_iff check_824ff4829c3a_38 e
set_option maxRecDepth 4096 in
example : tests check_824ff4829c3a_38 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第五十九条（节选）　民办学校实施义务教育的，适用民办教育法律、法规的规定；民办教育法律、法规未作规定的，适用义务教育法和本办法。
两处明示条件及对应事项核对
-/
def check_824ff4829c3a_59 : Rule :=
  ⟨"民办学校实施义务教育的", "适用民办教育法律、法规的规定", "民办教育法律、法规未作规定的", "适用义务教育法和本办法", .independent⟩
theorem rule_824ff4829c3a_59 (e : Evidence) :
    ((review check_824ff4829c3a_59 e).1 = .refer check_824ff4829c3a_59.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_824ff4829c3a_59.first = .yes) ∧
    ((review check_824ff4829c3a_59 e).2 = .refer check_824ff4829c3a_59.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_824ff4829c3a_59.second = .yes ∧ additional check_824ff4829c3a_59 e = .yes) :=
  review_iff check_824ff4829c3a_59 e
set_option maxRecDepth 4096 in
example : tests check_824ff4829c3a_59 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第三十七条（节选）　临时占用草原的单位，占用期届满不予恢复草原植被的，由县级以上人民政府林业草原主管部门依据职权责令限期恢复；逾期不恢复的，由县级以上人民政府林业草原主管部门代为恢复，所需费用由违法者承担。
后续条件和初始情形分开核对
-/
def check_d4ff5d87c899_37 : Rule :=
  ⟨"临时占用草原的单位，占用期届满不予恢复草原植被的", "由县级以上人民政府林业草原主管部门依据职权责令限期恢复", "逾期不恢复的", "由县级以上人民政府林业草原主管部门代为恢复，所需费用由违法者承担", .later⟩
theorem rule_d4ff5d87c899_37 (e : Evidence) :
    ((review check_d4ff5d87c899_37 e).1 = .refer check_d4ff5d87c899_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4ff5d87c899_37.first = .yes) ∧
    ((review check_d4ff5d87c899_37 e).2 = .refer check_d4ff5d87c899_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4ff5d87c899_37.second = .yes ∧ additional check_d4ff5d87c899_37 e = .yes) :=
  review_iff check_d4ff5d87c899_37 e
set_option maxRecDepth 4096 in
example : tests check_d4ff5d87c899_37 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第六十四条（节选）　违反本办法规定，不按规定期限缴纳草原植被恢复费的，由县级以上人民政府林业草原主管部门或者草原监督管理机构责令限期补缴；逾期仍未缴纳的，每日加收千分之三的滞纳金。
后续条件和初始情形分开核对
-/
def check_d4ff5d87c899_64 : Rule :=
  ⟨"违反本办法规定，不按规定期限缴纳草原植被恢复费的", "由县级以上人民政府林业草原主管部门或者草原监督管理机构责令限期补缴", "逾期仍未缴纳的", "每日加收千分之三的滞纳金", .later⟩
theorem rule_d4ff5d87c899_64 (e : Evidence) :
    ((review check_d4ff5d87c899_64 e).1 = .refer check_d4ff5d87c899_64.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4ff5d87c899_64.first = .yes) ∧
    ((review check_d4ff5d87c899_64 e).2 = .refer check_d4ff5d87c899_64.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4ff5d87c899_64.second = .yes ∧ additional check_d4ff5d87c899_64 e = .yes) :=
  review_iff check_d4ff5d87c899_64 e
set_option maxRecDepth 4096 in
example : tests check_d4ff5d87c899_64 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
