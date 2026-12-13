import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第三十一条（节选）　省人民代表大会举行会议时，省人民政府向大会作关于全省国民经济和社会发展计划执行情况与计划草案的报告、关于总预算草案和总预算执行情况的报告，并向大会提交国民经济和社会发展计划草案、总预算草案。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_af71b7de1f3a_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省人民代表大会举行会议时" && !excepted && (stage == 2) then some "省人民政府向大会作关于全省国民经济和社会发展计划执行情况与计划草案的报告、关于总预算草案和总预算执行情况的报告，并向大会提交国民经济和社会发展计划草案、总预算草案" else none
theorem rule_af71b7de1f3a_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_af71b7de1f3a_31 s c e stage).isSome = true ↔
    s = true ∧ c "省人民代表大会举行会议时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_af71b7de1f3a_31, and_assoc, apply_ite Option.isSome]
example : check_af71b7de1f3a_31 true (fun _ => true) false 2 = some "省人民政府向大会作关于全省国民经济和社会发展计划执行情况与计划草案的报告、关于总预算草案和总预算执行情况的报告，并向大会提交国民经济和社会发展计划草案、总预算草案" := rfl
example : check_af71b7de1f3a_31 true (fun _ => false) false 2 = none := rfl
example : check_af71b7de1f3a_31 true (fun _ => true) true 2 = none := rfl
example : check_af71b7de1f3a_31 true (fun _ => true) false 0 = none := rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第三十九条（节选）　情节严重的，责令停业整顿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_44b241a4025d_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "情节严重的" && !excepted && true then some "责令停业整顿" else none
theorem rule_44b241a4025d_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_44b241a4025d_39 s c e stage).isSome = true ↔
    s = true ∧ c "情节严重的" = true ∧ e = false := by
  simp [check_44b241a4025d_39, and_assoc, apply_ite Option.isSome]
example : check_44b241a4025d_39 true (fun _ => true) false 0 = some "责令停业整顿" := rfl
example : check_44b241a4025d_39 true (fun _ => false) false 0 = none := rfl
example : check_44b241a4025d_39 true (fun _ => true) true 0 = none := rfl
example : check_44b241a4025d_39 false (fun _ => true) false 1 = none := rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第三十条（节选）　在工资集体协商过程中，提出要约的一方撤回要约的，本次协商终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_89b834292f78_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在工资集体协商过程中，提出要约的一方撤回要约的" && !excepted && true then some "本次协商终止" else none
theorem rule_89b834292f78_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_89b834292f78_30 s c e stage).isSome = true ↔
    s = true ∧ c "在工资集体协商过程中，提出要约的一方撤回要约的" = true ∧ e = false := by
  simp [check_89b834292f78_30, and_assoc, apply_ite Option.isSome]
example : check_89b834292f78_30 true (fun _ => true) false 0 = some "本次协商终止" := rfl
example : check_89b834292f78_30 true (fun _ => false) false 0 = none := rfl
example : check_89b834292f78_30 true (fun _ => true) true 0 = none := rfl
example : check_89b834292f78_30 false (fun _ => true) false 1 = none := rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第十六条（节选）　人力资源和社会保障部门对劳动保障监察案件管辖发生争议的，报请共同的上一级人力资源和社会保障部门指定管辖。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_869b89dc5a13_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "人力资源和社会保障部门对劳动保障监察案件管辖发生争议的" && !excepted && true then some "报请共同的上一级人力资源和社会保障部门指定管辖" else none
theorem rule_869b89dc5a13_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_869b89dc5a13_16 s c e stage).isSome = true ↔
    s = true ∧ c "人力资源和社会保障部门对劳动保障监察案件管辖发生争议的" = true ∧ e = false := by
  simp [check_869b89dc5a13_16, and_assoc, apply_ite Option.isSome]
example : check_869b89dc5a13_16 true (fun _ => true) false 0 = some "报请共同的上一级人力资源和社会保障部门指定管辖" := rfl
example : check_869b89dc5a13_16 true (fun _ => false) false 0 = none := rfl
example : check_869b89dc5a13_16 true (fun _ => true) true 0 = none := rfl
example : check_869b89dc5a13_16 false (fun _ => true) false 1 = none := rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第十七条（节选）　涉嫌犯罪的，依法移送司法机关。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_869b89dc5a13_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "涉嫌犯罪的" && !excepted && true then some "依法移送司法机关" else none
theorem rule_869b89dc5a13_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_869b89dc5a13_17 s c e stage).isSome = true ↔
    s = true ∧ c "涉嫌犯罪的" = true ∧ e = false := by
  simp [check_869b89dc5a13_17, and_assoc, apply_ite Option.isSome]
