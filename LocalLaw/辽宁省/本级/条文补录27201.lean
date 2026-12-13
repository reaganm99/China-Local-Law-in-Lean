import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第三十八条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_eb0bbe4c8b6d_38 : List String := ["各级人民政府"]
def check_eb0bbe4c8b6d_38 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_eb0bbe4c8b6d_38 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_eb0bbe4c8b6d_38 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_eb0bbe4c8b6d_38 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_eb0bbe4c8b6d_38 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_eb0bbe4c8b6d_38]
example : check_eb0bbe4c8b6d_38 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_eb0bbe4c8b6d_38 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_eb0bbe4c8b6d_38 "未列入" true true false (fun _ => true) = none := by decide
example : check_eb0bbe4c8b6d_38 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_eb0bbe4c8b6d_38 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当
明示义务主体与共同条件
-/
def subjects_5f807ff1a5ba_3 : List String := ["乡镇人民政府", "街道办事处"]
def check_5f807ff1a5ba_3 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5f807ff1a5ba_3 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇人民政府、街道办事处应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5f807ff1a5ba_3 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5f807ff1a5ba_3 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5f807ff1a5ba_3 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5f807ff1a5ba_3]
example : check_5f807ff1a5ba_3 "乡镇人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5f807ff1a5ba_3 "街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5f807ff1a5ba_3 "未列入" true true false (fun _ => true) = none := by decide
example : check_5f807ff1a5ba_3 "乡镇人民政府" true true true (fun _ => true) = none := by decide
example : check_5f807ff1a5ba_3 "乡镇人民政府" false true false (fun _ => true) = none := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第三十五条（节选）　县以上人民政府应当
明示义务主体与共同条件
-/
def subjects_5f807ff1a5ba_35 : List String := ["县以上人民政府"]
def check_5f807ff1a5ba_35 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5f807ff1a5ba_35 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县以上人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5f807ff1a5ba_35 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5f807ff1a5ba_35 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5f807ff1a5ba_35 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5f807ff1a5ba_35]
example : check_5f807ff1a5ba_35 "县以上人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5f807ff1a5ba_35 "县以上人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5f807ff1a5ba_35 "未列入" true true false (fun _ => true) = none := by decide
example : check_5f807ff1a5ba_35 "县以上人民政府" true true true (fun _ => true) = none := by decide
example : check_5f807ff1a5ba_35 "县以上人民政府" false true false (fun _ => true) = none := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第五十条（节选）　县以上渔业主管部门负责
明示办理主体与职责范围
-/
def subjects_5f807ff1a5ba_50 : List String := ["县以上渔业主管部门"]
def check_5f807ff1a5ba_50 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5f807ff1a5ba_50 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县以上渔业主管部门负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_5f807ff1a5ba_50 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5f807ff1a5ba_50 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5f807ff1a5ba_50 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5f807ff1a5ba_50]
example : check_5f807ff1a5ba_50 "县以上渔业主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_5f807ff1a5ba_50 "县以上渔业主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_5f807ff1a5ba_50 "未列入" true true false (fun _ => true) = none := by decide
example : check_5f807ff1a5ba_50 "县以上渔业主管部门" true true true (fun _ => true) = none := by decide
example : check_5f807ff1a5ba_50 "县以上渔业主管部门" false true false (fun _ => true) = none := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第七条（节选）　省、市人民政府应当
明示义务主体与共同条件
-/
def subjects_bd4bf52e716e_7 : List String := ["省、市人民政府"]
def check_bd4bf52e716e_7 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_bd4bf52e716e_7 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省、市人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_bd4bf52e716e_7 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_bd4bf52e716e_7 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_bd4bf52e716e_7 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_bd4bf52e716e_7]
example : check_bd4bf52e716e_7 "省、市人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_bd4bf52e716e_7 "省、市人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_bd4bf52e716e_7 "未列入" true true false (fun _ => true) = none := by decide
example : check_bd4bf52e716e_7 "省、市人民政府" true true true (fun _ => true) = none := by decide
example : check_bd4bf52e716e_7 "省、市人民政府" false true false (fun _ => true) = none := by decide

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第二十八条（节选）　（三）企业和社会组织可以
行使选择权的主体范围
-/
def subjects_20b8f0a91543_28 : List String := ["（三）企业和社会组织"]
def check_20b8f0a91543_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_20b8f0a91543_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "（三）企业和社会组织可以" then "已作选择" else "未作选择")
  else none
