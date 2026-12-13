import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第十六条（节选）　辅警履行职责期间可以按照规定驾驶警用车辆等警用交通工具，可以依法操控警用机器人、无人机等警用智能设备。
行政职权、教育责任和公益事项的范围
-/
-- 只核对依法履行职务时按规定可以驾驶警用交通工具的权限，不涉及智能设备。第一项取「辅警履行职责期间」这类主体或条件，第二项取「按照规定驾驶警用车辆」这类对应事项。
def listedPair_44d81e1be872_16 (scope item : String) : Bool :=
  (["辅警履行职责期间"] : List String).contains scope && (["按照规定驾驶警用车辆"] : List String).contains item
theorem rule_44d81e1be872_16 (s i : String) :
    listedPair_44d81e1be872_16 s i = true ↔ s ∈ (["辅警履行职责期间"] : List String) ∧ i ∈ (["按照规定驾驶警用车辆"] : List String) := by
  simp only [listedPair_44d81e1be872_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d81e1be872_16 "辅警履行职责期间" "按照规定驾驶警用车辆" = true := by decide
example : listedPair_44d81e1be872_16 "辅警履行职责期间" "按照规定驾驶警用车辆" = true := by decide
example : listedPair_44d81e1be872_16 "辅警履行职责期间" "未列事项" = false := by decide
example : listedPair_44d81e1be872_16 "未列对象" "按照规定驾驶警用车辆" = false := by decide

end LocalLaw.Supplement
