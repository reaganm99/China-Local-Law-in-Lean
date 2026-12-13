import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第八十条（节选）　在营商环境改革创新、先行先试工作中出现失误或者偏差，符合规定条件且勤勉尽责、未牟取私利的，对有关单位和个人依法予以免责或者减轻责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fdb5285a6d90_80 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在营商环境改革创新、先行先试工作中出现失误或者偏差，符合规定条件且勤勉尽责、未牟取私利的" && !excepted && true then some "对有关单位和个人依法予以免责或者减轻责任" else none
theorem rule_fdb5285a6d90_80 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fdb5285a6d90_80 s c e stage).isSome = true ↔
    s = true ∧ c "在营商环境改革创新、先行先试工作中出现失误或者偏差，符合规定条件且勤勉尽责、未牟取私利的" = true ∧ e = false := by
  simp [check_fdb5285a6d90_80, and_assoc, apply_ite Option.isSome]
example : check_fdb5285a6d90_80 true (fun _ => true) false 0 = some "对有关单位和个人依法予以免责或者减轻责任" := rfl
example : check_fdb5285a6d90_80 true (fun _ => false) false 0 = none := rfl
example : check_fdb5285a6d90_80 true (fun _ => true) true 0 = none := rfl
example : check_fdb5285a6d90_80 false (fun _ => true) false 1 = none := rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第四十条（节选）　常务委员会一般在地方性法规审议通过的两个月前，将法规草案及有关资料送江苏省人民代表大会常务委员会征求意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_277a9dd402aa_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会一般在地方性法规审议通过的两个月前" && !excepted && (stage == 1) then some "将法规草案及有关资料送江苏省人民代表大会常务委员会征求意见" else none
theorem rule_277a9dd402aa_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_277a9dd402aa_40 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会一般在地方性法规审议通过的两个月前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_277a9dd402aa_40, and_assoc, apply_ite Option.isSome]
example : check_277a9dd402aa_40 true (fun _ => true) false 1 = some "将法规草案及有关资料送江苏省人民代表大会常务委员会征求意见" := rfl
example : check_277a9dd402aa_40 true (fun _ => false) false 1 = none := rfl
example : check_277a9dd402aa_40 true (fun _ => true) true 1 = none := rfl
example : check_277a9dd402aa_40 true (fun _ => true) false 0 = none := rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第三十四条（节选）　献血者献血量达到八百毫升以上的，终身享受免费用血；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9dd445fd9ce9_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "献血者献血量达到八百毫升以上的" && !excepted && true then some "终身享受免费用血" else none
theorem rule_9dd445fd9ce9_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9dd445fd9ce9_34 s c e stage).isSome = true ↔
    s = true ∧ c "献血者献血量达到八百毫升以上的" = true ∧ e = false := by
  simp [check_9dd445fd9ce9_34, and_assoc, apply_ite Option.isSome]
example : check_9dd445fd9ce9_34 true (fun _ => true) false 0 = some "终身享受免费用血" := rfl
example : check_9dd445fd9ce9_34 true (fun _ => false) false 0 = none := rfl
example : check_9dd445fd9ce9_34 true (fun _ => true) true 0 = none := rfl
example : check_9dd445fd9ce9_34 false (fun _ => true) false 1 = none := rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第二十七条（节选）　社区戒毒人员被依法收监执行刑罚、采取强制性教育措施的，社区戒毒终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_53e35a4c877b_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "社区戒毒人员被依法收监执行刑罚、采取强制性教育措施的" && !excepted && true then some "社区戒毒终止" else none
theorem rule_53e35a4c877b_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_53e35a4c877b_27 s c e stage).isSome = true ↔
    s = true ∧ c "社区戒毒人员被依法收监执行刑罚、采取强制性教育措施的" = true ∧ e = false := by
  simp [check_53e35a4c877b_27, and_assoc, apply_ite Option.isSome]
