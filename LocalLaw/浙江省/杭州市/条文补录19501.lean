import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第二十二条（节选）　工资集体协商代表因故不能履职需要调整的,按照本条例规定产生新的协商代表。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e54f0ca5cc62_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "工资集体协商代表因故不能履职需要调整的" && !excepted && true then some "按照本条例规定产生新的协商代表" else none
theorem rule_e54f0ca5cc62_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e54f0ca5cc62_22 s c e stage).isSome = true ↔
    s = true ∧ c "工资集体协商代表因故不能履职需要调整的" = true ∧ e = false := by
  simp [check_e54f0ca5cc62_22, and_assoc, apply_ite Option.isSome]
example : check_e54f0ca5cc62_22 true (fun _ => true) false 0 = some "按照本条例规定产生新的协商代表" := rfl
example : check_e54f0ca5cc62_22 true (fun _ => false) false 0 = none := rfl
example : check_e54f0ca5cc62_22 true (fun _ => true) true 0 = none := rfl
example : check_e54f0ca5cc62_22 false (fun _ => true) false 1 = none := rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第三十四条（节选）　县级以下未建立行业协会、商会或者工商联、企业联合会、企业家协会等企业代表组织的，行业工会或者区域工会代表职工方，与企业开展工资集体协商。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e54f0ca5cc62_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "县级以下未建立行业协会、商会或者工商联、企业联合会、企业家协会等企业代表组织的" && !excepted && true then some "行业工会或者区域工会代表职工方，与企业开展工资集体协商" else none
theorem rule_e54f0ca5cc62_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e54f0ca5cc62_34 s c e stage).isSome = true ↔
    s = true ∧ c "县级以下未建立行业协会、商会或者工商联、企业联合会、企业家协会等企业代表组织的" = true ∧ e = false := by
  simp [check_e54f0ca5cc62_34, and_assoc, apply_ite Option.isSome]
example : check_e54f0ca5cc62_34 true (fun _ => true) false 0 = some "行业工会或者区域工会代表职工方，与企业开展工资集体协商" := rfl
example : check_e54f0ca5cc62_34 true (fun _ => false) false 0 = none := rfl
example : check_e54f0ca5cc62_34 true (fun _ => true) true 0 = none := rfl
example : check_e54f0ca5cc62_34 false (fun _ => true) false 1 = none := rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第三十二条（节选）　违反本条例规定受到行政处罚，依照《浙江省公共信用信息管理条例》等有关规定应当作为不良信息的，依法记入信用档案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7fbaf7880c02_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定受到行政处罚，依照《浙江省公共信用信息管理条例》等有关规定应当作为不良信息的" && !excepted && true then some "依法记入信用档案" else none
theorem rule_7fbaf7880c02_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7fbaf7880c02_32 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定受到行政处罚，依照《浙江省公共信用信息管理条例》等有关规定应当作为不良信息的" = true ∧ e = false := by
  simp [check_7fbaf7880c02_32, and_assoc, apply_ite Option.isSome]
example : check_7fbaf7880c02_32 true (fun _ => true) false 0 = some "依法记入信用档案" := rfl
example : check_7fbaf7880c02_32 true (fun _ => false) false 0 = none := rfl
example : check_7fbaf7880c02_32 true (fun _ => true) true 0 = none := rfl
example : check_7fbaf7880c02_32 false (fun _ => true) false 1 = none := rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第三十四条（节选）　公路管理机构在公路、建筑控制区、车辆停放场所、车辆所属单位等场所进行监督检查时，有权查阅、复制有关资料，必要时可以录音、录像，有关单位和个人应当予以配合，不得阻挠。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a731c7e7d414_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "公路管理机构在公路、建筑控制区、车辆停放场所、车辆所属单位等场所进行监督检查时" && !excepted && (stage == 2) then some "有权查阅、复制有关资料，必要时可以录音、录像，有关单位和个人应当予以配合，不得阻挠" else none
theorem rule_a731c7e7d414_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a731c7e7d414_34 s c e stage).isSome = true ↔
    s = true ∧ c "公路管理机构在公路、建筑控制区、车辆停放场所、车辆所属单位等场所进行监督检查时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_a731c7e7d414_34, and_assoc, apply_ite Option.isSome]
