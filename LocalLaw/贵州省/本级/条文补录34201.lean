import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第十二条（节选）　应当学习国防历史、国防常识、国防形势、国防法律法规、国家安全、公共安全等方面的基本知识
明示义务的对象、行为和履行核对
-/
def requiredAct_1cba9b5b6430_12 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "学习" "国防历史、国防常识、国防形势、国防法律法规、国家安全、公共安全等方面的基本知识").map (· == true) else none
theorem rule_1cba9b5b6430_12 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "学习" "国防历史、国防常识、国防形势、国防法律法规、国家安全、公共安全等方面的基本知识" = some false) :
    requiredAct_1cba9b5b6430_12 i b r = some false := by simp [requiredAct_1cba9b5b6430_12, h, v]
example : requiredAct_1cba9b5b6430_12 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "学习" && o == "国防历史、国防常识、国防形势、国防法律法规、国家安全、公共安全等方面的基本知识" then some true else none) = some true := by decide
example : requiredAct_1cba9b5b6430_12 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_1cba9b5b6430_12 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_1cba9b5b6430_12 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第二十条（节选）　应当严格遵守有关规定
明示义务的对象、行为和履行核对
-/
def requiredAct_1cba9b5b6430_20 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "严格遵守" "有关规定").map (· == true) else none
theorem rule_1cba9b5b6430_20 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "严格遵守" "有关规定" = some false) :
    requiredAct_1cba9b5b6430_20 i b r = some false := by simp [requiredAct_1cba9b5b6430_20, h, v]
example : requiredAct_1cba9b5b6430_20 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "严格遵守" && o == "有关规定" then some true else none) = some true := by decide
example : requiredAct_1cba9b5b6430_20 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_1cba9b5b6430_20 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_1cba9b5b6430_20 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第三条（节选）　应当坚持中国共产党的领导
明示义务的对象、行为和履行核对
-/
def requiredAct_c6be35123998_3 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "坚持" "中国共产党的领导").map (· == true) else none
theorem rule_c6be35123998_3 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "坚持" "中国共产党的领导" = some false) :
    requiredAct_c6be35123998_3 i b r = some false := by simp [requiredAct_c6be35123998_3, h, v]
example : requiredAct_c6be35123998_3 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "坚持" && o == "中国共产党的领导" then some true else none) = some true := by decide
example : requiredAct_c6be35123998_3 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_c6be35123998_3 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_c6be35123998_3 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第二十七条（节选）　应当采取冷冻或者冷藏等必要措施予以储存
明示义务的对象、行为和履行核对
-/
def requiredAct_a05095de9da9_27 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "采取" "冷冻或者冷藏等必要措施予以储存").map (· == true) else none
theorem rule_a05095de9da9_27 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "采取" "冷冻或者冷藏等必要措施予以储存" = some false) :
    requiredAct_a05095de9da9_27 i b r = some false := by simp [requiredAct_a05095de9da9_27, h, v]
example : requiredAct_a05095de9da9_27 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "采取" && o == "冷冻或者冷藏等必要措施予以储存" then some true else none) = some true := by decide
example : requiredAct_a05095de9da9_27 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_a05095de9da9_27 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_a05095de9da9_27 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第二十一条（节选）　应当按照规定配备精神科执业医师、护士
明示义务的对象、行为和履行核对
-/
def requiredAct_5022c4c628c6_21 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "按照规定配备" "精神科执业医师、护士").map (· == true) else none
theorem rule_5022c4c628c6_21 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "按照规定配备" "精神科执业医师、护士" = some false) :
    requiredAct_5022c4c628c6_21 i b r = some false := by simp [requiredAct_5022c4c628c6_21, h, v]
example : requiredAct_5022c4c628c6_21 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "按照规定配备" && o == "精神科执业医师、护士" then some true else none) = some true := by decide
example : requiredAct_5022c4c628c6_21 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_5022c4c628c6_21 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_5022c4c628c6_21 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第五十九条（节选）　应当通过互联网、新闻媒体、手机短信、邮寄等方式及时告知
明示义务的对象、行为和履行核对
-/
def requiredAct_38af5d638033_59 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "通过" "互联网、新闻媒体、手机短信、邮寄等方式及时告知").map (· == true) else none
theorem rule_38af5d638033_59 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "通过" "互联网、新闻媒体、手机短信、邮寄等方式及时告知" = some false) :
    requiredAct_38af5d638033_59 i b r = some false := by simp [requiredAct_38af5d638033_59, h, v]
example : requiredAct_38af5d638033_59 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "通过" && o == "互联网、新闻媒体、手机短信、邮寄等方式及时告知" then some true else none) = some true := by decide
example : requiredAct_38af5d638033_59 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_38af5d638033_59 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_38af5d638033_59 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
