import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第五十五条（节选）　各级地方税务部门应当
明示义务主体与共同条件
-/
def subjects_605d6b3b40ef_55 : List String := ["各级地方税务部门"]
def check_605d6b3b40ef_55 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_605d6b3b40ef_55 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级地方税务部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_605d6b3b40ef_55 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_605d6b3b40ef_55 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_605d6b3b40ef_55 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_605d6b3b40ef_55]
example : check_605d6b3b40ef_55 "各级地方税务部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_605d6b3b40ef_55 "各级地方税务部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_605d6b3b40ef_55 "未列入" true true false (fun _ => true) = none := by decide
example : check_605d6b3b40ef_55 "各级地方税务部门" true true true (fun _ => true) = none := by decide
example : check_605d6b3b40ef_55 "各级地方税务部门" false true false (fun _ => true) = none := by decide

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第六条（节选）　村（居）民委员会、社区应当
明示义务主体与共同条件
-/
def subjects_971ca9ff90e5_6 : List String := ["村（居）民委员会、社区"]
def check_971ca9ff90e5_6 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_971ca9ff90e5_6 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "村（居）民委员会、社区应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_971ca9ff90e5_6 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_971ca9ff90e5_6 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_971ca9ff90e5_6 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_971ca9ff90e5_6]
example : check_971ca9ff90e5_6 "村（居）民委员会、社区" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_971ca9ff90e5_6 "村（居）民委员会、社区" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_971ca9ff90e5_6 "未列入" true true false (fun _ => true) = none := by decide
example : check_971ca9ff90e5_6 "村（居）民委员会、社区" true true true (fun _ => true) = none := by decide
example : check_971ca9ff90e5_6 "村（居）民委员会、社区" false true false (fun _ => true) = none := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第六十一条（节选）　县级以上地方人民政府及其有关部门应当
明示义务主体与共同条件
-/
def subjects_09cb5b8524e2_61 : List String := ["县级以上地方人民政府及其有关部门"]
def check_09cb5b8524e2_61 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_09cb5b8524e2_61 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上地方人民政府及其有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_09cb5b8524e2_61 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_09cb5b8524e2_61 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_09cb5b8524e2_61 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_09cb5b8524e2_61]
example : check_09cb5b8524e2_61 "县级以上地方人民政府及其有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_09cb5b8524e2_61 "县级以上地方人民政府及其有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_09cb5b8524e2_61 "未列入" true true false (fun _ => true) = none := by decide
example : check_09cb5b8524e2_61 "县级以上地方人民政府及其有关部门" true true true (fun _ => true) = none := by decide
example : check_09cb5b8524e2_61 "县级以上地方人民政府及其有关部门" false true false (fun _ => true) = none := by decide

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第二十二条（节选）　各级消防救援机构和其他相关行政主管部门应当
明示义务主体与共同条件
-/
def subjects_bb0f49ef4a59_22 : List String := ["各级消防救援机构和其他相关行政主管部门"]
def check_bb0f49ef4a59_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_bb0f49ef4a59_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级消防救援机构和其他相关行政主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_bb0f49ef4a59_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_bb0f49ef4a59_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_bb0f49ef4a59_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_bb0f49ef4a59_22]
example : check_bb0f49ef4a59_22 "各级消防救援机构和其他相关行政主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_bb0f49ef4a59_22 "各级消防救援机构和其他相关行政主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_bb0f49ef4a59_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_bb0f49ef4a59_22 "各级消防救援机构和其他相关行政主管部门" true true true (fun _ => true) = none := by decide
example : check_bb0f49ef4a59_22 "各级消防救援机构和其他相关行政主管部门" false true false (fun _ => true) = none := by decide

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第三十二条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_54a1352e089c_32 : List String := ["单位", "个人"]
def check_54a1352e089c_32 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_54a1352e089c_32 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_54a1352e089c_32 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_54a1352e089c_32 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_54a1352e089c_32 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_54a1352e089c_32]
example : check_54a1352e089c_32 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_54a1352e089c_32 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_54a1352e089c_32 "未列入" true true false (fun _ => true) = none := by decide
example : check_54a1352e089c_32 "单位" true true true (fun _ => true) = none := by decide
example : check_54a1352e089c_32 "单位" false true false (fun _ => true) = none := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第十四条（节选）　省农业农村主管部门、林业草原主管部门可以
行使选择权的主体范围
-/
def subjects_e3255757ff90_14 : List String := ["省农业农村主管部门、林业草原主管部门"]
def check_e3255757ff90_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e3255757ff90_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省农业农村主管部门、林业草原主管部门可以" then "已作选择" else "未作选择")
  else none
