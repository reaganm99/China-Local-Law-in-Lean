import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第七十八条（节选）　各级人民政府和有关部门应当
明示义务主体与共同条件
-/
def subjects_d525f3e32ae3_78 : List String := ["各级人民政府和有关部门"]
def check_d525f3e32ae3_78 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d525f3e32ae3_78 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d525f3e32ae3_78 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d525f3e32ae3_78 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d525f3e32ae3_78 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d525f3e32ae3_78]
example : check_d525f3e32ae3_78 "各级人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d525f3e32ae3_78 "各级人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d525f3e32ae3_78 "未列入" true true false (fun _ => true) = none := by decide
example : check_d525f3e32ae3_78 "各级人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_d525f3e32ae3_78 "各级人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第四十二条（节选）　省和设区的市级人民政府应当
明示义务主体与共同条件
-/
def subjects_c60da1b0126d_42 : List String := ["省和设区的市级人民政府"]
def check_c60da1b0126d_42 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c60da1b0126d_42 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省和设区的市级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c60da1b0126d_42 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c60da1b0126d_42 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c60da1b0126d_42 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c60da1b0126d_42]
example : check_c60da1b0126d_42 "省和设区的市级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c60da1b0126d_42 "省和设区的市级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c60da1b0126d_42 "未列入" true true false (fun _ => true) = none := by decide
example : check_c60da1b0126d_42 "省和设区的市级人民政府" true true true (fun _ => true) = none := by decide
example : check_c60da1b0126d_42 "省和设区的市级人民政府" false true false (fun _ => true) = none := by decide

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第二十六条（节选）　铁路、煤炭、石油、交通、水利、监狱等有法定植树任务的部门应当
明示义务主体与共同条件
-/
def subjects_b4b01a578af5_26 : List String := ["铁路、煤炭、石油、交通、水利、监狱等有法定植树任务的部门"]
def check_b4b01a578af5_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b4b01a578af5_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "铁路、煤炭、石油、交通、水利、监狱等有法定植树任务的部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_b4b01a578af5_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b4b01a578af5_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b4b01a578af5_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b4b01a578af5_26]
example : check_b4b01a578af5_26 "铁路、煤炭、石油、交通、水利、监狱等有法定植树任务的部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_b4b01a578af5_26 "铁路、煤炭、石油、交通、水利、监狱等有法定植树任务的部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_b4b01a578af5_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_b4b01a578af5_26 "铁路、煤炭、石油、交通、水利、监狱等有法定植树任务的部门" true true true (fun _ => true) = none := by decide
example : check_b4b01a578af5_26 "铁路、煤炭、石油、交通、水利、监狱等有法定植树任务的部门" false true false (fun _ => true) = none := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第七条（节选）　国家机关、社会团体、企事业单位和其他组织应当
明示义务主体与共同条件
-/
def subjects_4291c2ce2b84_7 : List String := ["国家机关、社会团体、企事业单位和其他组织"]
def check_4291c2ce2b84_7 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_4291c2ce2b84_7 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "国家机关、社会团体、企事业单位和其他组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_4291c2ce2b84_7 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_4291c2ce2b84_7 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_4291c2ce2b84_7 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_4291c2ce2b84_7]
example : check_4291c2ce2b84_7 "国家机关、社会团体、企事业单位和其他组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_4291c2ce2b84_7 "国家机关、社会团体、企事业单位和其他组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_4291c2ce2b84_7 "未列入" true true false (fun _ => true) = none := by decide
example : check_4291c2ce2b84_7 "国家机关、社会团体、企事业单位和其他组织" true true true (fun _ => true) = none := by decide
example : check_4291c2ce2b84_7 "国家机关、社会团体、企事业单位和其他组织" false true false (fun _ => true) = none := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第四条（节选）　乡级人民政府、街道办事处应当
明示义务主体与共同条件
-/
def subjects_d327951cded6_4 : List String := ["乡级人民政府", "街道办事处"]
def check_d327951cded6_4 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d327951cded6_4 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡级人民政府、街道办事处应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d327951cded6_4 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d327951cded6_4 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d327951cded6_4 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d327951cded6_4]
example : check_d327951cded6_4 "乡级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d327951cded6_4 "街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d327951cded6_4 "未列入" true true false (fun _ => true) = none := by decide
example : check_d327951cded6_4 "乡级人民政府" true true true (fun _ => true) = none := by decide
example : check_d327951cded6_4 "乡级人民政府" false true false (fun _ => true) = none := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第三十一条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_d327951cded6_31 : List String := ["单位", "个人"]
def check_d327951cded6_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d327951cded6_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_d327951cded6_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d327951cded6_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d327951cded6_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d327951cded6_31]
example : check_d327951cded6_31 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_d327951cded6_31 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_d327951cded6_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_d327951cded6_31 "单位" true true true (fun _ => true) = none := by decide
example : check_d327951cded6_31 "单位" false true false (fun _ => true) = none := by decide

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第十条（节选）　父母或其他监护人有义务保障其抚养的学龄儿童按时入学，并受完规定年限的义务教育
明示义务主体与共同条件
-/
def subjects_32b7abce4e02_10 : List String := ["父母或其他监护人"]
def check_32b7abce4e02_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_32b7abce4e02_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "父母或其他监护人有义务保障其抚养的学龄儿童按时入学，并受完规定年限的义务教育" then "已记载履行" else "缺履行记录")
  else none
