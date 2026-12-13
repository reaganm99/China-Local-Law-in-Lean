import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第二十五条（节选）　有关部门及其工作人员在东北抗联文化保护和传承工作中不依法履行职责的，对相关责任人员，依法依规予以处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_99afa30fb275_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "有关部门及其工作人员在东北抗联文化保护和传承工作中不依法履行职责的" && !excepted && true then some "对相关责任人员，依法依规予以处理" else none
theorem rule_99afa30fb275_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_99afa30fb275_25 s c e stage).isSome = true ↔
    s = true ∧ c "有关部门及其工作人员在东北抗联文化保护和传承工作中不依法履行职责的" = true ∧ e = false := by
  simp [check_99afa30fb275_25, and_assoc, apply_ite Option.isSome]
example : check_99afa30fb275_25 true (fun _ => true) false 0 = some "对相关责任人员，依法依规予以处理" := rfl
example : check_99afa30fb275_25 true (fun _ => false) false 0 = none := rfl
example : check_99afa30fb275_25 true (fun _ => true) true 0 = none := rfl
example : check_99afa30fb275_25 false (fun _ => true) false 1 = none := rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第五十五条（节选）　养犬人违反本条例规定未办理养犬登记变更的，由公安机关责令限期补办，逾期不补办的，处以一百元罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fe3a14d16910_55 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "养犬人违反本条例规定未办理养犬登记变更的，由公安机关责令限期补办，逾期不补办的" && !excepted && true then some "处以一百元罚款" else none
theorem rule_fe3a14d16910_55 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fe3a14d16910_55 s c e stage).isSome = true ↔
    s = true ∧ c "养犬人违反本条例规定未办理养犬登记变更的，由公安机关责令限期补办，逾期不补办的" = true ∧ e = false := by
  simp [check_fe3a14d16910_55, and_assoc, apply_ite Option.isSome]
example : check_fe3a14d16910_55 true (fun _ => true) false 0 = some "处以一百元罚款" := rfl
example : check_fe3a14d16910_55 true (fun _ => false) false 0 = none := rfl
example : check_fe3a14d16910_55 true (fun _ => true) true 0 = none := rfl
example : check_fe3a14d16910_55 false (fun _ => true) false 1 = none := rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第六十条（节选）　街道办事处对所辖村庄范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证进行建设的，或者未取得建设工程规划许可证或者未按照建设工程规划许可证进行建设的，配合城乡规划主管部门予以处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_74a9f6ad62ef_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "街道办事处对所辖村庄范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证进行建设的，或者未取得建设工程规划许可证或者未按照建设工程规划许可证进行建设的" && !excepted && true then some "配合城乡规划主管部门予以处理" else none
theorem rule_74a9f6ad62ef_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_74a9f6ad62ef_60 s c e stage).isSome = true ↔
    s = true ∧ c "街道办事处对所辖村庄范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证进行建设的，或者未取得建设工程规划许可证或者未按照建设工程规划许可证进行建设的" = true ∧ e = false := by
  simp [check_74a9f6ad62ef_60, and_assoc, apply_ite Option.isSome]
example : check_74a9f6ad62ef_60 true (fun _ => true) false 0 = some "配合城乡规划主管部门予以处理" := rfl
example : check_74a9f6ad62ef_60 true (fun _ => false) false 0 = none := rfl
example : check_74a9f6ad62ef_60 true (fun _ => true) true 0 = none := rfl
example : check_74a9f6ad62ef_60 false (fun _ => true) false 1 = none := rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第十九条（节选）　应当赔付水费的，按照用水类别的城市供水价格乘以单位时间管径流量乘以水溢出时间计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5631913bfe46_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "应当赔付水费的" && !excepted && true then some "按照用水类别的城市供水价格乘以单位时间管径流量乘以水溢出时间计算" else none
theorem rule_5631913bfe46_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5631913bfe46_19 s c e stage).isSome = true ↔
    s = true ∧ c "应当赔付水费的" = true ∧ e = false := by
  simp [check_5631913bfe46_19, and_assoc, apply_ite Option.isSome]
example : check_5631913bfe46_19 true (fun _ => true) false 0 = some "按照用水类别的城市供水价格乘以单位时间管径流量乘以水溢出时间计算" := rfl
example : check_5631913bfe46_19 true (fun _ => false) false 0 = none := rfl
example : check_5631913bfe46_19 true (fun _ => true) true 0 = none := rfl
example : check_5631913bfe46_19 false (fun _ => true) false 1 = none := rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第十条（节选）　没有约定或者约定不明的，按照房屋专有部分建筑面积占房屋建筑总面积的比例分担。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5c720787244a_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "没有约定或者约定不明的" && !excepted && true then some "按照房屋专有部分建筑面积占房屋建筑总面积的比例分担" else none
theorem rule_5c720787244a_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5c720787244a_10 s c e stage).isSome = true ↔
    s = true ∧ c "没有约定或者约定不明的" = true ∧ e = false := by
  simp [check_5c720787244a_10, and_assoc, apply_ite Option.isSome]
example : check_5c720787244a_10 true (fun _ => true) false 0 = some "按照房屋专有部分建筑面积占房屋建筑总面积的比例分担" := rfl
example : check_5c720787244a_10 true (fun _ => false) false 0 = none := rfl
example : check_5c720787244a_10 true (fun _ => true) true 0 = none := rfl
example : check_5c720787244a_10 false (fun _ => true) false 1 = none := rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第三十条（节选）　违反本条例规定，道里区、双城区、五常市人民政府和市有关部门滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_56d712278cb2_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，道里区、双城区、五常市人民政府和市有关部门滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法处理" else none
theorem rule_56d712278cb2_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_56d712278cb2_30 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，道里区、双城区、五常市人民政府和市有关部门滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_56d712278cb2_30, and_assoc, apply_ite Option.isSome]
example : check_56d712278cb2_30 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法处理" := rfl
example : check_56d712278cb2_30 true (fun _ => false) false 0 = none := rfl
example : check_56d712278cb2_30 true (fun _ => true) true 0 = none := rfl
example : check_56d712278cb2_30 false (fun _ => true) false 1 = none := rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第四十一条（节选）　违反本条例规定，爱卫办及爱卫会成员单位滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1f3345a79058_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，爱卫办及爱卫会成员单位滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法处理" else none
theorem rule_1f3345a79058_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1f3345a79058_41 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，爱卫办及爱卫会成员单位滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_1f3345a79058_41, and_assoc, apply_ite Option.isSome]
example : check_1f3345a79058_41 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法处理" := rfl
example : check_1f3345a79058_41 true (fun _ => false) false 0 = none := rfl
example : check_1f3345a79058_41 true (fun _ => true) true 0 = none := rfl
example : check_1f3345a79058_41 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
