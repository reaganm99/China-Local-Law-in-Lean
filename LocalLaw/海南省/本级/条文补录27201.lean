import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第十七条（节选）　国家公园管理机构应当采取以下措施加强对海南长臂猿的保护
明示义务主体与共同条件
-/
def subjects_498efbd5e64d_17 : List String := ["国家公园管理机构"]
def check_498efbd5e64d_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_498efbd5e64d_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "国家公园管理机构应当采取以下措施加强对海南长臂猿的保护" then "已记载履行" else "缺履行记录")
  else none
theorem rule_498efbd5e64d_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_498efbd5e64d_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_498efbd5e64d_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_498efbd5e64d_17]
example : check_498efbd5e64d_17 "国家公园管理机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_498efbd5e64d_17 "国家公园管理机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_498efbd5e64d_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_498efbd5e64d_17 "国家公园管理机构" true true true (fun _ => true) = none := by decide
example : check_498efbd5e64d_17 "国家公园管理机构" false true false (fun _ => true) = none := by decide

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第四条（节选）　产品的生产者、销售者必须
明示义务主体与共同条件
-/
def subjects_817c99c75cae_4 : List String := ["产品的生产者、销售者"]
def check_817c99c75cae_4 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_817c99c75cae_4 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "产品的生产者、销售者必须" then "已记载履行" else "缺履行记录")
  else none
