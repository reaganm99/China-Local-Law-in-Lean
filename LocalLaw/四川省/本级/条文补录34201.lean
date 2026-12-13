import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第二十七条（节选）　应当依法办理人工繁育备案
明示义务的对象、行为和履行核对
-/
def requiredAct_03e2e02345c9_27 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "依法办理" "人工繁育备案").map (· == true) else none
theorem rule_03e2e02345c9_27 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "依法办理" "人工繁育备案" = some false) :
    requiredAct_03e2e02345c9_27 i b r = some false := by simp [requiredAct_03e2e02345c9_27, h, v]
example : requiredAct_03e2e02345c9_27 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "依法办理" && o == "人工繁育备案" then some true else none) = some true := by decide
example : requiredAct_03e2e02345c9_27 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_03e2e02345c9_27 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_03e2e02345c9_27 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第十六条（节选）　应当依法取得批准
明示义务的对象、行为和履行核对
-/
def requiredAct_510d09dfe268_16 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "依法取得" "批准").map (· == true) else none
theorem rule_510d09dfe268_16 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "依法取得" "批准" = some false) :
    requiredAct_510d09dfe268_16 i b r = some false := by simp [requiredAct_510d09dfe268_16, h, v]
example : requiredAct_510d09dfe268_16 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "依法取得" && o == "批准" then some true else none) = some true := by decide
example : requiredAct_510d09dfe268_16 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_510d09dfe268_16 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_510d09dfe268_16 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第二十八条（节选）　应当按照规定进行质量检验
明示义务的对象、行为和履行核对
-/
def requiredAct_269e820c5cf3_28 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "按照规定进行" "质量检验").map (· == true) else none
theorem rule_269e820c5cf3_28 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "按照规定进行" "质量检验" = some false) :
    requiredAct_269e820c5cf3_28 i b r = some false := by simp [requiredAct_269e820c5cf3_28, h, v]
example : requiredAct_269e820c5cf3_28 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "按照规定进行" && o == "质量检验" then some true else none) = some true := by decide
example : requiredAct_269e820c5cf3_28 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_269e820c5cf3_28 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_269e820c5cf3_28 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第三条（节选）　应当坚持国家利益至上
明示义务的对象、行为和履行核对
-/
def requiredAct_32913db28e93_3 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "坚持" "国家利益至上").map (· == true) else none
theorem rule_32913db28e93_3 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "坚持" "国家利益至上" = some false) :
    requiredAct_32913db28e93_3 i b r = some false := by simp [requiredAct_32913db28e93_3, h, v]
example : requiredAct_32913db28e93_3 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "坚持" && o == "国家利益至上" then some true else none) = some true := by decide
example : requiredAct_32913db28e93_3 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_32913db28e93_3 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_32913db28e93_3 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第二十六条（节选）　必须严格进行除害处理
明示义务的对象、行为和履行核对
-/
def requiredAct_e3255757ff90_26 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "严格进行" "除害处理").map (· == true) else none
theorem rule_e3255757ff90_26 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "严格进行" "除害处理" = some false) :
    requiredAct_e3255757ff90_26 i b r = some false := by simp [requiredAct_e3255757ff90_26, h, v]
example : requiredAct_e3255757ff90_26 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "严格进行" && o == "除害处理" then some true else none) = some true := by decide
example : requiredAct_e3255757ff90_26 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e3255757ff90_26 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e3255757ff90_26 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第五十三条（节选）　应当服从抗震救灾指挥机构的统一部署
明示义务的对象、行为和履行核对
-/
def requiredAct_e6dde9287e30_53 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "服从" "抗震救灾指挥机构的统一部署").map (· == true) else none
theorem rule_e6dde9287e30_53 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "服从" "抗震救灾指挥机构的统一部署" = some false) :
    requiredAct_e6dde9287e30_53 i b r = some false := by simp [requiredAct_e6dde9287e30_53, h, v]
example : requiredAct_e6dde9287e30_53 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "服从" && o == "抗震救灾指挥机构的统一部署" then some true else none) = some true := by decide
example : requiredAct_e6dde9287e30_53 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e6dde9287e30_53 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e6dde9287e30_53 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第十八条（节选）　应当履行职责
明示义务的对象、行为和履行核对
-/
def requiredAct_88b13df21348_18 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "履行" "职责").map (· == true) else none
theorem rule_88b13df21348_18 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "履行" "职责" = some false) :
    requiredAct_88b13df21348_18 i b r = some false := by simp [requiredAct_88b13df21348_18, h, v]
example : requiredAct_88b13df21348_18 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "履行" && o == "职责" then some true else none) = some true := by decide
example : requiredAct_88b13df21348_18 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_88b13df21348_18 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_88b13df21348_18 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
