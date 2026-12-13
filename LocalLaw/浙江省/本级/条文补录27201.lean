import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第四十四条（节选）　县级以上人民政府及其农业农村、林业等主管部门应当
明示义务主体与共同条件
-/
def subjects_309bb9be6370_44 : List String := ["县级以上人民政府及其农业农村、林业等主管部门"]
def check_309bb9be6370_44 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_309bb9be6370_44 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其农业农村、林业等主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_309bb9be6370_44 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_309bb9be6370_44 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_309bb9be6370_44 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_309bb9be6370_44]
example : check_309bb9be6370_44 "县级以上人民政府及其农业农村、林业等主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_309bb9be6370_44 "县级以上人民政府及其农业农村、林业等主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_309bb9be6370_44 "未列入" true true false (fun _ => true) = none := by decide
example : check_309bb9be6370_44 "县级以上人民政府及其农业农村、林业等主管部门" true true true (fun _ => true) = none := by decide
example : check_309bb9be6370_44 "县级以上人民政府及其农业农村、林业等主管部门" false true false (fun _ => true) = none := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第三十九条（节选）　设区的市燃气主管部门和县（市、区）人民政府确定的部门负责
明示办理主体与职责范围
-/
def subjects_b5167ffa0dff_39 : List String := ["设区的市燃气主管部门和县（市、区）人民政府确定的部门"]
def check_b5167ffa0dff_39 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b5167ffa0dff_39 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "设区的市燃气主管部门和县（市、区）人民政府确定的部门负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_b5167ffa0dff_39 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b5167ffa0dff_39 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b5167ffa0dff_39 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b5167ffa0dff_39]
example : check_b5167ffa0dff_39 "设区的市燃气主管部门和县（市、区）人民政府确定的部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_b5167ffa0dff_39 "设区的市燃气主管部门和县（市、区）人民政府确定的部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_b5167ffa0dff_39 "未列入" true true false (fun _ => true) = none := by decide
example : check_b5167ffa0dff_39 "设区的市燃气主管部门和县（市、区）人民政府确定的部门" true true true (fun _ => true) = none := by decide
example : check_b5167ffa0dff_39 "设区的市燃气主管部门和县（市、区）人民政府确定的部门" false true false (fun _ => true) = none := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第二十三条（节选）　（三）自然保护区、风景名胜区、森林公园管理机构负责
明示办理主体与职责范围
-/
def subjects_8c7969bfd8c5_23 : List String := ["（三）自然保护区、风景名胜区、森林公园管理机构"]
def check_8c7969bfd8c5_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8c7969bfd8c5_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "（三）自然保护区、风景名胜区、森林公园管理机构负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_8c7969bfd8c5_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8c7969bfd8c5_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8c7969bfd8c5_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8c7969bfd8c5_23]
example : check_8c7969bfd8c5_23 "（三）自然保护区、风景名胜区、森林公园管理机构" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_8c7969bfd8c5_23 "（三）自然保护区、风景名胜区、森林公园管理机构" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_8c7969bfd8c5_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_8c7969bfd8c5_23 "（三）自然保护区、风景名胜区、森林公园管理机构" true true true (fun _ => true) = none := by decide
example : check_8c7969bfd8c5_23 "（三）自然保护区、风景名胜区、森林公园管理机构" false true false (fun _ => true) = none := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第二十六条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_1c112990b7c6_26 : List String := ["各级人民政府"]
def check_1c112990b7c6_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1c112990b7c6_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_1c112990b7c6_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1c112990b7c6_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1c112990b7c6_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1c112990b7c6_26]
example : check_1c112990b7c6_26 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_1c112990b7c6_26 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_1c112990b7c6_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_1c112990b7c6_26 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_1c112990b7c6_26 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第五十五条（节选）　沿海设区的市、县（市、区）人民政府应当
明示义务主体与共同条件
-/
def subjects_b83d6c81f783_55 : List String := ["沿海设区的市、县（市、区）人民政府"]
def check_b83d6c81f783_55 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b83d6c81f783_55 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "沿海设区的市、县（市、区）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_b83d6c81f783_55 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b83d6c81f783_55 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b83d6c81f783_55 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b83d6c81f783_55]
example : check_b83d6c81f783_55 "沿海设区的市、县（市、区）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_b83d6c81f783_55 "沿海设区的市、县（市、区）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_b83d6c81f783_55 "未列入" true true false (fun _ => true) = none := by decide
example : check_b83d6c81f783_55 "沿海设区的市、县（市、区）人民政府" true true true (fun _ => true) = none := by decide
example : check_b83d6c81f783_55 "沿海设区的市、县（市、区）人民政府" false true false (fun _ => true) = none := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第二十二条（节选）　海关、税务、金融监督管理、外汇管理等部门应当
明示义务主体与共同条件
-/
def subjects_c1d8ab18291e_22 : List String := ["海关、税务、金融监督管理、外汇管理等部门"]
def check_c1d8ab18291e_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c1d8ab18291e_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "海关、税务、金融监督管理、外汇管理等部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c1d8ab18291e_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c1d8ab18291e_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c1d8ab18291e_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c1d8ab18291e_22]
example : check_c1d8ab18291e_22 "海关、税务、金融监督管理、外汇管理等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c1d8ab18291e_22 "海关、税务、金融监督管理、外汇管理等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c1d8ab18291e_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_c1d8ab18291e_22 "海关、税务、金融监督管理、外汇管理等部门" true true true (fun _ => true) = none := by decide
example : check_c1d8ab18291e_22 "海关、税务、金融监督管理、外汇管理等部门" false true false (fun _ => true) = none := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第三十七条（节选）　居民委员会、村民委员会应当
明示义务主体与共同条件
-/
def subjects_c27d52a2c860_37 : List String := ["居民委员会", "村民委员会"]
def check_c27d52a2c860_37 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c27d52a2c860_37 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "居民委员会、村民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c27d52a2c860_37 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c27d52a2c860_37 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c27d52a2c860_37 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c27d52a2c860_37]
example : check_c27d52a2c860_37 "居民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c27d52a2c860_37 "村民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c27d52a2c860_37 "未列入" true true false (fun _ => true) = none := by decide
example : check_c27d52a2c860_37 "居民委员会" true true true (fun _ => true) = none := by decide
example : check_c27d52a2c860_37 "居民委员会" false true false (fun _ => true) = none := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第十一条（节选）　驾驶人员或者其他工作人员应当
明示义务主体与共同条件
-/
def subjects_d5b278273081_11 : List String := ["驾驶人员或者其他工作人员"]
def check_d5b278273081_11 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d5b278273081_11 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "驾驶人员或者其他工作人员应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d5b278273081_11 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d5b278273081_11 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d5b278273081_11 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d5b278273081_11]
example : check_d5b278273081_11 "驾驶人员或者其他工作人员" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d5b278273081_11 "驾驶人员或者其他工作人员" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d5b278273081_11 "未列入" true true false (fun _ => true) = none := by decide
example : check_d5b278273081_11 "驾驶人员或者其他工作人员" true true true (fun _ => true) = none := by decide
example : check_d5b278273081_11 "驾驶人员或者其他工作人员" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
