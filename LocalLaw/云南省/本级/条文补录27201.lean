import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第四十二条（节选）　县级以上人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_dbcf27b4b922_42 : List String := ["县级以上人民政府及其有关部门"]
def check_dbcf27b4b922_42 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_dbcf27b4b922_42 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_dbcf27b4b922_42 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_dbcf27b4b922_42 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_dbcf27b4b922_42 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_dbcf27b4b922_42]
example : check_dbcf27b4b922_42 "县级以上人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_dbcf27b4b922_42 "县级以上人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_dbcf27b4b922_42 "未列入" true true false (fun _ => true) = none := by decide
example : check_dbcf27b4b922_42 "县级以上人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_dbcf27b4b922_42 "县级以上人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第三条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_423421a802a5_3 : List String := ["各级人民政府"]
def check_423421a802a5_3 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_423421a802a5_3 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_423421a802a5_3 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_423421a802a5_3 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_423421a802a5_3 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_423421a802a5_3]
example : check_423421a802a5_3 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_423421a802a5_3 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_423421a802a5_3 "未列入" true true false (fun _ => true) = none := by decide
example : check_423421a802a5_3 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_423421a802a5_3 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第二十二条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_423421a802a5_22 : List String := ["单位", "个人"]
def check_423421a802a5_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_423421a802a5_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_423421a802a5_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_423421a802a5_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_423421a802a5_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_423421a802a5_22]
example : check_423421a802a5_22 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_423421a802a5_22 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_423421a802a5_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_423421a802a5_22 "单位" true true true (fun _ => true) = none := by decide
example : check_423421a802a5_22 "单位" false true false (fun _ => true) = none := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第二十四条（节选）　接到家庭暴力投诉、反映或者求助的单位应当
明示义务主体与共同条件
-/
def subjects_169c35ea7c19_24 : List String := ["接到家庭暴力投诉、反映或者求助的单位"]
def check_169c35ea7c19_24 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_169c35ea7c19_24 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "接到家庭暴力投诉、反映或者求助的单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_169c35ea7c19_24 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_169c35ea7c19_24 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_169c35ea7c19_24 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_169c35ea7c19_24]
example : check_169c35ea7c19_24 "接到家庭暴力投诉、反映或者求助的单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_169c35ea7c19_24 "接到家庭暴力投诉、反映或者求助的单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_169c35ea7c19_24 "未列入" true true false (fun _ => true) = none := by decide
example : check_169c35ea7c19_24 "接到家庭暴力投诉、反映或者求助的单位" true true true (fun _ => true) = none := by decide
example : check_169c35ea7c19_24 "接到家庭暴力投诉、反映或者求助的单位" false true false (fun _ => true) = none := by decide

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第二十六条（节选）　学校应当遵循学生身心发展规律
明示义务主体与共同条件
-/
def subjects_97b28c9ae061_26 : List String := ["学校"]
def check_97b28c9ae061_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_97b28c9ae061_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "学校应当遵循学生身心发展规律" then "已记载履行" else "缺履行记录")
  else none
