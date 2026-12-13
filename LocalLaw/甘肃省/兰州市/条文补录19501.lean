import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第四十条（节选）　由于用户责任造成水表无法计量的，当月水费按照前三个月中最高月用水量计收；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e6bc8387b3b0_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "由于用户责任造成水表无法计量的" && !excepted && true then some "当月水费按照前三个月中最高月用水量计收" else none
theorem rule_e6bc8387b3b0_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e6bc8387b3b0_40 s c e stage).isSome = true ↔
    s = true ∧ c "由于用户责任造成水表无法计量的" = true ∧ e = false := by
  simp [check_e6bc8387b3b0_40, and_assoc, apply_ite Option.isSome]
example : check_e6bc8387b3b0_40 true (fun _ => true) false 0 = some "当月水费按照前三个月中最高月用水量计收" := rfl
example : check_e6bc8387b3b0_40 true (fun _ => false) false 0 = none := rfl
example : check_e6bc8387b3b0_40 true (fun _ => true) true 0 = none := rfl
example : check_e6bc8387b3b0_40 false (fun _ => true) false 1 = none := rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第十四条（节选）　重点工程建设单位相关审批手续齐备，已依法履行征地安置或拆迁安置协议，并具备开工建设条件的，因故受阻而不能按期开工建设时，当地人民政府应采取有力措施保证重点工程建设项目按期开工。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c5bd880177c3_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "重点工程建设单位相关审批手续齐备，已依法履行征地安置或拆迁安置协议，并具备开工建设条件的，因故受阻而不能按期开工建设时" && !excepted && (stage == 2) then some "当地人民政府应采取有力措施保证重点工程建设项目按期开工" else none
theorem rule_c5bd880177c3_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c5bd880177c3_14 s c e stage).isSome = true ↔
    s = true ∧ c "重点工程建设单位相关审批手续齐备，已依法履行征地安置或拆迁安置协议，并具备开工建设条件的，因故受阻而不能按期开工建设时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_c5bd880177c3_14, and_assoc, apply_ite Option.isSome]
example : check_c5bd880177c3_14 true (fun _ => true) false 2 = some "当地人民政府应采取有力措施保证重点工程建设项目按期开工" := rfl
example : check_c5bd880177c3_14 true (fun _ => false) false 2 = none := rfl
example : check_c5bd880177c3_14 true (fun _ => true) true 2 = none := rfl
example : check_c5bd880177c3_14 true (fun _ => true) false 0 = none := rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第二十一条（节选）　使用城市供水系统和通过城市污水处理系统供水的，免征城市基础设施配套费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c7b9dc5af577_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "使用城市供水系统和通过城市污水处理系统供水的" && !excepted && true then some "免征城市基础设施配套费" else none
theorem rule_c7b9dc5af577_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c7b9dc5af577_21 s c e stage).isSome = true ↔
    s = true ∧ c "使用城市供水系统和通过城市污水处理系统供水的" = true ∧ e = false := by
  simp [check_c7b9dc5af577_21, and_assoc, apply_ite Option.isSome]
example : check_c7b9dc5af577_21 true (fun _ => true) false 0 = some "免征城市基础设施配套费" := rfl
example : check_c7b9dc5af577_21 true (fun _ => false) false 0 = none := rfl
example : check_c7b9dc5af577_21 true (fun _ => true) true 0 = none := rfl
example : check_c7b9dc5af577_21 false (fun _ => true) false 1 = none := rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第六十八条（节选）　本条例规定的处罚之外，法律、法规对大气污染防治活动及其监督管理已有处罚规定的，从其处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_50618bb65177_68 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例规定的处罚之外，法律、法规对大气污染防治活动及其监督管理已有处罚规定的" && !excepted && true then some "从其处罚" else none
theorem rule_50618bb65177_68 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_50618bb65177_68 s c e stage).isSome = true ↔
    s = true ∧ c "本条例规定的处罚之外，法律、法规对大气污染防治活动及其监督管理已有处罚规定的" = true ∧ e = false := by
  simp [check_50618bb65177_68, and_assoc, apply_ite Option.isSome]
example : check_50618bb65177_68 true (fun _ => true) false 0 = some "从其处罚" := rfl
example : check_50618bb65177_68 true (fun _ => false) false 0 = none := rfl
example : check_50618bb65177_68 true (fun _ => true) true 0 = none := rfl
example : check_50618bb65177_68 false (fun _ => true) false 1 = none := rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第十四条（节选）　应当实行火化的人员死亡后，按规定享受丧葬费待遇的，有关单位须凭火化证明发放丧葬费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1bbf353f357e_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "应当实行火化的人员死亡后，按规定享受丧葬费待遇的" && !excepted && true then some "有关单位须凭火化证明发放丧葬费" else none
theorem rule_1bbf353f357e_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1bbf353f357e_14 s c e stage).isSome = true ↔
    s = true ∧ c "应当实行火化的人员死亡后，按规定享受丧葬费待遇的" = true ∧ e = false := by
  simp [check_1bbf353f357e_14, and_assoc, apply_ite Option.isSome]
example : check_1bbf353f357e_14 true (fun _ => true) false 0 = some "有关单位须凭火化证明发放丧葬费" := rfl
example : check_1bbf353f357e_14 true (fun _ => false) false 0 = none := rfl
example : check_1bbf353f357e_14 true (fun _ => true) true 0 = none := rfl
example : check_1bbf353f357e_14 false (fun _ => true) false 1 = none := rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第二十二条（节选）　开发区管委会根据发展需要，按规定程序经批准后，可设立出口加工区、保税物流中心、出口监管仓库和保税仓库等。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b0d80e4bd7f5_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "开发区管委会根据发展需要，按规定程序经批准后" && !excepted && (stage == 3) then some "可设立出口加工区、保税物流中心、出口监管仓库和保税仓库等" else none
theorem rule_b0d80e4bd7f5_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b0d80e4bd7f5_22 s c e stage).isSome = true ↔
    s = true ∧ c "开发区管委会根据发展需要，按规定程序经批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_b0d80e4bd7f5_22, and_assoc, apply_ite Option.isSome]
example : check_b0d80e4bd7f5_22 true (fun _ => true) false 3 = some "可设立出口加工区、保税物流中心、出口监管仓库和保税仓库等" := rfl
example : check_b0d80e4bd7f5_22 true (fun _ => false) false 3 = none := rfl
example : check_b0d80e4bd7f5_22 true (fun _ => true) true 3 = none := rfl
example : check_b0d80e4bd7f5_22 true (fun _ => true) false 0 = none := rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第十五条（节选）　高新区管委会对高新技术企业资格进行年度复核，对连续两年复核不合格的，报原批准机关取消其高新技术企业资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_946244cafcce_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "高新区管委会对高新技术企业资格进行年度复核，对连续两年复核不合格的" && !excepted && true then some "报原批准机关取消其高新技术企业资格" else none
theorem rule_946244cafcce_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_946244cafcce_15 s c e stage).isSome = true ↔
    s = true ∧ c "高新区管委会对高新技术企业资格进行年度复核，对连续两年复核不合格的" = true ∧ e = false := by
  simp [check_946244cafcce_15, and_assoc, apply_ite Option.isSome]
example : check_946244cafcce_15 true (fun _ => true) false 0 = some "报原批准机关取消其高新技术企业资格" := rfl
example : check_946244cafcce_15 true (fun _ => false) false 0 = none := rfl
example : check_946244cafcce_15 true (fun _ => true) true 0 = none := rfl
example : check_946244cafcce_15 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
