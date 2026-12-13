import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第十四条（节选）　保税货物在保税区内或向境外销售的，免征增值税和消费税；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c92b2b524862_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "保税货物在保税区内或向境外销售的" && !excepted && true then some "免征增值税和消费税" else none
theorem rule_c92b2b524862_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c92b2b524862_14 s c e stage).isSome = true ↔
    s = true ∧ c "保税货物在保税区内或向境外销售的" = true ∧ e = false := by
  simp [check_c92b2b524862_14, and_assoc, apply_ite Option.isSome]
example : check_c92b2b524862_14 true (fun _ => true) false 0 = some "免征增值税和消费税" := rfl
example : check_c92b2b524862_14 true (fun _ => false) false 0 = none := rfl
example : check_c92b2b524862_14 true (fun _ => true) true 0 = none := rfl
example : check_c92b2b524862_14 false (fun _ => true) false 1 = none := rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第十条（节选）　国家、省没有规定的，按照控制性详细规划或者修建性详细规划确定的宽度进行控制。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ff74d3ef57ae_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家、省没有规定的" && !excepted && true then some "按照控制性详细规划或者修建性详细规划确定的宽度进行控制" else none
theorem rule_ff74d3ef57ae_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ff74d3ef57ae_10 s c e stage).isSome = true ↔
    s = true ∧ c "国家、省没有规定的" = true ∧ e = false := by
  simp [check_ff74d3ef57ae_10, and_assoc, apply_ite Option.isSome]
example : check_ff74d3ef57ae_10 true (fun _ => true) false 0 = some "按照控制性详细规划或者修建性详细规划确定的宽度进行控制" := rfl
example : check_ff74d3ef57ae_10 true (fun _ => false) false 0 = none := rfl
example : check_ff74d3ef57ae_10 true (fun _ => true) true 0 = none := rfl
example : check_ff74d3ef57ae_10 false (fun _ => true) false 1 = none := rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第三十二条（节选）　被补偿人选择货币补偿方式的，其可安置面积的补偿资金按照被征地住宅用房市场平均价格扣除相同等级安置房重置价确定，其被征地住宅用房按照重置价结合成新予以补偿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1c9aab94460e_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "被补偿人选择货币补偿方式的" && !excepted && true then some "其可安置面积的补偿资金按照被征地住宅用房市场平均价格扣除相同等级安置房重置价确定，其被征地住宅用房按照重置价结合成新予以补偿" else none
theorem rule_1c9aab94460e_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1c9aab94460e_32 s c e stage).isSome = true ↔
    s = true ∧ c "被补偿人选择货币补偿方式的" = true ∧ e = false := by
  simp [check_1c9aab94460e_32, and_assoc, apply_ite Option.isSome]
example : check_1c9aab94460e_32 true (fun _ => true) false 0 = some "其可安置面积的补偿资金按照被征地住宅用房市场平均价格扣除相同等级安置房重置价确定，其被征地住宅用房按照重置价结合成新予以补偿" := rfl
example : check_1c9aab94460e_32 true (fun _ => false) false 0 = none := rfl
example : check_1c9aab94460e_32 true (fun _ => true) true 0 = none := rfl
example : check_1c9aab94460e_32 false (fun _ => true) false 1 = none := rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第三十五条（节选）　被补偿人选择迁建安置方式的，其被征地住宅用房按照重置价结合成新予以补偿，并按照国土空间规划和市、区（县、市）人民政府规定，重新安排一定面积的迁建安置用地。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1c9aab94460e_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "被补偿人选择迁建安置方式的" && !excepted && true then some "其被征地住宅用房按照重置价结合成新予以补偿，并按照国土空间规划和市、区（县、市）人民政府规定，重新安排一定面积的迁建安置用地" else none
theorem rule_1c9aab94460e_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1c9aab94460e_35 s c e stage).isSome = true ↔
    s = true ∧ c "被补偿人选择迁建安置方式的" = true ∧ e = false := by
  simp [check_1c9aab94460e_35, and_assoc, apply_ite Option.isSome]
example : check_1c9aab94460e_35 true (fun _ => true) false 0 = some "其被征地住宅用房按照重置价结合成新予以补偿，并按照国土空间规划和市、区（县、市）人民政府规定，重新安排一定面积的迁建安置用地" := rfl
example : check_1c9aab94460e_35 true (fun _ => false) false 0 = none := rfl
example : check_1c9aab94460e_35 true (fun _ => true) true 0 = none := rfl
example : check_1c9aab94460e_35 false (fun _ => true) false 1 = none := rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第十三条（节选）　因合法处理行为对数据内容、形式、结构等产生实质性改变的，数据处理者对处理生成的衍生数据、数据衍生产品享有持有、使用、经营的权益。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_17a0f069791d_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因合法处理行为对数据内容、形式、结构等产生实质性改变的" && !excepted && true then some "数据处理者对处理生成的衍生数据、数据衍生产品享有持有、使用、经营的权益" else none
theorem rule_17a0f069791d_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_17a0f069791d_13 s c e stage).isSome = true ↔
    s = true ∧ c "因合法处理行为对数据内容、形式、结构等产生实质性改变的" = true ∧ e = false := by
  simp [check_17a0f069791d_13, and_assoc, apply_ite Option.isSome]
example : check_17a0f069791d_13 true (fun _ => true) false 0 = some "数据处理者对处理生成的衍生数据、数据衍生产品享有持有、使用、经营的权益" := rfl
example : check_17a0f069791d_13 true (fun _ => false) false 0 = none := rfl
example : check_17a0f069791d_13 true (fun _ => true) true 0 = none := rfl
example : check_17a0f069791d_13 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
