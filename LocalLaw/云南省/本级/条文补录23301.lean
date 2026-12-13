import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第十四条（节选）　施用过农药的农产品应当在规定的安全间隔期满后，方可采收、销售。
明示必要前提与行为顺序
-/
def check_7d44156e580f_14 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "采收、销售" && (condition "施用过农药的农产品应当在规定的安全间隔期满后" == .yes)
theorem rule_7d44156e580f_14 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_7d44156e580f_14 s f linked = true ↔ linked = true ∧ s "采收、销售" = true ∧ f "施用过农药的农产品应当在规定的安全间隔期满后" = .yes := by
  simp [check_7d44156e580f_14, and_assoc]
example : check_7d44156e580f_14 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_7d44156e580f_14 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_7d44156e580f_14 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_7d44156e580f_14 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第八条（节选）　从事土地价格评估的机构，应当持有国务院土地行政主管部门或者省土地行政主管部门颁发的土地估价资质证书，方可承担相应的土地估价工作。
明示必要前提与行为顺序
-/
def check_0b2ce50a859b_8 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "承担相应的土地估价工作" && (condition "从事土地价格评估的机构，应当持有国务院土地行政主管部门或者省土地行政主管部门颁发的土地估价资质证书" == .yes)
theorem rule_0b2ce50a859b_8 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_0b2ce50a859b_8 s f linked = true ↔ linked = true ∧ s "承担相应的土地估价工作" = true ∧ f "从事土地价格评估的机构，应当持有国务院土地行政主管部门或者省土地行政主管部门颁发的土地估价资质证书" = .yes := by
  simp [check_0b2ce50a859b_8, and_assoc]
example : check_0b2ce50a859b_8 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_0b2ce50a859b_8 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_0b2ce50a859b_8 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_0b2ce50a859b_8 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第十四条（节选）　正式候选人获得的赞成票超过出席会议的人数的半数，始得当选。
明示必要前提与行为顺序
-/
def check_ec663dc1983d_14 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "当选" && (condition "正式候选人获得的赞成票超过出席会议的人数的半数" == .yes)
theorem rule_ec663dc1983d_14 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_ec663dc1983d_14 s f linked = true ↔ linked = true ∧ s "当选" = true ∧ f "正式候选人获得的赞成票超过出席会议的人数的半数" = .yes := by
  simp [check_ec663dc1983d_14, and_assoc]
example : check_ec663dc1983d_14 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_ec663dc1983d_14 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_ec663dc1983d_14 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_ec663dc1983d_14 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
