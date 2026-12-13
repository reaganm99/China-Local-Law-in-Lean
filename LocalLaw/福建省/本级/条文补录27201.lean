import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第八条（节选）　任何单位和个人应当
明示义务主体与共同条件
-/
def subjects_1a48c0d79d73_8 : List String := ["单位", "个人"]
def check_1a48c0d79d73_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1a48c0d79d73_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_1a48c0d79d73_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1a48c0d79d73_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1a48c0d79d73_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1a48c0d79d73_8]
example : check_1a48c0d79d73_8 "单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_1a48c0d79d73_8 "个人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_1a48c0d79d73_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_1a48c0d79d73_8 "单位" true true true (fun _ => true) = none := by decide
example : check_1a48c0d79d73_8 "单位" false true false (fun _ => true) = none := by decide

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第十六条（节选）　县级以上地方人民政府及其有关部门应当严格落实各项减轻企业负担的政策措施
明示义务主体与共同条件
-/
def subjects_4cd3ec951b68_16 : List String := ["县级以上地方人民政府及其有关部门"]
def check_4cd3ec951b68_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_4cd3ec951b68_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上地方人民政府及其有关部门应当严格落实各项减轻企业负担的政策措施" then "已记载履行" else "缺履行记录")
  else none
theorem rule_4cd3ec951b68_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_4cd3ec951b68_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_4cd3ec951b68_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_4cd3ec951b68_16]
example : check_4cd3ec951b68_16 "县级以上地方人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_4cd3ec951b68_16 "县级以上地方人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_4cd3ec951b68_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_4cd3ec951b68_16 "县级以上地方人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_4cd3ec951b68_16 "县级以上地方人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第十五条（节选）　教育、人力资源主管部门及有关部门应当
明示义务主体与共同条件
-/
def subjects_63bd457f2811_15 : List String := ["教育、人力资源主管部门及有关部门"]
def check_63bd457f2811_15 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_63bd457f2811_15 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "教育、人力资源主管部门及有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_63bd457f2811_15 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_63bd457f2811_15 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_63bd457f2811_15 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_63bd457f2811_15]
example : check_63bd457f2811_15 "教育、人力资源主管部门及有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_63bd457f2811_15 "教育、人力资源主管部门及有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_63bd457f2811_15 "未列入" true true false (fun _ => true) = none := by decide
example : check_63bd457f2811_15 "教育、人力资源主管部门及有关部门" true true true (fun _ => true) = none := by decide
example : check_63bd457f2811_15 "教育、人力资源主管部门及有关部门" false true false (fun _ => true) = none := by decide

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第十六条（节选）　县级以上地方人民政府农业农村、海洋与渔业、林业主管部门应当
明示义务主体与共同条件
-/
def subjects_7638779670e2_16 : List String := ["县级以上地方人民政府农业农村、海洋与渔业、林业主管部门"]
def check_7638779670e2_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7638779670e2_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上地方人民政府农业农村、海洋与渔业、林业主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_7638779670e2_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7638779670e2_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7638779670e2_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7638779670e2_16]
example : check_7638779670e2_16 "县级以上地方人民政府农业农村、海洋与渔业、林业主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_7638779670e2_16 "县级以上地方人民政府农业农村、海洋与渔业、林业主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_7638779670e2_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_7638779670e2_16 "县级以上地方人民政府农业农村、海洋与渔业、林业主管部门" true true true (fun _ => true) = none := by decide
example : check_7638779670e2_16 "县级以上地方人民政府农业农村、海洋与渔业、林业主管部门" false true false (fun _ => true) = none := by decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第二十二条（节选）　餐饮、娱乐、住宿等服务性企业应当
明示义务主体与共同条件
-/
def subjects_d29a035b8004_22 : List String := ["餐饮、娱乐、住宿等服务性企业"]
def check_d29a035b8004_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d29a035b8004_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "餐饮、娱乐、住宿等服务性企业应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d29a035b8004_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d29a035b8004_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d29a035b8004_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d29a035b8004_22]
example : check_d29a035b8004_22 "餐饮、娱乐、住宿等服务性企业" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d29a035b8004_22 "餐饮、娱乐、住宿等服务性企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d29a035b8004_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_d29a035b8004_22 "餐饮、娱乐、住宿等服务性企业" true true true (fun _ => true) = none := by decide
example : check_d29a035b8004_22 "餐饮、娱乐、住宿等服务性企业" false true false (fun _ => true) = none := by decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第四十二条（节选）　高速公路管理机构或者经营单位应当
明示义务主体与共同条件
-/
def subjects_cfc84faa2a5f_42 : List String := ["高速公路管理机构", "经营单位"]
def check_cfc84faa2a5f_42 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_cfc84faa2a5f_42 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "高速公路管理机构或者经营单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_cfc84faa2a5f_42 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_cfc84faa2a5f_42 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_cfc84faa2a5f_42 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_cfc84faa2a5f_42]
example : check_cfc84faa2a5f_42 "高速公路管理机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_cfc84faa2a5f_42 "经营单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_cfc84faa2a5f_42 "未列入" true true false (fun _ => true) = none := by decide
example : check_cfc84faa2a5f_42 "高速公路管理机构" true true true (fun _ => true) = none := by decide
example : check_cfc84faa2a5f_42 "高速公路管理机构" false true false (fun _ => true) = none := by decide

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第十七条（节选）　县（市、区）人民政府征兵办公室应当
明示义务主体与共同条件
-/
def subjects_39a786f2b6fd_17 : List String := ["县（市、区）人民政府征兵办公室"]
def check_39a786f2b6fd_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_39a786f2b6fd_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县（市、区）人民政府征兵办公室应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_39a786f2b6fd_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_39a786f2b6fd_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_39a786f2b6fd_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_39a786f2b6fd_17]
example : check_39a786f2b6fd_17 "县（市、区）人民政府征兵办公室" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_39a786f2b6fd_17 "县（市、区）人民政府征兵办公室" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_39a786f2b6fd_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_39a786f2b6fd_17 "县（市、区）人民政府征兵办公室" true true true (fun _ => true) = none := by decide
example : check_39a786f2b6fd_17 "县（市、区）人民政府征兵办公室" false true false (fun _ => true) = none := by decide

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当
明示义务主体与共同条件
-/
def subjects_db4030f7699c_12 : List String := ["未成年人的父母或者其他监护人"]
def check_db4030f7699c_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_db4030f7699c_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "未成年人的父母或者其他监护人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_db4030f7699c_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_db4030f7699c_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_db4030f7699c_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_db4030f7699c_12]
example : check_db4030f7699c_12 "未成年人的父母或者其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_db4030f7699c_12 "未成年人的父母或者其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_db4030f7699c_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_db4030f7699c_12 "未成年人的父母或者其他监护人" true true true (fun _ => true) = none := by decide
example : check_db4030f7699c_12 "未成年人的父母或者其他监护人" false true false (fun _ => true) = none := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第四十五条（节选）　县级以上地方人民政府及其林业主管部门应当
明示义务主体与共同条件
-/
def subjects_cdf282c000bd_45 : List String := ["县级以上地方人民政府及其林业主管部门"]
def check_cdf282c000bd_45 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_cdf282c000bd_45 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上地方人民政府及其林业主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_cdf282c000bd_45 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_cdf282c000bd_45 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_cdf282c000bd_45 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_cdf282c000bd_45]
example : check_cdf282c000bd_45 "县级以上地方人民政府及其林业主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_cdf282c000bd_45 "县级以上地方人民政府及其林业主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_cdf282c000bd_45 "未列入" true true false (fun _ => true) = none := by decide
example : check_cdf282c000bd_45 "县级以上地方人民政府及其林业主管部门" true true true (fun _ => true) = none := by decide
example : check_cdf282c000bd_45 "县级以上地方人民政府及其林业主管部门" false true false (fun _ => true) = none := by decide

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第二十三条（节选）　沿海县级以上地方人民政府林业主管部门负责
明示办理主体与职责范围
-/
def subjects_dadd7591e1dd_23 : List String := ["沿海县级以上地方人民政府林业主管部门"]
def check_dadd7591e1dd_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_dadd7591e1dd_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "沿海县级以上地方人民政府林业主管部门负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_dadd7591e1dd_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_dadd7591e1dd_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_dadd7591e1dd_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_dadd7591e1dd_23]
example : check_dadd7591e1dd_23 "沿海县级以上地方人民政府林业主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_dadd7591e1dd_23 "沿海县级以上地方人民政府林业主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_dadd7591e1dd_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_dadd7591e1dd_23 "沿海县级以上地方人民政府林业主管部门" true true true (fun _ => true) = none := by decide
example : check_dadd7591e1dd_23 "沿海县级以上地方人民政府林业主管部门" false true false (fun _ => true) = none := by decide

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第三十一条（节选）　省人民政府及沿海设区的市、县（市、区）人民政府应当
明示义务主体与共同条件
-/
def subjects_f2574a4b8563_31 : List String := ["省人民政府及沿海设区的市、县（市、区）人民政府"]
def check_f2574a4b8563_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f2574a4b8563_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省人民政府及沿海设区的市、县（市、区）人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_f2574a4b8563_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f2574a4b8563_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f2574a4b8563_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f2574a4b8563_31]
example : check_f2574a4b8563_31 "省人民政府及沿海设区的市、县（市、区）人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_f2574a4b8563_31 "省人民政府及沿海设区的市、县（市、区）人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_f2574a4b8563_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_f2574a4b8563_31 "省人民政府及沿海设区的市、县（市、区）人民政府" true true true (fun _ => true) = none := by decide
example : check_f2574a4b8563_31 "省人民政府及沿海设区的市、县（市、区）人民政府" false true false (fun _ => true) = none := by decide

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第四十七条（节选）　卫生健康、市场监督管理、药品监督管理等有关部门应当
明示义务主体与共同条件
-/
def subjects_184ed64d7549_47 : List String := ["卫生健康、市场监督管理、药品监督管理等有关部门"]
def check_184ed64d7549_47 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_184ed64d7549_47 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "卫生健康、市场监督管理、药品监督管理等有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_184ed64d7549_47 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_184ed64d7549_47 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_184ed64d7549_47 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_184ed64d7549_47]
example : check_184ed64d7549_47 "卫生健康、市场监督管理、药品监督管理等有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_184ed64d7549_47 "卫生健康、市场监督管理、药品监督管理等有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_184ed64d7549_47 "未列入" true true false (fun _ => true) = none := by decide
example : check_184ed64d7549_47 "卫生健康、市场监督管理、药品监督管理等有关部门" true true true (fun _ => true) = none := by decide
example : check_184ed64d7549_47 "卫生健康、市场监督管理、药品监督管理等有关部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
