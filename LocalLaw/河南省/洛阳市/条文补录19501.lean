import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第五十二条（节选）　国家工作人员利用职务上的便利或者内外勾结犯上述各条之罪的，或者贪污、受贿文物构成犯罪的，依法从重处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_12c9344db151_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家工作人员利用职务上的便利或者内外勾结犯上述各条之罪的，或者贪污、受贿文物构成犯罪的" && !excepted && true then some "依法从重处罚" else none
theorem rule_12c9344db151_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_12c9344db151_52 s c e stage).isSome = true ↔
    s = true ∧ c "国家工作人员利用职务上的便利或者内外勾结犯上述各条之罪的，或者贪污、受贿文物构成犯罪的" = true ∧ e = false := by
  simp [check_12c9344db151_52, and_assoc, apply_ite Option.isSome]
example : check_12c9344db151_52 true (fun _ => true) false 0 = some "依法从重处罚" := rfl
example : check_12c9344db151_52 true (fun _ => false) false 0 = none := rfl
example : check_12c9344db151_52 true (fun _ => true) true 0 = none := rfl
example : check_12c9344db151_52 false (fun _ => true) false 1 = none := rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第二十八条（节选）　在民宿业促进工作中改革创新、先行先试，客观上由于缺乏经验、不可抗力等因素未能实现预期目标或者出现偏差失误的，可以免予问责。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b15aa76890a7_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在民宿业促进工作中改革创新、先行先试，客观上由于缺乏经验、不可抗力等因素未能实现预期目标或者出现偏差失误的" && !excepted && true then some "可以免予问责" else none
theorem rule_b15aa76890a7_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b15aa76890a7_28 s c e stage).isSome = true ↔
    s = true ∧ c "在民宿业促进工作中改革创新、先行先试，客观上由于缺乏经验、不可抗力等因素未能实现预期目标或者出现偏差失误的" = true ∧ e = false := by
  simp [check_b15aa76890a7_28, and_assoc, apply_ite Option.isSome]
example : check_b15aa76890a7_28 true (fun _ => true) false 0 = some "可以免予问责" := rfl
example : check_b15aa76890a7_28 true (fun _ => false) false 0 = none := rfl
example : check_b15aa76890a7_28 true (fun _ => true) true 0 = none := rfl
example : check_b15aa76890a7_28 false (fun _ => true) false 1 = none := rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第三十四条（节选）　地质矿产行政主管部门及其工作人员以各种方式办矿或参与办矿牟取利益的，责令改正，由主管机关或监察机关没收其投资及违法所得，对主要负责人和直接责任人员给予行政处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5a6081d19124_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "地质矿产行政主管部门及其工作人员以各种方式办矿或参与办矿牟取利益的" && !excepted && true then some "责令改正，由主管机关或监察机关没收其投资及违法所得，对主要负责人和直接责任人员给予行政处分" else none
theorem rule_5a6081d19124_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5a6081d19124_34 s c e stage).isSome = true ↔
    s = true ∧ c "地质矿产行政主管部门及其工作人员以各种方式办矿或参与办矿牟取利益的" = true ∧ e = false := by
  simp [check_5a6081d19124_34, and_assoc, apply_ite Option.isSome]
example : check_5a6081d19124_34 true (fun _ => true) false 0 = some "责令改正，由主管机关或监察机关没收其投资及违法所得，对主要负责人和直接责任人员给予行政处分" := rfl
example : check_5a6081d19124_34 true (fun _ => false) false 0 = none := rfl
example : check_5a6081d19124_34 true (fun _ => true) true 0 = none := rfl
example : check_5a6081d19124_34 false (fun _ => true) false 1 = none := rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第十六条（节选）　登记管理机关在必要时，可会同财政、审计部门对社会团体财务进行检查或审计。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9c37f08165b3_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "登记管理机关在必要时" && !excepted && (stage == 2) then some "可会同财政、审计部门对社会团体财务进行检查或审计" else none
theorem rule_9c37f08165b3_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9c37f08165b3_16 s c e stage).isSome = true ↔
    s = true ∧ c "登记管理机关在必要时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_9c37f08165b3_16, and_assoc, apply_ite Option.isSome]
