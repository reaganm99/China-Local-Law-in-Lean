import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第二十二条（节选）　市、县（区）热线工作机构应当依法公开诉求受理与办理的下列信息：（一）受理渠道、办理标准及流程；（二）每月受理数据；
列举前两项分别核对
-/
def check_40881c0ebe39_22 : Rule :=
  ⟨"市、县（区）热线工作机构应当依法公开诉求受理与办理的下列信息", .must, "受理渠道、办理标准及流程", "每月受理数据"⟩
theorem rule_40881c0ebe39_22 (e : Evidence) (i : Position) :
    review check_40881c0ebe39_22 e i = .fulfilled ↔
    e.applies check_40881c0ebe39_22 i (words check_40881c0ebe39_22 i) = .yes ∧
    e.fact check_40881c0ebe39_22 i (words check_40881c0ebe39_22 i) = .yes :=
  positive_iff check_40881c0ebe39_22 e i
example : tests check_40881c0ebe39_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第二十八条（节选）　市场监督管理部门应当对下列电梯实施重点监督检查：（一）公众聚集场所的电梯；（二）超高层建筑的电梯；
列举前两项分别核对
-/
def check_43edd8188fe4_28 : Rule :=
  ⟨"市场监督管理部门应当对下列电梯实施重点监督检查", .must, "公众聚集场所的电梯", "超高层建筑的电梯"⟩
theorem rule_43edd8188fe4_28 (e : Evidence) (i : Position) :
    review check_43edd8188fe4_28 e i = .fulfilled ↔
    e.applies check_43edd8188fe4_28 i (words check_43edd8188fe4_28 i) = .yes ∧
    e.fact check_43edd8188fe4_28 i (words check_43edd8188fe4_28 i) = .yes :=
  positive_iff check_43edd8188fe4_28 e i
example : tests check_43edd8188fe4_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