example : check_869b89dc5a13_17 true (fun _ => true) false 0 = some "依法移送司法机关" := rfl
example : check_869b89dc5a13_17 true (fun _ => false) false 0 = none := rfl
example : check_869b89dc5a13_17 true (fun _ => true) true 0 = none := rfl
example : check_869b89dc5a13_17 false (fun _ => true) false 1 = none := rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第二十八条（节选）　选举委员会汇总后，将各方面推荐的代表候选人名单和候选人的基本情况在选举日的十五日以前公布，并交各该选区的选民小组讨论、协商，确定正式代表候选人名单。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_27397d0c188a_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "选举委员会汇总后" && !excepted && (stage == 3) then some "将各方面推荐的代表候选人名单和候选人的基本情况在选举日的十五日以前公布，并交各该选区的选民小组讨论、协商，确定正式代表候选人名单" else none
theorem rule_27397d0c188a_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_27397d0c188a_28 s c e stage).isSome = true ↔
    s = true ∧ c "选举委员会汇总后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_27397d0c188a_28, and_assoc, apply_ite Option.isSome]
example : check_27397d0c188a_28 true (fun _ => true) false 3 = some "将各方面推荐的代表候选人名单和候选人的基本情况在选举日的十五日以前公布，并交各该选区的选民小组讨论、协商，确定正式代表候选人名单" := rfl
example : check_27397d0c188a_28 true (fun _ => false) false 3 = none := rfl
example : check_27397d0c188a_28 true (fun _ => true) true 3 = none := rfl
example : check_27397d0c188a_28 true (fun _ => true) false 0 = none := rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第十二条（节选）　由于不可抗力或者其他正当理由耽误期限的，所延误的时间不计算在责任期限内。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4ca434741c2d_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "由于不可抗力或者其他正当理由耽误期限的" && !excepted && true then some "所延误的时间不计算在责任期限内" else none
theorem rule_4ca434741c2d_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4ca434741c2d_12 s c e stage).isSome = true ↔
    s = true ∧ c "由于不可抗力或者其他正当理由耽误期限的" = true ∧ e = false := by
  simp [check_4ca434741c2d_12, and_assoc, apply_ite Option.isSome]
example : check_4ca434741c2d_12 true (fun _ => true) false 0 = some "所延误的时间不计算在责任期限内" := rfl
example : check_4ca434741c2d_12 true (fun _ => false) false 0 = none := rfl
example : check_4ca434741c2d_12 true (fun _ => true) true 0 = none := rfl
example : check_4ca434741c2d_12 false (fun _ => true) false 1 = none := rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第三十四条（节选）　有许可证件的，并由原发证部门吊销有关许可证件。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fc4674586c53_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "有许可证件的" && !excepted && true then some "并由原发证部门吊销有关许可证件" else none
theorem rule_fc4674586c53_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fc4674586c53_34 s c e stage).isSome = true ↔
    s = true ∧ c "有许可证件的" = true ∧ e = false := by
  simp [check_fc4674586c53_34, and_assoc, apply_ite Option.isSome]
example : check_fc4674586c53_34 true (fun _ => true) false 0 = some "并由原发证部门吊销有关许可证件" := rfl
example : check_fc4674586c53_34 true (fun _ => false) false 0 = none := rfl
example : check_fc4674586c53_34 true (fun _ => true) true 0 = none := rfl
example : check_fc4674586c53_34 false (fun _ => true) false 1 = none := rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第六条（节选）　基层工会组织具备民法典规定的法人条件的，依法取得社会团体法人资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5b42be4ab311_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "基层工会组织具备民法典规定的法人条件的" && !excepted && true then some "依法取得社会团体法人资格" else none
theorem rule_5b42be4ab311_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5b42be4ab311_6 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会组织具备民法典规定的法人条件的" = true ∧ e = false := by
  simp [check_5b42be4ab311_6, and_assoc, apply_ite Option.isSome]
