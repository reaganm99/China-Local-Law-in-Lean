import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第三十二条（节选）　专利权转让合同、专利申请权转让合同、专利实施许可合同经依法认定登记的，当事人享受国家和本市有关技术交易的税收优惠政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a8bf81800eda_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "专利权转让合同、专利申请权转让合同、专利实施许可合同经依法认定登记的" && !excepted && true then some "当事人享受国家和本市有关技术交易的税收优惠政策" else none
theorem rule_a8bf81800eda_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a8bf81800eda_32 s c e stage).isSome = true ↔
    s = true ∧ c "专利权转让合同、专利申请权转让合同、专利实施许可合同经依法认定登记的" = true ∧ e = false := by
  simp [check_a8bf81800eda_32, and_assoc, apply_ite Option.isSome]
example : check_a8bf81800eda_32 true (fun _ => true) false 0 = some "当事人享受国家和本市有关技术交易的税收优惠政策" := rfl
example : check_a8bf81800eda_32 true (fun _ => false) false 0 = none := rfl
example : check_a8bf81800eda_32 true (fun _ => true) true 0 = none := rfl
example : check_a8bf81800eda_32 false (fun _ => true) false 1 = none := rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第十八条（节选）　生育子女的夫妻，符合国家和本市有关规定的，享受本章规定的奖励与社会保障等待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5640cfd8d364_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "生育子女的夫妻，符合国家和本市有关规定的" && !excepted && true then some "享受本章规定的奖励与社会保障等待遇" else none
theorem rule_5640cfd8d364_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5640cfd8d364_18 s c e stage).isSome = true ↔
    s = true ∧ c "生育子女的夫妻，符合国家和本市有关规定的" = true ∧ e = false := by
  simp [check_5640cfd8d364_18, and_assoc, apply_ite Option.isSome]
example : check_5640cfd8d364_18 true (fun _ => true) false 0 = some "享受本章规定的奖励与社会保障等待遇" := rfl
example : check_5640cfd8d364_18 true (fun _ => false) false 0 = none := rfl
example : check_5640cfd8d364_18 true (fun _ => true) true 0 = none := rfl
example : check_5640cfd8d364_18 false (fun _ => true) false 1 = none := rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第三十二条（节选）　市人民政府、市监察委员会、市高级人民法院、市人民检察院应当自交办之日起三个月内，由其办事机构将研究处理方案送交市人民代表大会有关的专门委员会或者常务委员会有关工作机构，一年内由其办事机构将研究处理情况送交市人民代表大会有关的专门委员会或者常务委员会有关工作机构征求意见后，向常务委员会提出书面报告。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_69b9fa6a7fff_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民政府、市监察委员会、市高级人民法院、市人民检察院应当自交办之日起三个月内，由其办事机构将研究处理方案送交市人民代表大会有关的专门委员会或者常务委员会有关工作机构，一年内由其办事机构将研究处理情况送交市人民代表大会有关的专门委员会或者常务委员会有关工作机构征求意见后" && !excepted && (stage == 3) then some "向常务委员会提出书面报告" else none
theorem rule_69b9fa6a7fff_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_69b9fa6a7fff_32 s c e stage).isSome = true ↔
    s = true ∧ c "市人民政府、市监察委员会、市高级人民法院、市人民检察院应当自交办之日起三个月内，由其办事机构将研究处理方案送交市人民代表大会有关的专门委员会或者常务委员会有关工作机构，一年内由其办事机构将研究处理情况送交市人民代表大会有关的专门委员会或者常务委员会有关工作机构征求意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_69b9fa6a7fff_32, and_assoc, apply_ite Option.isSome]