theorem rule_817c99c75cae_4 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_817c99c75cae_4 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_817c99c75cae_4 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_817c99c75cae_4]
example : check_817c99c75cae_4 "产品的生产者、销售者" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_817c99c75cae_4 "产品的生产者、销售者" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_817c99c75cae_4 "未列入" true true false (fun _ => true) = none := by decide
example : check_817c99c75cae_4 "产品的生产者、销售者" true true true (fun _ => true) = none := by decide
example : check_817c99c75cae_4 "产品的生产者、销售者" false true false (fun _ => true) = none := by decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第三十九条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_2d7c3fc23df0_39 : List String := ["单位", "个人"]
def check_2d7c3fc23df0_39 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_2d7c3fc23df0_39 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_2d7c3fc23df0_39 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_2d7c3fc23df0_39 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_2d7c3fc23df0_39 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_2d7c3fc23df0_39]
example : check_2d7c3fc23df0_39 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_2d7c3fc23df0_39 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_2d7c3fc23df0_39 "未列入" true true false (fun _ => true) = none := by decide
example : check_2d7c3fc23df0_39 "单位" true true true (fun _ => true) = none := by decide
example : check_2d7c3fc23df0_39 "单位" false true false (fun _ => true) = none := by decide

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第二十二条（节选）　乡镇人民政府和派出所、司法所、基层妇联组织、村（居）民委员会应当
明示义务主体与共同条件
-/
def subjects_ca28d14acef3_22 : List String := ["乡镇人民政府和派出所、司法所、基层妇联组织、村（居）民委员会"]
def check_ca28d14acef3_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ca28d14acef3_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇人民政府和派出所、司法所、基层妇联组织、村（居）民委员会应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ca28d14acef3_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ca28d14acef3_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ca28d14acef3_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ca28d14acef3_22]
example : check_ca28d14acef3_22 "乡镇人民政府和派出所、司法所、基层妇联组织、村（居）民委员会" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ca28d14acef3_22 "乡镇人民政府和派出所、司法所、基层妇联组织、村（居）民委员会" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ca28d14acef3_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_ca28d14acef3_22 "乡镇人民政府和派出所、司法所、基层妇联组织、村（居）民委员会" true true true (fun _ => true) = none := by decide
example : check_ca28d14acef3_22 "乡镇人民政府和派出所、司法所、基层妇联组织、村（居）民委员会" false true false (fun _ => true) = none := by decide

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当
明示义务主体与共同条件
-/
def subjects_99cf8c9b3150_10 : List String := ["未成年人的父母或者其他监护人"]
def check_99cf8c9b3150_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_99cf8c9b3150_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "未成年人的父母或者其他监护人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_99cf8c9b3150_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_99cf8c9b3150_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_99cf8c9b3150_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_99cf8c9b3150_10]
example : check_99cf8c9b3150_10 "未成年人的父母或者其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_99cf8c9b3150_10 "未成年人的父母或者其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_99cf8c9b3150_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_99cf8c9b3150_10 "未成年人的父母或者其他监护人" true true true (fun _ => true) = none := by decide
example : check_99cf8c9b3150_10 "未成年人的父母或者其他监护人" false true false (fun _ => true) = none := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第四条（节选）　市、县（区）、自治县人民政府应当
明示义务主体与共同条件
-/
def subjects_3a76c6a7c110_4 : List String := ["市、县（区）、自治县人民政府"]
def check_3a76c6a7c110_4 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_3a76c6a7c110_4 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "市、县（区）、自治县人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_3a76c6a7c110_4 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_3a76c6a7c110_4 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_3a76c6a7c110_4 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_3a76c6a7c110_4]
example : check_3a76c6a7c110_4 "市、县（区）、自治县人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_3a76c6a7c110_4 "市、县（区）、自治县人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_3a76c6a7c110_4 "未列入" true true false (fun _ => true) = none := by decide
example : check_3a76c6a7c110_4 "市、县（区）、自治县人民政府" true true true (fun _ => true) = none := by decide
example : check_3a76c6a7c110_4 "市、县（区）、自治县人民政府" false true false (fun _ => true) = none := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第十条（节选）　各级人民政府和农业农村等有关部门、新闻媒体应当
明示义务主体与共同条件
-/
def subjects_3a76c6a7c110_10 : List String := ["各级人民政府和农业农村等有关部门、新闻媒体"]
def check_3a76c6a7c110_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_3a76c6a7c110_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和农业农村等有关部门、新闻媒体应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_3a76c6a7c110_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_3a76c6a7c110_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_3a76c6a7c110_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_3a76c6a7c110_10]
example : check_3a76c6a7c110_10 "各级人民政府和农业农村等有关部门、新闻媒体" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_3a76c6a7c110_10 "各级人民政府和农业农村等有关部门、新闻媒体" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_3a76c6a7c110_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_3a76c6a7c110_10 "各级人民政府和农业农村等有关部门、新闻媒体" true true true (fun _ => true) = none := by decide
example : check_3a76c6a7c110_10 "各级人民政府和农业农村等有关部门、新闻媒体" false true false (fun _ => true) = none := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第三十三条（节选）　港口、机场等相关单位应当
明示义务主体与共同条件
-/
def subjects_b74b4ce88ee8_33 : List String := ["港口、机场等相关单位"]
def check_b74b4ce88ee8_33 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_b74b4ce88ee8_33 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "港口、机场等相关单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_b74b4ce88ee8_33 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_b74b4ce88ee8_33 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_b74b4ce88ee8_33 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_b74b4ce88ee8_33]
example : check_b74b4ce88ee8_33 "港口、机场等相关单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_b74b4ce88ee8_33 "港口、机场等相关单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_b74b4ce88ee8_33 "未列入" true true false (fun _ => true) = none := by decide
example : check_b74b4ce88ee8_33 "港口、机场等相关单位" true true true (fun _ => true) = none := by decide
example : check_b74b4ce88ee8_33 "港口、机场等相关单位" false true false (fun _ => true) = none := by decide

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第四条（节选）　各级人民政府应当
明示义务主体与共同条件
-/
def subjects_e9152350f818_4 : List String := ["各级人民政府"]
def check_e9152350f818_4 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e9152350f818_4 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e9152350f818_4 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e9152350f818_4 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e9152350f818_4 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e9152350f818_4]
example : check_e9152350f818_4 "各级人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e9152350f818_4 "各级人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e9152350f818_4 "未列入" true true false (fun _ => true) = none := by decide
example : check_e9152350f818_4 "各级人民政府" true true true (fun _ => true) = none := by decide
example : check_e9152350f818_4 "各级人民政府" false true false (fun _ => true) = none := by decide

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第三十五条（节选）　铁路、公路的经营单位或者养护单位应当
明示义务主体与共同条件
-/
def subjects_e9152350f818_35 : List String := ["铁路、公路的经营单位或者养护单位"]
def check_e9152350f818_35 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_e9152350f818_35 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "铁路、公路的经营单位或者养护单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_e9152350f818_35 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_e9152350f818_35 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_e9152350f818_35 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_e9152350f818_35]
example : check_e9152350f818_35 "铁路、公路的经营单位或者养护单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_e9152350f818_35 "铁路、公路的经营单位或者养护单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_e9152350f818_35 "未列入" true true false (fun _ => true) = none := by decide
example : check_e9152350f818_35 "铁路、公路的经营单位或者养护单位" true true true (fun _ => true) = none := by decide
example : check_e9152350f818_35 "铁路、公路的经营单位或者养护单位" false true false (fun _ => true) = none := by decide

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第十七条（节选）　各级人民政府、有关部门和单位应当
明示义务主体与共同条件
-/
def subjects_8dff7c4621df_17 : List String := ["各级人民政府、有关部门和单位"]
def check_8dff7c4621df_17 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8dff7c4621df_17 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府、有关部门和单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8dff7c4621df_17 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8dff7c4621df_17 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8dff7c4621df_17 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8dff7c4621df_17]
example : check_8dff7c4621df_17 "各级人民政府、有关部门和单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8dff7c4621df_17 "各级人民政府、有关部门和单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8dff7c4621df_17 "未列入" true true false (fun _ => true) = none := by decide
example : check_8dff7c4621df_17 "各级人民政府、有关部门和单位" true true true (fun _ => true) = none := by decide
example : check_8dff7c4621df_17 "各级人民政府、有关部门和单位" false true false (fun _ => true) = none := by decide

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第十三条（节选）　省和市、县、自治县测绘地理信息主管部门应当依托云计算、大数据等现代信息技术
明示义务主体与共同条件
-/
def subjects_259d9aa9d1dc_13 : List String := ["省和市、县、自治县测绘地理信息主管部门"]
def check_259d9aa9d1dc_13 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_259d9aa9d1dc_13 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省和市、县、自治县测绘地理信息主管部门应当依托云计算、大数据等现代信息技术" then "已记载履行" else "缺履行记录")
  else none