example : check_5b42be4ab311_6 true (fun _ => true) false 0 = some "依法取得社会团体法人资格" := rfl
example : check_5b42be4ab311_6 true (fun _ => false) false 0 = none := rfl
example : check_5b42be4ab311_6 true (fun _ => true) true 0 = none := rfl
example : check_5b42be4ab311_6 false (fun _ => true) false 1 = none := rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第七条（节选）　华侨申请回国定居的,可以在入境前由本人向中国驻外使领馆提出书面申请,也可以由本人或者经由国内亲属向拟定居地的县级以上侨务工作机构提出申请,由省人民政府负责侨务工作的机构依法核发回国定居证明。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b1fc0502039e_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "华侨申请回国定居的" && !excepted && true then some "可以在入境前由本人向中国驻外使领馆提出书面申请,也可以由本人或者经由国内亲属向拟定居地的县级以上侨务工作机构提出申请,由省人民政府负责侨务工作的机构依法核发回国定居证明" else none
theorem rule_b1fc0502039e_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b1fc0502039e_7 s c e stage).isSome = true ↔
    s = true ∧ c "华侨申请回国定居的" = true ∧ e = false := by
  simp [check_b1fc0502039e_7, and_assoc, apply_ite Option.isSome]
example : check_b1fc0502039e_7 true (fun _ => true) false 0 = some "可以在入境前由本人向中国驻外使领馆提出书面申请,也可以由本人或者经由国内亲属向拟定居地的县级以上侨务工作机构提出申请,由省人民政府负责侨务工作的机构依法核发回国定居证明" := rfl
example : check_b1fc0502039e_7 true (fun _ => false) false 0 = none := rfl
example : check_b1fc0502039e_7 true (fun _ => true) true 0 = none := rfl
example : check_b1fc0502039e_7 false (fun _ => true) false 1 = none := rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第三十条（节选）　县级以上人民政府有关行政主管部门及其工作人员在清洁生产促进工作中滥用职权、玩忽职守、徇私舞弊的，由县级以上人民政府或者有关行政主管部门责令改正;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_60933b87521f_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民政府有关行政主管部门及其工作人员在清洁生产促进工作中滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "由县级以上人民政府或者有关行政主管部门责令改正" else none
theorem rule_60933b87521f_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_60933b87521f_30 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民政府有关行政主管部门及其工作人员在清洁生产促进工作中滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_60933b87521f_30, and_assoc, apply_ite Option.isSome]
example : check_60933b87521f_30 true (fun _ => true) false 0 = some "由县级以上人民政府或者有关行政主管部门责令改正" := rfl
example : check_60933b87521f_30 true (fun _ => false) false 0 = none := rfl
example : check_60933b87521f_30 true (fun _ => true) true 0 = none := rfl
example : check_60933b87521f_30 false (fun _ => true) false 1 = none := rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第三十二条（节选）　强制隔离戒毒人员强制隔离戒毒期满、经强制隔离戒毒场所主管机关批准所外就医或者经原强制隔离戒毒决定机关提前解除强制隔离戒毒的，强制隔离戒毒场所应当通知原决定强制隔离戒毒的公安机关和实际居住地公安机关。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_796b1feae33f_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "强制隔离戒毒人员强制隔离戒毒期满、经强制隔离戒毒场所主管机关批准所外就医或者经原强制隔离戒毒决定机关提前解除强制隔离戒毒的" && !excepted && true then some "强制隔离戒毒场所应当通知原决定强制隔离戒毒的公安机关和实际居住地公安机关" else none
theorem rule_796b1feae33f_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_796b1feae33f_32 s c e stage).isSome = true ↔
    s = true ∧ c "强制隔离戒毒人员强制隔离戒毒期满、经强制隔离戒毒场所主管机关批准所外就医或者经原强制隔离戒毒决定机关提前解除强制隔离戒毒的" = true ∧ e = false := by
  simp [check_796b1feae33f_32, and_assoc, apply_ite Option.isSome]