example : check_a731c7e7d414_34 true (fun _ => true) false 2 = some "有权查阅、复制有关资料，必要时可以录音、录像，有关单位和个人应当予以配合，不得阻挠" := rfl
example : check_a731c7e7d414_34 true (fun _ => false) false 2 = none := rfl
example : check_a731c7e7d414_34 true (fun _ => true) true 2 = none := rfl
example : check_a731c7e7d414_34 true (fun _ => true) false 0 = none := rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第三十二条（节选）　建设项目依法使用农村集体所有土地的，土地的所有权不变，使用权确认给土地使用者。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_05bb26118c4f_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设项目依法使用农村集体所有土地的" && !excepted && true then some "土地的所有权不变，使用权确认给土地使用者" else none
theorem rule_05bb26118c4f_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_05bb26118c4f_32 s c e stage).isSome = true ↔
    s = true ∧ c "建设项目依法使用农村集体所有土地的" = true ∧ e = false := by
  simp [check_05bb26118c4f_32, and_assoc, apply_ite Option.isSome]
example : check_05bb26118c4f_32 true (fun _ => true) false 0 = some "土地的所有权不变，使用权确认给土地使用者" := rfl
example : check_05bb26118c4f_32 true (fun _ => false) false 0 = none := rfl
example : check_05bb26118c4f_32 true (fun _ => true) true 0 = none := rfl
example : check_05bb26118c4f_32 false (fun _ => true) false 1 = none := rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第四十八条（节选）　因特殊情况正常供水无法保障时，经市人民政府批准，城市供水行政主管部门可对用水单位采取临时限制用水措施，保障城市生活必需用水。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0d59ff57251f_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "因特殊情况正常供水无法保障时" && !excepted && (stage == 2) then some "经市人民政府批准，城市供水行政主管部门可对用水单位采取临时限制用水措施，保障城市生活必需用水" else none
theorem rule_0d59ff57251f_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0d59ff57251f_48 s c e stage).isSome = true ↔
    s = true ∧ c "因特殊情况正常供水无法保障时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_0d59ff57251f_48, and_assoc, apply_ite Option.isSome]
example : check_0d59ff57251f_48 true (fun _ => true) false 2 = some "经市人民政府批准，城市供水行政主管部门可对用水单位采取临时限制用水措施，保障城市生活必需用水" := rfl
example : check_0d59ff57251f_48 true (fun _ => false) false 2 = none := rfl
example : check_0d59ff57251f_48 true (fun _ => true) true 2 = none := rfl
example : check_0d59ff57251f_48 true (fun _ => true) false 0 = none := rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第十七条（节选）　开发建设单位整改后，达到配套设施建设合同约定要求的，建设行政主管部门予以核发《配套设施建设合同履行确认证明》。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_19a52761a995_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开发建设单位整改后，达到配套设施建设合同约定要求的" && !excepted && true then some "建设行政主管部门予以核发《配套设施建设合同履行确认证明》" else none
theorem rule_19a52761a995_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_19a52761a995_17 s c e stage).isSome = true ↔
    s = true ∧ c "开发建设单位整改后，达到配套设施建设合同约定要求的" = true ∧ e = false := by
  simp [check_19a52761a995_17, and_assoc, apply_ite Option.isSome]
example : check_19a52761a995_17 true (fun _ => true) false 0 = some "建设行政主管部门予以核发《配套设施建设合同履行确认证明》" := rfl
example : check_19a52761a995_17 true (fun _ => false) false 0 = none := rfl
example : check_19a52761a995_17 true (fun _ => true) true 0 = none := rfl
example : check_19a52761a995_17 false (fun _ => true) false 1 = none := rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第二十七条（节选）　将居住区配套设施挪作他用的，由城市管理行政执法机关（未实行相对集中行政处罚权的区域，由规划行政主管部门）责令恢复原用途，并依法进行处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_19a52761a995_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "将居住区配套设施挪作他用的" && !excepted && true then some "由城市管理行政执法机关（未实行相对集中行政处罚权的区域，由规划行政主管部门）责令恢复原用途，并依法进行处罚" else none
theorem rule_19a52761a995_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_19a52761a995_27 s c e stage).isSome = true ↔
    s = true ∧ c "将居住区配套设施挪作他用的" = true ∧ e = false := by
  simp [check_19a52761a995_27, and_assoc, apply_ite Option.isSome]
