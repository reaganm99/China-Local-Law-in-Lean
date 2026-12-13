import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第二十八条（节选）　垃圾转运站、垃圾处理场由环境卫生管理部门负责管理
明示办理主体与职责范围
-/
def subjects_37220ab34002_28 : List String := ["垃圾转运站、垃圾处理场由环境卫生管理部门"]
def check_37220ab34002_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_37220ab34002_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "垃圾转运站、垃圾处理场由环境卫生管理部门负责管理" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_37220ab34002_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_37220ab34002_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_37220ab34002_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_37220ab34002_28]
example : check_37220ab34002_28 "垃圾转运站、垃圾处理场由环境卫生管理部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_37220ab34002_28 "垃圾转运站、垃圾处理场由环境卫生管理部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_37220ab34002_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_37220ab34002_28 "垃圾转运站、垃圾处理场由环境卫生管理部门" true true true (fun _ => true) = none := by decide
example : check_37220ab34002_28 "垃圾转运站、垃圾处理场由环境卫生管理部门" false true false (fun _ => true) = none := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第三十六条（节选）　市、沿海县（市、区）人民政府应当
明示义务主体与共同条件
-/
def subjects_229fb5a4feb6_36 : List String := ["市、沿海县（市、区）人民政府"]
def check_229fb5a4feb6_36 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_229fb5a4feb6_36 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、沿海县（市、区）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_229fb5a4feb6_36 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_229fb5a4feb6_36 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_229fb5a4feb6_36 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_229fb5a4feb6_36]
example : check_229fb5a4feb6_36 "市、沿海县（市、区）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_229fb5a4feb6_36 "市、沿海县（市、区）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_229fb5a4feb6_36 "未列入" true true false (fun _ => true) = none := by decide
example : check_229fb5a4feb6_36 "市、沿海县（市、区）人民政府" true true true (fun _ => true) = none := by decide
example : check_229fb5a4feb6_36 "市、沿海县（市、区）人民政府" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
