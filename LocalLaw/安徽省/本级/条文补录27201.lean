import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第四十八条（节选）　省、设区的市和有条件的县级人民政府应当
明示义务主体与共同条件
-/
def subjects_bf5cddcf6d71_48 : List String := ["省、设区的市和有条件的县级人民政府"]
def check_bf5cddcf6d71_48 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_bf5cddcf6d71_48 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省、设区的市和有条件的县级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_bf5cddcf6d71_48 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_bf5cddcf6d71_48 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_bf5cddcf6d71_48 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_bf5cddcf6d71_48]
example : check_bf5cddcf6d71_48 "省、设区的市和有条件的县级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_bf5cddcf6d71_48 "省、设区的市和有条件的县级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_bf5cddcf6d71_48 "未列入" true true false (fun _ => true) = none := by decide
example : check_bf5cddcf6d71_48 "省、设区的市和有条件的县级人民政府" true true true (fun _ => true) = none := by decide
example : check_bf5cddcf6d71_48 "省、设区的市和有条件的县级人民政府" false true false (fun _ => true) = none := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第五十九条（节选）　新增建设用地土地有偿使用费由批准农用地转用的人民政府自然资源主管部门负责收缴，除百分之三十上缴中央财政、百分之二十上缴省财政的以外，批准用地在市辖区范围内，百分之五十返还设区的市本级财政
明示办理主体与职责范围
-/
def subjects_9f8569187095_59 : List String := ["新增建设用地土地有偿使用费由批准农用地转用的人民政府自然资源主管部门"]
def check_9f8569187095_59 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_9f8569187095_59 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "新增建设用地土地有偿使用费由批准农用地转用的人民政府自然资源主管部门负责收缴，除百分之三十上缴中央财政、百分之二十上缴省财政的以外，批准用地在市辖区范围内，百分之五十返还设区的市本级财政" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_9f8569187095_59 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_9f8569187095_59 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_9f8569187095_59 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_9f8569187095_59]
example : check_9f8569187095_59 "新增建设用地土地有偿使用费由批准农用地转用的人民政府自然资源主管部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_9f8569187095_59 "新增建设用地土地有偿使用费由批准农用地转用的人民政府自然资源主管部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_9f8569187095_59 "未列入" true true false (fun _ => true) = none := by decide
example : check_9f8569187095_59 "新增建设用地土地有偿使用费由批准农用地转用的人民政府自然资源主管部门" true true true (fun _ => true) = none := by decide
example : check_9f8569187095_59 "新增建设用地土地有偿使用费由批准农用地转用的人民政府自然资源主管部门" false true false (fun _ => true) = none := by decide

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第三十二条（节选）　县级以上人民政府以及开发区管理机构应当
明示义务主体与共同条件
-/
def subjects_f9a55d8ca21e_32 : List String := ["县级以上人民政府以及开发区管理机构"]
def check_f9a55d8ca21e_32 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f9a55d8ca21e_32 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府以及开发区管理机构应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_f9a55d8ca21e_32 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f9a55d8ca21e_32 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f9a55d8ca21e_32 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f9a55d8ca21e_32]
example : check_f9a55d8ca21e_32 "县级以上人民政府以及开发区管理机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_f9a55d8ca21e_32 "县级以上人民政府以及开发区管理机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_f9a55d8ca21e_32 "未列入" true true false (fun _ => true) = none := by decide
example : check_f9a55d8ca21e_32 "县级以上人民政府以及开发区管理机构" true true true (fun _ => true) = none := by decide
example : check_f9a55d8ca21e_32 "县级以上人民政府以及开发区管理机构" false true false (fun _ => true) = none := by decide

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第四十条（节选）　引江济淮工程沿线设区的市、县级人民政府应当
明示义务主体与共同条件
-/
def subjects_69948308459d_40 : List String := ["引江济淮工程沿线设区的市、县级人民政府"]
def check_69948308459d_40 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_69948308459d_40 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "引江济淮工程沿线设区的市、县级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_69948308459d_40 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_69948308459d_40 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_69948308459d_40 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_69948308459d_40]
example : check_69948308459d_40 "引江济淮工程沿线设区的市、县级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_69948308459d_40 "引江济淮工程沿线设区的市、县级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_69948308459d_40 "未列入" true true false (fun _ => true) = none := by decide
example : check_69948308459d_40 "引江济淮工程沿线设区的市、县级人民政府" true true true (fun _ => true) = none := by decide
example : check_69948308459d_40 "引江济淮工程沿线设区的市、县级人民政府" false true false (fun _ => true) = none := by decide

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第六条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_ddacd40fa304_6 : List String := ["各级人民政府"]
def check_ddacd40fa304_6 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ddacd40fa304_6 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ddacd40fa304_6 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ddacd40fa304_6 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ddacd40fa304_6 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ddacd40fa304_6]
example : check_ddacd40fa304_6 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ddacd40fa304_6 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ddacd40fa304_6 "未列入" true true false (fun _ => true) = none := by decide
example : check_ddacd40fa304_6 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_ddacd40fa304_6 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第十四条（节选）　人民法院、人民检察院和县级以上人民政府有关部门应当
明示义务主体与共同条件
-/
def subjects_95cb8e645411_14 : List String := ["人民法院、人民检察院和县级以上人民政府有关部门"]
def check_95cb8e645411_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_95cb8e645411_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "人民法院、人民检察院和县级以上人民政府有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_95cb8e645411_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_95cb8e645411_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_95cb8e645411_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_95cb8e645411_14]
example : check_95cb8e645411_14 "人民法院、人民检察院和县级以上人民政府有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_95cb8e645411_14 "人民法院、人民检察院和县级以上人民政府有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_95cb8e645411_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_95cb8e645411_14 "人民法院、人民检察院和县级以上人民政府有关部门" true true true (fun _ => true) = none := by decide
example : check_95cb8e645411_14 "人民法院、人民检察院和县级以上人民政府有关部门" false true false (fun _ => true) = none := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第二十一条（节选）　设区的市和县级人民政府交通运输行政主管部门可以
行使选择权的主体范围
-/
def subjects_63873c4e4175_21 : List String := ["设区的市和县级人民政府交通运输行政主管部门"]
def check_63873c4e4175_21 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_63873c4e4175_21 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "设区的市和县级人民政府交通运输行政主管部门可以" then "已作选择" else "未作选择")
  else none
