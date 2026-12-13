import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第二十四条（节选）　文物收藏单位以外的公民、法人和其他组织可以通过依法继承或者接受赠与、从文物商店购买、文物拍卖企业拍卖、相互交换或者依法转让等合法方式取得文物，其收藏的文物可以依法流通，但法律、法规禁止流通的文物除外。
但书及除外情形与一般规则
-/
def check_803b2cd5f430_24 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "文物收藏单位以外的公民、法人和其他组织可以通过依法继承或者接受赠与、从文物商店购买、文物拍卖企业拍卖、相互交换或者依法转让等合法方式取得文物，其收藏的文物可以依法流通" && (condition "法律、法规禁止流通的文物" == .no)
theorem rule_803b2cd5f430_24 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_803b2cd5f430_24 s f linked = true ↔ linked = true ∧ s "文物收藏单位以外的公民、法人和其他组织可以通过依法继承或者接受赠与、从文物商店购买、文物拍卖企业拍卖、相互交换或者依法转让等合法方式取得文物，其收藏的文物可以依法流通" = true ∧ f "法律、法规禁止流通的文物" = .no := by
  simp [check_803b2cd5f430_24, and_assoc]
example : check_803b2cd5f430_24 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_803b2cd5f430_24 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_803b2cd5f430_24 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_803b2cd5f430_24 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
