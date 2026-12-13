import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第二十四条（节选）　违反本条例规定，擅自移动、损毁山体保护标志或边界标识的，由自然资源部门和林草部门依据管理职责责令限期改正；逾期不改正的，由管理部门恢复山体保护标志或边界标识，所需费用由违法者承担。
后续条件和初始情形分开核对
-/
def check_3672ba66ac04_24 : Rule :=
  ⟨"违反本条例规定，擅自移动、损毁山体保护标志或边界标识的", "由自然资源部门和林草部门依据管理职责责令限期改正", "逾期不改正的", "由管理部门恢复山体保护标志或边界标识，所需费用由违法者承担", .later⟩
theorem rule_3672ba66ac04_24 (e : Evidence) :
    ((review check_3672ba66ac04_24 e).1 = .refer check_3672ba66ac04_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3672ba66ac04_24.first = .yes) ∧
    ((review check_3672ba66ac04_24 e).2 = .refer check_3672ba66ac04_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3672ba66ac04_24.second = .yes ∧ additional check_3672ba66ac04_24 e = .yes) :=
  review_iff check_3672ba66ac04_24 e
set_option maxRecDepth 4096 in
example : tests check_3672ba66ac04_24 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第十六条（节选）　列入市人大常委会会议议程的决定、决议草案，各方面意见比较一致的，由市人大常委会会议审议后交付表决；存在较大意见分歧的，经主任会议决定，可以经两次以上市人大常委会会议审议后交付表决。
两处明示条件及对应事项核对
-/
def check_e38eebb4a9e8_16 : Rule :=
  ⟨"列入市人大常委会会议议程的决定、决议草案，各方面意见比较一致的", "由市人大常委会会议审议后交付表决", "存在较大意见分歧的", "经主任会议决定，可以经两次以上市人大常委会会议审议后交付表决", .independent⟩
theorem rule_e38eebb4a9e8_16 (e : Evidence) :
    ((review check_e38eebb4a9e8_16 e).1 = .refer check_e38eebb4a9e8_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e38eebb4a9e8_16.first = .yes) ∧
    ((review check_e38eebb4a9e8_16 e).2 = .refer check_e38eebb4a9e8_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e38eebb4a9e8_16.second = .yes ∧ additional check_e38eebb4a9e8_16 e = .yes) :=
  review_iff check_e38eebb4a9e8_16 e
set_option maxRecDepth 4096 in
example : tests check_e38eebb4a9e8_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第二十四条（节选）　违反本条例第十二条规定，对不符合安全距离要求且未采取必要安全措施的，由电力管理部门责令相对人限期改正；逾期未改正的，由市、自治县人民政府责令强制拆除违法建筑物或砍伐危害电力安全的树木。
后续条件和初始情形分开核对
-/
def check_fd4160b97f50_24 : Rule :=
  ⟨"违反本条例第十二条规定，对不符合安全距离要求且未采取必要安全措施的", "由电力管理部门责令相对人限期改正", "逾期未改正的", "由市、自治县人民政府责令强制拆除违法建筑物或砍伐危害电力安全的树木", .later⟩
theorem rule_fd4160b97f50_24 (e : Evidence) :
    ((review check_fd4160b97f50_24 e).1 = .refer check_fd4160b97f50_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fd4160b97f50_24.first = .yes) ∧
    ((review check_fd4160b97f50_24 e).2 = .refer check_fd4160b97f50_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fd4160b97f50_24.second = .yes ∧ additional check_fd4160b97f50_24 e = .yes) :=
  review_iff check_fd4160b97f50_24 e
set_option maxRecDepth 4096 in
example : tests check_fd4160b97f50_24 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
