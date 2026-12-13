import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第十条（节选）　应当报经原批准机关同意
明示义务的对象、行为和履行核对
-/
def requiredAct_233cc09763ac_10 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "报经" "原批准机关同意").map (· == true) else none
theorem rule_233cc09763ac_10 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "报经" "原批准机关同意" = some false) :
    requiredAct_233cc09763ac_10 i b r = some false := by simp [requiredAct_233cc09763ac_10, h, v]
example : requiredAct_233cc09763ac_10 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "报经" && o == "原批准机关同意" then some true else none) = some true := by decide
example : requiredAct_233cc09763ac_10 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_233cc09763ac_10 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_233cc09763ac_10 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第十七条（节选）　应当采取相应措施后方可建设
明示义务的对象、行为和履行核对
-/
def requiredAct_233cc09763ac_17 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "采取" "相应措施后方可建设").map (· == true) else none
theorem rule_233cc09763ac_17 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "采取" "相应措施后方可建设" = some false) :
    requiredAct_233cc09763ac_17 i b r = some false := by simp [requiredAct_233cc09763ac_17, h, v]
example : requiredAct_233cc09763ac_17 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "采取" && o == "相应措施后方可建设" then some true else none) = some true := by decide
example : requiredAct_233cc09763ac_17 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_233cc09763ac_17 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_233cc09763ac_17 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第三十一条（节选）　应当加强行业自律
明示义务的对象、行为和履行核对
-/
def requiredAct_51829f9577e9_31 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "加强" "行业自律").map (· == true) else none
theorem rule_51829f9577e9_31 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "加强" "行业自律" = some false) :
    requiredAct_51829f9577e9_31 i b r = some false := by simp [requiredAct_51829f9577e9_31, h, v]
example : requiredAct_51829f9577e9_31 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "加强" && o == "行业自律" then some true else none) = some true := by decide
example : requiredAct_51829f9577e9_31 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_51829f9577e9_31 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_51829f9577e9_31 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
