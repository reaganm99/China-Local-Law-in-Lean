import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第二十六条（节选）　市城市管理行政综合执法机关对区（县）城市管理行政综合执法机关的执法活动进行监督，发现执法行为不当或者违法的，依法予以纠正。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bc659efdb77f_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市城市管理行政综合执法机关对区（县）城市管理行政综合执法机关的执法活动进行监督，发现执法行为不当或者违法的" && !excepted && true then some "依法予以纠正" else none
theorem rule_bc659efdb77f_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bc659efdb77f_26 s c e stage).isSome = true ↔
    s = true ∧ c "市城市管理行政综合执法机关对区（县）城市管理行政综合执法机关的执法活动进行监督，发现执法行为不当或者违法的" = true ∧ e = false := by
  simp [check_bc659efdb77f_26, and_assoc, apply_ite Option.isSome]
example : check_bc659efdb77f_26 true (fun _ => true) false 0 = some "依法予以纠正" := rfl
example : check_bc659efdb77f_26 true (fun _ => false) false 0 = none := rfl
example : check_bc659efdb77f_26 true (fun _ => true) true 0 = none := rfl
example : check_bc659efdb77f_26 false (fun _ => true) false 1 = none := rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第二十六条（节选）　树木影响管线安全或者妨碍交通等公共设施正常使用的，应当在市城市绿化行政主管部门指导下，由相关单位按照兼顾管线、交通等公共设施安全使用和树木正常生长的原则组织修剪。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ac4ce39fa7fc_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "树木影响管线安全或者妨碍交通等公共设施正常使用的" && !excepted && true then some "应当在市城市绿化行政主管部门指导下，由相关单位按照兼顾管线、交通等公共设施安全使用和树木正常生长的原则组织修剪" else none
theorem rule_ac4ce39fa7fc_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ac4ce39fa7fc_26 s c e stage).isSome = true ↔
    s = true ∧ c "树木影响管线安全或者妨碍交通等公共设施正常使用的" = true ∧ e = false := by
  simp [check_ac4ce39fa7fc_26, and_assoc, apply_ite Option.isSome]
example : check_ac4ce39fa7fc_26 true (fun _ => true) false 0 = some "应当在市城市绿化行政主管部门指导下，由相关单位按照兼顾管线、交通等公共设施安全使用和树木正常生长的原则组织修剪" := rfl
example : check_ac4ce39fa7fc_26 true (fun _ => false) false 0 = none := rfl
example : check_ac4ce39fa7fc_26 true (fun _ => true) true 0 = none := rfl
example : check_ac4ce39fa7fc_26 false (fun _ => true) false 1 = none := rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第十六条（节选）　城市道路照明设施带电物体与树木的安全距离应符合国家有关规定，因树木自然生长不符合安全距离标准，需要修剪的，须经市林业管理部门同意；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8486c41c8afe_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "城市道路照明设施带电物体与树木的安全距离应符合国家有关规定，因树木自然生长不符合安全距离标准，需要修剪的" && !excepted && true then some "须经市林业管理部门同意" else none
theorem rule_8486c41c8afe_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8486c41c8afe_16 s c e stage).isSome = true ↔
    s = true ∧ c "城市道路照明设施带电物体与树木的安全距离应符合国家有关规定，因树木自然生长不符合安全距离标准，需要修剪的" = true ∧ e = false := by
  simp [check_8486c41c8afe_16, and_assoc, apply_ite Option.isSome]
example : check_8486c41c8afe_16 true (fun _ => true) false 0 = some "须经市林业管理部门同意" := rfl
example : check_8486c41c8afe_16 true (fun _ => false) false 0 = none := rfl
example : check_8486c41c8afe_16 true (fun _ => true) true 0 = none := rfl
example : check_8486c41c8afe_16 false (fun _ => true) false 1 = none := rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第十条（节选）　新建、改建、扩建建筑物未按照配建标准和设计规范配建、补建机动车停车场的，市规划行政主管部门不得核发建设工程规划许可证，市建设行政主管部门不得核发施工许可证。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3d742c8d7643_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "新建、改建、扩建建筑物未按照配建标准和设计规范配建、补建机动车停车场的" && !excepted && true then some "市规划行政主管部门不得核发建设工程规划许可证，市建设行政主管部门不得核发施工许可证" else none
theorem rule_3d742c8d7643_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3d742c8d7643_10 s c e stage).isSome = true ↔
    s = true ∧ c "新建、改建、扩建建筑物未按照配建标准和设计规范配建、补建机动车停车场的" = true ∧ e = false := by
  simp [check_3d742c8d7643_10, and_assoc, apply_ite Option.isSome]
example : check_3d742c8d7643_10 true (fun _ => true) false 0 = some "市规划行政主管部门不得核发建设工程规划许可证，市建设行政主管部门不得核发施工许可证" := rfl
example : check_3d742c8d7643_10 true (fun _ => false) false 0 = none := rfl
example : check_3d742c8d7643_10 true (fun _ => true) true 0 = none := rfl
example : check_3d742c8d7643_10 false (fun _ => true) false 1 = none := rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第十九条（节选）　高新区高新技术企业及高新技术产品的认定，由企业向管委会提出申请，初审合格后，管委会按规定报有关部门审批认定，发给高新技术企业及高新技术产品认定证书。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e0ec2a3c178f_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "高新区高新技术企业及高新技术产品的认定，由企业向管委会提出申请，初审合格后" && !excepted && (stage == 3) then some "管委会按规定报有关部门审批认定，发给高新技术企业及高新技术产品认定证书" else none
theorem rule_e0ec2a3c178f_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e0ec2a3c178f_19 s c e stage).isSome = true ↔
    s = true ∧ c "高新区高新技术企业及高新技术产品的认定，由企业向管委会提出申请，初审合格后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e0ec2a3c178f_19, and_assoc, apply_ite Option.isSome]
example : check_e0ec2a3c178f_19 true (fun _ => true) false 3 = some "管委会按规定报有关部门审批认定，发给高新技术企业及高新技术产品认定证书" := rfl
example : check_e0ec2a3c178f_19 true (fun _ => false) false 3 = none := rfl
example : check_e0ec2a3c178f_19 true (fun _ => true) true 3 = none := rfl
example : check_e0ec2a3c178f_19 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