example : check_69b9fa6a7fff_32 true (fun _ => true) false 3 = some "向常务委员会提出书面报告" := rfl
example : check_69b9fa6a7fff_32 true (fun _ => false) false 3 = none := rfl
example : check_69b9fa6a7fff_32 true (fun _ => true) true 3 = none := rfl
example : check_69b9fa6a7fff_32 true (fun _ => true) false 0 = none := rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第十四条（节选）　市人民代表大会会议举行三十日前，财政经济委员会依法召开初步审查会议，对发展规划草案、本年度计划执行情况和下年度计划草案初步方案、本年度预算执行情况和下年度市级预算草案初步方案以及全市总预算的报告进行初步审查。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c1a93b6a9d2c_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会会议举行三十日前" && !excepted && (stage == 1) then some "财政经济委员会依法召开初步审查会议，对发展规划草案、本年度计划执行情况和下年度计划草案初步方案、本年度预算执行情况和下年度市级预算草案初步方案以及全市总预算的报告进行初步审查" else none
theorem rule_c1a93b6a9d2c_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c1a93b6a9d2c_14 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会会议举行三十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_c1a93b6a9d2c_14, and_assoc, apply_ite Option.isSome]
example : check_c1a93b6a9d2c_14 true (fun _ => true) false 1 = some "财政经济委员会依法召开初步审查会议，对发展规划草案、本年度计划执行情况和下年度计划草案初步方案、本年度预算执行情况和下年度市级预算草案初步方案以及全市总预算的报告进行初步审查" := rfl
example : check_c1a93b6a9d2c_14 true (fun _ => false) false 1 = none := rfl
example : check_c1a93b6a9d2c_14 true (fun _ => true) true 1 = none := rfl
example : check_c1a93b6a9d2c_14 true (fun _ => true) false 0 = none := rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第十一条（节选）　市人民代表大会会议举行的三十日前，市人民代表大会财政经济委员会对国民经济和社会发展计划草案初步方案及上一年计划执行情况、市级预算草案初步方案及上一年预算执行情况进行初步审查，提出初步审查意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0c0e9e376f6f_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会会议举行的三十日前" && !excepted && (stage == 1) then some "市人民代表大会财政经济委员会对国民经济和社会发展计划草案初步方案及上一年计划执行情况、市级预算草案初步方案及上一年预算执行情况进行初步审查，提出初步审查意见" else none
theorem rule_0c0e9e376f6f_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0c0e9e376f6f_11 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会会议举行的三十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_0c0e9e376f6f_11, and_assoc, apply_ite Option.isSome]
example : check_0c0e9e376f6f_11 true (fun _ => true) false 1 = some "市人民代表大会财政经济委员会对国民经济和社会发展计划草案初步方案及上一年计划执行情况、市级预算草案初步方案及上一年预算执行情况进行初步审查，提出初步审查意见" := rfl
example : check_0c0e9e376f6f_11 true (fun _ => false) false 1 = none := rfl
example : check_0c0e9e376f6f_11 true (fun _ => true) true 1 = none := rfl
example : check_0c0e9e376f6f_11 true (fun _ => true) false 0 = none := rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第八十八条（节选）　破产企业重整期间，税务机关按照有关规定自动解除或者经破产管理人申请解除破产企业非正常户认定状态。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_00d0640f5c72_88 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "破产企业重整期间" && !excepted && (stage == 2) then some "税务机关按照有关规定自动解除或者经破产管理人申请解除破产企业非正常户认定状态" else none
theorem rule_00d0640f5c72_88 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_00d0640f5c72_88 s c e stage).isSome = true ↔
    s = true ∧ c "破产企业重整期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_00d0640f5c72_88, and_assoc, apply_ite Option.isSome]
example : check_00d0640f5c72_88 true (fun _ => true) false 2 = some "税务机关按照有关规定自动解除或者经破产管理人申请解除破产企业非正常户认定状态" := rfl
example : check_00d0640f5c72_88 true (fun _ => false) false 2 = none := rfl
example : check_00d0640f5c72_88 true (fun _ => true) true 2 = none := rfl
example : check_00d0640f5c72_88 true (fun _ => true) false 0 = none := rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第五十四条（节选）　承租前款的租赁住房的，享受居民类水、电、供热、燃气价格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_22d355d9b812_54 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "承租前款的租赁住房的" && !excepted && true then some "享受居民类水、电、供热、燃气价格" else none
theorem rule_22d355d9b812_54 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_22d355d9b812_54 s c e stage).isSome = true ↔
    s = true ∧ c "承租前款的租赁住房的" = true ∧ e = false := by
  simp [check_22d355d9b812_54, and_assoc, apply_ite Option.isSome]
example : check_22d355d9b812_54 true (fun _ => true) false 0 = some "享受居民类水、电、供热、燃气价格" := rfl
example : check_22d355d9b812_54 true (fun _ => false) false 0 = none := rfl
example : check_22d355d9b812_54 true (fun _ => true) true 0 = none := rfl
example : check_22d355d9b812_54 false (fun _ => true) false 1 = none := rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第四十八条（节选）　乡、镇人民政府和街道办事处是信访事项办理机关的，区、县人民政府是复查机关；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_dc11849470fc_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "乡、镇人民政府和街道办事处是信访事项办理机关的" && !excepted && true then some "区、县人民政府是复查机关" else none
theorem rule_dc11849470fc_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_dc11849470fc_48 s c e stage).isSome = true ↔
    s = true ∧ c "乡、镇人民政府和街道办事处是信访事项办理机关的" = true ∧ e = false := by
  simp [check_dc11849470fc_48, and_assoc, apply_ite Option.isSome]
