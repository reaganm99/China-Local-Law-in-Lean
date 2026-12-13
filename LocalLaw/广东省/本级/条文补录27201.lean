import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第十五条（节选）　省、地级以上市人民政府发展改革、科技、工业和信息化、农业农村、卫生健康、市场监管等有关主管部门应当
明示义务主体与共同条件
-/
def subjects_16d08a6506ba_15 : List String := ["省、地级以上市人民政府发展改革、科技、工业和信息化、农业农村、卫生健康、市场监管等有关主管部门"]
def check_16d08a6506ba_15 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_16d08a6506ba_15 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省、地级以上市人民政府发展改革、科技、工业和信息化、农业农村、卫生健康、市场监管等有关主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_16d08a6506ba_15 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_16d08a6506ba_15 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_16d08a6506ba_15 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_16d08a6506ba_15]
example : check_16d08a6506ba_15 "省、地级以上市人民政府发展改革、科技、工业和信息化、农业农村、卫生健康、市场监管等有关主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_16d08a6506ba_15 "省、地级以上市人民政府发展改革、科技、工业和信息化、农业农村、卫生健康、市场监管等有关主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_16d08a6506ba_15 "未列入" true true false (fun _ => true) = none := by decide
example : check_16d08a6506ba_15 "省、地级以上市人民政府发展改革、科技、工业和信息化、农业农村、卫生健康、市场监管等有关主管部门" true true true (fun _ => true) = none := by decide
example : check_16d08a6506ba_15 "省、地级以上市人民政府发展改革、科技、工业和信息化、农业农村、卫生健康、市场监管等有关主管部门" false true false (fun _ => true) = none := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当
明示义务主体与共同条件
-/
def subjects_6697d04bee62_7 : List String := ["乡镇人民政府", "街道办事处"]
def check_6697d04bee62_7 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6697d04bee62_7 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇人民政府、街道办事处应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_6697d04bee62_7 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6697d04bee62_7 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6697d04bee62_7 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6697d04bee62_7]
example : check_6697d04bee62_7 "乡镇人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_6697d04bee62_7 "街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_6697d04bee62_7 "未列入" true true false (fun _ => true) = none := by decide
example : check_6697d04bee62_7 "乡镇人民政府" true true true (fun _ => true) = none := by decide
example : check_6697d04bee62_7 "乡镇人民政府" false true false (fun _ => true) = none := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第九条（节选）　县级以上人民政府及其有关部门和乡镇人民政府、街道办事处可以
行使选择权的主体范围
-/
def subjects_6697d04bee62_9 : List String := ["县级以上人民政府及其有关部门和乡镇人民政府、街道办事处"]
def check_6697d04bee62_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6697d04bee62_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门和乡镇人民政府、街道办事处可以" then "已作选择" else "未作选择")
  else none
theorem rule_6697d04bee62_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6697d04bee62_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6697d04bee62_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6697d04bee62_9]
example : check_6697d04bee62_9 "县级以上人民政府及其有关部门和乡镇人民政府、街道办事处" true true false (fun _ => true) = some "已作选择" := by decide
example : check_6697d04bee62_9 "县级以上人民政府及其有关部门和乡镇人民政府、街道办事处" true true false (fun _ => false) = some "未作选择" := by decide
example : check_6697d04bee62_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_6697d04bee62_9 "县级以上人民政府及其有关部门和乡镇人民政府、街道办事处" true true true (fun _ => true) = none := by decide
example : check_6697d04bee62_9 "县级以上人民政府及其有关部门和乡镇人民政府、街道办事处" false true false (fun _ => true) = none := by decide

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第十条（节选）　生产经营单位应当具备法律、行政法规和国家标准或者行业标准规定的安全生产条件
明示义务主体与共同条件
-/
def subjects_030df7071791_10 : List String := ["生产经营单位"]
def check_030df7071791_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_030df7071791_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "生产经营单位应当具备法律、行政法规和国家标准或者行业标准规定的安全生产条件" then "已记载履行" else "缺履行记录")
  else none
theorem rule_030df7071791_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_030df7071791_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_030df7071791_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_030df7071791_10]
example : check_030df7071791_10 "生产经营单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_030df7071791_10 "生产经营单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_030df7071791_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_030df7071791_10 "生产经营单位" true true true (fun _ => true) = none := by decide
example : check_030df7071791_10 "生产经营单位" false true false (fun _ => true) = none := by decide

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第三十条（节选）　各级人民政府及其有关部门应当科学规划、合理设计
明示义务主体与共同条件
-/
def subjects_74e9b18dd9da_30 : List String := ["各级人民政府及其有关部门"]
def check_74e9b18dd9da_30 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_74e9b18dd9da_30 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及其有关部门应当科学规划、合理设计" then "已记载履行" else "缺履行记录")
  else none
