import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第四十八条（节选）　旗县级以上人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_ee63266b09b3_48 : List String := ["旗县级以上人民政府及其有关部门"]
def check_ee63266b09b3_48 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ee63266b09b3_48 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "旗县级以上人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ee63266b09b3_48 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ee63266b09b3_48 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ee63266b09b3_48 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ee63266b09b3_48]
example : check_ee63266b09b3_48 "旗县级以上人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ee63266b09b3_48 "旗县级以上人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ee63266b09b3_48 "未列入" true true false (fun _ => true) = none := by decide
example : check_ee63266b09b3_48 "旗县级以上人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_ee63266b09b3_48 "旗县级以上人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第七条（节选）　各级人民政府及其有关部门、新闻媒体应当
明示义务主体与共同条件
-/
def subjects_5ece0de69ede_7 : List String := ["各级人民政府及其有关部门、新闻媒体"]
def check_5ece0de69ede_7 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5ece0de69ede_7 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及其有关部门、新闻媒体应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5ece0de69ede_7 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5ece0de69ede_7 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5ece0de69ede_7 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5ece0de69ede_7]
example : check_5ece0de69ede_7 "各级人民政府及其有关部门、新闻媒体" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5ece0de69ede_7 "各级人民政府及其有关部门、新闻媒体" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5ece0de69ede_7 "未列入" true true false (fun _ => true) = none := by decide
example : check_5ece0de69ede_7 "各级人民政府及其有关部门、新闻媒体" true true true (fun _ => true) = none := by decide
example : check_5ece0de69ede_7 "各级人民政府及其有关部门、新闻媒体" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第十八条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_5ece0de69ede_18 : List String := ["单位", "个人"]
def check_5ece0de69ede_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5ece0de69ede_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_5ece0de69ede_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5ece0de69ede_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5ece0de69ede_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5ece0de69ede_18]
example : check_5ece0de69ede_18 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_5ece0de69ede_18 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_5ece0de69ede_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_5ece0de69ede_18 "单位" true true true (fun _ => true) = none := by decide
example : check_5ece0de69ede_18 "单位" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第十八条（节选）　有关单位应当及时受理
明示义务主体与共同条件
-/
def subjects_ac0b4c0a419e_18 : List String := ["有关单位"]
def check_ac0b4c0a419e_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ac0b4c0a419e_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "有关单位应当及时受理" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ac0b4c0a419e_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ac0b4c0a419e_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ac0b4c0a419e_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ac0b4c0a419e_18]
example : check_ac0b4c0a419e_18 "有关单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ac0b4c0a419e_18 "有关单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ac0b4c0a419e_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_ac0b4c0a419e_18 "有关单位" true true true (fun _ => true) = none := by decide
example : check_ac0b4c0a419e_18 "有关单位" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第二十二条（节选）　各级人民政府农牧主管部门负责
明示办理主体与职责范围
-/
def subjects_d67b3554f5c8_22 : List String := ["各级人民政府农牧主管部门"]
def check_d67b3554f5c8_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d67b3554f5c8_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府农牧主管部门负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_d67b3554f5c8_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d67b3554f5c8_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d67b3554f5c8_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d67b3554f5c8_22]
example : check_d67b3554f5c8_22 "各级人民政府农牧主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_d67b3554f5c8_22 "各级人民政府农牧主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_d67b3554f5c8_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_d67b3554f5c8_22 "各级人民政府农牧主管部门" true true true (fun _ => true) = none := by decide
example : check_d67b3554f5c8_22 "各级人民政府农牧主管部门" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第六十三条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_d4b55fb3a4a9_63 : List String := ["单位", "个人"]
def check_d4b55fb3a4a9_63 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d4b55fb3a4a9_63 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_d4b55fb3a4a9_63 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d4b55fb3a4a9_63 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d4b55fb3a4a9_63 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d4b55fb3a4a9_63]
example : check_d4b55fb3a4a9_63 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_d4b55fb3a4a9_63 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_d4b55fb3a4a9_63 "未列入" true true false (fun _ => true) = none := by decide
example : check_d4b55fb3a4a9_63 "单位" true true true (fun _ => true) = none := by decide
example : check_d4b55fb3a4a9_63 "单位" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第二十九条（节选）　自治区人民政府及发展改革、工业和信息化、教育、科技、数据管理等有关部门应当
明示义务主体与共同条件
-/
def subjects_dcd531c30732_29 : List String := ["自治区人民政府及发展改革、工业和信息化、教育、科技、数据管理等有关部门"]
def check_dcd531c30732_29 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_dcd531c30732_29 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治区人民政府及发展改革、工业和信息化、教育、科技、数据管理等有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_dcd531c30732_29 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_dcd531c30732_29 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_dcd531c30732_29 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_dcd531c30732_29]
example : check_dcd531c30732_29 "自治区人民政府及发展改革、工业和信息化、教育、科技、数据管理等有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_dcd531c30732_29 "自治区人民政府及发展改革、工业和信息化、教育、科技、数据管理等有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_dcd531c30732_29 "未列入" true true false (fun _ => true) = none := by decide
example : check_dcd531c30732_29 "自治区人民政府及发展改革、工业和信息化、教育、科技、数据管理等有关部门" true true true (fun _ => true) = none := by decide
example : check_dcd531c30732_29 "自治区人民政府及发展改革、工业和信息化、教育、科技、数据管理等有关部门" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第五十条（节选）　开展边境旅游地区的旗县级以上人民政府应当
明示义务主体与共同条件
-/
def subjects_0a3696357db0_50 : List String := ["开展边境旅游地区的旗县级以上人民政府"]
def check_0a3696357db0_50 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0a3696357db0_50 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "开展边境旅游地区的旗县级以上人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0a3696357db0_50 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0a3696357db0_50 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0a3696357db0_50 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0a3696357db0_50]
example : check_0a3696357db0_50 "开展边境旅游地区的旗县级以上人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0a3696357db0_50 "开展边境旅游地区的旗县级以上人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0a3696357db0_50 "未列入" true true false (fun _ => true) = none := by decide
example : check_0a3696357db0_50 "开展边境旅游地区的旗县级以上人民政府" true true true (fun _ => true) = none := by decide
example : check_0a3696357db0_50 "开展边境旅游地区的旗县级以上人民政府" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第二十一条（节选）　机关、团体、企业、事业单位和其他组织应当
明示义务主体与共同条件
-/
def subjects_f1006d1b24f5_21 : List String := ["机关、团体、企业、事业单位和其他组织"]
def check_f1006d1b24f5_21 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f1006d1b24f5_21 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "机关、团体、企业、事业单位和其他组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_f1006d1b24f5_21 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f1006d1b24f5_21 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f1006d1b24f5_21 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f1006d1b24f5_21]
example : check_f1006d1b24f5_21 "机关、团体、企业、事业单位和其他组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_f1006d1b24f5_21 "机关、团体、企业、事业单位和其他组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_f1006d1b24f5_21 "未列入" true true false (fun _ => true) = none := by decide
example : check_f1006d1b24f5_21 "机关、团体、企业、事业单位和其他组织" true true true (fun _ => true) = none := by decide
example : check_f1006d1b24f5_21 "机关、团体、企业、事业单位和其他组织" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第十三条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_cf1ce8b61574_13 : List String := ["单位", "个人"]
def check_cf1ce8b61574_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_cf1ce8b61574_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_cf1ce8b61574_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_cf1ce8b61574_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_cf1ce8b61574_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_cf1ce8b61574_13]
example : check_cf1ce8b61574_13 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_cf1ce8b61574_13 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_cf1ce8b61574_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_cf1ce8b61574_13 "单位" true true true (fun _ => true) = none := by decide
example : check_cf1ce8b61574_13 "单位" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第三十七条（节选）　苏木乡镇人民政府、街道办事处应当
明示义务主体与共同条件
-/
def subjects_ebdd3694c9a4_37 : List String := ["苏木乡镇人民政府", "街道办事处"]
def check_ebdd3694c9a4_37 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ebdd3694c9a4_37 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "苏木乡镇人民政府、街道办事处应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ebdd3694c9a4_37 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ebdd3694c9a4_37 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ebdd3694c9a4_37 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ebdd3694c9a4_37]
example : check_ebdd3694c9a4_37 "苏木乡镇人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ebdd3694c9a4_37 "街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ebdd3694c9a4_37 "未列入" true true false (fun _ => true) = none := by decide
example : check_ebdd3694c9a4_37 "苏木乡镇人民政府" true true true (fun _ => true) = none := by decide
example : check_ebdd3694c9a4_37 "苏木乡镇人民政府" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第三十八条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_af706742a885_38 : List String := ["单位", "个人"]
def check_af706742a885_38 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_af706742a885_38 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_af706742a885_38 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_af706742a885_38 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_af706742a885_38 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_af706742a885_38]
example : check_af706742a885_38 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_af706742a885_38 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_af706742a885_38 "未列入" true true false (fun _ => true) = none := by decide
example : check_af706742a885_38 "单位" true true true (fun _ => true) = none := by decide
example : check_af706742a885_38 "单位" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第五十一条（节选）　旗县级以上人民政府卫生、工商、价格、质量技术监督等有关部门应当
明示义务主体与共同条件
-/
def subjects_92768b507d8b_51 : List String := ["旗县级以上人民政府卫生、工商、价格、质量技术监督等有关部门"]
def check_92768b507d8b_51 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_92768b507d8b_51 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "旗县级以上人民政府卫生、工商、价格、质量技术监督等有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_92768b507d8b_51 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_92768b507d8b_51 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_92768b507d8b_51 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_92768b507d8b_51]
example : check_92768b507d8b_51 "旗县级以上人民政府卫生、工商、价格、质量技术监督等有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_92768b507d8b_51 "旗县级以上人民政府卫生、工商、价格、质量技术监督等有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_92768b507d8b_51 "未列入" true true false (fun _ => true) = none := by decide
example : check_92768b507d8b_51 "旗县级以上人民政府卫生、工商、价格、质量技术监督等有关部门" true true true (fun _ => true) = none := by decide
example : check_92768b507d8b_51 "旗县级以上人民政府卫生、工商、价格、质量技术监督等有关部门" false true false (fun _ => true) = none := by decide

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第二十条（节选）　各级人民政府、各部门、各单位应当
明示义务主体与共同条件
-/
def subjects_dab818efd14d_20 : List String := ["各级人民政府、各部门、各单位"]
def check_dab818efd14d_20 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_dab818efd14d_20 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府、各部门、各单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_dab818efd14d_20 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_dab818efd14d_20 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_dab818efd14d_20 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_dab818efd14d_20]
example : check_dab818efd14d_20 "各级人民政府、各部门、各单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_dab818efd14d_20 "各级人民政府、各部门、各单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_dab818efd14d_20 "未列入" true true false (fun _ => true) = none := by decide
example : check_dab818efd14d_20 "各级人民政府、各部门、各单位" true true true (fun _ => true) = none := by decide
example : check_dab818efd14d_20 "各级人民政府、各部门、各单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
