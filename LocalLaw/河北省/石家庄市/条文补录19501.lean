import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第十七条（节选）　人才来本市就业创业的，不受户籍、地域、身份、学历、人事关系等限制，对其原在市外、省外获得的专家称号和专业技术职务任职资格予以承认。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_39923fbda589_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "人才来本市就业创业的" && !excepted && true then some "不受户籍、地域、身份、学历、人事关系等限制，对其原在市外、省外获得的专家称号和专业技术职务任职资格予以承认" else none
theorem rule_39923fbda589_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_39923fbda589_17 s c e stage).isSome = true ↔
    s = true ∧ c "人才来本市就业创业的" = true ∧ e = false := by
  simp [check_39923fbda589_17, and_assoc, apply_ite Option.isSome]
example : check_39923fbda589_17 true (fun _ => true) false 0 = some "不受户籍、地域、身份、学历、人事关系等限制，对其原在市外、省外获得的专家称号和专业技术职务任职资格予以承认" := rfl
example : check_39923fbda589_17 true (fun _ => false) false 0 = none := rfl
example : check_39923fbda589_17 true (fun _ => true) true 0 = none := rfl
example : check_39923fbda589_17 false (fun _ => true) false 1 = none := rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第四十三条（节选）　共用供热设施移交供热单位运营维护的居民小区，居民住宅已实行分户控制的，管道井（室）入户阀门（不含）或者分户计量装置（不含）至住宅室内的供热设施由热用户负责管理、维护，其他由供热单位负责管理、维护；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9320edbd03ef_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "共用供热设施移交供热单位运营维护的居民小区，居民住宅已实行分户控制的" && !excepted && true then some "管道井（室）入户阀门（不含）或者分户计量装置（不含）至住宅室内的供热设施由热用户负责管理、维护，其他由供热单位负责管理、维护" else none
theorem rule_9320edbd03ef_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9320edbd03ef_43 s c e stage).isSome = true ↔
    s = true ∧ c "共用供热设施移交供热单位运营维护的居民小区，居民住宅已实行分户控制的" = true ∧ e = false := by
  simp [check_9320edbd03ef_43, and_assoc, apply_ite Option.isSome]
example : check_9320edbd03ef_43 true (fun _ => true) false 0 = some "管道井（室）入户阀门（不含）或者分户计量装置（不含）至住宅室内的供热设施由热用户负责管理、维护，其他由供热单位负责管理、维护" := rfl
example : check_9320edbd03ef_43 true (fun _ => false) false 0 = none := rfl
example : check_9320edbd03ef_43 true (fun _ => true) true 0 = none := rfl
example : check_9320edbd03ef_43 false (fun _ => true) false 1 = none := rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第十四条（节选）　从事出租汽车客运驾驶的，应经出租汽车客运基本知识考试合格，市级道路运输管理机构颁发出租汽车客运驾驶员从业资格证件和服务监督卡。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4f130a964b2d_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "从事出租汽车客运驾驶的" && !excepted && true then some "应经出租汽车客运基本知识考试合格，市级道路运输管理机构颁发出租汽车客运驾驶员从业资格证件和服务监督卡" else none
theorem rule_4f130a964b2d_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4f130a964b2d_14 s c e stage).isSome = true ↔
    s = true ∧ c "从事出租汽车客运驾驶的" = true ∧ e = false := by
  simp [check_4f130a964b2d_14, and_assoc, apply_ite Option.isSome]
example : check_4f130a964b2d_14 true (fun _ => true) false 0 = some "应经出租汽车客运基本知识考试合格，市级道路运输管理机构颁发出租汽车客运驾驶员从业资格证件和服务监督卡" := rfl
example : check_4f130a964b2d_14 true (fun _ => false) false 0 = none := rfl
example : check_4f130a964b2d_14 true (fun _ => true) true 0 = none := rfl
example : check_4f130a964b2d_14 false (fun _ => true) false 1 = none := rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第十八条（节选）　出租汽车道路运输证依照国家规定注明有效期限，超过有效期限的，自行作废。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4f130a964b2d_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "出租汽车道路运输证依照国家规定注明有效期限，超过有效期限的" && !excepted && true then some "自行作废" else none
theorem rule_4f130a964b2d_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4f130a964b2d_18 s c e stage).isSome = true ↔
    s = true ∧ c "出租汽车道路运输证依照国家规定注明有效期限，超过有效期限的" = true ∧ e = false := by
  simp [check_4f130a964b2d_18, and_assoc, apply_ite Option.isSome]
