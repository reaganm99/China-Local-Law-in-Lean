import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第八条（节选）　符合探亲条件的未婚职工，利用探亲假期前往未婚夫（妻）所在地结婚的，去的一方可享受二十天的探亲假期，路费报销按上述原则处理。
明示必要前提与行为顺序
-/
def check_fab5dfd5c1aa_8 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "享受二十天的探亲假期，路费报销按上述原则处理" && (condition "符合探亲条件的未婚职工，利用探亲假期前往未婚夫（妻）所在地结婚的，去的一" == .yes)
theorem rule_fab5dfd5c1aa_8 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_fab5dfd5c1aa_8 s f linked = true ↔ linked = true ∧ s "享受二十天的探亲假期，路费报销按上述原则处理" = true ∧ f "符合探亲条件的未婚职工，利用探亲假期前往未婚夫（妻）所在地结婚的，去的一" = .yes := by
  simp [check_fab5dfd5c1aa_8, and_assoc]
example : check_fab5dfd5c1aa_8 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_fab5dfd5c1aa_8 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_fab5dfd5c1aa_8 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_fab5dfd5c1aa_8 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第五十条（节选）　建设单位和个人取得建设工程规划许可证后，方可办理建设工程施工许可等手续。
明示必要前提与行为顺序
-/
def check_7633544400d9_50 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "办理建设工程施工许可等手续" && (condition "建设单位和个人取得建设工程规划许可证后" == .yes)
theorem rule_7633544400d9_50 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_7633544400d9_50 s f linked = true ↔ linked = true ∧ s "办理建设工程施工许可等手续" = true ∧ f "建设单位和个人取得建设工程规划许可证后" = .yes := by
  simp [check_7633544400d9_50, and_assoc]
example : check_7633544400d9_50 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_7633544400d9_50 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_7633544400d9_50 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_7633544400d9_50 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第五十二条（节选）　建设工程在开工前和建筑基础施工完成后，城乡规划主管部门应当通过向社会购买服务的方式，委托具备相应条件的单位分别进行验线，经城市、县城乡规划主管部门核发建设工程规划验线确认书后，方可开工或者继续施工。
明示必要前提与行为顺序
-/
def check_7633544400d9_52 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "开工或者继续施工" && (condition "建设工程在开工前和建筑基础施工完成后，城乡规划主管部门应当通过向社会购买服务的方式，委托具备相应条件的单位分别进行验线，经城市、县城乡规划主管部门核发建设工程规划验线确认书后" == .yes)
theorem rule_7633544400d9_52 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_7633544400d9_52 s f linked = true ↔ linked = true ∧ s "开工或者继续施工" = true ∧ f "建设工程在开工前和建筑基础施工完成后，城乡规划主管部门应当通过向社会购买服务的方式，委托具备相应条件的单位分别进行验线，经城市、县城乡规划主管部门核发建设工程规划验线确认书后" = .yes := by
  simp [check_7633544400d9_52, and_assoc]
example : check_7633544400d9_52 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_7633544400d9_52 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_7633544400d9_52 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_7633544400d9_52 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第四十五条（节选）　使用空调采暖、制冷的公共建筑，其室内空调的温度设置，夏季不得低于26摄氏度，冬季不得高于20摄氏度，但有特殊用途的除外。
但书及除外情形与一般规则
-/
def check_0962f592862f_45 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "使用空调采暖、制冷的公共建筑，其室内空调的温度设置，夏季不得低于26摄氏度，冬季不得高于20摄氏度" && (condition "有特殊用途的" == .no)
theorem rule_0962f592862f_45 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_0962f592862f_45 s f linked = true ↔ linked = true ∧ s "使用空调采暖、制冷的公共建筑，其室内空调的温度设置，夏季不得低于26摄氏度，冬季不得高于20摄氏度" = true ∧ f "有特殊用途的" = .no := by
  simp [check_0962f592862f_45, and_assoc]
example : check_0962f592862f_45 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_0962f592862f_45 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_0962f592862f_45 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_0962f592862f_45 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
