import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第五十七条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_0abd633ae6c7_57 : List String := ["各级人民政府"]
def check_0abd633ae6c7_57 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0abd633ae6c7_57 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0abd633ae6c7_57 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0abd633ae6c7_57 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0abd633ae6c7_57 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0abd633ae6c7_57]
example : check_0abd633ae6c7_57 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0abd633ae6c7_57 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0abd633ae6c7_57 "未列入" true true false (fun _ => true) = none := by decide
example : check_0abd633ae6c7_57 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_0abd633ae6c7_57 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第三十一条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_0506156c8070_31 : List String := ["单位", "个人"]
def check_0506156c8070_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0506156c8070_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_0506156c8070_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0506156c8070_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0506156c8070_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0506156c8070_31]
example : check_0506156c8070_31 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_0506156c8070_31 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_0506156c8070_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_0506156c8070_31 "单位" true true true (fun _ => true) = none := by decide
example : check_0506156c8070_31 "单位" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第三十三条（节选）　各级人民政府应当依托全国一体化在线政务服务平台整合各类网上政务服务系统
明示义务主体与共同条件
-/
def subjects_07de1756cc35_33 : List String := ["各级人民政府"]
def check_07de1756cc35_33 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_07de1756cc35_33 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当依托全国一体化在线政务服务平台整合各类网上政务服务系统" then "已记载履行" else "缺履行记录")
  else none
theorem rule_07de1756cc35_33 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_07de1756cc35_33 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_07de1756cc35_33 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_07de1756cc35_33]
example : check_07de1756cc35_33 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_07de1756cc35_33 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_07de1756cc35_33 "未列入" true true false (fun _ => true) = none := by decide
example : check_07de1756cc35_33 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_07de1756cc35_33 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第四十八条（节选）　县级以上人民政府卫生健康、民政等部门应当采取措施
明示义务主体与共同条件
-/
def subjects_9d2660b36a4d_48 : List String := ["县级以上人民政府卫生健康、民政等部门"]
def check_9d2660b36a4d_48 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_9d2660b36a4d_48 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府卫生健康、民政等部门应当采取措施" then "已记载履行" else "缺履行记录")
  else none
theorem rule_9d2660b36a4d_48 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_9d2660b36a4d_48 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_9d2660b36a4d_48 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_9d2660b36a4d_48]
example : check_9d2660b36a4d_48 "县级以上人民政府卫生健康、民政等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_9d2660b36a4d_48 "县级以上人民政府卫生健康、民政等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_9d2660b36a4d_48 "未列入" true true false (fun _ => true) = none := by decide
example : check_9d2660b36a4d_48 "县级以上人民政府卫生健康、民政等部门" true true true (fun _ => true) = none := by decide
example : check_9d2660b36a4d_48 "县级以上人民政府卫生健康、民政等部门" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第十二条（节选）　办事机构应当将有关专门委员会或者工作机构在视察、专题调查研究中发现的问题以及各方面对该项工作的意见汇总整理
明示义务主体与共同条件
-/
def subjects_4bcaa70420bf_12 : List String := ["办事机构"]
def check_4bcaa70420bf_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_4bcaa70420bf_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "办事机构应当将有关专门委员会或者工作机构在视察、专题调查研究中发现的问题以及各方面对该项工作的意见汇总整理" then "已记载履行" else "缺履行记录")
  else none