theorem rule_20b8f0a91543_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_20b8f0a91543_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_20b8f0a91543_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_20b8f0a91543_28]
example : check_20b8f0a91543_28 "（三）企业和社会组织" true true false (fun _ => true) = some "已作选择" := by decide
example : check_20b8f0a91543_28 "（三）企业和社会组织" true true false (fun _ => false) = some "未作选择" := by decide
example : check_20b8f0a91543_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_20b8f0a91543_28 "（三）企业和社会组织" true true true (fun _ => true) = none := by decide
example : check_20b8f0a91543_28 "（三）企业和社会组织" false true false (fun _ => true) = none := by decide

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第二十三条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_28c7987d7db7_23 : List String := ["单位", "个人"]
def check_28c7987d7db7_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_28c7987d7db7_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_28c7987d7db7_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_28c7987d7db7_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_28c7987d7db7_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_28c7987d7db7_23]
example : check_28c7987d7db7_23 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_28c7987d7db7_23 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_28c7987d7db7_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_28c7987d7db7_23 "单位" true true true (fun _ => true) = none := by decide
example : check_28c7987d7db7_23 "单位" false true false (fun _ => true) = none := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第八条（节选）　未成年人的父母或者其他监护人应当
明示义务主体与共同条件
-/
def subjects_cb6b65fc9be5_8 : List String := ["未成年人的父母或者其他监护人"]
def check_cb6b65fc9be5_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_cb6b65fc9be5_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "未成年人的父母或者其他监护人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_cb6b65fc9be5_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_cb6b65fc9be5_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_cb6b65fc9be5_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_cb6b65fc9be5_8]
example : check_cb6b65fc9be5_8 "未成年人的父母或者其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_cb6b65fc9be5_8 "未成年人的父母或者其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_cb6b65fc9be5_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_cb6b65fc9be5_8 "未成年人的父母或者其他监护人" true true true (fun _ => true) = none := by decide
example : check_cb6b65fc9be5_8 "未成年人的父母或者其他监护人" false true false (fun _ => true) = none := by decide

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第十六条（节选）　省及铁路沿线市、县人民政府应当
明示义务主体与共同条件
-/
def subjects_6c13638bc8ac_16 : List String := ["省及铁路沿线市、县人民政府"]
def check_6c13638bc8ac_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6c13638bc8ac_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省及铁路沿线市、县人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_6c13638bc8ac_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6c13638bc8ac_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6c13638bc8ac_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6c13638bc8ac_16]
example : check_6c13638bc8ac_16 "省及铁路沿线市、县人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_6c13638bc8ac_16 "省及铁路沿线市、县人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_6c13638bc8ac_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_6c13638bc8ac_16 "省及铁路沿线市、县人民政府" true true true (fun _ => true) = none := by decide
example : check_6c13638bc8ac_16 "省及铁路沿线市、县人民政府" false true false (fun _ => true) = none := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第四十七条（节选）　小餐饮经营者不得经营冷加工糕点、生食水产品以及法律、法规禁止经营的其他食品
行为限制对象与共同例外
-/
def subjects_7eb974fe22eb_47 : List String := ["小餐饮经营者"]
def check_7eb974fe22eb_47 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7eb974fe22eb_47 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "小餐饮经营者不得经营冷加工糕点、生食水产品以及法律、法规禁止经营的其他食品" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_7eb974fe22eb_47 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7eb974fe22eb_47 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7eb974fe22eb_47 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7eb974fe22eb_47]
example : check_7eb974fe22eb_47 "小餐饮经营者" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_7eb974fe22eb_47 "小餐饮经营者" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_7eb974fe22eb_47 "未列入" true true false (fun _ => true) = none := by decide
example : check_7eb974fe22eb_47 "小餐饮经营者" true true true (fun _ => true) = none := by decide
example : check_7eb974fe22eb_47 "小餐饮经营者" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