example : check_796b1feae33f_32 true (fun _ => true) false 0 = some "强制隔离戒毒场所应当通知原决定强制隔离戒毒的公安机关和实际居住地公安机关" := rfl
example : check_796b1feae33f_32 true (fun _ => false) false 0 = none := rfl
example : check_796b1feae33f_32 true (fun _ => true) true 0 = none := rfl
example : check_796b1feae33f_32 false (fun _ => true) false 1 = none := rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第四十二条（节选）　情节严重的，责令停业整顿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_796b1feae33f_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "情节严重的" && !excepted && true then some "责令停业整顿" else none
theorem rule_796b1feae33f_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_796b1feae33f_42 s c e stage).isSome = true ↔
    s = true ∧ c "情节严重的" = true ∧ e = false := by
  simp [check_796b1feae33f_42, and_assoc, apply_ite Option.isSome]
example : check_796b1feae33f_42 true (fun _ => true) false 0 = some "责令停业整顿" := rfl
example : check_796b1feae33f_42 true (fun _ => false) false 0 = none := rfl
example : check_796b1feae33f_42 true (fun _ => true) true 0 = none := rfl
example : check_796b1feae33f_42 false (fun _ => true) false 1 = none := rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第十六条（节选）　属于登记范围内的非机动车的牌证灭失、丢失或者毁损后，非机动车所有人交验本人身份证明和车辆，到原登记机关申请补领。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bd2f37a387fe_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "属于登记范围内的非机动车的牌证灭失、丢失或者毁损后" && !excepted && (stage == 3) then some "非机动车所有人交验本人身份证明和车辆，到原登记机关申请补领" else none
theorem rule_bd2f37a387fe_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bd2f37a387fe_16 s c e stage).isSome = true ↔
    s = true ∧ c "属于登记范围内的非机动车的牌证灭失、丢失或者毁损后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_bd2f37a387fe_16, and_assoc, apply_ite Option.isSome]
example : check_bd2f37a387fe_16 true (fun _ => true) false 3 = some "非机动车所有人交验本人身份证明和车辆，到原登记机关申请补领" := rfl
example : check_bd2f37a387fe_16 true (fun _ => false) false 3 = none := rfl
example : check_bd2f37a387fe_16 true (fun _ => true) true 3 = none := rfl
example : check_bd2f37a387fe_16 true (fun _ => true) false 0 = none := rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第十一条（节选）　非物质文化遗产代表性项目因客观环境改变等原因不能活态存续的，经县级以上人民政府文化主管部门组织专家论证后报请本级人民政府批准，退出本级非物质文化遗产代表性项目名录，并向社会公布。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_026da5afed9f_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "非物质文化遗产代表性项目因客观环境改变等原因不能活态存续的" && !excepted && true then some "经县级以上人民政府文化主管部门组织专家论证后报请本级人民政府批准，退出本级非物质文化遗产代表性项目名录，并向社会公布" else none
theorem rule_026da5afed9f_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_026da5afed9f_11 s c e stage).isSome = true ↔
    s = true ∧ c "非物质文化遗产代表性项目因客观环境改变等原因不能活态存续的" = true ∧ e = false := by
  simp [check_026da5afed9f_11, and_assoc, apply_ite Option.isSome]
example : check_026da5afed9f_11 true (fun _ => true) false 0 = some "经县级以上人民政府文化主管部门组织专家论证后报请本级人民政府批准，退出本级非物质文化遗产代表性项目名录，并向社会公布" := rfl
example : check_026da5afed9f_11 true (fun _ => false) false 0 = none := rfl
example : check_026da5afed9f_11 true (fun _ => true) true 0 = none := rfl
example : check_026da5afed9f_11 false (fun _ => true) false 1 = none := rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第七条（节选）　农村居民建房应当不占或者少占林地，确需占用林地的，应当经所在地县级人民政府林业主管部门审核同意后，依法办理用地审批手续。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fd04f3864540_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "农村居民建房应当不占或者少占林地，确需占用林地的，应当经所在地县级人民政府林业主管部门审核同意后" && !excepted && (stage == 3) then some "依法办理用地审批手续" else none
theorem rule_fd04f3864540_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fd04f3864540_7 s c e stage).isSome = true ↔
    s = true ∧ c "农村居民建房应当不占或者少占林地，确需占用林地的，应当经所在地县级人民政府林业主管部门审核同意后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_fd04f3864540_7, and_assoc, apply_ite Option.isSome]
