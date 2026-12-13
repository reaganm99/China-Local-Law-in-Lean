import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第三十六条（节选）　由有关部门依法
明示程序对象和机关层级范围
-/
def participant_4bce3ffa604a_36 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "有关部门" ∧ True)
theorem rule_4bce3ffa604a_36 (a s : Bool) (r tier b : String) :
    participant_4bce3ffa604a_36 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_4bce3ffa604a_36]
example : participant_4bce3ffa604a_36 true true "办理方" "本级" "有关部门" = true := by decide
example : participant_4bce3ffa604a_36 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_4bce3ffa604a_36 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_4bce3ffa604a_36 false true "办理方" "本级" "有关部门" = false := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第六十五条（节选）　由设区的市人民代表大会
明示程序对象和机关层级范围
-/
def participant_c36d7bfedabb_65 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民代表大会" ∧ tier ∈ ["设区的市"])
theorem rule_c36d7bfedabb_65 (a s : Bool) (r tier b : String) :
    participant_c36d7bfedabb_65 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民代表大会" ∧ tier ∈ ["设区的市"] := by
  simp [participant_c36d7bfedabb_65]
example : participant_c36d7bfedabb_65 true true "办理方" "设区的市" "人民代表大会" = true := by decide
example : participant_c36d7bfedabb_65 true true "接收方" "设区的市" "人民代表大会" = false := by decide
example : participant_c36d7bfedabb_65 true true "办理方" "设区的市" "其他主体" = false := by decide
example : participant_c36d7bfedabb_65 false true "办理方" "设区的市" "人民代表大会" = false := by decide

end LocalLaw.Supplement
