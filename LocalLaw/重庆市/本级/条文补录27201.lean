import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第十四条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_50f12768379e_14 : List String := ["各级人民政府"]
def check_50f12768379e_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_50f12768379e_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_50f12768379e_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_50f12768379e_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_50f12768379e_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_50f12768379e_14]
example : check_50f12768379e_14 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_50f12768379e_14 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_50f12768379e_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_50f12768379e_14 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_50f12768379e_14 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第四十三条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_50f12768379e_43 : List String := ["各级人民政府"]
def check_50f12768379e_43 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_50f12768379e_43 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_50f12768379e_43 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_50f12768379e_43 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_50f12768379e_43 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_50f12768379e_43]
example : check_50f12768379e_43 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_50f12768379e_43 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_50f12768379e_43 "未列入" true true false (fun _ => true) = none := by decide
example : check_50f12768379e_43 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_50f12768379e_43 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第六十五条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_01c5111672d9_65 : List String := ["单位", "个人"]
def check_01c5111672d9_65 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_01c5111672d9_65 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_01c5111672d9_65 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_01c5111672d9_65 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_01c5111672d9_65 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_01c5111672d9_65]
example : check_01c5111672d9_65 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_01c5111672d9_65 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_01c5111672d9_65 "未列入" true true false (fun _ => true) = none := by decide
example : check_01c5111672d9_65 "单位" true true true (fun _ => true) = none := by decide
example : check_01c5111672d9_65 "单位" false true false (fun _ => true) = none := by decide

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第八条（节选）　金融、教育、科技、经济信息、人力资源、自然资源、交通、卫生健康、退役军人事务、应急管理、通信管理等行业主管部门负责
明示办理主体与职责范围
-/
def subjects_6bd4072b5580_8 : List String := ["金融、教育、科技、经济信息、人力资源、自然资源、交通、卫生健康、退役军人事务、应急管理、通信管理等行业主管部门"]
def check_6bd4072b5580_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6bd4072b5580_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "金融、教育、科技、经济信息、人力资源、自然资源、交通、卫生健康、退役军人事务、应急管理、通信管理等行业主管部门负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_6bd4072b5580_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6bd4072b5580_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6bd4072b5580_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6bd4072b5580_8]
example : check_6bd4072b5580_8 "金融、教育、科技、经济信息、人力资源、自然资源、交通、卫生健康、退役军人事务、应急管理、通信管理等行业主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_6bd4072b5580_8 "金融、教育、科技、经济信息、人力资源、自然资源、交通、卫生健康、退役军人事务、应急管理、通信管理等行业主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_6bd4072b5580_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_6bd4072b5580_8 "金融、教育、科技、经济信息、人力资源、自然资源、交通、卫生健康、退役军人事务、应急管理、通信管理等行业主管部门" true true true (fun _ => true) = none := by decide
example : check_6bd4072b5580_8 "金融、教育、科技、经济信息、人力资源、自然资源、交通、卫生健康、退役军人事务、应急管理、通信管理等行业主管部门" false true false (fun _ => true) = none := by decide

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第九条（节选）　市、区县（自治县）人民政府森林防火指挥机构负责
明示办理主体与职责范围
-/
def subjects_d4537728a74d_9 : List String := ["市、区县（自治县）人民政府森林防火指挥机构"]
def check_d4537728a74d_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d4537728a74d_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、区县（自治县）人民政府森林防火指挥机构负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_d4537728a74d_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d4537728a74d_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d4537728a74d_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d4537728a74d_9]
example : check_d4537728a74d_9 "市、区县（自治县）人民政府森林防火指挥机构" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_d4537728a74d_9 "市、区县（自治县）人民政府森林防火指挥机构" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_d4537728a74d_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_d4537728a74d_9 "市、区县（自治县）人民政府森林防火指挥机构" true true true (fun _ => true) = none := by decide
example : check_d4537728a74d_9 "市、区县（自治县）人民政府森林防火指挥机构" false true false (fun _ => true) = none := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第三十二条（节选）　氨制冷压力容器、氨制冷压力管道的使用单位应当
明示义务主体与共同条件
-/
def subjects_27101f8a98b3_32 : List String := ["氨制冷压力容器、氨制冷压力管道的使用单位"]
def check_27101f8a98b3_32 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_27101f8a98b3_32 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "氨制冷压力容器、氨制冷压力管道的使用单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_27101f8a98b3_32 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_27101f8a98b3_32 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_27101f8a98b3_32 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_27101f8a98b3_32]
example : check_27101f8a98b3_32 "氨制冷压力容器、氨制冷压力管道的使用单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_27101f8a98b3_32 "氨制冷压力容器、氨制冷压力管道的使用单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_27101f8a98b3_32 "未列入" true true false (fun _ => true) = none := by decide
example : check_27101f8a98b3_32 "氨制冷压力容器、氨制冷压力管道的使用单位" true true true (fun _ => true) = none := by decide
example : check_27101f8a98b3_32 "氨制冷压力容器、氨制冷压力管道的使用单位" false true false (fun _ => true) = none := by decide

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第十四条（节选）　市、区县（自治县）人民政府及其有关部门应当面向人民生命健康
明示义务主体与共同条件
-/
def subjects_5d8cb914bc4c_14 : List String := ["市、区县（自治县）人民政府及其有关部门"]
def check_5d8cb914bc4c_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5d8cb914bc4c_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、区县（自治县）人民政府及其有关部门应当面向人民生命健康" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5d8cb914bc4c_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5d8cb914bc4c_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5d8cb914bc4c_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5d8cb914bc4c_14]
example : check_5d8cb914bc4c_14 "市、区县（自治县）人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5d8cb914bc4c_14 "市、区县（自治县）人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5d8cb914bc4c_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_5d8cb914bc4c_14 "市、区县（自治县）人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_5d8cb914bc4c_14 "市、区县（自治县）人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第四十五条（节选）　市、铁路沿线区县（自治县）人民政府及有关部门、铁路安全监管部门和铁路运输企业应当
明示义务主体与共同条件
-/
def subjects_a86ce9b2de09_45 : List String := ["市、铁路沿线区县（自治县）人民政府及有关部门、铁路安全监管部门和铁路运输企业"]
def check_a86ce9b2de09_45 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_a86ce9b2de09_45 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、铁路沿线区县（自治县）人民政府及有关部门、铁路安全监管部门和铁路运输企业应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_a86ce9b2de09_45 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_a86ce9b2de09_45 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_a86ce9b2de09_45 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_a86ce9b2de09_45]
example : check_a86ce9b2de09_45 "市、铁路沿线区县（自治县）人民政府及有关部门、铁路安全监管部门和铁路运输企业" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_a86ce9b2de09_45 "市、铁路沿线区县（自治县）人民政府及有关部门、铁路安全监管部门和铁路运输企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_a86ce9b2de09_45 "未列入" true true false (fun _ => true) = none := by decide
example : check_a86ce9b2de09_45 "市、铁路沿线区县（自治县）人民政府及有关部门、铁路安全监管部门和铁路运输企业" true true true (fun _ => true) = none := by decide
example : check_a86ce9b2de09_45 "市、铁路沿线区县（自治县）人民政府及有关部门、铁路安全监管部门和铁路运输企业" false true false (fun _ => true) = none := by decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第四十六条（节选）　市、区县（自治县）卫生部门应当
明示义务主体与共同条件
-/
def subjects_fc6ab9ce9327_46 : List String := ["市、区县（自治县）卫生部门"]
def check_fc6ab9ce9327_46 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_fc6ab9ce9327_46 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、区县（自治县）卫生部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_fc6ab9ce9327_46 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_fc6ab9ce9327_46 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_fc6ab9ce9327_46 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_fc6ab9ce9327_46]
example : check_fc6ab9ce9327_46 "市、区县（自治县）卫生部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_fc6ab9ce9327_46 "市、区县（自治县）卫生部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_fc6ab9ce9327_46 "未列入" true true false (fun _ => true) = none := by decide
example : check_fc6ab9ce9327_46 "市、区县（自治县）卫生部门" true true true (fun _ => true) = none := by decide
example : check_fc6ab9ce9327_46 "市、区县（自治县）卫生部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
