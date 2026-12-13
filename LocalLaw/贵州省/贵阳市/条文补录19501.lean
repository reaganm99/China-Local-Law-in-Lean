import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第二十六条（节选）　当事人不履行调解协议或者达成调解协议后又反悔的，人民调解委员会应当告知当事人可以向人民法院起诉或者通过其他合法途径解决。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_619a5241e8c3_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当事人不履行调解协议或者达成调解协议后又反悔的" && !excepted && true then some "人民调解委员会应当告知当事人可以向人民法院起诉或者通过其他合法途径解决" else none
theorem rule_619a5241e8c3_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_619a5241e8c3_26 s c e stage).isSome = true ↔
    s = true ∧ c "当事人不履行调解协议或者达成调解协议后又反悔的" = true ∧ e = false := by
  simp [check_619a5241e8c3_26, and_assoc, apply_ite Option.isSome]
example : check_619a5241e8c3_26 true (fun _ => true) false 0 = some "人民调解委员会应当告知当事人可以向人民法院起诉或者通过其他合法途径解决" := rfl
example : check_619a5241e8c3_26 true (fun _ => false) false 0 = none := rfl
example : check_619a5241e8c3_26 true (fun _ => true) true 0 = none := rfl
example : check_619a5241e8c3_26 false (fun _ => true) false 1 = none := rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第五十七条（节选）　法制委员会、有关专门委员会、法制工作机构认为市人民政府制定的规章应当修改或者废止而制定机关不予修改或者废止的，应当向主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_01f462d4213f_57 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "法制委员会、有关专门委员会、法制工作机构认为市人民政府制定的规章应当修改或者废止而制定机关不予修改或者废止的" && !excepted && true then some "应当向主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" else none
theorem rule_01f462d4213f_57 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_01f462d4213f_57 s c e stage).isSome = true ↔
    s = true ∧ c "法制委员会、有关专门委员会、法制工作机构认为市人民政府制定的规章应当修改或者废止而制定机关不予修改或者废止的" = true ∧ e = false := by
  simp [check_01f462d4213f_57, and_assoc, apply_ite Option.isSome]
example : check_01f462d4213f_57 true (fun _ => true) false 0 = some "应当向主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" := rfl
example : check_01f462d4213f_57 true (fun _ => false) false 0 = none := rfl
example : check_01f462d4213f_57 true (fun _ => true) true 0 = none := rfl
example : check_01f462d4213f_57 false (fun _ => true) false 1 = none := rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第十七条（节选）　城市轨道交通建设工程施工对城市交通造成影响的，城市轨道交通运营单位应当拟定交通疏解方案，由市公安交通主管部门会同市交通、住房城乡建设、城市管理等主管部门审查，向社会公布后实施。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eb030e4753ed_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "城市轨道交通建设工程施工对城市交通造成影响的" && !excepted && true then some "城市轨道交通运营单位应当拟定交通疏解方案，由市公安交通主管部门会同市交通、住房城乡建设、城市管理等主管部门审查，向社会公布后实施" else none
theorem rule_eb030e4753ed_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eb030e4753ed_17 s c e stage).isSome = true ↔
    s = true ∧ c "城市轨道交通建设工程施工对城市交通造成影响的" = true ∧ e = false := by
  simp [check_eb030e4753ed_17, and_assoc, apply_ite Option.isSome]
example : check_eb030e4753ed_17 true (fun _ => true) false 0 = some "城市轨道交通运营单位应当拟定交通疏解方案，由市公安交通主管部门会同市交通、住房城乡建设、城市管理等主管部门审查，向社会公布后实施" := rfl
example : check_eb030e4753ed_17 true (fun _ => false) false 0 = none := rfl
example : check_eb030e4753ed_17 true (fun _ => true) true 0 = none := rfl
example : check_eb030e4753ed_17 false (fun _ => true) false 1 = none := rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第二十四条（节选）　使用城市道路、桥涵及附属设施设置广告牌、招贴牌的，到市政设施管理部门办理审批手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4af20b95db40_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "使用城市道路、桥涵及附属设施设置广告牌、招贴牌的" && !excepted && true then some "到市政设施管理部门办理审批手续" else none
theorem rule_4af20b95db40_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4af20b95db40_24 s c e stage).isSome = true ↔
    s = true ∧ c "使用城市道路、桥涵及附属设施设置广告牌、招贴牌的" = true ∧ e = false := by
  simp [check_4af20b95db40_24, and_assoc, apply_ite Option.isSome]