example : check_19a52761a995_27 true (fun _ => true) false 0 = some "由城市管理行政执法机关（未实行相对集中行政处罚权的区域，由规划行政主管部门）责令恢复原用途，并依法进行处罚" := rfl
example : check_19a52761a995_27 true (fun _ => false) false 0 = none := rfl
example : check_19a52761a995_27 true (fun _ => true) true 0 = none := rfl
example : check_19a52761a995_27 false (fun _ => true) false 1 = none := rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第二十一条（节选）　原私有住宅改作非住宅用房的，仍作住宅用房处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ba0a3112b7a6_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "原私有住宅改作非住宅用房的" && !excepted && true then some "仍作住宅用房处理" else none
theorem rule_ba0a3112b7a6_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ba0a3112b7a6_21 s c e stage).isSome = true ↔
    s = true ∧ c "原私有住宅改作非住宅用房的" = true ∧ e = false := by
  simp [check_ba0a3112b7a6_21, and_assoc, apply_ite Option.isSome]
example : check_ba0a3112b7a6_21 true (fun _ => true) false 0 = some "仍作住宅用房处理" := rfl
example : check_ba0a3112b7a6_21 true (fun _ => false) false 0 = none := rfl
example : check_ba0a3112b7a6_21 true (fun _ => true) true 0 = none := rfl
example : check_ba0a3112b7a6_21 false (fun _ => true) false 1 = none := rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第六十二条（节选）　政府规章的规定与地方性法规的规定出现不一致时，政府规章服从地方性法规。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5a09125f22fb_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "政府规章的规定与地方性法规的规定出现不一致时" && !excepted && (stage == 2) then some "政府规章服从地方性法规" else none
theorem rule_5a09125f22fb_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5a09125f22fb_62 s c e stage).isSome = true ↔
    s = true ∧ c "政府规章的规定与地方性法规的规定出现不一致时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_5a09125f22fb_62, and_assoc, apply_ite Option.isSome]
example : check_5a09125f22fb_62 true (fun _ => true) false 2 = some "政府规章服从地方性法规" := rfl
example : check_5a09125f22fb_62 true (fun _ => false) false 2 = none := rfl
example : check_5a09125f22fb_62 true (fun _ => true) true 2 = none := rfl
example : check_5a09125f22fb_62 true (fun _ => true) false 0 = none := rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第三十九条（节选）　任何单位或者个人认为西湖龙井茶生产经营者侵害其权益，或者存在其他违反本条例规定行为的，可以通过“12345”市长公开电话、“12315”消费者投诉热线等渠道进行投诉、举报，相关部门应当依法在规定时间内予以答复、处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_102a912afffd_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "任何单位或者个人认为西湖龙井茶生产经营者侵害其权益，或者存在其他违反本条例规定行为的" && !excepted && true then some "可以通过“12345”市长公开电话、“12315”消费者投诉热线等渠道进行投诉、举报，相关部门应当依法在规定时间内予以答复、处理" else none
theorem rule_102a912afffd_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_102a912afffd_39 s c e stage).isSome = true ↔
    s = true ∧ c "任何单位或者个人认为西湖龙井茶生产经营者侵害其权益，或者存在其他违反本条例规定行为的" = true ∧ e = false := by
  simp [check_102a912afffd_39, and_assoc, apply_ite Option.isSome]
example : check_102a912afffd_39 true (fun _ => true) false 0 = some "可以通过“12345”市长公开电话、“12315”消费者投诉热线等渠道进行投诉、举报，相关部门应当依法在规定时间内予以答复、处理" := rfl
example : check_102a912afffd_39 true (fun _ => false) false 0 = none := rfl
example : check_102a912afffd_39 true (fun _ => true) true 0 = none := rfl
example : check_102a912afffd_39 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