example : check_dc11849470fc_48 true (fun _ => true) false 0 = some "区、县人民政府是复查机关" := rfl
example : check_dc11849470fc_48 true (fun _ => false) false 0 = none := rfl
example : check_dc11849470fc_48 true (fun _ => true) true 0 = none := rfl
example : check_dc11849470fc_48 false (fun _ => true) false 1 = none := rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第二十九条（节选）　情节严重的，处以1000元至2000元的罚款，在营运资格证件上作违章记录，并可暂扣营运资格证件1个月至3个月。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c78ade3f8e20_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "情节严重的" && !excepted && true then some "处以1000元至2000元的罚款，在营运资格证件上作违章记录，并可暂扣营运资格证件1个月至3个月" else none
theorem rule_c78ade3f8e20_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c78ade3f8e20_29 s c e stage).isSome = true ↔
    s = true ∧ c "情节严重的" = true ∧ e = false := by
  simp [check_c78ade3f8e20_29, and_assoc, apply_ite Option.isSome]
example : check_c78ade3f8e20_29 true (fun _ => true) false 0 = some "处以1000元至2000元的罚款，在营运资格证件上作违章记录，并可暂扣营运资格证件1个月至3个月" := rfl
example : check_c78ade3f8e20_29 true (fun _ => false) false 0 = none := rfl
example : check_c78ade3f8e20_29 true (fun _ => true) true 0 = none := rfl
example : check_c78ade3f8e20_29 false (fun _ => true) false 1 = none := rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第二十五条（节选）　在鉴定过程中，发生办案机关撤销鉴定委托或者因不可抗力等原因致使司法鉴定无法继续进行的，终止鉴定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_366595abd7c7_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在鉴定过程中，发生办案机关撤销鉴定委托或者因不可抗力等原因致使司法鉴定无法继续进行的" && !excepted && true then some "终止鉴定" else none
theorem rule_366595abd7c7_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_366595abd7c7_25 s c e stage).isSome = true ↔
    s = true ∧ c "在鉴定过程中，发生办案机关撤销鉴定委托或者因不可抗力等原因致使司法鉴定无法继续进行的" = true ∧ e = false := by
  simp [check_366595abd7c7_25, and_assoc, apply_ite Option.isSome]
example : check_366595abd7c7_25 true (fun _ => true) false 0 = some "终止鉴定" := rfl
example : check_366595abd7c7_25 true (fun _ => false) false 0 = none := rfl
example : check_366595abd7c7_25 true (fun _ => true) true 0 = none := rfl
example : check_366595abd7c7_25 false (fun _ => true) false 1 = none := rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第二十条（节选）　一年内，将研究处理情况送交有关专门委员会或者常务委员会有关工作机构征求意见后，向常务委员会提出书面报告。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_40a96db71e92_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "一年内，将研究处理情况送交有关专门委员会或者常务委员会有关工作机构征求意见后" && !excepted && (stage == 3) then some "向常务委员会提出书面报告" else none
theorem rule_40a96db71e92_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_40a96db71e92_20 s c e stage).isSome = true ↔
    s = true ∧ c "一年内，将研究处理情况送交有关专门委员会或者常务委员会有关工作机构征求意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_40a96db71e92_20, and_assoc, apply_ite Option.isSome]
example : check_40a96db71e92_20 true (fun _ => true) false 3 = some "向常务委员会提出书面报告" := rfl
example : check_40a96db71e92_20 true (fun _ => false) false 3 = none := rfl
example : check_40a96db71e92_20 true (fun _ => true) true 3 = none := rfl
example : check_40a96db71e92_20 true (fun _ => true) false 0 = none := rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第四十三条（节选）　一年内，将研究处理情况送交有关专门委员会或者常务委员会有关工作机构征求意见后，向常务委员会提出书面报告。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_40a96db71e92_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "一年内，将研究处理情况送交有关专门委员会或者常务委员会有关工作机构征求意见后" && !excepted && (stage == 3) then some "向常务委员会提出书面报告" else none
theorem rule_40a96db71e92_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_40a96db71e92_43 s c e stage).isSome = true ↔
    s = true ∧ c "一年内，将研究处理情况送交有关专门委员会或者常务委员会有关工作机构征求意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_40a96db71e92_43, and_assoc, apply_ite Option.isSome]
