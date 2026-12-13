import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《河南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164d44e9d030788
原文节选
第三条（节选）　常委会组成人员应当高举中国特色社会主义伟大旗帜
明示义务主体与共同条件
-/
def subjects_f5dfc67c0671_3 : List String := ["常委会组成人员"]
def check_f5dfc67c0671_3 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f5dfc67c0671_3 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "常委会组成人员应当高举中国特色社会主义伟大旗帜" then "已记载履行" else "缺履行记录")
  else none
theorem rule_f5dfc67c0671_3 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f5dfc67c0671_3 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f5dfc67c0671_3 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f5dfc67c0671_3]
example : check_f5dfc67c0671_3 "常委会组成人员" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_f5dfc67c0671_3 "常委会组成人员" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_f5dfc67c0671_3 "未列入" true true false (fun _ => true) = none := by decide
example : check_f5dfc67c0671_3 "常委会组成人员" true true true (fun _ => true) = none := by decide
example : check_f5dfc67c0671_3 "常委会组成人员" false true false (fun _ => true) = none := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第三十一条（节选）　任何单位或者个人不得
行为限制对象与共同例外
-/
def subjects_257d9f1ff3e6_31 : List String := ["单位", "个人"]
def check_257d9f1ff3e6_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_257d9f1ff3e6_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位或者个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_257d9f1ff3e6_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_257d9f1ff3e6_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_257d9f1ff3e6_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_257d9f1ff3e6_31]
example : check_257d9f1ff3e6_31 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_257d9f1ff3e6_31 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_257d9f1ff3e6_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_257d9f1ff3e6_31 "单位" true true true (fun _ => true) = none := by decide
example : check_257d9f1ff3e6_31 "单位" false true false (fun _ => true) = none := by decide

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第二十二条（节选）　县级以上人民政府和有关部门应当
明示义务主体与共同条件
-/
def subjects_8de74ae6bae2_22 : List String := ["县级以上人民政府和有关部门"]
def check_8de74ae6bae2_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8de74ae6bae2_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8de74ae6bae2_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8de74ae6bae2_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8de74ae6bae2_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8de74ae6bae2_22]
example : check_8de74ae6bae2_22 "县级以上人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8de74ae6bae2_22 "县级以上人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8de74ae6bae2_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_8de74ae6bae2_22 "县级以上人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_8de74ae6bae2_22 "县级以上人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第五十九条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_770015c23e98_59 : List String := ["单位", "个人"]
def check_770015c23e98_59 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_770015c23e98_59 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_770015c23e98_59 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_770015c23e98_59 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_770015c23e98_59 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_770015c23e98_59]
example : check_770015c23e98_59 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_770015c23e98_59 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_770015c23e98_59 "未列入" true true false (fun _ => true) = none := by decide
example : check_770015c23e98_59 "单位" true true true (fun _ => true) = none := by decide
example : check_770015c23e98_59 "单位" false true false (fun _ => true) = none := by decide

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第二十二条（节选）　县级以上机关事务管理部门负责本级机关所需的物业、餐饮、安保、绿化等服务，制定服务标准，确定服务项目范围，规范服务合同文本，组织购买社会服务，监督评价服务效能，提高服务保障水平
明示办理主体与职责范围
-/
def subjects_adac27b83a11_22 : List String := ["县级以上机关事务管理部门"]
def check_adac27b83a11_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_adac27b83a11_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上机关事务管理部门负责本级机关所需的物业、餐饮、安保、绿化等服务，制定服务标准，确定服务项目范围，规范服务合同文本，组织购买社会服务，监督评价服务效能，提高服务保障水平" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_adac27b83a11_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_adac27b83a11_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_adac27b83a11_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_adac27b83a11_22]
example : check_adac27b83a11_22 "县级以上机关事务管理部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_adac27b83a11_22 "县级以上机关事务管理部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_adac27b83a11_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_adac27b83a11_22 "县级以上机关事务管理部门" true true true (fun _ => true) = none := by decide
example : check_adac27b83a11_22 "县级以上机关事务管理部门" false true false (fun _ => true) = none := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第六条（节选）　各级人民政府负责
明示办理主体与职责范围
-/
def subjects_af5eaa2da33e_6 : List String := ["各级人民政府"]
def check_af5eaa2da33e_6 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_af5eaa2da33e_6 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_af5eaa2da33e_6 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_af5eaa2da33e_6 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_af5eaa2da33e_6 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_af5eaa2da33e_6]
example : check_af5eaa2da33e_6 "各级人民政府" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_af5eaa2da33e_6 "各级人民政府" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_af5eaa2da33e_6 "未列入" true true false (fun _ => true) = none := by decide
example : check_af5eaa2da33e_6 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_af5eaa2da33e_6 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第十条（节选）　县级以上人民政府森林防灭火指挥机构负责
明示办理主体与职责范围
-/
def subjects_af5eaa2da33e_10 : List String := ["县级以上人民政府森林防灭火指挥机构"]
def check_af5eaa2da33e_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_af5eaa2da33e_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府森林防灭火指挥机构负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_af5eaa2da33e_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_af5eaa2da33e_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_af5eaa2da33e_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_af5eaa2da33e_10]
example : check_af5eaa2da33e_10 "县级以上人民政府森林防灭火指挥机构" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_af5eaa2da33e_10 "县级以上人民政府森林防灭火指挥机构" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_af5eaa2da33e_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_af5eaa2da33e_10 "县级以上人民政府森林防灭火指挥机构" true true true (fun _ => true) = none := by decide
example : check_af5eaa2da33e_10 "县级以上人民政府森林防灭火指挥机构" false true false (fun _ => true) = none := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第十一条（节选）　县级以上人民政府森林防灭火指挥机构成员单位应当
明示义务主体与共同条件
-/
def subjects_af5eaa2da33e_11 : List String := ["县级以上人民政府森林防灭火指挥机构成员单位"]
def check_af5eaa2da33e_11 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_af5eaa2da33e_11 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府森林防灭火指挥机构成员单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_af5eaa2da33e_11 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_af5eaa2da33e_11 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_af5eaa2da33e_11 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_af5eaa2da33e_11]
example : check_af5eaa2da33e_11 "县级以上人民政府森林防灭火指挥机构成员单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_af5eaa2da33e_11 "县级以上人民政府森林防灭火指挥机构成员单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_af5eaa2da33e_11 "未列入" true true false (fun _ => true) = none := by decide
example : check_af5eaa2da33e_11 "县级以上人民政府森林防灭火指挥机构成员单位" true true true (fun _ => true) = none := by decide
example : check_af5eaa2da33e_11 "县级以上人民政府森林防灭火指挥机构成员单位" false true false (fun _ => true) = none := by decide

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第八条（节选）　省人民政府卫生健康、科技等部门应当
明示义务主体与共同条件
-/
def subjects_0b11df94ac09_8 : List String := ["省人民政府卫生健康、科技等部门"]
def check_0b11df94ac09_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0b11df94ac09_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省人民政府卫生健康、科技等部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0b11df94ac09_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0b11df94ac09_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0b11df94ac09_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0b11df94ac09_8]
example : check_0b11df94ac09_8 "省人民政府卫生健康、科技等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0b11df94ac09_8 "省人民政府卫生健康、科技等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0b11df94ac09_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_0b11df94ac09_8 "省人民政府卫生健康、科技等部门" true true true (fun _ => true) = none := by decide
example : check_0b11df94ac09_8 "省人民政府卫生健康、科技等部门" false true false (fun _ => true) = none := by decide

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第二十一条（节选）　（六）工作人员应当符合岗位执业资格的规定，并经岗位培训与考核合格方可上岗
明示义务主体与共同条件
-/
def subjects_0b11df94ac09_21 : List String := ["（六）工作人员"]
def check_0b11df94ac09_21 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0b11df94ac09_21 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "（六）工作人员应当符合岗位执业资格的规定，并经岗位培训与考核合格方可上岗" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0b11df94ac09_21 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0b11df94ac09_21 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0b11df94ac09_21 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0b11df94ac09_21]
example : check_0b11df94ac09_21 "（六）工作人员" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0b11df94ac09_21 "（六）工作人员" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0b11df94ac09_21 "未列入" true true false (fun _ => true) = none := by decide
example : check_0b11df94ac09_21 "（六）工作人员" true true true (fun _ => true) = none := by decide
example : check_0b11df94ac09_21 "（六）工作人员" false true false (fun _ => true) = none := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第五十三条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_c2668f00ea28_53 : List String := ["单位", "个人"]
def check_c2668f00ea28_53 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c2668f00ea28_53 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_c2668f00ea28_53 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c2668f00ea28_53 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c2668f00ea28_53 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c2668f00ea28_53]
example : check_c2668f00ea28_53 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_c2668f00ea28_53 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_c2668f00ea28_53 "未列入" true true false (fun _ => true) = none := by decide
example : check_c2668f00ea28_53 "单位" true true true (fun _ => true) = none := by decide
example : check_c2668f00ea28_53 "单位" false true false (fun _ => true) = none := by decide

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第五十九条（节选）　交通运输、邮政管理部门应当
明示义务主体与共同条件
-/
def subjects_414b8e932f98_59 : List String := ["交通运输、邮政管理部门"]
def check_414b8e932f98_59 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_414b8e932f98_59 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "交通运输、邮政管理部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_414b8e932f98_59 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_414b8e932f98_59 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_414b8e932f98_59 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_414b8e932f98_59]
example : check_414b8e932f98_59 "交通运输、邮政管理部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_414b8e932f98_59 "交通运输、邮政管理部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_414b8e932f98_59 "未列入" true true false (fun _ => true) = none := by decide
example : check_414b8e932f98_59 "交通运输、邮政管理部门" true true true (fun _ => true) = none := by decide
example : check_414b8e932f98_59 "交通运输、邮政管理部门" false true false (fun _ => true) = none := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第七条（节选）　各级人民政府和有关部门应当
明示义务主体与共同条件
-/
def subjects_cfdbd5f9f651_7 : List String := ["各级人民政府和有关部门"]
def check_cfdbd5f9f651_7 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_cfdbd5f9f651_7 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_cfdbd5f9f651_7 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_cfdbd5f9f651_7 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_cfdbd5f9f651_7 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_cfdbd5f9f651_7]
example : check_cfdbd5f9f651_7 "各级人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_cfdbd5f9f651_7 "各级人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_cfdbd5f9f651_7 "未列入" true true false (fun _ => true) = none := by decide
example : check_cfdbd5f9f651_7 "各级人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_cfdbd5f9f651_7 "各级人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第三十五条（节选）　邮政企业、快递企业应当
明示义务主体与共同条件
-/
def subjects_4bce119aadf3_35 : List String := ["邮政企业", "快递企业"]
def check_4bce119aadf3_35 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_4bce119aadf3_35 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "邮政企业、快递企业应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_4bce119aadf3_35 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_4bce119aadf3_35 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_4bce119aadf3_35 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_4bce119aadf3_35]
example : check_4bce119aadf3_35 "邮政企业" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_4bce119aadf3_35 "快递企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_4bce119aadf3_35 "未列入" true true false (fun _ => true) = none := by decide
example : check_4bce119aadf3_35 "邮政企业" true true true (fun _ => true) = none := by decide
example : check_4bce119aadf3_35 "邮政企业" false true false (fun _ => true) = none := by decide

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第九条（节选）　村民委员会、居民委员会应当
明示义务主体与共同条件
-/
def subjects_0c1eaaead68c_9 : List String := ["村民委员会", "居民委员会"]
def check_0c1eaaead68c_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0c1eaaead68c_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "村民委员会、居民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0c1eaaead68c_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0c1eaaead68c_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0c1eaaead68c_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0c1eaaead68c_9]
example : check_0c1eaaead68c_9 "村民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0c1eaaead68c_9 "居民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0c1eaaead68c_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_0c1eaaead68c_9 "村民委员会" true true true (fun _ => true) = none := by decide
example : check_0c1eaaead68c_9 "村民委员会" false true false (fun _ => true) = none := by decide

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第十二条（节选）　居民住宅区的业主、物业使用人应当
明示义务主体与共同条件
-/
def subjects_0c1eaaead68c_12 : List String := ["居民住宅区的业主、物业使用人"]
def check_0c1eaaead68c_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0c1eaaead68c_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "居民住宅区的业主、物业使用人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0c1eaaead68c_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0c1eaaead68c_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0c1eaaead68c_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0c1eaaead68c_12]
example : check_0c1eaaead68c_12 "居民住宅区的业主、物业使用人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0c1eaaead68c_12 "居民住宅区的业主、物业使用人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0c1eaaead68c_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_0c1eaaead68c_12 "居民住宅区的业主、物业使用人" true true true (fun _ => true) = none := by decide
example : check_0c1eaaead68c_12 "居民住宅区的业主、物业使用人" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
