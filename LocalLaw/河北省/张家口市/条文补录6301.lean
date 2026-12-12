import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第二十条（节选）　运载渣土、水泥、泥土、淤泥、沙石等散装、流体物料的车辆应当按照有关规定覆盖、密封、包扎，
明示办理依据核对
-/
def check_7241e41a0088_20 : Rule :=
  ⟨"运载渣土、水泥、泥土、淤泥、沙石等散装、流体物料的车辆应当", false, "按照有关规定", "覆盖、密封、包扎", .rules, false⟩
theorem rule_7241e41a0088_20 (e : Evidence) :
    review check_7241e41a0088_20 e = .met ↔ observed check_7241e41a0088_20 e :=
  met_iff check_7241e41a0088_20 e
example : tests check_7241e41a0088_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
