import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第十三条（节选）　因表决业主共同决定事项或者选举业主委员会的需要，业主委员会、物业管理委员会可以通过所在地的街道办事处、乡镇人民政府请求不动产登记等相关部门依法协助核实房屋所有权人信息，但是能够通过其他途径核实的除外。
但书及除外情形与一般规则
-/
def check_2b7f3803d975_13 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "因表决业主共同决定事项或者选举业主委员会的需要，业主委员会、物业管理委员会可以通过所在地的街道办事处、乡镇人民政府请求不动产登记等相关部门依法协助核实房屋所有权人信息" && (condition "能够通过其他途径核实的" == .no)
theorem rule_2b7f3803d975_13 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_2b7f3803d975_13 s f linked = true ↔ linked = true ∧ s "因表决业主共同决定事项或者选举业主委员会的需要，业主委员会、物业管理委员会可以通过所在地的街道办事处、乡镇人民政府请求不动产登记等相关部门依法协助核实房屋所有权人信息" = true ∧ f "能够通过其他途径核实的" = .no := by
  simp [check_2b7f3803d975_13, and_assoc]
example : check_2b7f3803d975_13 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_2b7f3803d975_13 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_2b7f3803d975_13 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_2b7f3803d975_13 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第六十四条（节选）　地方性法规、政府规章不溯及既往，但是为了更好地保护公民、法人和其他组织的权利和利益而作的特别规定除外。
但书及除外情形与一般规则
-/
def check_5a09125f22fb_64 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "地方性法规、政府规章不溯及既往" && (condition "为了更好地保护公民、法人和其他组织的权利和利益而作的特别规定" == .no)
theorem rule_5a09125f22fb_64 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_5a09125f22fb_64 s f linked = true ↔ linked = true ∧ s "地方性法规、政府规章不溯及既往" = true ∧ f "为了更好地保护公民、法人和其他组织的权利和利益而作的特别规定" = .no := by
  simp [check_5a09125f22fb_64, and_assoc]
example : check_5a09125f22fb_64 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_5a09125f22fb_64 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_5a09125f22fb_64 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_5a09125f22fb_64 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