example : check_4af20b95db40_24 true (fun _ => true) false 0 = some "到市政设施管理部门办理审批手续" := rfl
example : check_4af20b95db40_24 true (fun _ => false) false 0 = none := rfl
example : check_4af20b95db40_24 true (fun _ => true) true 0 = none := rfl
example : check_4af20b95db40_24 false (fun _ => true) false 1 = none := rfl

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文节选
第十五条（节选）　志愿者家庭申请最低生活保障待遇时，因参与志愿服务受伤、致残、死亡获得的奖金、抚恤金、补助金、慰问金等不计入家庭收入。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ef55b5288561_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "志愿者家庭申请最低生活保障待遇时" && !excepted && (stage == 2) then some "因参与志愿服务受伤、致残、死亡获得的奖金、抚恤金、补助金、慰问金等不计入家庭收入" else none
theorem rule_ef55b5288561_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ef55b5288561_15 s c e stage).isSome = true ↔
    s = true ∧ c "志愿者家庭申请最低生活保障待遇时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_ef55b5288561_15, and_assoc, apply_ite Option.isSome]
example : check_ef55b5288561_15 true (fun _ => true) false 2 = some "因参与志愿服务受伤、致残、死亡获得的奖金、抚恤金、补助金、慰问金等不计入家庭收入" := rfl
example : check_ef55b5288561_15 true (fun _ => false) false 2 = none := rfl
example : check_ef55b5288561_15 true (fun _ => true) true 2 = none := rfl
example : check_ef55b5288561_15 true (fun _ => true) false 0 = none := rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第二十八条（节选）　水行政主管部门主管人员及其直接责任人员违反第八条第二款、第三第十三条第三款、第十九条的规定，对蓄水验收合格的水库不予以登记、对接到危及水库安全的报告不及时采取处理措施、不履行备案监督职责、不履行检查督促职责的，依法追究责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b13b2f2ff1ec_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "水行政主管部门主管人员及其直接责任人员违反第八条第二款、第三第十三条第三款、第十九条的规定，对蓄水验收合格的水库不予以登记、对接到危及水库安全的报告不及时采取处理措施、不履行备案监督职责、不履行检查督促职责的" && !excepted && true then some "依法追究责任" else none
theorem rule_b13b2f2ff1ec_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b13b2f2ff1ec_28 s c e stage).isSome = true ↔
    s = true ∧ c "水行政主管部门主管人员及其直接责任人员违反第八条第二款、第三第十三条第三款、第十九条的规定，对蓄水验收合格的水库不予以登记、对接到危及水库安全的报告不及时采取处理措施、不履行备案监督职责、不履行检查督促职责的" = true ∧ e = false := by
  simp [check_b13b2f2ff1ec_28, and_assoc, apply_ite Option.isSome]
example : check_b13b2f2ff1ec_28 true (fun _ => true) false 0 = some "依法追究责任" := rfl
example : check_b13b2f2ff1ec_28 true (fun _ => false) false 0 = none := rfl
example : check_b13b2f2ff1ec_28 true (fun _ => true) true 0 = none := rfl
example : check_b13b2f2ff1ec_28 false (fun _ => true) false 1 = none := rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第三十五条（节选）　社区戒毒康复人员被依法拘留、逮捕的，社区戒毒康复中止，被释放后继续接受社区戒毒康复。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_454554ce01c4_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "社区戒毒康复人员被依法拘留、逮捕的" && !excepted && true then some "社区戒毒康复中止，被释放后继续接受社区戒毒康复" else none
theorem rule_454554ce01c4_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_454554ce01c4_35 s c e stage).isSome = true ↔
    s = true ∧ c "社区戒毒康复人员被依法拘留、逮捕的" = true ∧ e = false := by
  simp [check_454554ce01c4_35, and_assoc, apply_ite Option.isSome]
example : check_454554ce01c4_35 true (fun _ => true) false 0 = some "社区戒毒康复中止，被释放后继续接受社区戒毒康复" := rfl
example : check_454554ce01c4_35 true (fun _ => false) false 0 = none := rfl
example : check_454554ce01c4_35 true (fun _ => true) true 0 = none := rfl
example : check_454554ce01c4_35 false (fun _ => true) false 1 = none := rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第二十四条（节选）　对承担本市财政性资金资助的探索性强、风险度高的科学技术研究开发项目的单位和个人，原始记录能够证明其已经履行勤勉尽责义务仍不能完成该项目的，经项目管理部门组织认定，不影响项目结题和今后申报科学技术研究项目。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8cbb6ac70293_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对承担本市财政性资金资助的探索性强、风险度高的科学技术研究开发项目的单位和个人，原始记录能够证明其已经履行勤勉尽责义务仍不能完成该项目的" && !excepted && true then some "经项目管理部门组织认定，不影响项目结题和今后申报科学技术研究项目" else none
theorem rule_8cbb6ac70293_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8cbb6ac70293_24 s c e stage).isSome = true ↔
    s = true ∧ c "对承担本市财政性资金资助的探索性强、风险度高的科学技术研究开发项目的单位和个人，原始记录能够证明其已经履行勤勉尽责义务仍不能完成该项目的" = true ∧ e = false := by
  simp [check_8cbb6ac70293_24, and_assoc, apply_ite Option.isSome]
