import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第四十六条（节选）　法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，交法制委员会或者有关的专门委员会进一步研究提出审议意见后，由主任会议决定再次提请常务委员会审议或者搁置审议。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_97292c2c5e99_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，交法制委员会或者有关的专门委员会进一步研究提出审议意见后" && !excepted && (stage == 3) then some "由主任会议决定再次提请常务委员会审议或者搁置审议" else none
theorem rule_97292c2c5e99_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_97292c2c5e99_46 s c e stage).isSome = true ↔
    s = true ∧ c "法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，交法制委员会或者有关的专门委员会进一步研究提出审议意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_97292c2c5e99_46, and_assoc, apply_ite Option.isSome]
example : check_97292c2c5e99_46 true (fun _ => true) false 3 = some "由主任会议决定再次提请常务委员会审议或者搁置审议" := rfl
example : check_97292c2c5e99_46 true (fun _ => false) false 3 = none := rfl
example : check_97292c2c5e99_46 true (fun _ => true) true 3 = none := rfl
example : check_97292c2c5e99_46 true (fun _ => true) false 0 = none := rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第六十六条（节选）　市人民代表大会常务委员会各工作机构和市人民政府各有关机关，应当按照各自的职责范围分别对有关地方性法规进行经常性的清理，发现地方性法规内容与法律、行政法规、省相关地方性法规规定不一致、与现实情况不适应或者与本市所制定其他地方性法规规定不协调的，应当按照本条例有关规定的程序及时提出修改、暂停施行或者废止的意见，由法制工作委员会汇总，报经常务委员会主任会议同意，列入年度立法计划。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_97292c2c5e99_66 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会常务委员会各工作机构和市人民政府各有关机关，应当按照各自的职责范围分别对有关地方性法规进行经常性的清理，发现地方性法规内容与法律、行政法规、省相关地方性法规规定不一致、与现实情况不适应或者与本市所制定其他地方性法规规定不协调的" && !excepted && true then some "应当按照本条例有关规定的程序及时提出修改、暂停施行或者废止的意见，由法制工作委员会汇总，报经常务委员会主任会议同意，列入年度立法计划" else none
theorem rule_97292c2c5e99_66 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_97292c2c5e99_66 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会常务委员会各工作机构和市人民政府各有关机关，应当按照各自的职责范围分别对有关地方性法规进行经常性的清理，发现地方性法规内容与法律、行政法规、省相关地方性法规规定不一致、与现实情况不适应或者与本市所制定其他地方性法规规定不协调的" = true ∧ e = false := by
  simp [check_97292c2c5e99_66, and_assoc, apply_ite Option.isSome]
example : check_97292c2c5e99_66 true (fun _ => true) false 0 = some "应当按照本条例有关规定的程序及时提出修改、暂停施行或者废止的意见，由法制工作委员会汇总，报经常务委员会主任会议同意，列入年度立法计划" := rfl
example : check_97292c2c5e99_66 true (fun _ => false) false 0 = none := rfl
example : check_97292c2c5e99_66 true (fun _ => true) true 0 = none := rfl
example : check_97292c2c5e99_66 false (fun _ => true) false 1 = none := rfl

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文节选
第十二条（节选）　任何单位和个人违反本规定并受到行政处罚的，相关信息依法向社会公开。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5e5745a157e6_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "任何单位和个人违反本规定并受到行政处罚的" && !excepted && true then some "相关信息依法向社会公开" else none
theorem rule_5e5745a157e6_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5e5745a157e6_12 s c e stage).isSome = true ↔
    s = true ∧ c "任何单位和个人违反本规定并受到行政处罚的" = true ∧ e = false := by
  simp [check_5e5745a157e6_12, and_assoc, apply_ite Option.isSome]
example : check_5e5745a157e6_12 true (fun _ => true) false 0 = some "相关信息依法向社会公开" := rfl
example : check_5e5745a157e6_12 true (fun _ => false) false 0 = none := rfl
example : check_5e5745a157e6_12 true (fun _ => true) true 0 = none := rfl
example : check_5e5745a157e6_12 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
