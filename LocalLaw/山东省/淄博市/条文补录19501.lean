import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第十五条（节选）　专利权转让合同、专利申请权转让合同、专利实施许可合同经依法认定登记的，当事人享受国家、省有关技术交易的税收优惠政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c70014a067ec_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "专利权转让合同、专利申请权转让合同、专利实施许可合同经依法认定登记的" && !excepted && true then some "当事人享受国家、省有关技术交易的税收优惠政策" else none
theorem rule_c70014a067ec_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c70014a067ec_15 s c e stage).isSome = true ↔
    s = true ∧ c "专利权转让合同、专利申请权转让合同、专利实施许可合同经依法认定登记的" = true ∧ e = false := by
  simp [check_c70014a067ec_15, and_assoc, apply_ite Option.isSome]
example : check_c70014a067ec_15 true (fun _ => true) false 0 = some "当事人享受国家、省有关技术交易的税收优惠政策" := rfl
example : check_c70014a067ec_15 true (fun _ => false) false 0 = none := rfl
example : check_c70014a067ec_15 true (fun _ => true) true 0 = none := rfl
example : check_c70014a067ec_15 false (fun _ => true) false 1 = none := rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第二十八条（节选）　发生管线事故后，按照预案组织实施抢修，并向行业管理部门和其他有关部门报告;
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c7fd25d443ef_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "发生管线事故后" && !excepted && (stage == 3) then some "按照预案组织实施抢修，并向行业管理部门和其他有关部门报告" else none
theorem rule_c7fd25d443ef_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c7fd25d443ef_28 s c e stage).isSome = true ↔
    s = true ∧ c "发生管线事故后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_c7fd25d443ef_28, and_assoc, apply_ite Option.isSome]
example : check_c7fd25d443ef_28 true (fun _ => true) false 3 = some "按照预案组织实施抢修，并向行业管理部门和其他有关部门报告" := rfl
example : check_c7fd25d443ef_28 true (fun _ => false) false 3 = none := rfl
example : check_c7fd25d443ef_28 true (fun _ => true) true 3 = none := rfl
example : check_c7fd25d443ef_28 true (fun _ => true) false 0 = none := rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第二十条（节选）　户外广告设施在闲置期间，户外广告设置人有义务发布公益广告。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1c37f3c31ecf_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "户外广告设施在闲置期间" && !excepted && (stage == 2) then some "户外广告设置人有义务发布公益广告" else none
theorem rule_1c37f3c31ecf_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1c37f3c31ecf_20 s c e stage).isSome = true ↔
    s = true ∧ c "户外广告设施在闲置期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_1c37f3c31ecf_20, and_assoc, apply_ite Option.isSome]
example : check_1c37f3c31ecf_20 true (fun _ => true) false 2 = some "户外广告设置人有义务发布公益广告" := rfl
example : check_1c37f3c31ecf_20 true (fun _ => false) false 2 = none := rfl
example : check_1c37f3c31ecf_20 true (fun _ => true) true 2 = none := rfl
example : check_1c37f3c31ecf_20 true (fun _ => true) false 0 = none := rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第二十条（节选）　逾期不迁出的，依法予以处理；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bba5986f57b5_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "逾期不迁出的" && !excepted && true then some "依法予以处理" else none
theorem rule_bba5986f57b5_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bba5986f57b5_20 s c e stage).isSome = true ↔
    s = true ∧ c "逾期不迁出的" = true ∧ e = false := by
  simp [check_bba5986f57b5_20, and_assoc, apply_ite Option.isSome]
example : check_bba5986f57b5_20 true (fun _ => true) false 0 = some "依法予以处理" := rfl
example : check_bba5986f57b5_20 true (fun _ => false) false 0 = none := rfl
example : check_bba5986f57b5_20 true (fun _ => true) true 0 = none := rfl
example : check_bba5986f57b5_20 false (fun _ => true) false 1 = none := rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第十九条（节选）　涉嫌假冒伪劣的烟草制品，易于认定，且当事人没有异议的，烟草专卖行政主管部门按照假冒伪劣烟草制品处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_15b5ac0d291c_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "涉嫌假冒伪劣的烟草制品，易于认定，且当事人没有异议的" && !excepted && true then some "烟草专卖行政主管部门按照假冒伪劣烟草制品处理" else none
theorem rule_15b5ac0d291c_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_15b5ac0d291c_19 s c e stage).isSome = true ↔
    s = true ∧ c "涉嫌假冒伪劣的烟草制品，易于认定，且当事人没有异议的" = true ∧ e = false := by
  simp [check_15b5ac0d291c_19, and_assoc, apply_ite Option.isSome]
example : check_15b5ac0d291c_19 true (fun _ => true) false 0 = some "烟草专卖行政主管部门按照假冒伪劣烟草制品处理" := rfl
example : check_15b5ac0d291c_19 true (fun _ => false) false 0 = none := rfl
example : check_15b5ac0d291c_19 true (fun _ => true) true 0 = none := rfl
example : check_15b5ac0d291c_19 false (fun _ => true) false 1 = none := rfl

/- 《淄博市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1
原文节选
第九条（节选）　荣誉市民发生有损于荣誉市民称号行为的，市人民政府提出撤销荣誉市民称号的议案，市人民代表大会常务委员会审议决定，撤销其荣誉市民称号。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e51f296a882d_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "荣誉市民发生有损于荣誉市民称号行为的" && !excepted && true then some "市人民政府提出撤销荣誉市民称号的议案，市人民代表大会常务委员会审议决定，撤销其荣誉市民称号" else none
theorem rule_e51f296a882d_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e51f296a882d_9 s c e stage).isSome = true ↔
    s = true ∧ c "荣誉市民发生有损于荣誉市民称号行为的" = true ∧ e = false := by
  simp [check_e51f296a882d_9, and_assoc, apply_ite Option.isSome]
example : check_e51f296a882d_9 true (fun _ => true) false 0 = some "市人民政府提出撤销荣誉市民称号的议案，市人民代表大会常务委员会审议决定，撤销其荣誉市民称号" := rfl
example : check_e51f296a882d_9 true (fun _ => false) false 0 = none := rfl
example : check_e51f296a882d_9 true (fun _ => true) true 0 = none := rfl
example : check_e51f296a882d_9 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
