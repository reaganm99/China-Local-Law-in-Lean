import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第三十四条（节选）　应当通过部分开放、预约限流、线上服务等方式
明示义务的对象、行为和履行核对
-/
def requiredAct_31c23086a215_34 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "通过" "部分开放、预约限流、线上服务等方式").map (· == true) else none
theorem rule_31c23086a215_34 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "通过" "部分开放、预约限流、线上服务等方式" = some false) :
    requiredAct_31c23086a215_34 i b r = some false := by simp [requiredAct_31c23086a215_34, h, v]
example : requiredAct_31c23086a215_34 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "通过" && o == "部分开放、预约限流、线上服务等方式" then some true else none) = some true := by decide
example : requiredAct_31c23086a215_34 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_31c23086a215_34 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_31c23086a215_34 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第三十三条（节选）　应当承担相应的责任
明示义务的对象、行为和履行核对
-/
def requiredAct_296239ff5565_33 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "承担" "相应的责任").map (· == true) else none
theorem rule_296239ff5565_33 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "承担" "相应的责任" = some false) :
    requiredAct_296239ff5565_33 i b r = some false := by simp [requiredAct_296239ff5565_33, h, v]
example : requiredAct_296239ff5565_33 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "承担" && o == "相应的责任" then some true else none) = some true := by decide
example : requiredAct_296239ff5565_33 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_296239ff5565_33 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_296239ff5565_33 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第十七条（节选）　应当采取多种形式培训从事国防教育的教员
明示义务的对象、行为和履行核对
-/
def requiredAct_53433dbe71d5_17 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "采取" "多种形式培训从事国防教育的教员").map (· == true) else none
theorem rule_53433dbe71d5_17 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "采取" "多种形式培训从事国防教育的教员" = some false) :
    requiredAct_53433dbe71d5_17 i b r = some false := by simp [requiredAct_53433dbe71d5_17, h, v]
example : requiredAct_53433dbe71d5_17 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "采取" && o == "多种形式培训从事国防教育的教员" then some true else none) = some true := by decide
example : requiredAct_53433dbe71d5_17 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_53433dbe71d5_17 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_53433dbe71d5_17 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第十九条（节选）　应当符合国家设计规范标准要求
明示义务的对象、行为和履行核对
-/
def requiredAct_ce80f8961a30_19 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "符合" "国家设计规范标准要求").map (· == true) else none
theorem rule_ce80f8961a30_19 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "符合" "国家设计规范标准要求" = some false) :
    requiredAct_ce80f8961a30_19 i b r = some false := by simp [requiredAct_ce80f8961a30_19, h, v]
example : requiredAct_ce80f8961a30_19 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "符合" && o == "国家设计规范标准要求" then some true else none) = some true := by decide
example : requiredAct_ce80f8961a30_19 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_ce80f8961a30_19 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_ce80f8961a30_19 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第十三条（节选）　应当依法取得安全生产许可证
明示义务的对象、行为和履行核对
-/
def requiredAct_f852ae56985f_13 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "依法取得" "安全生产许可证").map (· == true) else none
theorem rule_f852ae56985f_13 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "依法取得" "安全生产许可证" = some false) :
    requiredAct_f852ae56985f_13 i b r = some false := by simp [requiredAct_f852ae56985f_13, h, v]
example : requiredAct_f852ae56985f_13 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "依法取得" && o == "安全生产许可证" then some true else none) = some true := by decide
example : requiredAct_f852ae56985f_13 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_f852ae56985f_13 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_f852ae56985f_13 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第五十三条（节选）　应当建立微型消防站
明示义务的对象、行为和履行核对
-/
def requiredAct_a2e0db76f97d_53 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "建立" "微型消防站").map (· == true) else none
theorem rule_a2e0db76f97d_53 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "建立" "微型消防站" = some false) :
    requiredAct_a2e0db76f97d_53 i b r = some false := by simp [requiredAct_a2e0db76f97d_53, h, v]
example : requiredAct_a2e0db76f97d_53 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "建立" && o == "微型消防站" then some true else none) = some true := by decide
example : requiredAct_a2e0db76f97d_53 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_a2e0db76f97d_53 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_a2e0db76f97d_53 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