example : check_40a96db71e92_43 true (fun _ => true) false 3 = some "向常务委员会提出书面报告" := rfl
example : check_40a96db71e92_43 true (fun _ => false) false 3 = none := rfl
example : check_40a96db71e92_43 true (fun _ => true) true 3 = none := rfl
example : check_40a96db71e92_43 true (fun _ => true) false 0 = none := rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第二十四条（节选）　发生突发事件时，宗教活动场所应当立即报告，启动应急预案，服从人民政府的指挥和安排，配合开展工作。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_30bb351ee42a_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "发生突发事件时" && !excepted && (stage == 2) then some "宗教活动场所应当立即报告，启动应急预案，服从人民政府的指挥和安排，配合开展工作" else none
theorem rule_30bb351ee42a_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_30bb351ee42a_24 s c e stage).isSome = true ↔
    s = true ∧ c "发生突发事件时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_30bb351ee42a_24, and_assoc, apply_ite Option.isSome]
example : check_30bb351ee42a_24 true (fun _ => true) false 2 = some "宗教活动场所应当立即报告，启动应急预案，服从人民政府的指挥和安排，配合开展工作" := rfl
example : check_30bb351ee42a_24 true (fun _ => false) false 2 = none := rfl
example : check_30bb351ee42a_24 true (fun _ => true) true 2 = none := rfl
example : check_30bb351ee42a_24 true (fun _ => true) false 0 = none := rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第七条（节选）　公安机关接到集会、游行、示威申请书后，应当依照《中华人民共和国集会游行示威法》的规定，在申请举行日期的二日前，将许可或者不许可的决定通知书送达申请集会、游行、示威的负责人。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9b2965b41970_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "公安机关接到集会、游行、示威申请书后，应当依照《中华人民共和国集会游行示威法》的规定，在申请举行日期的二日前" && !excepted && (stage == 1) then some "将许可或者不许可的决定通知书送达申请集会、游行、示威的负责人" else none
theorem rule_9b2965b41970_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9b2965b41970_7 s c e stage).isSome = true ↔
    s = true ∧ c "公安机关接到集会、游行、示威申请书后，应当依照《中华人民共和国集会游行示威法》的规定，在申请举行日期的二日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_9b2965b41970_7, and_assoc, apply_ite Option.isSome]
example : check_9b2965b41970_7 true (fun _ => true) false 1 = some "将许可或者不许可的决定通知书送达申请集会、游行、示威的负责人" := rfl
example : check_9b2965b41970_7 true (fun _ => false) false 1 = none := rfl
example : check_9b2965b41970_7 true (fun _ => true) true 1 = none := rfl
example : check_9b2965b41970_7 true (fun _ => true) false 0 = none := rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第二十七条（节选）　评标委员会设负责人的，评标委员会负责人由评标委员会成员推举产生或者由招标人直接确定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2acedd4bc502_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "评标委员会设负责人的" && !excepted && true then some "评标委员会负责人由评标委员会成员推举产生或者由招标人直接确定" else none
theorem rule_2acedd4bc502_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2acedd4bc502_27 s c e stage).isSome = true ↔
    s = true ∧ c "评标委员会设负责人的" = true ∧ e = false := by
  simp [check_2acedd4bc502_27, and_assoc, apply_ite Option.isSome]
example : check_2acedd4bc502_27 true (fun _ => true) false 0 = some "评标委员会负责人由评标委员会成员推举产生或者由招标人直接确定" := rfl
example : check_2acedd4bc502_27 true (fun _ => false) false 0 = none := rfl
example : check_2acedd4bc502_27 true (fun _ => true) true 0 = none := rfl
example : check_2acedd4bc502_27 false (fun _ => true) false 1 = none := rfl

/- 《北京市无人驾驶航空器管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
原文节选
第七条（节选）　单位和个人发现违反无人驾驶航空器管理规定的行为，向公安机关或者其他有关部门举报并查实的，予以奖励。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_af87a787019d_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "单位和个人发现违反无人驾驶航空器管理规定的行为，向公安机关或者其他有关部门举报并查实的" && !excepted && true then some "予以奖励" else none
theorem rule_af87a787019d_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_af87a787019d_7 s c e stage).isSome = true ↔
    s = true ∧ c "单位和个人发现违反无人驾驶航空器管理规定的行为，向公安机关或者其他有关部门举报并查实的" = true ∧ e = false := by
  simp [check_af87a787019d_7, and_assoc, apply_ite Option.isSome]
