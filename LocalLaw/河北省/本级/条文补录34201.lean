import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第三条（节选）　应当全面贯彻习近平生态文明思想
明示义务的对象、行为和履行核对
-/
def requiredAct_53829ec33b70_3 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "全面贯彻" "习近平生态文明思想").map (· == true) else none
theorem rule_53829ec33b70_3 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "全面贯彻" "习近平生态文明思想" = some false) :
    requiredAct_53829ec33b70_3 i b r = some false := by simp [requiredAct_53829ec33b70_3, h, v]
example : requiredAct_53829ec33b70_3 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "全面贯彻" && o == "习近平生态文明思想" then some true else none) = some true := by decide
example : requiredAct_53829ec33b70_3 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_53829ec33b70_3 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_53829ec33b70_3 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第十一条（节选）　必须具备保障安全生产的条件
明示义务的对象、行为和履行核对
-/
def requiredAct_c27ae4528192_11 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "具备" "保障安全生产的条件").map (· == true) else none
theorem rule_c27ae4528192_11 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "具备" "保障安全生产的条件" = some false) :
    requiredAct_c27ae4528192_11 i b r = some false := by simp [requiredAct_c27ae4528192_11, h, v]
example : requiredAct_c27ae4528192_11 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "具备" && o == "保障安全生产的条件" then some true else none) = some true := by decide
example : requiredAct_c27ae4528192_11 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_c27ae4528192_11 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_c27ae4528192_11 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第三十条（节选）　应当积极配合公安部门维护社会治安
明示义务的对象、行为和履行核对
-/
def requiredAct_7b8bcce6671f_30 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "积极配合" "公安部门维护社会治安").map (· == true) else none
theorem rule_7b8bcce6671f_30 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "积极配合" "公安部门维护社会治安" = some false) :
    requiredAct_7b8bcce6671f_30 i b r = some false := by simp [requiredAct_7b8bcce6671f_30, h, v]
example : requiredAct_7b8bcce6671f_30 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "积极配合" && o == "公安部门维护社会治安" then some true else none) = some true := by decide
example : requiredAct_7b8bcce6671f_30 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_7b8bcce6671f_30 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_7b8bcce6671f_30 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第三十六条（节选）　应当纳入当地基本建设计划
明示义务的对象、行为和履行核对
-/
def requiredAct_7b8bcce6671f_36 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "纳入" "当地基本建设计划").map (· == true) else none
theorem rule_7b8bcce6671f_36 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "纳入" "当地基本建设计划" = some false) :
    requiredAct_7b8bcce6671f_36 i b r = some false := by simp [requiredAct_7b8bcce6671f_36, h, v]
example : requiredAct_7b8bcce6671f_36 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "纳入" && o == "当地基本建设计划" then some true else none) = some true := by decide
example : requiredAct_7b8bcce6671f_36 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_7b8bcce6671f_36 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_7b8bcce6671f_36 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第十五条（节选）　应当确定安全保卫机构或者人员
明示义务的对象、行为和履行核对
-/
def requiredAct_5fe9abf6c46b_15 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "确定" "安全保卫机构或者人员").map (· == true) else none
theorem rule_5fe9abf6c46b_15 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "确定" "安全保卫机构或者人员" = some false) :
    requiredAct_5fe9abf6c46b_15 i b r = some false := by simp [requiredAct_5fe9abf6c46b_15, h, v]
example : requiredAct_5fe9abf6c46b_15 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "确定" && o == "安全保卫机构或者人员" then some true else none) = some true := by decide
example : requiredAct_5fe9abf6c46b_15 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_5fe9abf6c46b_15 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_5fe9abf6c46b_15 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第二十一条（节选）　应当进行劝阻或者制止
明示义务的对象、行为和履行核对
-/
def requiredAct_ef59704e481b_21 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "进行" "劝阻或者制止").map (· == true) else none
theorem rule_ef59704e481b_21 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "进行" "劝阻或者制止" = some false) :
    requiredAct_ef59704e481b_21 i b r = some false := by simp [requiredAct_ef59704e481b_21, h, v]
example : requiredAct_ef59704e481b_21 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "进行" && o == "劝阻或者制止" then some true else none) = some true := by decide
example : requiredAct_ef59704e481b_21 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_ef59704e481b_21 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_ef59704e481b_21 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