theorem rule_4bcaa70420bf_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_4bcaa70420bf_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_4bcaa70420bf_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_4bcaa70420bf_12]
example : check_4bcaa70420bf_12 "办事机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_4bcaa70420bf_12 "办事机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_4bcaa70420bf_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_4bcaa70420bf_12 "办事机构" true true true (fun _ => true) = none := by decide
example : check_4bcaa70420bf_12 "办事机构" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第二十一条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_6397d64f1279_21 : List String := ["单位", "个人"]
def check_6397d64f1279_21 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6397d64f1279_21 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_6397d64f1279_21 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6397d64f1279_21 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6397d64f1279_21 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6397d64f1279_21]
example : check_6397d64f1279_21 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_6397d64f1279_21 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_6397d64f1279_21 "未列入" true true false (fun _ => true) = none := by decide
example : check_6397d64f1279_21 "单位" true true true (fun _ => true) = none := by decide
example : check_6397d64f1279_21 "单位" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第十三条（节选）　父母或者其他监护人应当
明示义务主体与共同条件
-/
def subjects_8874921c0d76_13 : List String := ["父母或者其他监护人"]
def check_8874921c0d76_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8874921c0d76_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "父母或者其他监护人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8874921c0d76_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8874921c0d76_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8874921c0d76_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8874921c0d76_13]
example : check_8874921c0d76_13 "父母或者其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8874921c0d76_13 "父母或者其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8874921c0d76_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_8874921c0d76_13 "父母或者其他监护人" true true true (fun _ => true) = none := by decide
example : check_8874921c0d76_13 "父母或者其他监护人" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第五十条（节选）　学校、家庭以及共产主义青年团、妇女联合会等社会团体或者其他组织应当
明示义务主体与共同条件
-/
def subjects_8874921c0d76_50 : List String := ["学校、家庭以及共产主义青年团、妇女联合会等社会团体或者其他组织"]
def check_8874921c0d76_50 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8874921c0d76_50 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "学校、家庭以及共产主义青年团、妇女联合会等社会团体或者其他组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8874921c0d76_50 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8874921c0d76_50 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8874921c0d76_50 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8874921c0d76_50]
example : check_8874921c0d76_50 "学校、家庭以及共产主义青年团、妇女联合会等社会团体或者其他组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8874921c0d76_50 "学校、家庭以及共产主义青年团、妇女联合会等社会团体或者其他组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8874921c0d76_50 "未列入" true true false (fun _ => true) = none := by decide
example : check_8874921c0d76_50 "学校、家庭以及共产主义青年团、妇女联合会等社会团体或者其他组织" true true true (fun _ => true) = none := by decide
example : check_8874921c0d76_50 "学校、家庭以及共产主义青年团、妇女联合会等社会团体或者其他组织" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第二十条（节选）　各级人民政府及其林业主管部门应当
明示义务主体与共同条件
-/
def subjects_62b6d113b4d1_20 : List String := ["各级人民政府及其林业主管部门"]
def check_62b6d113b4d1_20 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_62b6d113b4d1_20 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及其林业主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_62b6d113b4d1_20 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_62b6d113b4d1_20 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_62b6d113b4d1_20 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_62b6d113b4d1_20]
example : check_62b6d113b4d1_20 "各级人民政府及其林业主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_62b6d113b4d1_20 "各级人民政府及其林业主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_62b6d113b4d1_20 "未列入" true true false (fun _ => true) = none := by decide
example : check_62b6d113b4d1_20 "各级人民政府及其林业主管部门" true true true (fun _ => true) = none := by decide
example : check_62b6d113b4d1_20 "各级人民政府及其林业主管部门" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第十九条（节选）　公民应当文明乘车
明示义务主体与共同条件
-/
def subjects_641e3d33b94c_19 : List String := ["公民"]
def check_641e3d33b94c_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_641e3d33b94c_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "公民应当文明乘车" then "已记载履行" else "缺履行记录")
  else none
theorem rule_641e3d33b94c_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_641e3d33b94c_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_641e3d33b94c_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_641e3d33b94c_19]
example : check_641e3d33b94c_19 "公民" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_641e3d33b94c_19 "公民" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_641e3d33b94c_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_641e3d33b94c_19 "公民" true true true (fun _ => true) = none := by decide
example : check_641e3d33b94c_19 "公民" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第三十四条（节选）　施工单位应当安全文明施工
明示义务主体与共同条件
-/
def subjects_641e3d33b94c_34 : List String := ["施工单位"]
def check_641e3d33b94c_34 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_641e3d33b94c_34 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "施工单位应当安全文明施工" then "已记载履行" else "缺履行记录")
  else none