example : check_af87a787019d_7 true (fun _ => true) false 0 = some "予以奖励" := rfl
example : check_af87a787019d_7 true (fun _ => false) false 0 = none := rfl
example : check_af87a787019d_7 true (fun _ => true) true 0 = none := rfl
example : check_af87a787019d_7 false (fun _ => true) false 1 = none := rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第四十五条（节选）　水行政主管部门的执法人员在依法行使监督检查职责时，发现被检查单位或者个人有违反本条例第十九条、第二十条、第二十一条、第二十四条、第二十八条规定违法情形且拒不停止违法行为的，经水行政主管部门批准，可以查封、扣押实施违法行为的工具及机械设备等。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_67ba9cb96090_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "水行政主管部门的执法人员在依法行使监督检查职责时，发现被检查单位或者个人有违反本条例第十九条、第二十条、第二十一条、第二十四条、第二十八条规定违法情形且拒不停止违法行为的" && !excepted && true then some "经水行政主管部门批准，可以查封、扣押实施违法行为的工具及机械设备等" else none
theorem rule_67ba9cb96090_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_67ba9cb96090_45 s c e stage).isSome = true ↔
    s = true ∧ c "水行政主管部门的执法人员在依法行使监督检查职责时，发现被检查单位或者个人有违反本条例第十九条、第二十条、第二十一条、第二十四条、第二十八条规定违法情形且拒不停止违法行为的" = true ∧ e = false := by
  simp [check_67ba9cb96090_45, and_assoc, apply_ite Option.isSome]
example : check_67ba9cb96090_45 true (fun _ => true) false 0 = some "经水行政主管部门批准，可以查封、扣押实施违法行为的工具及机械设备等" := rfl
example : check_67ba9cb96090_45 true (fun _ => false) false 0 = none := rfl
example : check_67ba9cb96090_45 true (fun _ => true) true 0 = none := rfl
example : check_67ba9cb96090_45 false (fun _ => true) false 1 = none := rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第十七条（节选）　已投入使用、尚未划分物业管理区域或者划分的物业管理区域确需调整的，物业所在地的街道办事处、乡镇人民政府会同区住房和城乡建设或者房屋主管等部门，结合物业管理实际需要，征求业主意见后确定物业管理区域并公告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f6387d871123_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已投入使用、尚未划分物业管理区域或者划分的物业管理区域确需调整的" && !excepted && true then some "物业所在地的街道办事处、乡镇人民政府会同区住房和城乡建设或者房屋主管等部门，结合物业管理实际需要，征求业主意见后确定物业管理区域并公告" else none
theorem rule_f6387d871123_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f6387d871123_17 s c e stage).isSome = true ↔
    s = true ∧ c "已投入使用、尚未划分物业管理区域或者划分的物业管理区域确需调整的" = true ∧ e = false := by
  simp [check_f6387d871123_17, and_assoc, apply_ite Option.isSome]
example : check_f6387d871123_17 true (fun _ => true) false 0 = some "物业所在地的街道办事处、乡镇人民政府会同区住房和城乡建设或者房屋主管等部门，结合物业管理实际需要，征求业主意见后确定物业管理区域并公告" := rfl
example : check_f6387d871123_17 true (fun _ => false) false 0 = none := rfl
example : check_f6387d871123_17 true (fun _ => true) true 0 = none := rfl
example : check_f6387d871123_17 false (fun _ => true) false 1 = none := rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第五十六条（节选）　成立业主大会但是尚未成立业主委员会的，物业管理委员会组织业主大会按照本条例第三十四条的规定履行职责，并组织执行业主大会的决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f6387d871123_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "成立业主大会但是尚未成立业主委员会的" && !excepted && true then some "物业管理委员会组织业主大会按照本条例第三十四条的规定履行职责，并组织执行业主大会的决定" else none
theorem rule_f6387d871123_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f6387d871123_56 s c e stage).isSome = true ↔
    s = true ∧ c "成立业主大会但是尚未成立业主委员会的" = true ∧ e = false := by
  simp [check_f6387d871123_56, and_assoc, apply_ite Option.isSome]