example : check_4f130a964b2d_18 true (fun _ => true) false 0 = some "自行作废" := rfl
example : check_4f130a964b2d_18 true (fun _ => false) false 0 = none := rfl
example : check_4f130a964b2d_18 true (fun _ => true) true 0 = none := rfl
example : check_4f130a964b2d_18 false (fun _ => true) false 1 = none := rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第五十二条（节选）　城市管理部门收集证据时，在证据可能灭失或者以后难以取得的情况下，经行政机关负责人批准，可依法采取先行登记保存措施。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8483990dde02_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "城市管理部门收集证据时" && !excepted && (stage == 2) then some "在证据可能灭失或者以后难以取得的情况下，经行政机关负责人批准，可依法采取先行登记保存措施" else none
theorem rule_8483990dde02_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8483990dde02_52 s c e stage).isSome = true ↔
    s = true ∧ c "城市管理部门收集证据时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8483990dde02_52, and_assoc, apply_ite Option.isSome]
example : check_8483990dde02_52 true (fun _ => true) false 2 = some "在证据可能灭失或者以后难以取得的情况下，经行政机关负责人批准，可依法采取先行登记保存措施" := rfl
example : check_8483990dde02_52 true (fun _ => false) false 2 = none := rfl
example : check_8483990dde02_52 true (fun _ => true) true 2 = none := rfl
example : check_8483990dde02_52 true (fun _ => true) false 0 = none := rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第四十八条（节选）　任何公民、法人和其他组织有本条例规定的违法行为并受到处罚的，相关信息依法纳入公共信用信息系统。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_705e708effef_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "任何公民、法人和其他组织有本条例规定的违法行为并受到处罚的" && !excepted && true then some "相关信息依法纳入公共信用信息系统" else none
theorem rule_705e708effef_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_705e708effef_48 s c e stage).isSome = true ↔
    s = true ∧ c "任何公民、法人和其他组织有本条例规定的违法行为并受到处罚的" = true ∧ e = false := by
  simp [check_705e708effef_48, and_assoc, apply_ite Option.isSome]
example : check_705e708effef_48 true (fun _ => true) false 0 = some "相关信息依法纳入公共信用信息系统" := rfl
example : check_705e708effef_48 true (fun _ => false) false 0 = none := rfl
example : check_705e708effef_48 true (fun _ => true) true 0 = none := rfl
example : check_705e708effef_48 false (fun _ => true) false 1 = none := rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第二十四条（节选）　市、县级水行政主管部门应当根据堤防的重要程度、堤基土质条件等,按照规定报经有权限的人民政府批准后,在河道管理范围的相连地域划定堤防安全保护区。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9f9076951686_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市、县级水行政主管部门应当根据堤防的重要程度、堤基土质条件等,按照规定报经有权限的人民政府批准后" && !excepted && (stage == 3) then some "在河道管理范围的相连地域划定堤防安全保护区" else none
theorem rule_9f9076951686_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9f9076951686_24 s c e stage).isSome = true ↔
    s = true ∧ c "市、县级水行政主管部门应当根据堤防的重要程度、堤基土质条件等,按照规定报经有权限的人民政府批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_9f9076951686_24, and_assoc, apply_ite Option.isSome]
example : check_9f9076951686_24 true (fun _ => true) false 3 = some "在河道管理范围的相连地域划定堤防安全保护区" := rfl
example : check_9f9076951686_24 true (fun _ => false) false 3 = none := rfl
example : check_9f9076951686_24 true (fun _ => true) true 3 = none := rfl
example : check_9f9076951686_24 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