theorem rule_259d9aa9d1dc_13 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_259d9aa9d1dc_13 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_259d9aa9d1dc_13 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_259d9aa9d1dc_13]
example : check_259d9aa9d1dc_13 "省和市、县、自治县测绘地理信息主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_259d9aa9d1dc_13 "省和市、县、自治县测绘地理信息主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_259d9aa9d1dc_13 "未列入" true true false (fun _ => true) = none := by decide
example : check_259d9aa9d1dc_13 "省和市、县、自治县测绘地理信息主管部门" true true true (fun _ => true) = none := by decide
example : check_259d9aa9d1dc_13 "省和市、县、自治县测绘地理信息主管部门" false true false (fun _ => true) = none := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第十八条（节选）　文化、广播、电视、新闻、出版部门负责对文化市场的管理
明示办理主体与职责范围
-/
def subjects_87004d71769d_18 : List String := ["文化、广播、电视、新闻、出版部门"]
def check_87004d71769d_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_87004d71769d_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "文化、广播、电视、新闻、出版部门负责对文化市场的管理" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_87004d71769d_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_87004d71769d_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_87004d71769d_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_87004d71769d_18]
example : check_87004d71769d_18 "文化、广播、电视、新闻、出版部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_87004d71769d_18 "文化、广播、电视、新闻、出版部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_87004d71769d_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_87004d71769d_18 "文化、广播、电视、新闻、出版部门" true true true (fun _ => true) = none := by decide
example : check_87004d71769d_18 "文化、广播、电视、新闻、出版部门" false true false (fun _ => true) = none := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第二十三条（节选）　城建规划、土地管理部门负责
明示办理主体与职责范围
-/
def subjects_87004d71769d_23 : List String := ["城建规划、土地管理部门"]
def check_87004d71769d_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_87004d71769d_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "城建规划、土地管理部门负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_87004d71769d_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_87004d71769d_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_87004d71769d_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_87004d71769d_23]
example : check_87004d71769d_23 "城建规划、土地管理部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_87004d71769d_23 "城建规划、土地管理部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_87004d71769d_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_87004d71769d_23 "城建规划、土地管理部门" true true true (fun _ => true) = none := by decide
example : check_87004d71769d_23 "城建规划、土地管理部门" false true false (fun _ => true) = none := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第二十四条（节选）　交通运输部门负责执行交通运输法规
明示办理主体与职责范围
-/
def subjects_87004d71769d_24 : List String := ["交通运输部门"]
def check_87004d71769d_24 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_87004d71769d_24 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "交通运输部门负责执行交通运输法规" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_87004d71769d_24 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_87004d71769d_24 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_87004d71769d_24 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_87004d71769d_24]
example : check_87004d71769d_24 "交通运输部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_87004d71769d_24 "交通运输部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_87004d71769d_24 "未列入" true true false (fun _ => true) = none := by decide
example : check_87004d71769d_24 "交通运输部门" true true true (fun _ => true) = none := by decide
example : check_87004d71769d_24 "交通运输部门" false true false (fun _ => true) = none := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第二十八条（节选）　团体、企事业单位和其他社会组织应当
明示义务主体与共同条件
-/
def subjects_87004d71769d_28 : List String := ["团体、企事业单位和其他社会组织"]
def check_87004d71769d_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_87004d71769d_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "团体、企事业单位和其他社会组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_87004d71769d_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_87004d71769d_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_87004d71769d_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_87004d71769d_28]
example : check_87004d71769d_28 "团体、企事业单位和其他社会组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_87004d71769d_28 "团体、企事业单位和其他社会组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_87004d71769d_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_87004d71769d_28 "团体、企事业单位和其他社会组织" true true true (fun _ => true) = none := by decide
example : check_87004d71769d_28 "团体、企事业单位和其他社会组织" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
