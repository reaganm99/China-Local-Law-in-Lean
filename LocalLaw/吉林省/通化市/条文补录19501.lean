import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第三十八条（节选）　常务委员会组成人员通过网络视频方式出席会议的，采用举手方式或者其他方式表决。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f389d2a4726d_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "常务委员会组成人员通过网络视频方式出席会议的" && !excepted && true then some "采用举手方式或者其他方式表决" else none
theorem rule_f389d2a4726d_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f389d2a4726d_38 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会组成人员通过网络视频方式出席会议的" = true ∧ e = false := by
  simp [check_f389d2a4726d_38, and_assoc, apply_ite Option.isSome]
example : check_f389d2a4726d_38 true (fun _ => true) false 0 = some "采用举手方式或者其他方式表决" := rfl
example : check_f389d2a4726d_38 true (fun _ => false) false 0 = none := rfl
example : check_f389d2a4726d_38 true (fun _ => true) true 0 = none := rfl
example : check_f389d2a4726d_38 false (fun _ => true) false 1 = none := rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第三十七条（节选）　生态环境主管部门或者其他依法行使监督管理权的部门，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未履行职责行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b376b9c9558a_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "生态环境主管部门或者其他依法行使监督管理权的部门，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未履行职责行为的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法给予处分" else none
theorem rule_b376b9c9558a_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b376b9c9558a_37 s c e stage).isSome = true ↔
    s = true ∧ c "生态环境主管部门或者其他依法行使监督管理权的部门，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未履行职责行为的" = true ∧ e = false := by
  simp [check_b376b9c9558a_37, and_assoc, apply_ite Option.isSome]
example : check_b376b9c9558a_37 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法给予处分" := rfl
example : check_b376b9c9558a_37 true (fun _ => false) false 0 = none := rfl
example : check_b376b9c9558a_37 true (fun _ => true) true 0 = none := rfl
example : check_b376b9c9558a_37 false (fun _ => true) false 1 = none := rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第三十五条（节选）　被征收人为城乡低保对象或者特困人员，选择产权调换的，需由被征收人提供最低生活保障或者特困供养证明，经房屋征收部门核对确认后，安置多层住宅楼房45平方米内或者安置高层住宅楼房50平方米内不结算差价。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bd5c2bb2fe08_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "被征收人为城乡低保对象或者特困人员，选择产权调换的，需由被征收人提供最低生活保障或者特困供养证明，经房屋征收部门核对确认后" && !excepted && (stage == 3) then some "安置多层住宅楼房45平方米内或者安置高层住宅楼房50平方米内不结算差价" else none
theorem rule_bd5c2bb2fe08_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bd5c2bb2fe08_35 s c e stage).isSome = true ↔
    s = true ∧ c "被征收人为城乡低保对象或者特困人员，选择产权调换的，需由被征收人提供最低生活保障或者特困供养证明，经房屋征收部门核对确认后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_bd5c2bb2fe08_35, and_assoc, apply_ite Option.isSome]
example : check_bd5c2bb2fe08_35 true (fun _ => true) false 3 = some "安置多层住宅楼房45平方米内或者安置高层住宅楼房50平方米内不结算差价" := rfl
example : check_bd5c2bb2fe08_35 true (fun _ => false) false 3 = none := rfl
example : check_bd5c2bb2fe08_35 true (fun _ => true) true 3 = none := rfl
example : check_bd5c2bb2fe08_35 true (fun _ => true) false 0 = none := rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第五十一条（节选）　对正在搭建的违法建筑，执法部门应当场责令当事人暂停施工，依照有关法律、法规进行调查取证后，以书面形式责令当事人停止建设、自行拆除；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b6e1b55a61ba_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "对正在搭建的违法建筑，执法部门应当场责令当事人暂停施工，依照有关法律、法规进行调查取证后" && !excepted && (stage == 3) then some "以书面形式责令当事人停止建设、自行拆除" else none
theorem rule_b6e1b55a61ba_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b6e1b55a61ba_51 s c e stage).isSome = true ↔
    s = true ∧ c "对正在搭建的违法建筑，执法部门应当场责令当事人暂停施工，依照有关法律、法规进行调查取证后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_b6e1b55a61ba_51, and_assoc, apply_ite Option.isSome]
example : check_b6e1b55a61ba_51 true (fun _ => true) false 3 = some "以书面形式责令当事人停止建设、自行拆除" := rfl
example : check_b6e1b55a61ba_51 true (fun _ => false) false 3 = none := rfl
example : check_b6e1b55a61ba_51 true (fun _ => true) true 3 = none := rfl
example : check_b6e1b55a61ba_51 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
