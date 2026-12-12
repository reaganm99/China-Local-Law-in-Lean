import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第十二条（节选）　网格化服务管理人员有权拒绝实施下列事项：（一）超出网格化服务管理事项清单的事项；（二）依法应当由行政机关工作人员或者其他人员实施的行政许可、行政处罚、行政强制等事项；（三）其他违反法律、法规规定的事项。
逐项权利核对
-/
def check_e11cdba5adc5_12 : Rule := ⟨.right, "网格化服务管理人员有权拒绝实施下列事项：", ["超出网格化服务管理事项清单的事项", "依法应当由行政机关工作人员或者其他人员实施的行政许可、行政处罚、行政强制等事项", "其他违反法律、法规规定的事项"]⟩
theorem rule_e11cdba5adc5_12 (e : Evidence) (k : Nat) (s : String) (h : check_e11cdba5adc5_12.items[k]? = some s) :
    (review check_e11cdba5adc5_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e11cdba5adc5_12 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_e11cdba5adc5_12 e k s h, applicable check_e11cdba5adc5_12 e k s h⟩
example : probes check_e11cdba5adc5_12 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第十五条（节选）　禁止从事下列行为：（一）刻划、涂污或者以其他方式损毁不可移动文物；（二）擅自占用、填堵、围圈、遮掩水域；（三）损毁防护、警示设施;（四）损毁标志牌、界桩；（五）其他破坏大运河遗产的行为。
逐项禁令核对
-/
def check_0731239c3c7e_15 : Rule := ⟨.prohibition, "禁止从事下列行为：", ["刻划、涂污或者以其他方式损毁不可移动文物", "擅自占用、填堵、围圈、遮掩水域", "损毁防护、警示设施", "损毁标志牌、界桩", "其他破坏大运河遗产的行为"]⟩
theorem rule_0731239c3c7e_15 (e : Evidence) (k : Nat) (s : String) (h : check_0731239c3c7e_15.items[k]? = some s) :
    (review check_0731239c3c7e_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0731239c3c7e_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0731239c3c7e_15 e k s h, applicable check_0731239c3c7e_15 e k s h⟩
example : probes check_0731239c3c7e_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