theorem rule_e3255757ff90_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e3255757ff90_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e3255757ff90_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e3255757ff90_14]
example : check_e3255757ff90_14 "省农业农村主管部门、林业草原主管部门" true true false (fun _ => true) = some "已作选择" := by decide
example : check_e3255757ff90_14 "省农业农村主管部门、林业草原主管部门" true true false (fun _ => false) = some "未作选择" := by decide
example : check_e3255757ff90_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_e3255757ff90_14 "省农业农村主管部门、林业草原主管部门" true true true (fun _ => true) = none := by decide
example : check_e3255757ff90_14 "省农业农村主管部门、林业草原主管部门" false true false (fun _ => true) = none := by decide

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第二十条（节选）　村民委员会、居民委员会应当在乡镇人民政府、街道办事处的指导下
明示义务主体与共同条件
-/
def subjects_f0d06874fe7c_20 : List String := ["村民委员会", "居民委员会"]
def check_f0d06874fe7c_20 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f0d06874fe7c_20 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "村民委员会、居民委员会应当在乡镇人民政府、街道办事处的指导下" then "已记载履行" else "缺履行记录")
  else none
theorem rule_f0d06874fe7c_20 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f0d06874fe7c_20 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f0d06874fe7c_20 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f0d06874fe7c_20]
example : check_f0d06874fe7c_20 "村民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_f0d06874fe7c_20 "居民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_f0d06874fe7c_20 "未列入" true true false (fun _ => true) = none := by decide
example : check_f0d06874fe7c_20 "村民委员会" true true true (fun _ => true) = none := by decide
example : check_f0d06874fe7c_20 "村民委员会" false true false (fun _ => true) = none := by decide

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第六条（节选）　省国家安全机关应当统筹发展和安全
明示义务主体与共同条件
-/
def subjects_728a3ac85c09_6 : List String := ["省国家安全机关"]
def check_728a3ac85c09_6 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_728a3ac85c09_6 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省国家安全机关应当统筹发展和安全" then "已记载履行" else "缺履行记录")
  else none
theorem rule_728a3ac85c09_6 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_728a3ac85c09_6 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_728a3ac85c09_6 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_728a3ac85c09_6]
example : check_728a3ac85c09_6 "省国家安全机关" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_728a3ac85c09_6 "省国家安全机关" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_728a3ac85c09_6 "未列入" true true false (fun _ => true) = none := by decide
example : check_728a3ac85c09_6 "省国家安全机关" true true true (fun _ => true) = none := by decide
example : check_728a3ac85c09_6 "省国家安全机关" false true false (fun _ => true) = none := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第十八条（节选）　货运经营者不得承运法律、行政法规禁止运输的货物
行为限制对象与共同例外
-/
def subjects_64d4165d6897_18 : List String := ["货运经营者"]
def check_64d4165d6897_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_64d4165d6897_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "货运经营者不得承运法律、行政法规禁止运输的货物" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_64d4165d6897_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_64d4165d6897_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_64d4165d6897_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_64d4165d6897_18]
example : check_64d4165d6897_18 "货运经营者" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_64d4165d6897_18 "货运经营者" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_64d4165d6897_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_64d4165d6897_18 "货运经营者" true true true (fun _ => true) = none := by decide
example : check_64d4165d6897_18 "货运经营者" false true false (fun _ => true) = none := by decide

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第四十四条（节选）　铁路沿线县级以上地方人民政府及有关部门、铁路运输企业应当
明示义务主体与共同条件
-/
def subjects_48c372b2187b_44 : List String := ["铁路沿线县级以上地方人民政府及有关部门", "铁路运输企业"]
def check_48c372b2187b_44 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_48c372b2187b_44 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "铁路沿线县级以上地方人民政府及有关部门、铁路运输企业应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_48c372b2187b_44 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_48c372b2187b_44 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_48c372b2187b_44 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_48c372b2187b_44]
example : check_48c372b2187b_44 "铁路沿线县级以上地方人民政府及有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_48c372b2187b_44 "铁路运输企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_48c372b2187b_44 "未列入" true true false (fun _ => true) = none := by decide
example : check_48c372b2187b_44 "铁路沿线县级以上地方人民政府及有关部门" true true true (fun _ => true) = none := by decide
example : check_48c372b2187b_44 "铁路沿线县级以上地方人民政府及有关部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