example : check_53e35a4c877b_27 true (fun _ => true) false 0 = some "社区戒毒终止" := rfl
example : check_53e35a4c877b_27 true (fun _ => false) false 0 = none := rfl
example : check_53e35a4c877b_27 true (fun _ => true) true 0 = none := rfl
example : check_53e35a4c877b_27 false (fun _ => true) false 1 = none := rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第六十八条（节选）　对在科技体制改革和科技创新工作中出现的偏差失误，符合规定条件且勤勉尽责、未谋私利的，对有关单位和个人依法予以免责或者减轻责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_89eadd110cc4_68 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对在科技体制改革和科技创新工作中出现的偏差失误，符合规定条件且勤勉尽责、未谋私利的" && !excepted && true then some "对有关单位和个人依法予以免责或者减轻责任" else none
theorem rule_89eadd110cc4_68 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_89eadd110cc4_68 s c e stage).isSome = true ↔
    s = true ∧ c "对在科技体制改革和科技创新工作中出现的偏差失误，符合规定条件且勤勉尽责、未谋私利的" = true ∧ e = false := by
  simp [check_89eadd110cc4_68, and_assoc, apply_ite Option.isSome]
example : check_89eadd110cc4_68 true (fun _ => true) false 0 = some "对有关单位和个人依法予以免责或者减轻责任" := rfl
example : check_89eadd110cc4_68 true (fun _ => false) false 0 = none := rfl
example : check_89eadd110cc4_68 true (fun _ => true) true 0 = none := rfl
example : check_89eadd110cc4_68 false (fun _ => true) false 1 = none := rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第六十九条（节选）　对承担财政性资金资助的探索性强、风险度高的科学技术研究开发项目的承担单位和个人，原始资料能够证明其已经履行勤勉尽责义务仍不能完成该项目的，经项目管理部门组织认定，不影响项目结题和今后申报科学技术研究项目。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_89eadd110cc4_69 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对承担财政性资金资助的探索性强、风险度高的科学技术研究开发项目的承担单位和个人，原始资料能够证明其已经履行勤勉尽责义务仍不能完成该项目的" && !excepted && true then some "经项目管理部门组织认定，不影响项目结题和今后申报科学技术研究项目" else none
theorem rule_89eadd110cc4_69 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_89eadd110cc4_69 s c e stage).isSome = true ↔
    s = true ∧ c "对承担财政性资金资助的探索性强、风险度高的科学技术研究开发项目的承担单位和个人，原始资料能够证明其已经履行勤勉尽责义务仍不能完成该项目的" = true ∧ e = false := by
  simp [check_89eadd110cc4_69, and_assoc, apply_ite Option.isSome]
example : check_89eadd110cc4_69 true (fun _ => true) false 0 = some "经项目管理部门组织认定，不影响项目结题和今后申报科学技术研究项目" := rfl
example : check_89eadd110cc4_69 true (fun _ => false) false 0 = none := rfl
example : check_89eadd110cc4_69 true (fun _ => true) true 0 = none := rfl
example : check_89eadd110cc4_69 false (fun _ => true) false 1 = none := rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第三十条（节选）　接受职业学校教育，达到相应学业要求，经学校考核合格的，取得相应的学业证书。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1b9d89d6a25f_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "接受职业学校教育，达到相应学业要求，经学校考核合格的" && !excepted && true then some "取得相应的学业证书" else none
theorem rule_1b9d89d6a25f_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1b9d89d6a25f_30 s c e stage).isSome = true ↔
    s = true ∧ c "接受职业学校教育，达到相应学业要求，经学校考核合格的" = true ∧ e = false := by
  simp [check_1b9d89d6a25f_30, and_assoc, apply_ite Option.isSome]
example : check_1b9d89d6a25f_30 true (fun _ => true) false 0 = some "取得相应的学业证书" := rfl
example : check_1b9d89d6a25f_30 true (fun _ => false) false 0 = none := rfl
example : check_1b9d89d6a25f_30 true (fun _ => true) true 0 = none := rfl
example : check_1b9d89d6a25f_30 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