example : check_fd04f3864540_7 true (fun _ => true) false 3 = some "依法办理用地审批手续" := rfl
example : check_fd04f3864540_7 true (fun _ => false) false 3 = none := rfl
example : check_fd04f3864540_7 true (fun _ => true) true 3 = none := rfl
example : check_fd04f3864540_7 true (fun _ => true) false 0 = none := rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第八条（节选）　给农业生产经营者造成损失的，依法给予补偿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3b05063f65c1_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "给农业生产经营者造成损失的" && !excepted && true then some "依法给予补偿" else none
theorem rule_3b05063f65c1_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3b05063f65c1_8 s c e stage).isSome = true ↔
    s = true ∧ c "给农业生产经营者造成损失的" = true ∧ e = false := by
  simp [check_3b05063f65c1_8, and_assoc, apply_ite Option.isSome]
example : check_3b05063f65c1_8 true (fun _ => true) false 0 = some "依法给予补偿" := rfl
example : check_3b05063f65c1_8 true (fun _ => false) false 0 = none := rfl
example : check_3b05063f65c1_8 true (fun _ => true) true 0 = none := rfl
example : check_3b05063f65c1_8 false (fun _ => true) false 1 = none := rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第十五条（节选）　现场救护过程中，救护车以外的社会车辆运送受助人需要交通疏导的，救助人可以向执勤交警报告，执勤交警应当提供通行方便。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8d908d3a1c8b_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "现场救护过程中，救护车以外的社会车辆运送受助人需要交通疏导的" && !excepted && true then some "救助人可以向执勤交警报告，执勤交警应当提供通行方便" else none
theorem rule_8d908d3a1c8b_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8d908d3a1c8b_15 s c e stage).isSome = true ↔
    s = true ∧ c "现场救护过程中，救护车以外的社会车辆运送受助人需要交通疏导的" = true ∧ e = false := by
  simp [check_8d908d3a1c8b_15, and_assoc, apply_ite Option.isSome]
example : check_8d908d3a1c8b_15 true (fun _ => true) false 0 = some "救助人可以向执勤交警报告，执勤交警应当提供通行方便" := rfl
example : check_8d908d3a1c8b_15 true (fun _ => false) false 0 = none := rfl
example : check_8d908d3a1c8b_15 true (fun _ => true) true 0 = none := rfl
example : check_8d908d3a1c8b_15 false (fun _ => true) false 1 = none := rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第十三条（节选）　行政事业性收费项目设立所依据的规定已废止或者修改后取消收费规定的，自规定废止或者取消收费规定的决定生效之日起原收费项目、标准同时废止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0e36a742b807_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政事业性收费项目设立所依据的规定已废止或者修改后取消收费规定的" && !excepted && true then some "自规定废止或者取消收费规定的决定生效之日起原收费项目、标准同时废止" else none
theorem rule_0e36a742b807_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0e36a742b807_13 s c e stage).isSome = true ↔
    s = true ∧ c "行政事业性收费项目设立所依据的规定已废止或者修改后取消收费规定的" = true ∧ e = false := by
  simp [check_0e36a742b807_13, and_assoc, apply_ite Option.isSome]
example : check_0e36a742b807_13 true (fun _ => true) false 0 = some "自规定废止或者取消收费规定的决定生效之日起原收费项目、标准同时废止" := rfl
example : check_0e36a742b807_13 true (fun _ => false) false 0 = none := rfl
example : check_0e36a742b807_13 true (fun _ => true) true 0 = none := rfl
example : check_0e36a742b807_13 false (fun _ => true) false 1 = none := rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第十三条（节选）　用于邮政普遍服务的邮政营业场所、邮件处理场所用地符合划拨用地条件的，经县级以上人民政府批准以划拨方式取得。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_02f218506635_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用于邮政普遍服务的邮政营业场所、邮件处理场所用地符合划拨用地条件的" && !excepted && true then some "经县级以上人民政府批准以划拨方式取得" else none
theorem rule_02f218506635_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_02f218506635_13 s c e stage).isSome = true ↔
    s = true ∧ c "用于邮政普遍服务的邮政营业场所、邮件处理场所用地符合划拨用地条件的" = true ∧ e = false := by
  simp [check_02f218506635_13, and_assoc, apply_ite Option.isSome]
example : check_02f218506635_13 true (fun _ => true) false 0 = some "经县级以上人民政府批准以划拨方式取得" := rfl
example : check_02f218506635_13 true (fun _ => false) false 0 = none := rfl
example : check_02f218506635_13 true (fun _ => true) true 0 = none := rfl
example : check_02f218506635_13 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
