import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第十一条（节选）　管理体育设施的单位或者个人应当向当地体育行政部门办理体育设施登记手续，并建立和健全体育设施的使用、维修、安全、卫生等管理制度，
明示并列义务同案核对
-/
def check_700b1c6fe47b_11 : Rule :=
  ⟨"管理体育设施的单位或者个人应当", "向当地体育行政部门办理体育设施登记手续", "建立和健全体育设施的使用、维修、安全、卫生等管理制度"⟩
theorem rule_700b1c6fe47b_11 (e : Evidence) :
    review check_700b1c6fe47b_11 e = .both ↔ e.scope = .yes ∧ e.record check_700b1c6fe47b_11.first = .yes ∧
    e.record check_700b1c6fe47b_11.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_700b1c6fe47b_11 e
example : tests check_700b1c6fe47b_11 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第三十二条（节选）　永久性测量标志、卫星导航定位基准站、测绘专用仪器计量检定场应当科学布点、合理设置，并修建防护设施，
明示并列义务同案核对
-/
def check_b472300564e1_32 : Rule :=
  ⟨"永久性测量标志、卫星导航定位基准站、测绘专用仪器计量检定场应当", "科学布点、合理设置", "修建防护设施"⟩
theorem rule_b472300564e1_32 (e : Evidence) :
    review check_b472300564e1_32 e = .both ↔ e.scope = .yes ∧ e.record check_b472300564e1_32.first = .yes ∧
    e.record check_b472300564e1_32.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_b472300564e1_32 e
example : tests check_b472300564e1_32 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第三十二条（节选）　采用加盟或者委托方式建立快递经营网络的，企业双方应当取得快递业务经营许可证，并订立书面协议，
明示并列义务同案核对
-/
def check_5332dcce0624_32 : Rule :=
  ⟨"采用加盟或者委托方式建立快递经营网络的，企业双方应当", "取得快递业务经营许可证", "订立书面协议"⟩
theorem rule_5332dcce0624_32 (e : Evidence) :
    review check_5332dcce0624_32 e = .both ↔ e.scope = .yes ∧ e.record check_5332dcce0624_32.first = .yes ∧
    e.record check_5332dcce0624_32.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_5332dcce0624_32 e
example : tests check_5332dcce0624_32 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
