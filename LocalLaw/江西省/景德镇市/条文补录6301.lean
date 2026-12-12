import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第二十七条（节选）　在风景名胜区内修建缆车、索道等重大建设工程，项目的选址方案应当按照规定报省人民政府相关主管部门核准。
明示办理依据核对
-/
def check_c261f9d6802e_27 : Rule :=
  ⟨"在风景名胜区内修建缆车、索道等重大建设工程，项目的选址方案应当", false, "按照规定", "报省人民政府相关主管部门核准", .rules, false⟩
theorem rule_c261f9d6802e_27 (e : Evidence) :
    review check_c261f9d6802e_27 e = .met ↔ observed check_c261f9d6802e_27 e :=
  met_iff check_c261f9d6802e_27 e
example : tests check_c261f9d6802e_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