example : check_8cbb6ac70293_24 true (fun _ => true) false 0 = some "经项目管理部门组织认定，不影响项目结题和今后申报科学技术研究项目" := rfl
example : check_8cbb6ac70293_24 true (fun _ => false) false 0 = none := rfl
example : check_8cbb6ac70293_24 true (fun _ => true) true 0 = none := rfl
example : check_8cbb6ac70293_24 false (fun _ => true) false 1 = none := rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第三十四条（节选）　利用财政性资金设立的企业、科研机构、高等学校开展科技成果转化，相关负责人已经履行勤勉尽责义务，并未牟取非法利益的，免除其在科技成果定价中因科技成果转化后续价值变化而产生的决策责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8cbb6ac70293_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "利用财政性资金设立的企业、科研机构、高等学校开展科技成果转化，相关负责人已经履行勤勉尽责义务，并未牟取非法利益的" && !excepted && true then some "免除其在科技成果定价中因科技成果转化后续价值变化而产生的决策责任" else none
theorem rule_8cbb6ac70293_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8cbb6ac70293_34 s c e stage).isSome = true ↔
    s = true ∧ c "利用财政性资金设立的企业、科研机构、高等学校开展科技成果转化，相关负责人已经履行勤勉尽责义务，并未牟取非法利益的" = true ∧ e = false := by
  simp [check_8cbb6ac70293_34, and_assoc, apply_ite Option.isSome]
example : check_8cbb6ac70293_34 true (fun _ => true) false 0 = some "免除其在科技成果定价中因科技成果转化后续价值变化而产生的决策责任" := rfl
example : check_8cbb6ac70293_34 true (fun _ => false) false 0 = none := rfl
example : check_8cbb6ac70293_34 true (fun _ => true) true 0 = none := rfl
example : check_8cbb6ac70293_34 false (fun _ => true) false 1 = none := rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第五十条（节选）　街道办事处辖区设有村民委员会的，本条例关于居民委员会和居民的规定适用于村民委员会和村民。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_84d00649208b_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "街道办事处辖区设有村民委员会的" && !excepted && true then some "本条例关于居民委员会和居民的规定适用于村民委员会和村民" else none
theorem rule_84d00649208b_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_84d00649208b_50 s c e stage).isSome = true ↔
    s = true ∧ c "街道办事处辖区设有村民委员会的" = true ∧ e = false := by
  simp [check_84d00649208b_50, and_assoc, apply_ite Option.isSome]
example : check_84d00649208b_50 true (fun _ => true) false 0 = some "本条例关于居民委员会和居民的规定适用于村民委员会和村民" := rfl
example : check_84d00649208b_50 true (fun _ => false) false 0 = none := rfl
example : check_84d00649208b_50 true (fun _ => true) true 0 = none := rfl
example : check_84d00649208b_50 false (fun _ => true) false 1 = none := rfl

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第五条（节选）　非公有制经济组织基层工会委员会，具备《中华人民共和国民法典》规定的法人条件的，经依法批准取得社会团体法人资格，其主席或者主持工作的副主席为法定代表人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ff41234132fb_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "非公有制经济组织基层工会委员会，具备《中华人民共和国民法典》规定的法人条件的" && !excepted && true then some "经依法批准取得社会团体法人资格，其主席或者主持工作的副主席为法定代表人" else none
theorem rule_ff41234132fb_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ff41234132fb_5 s c e stage).isSome = true ↔
    s = true ∧ c "非公有制经济组织基层工会委员会，具备《中华人民共和国民法典》规定的法人条件的" = true ∧ e = false := by
  simp [check_ff41234132fb_5, and_assoc, apply_ite Option.isSome]
example : check_ff41234132fb_5 true (fun _ => true) false 0 = some "经依法批准取得社会团体法人资格，其主席或者主持工作的副主席为法定代表人" := rfl
example : check_ff41234132fb_5 true (fun _ => false) false 0 = none := rfl
example : check_ff41234132fb_5 true (fun _ => true) true 0 = none := rfl
example : check_ff41234132fb_5 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