theorem rule_63873c4e4175_21 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_63873c4e4175_21 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_63873c4e4175_21 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_63873c4e4175_21]
example : check_63873c4e4175_21 "设区的市和县级人民政府交通运输行政主管部门" true true false (fun _ => true) = some "已作选择" := by decide
example : check_63873c4e4175_21 "设区的市和县级人民政府交通运输行政主管部门" true true false (fun _ => false) = some "未作选择" := by decide
example : check_63873c4e4175_21 "未列入" true true false (fun _ => true) = none := by decide
example : check_63873c4e4175_21 "设区的市和县级人民政府交通运输行政主管部门" true true true (fun _ => true) = none := by decide
example : check_63873c4e4175_21 "设区的市和县级人民政府交通运输行政主管部门" false true false (fun _ => true) = none := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第十六条（节选）　村民委员会、居民委员会应当
明示义务主体与共同条件
-/
def subjects_5438c35b5889_16 : List String := ["村民委员会", "居民委员会"]
def check_5438c35b5889_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5438c35b5889_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "村民委员会、居民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5438c35b5889_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5438c35b5889_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5438c35b5889_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5438c35b5889_16]
example : check_5438c35b5889_16 "村民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5438c35b5889_16 "居民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5438c35b5889_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_5438c35b5889_16 "村民委员会" true true true (fun _ => true) = none := by decide
example : check_5438c35b5889_16 "村民委员会" false true false (fun _ => true) = none := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第二十条（节选）　未成年人的父母或者其他监护人应当
明示义务主体与共同条件
-/
def subjects_5438c35b5889_20 : List String := ["未成年人的父母或者其他监护人"]
def check_5438c35b5889_20 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5438c35b5889_20 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "未成年人的父母或者其他监护人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5438c35b5889_20 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5438c35b5889_20 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5438c35b5889_20 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5438c35b5889_20]
example : check_5438c35b5889_20 "未成年人的父母或者其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5438c35b5889_20 "未成年人的父母或者其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5438c35b5889_20 "未列入" true true false (fun _ => true) = none := by decide
example : check_5438c35b5889_20 "未成年人的父母或者其他监护人" true true true (fun _ => true) = none := by decide
example : check_5438c35b5889_20 "未成年人的父母或者其他监护人" false true false (fun _ => true) = none := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第二十二条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_5438c35b5889_22 : List String := ["单位", "个人"]
def check_5438c35b5889_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5438c35b5889_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_5438c35b5889_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5438c35b5889_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5438c35b5889_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5438c35b5889_22]
example : check_5438c35b5889_22 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_5438c35b5889_22 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_5438c35b5889_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_5438c35b5889_22 "单位" true true true (fun _ => true) = none := by decide
example : check_5438c35b5889_22 "单位" false true false (fun _ => true) = none := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第二十八条（节选）　货运经营者不得运输法律、法规禁止运输的货物
行为限制对象与共同例外
-/
def subjects_36842c2a0965_28 : List String := ["货运经营者"]
def check_36842c2a0965_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_36842c2a0965_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "货运经营者不得运输法律、法规禁止运输的货物" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_36842c2a0965_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_36842c2a0965_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_36842c2a0965_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_36842c2a0965_28]
example : check_36842c2a0965_28 "货运经营者" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_36842c2a0965_28 "货运经营者" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_36842c2a0965_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_36842c2a0965_28 "货运经营者" true true true (fun _ => true) = none := by decide
example : check_36842c2a0965_28 "货运经营者" false true false (fun _ => true) = none := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第三十八条（节选）　邮政企业、快递企业应当
明示义务主体与共同条件
-/
def subjects_38ca8aab94c8_38 : List String := ["邮政企业", "快递企业"]
def check_38ca8aab94c8_38 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_38ca8aab94c8_38 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "邮政企业、快递企业应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_38ca8aab94c8_38 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_38ca8aab94c8_38 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_38ca8aab94c8_38 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_38ca8aab94c8_38]
example : check_38ca8aab94c8_38 "邮政企业" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_38ca8aab94c8_38 "快递企业" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_38ca8aab94c8_38 "未列入" true true false (fun _ => true) = none := by decide
example : check_38ca8aab94c8_38 "邮政企业" true true true (fun _ => true) = none := by decide
example : check_38ca8aab94c8_38 "邮政企业" false true false (fun _ => true) = none := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第三十六条（节选）　铁路车站所在地设区的市、县级人民政府应当
明示义务主体与共同条件
-/
def subjects_312269b9ddcc_36 : List String := ["铁路车站所在地设区的市、县级人民政府"]
def check_312269b9ddcc_36 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_312269b9ddcc_36 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "铁路车站所在地设区的市、县级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_312269b9ddcc_36 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_312269b9ddcc_36 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_312269b9ddcc_36 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_312269b9ddcc_36]
example : check_312269b9ddcc_36 "铁路车站所在地设区的市、县级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_312269b9ddcc_36 "铁路车站所在地设区的市、县级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_312269b9ddcc_36 "未列入" true true false (fun _ => true) = none := by decide
example : check_312269b9ddcc_36 "铁路车站所在地设区的市、县级人民政府" true true true (fun _ => true) = none := by decide
example : check_312269b9ddcc_36 "铁路车站所在地设区的市、县级人民政府" false true false (fun _ => true) = none := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第四十条（节选）　乡镇、街道、工业园区等工会可以
行使选择权的主体范围
-/
def subjects_cd8f31594cfb_40 : List String := ["乡镇、街道、工业园区等工会"]
def check_cd8f31594cfb_40 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_cd8f31594cfb_40 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇、街道、工业园区等工会可以" then "已作选择" else "未作选择")
  else none