theorem rule_74e9b18dd9da_30 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_74e9b18dd9da_30 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_74e9b18dd9da_30 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_74e9b18dd9da_30]
example : check_74e9b18dd9da_30 "各级人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_74e9b18dd9da_30 "各级人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_74e9b18dd9da_30 "未列入" true true false (fun _ => true) = none := by decide
example : check_74e9b18dd9da_30 "各级人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_74e9b18dd9da_30 "各级人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第二十四条（节选）　有条件的高等学校、科学技术研究开发机构应当
明示义务主体与共同条件
-/
def subjects_f0bfc5e30677_24 : List String := ["有条件的高等学校、科学技术研究开发机构"]
def check_f0bfc5e30677_24 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f0bfc5e30677_24 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "有条件的高等学校、科学技术研究开发机构应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_f0bfc5e30677_24 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f0bfc5e30677_24 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f0bfc5e30677_24 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f0bfc5e30677_24]
example : check_f0bfc5e30677_24 "有条件的高等学校、科学技术研究开发机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_f0bfc5e30677_24 "有条件的高等学校、科学技术研究开发机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_f0bfc5e30677_24 "未列入" true true false (fun _ => true) = none := by decide
example : check_f0bfc5e30677_24 "有条件的高等学校、科学技术研究开发机构" true true true (fun _ => true) = none := by decide
example : check_f0bfc5e30677_24 "有条件的高等学校、科学技术研究开发机构" false true false (fun _ => true) = none := by decide

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第二十五条（节选）　各级人民政府、县级以上人民政府有关部门、有关单位应当
明示义务主体与共同条件
-/
def subjects_200647ffa78f_25 : List String := ["各级人民政府、县级以上人民政府有关部门、有关单位"]
def check_200647ffa78f_25 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_200647ffa78f_25 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府、县级以上人民政府有关部门、有关单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_200647ffa78f_25 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_200647ffa78f_25 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_200647ffa78f_25 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_200647ffa78f_25]
example : check_200647ffa78f_25 "各级人民政府、县级以上人民政府有关部门、有关单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_200647ffa78f_25 "各级人民政府、县级以上人民政府有关部门、有关单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_200647ffa78f_25 "未列入" true true false (fun _ => true) = none := by decide
example : check_200647ffa78f_25 "各级人民政府、县级以上人民政府有关部门、有关单位" true true true (fun _ => true) = none := by decide
example : check_200647ffa78f_25 "各级人民政府、县级以上人民政府有关部门、有关单位" false true false (fun _ => true) = none := by decide

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第十七条（节选）　各级人民政府及其有关部门、企业事业单位应当
明示义务主体与共同条件
-/
def subjects_e2a7e3873933_17 : List String := ["各级人民政府及其有关部门、企业事业单位"]
def check_e2a7e3873933_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e2a7e3873933_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及其有关部门、企业事业单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e2a7e3873933_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e2a7e3873933_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e2a7e3873933_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e2a7e3873933_17]
example : check_e2a7e3873933_17 "各级人民政府及其有关部门、企业事业单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e2a7e3873933_17 "各级人民政府及其有关部门、企业事业单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e2a7e3873933_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_e2a7e3873933_17 "各级人民政府及其有关部门、企业事业单位" true true true (fun _ => true) = none := by decide
example : check_e2a7e3873933_17 "各级人民政府及其有关部门、企业事业单位" false true false (fun _ => true) = none := by decide

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第二十一条（节选）　县级以上人民政府及其人力资源社会保障部门、各级工会和有关单位应当
明示义务主体与共同条件
-/
def subjects_d237fbc480b7_21 : List String := ["县级以上人民政府及其人力资源社会保障部门、各级工会和有关单位"]
def check_d237fbc480b7_21 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d237fbc480b7_21 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其人力资源社会保障部门、各级工会和有关单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_d237fbc480b7_21 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d237fbc480b7_21 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d237fbc480b7_21 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d237fbc480b7_21]
example : check_d237fbc480b7_21 "县级以上人民政府及其人力资源社会保障部门、各级工会和有关单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_d237fbc480b7_21 "县级以上人民政府及其人力资源社会保障部门、各级工会和有关单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_d237fbc480b7_21 "未列入" true true false (fun _ => true) = none := by decide
example : check_d237fbc480b7_21 "县级以上人民政府及其人力资源社会保障部门、各级工会和有关单位" true true true (fun _ => true) = none := by decide
example : check_d237fbc480b7_21 "县级以上人民政府及其人力资源社会保障部门、各级工会和有关单位" false true false (fun _ => true) = none := by decide

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第二十六条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_ff0f08617738_26 : List String := ["单位", "个人"]
def check_ff0f08617738_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ff0f08617738_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_ff0f08617738_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ff0f08617738_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ff0f08617738_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ff0f08617738_26]
example : check_ff0f08617738_26 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_ff0f08617738_26 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_ff0f08617738_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_ff0f08617738_26 "单位" true true true (fun _ => true) = none := by decide
example : check_ff0f08617738_26 "单位" false true false (fun _ => true) = none := by decide

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第四十九条（节选）　各级人民政府应当创造条件
明示义务主体与共同条件
-/
def subjects_ba9d2c273243_49 : List String := ["各级人民政府"]
def check_ba9d2c273243_49 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ba9d2c273243_49 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当创造条件" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ba9d2c273243_49 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ba9d2c273243_49 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ba9d2c273243_49 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ba9d2c273243_49]
example : check_ba9d2c273243_49 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ba9d2c273243_49 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ba9d2c273243_49 "未列入" true true false (fun _ => true) = none := by decide
example : check_ba9d2c273243_49 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_ba9d2c273243_49 "各级人民政府" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
