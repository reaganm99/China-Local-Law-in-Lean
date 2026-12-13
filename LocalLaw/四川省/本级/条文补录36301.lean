import Std

/- 只检查节选明示的机构类别与层级、地点之间的关系。完整条文另核事项、管辖和例外。
   “上一级”取外部已核定的直接隶属关系，“上级”及“下级”取严格上、下级关系。
   “同级、本级”核对同一层级，机关相同与否另核。“所在地”以原文指明的地点归属为准。
   层级只用于题定地方体系。乡、县、地、省分别用 1、2、3、4 表示，县级以上包含县级。
   “各级”仅查已确认实际设置的层级。遇到相同短语重复使用时按各处的对象分别判断，
   不据此把机关与其部门、成员、工作人员或代表视为同一主体。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第十二条（节选）　县级选举委员会
组织和机构的层级门槛
-/
def inLocalRange_9dd5f7b353fc_12 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 2 ∧ known n "选举委员会" = some true)
theorem rule_9dd5f7b353fc_12 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_9dd5f7b353fc_12 n r = true ↔ 2 ≤ n ∧ n ≤ 2 ∧ r n "选举委员会" = some true := by simp [inLocalRange_9dd5f7b353fc_12]
example : inLocalRange_9dd5f7b353fc_12 2 (fun _ k => some (k == "选举委员会")) = true := by decide
example : inLocalRange_9dd5f7b353fc_12 2 (fun _ _ => some true) = true := by decide
example : inLocalRange_9dd5f7b353fc_12 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_9dd5f7b353fc_12 3 (fun _ _ => some true) = false := by decide
example : inLocalRange_9dd5f7b353fc_12 2 (fun _ _ => none) = false := by decide

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第五条（节选）　县级以上地方人民政府
组织和机构的层级门槛
-/
def inLocalRange_971ca9ff90e5_5 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "地方人民政府" = some true)
theorem rule_971ca9ff90e5_5 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_971ca9ff90e5_5 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "地方人民政府" = some true := by simp [inLocalRange_971ca9ff90e5_5]
example : inLocalRange_971ca9ff90e5_5 2 (fun _ k => some (k == "地方人民政府")) = true := by decide
example : inLocalRange_971ca9ff90e5_5 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_971ca9ff90e5_5 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_971ca9ff90e5_5 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_971ca9ff90e5_5 2 (fun _ _ => none) = false := by decide

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第十三条（节选）　县级以上地方红十字会
组织和机构的层级门槛
-/
def inLocalRange_1228c84fcc44_13 (n : Nat) (known : Nat → String → Option Bool) : Bool :=
  decide (2 ≤ n ∧ n ≤ 4 ∧ known n "地方红十字会" = some true)
theorem rule_1228c84fcc44_13 (n : Nat) (r : Nat → String → Option Bool) :
    inLocalRange_1228c84fcc44_13 n r = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ r n "地方红十字会" = some true := by simp [inLocalRange_1228c84fcc44_13]
example : inLocalRange_1228c84fcc44_13 2 (fun _ k => some (k == "地方红十字会")) = true := by decide
example : inLocalRange_1228c84fcc44_13 4 (fun _ _ => some true) = true := by decide
example : inLocalRange_1228c84fcc44_13 1 (fun _ _ => some true) = false := by decide
example : inLocalRange_1228c84fcc44_13 5 (fun _ _ => some true) = false := by decide
example : inLocalRange_1228c84fcc44_13 2 (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