example : check_f6387d871123_56 true (fun _ => true) false 0 = some "物业管理委员会组织业主大会按照本条例第三十四条的规定履行职责，并组织执行业主大会的决定" := rfl
example : check_f6387d871123_56 true (fun _ => false) false 0 = none := rfl
example : check_f6387d871123_56 true (fun _ => true) true 0 = none := rfl
example : check_f6387d871123_56 false (fun _ => true) false 1 = none := rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第三十条（节选）　农村居民在住宅房前屋后种植树木的，树木收益归种植者所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0073d439641f_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农村居民在住宅房前屋后种植树木的" && !excepted && true then some "树木收益归种植者所有" else none
theorem rule_0073d439641f_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0073d439641f_30 s c e stage).isSome = true ↔
    s = true ∧ c "农村居民在住宅房前屋后种植树木的" = true ∧ e = false := by
  simp [check_0073d439641f_30, and_assoc, apply_ite Option.isSome]
example : check_0073d439641f_30 true (fun _ => true) false 0 = some "树木收益归种植者所有" := rfl
example : check_0073d439641f_30 true (fun _ => false) false 0 = none := rfl
example : check_0073d439641f_30 true (fun _ => true) true 0 = none := rfl
example : check_0073d439641f_30 false (fun _ => true) false 1 = none := rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第四十八条（节选）　街道办事处辖区设有村民委员会的，本条例关于居民委员会和居民的规定适用于村民委员会和村民。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bb64a57ec8c1_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "街道办事处辖区设有村民委员会的" && !excepted && true then some "本条例关于居民委员会和居民的规定适用于村民委员会和村民" else none
theorem rule_bb64a57ec8c1_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bb64a57ec8c1_48 s c e stage).isSome = true ↔
    s = true ∧ c "街道办事处辖区设有村民委员会的" = true ∧ e = false := by
  simp [check_bb64a57ec8c1_48, and_assoc, apply_ite Option.isSome]
example : check_bb64a57ec8c1_48 true (fun _ => true) false 0 = some "本条例关于居民委员会和居民的规定适用于村民委员会和村民" := rfl
example : check_bb64a57ec8c1_48 true (fun _ => false) false 0 = none := rfl
example : check_bb64a57ec8c1_48 true (fun _ => true) true 0 = none := rfl
example : check_bb64a57ec8c1_48 false (fun _ => true) false 1 = none := rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第二十条（节选）　属于突发公共卫生事件的，依照有关法律法规和应急预案的规定，由市、区人民政府及有关部门采取应急控制措施。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_57c160480a31_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "属于突发公共卫生事件的" && !excepted && true then some "依照有关法律法规和应急预案的规定，由市、区人民政府及有关部门采取应急控制措施" else none
theorem rule_57c160480a31_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_57c160480a31_20 s c e stage).isSome = true ↔
    s = true ∧ c "属于突发公共卫生事件的" = true ∧ e = false := by
  simp [check_57c160480a31_20, and_assoc, apply_ite Option.isSome]
example : check_57c160480a31_20 true (fun _ => true) false 0 = some "依照有关法律法规和应急预案的规定，由市、区人民政府及有关部门采取应急控制措施" := rfl
example : check_57c160480a31_20 true (fun _ => false) false 0 = none := rfl
example : check_57c160480a31_20 true (fun _ => true) true 0 = none := rfl
example : check_57c160480a31_20 false (fun _ => true) false 1 = none := rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第四十三条（节选）　集体合同期满前三个月内，任何一方均可向对方提出续订的要求，双方同意续订集体合同的，协商续订集体合同。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6c4a53bd9021_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "集体合同期满前三个月内，任何一方均可向对方提出续订的要求，双方同意续订集体合同的" && !excepted && true then some "协商续订集体合同" else none
theorem rule_6c4a53bd9021_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6c4a53bd9021_43 s c e stage).isSome = true ↔
    s = true ∧ c "集体合同期满前三个月内，任何一方均可向对方提出续订的要求，双方同意续订集体合同的" = true ∧ e = false := by
  simp [check_6c4a53bd9021_43, and_assoc, apply_ite Option.isSome]
example : check_6c4a53bd9021_43 true (fun _ => true) false 0 = some "协商续订集体合同" := rfl
example : check_6c4a53bd9021_43 true (fun _ => false) false 0 = none := rfl
example : check_6c4a53bd9021_43 true (fun _ => true) true 0 = none := rfl
example : check_6c4a53bd9021_43 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
