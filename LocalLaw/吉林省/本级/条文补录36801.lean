import Std

/- 只验证手续在同一事项上的完成状态或时间条件，不决定原行为本身是否合法。
   办理人、机关、选择关系、材料和有效期间等按全条核实。否定条件要求有明确的否定事实。
   报请批准并不等于已获批准。出现先后关系时由外部提供同一时间轴上的事件顺序编号。
   仅当原文出现“后”或“前”才核对严格顺序，未指定期限时不增加天数限制。 -/
namespace LocalLaw.Supplement

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第八条（节选）　报请批准
报批和提交手续的对象
-/
def requestedStep_43fe1e81f13c_8 (i : Nat) (log : Nat → String → String → List String) : Bool :=
  (log i "原条所指办理主体" "报请").contains "批准"
theorem rule_43fe1e81f13c_8 (i : Nat) (r : Nat → String → String → List String) :
    requestedStep_43fe1e81f13c_8 i r = true ↔ "批准" ∈ r i "原条所指办理主体" "报请" := by simp [requestedStep_43fe1e81f13c_8]
example : requestedStep_43fe1e81f13c_8 1 (fun i n t => if i == 1 && n == "原条所指办理主体" && t == "报请" then ["批准"] else []) = true := by decide
example : requestedStep_43fe1e81f13c_8 2 (fun i _ _ => if i == 1 then ["批准"] else []) = false := by decide
example : requestedStep_43fe1e81f13c_8 1 (fun _ _ _ => []) = false := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第五十五条（节选）　报请批准
报批和提交手续的对象
-/
def requestedStep_cd18224d19e5_55 (i : Nat) (log : Nat → String → String → List String) : Bool :=
  (log i "原条所指办理主体" "报请").contains "批准"
theorem rule_cd18224d19e5_55 (i : Nat) (r : Nat → String → String → List String) :
    requestedStep_cd18224d19e5_55 i r = true ↔ "批准" ∈ r i "原条所指办理主体" "报请" := by simp [requestedStep_cd18224d19e5_55]
example : requestedStep_cd18224d19e5_55 1 (fun i n t => if i == 1 && n == "原条所指办理主体" && t == "报请" then ["批准"] else []) = true := by decide
example : requestedStep_cd18224d19e5_55 2 (fun i _ _ => if i == 1 then ["批准"] else []) = false := by decide
example : requestedStep_cd18224d19e5_55 1 (fun _ _ _ => []) = false := by decide

end LocalLaw.Supplement