theorem rule_97b28c9ae061_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_97b28c9ae061_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_97b28c9ae061_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_97b28c9ae061_26]
example : check_97b28c9ae061_26 "学校" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_97b28c9ae061_26 "学校" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_97b28c9ae061_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_97b28c9ae061_26 "学校" true true true (fun _ => true) = none := by decide
example : check_97b28c9ae061_26 "学校" false true false (fun _ => true) = none := by decide

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第八条（节选）　森林、林木、林地经营单位和个人负责
明示办理主体与职责范围
-/
def subjects_329dec0875f5_8 : List String := ["森林、林木、林地经营单位和个人"]
def check_329dec0875f5_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_329dec0875f5_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "森林、林木、林地经营单位和个人负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_329dec0875f5_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_329dec0875f5_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_329dec0875f5_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_329dec0875f5_8]
example : check_329dec0875f5_8 "森林、林木、林地经营单位和个人" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_329dec0875f5_8 "森林、林木、林地经营单位和个人" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_329dec0875f5_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_329dec0875f5_8 "森林、林木、林地经营单位和个人" true true true (fun _ => true) = none := by decide
example : check_329dec0875f5_8 "森林、林木、林地经营单位和个人" false true false (fun _ => true) = none := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处应当
明示义务主体与共同条件
-/
def subjects_0b7bf317dc4a_33 : List String := ["乡镇人民政府", "街道办事处"]
def check_0b7bf317dc4a_33 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0b7bf317dc4a_33 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇人民政府、街道办事处应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0b7bf317dc4a_33 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0b7bf317dc4a_33 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0b7bf317dc4a_33 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0b7bf317dc4a_33]
example : check_0b7bf317dc4a_33 "乡镇人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0b7bf317dc4a_33 "街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0b7bf317dc4a_33 "未列入" true true false (fun _ => true) = none := by decide
example : check_0b7bf317dc4a_33 "乡镇人民政府" true true true (fun _ => true) = none := by decide
example : check_0b7bf317dc4a_33 "乡镇人民政府" false true false (fun _ => true) = none := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第五十一条（节选）　县级以上人民政府及商务、海关等有关行政主管部门应当
明示义务主体与共同条件
-/
def subjects_0b7bf317dc4a_51 : List String := ["县级以上人民政府及商务、海关等有关行政主管部门"]
def check_0b7bf317dc4a_51 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0b7bf317dc4a_51 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及商务、海关等有关行政主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0b7bf317dc4a_51 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0b7bf317dc4a_51 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0b7bf317dc4a_51 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0b7bf317dc4a_51]
example : check_0b7bf317dc4a_51 "县级以上人民政府及商务、海关等有关行政主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0b7bf317dc4a_51 "县级以上人民政府及商务、海关等有关行政主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0b7bf317dc4a_51 "未列入" true true false (fun _ => true) = none := by decide
example : check_0b7bf317dc4a_51 "县级以上人民政府及商务、海关等有关行政主管部门" true true true (fun _ => true) = none := by decide
example : check_0b7bf317dc4a_51 "县级以上人民政府及商务、海关等有关行政主管部门" false true false (fun _ => true) = none := by decide

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第十条（节选）　县级以上人民政府科学技术行政部门、科学技术协会及其他有关单位应当
明示义务主体与共同条件
-/
def subjects_38bcbcf0f3e8_10 : List String := ["县级以上人民政府科学技术行政部门、科学技术协会及其他有关单位"]
def check_38bcbcf0f3e8_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_38bcbcf0f3e8_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府科学技术行政部门、科学技术协会及其他有关单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_38bcbcf0f3e8_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_38bcbcf0f3e8_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_38bcbcf0f3e8_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_38bcbcf0f3e8_10]
example : check_38bcbcf0f3e8_10 "县级以上人民政府科学技术行政部门、科学技术协会及其他有关单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_38bcbcf0f3e8_10 "县级以上人民政府科学技术行政部门、科学技术协会及其他有关单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_38bcbcf0f3e8_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_38bcbcf0f3e8_10 "县级以上人民政府科学技术行政部门、科学技术协会及其他有关单位" true true true (fun _ => true) = none := by decide
example : check_38bcbcf0f3e8_10 "县级以上人民政府科学技术行政部门、科学技术协会及其他有关单位" false true false (fun _ => true) = none := by decide

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第十四条（节选）　居民委员会和社区组织应当
明示义务主体与共同条件
-/
def subjects_38bcbcf0f3e8_14 : List String := ["居民委员会和社区组织"]
def check_38bcbcf0f3e8_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_38bcbcf0f3e8_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "居民委员会和社区组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_38bcbcf0f3e8_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_38bcbcf0f3e8_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_38bcbcf0f3e8_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_38bcbcf0f3e8_14]
example : check_38bcbcf0f3e8_14 "居民委员会和社区组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_38bcbcf0f3e8_14 "居民委员会和社区组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_38bcbcf0f3e8_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_38bcbcf0f3e8_14 "居民委员会和社区组织" true true true (fun _ => true) = none := by decide
example : check_38bcbcf0f3e8_14 "居民委员会和社区组织" false true false (fun _ => true) = none := by decide

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第二十条（节选）　各级林业、城市建设行政主管部门或者园林部门应当做好绿化造林的服务工作
明示义务主体与共同条件
-/
def subjects_7b28f62dd237_20 : List String := ["各级林业、城市建设行政主管部门或者园林部门"]
def check_7b28f62dd237_20 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7b28f62dd237_20 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级林业、城市建设行政主管部门或者园林部门应当做好绿化造林的服务工作" then "已记载履行" else "缺履行记录")
  else none
theorem rule_7b28f62dd237_20 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7b28f62dd237_20 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7b28f62dd237_20 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7b28f62dd237_20]
example : check_7b28f62dd237_20 "各级林业、城市建设行政主管部门或者园林部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_7b28f62dd237_20 "各级林业、城市建设行政主管部门或者园林部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_7b28f62dd237_20 "未列入" true true false (fun _ => true) = none := by decide
example : check_7b28f62dd237_20 "各级林业、城市建设行政主管部门或者园林部门" true true true (fun _ => true) = none := by decide
example : check_7b28f62dd237_20 "各级林业、城市建设行政主管部门或者园林部门" false true false (fun _ => true) = none := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第二十七条（节选）　艾滋病诊疗、科研单位应当
明示义务主体与共同条件
-/
def subjects_e18947a3f914_27 : List String := ["艾滋病诊疗、科研单位"]
def check_e18947a3f914_27 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e18947a3f914_27 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "艾滋病诊疗、科研单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e18947a3f914_27 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e18947a3f914_27 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e18947a3f914_27 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e18947a3f914_27]
example : check_e18947a3f914_27 "艾滋病诊疗、科研单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e18947a3f914_27 "艾滋病诊疗、科研单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e18947a3f914_27 "未列入" true true false (fun _ => true) = none := by decide
example : check_e18947a3f914_27 "艾滋病诊疗、科研单位" true true true (fun _ => true) = none := by decide
example : check_e18947a3f914_27 "艾滋病诊疗、科研单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
