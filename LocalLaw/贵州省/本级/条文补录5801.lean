import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第四十八条（节选）　有关部门在审批电磁环境保护区域内修建建筑物、铁路、公路，架设高压输电线路及通信线缆，设置产生电磁辐射的设施、设备时，对可能影响民航通信安全的，应当书面征求民用航空管理机构、空中交通管理部门、机场所在地地方无线电管理机构与机场管理机构的意见。
书面办理要求核对
-/
def check_c16980c9bd82_48 : Rule :=
  ⟨"有关部门在审批电磁环境保护区域内修建建筑物、铁路、公路，架设高压输电线路及通信线缆，设置产生电磁辐射的设施、设备时，对可能影响民航通信安全的，应当", false, .solicit, "民用航空管理机构、空中交通管理部门、机场所在地地方无线电管理机构与机场管理机构的意见", false⟩
theorem rule_c16980c9bd82_48 (e : Evidence) :
    review check_c16980c9bd82_48 e = .met ↔ complete check_c16980c9bd82_48 e :=
  review_iff check_c16980c9bd82_48 e
example : tests check_c16980c9bd82_48 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
