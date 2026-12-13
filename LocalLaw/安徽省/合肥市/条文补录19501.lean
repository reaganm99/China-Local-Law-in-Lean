import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第二十九条（节选）　逾期不改正的，予以强制拆除。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bc246a44de47_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "逾期不改正的" && !excepted && true then some "予以强制拆除" else none
theorem rule_bc246a44de47_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bc246a44de47_29 s c e stage).isSome = true ↔
    s = true ∧ c "逾期不改正的" = true ∧ e = false := by
  simp [check_bc246a44de47_29, and_assoc, apply_ite Option.isSome]
example : check_bc246a44de47_29 true (fun _ => true) false 0 = some "予以强制拆除" := rfl
example : check_bc246a44de47_29 true (fun _ => false) false 0 = none := rfl
example : check_bc246a44de47_29 true (fun _ => true) true 0 = none := rfl
example : check_bc246a44de47_29 false (fun _ => true) false 1 = none := rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第四十二条（节选）　民营经济组织违反本条例第三十九条第二款规定，骗取或者套取民营经济发展专项资金的，依法予以追缴，并记入不良信用记录，取消其申请民营经济发展专项资金资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a9054735f30c_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "民营经济组织违反本条例第三十九条第二款规定，骗取或者套取民营经济发展专项资金的" && !excepted && true then some "依法予以追缴，并记入不良信用记录，取消其申请民营经济发展专项资金资格" else none
theorem rule_a9054735f30c_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a9054735f30c_42 s c e stage).isSome = true ↔
    s = true ∧ c "民营经济组织违反本条例第三十九条第二款规定，骗取或者套取民营经济发展专项资金的" = true ∧ e = false := by
  simp [check_a9054735f30c_42, and_assoc, apply_ite Option.isSome]
example : check_a9054735f30c_42 true (fun _ => true) false 0 = some "依法予以追缴，并记入不良信用记录，取消其申请民营经济发展专项资金资格" := rfl
example : check_a9054735f30c_42 true (fun _ => false) false 0 = none := rfl
example : check_a9054735f30c_42 true (fun _ => true) true 0 = none := rfl
example : check_a9054735f30c_42 false (fun _ => true) false 1 = none := rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第二十三条（节选）　携带犬只进入有禁入标识区域的，禁入区域的所有权人或者管理者应当予以劝阻，劝阻无效的，应当向城市管理部门报告，城市管理部门应当依法予以制止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0ed234e1bec3_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "携带犬只进入有禁入标识区域的，禁入区域的所有权人或者管理者应当予以劝阻，劝阻无效的" && !excepted && true then some "应当向城市管理部门报告，城市管理部门应当依法予以制止" else none
theorem rule_0ed234e1bec3_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0ed234e1bec3_23 s c e stage).isSome = true ↔
    s = true ∧ c "携带犬只进入有禁入标识区域的，禁入区域的所有权人或者管理者应当予以劝阻，劝阻无效的" = true ∧ e = false := by
  simp [check_0ed234e1bec3_23, and_assoc, apply_ite Option.isSome]
example : check_0ed234e1bec3_23 true (fun _ => true) false 0 = some "应当向城市管理部门报告，城市管理部门应当依法予以制止" := rfl
example : check_0ed234e1bec3_23 true (fun _ => false) false 0 = none := rfl
example : check_0ed234e1bec3_23 true (fun _ => true) true 0 = none := rfl
example : check_0ed234e1bec3_23 false (fun _ => true) false 1 = none := rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第三十四条（节选）　属于用户责任造成结算水表发生故障或者堆埋无法计量的，当月水费按照前三个月中最高月用水量计收；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_26073ceee461_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "属于用户责任造成结算水表发生故障或者堆埋无法计量的" && !excepted && true then some "当月水费按照前三个月中最高月用水量计收" else none
theorem rule_26073ceee461_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_26073ceee461_34 s c e stage).isSome = true ↔
    s = true ∧ c "属于用户责任造成结算水表发生故障或者堆埋无法计量的" = true ∧ e = false := by
  simp [check_26073ceee461_34, and_assoc, apply_ite Option.isSome]
example : check_26073ceee461_34 true (fun _ => true) false 0 = some "当月水费按照前三个月中最高月用水量计收" := rfl
example : check_26073ceee461_34 true (fun _ => false) false 0 = none := rfl
example : check_26073ceee461_34 true (fun _ => true) true 0 = none := rfl
example : check_26073ceee461_34 false (fun _ => true) false 1 = none := rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第十六条（节选）　公民因维护社会治安，保护国家、集体财产和人民生命、财产，同违法犯罪分子作斗争而牺牲的，根据《革命烈士褒扬条例》，由发案地的人民政府报请授予烈士称号，并根据有关规定对其家属进行抚恤。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4938627d94e0_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公民因维护社会治安，保护国家、集体财产和人民生命、财产，同违法犯罪分子作斗争而牺牲的" && !excepted && true then some "根据《革命烈士褒扬条例》，由发案地的人民政府报请授予烈士称号，并根据有关规定对其家属进行抚恤" else none
theorem rule_4938627d94e0_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4938627d94e0_16 s c e stage).isSome = true ↔
    s = true ∧ c "公民因维护社会治安，保护国家、集体财产和人民生命、财产，同违法犯罪分子作斗争而牺牲的" = true ∧ e = false := by
  simp [check_4938627d94e0_16, and_assoc, apply_ite Option.isSome]
example : check_4938627d94e0_16 true (fun _ => true) false 0 = some "根据《革命烈士褒扬条例》，由发案地的人民政府报请授予烈士称号，并根据有关规定对其家属进行抚恤" := rfl
example : check_4938627d94e0_16 true (fun _ => false) false 0 = none := rfl
example : check_4938627d94e0_16 true (fun _ => true) true 0 = none := rfl
example : check_4938627d94e0_16 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