theorem rule_641e3d33b94c_34 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_641e3d33b94c_34 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_641e3d33b94c_34 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_641e3d33b94c_34]
example : check_641e3d33b94c_34 "施工单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_641e3d33b94c_34 "施工单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_641e3d33b94c_34 "未列入" true true false (fun _ => true) = none := by decide
example : check_641e3d33b94c_34 "施工单位" true true true (fun _ => true) = none := by decide
example : check_641e3d33b94c_34 "施工单位" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第十一条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_a1748d8fa2ae_11 : List String := ["各级人民政府"]
def check_a1748d8fa2ae_11 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_a1748d8fa2ae_11 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_a1748d8fa2ae_11 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_a1748d8fa2ae_11 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_a1748d8fa2ae_11 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_a1748d8fa2ae_11]
example : check_a1748d8fa2ae_11 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_a1748d8fa2ae_11 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_a1748d8fa2ae_11 "未列入" true true false (fun _ => true) = none := by decide
example : check_a1748d8fa2ae_11 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_a1748d8fa2ae_11 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第五条（节选）　柑橘产区农村集体经济组织、村（居）民委员会应当
明示义务主体与共同条件
-/
def subjects_869e5ca53212_5 : List String := ["柑橘产区农村集体经济组织、村（居）民委员会"]
def check_869e5ca53212_5 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_869e5ca53212_5 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "柑橘产区农村集体经济组织、村（居）民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_869e5ca53212_5 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_869e5ca53212_5 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_869e5ca53212_5 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_869e5ca53212_5]
example : check_869e5ca53212_5 "柑橘产区农村集体经济组织、村（居）民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_869e5ca53212_5 "柑橘产区农村集体经济组织、村（居）民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_869e5ca53212_5 "未列入" true true false (fun _ => true) = none := by decide
example : check_869e5ca53212_5 "柑橘产区农村集体经济组织、村（居）民委员会" true true true (fun _ => true) = none := by decide
example : check_869e5ca53212_5 "柑橘产区农村集体经济组织、村（居）民委员会" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第八条（节选）　自治区人民政府和柑橘产区设区的市、县级人民政府农业农村主管部门应当
明示义务主体与共同条件
-/
def subjects_869e5ca53212_8 : List String := ["自治区人民政府和柑橘产区设区的市、县级人民政府农业农村主管部门"]
def check_869e5ca53212_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_869e5ca53212_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治区人民政府和柑橘产区设区的市、县级人民政府农业农村主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_869e5ca53212_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_869e5ca53212_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_869e5ca53212_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_869e5ca53212_8]
example : check_869e5ca53212_8 "自治区人民政府和柑橘产区设区的市、县级人民政府农业农村主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_869e5ca53212_8 "自治区人民政府和柑橘产区设区的市、县级人民政府农业农村主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_869e5ca53212_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_869e5ca53212_8 "自治区人民政府和柑橘产区设区的市、县级人民政府农业农村主管部门" true true true (fun _ => true) = none := by decide
example : check_869e5ca53212_8 "自治区人民政府和柑橘产区设区的市、县级人民政府农业农村主管部门" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第九条（节选）　柑橘产区县级以上人民政府农业农村主管部门应当
明示义务主体与共同条件
-/
def subjects_869e5ca53212_9 : List String := ["柑橘产区县级以上人民政府农业农村主管部门"]
def check_869e5ca53212_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_869e5ca53212_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "柑橘产区县级以上人民政府农业农村主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_869e5ca53212_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_869e5ca53212_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_869e5ca53212_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_869e5ca53212_9]
example : check_869e5ca53212_9 "柑橘产区县级以上人民政府农业农村主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_869e5ca53212_9 "柑橘产区县级以上人民政府农业农村主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_869e5ca53212_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_869e5ca53212_9 "柑橘产区县级以上人民政府农业农村主管部门" true true true (fun _ => true) = none := by decide
example : check_869e5ca53212_9 "柑橘产区县级以上人民政府农业农村主管部门" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第十九条（节选）　柑橘产区县级以上人民政府农业农村主管部门应当
明示义务主体与共同条件
-/
def subjects_869e5ca53212_19 : List String := ["柑橘产区县级以上人民政府农业农村主管部门"]
def check_869e5ca53212_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_869e5ca53212_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "柑橘产区县级以上人民政府农业农村主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_869e5ca53212_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_869e5ca53212_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_869e5ca53212_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_869e5ca53212_19]
example : check_869e5ca53212_19 "柑橘产区县级以上人民政府农业农村主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_869e5ca53212_19 "柑橘产区县级以上人民政府农业农村主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_869e5ca53212_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_869e5ca53212_19 "柑橘产区县级以上人民政府农业农村主管部门" true true true (fun _ => true) = none := by decide
example : check_869e5ca53212_19 "柑橘产区县级以上人民政府农业农村主管部门" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第二十五条（节选）　县级以上气象主管机构负责
明示办理主体与职责范围
-/
def subjects_9444dac13ef7_25 : List String := ["县级以上气象主管机构"]
def check_9444dac13ef7_25 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_9444dac13ef7_25 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上气象主管机构负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_9444dac13ef7_25 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_9444dac13ef7_25 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_9444dac13ef7_25 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_9444dac13ef7_25]
example : check_9444dac13ef7_25 "县级以上气象主管机构" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_9444dac13ef7_25 "县级以上气象主管机构" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_9444dac13ef7_25 "未列入" true true false (fun _ => true) = none := by decide
example : check_9444dac13ef7_25 "县级以上气象主管机构" true true true (fun _ => true) = none := by decide
example : check_9444dac13ef7_25 "县级以上气象主管机构" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第二十八条（节选）　各级各类学校应当
明示义务主体与共同条件
-/
def subjects_577d70d66d58_28 : List String := ["各级各类学校"]
def check_577d70d66d58_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_577d70d66d58_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级各类学校应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_577d70d66d58_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_577d70d66d58_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_577d70d66d58_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_577d70d66d58_28]
example : check_577d70d66d58_28 "各级各类学校" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_577d70d66d58_28 "各级各类学校" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_577d70d66d58_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_577d70d66d58_28 "各级各类学校" true true true (fun _ => true) = none := by decide
example : check_577d70d66d58_28 "各级各类学校" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第十六条（节选）　自治区和漓江流域各级人民政府应当
明示义务主体与共同条件
-/
def subjects_7f50d9566151_16 : List String := ["自治区和漓江流域各级人民政府"]
def check_7f50d9566151_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7f50d9566151_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治区和漓江流域各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_7f50d9566151_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7f50d9566151_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7f50d9566151_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7f50d9566151_16]
example : check_7f50d9566151_16 "自治区和漓江流域各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_7f50d9566151_16 "自治区和漓江流域各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_7f50d9566151_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_7f50d9566151_16 "自治区和漓江流域各级人民政府" true true true (fun _ => true) = none := by decide
example : check_7f50d9566151_16 "自治区和漓江流域各级人民政府" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第十五条（节选）　特种行业经营者及其从业人员应当
明示义务主体与共同条件
-/
def subjects_a57812cb04a6_15 : List String := ["特种行业经营者及其从业人员"]
def check_a57812cb04a6_15 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_a57812cb04a6_15 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "特种行业经营者及其从业人员应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_a57812cb04a6_15 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_a57812cb04a6_15 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_a57812cb04a6_15 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_a57812cb04a6_15]
example : check_a57812cb04a6_15 "特种行业经营者及其从业人员" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_a57812cb04a6_15 "特种行业经营者及其从业人员" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_a57812cb04a6_15 "未列入" true true false (fun _ => true) = none := by decide
example : check_a57812cb04a6_15 "特种行业经营者及其从业人员" true true true (fun _ => true) = none := by decide
example : check_a57812cb04a6_15 "特种行业经营者及其从业人员" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第十六条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_a57812cb04a6_16 : List String := ["单位", "个人"]
def check_a57812cb04a6_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_a57812cb04a6_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_a57812cb04a6_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_a57812cb04a6_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_a57812cb04a6_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_a57812cb04a6_16]
example : check_a57812cb04a6_16 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_a57812cb04a6_16 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_a57812cb04a6_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_a57812cb04a6_16 "单位" true true true (fun _ => true) = none := by decide
example : check_a57812cb04a6_16 "单位" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第二十四条（节选）　工矿区、建设工地的经营单位和施工单位应当
明示义务主体与共同条件
-/
def subjects_64d571494e35_24 : List String := ["工矿区、建设工地的经营单位和施工单位"]
def check_64d571494e35_24 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_64d571494e35_24 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "工矿区、建设工地的经营单位和施工单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_64d571494e35_24 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_64d571494e35_24 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_64d571494e35_24 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_64d571494e35_24]
example : check_64d571494e35_24 "工矿区、建设工地的经营单位和施工单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_64d571494e35_24 "工矿区、建设工地的经营单位和施工单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_64d571494e35_24 "未列入" true true false (fun _ => true) = none := by decide
example : check_64d571494e35_24 "工矿区、建设工地的经营单位和施工单位" true true true (fun _ => true) = none := by decide
example : check_64d571494e35_24 "工矿区、建设工地的经营单位和施工单位" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第十四条（节选）　各级人民政府和有关部门应当
明示义务主体与共同条件
-/
def subjects_fc4f32a08667_14 : List String := ["各级人民政府和有关部门"]
def check_fc4f32a08667_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_fc4f32a08667_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_fc4f32a08667_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_fc4f32a08667_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_fc4f32a08667_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_fc4f32a08667_14]
example : check_fc4f32a08667_14 "各级人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_fc4f32a08667_14 "各级人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_fc4f32a08667_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_fc4f32a08667_14 "各级人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_fc4f32a08667_14 "各级人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第二十八条（节选）　交通运输部门和经营单位应当
明示义务主体与共同条件
-/
def subjects_fc4f32a08667_28 : List String := ["交通运输部门和经营单位"]
def check_fc4f32a08667_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_fc4f32a08667_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "交通运输部门和经营单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_fc4f32a08667_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_fc4f32a08667_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_fc4f32a08667_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_fc4f32a08667_28]
example : check_fc4f32a08667_28 "交通运输部门和经营单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_fc4f32a08667_28 "交通运输部门和经营单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_fc4f32a08667_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_fc4f32a08667_28 "交通运输部门和经营单位" true true true (fun _ => true) = none := by decide
example : check_fc4f32a08667_28 "交通运输部门和经营单位" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第三十一条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_fc4f32a08667_31 : List String := ["单位", "个人"]
def check_fc4f32a08667_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_fc4f32a08667_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_fc4f32a08667_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_fc4f32a08667_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_fc4f32a08667_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_fc4f32a08667_31]
example : check_fc4f32a08667_31 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_fc4f32a08667_31 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_fc4f32a08667_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_fc4f32a08667_31 "单位" true true true (fun _ => true) = none := by decide
example : check_fc4f32a08667_31 "单位" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第十条（节选）　交通运输主管部门或者道路（桥梁）经营维护单位负责
明示办理主体与职责范围
-/
def subjects_2defe9659d0d_10 : List String := ["交通运输主管部门或者道路（桥梁）经营维护单位"]
def check_2defe9659d0d_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2defe9659d0d_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "交通运输主管部门或者道路（桥梁）经营维护单位负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_2defe9659d0d_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2defe9659d0d_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2defe9659d0d_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2defe9659d0d_10]
example : check_2defe9659d0d_10 "交通运输主管部门或者道路（桥梁）经营维护单位" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_2defe9659d0d_10 "交通运输主管部门或者道路（桥梁）经营维护单位" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_2defe9659d0d_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_2defe9659d0d_10 "交通运输主管部门或者道路（桥梁）经营维护单位" true true true (fun _ => true) = none := by decide
example : check_2defe9659d0d_10 "交通运输主管部门或者道路（桥梁）经营维护单位" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第十五条（节选）　铁路沿线各级人民政府应当
明示义务主体与共同条件
-/
def subjects_2defe9659d0d_15 : List String := ["铁路沿线各级人民政府"]
def check_2defe9659d0d_15 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2defe9659d0d_15 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "铁路沿线各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_2defe9659d0d_15 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2defe9659d0d_15 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2defe9659d0d_15 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2defe9659d0d_15]
example : check_2defe9659d0d_15 "铁路沿线各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_2defe9659d0d_15 "铁路沿线各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_2defe9659d0d_15 "未列入" true true false (fun _ => true) = none := by decide
example : check_2defe9659d0d_15 "铁路沿线各级人民政府" true true true (fun _ => true) = none := by decide
example : check_2defe9659d0d_15 "铁路沿线各级人民政府" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第十六条（节选）　自治区人民政府和铁路沿线县级以上人民政府应当
明示义务主体与共同条件
-/
def subjects_2defe9659d0d_16 : List String := ["自治区人民政府和铁路沿线县级以上人民政府"]
def check_2defe9659d0d_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2defe9659d0d_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自治区人民政府和铁路沿线县级以上人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_2defe9659d0d_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2defe9659d0d_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2defe9659d0d_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2defe9659d0d_16]
example : check_2defe9659d0d_16 "自治区人民政府和铁路沿线县级以上人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_2defe9659d0d_16 "自治区人民政府和铁路沿线县级以上人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_2defe9659d0d_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_2defe9659d0d_16 "自治区人民政府和铁路沿线县级以上人民政府" true true true (fun _ => true) = none := by decide
example : check_2defe9659d0d_16 "自治区人民政府和铁路沿线县级以上人民政府" false true false (fun _ => true) = none := by decide

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第四十六条（节选）　铁路运输中介、代理机构等单位应当
明示义务主体与共同条件
-/
def subjects_2defe9659d0d_46 : List String := ["铁路运输中介、代理机构等单位"]
def check_2defe9659d0d_46 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2defe9659d0d_46 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "铁路运输中介、代理机构等单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_2defe9659d0d_46 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2defe9659d0d_46 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2defe9659d0d_46 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2defe9659d0d_46]
example : check_2defe9659d0d_46 "铁路运输中介、代理机构等单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_2defe9659d0d_46 "铁路运输中介、代理机构等单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_2defe9659d0d_46 "未列入" true true false (fun _ => true) = none := by decide
example : check_2defe9659d0d_46 "铁路运输中介、代理机构等单位" true true true (fun _ => true) = none := by decide
example : check_2defe9659d0d_46 "铁路运输中介、代理机构等单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
