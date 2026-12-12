import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第五十五条（节选）　餐厨废弃物的产生单位，应当按照规定将餐厨废弃物单独收集、装入密闭容器在室内存放，
明示办理依据核对
-/
def check_0667f4dd3dec_55 : Rule :=
  ⟨"餐厨废弃物的产生单位，应当", false, "按照规定", "将餐厨废弃物单独收集、装入密闭容器在室内存放", .rules, false⟩
theorem rule_0667f4dd3dec_55 (e : Evidence) :
    review check_0667f4dd3dec_55 e = .met ↔ observed check_0667f4dd3dec_55 e :=
  met_iff check_0667f4dd3dec_55 e
example : tests check_0667f4dd3dec_55 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
