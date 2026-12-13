import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第三十九条（节选）　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ad2f08168a05_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会会议对地方性法规案进行第三次审议或者多次审议时" && !excepted && (stage == 2) then some "由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议" else none
theorem rule_ad2f08168a05_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ad2f08168a05_39 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会会议对地方性法规案进行第三次审议或者多次审议时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_ad2f08168a05_39, and_assoc, apply_ite Option.isSome]
example : check_ad2f08168a05_39 true (fun _ => true) false 2 = some "由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议" := rfl
example : check_ad2f08168a05_39 true (fun _ => false) false 2 = none := rfl
example : check_ad2f08168a05_39 true (fun _ => true) true 2 = none := rfl
example : check_ad2f08168a05_39 true (fun _ => true) false 0 = none := rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第三十一条（节选）　取得规划条件满一年未出让国有土地使用权的，取得的规划条件自行失效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_56aa018d56cd_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "取得规划条件满一年未出让国有土地使用权的" && !excepted && true then some "取得的规划条件自行失效" else none
theorem rule_56aa018d56cd_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_56aa018d56cd_31 s c e stage).isSome = true ↔
    s = true ∧ c "取得规划条件满一年未出让国有土地使用权的" = true ∧ e = false := by
  simp [check_56aa018d56cd_31, and_assoc, apply_ite Option.isSome]
example : check_56aa018d56cd_31 true (fun _ => true) false 0 = some "取得的规划条件自行失效" := rfl
example : check_56aa018d56cd_31 true (fun _ => false) false 0 = none := rfl
example : check_56aa018d56cd_31 true (fun _ => true) true 0 = none := rfl
example : check_56aa018d56cd_31 false (fun _ => true) false 1 = none := rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第十一条（节选）　残疾人自主创业的，在取得相关经营证照后，市、县（市、区）人民政府按照规定给予创业扶持金，免除行政事业性收费。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_dce70bc5af7f_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "残疾人自主创业的，在取得相关经营证照后" && !excepted && (stage == 3) then some "市、县（市、区）人民政府按照规定给予创业扶持金，免除行政事业性收费" else none
theorem rule_dce70bc5af7f_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_dce70bc5af7f_11 s c e stage).isSome = true ↔
    s = true ∧ c "残疾人自主创业的，在取得相关经营证照后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_dce70bc5af7f_11, and_assoc, apply_ite Option.isSome]
example : check_dce70bc5af7f_11 true (fun _ => true) false 3 = some "市、县（市、区）人民政府按照规定给予创业扶持金，免除行政事业性收费" := rfl
example : check_dce70bc5af7f_11 true (fun _ => false) false 3 = none := rfl
example : check_dce70bc5af7f_11 true (fun _ => true) true 3 = none := rfl
example : check_dce70bc5af7f_11 true (fun _ => true) false 0 = none := rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第九条（节选）　民办学校提供学历教育劳务所得的收入，符合国家税收政策规定的，享受减免税优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_21dfa473474e_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "民办学校提供学历教育劳务所得的收入，符合国家税收政策规定的" && !excepted && true then some "享受减免税优惠" else none
theorem rule_21dfa473474e_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_21dfa473474e_9 s c e stage).isSome = true ↔
    s = true ∧ c "民办学校提供学历教育劳务所得的收入，符合国家税收政策规定的" = true ∧ e = false := by
  simp [check_21dfa473474e_9, and_assoc, apply_ite Option.isSome]
example : check_21dfa473474e_9 true (fun _ => true) false 0 = some "享受减免税优惠" := rfl
example : check_21dfa473474e_9 true (fun _ => false) false 0 = none := rfl
example : check_21dfa473474e_9 true (fun _ => true) true 0 = none := rfl
example : check_21dfa473474e_9 false (fun _ => true) false 1 = none := rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第十六条（节选）　在石林风景名胜区内从事本条例第十四条、第十五条禁止范围以外的建设活动，应当经石林风景名胜区管理机构审核后，依照有关法律、法规的规定办理审批手续。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_55771e4f3040_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在石林风景名胜区内从事本条例第十四条、第十五条禁止范围以外的建设活动，应当经石林风景名胜区管理机构审核后" && !excepted && (stage == 3) then some "依照有关法律、法规的规定办理审批手续" else none
theorem rule_55771e4f3040_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_55771e4f3040_16 s c e stage).isSome = true ↔
    s = true ∧ c "在石林风景名胜区内从事本条例第十四条、第十五条禁止范围以外的建设活动，应当经石林风景名胜区管理机构审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_55771e4f3040_16, and_assoc, apply_ite Option.isSome]
example : check_55771e4f3040_16 true (fun _ => true) false 3 = some "依照有关法律、法规的规定办理审批手续" := rfl
example : check_55771e4f3040_16 true (fun _ => false) false 3 = none := rfl
example : check_55771e4f3040_16 true (fun _ => true) true 3 = none := rfl
example : check_55771e4f3040_16 true (fun _ => true) false 0 = none := rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第三十四条（节选）　企业进行节能技术改造、进口节能研发用品、购置节能专用设备、实施合同能源管理项目，符合税收优惠条件和规定的，依法享受税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_961704906fb9_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业进行节能技术改造、进口节能研发用品、购置节能专用设备、实施合同能源管理项目，符合税收优惠条件和规定的" && !excepted && true then some "依法享受税收优惠" else none
theorem rule_961704906fb9_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_961704906fb9_34 s c e stage).isSome = true ↔
    s = true ∧ c "企业进行节能技术改造、进口节能研发用品、购置节能专用设备、实施合同能源管理项目，符合税收优惠条件和规定的" = true ∧ e = false := by
  simp [check_961704906fb9_34, and_assoc, apply_ite Option.isSome]
example : check_961704906fb9_34 true (fun _ => true) false 0 = some "依法享受税收优惠" := rfl
example : check_961704906fb9_34 true (fun _ => false) false 0 = none := rfl
example : check_961704906fb9_34 true (fun _ => true) true 0 = none := rfl
example : check_961704906fb9_34 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
