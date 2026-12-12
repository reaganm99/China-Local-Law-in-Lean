import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第十条（节选）　城乡一体供水工程和区域规模供水工程应当按照规定组建项目法人负责工程建设。
明示办理依据核对
-/
def check_6ff258f3d1be_10 : Rule :=
  ⟨"城乡一体供水工程和区域规模供水工程应当", false, "按照规定", "组建项目法人负责工程建设", .rules, false⟩
theorem rule_6ff258f3d1be_10 (e : Evidence) :
    review check_6ff258f3d1be_10 e = .met ↔ observed check_6ff258f3d1be_10 e :=
  met_iff check_6ff258f3d1be_10 e
example : tests check_6ff258f3d1be_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第二十四条（节选）　市和县、区人民政府住房城乡建设行政主管部门应当依照职责在城市雨水行泄通道、易发生内涝路段、地下通道和湿塘、雨水湿地等区域设置警示标识标牌。
明示办理依据核对
-/
def check_6f9b970f7a58_24 : Rule :=
  ⟨"市和县、区人民政府住房城乡建设行政主管部门应当", false, "依照职责", "在城市雨水行泄通道、易发生内涝路段、地下通道和湿塘、雨水湿地等区域设置警示标识标牌", .division, false⟩
theorem rule_6f9b970f7a58_24 (e : Evidence) :
    review check_6f9b970f7a58_24 e = .met ↔ observed check_6f9b970f7a58_24 e :=
  met_iff check_6f9b970f7a58_24 e
example : tests check_6f9b970f7a58_24 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