theorem rule_32b7abce4e02_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_32b7abce4e02_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_32b7abce4e02_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_32b7abce4e02_10]
example : check_32b7abce4e02_10 "父母或其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_32b7abce4e02_10 "父母或其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_32b7abce4e02_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_32b7abce4e02_10 "父母或其他监护人" true true true (fun _ => true) = none := by decide
example : check_32b7abce4e02_10 "父母或其他监护人" false true false (fun _ => true) = none := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第八条（节选）　省或者市级科学技术行政部门应当
明示义务主体与共同条件
-/
def subjects_ba49bb382bdf_8 : List String := ["省或者市级科学技术行政部门"]
def check_ba49bb382bdf_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ba49bb382bdf_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省或者市级科学技术行政部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ba49bb382bdf_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ba49bb382bdf_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ba49bb382bdf_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ba49bb382bdf_8]
example : check_ba49bb382bdf_8 "省或者市级科学技术行政部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ba49bb382bdf_8 "省或者市级科学技术行政部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ba49bb382bdf_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_ba49bb382bdf_8 "省或者市级科学技术行政部门" true true true (fun _ => true) = none := by decide
example : check_ba49bb382bdf_8 "省或者市级科学技术行政部门" false true false (fun _ => true) = none := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第二十九条（节选）　省和市级科学技术行政部门可以
行使选择权的主体范围
-/
def subjects_ba49bb382bdf_29 : List String := ["省和市级科学技术行政部门"]
def check_ba49bb382bdf_29 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ba49bb382bdf_29 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省和市级科学技术行政部门可以" then "已作选择" else "未作选择")
  else none
theorem rule_ba49bb382bdf_29 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ba49bb382bdf_29 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ba49bb382bdf_29 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ba49bb382bdf_29]
example : check_ba49bb382bdf_29 "省和市级科学技术行政部门" true true false (fun _ => true) = some "已作选择" := by decide
example : check_ba49bb382bdf_29 "省和市级科学技术行政部门" true true false (fun _ => false) = some "未作选择" := by decide
example : check_ba49bb382bdf_29 "未列入" true true false (fun _ => true) = none := by decide
example : check_ba49bb382bdf_29 "省和市级科学技术行政部门" true true true (fun _ => true) = none := by decide
example : check_ba49bb382bdf_29 "省和市级科学技术行政部门" false true false (fun _ => true) = none := by decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第二十六条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_6609f2a8cf6b_26 : List String := ["单位", "个人"]
def check_6609f2a8cf6b_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6609f2a8cf6b_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_6609f2a8cf6b_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6609f2a8cf6b_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6609f2a8cf6b_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6609f2a8cf6b_26]
example : check_6609f2a8cf6b_26 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_6609f2a8cf6b_26 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_6609f2a8cf6b_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_6609f2a8cf6b_26 "单位" true true true (fun _ => true) = none := by decide
example : check_6609f2a8cf6b_26 "单位" false true false (fun _ => true) = none := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文节选
第十四条（节选）　有关社区居民委员会、村民委员会应当
明示义务主体与共同条件
-/
def subjects_99e94f673fd2_14 : List String := ["有关社区居民委员会", "村民委员会"]
def check_99e94f673fd2_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_99e94f673fd2_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "有关社区居民委员会、村民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_99e94f673fd2_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_99e94f673fd2_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_99e94f673fd2_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_99e94f673fd2_14]
example : check_99e94f673fd2_14 "有关社区居民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_99e94f673fd2_14 "村民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_99e94f673fd2_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_99e94f673fd2_14 "有关社区居民委员会" true true true (fun _ => true) = none := by decide
example : check_99e94f673fd2_14 "有关社区居民委员会" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