theorem rule_cd8f31594cfb_40 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_cd8f31594cfb_40 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_cd8f31594cfb_40 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_cd8f31594cfb_40]
example : check_cd8f31594cfb_40 "乡镇、街道、工业园区等工会" true true false (fun _ => true) = some "已作选择" := by decide
example : check_cd8f31594cfb_40 "乡镇、街道、工业园区等工会" true true false (fun _ => false) = some "未作选择" := by decide
example : check_cd8f31594cfb_40 "未列入" true true false (fun _ => true) = none := by decide
example : check_cd8f31594cfb_40 "乡镇、街道、工业园区等工会" true true true (fun _ => true) = none := by decide
example : check_cd8f31594cfb_40 "乡镇、街道、工业园区等工会" false true false (fun _ => true) = none := by decide

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第九条（节选）　各级人民政府、各部门、各单位应当及时公开预算决算信息
明示义务主体与共同条件
-/
def subjects_b59635758246_9 : List String := ["各级人民政府、各部门、各单位"]
def check_b59635758246_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b59635758246_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府、各部门、各单位应当及时公开预算决算信息" then "已记载履行" else "缺履行记录")
  else none
theorem rule_b59635758246_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b59635758246_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b59635758246_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b59635758246_9]
example : check_b59635758246_9 "各级人民政府、各部门、各单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_b59635758246_9 "各级人民政府、各部门、各单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_b59635758246_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_b59635758246_9 "各级人民政府、各部门、各单位" true true true (fun _ => true) = none := by decide
example : check_b59635758246_9 "各级人民政府、各部门、各单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
