import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第二十九条（节选）　知识城应当在服务业对外开放方面先行先试，鼓励和支持外商投资企业在知识城从事现代服务业并开展创新业务，但国家明确禁止的除外。
但书及除外情形与一般规则
-/
def check_49c462488d24_29 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "知识城应当在服务业对外开放方面先行先试，鼓励和支持外商投资企业在知识城从事现代服务业并开展创新业务" && (condition "国家明确禁止的" == .no)
theorem rule_49c462488d24_29 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_49c462488d24_29 s f linked = true ↔ linked = true ∧ s "知识城应当在服务业对外开放方面先行先试，鼓励和支持外商投资企业在知识城从事现代服务业并开展创新业务" = true ∧ f "国家明确禁止的" = .no := by
  simp [check_49c462488d24_29, and_assoc]
example : check_49c462488d24_29 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_49c462488d24_29 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_49c462488d24_29 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_49c462488d24_29 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第二十五条（节选）　残疾人机动轮椅车经市公安机关交通管理部门登记，车辆所有人领取非机动车登记证书、车辆号牌和行驶证后，方可上道路行驶。
明示必要前提与行为顺序
-/
def check_670724c0a563_25 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "上道路行驶" && (condition "残疾人机动轮椅车经市公安机关交通管理部门登记，车辆所有人领取非机动车登记证书、车辆号牌和行驶证后" == .yes)
theorem rule_670724c0a563_25 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_670724c0a563_25 s f linked = true ↔ linked = true ∧ s "上道路行驶" = true ∧ f "残疾人机动轮椅车经市公安机关交通管理部门登记，车辆所有人领取非机动车登记证书、车辆号牌和行驶证后" = .yes := by
  simp [check_670724c0a563_25, and_assoc]
example : check_670724c0a563_25 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_670724c0a563_25 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_670724c0a563_25 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_670724c0a563_25 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
