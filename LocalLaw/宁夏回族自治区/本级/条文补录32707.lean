import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第二十七条（节选）　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及有关起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。
但书及除外情形与一般规则
-/
def check_0d2d23e4876d_27 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及有关起草、修改的说明等向社会公布，征求意见" && (condition "经主任会议决定不公布的" == .no)
theorem rule_0d2d23e4876d_27 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_0d2d23e4876d_27 s f linked = true ↔ linked = true ∧ s "列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及有关起草、修改的说明等向社会公布，征求意见" = true ∧ f "经主任会议决定不公布的" = .no := by
  simp [check_0d2d23e4876d_27, and_assoc]
example : check_0d2d23e4876d_27 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_0d2d23e4876d_27 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_0d2d23e4876d_27 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_0d2d23e4876d_27 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
