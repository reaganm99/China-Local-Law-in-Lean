import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第十六条（节选）　附着于街路两侧建（构）筑物上的电力、通讯等设施及管线，应当按照相关规定隐蔽设置。
明示办理依据核对
-/
def check_86381279d0c8_16 : Rule :=
  ⟨"附着于街路两侧建（构）筑物上的电力、通讯等设施及管线，应当", false, "按照相关规定", "隐蔽设置", .rules, false⟩
theorem rule_86381279d0c8_16 (e : Evidence) :
    review check_86381279d0c8_16 e = .met ↔ observed check_86381279d0c8_16 e :=
  met_iff check_86381279d0c8_16 e
example : tests check_86381279d0c8_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第三十五条（节选）　城市综合管理执法人员在执行公务时，应当按照规定着装、佩戴标志，
明示办理依据核对
-/
def check_86381279d0c8_35 : Rule :=
  ⟨"城市综合管理执法人员在执行公务时，应当", false, "按照规定", "着装、佩戴标志", .rules, false⟩
theorem rule_86381279d0c8_35 (e : Evidence) :
    review check_86381279d0c8_35 e = .met ↔ observed check_86381279d0c8_35 e :=
  met_iff check_86381279d0c8_35 e
example : tests check_86381279d0c8_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