example : check_9c37f08165b3_16 true (fun _ => true) false 2 = some "可会同财政、审计部门对社会团体财务进行检查或审计" := rfl
example : check_9c37f08165b3_16 true (fun _ => false) false 2 = none := rfl
example : check_9c37f08165b3_16 true (fun _ => true) true 2 = none := rfl
example : check_9c37f08165b3_16 true (fun _ => true) false 0 = none := rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第二十一条（节选）　使用自建设施取水的单位超计划取水的，对超出部分累进收取水资源费，具体标准按国家、省有关规定执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e0e9044255aa_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "使用自建设施取水的单位超计划取水的" && !excepted && true then some "对超出部分累进收取水资源费，具体标准按国家、省有关规定执行" else none
theorem rule_e0e9044255aa_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e0e9044255aa_21 s c e stage).isSome = true ↔
    s = true ∧ c "使用自建设施取水的单位超计划取水的" = true ∧ e = false := by
  simp [check_e0e9044255aa_21, and_assoc, apply_ite Option.isSome]
example : check_e0e9044255aa_21 true (fun _ => true) false 0 = some "对超出部分累进收取水资源费，具体标准按国家、省有关规定执行" := rfl
example : check_e0e9044255aa_21 true (fun _ => false) false 0 = none := rfl
example : check_e0e9044255aa_21 true (fun _ => true) true 0 = none := rfl
example : check_e0e9044255aa_21 false (fun _ => true) false 1 = none := rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第四十条（节选）　发生交通事故，负主要责任或者全部责任一方未依法购买保险，无责任或者负次要责任一方当事人已经依法购买保险的，有权要求保险公司先行赔付，保险公司赔付后有权向责任方追偿，当事人应当予以协助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1a070ede4f66_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "发生交通事故，负主要责任或者全部责任一方未依法购买保险，无责任或者负次要责任一方当事人已经依法购买保险的" && !excepted && true then some "有权要求保险公司先行赔付，保险公司赔付后有权向责任方追偿，当事人应当予以协助" else none
theorem rule_1a070ede4f66_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1a070ede4f66_40 s c e stage).isSome = true ↔
    s = true ∧ c "发生交通事故，负主要责任或者全部责任一方未依法购买保险，无责任或者负次要责任一方当事人已经依法购买保险的" = true ∧ e = false := by
  simp [check_1a070ede4f66_40, and_assoc, apply_ite Option.isSome]
example : check_1a070ede4f66_40 true (fun _ => true) false 0 = some "有权要求保险公司先行赔付，保险公司赔付后有权向责任方追偿，当事人应当予以协助" := rfl
example : check_1a070ede4f66_40 true (fun _ => false) false 0 = none := rfl
example : check_1a070ede4f66_40 true (fun _ => true) true 0 = none := rfl
example : check_1a070ede4f66_40 false (fun _ => true) false 1 = none := rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第二十三条（节选）　热经营企业与热用户双方对供热计量数据产生争议时，均可委托法定计量检定机构进行检定。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1a591a385af0_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "热经营企业与热用户双方对供热计量数据产生争议时" && !excepted && (stage == 2) then some "均可委托法定计量检定机构进行检定" else none
theorem rule_1a591a385af0_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1a591a385af0_23 s c e stage).isSome = true ↔
    s = true ∧ c "热经营企业与热用户双方对供热计量数据产生争议时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_1a591a385af0_23, and_assoc, apply_ite Option.isSome]
example : check_1a591a385af0_23 true (fun _ => true) false 2 = some "均可委托法定计量检定机构进行检定" := rfl
example : check_1a591a385af0_23 true (fun _ => false) false 2 = none := rfl
example : check_1a591a385af0_23 true (fun _ => true) true 2 = none := rfl
example : check_1a591a385af0_23 true (fun _ => true) false 0 = none := rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第二十七条（节选）　其他人员冲击、破坏依法举行的集会、游行、示威的，依法追究法律责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_75a7336ad78d_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "其他人员冲击、破坏依法举行的集会、游行、示威的" && !excepted && true then some "依法追究法律责任" else none
theorem rule_75a7336ad78d_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_75a7336ad78d_27 s c e stage).isSome = true ↔
    s = true ∧ c "其他人员冲击、破坏依法举行的集会、游行、示威的" = true ∧ e = false := by
  simp [check_75a7336ad78d_27, and_assoc, apply_ite Option.isSome]
example : check_75a7336ad78d_27 true (fun _ => true) false 0 = some "依法追究法律责任" := rfl
example : check_75a7336ad78d_27 true (fun _ => false) false 0 = none := rfl
example : check_75a7336ad78d_27 true (fun _ => true) true 0 = none := rfl
example : check_75a7336ad78d_27 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
