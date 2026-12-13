import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第十九条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_da67c7d32c61_19 : List String := ["单位", "个人"]
def check_da67c7d32c61_19 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_da67c7d32c61_19 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_da67c7d32c61_19 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_da67c7d32c61_19 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_da67c7d32c61_19 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_da67c7d32c61_19]
example : check_da67c7d32c61_19 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_da67c7d32c61_19 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_da67c7d32c61_19 "未列入" true true false (fun _ => true) = none := by decide
example : check_da67c7d32c61_19 "单位" true true true (fun _ => true) = none := by decide
example : check_da67c7d32c61_19 "单位" false true false (fun _ => true) = none := by decide

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第三十九条（节选）　县级以上农业农村等有关主管部门和农业技术推广机构、农业社会化服务组织应当
明示义务主体与共同条件
-/
def subjects_5cbe3c1717c0_39 : List String := ["县级以上农业农村等有关主管部门和农业技术推广机构、农业社会化服务组织"]
def check_5cbe3c1717c0_39 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_5cbe3c1717c0_39 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上农业农村等有关主管部门和农业技术推广机构、农业社会化服务组织应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_5cbe3c1717c0_39 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_5cbe3c1717c0_39 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_5cbe3c1717c0_39 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_5cbe3c1717c0_39]
example : check_5cbe3c1717c0_39 "县级以上农业农村等有关主管部门和农业技术推广机构、农业社会化服务组织" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_5cbe3c1717c0_39 "县级以上农业农村等有关主管部门和农业技术推广机构、农业社会化服务组织" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_5cbe3c1717c0_39 "未列入" true true false (fun _ => true) = none := by decide
example : check_5cbe3c1717c0_39 "县级以上农业农村等有关主管部门和农业技术推广机构、农业社会化服务组织" true true true (fun _ => true) = none := by decide
example : check_5cbe3c1717c0_39 "县级以上农业农村等有关主管部门和农业技术推广机构、农业社会化服务组织" false true false (fun _ => true) = none := by decide

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第十二条（节选）　学校、幼儿园应当
明示义务主体与共同条件
-/
def subjects_9820746e7b81_12 : List String := ["学校", "幼儿园"]
def check_9820746e7b81_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_9820746e7b81_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "学校、幼儿园应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_9820746e7b81_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_9820746e7b81_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_9820746e7b81_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_9820746e7b81_12]
example : check_9820746e7b81_12 "学校" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_9820746e7b81_12 "幼儿园" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_9820746e7b81_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_9820746e7b81_12 "学校" true true true (fun _ => true) = none := by decide
example : check_9820746e7b81_12 "学校" false true false (fun _ => true) = none := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第五十八条（节选）　县级以上人民政府应当
明示义务主体与共同条件
-/
def subjects_1882bff3fd14_58 : List String := ["县级以上人民政府"]
def check_1882bff3fd14_58 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1882bff3fd14_58 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_1882bff3fd14_58 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1882bff3fd14_58 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1882bff3fd14_58 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1882bff3fd14_58]
example : check_1882bff3fd14_58 "县级以上人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_1882bff3fd14_58 "县级以上人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_1882bff3fd14_58 "未列入" true true false (fun _ => true) = none := by decide
example : check_1882bff3fd14_58 "县级以上人民政府" true true true (fun _ => true) = none := by decide
example : check_1882bff3fd14_58 "县级以上人民政府" false true false (fun _ => true) = none := by decide

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当
明示义务主体与共同条件
-/
def subjects_46d9e6c60d7d_10 : List String := ["未成年人的父母或者其他监护人"]
def check_46d9e6c60d7d_10 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_46d9e6c60d7d_10 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "未成年人的父母或者其他监护人应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_46d9e6c60d7d_10 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_46d9e6c60d7d_10 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_46d9e6c60d7d_10 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_46d9e6c60d7d_10]
example : check_46d9e6c60d7d_10 "未成年人的父母或者其他监护人" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_46d9e6c60d7d_10 "未成年人的父母或者其他监护人" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_46d9e6c60d7d_10 "未列入" true true false (fun _ => true) = none := by decide
example : check_46d9e6c60d7d_10 "未成年人的父母或者其他监护人" true true true (fun _ => true) = none := by decide
example : check_46d9e6c60d7d_10 "未成年人的父母或者其他监护人" false true false (fun _ => true) = none := by decide

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第二十六条（节选）　任何组织和个人不得
行为限制对象与共同例外
-/
def subjects_ede803ddb212_26 : List String := ["组织", "个人"]
def check_ede803ddb212_26 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ede803ddb212_26 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何组织和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_ede803ddb212_26 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ede803ddb212_26 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ede803ddb212_26 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ede803ddb212_26]
example : check_ede803ddb212_26 "组织" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_ede803ddb212_26 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_ede803ddb212_26 "未列入" true true false (fun _ => true) = none := by decide
example : check_ede803ddb212_26 "组织" true true true (fun _ => true) = none := by decide
example : check_ede803ddb212_26 "组织" false true false (fun _ => true) = none := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第十二条（节选）　各级人民政府和有关部门应当
明示义务主体与共同条件
-/
def subjects_22c99d627fbe_12 : List String := ["各级人民政府和有关部门"]
def check_22c99d627fbe_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_22c99d627fbe_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府和有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_22c99d627fbe_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_22c99d627fbe_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_22c99d627fbe_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_22c99d627fbe_12]
example : check_22c99d627fbe_12 "各级人民政府和有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_22c99d627fbe_12 "各级人民政府和有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_22c99d627fbe_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_22c99d627fbe_12 "各级人民政府和有关部门" true true true (fun _ => true) = none := by decide
example : check_22c99d627fbe_12 "各级人民政府和有关部门" false true false (fun _ => true) = none := by decide

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第十一条（节选）　〔区域协作与联动机制〕县级以上人民政府应当
明示义务主体与共同条件
-/
def subjects_8aee92e0b832_11 : List String := ["〔区域协作与联动机制〕县级以上人民政府"]
def check_8aee92e0b832_11 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_8aee92e0b832_11 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "〔区域协作与联动机制〕县级以上人民政府应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_8aee92e0b832_11 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_8aee92e0b832_11 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_8aee92e0b832_11 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_8aee92e0b832_11]
example : check_8aee92e0b832_11 "〔区域协作与联动机制〕县级以上人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_8aee92e0b832_11 "〔区域协作与联动机制〕县级以上人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_8aee92e0b832_11 "未列入" true true false (fun _ => true) = none := by decide
example : check_8aee92e0b832_11 "〔区域协作与联动机制〕县级以上人民政府" true true true (fun _ => true) = none := by decide
example : check_8aee92e0b832_11 "〔区域协作与联动机制〕县级以上人民政府" false true false (fun _ => true) = none := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第八条（节选）　县级以上人民政府及其有关部门、涉辐单位应当
明示义务主体与共同条件
-/
def subjects_66410aa3f088_8 : List String := ["县级以上人民政府及其有关部门、涉辐单位"]
def check_66410aa3f088_8 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_66410aa3f088_8 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其有关部门、涉辐单位应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_66410aa3f088_8 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_66410aa3f088_8 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_66410aa3f088_8 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_66410aa3f088_8]
example : check_66410aa3f088_8 "县级以上人民政府及其有关部门、涉辐单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_66410aa3f088_8 "县级以上人民政府及其有关部门、涉辐单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_66410aa3f088_8 "未列入" true true false (fun _ => true) = none := by decide
example : check_66410aa3f088_8 "县级以上人民政府及其有关部门、涉辐单位" true true true (fun _ => true) = none := by decide
example : check_66410aa3f088_8 "县级以上人民政府及其有关部门、涉辐单位" false true false (fun _ => true) = none := by decide

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第三十一条（节选）　省无线电主管部门及其派出机构应当
明示义务主体与共同条件
-/
def subjects_7b73e7fdc556_31 : List String := ["省无线电主管部门及其派出机构"]
def check_7b73e7fdc556_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_7b73e7fdc556_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省无线电主管部门及其派出机构应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_7b73e7fdc556_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_7b73e7fdc556_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_7b73e7fdc556_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_7b73e7fdc556_31]
example : check_7b73e7fdc556_31 "省无线电主管部门及其派出机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_7b73e7fdc556_31 "省无线电主管部门及其派出机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_7b73e7fdc556_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_7b73e7fdc556_31 "省无线电主管部门及其派出机构" true true true (fun _ => true) = none := by decide
example : check_7b73e7fdc556_31 "省无线电主管部门及其派出机构" false true false (fun _ => true) = none := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第七条（节选）　各级人民政府及有关部门、新闻媒体应当
明示义务主体与共同条件
-/
def subjects_c71534bd0c83_7 : List String := ["各级人民政府及有关部门、新闻媒体"]
def check_c71534bd0c83_7 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c71534bd0c83_7 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "各级人民政府及有关部门、新闻媒体应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c71534bd0c83_7 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c71534bd0c83_7 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c71534bd0c83_7 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c71534bd0c83_7]
example : check_c71534bd0c83_7 "各级人民政府及有关部门、新闻媒体" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c71534bd0c83_7 "各级人民政府及有关部门、新闻媒体" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c71534bd0c83_7 "未列入" true true false (fun _ => true) = none := by decide
example : check_c71534bd0c83_7 "各级人民政府及有关部门、新闻媒体" true true true (fun _ => true) = none := by decide
example : check_c71534bd0c83_7 "各级人民政府及有关部门、新闻媒体" false true false (fun _ => true) = none := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第二十条（节选）　县级以上林检机构应当
明示义务主体与共同条件
-/
def subjects_c71534bd0c83_20 : List String := ["县级以上林检机构"]
def check_c71534bd0c83_20 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_c71534bd0c83_20 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上林检机构应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_c71534bd0c83_20 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_c71534bd0c83_20 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_c71534bd0c83_20 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_c71534bd0c83_20]
example : check_c71534bd0c83_20 "县级以上林检机构" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_c71534bd0c83_20 "县级以上林检机构" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_c71534bd0c83_20 "未列入" true true false (fun _ => true) = none := by decide
example : check_c71534bd0c83_20 "县级以上林检机构" true true true (fun _ => true) = none := by decide
example : check_c71534bd0c83_20 "县级以上林检机构" false true false (fun _ => true) = none := by decide

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第三十五条（节选）　县级以上人民政府及其农业农村、生态环境等有关行政主管部门应当采取措施
明示义务主体与共同条件
-/
def subjects_959e08de7261_35 : List String := ["县级以上人民政府及其农业农村、生态环境等有关行政主管部门"]
def check_959e08de7261_35 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_959e08de7261_35 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府及其农业农村、生态环境等有关行政主管部门应当采取措施" then "已记载履行" else "缺履行记录")
  else none
theorem rule_959e08de7261_35 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_959e08de7261_35 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_959e08de7261_35 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_959e08de7261_35]
example : check_959e08de7261_35 "县级以上人民政府及其农业农村、生态环境等有关行政主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_959e08de7261_35 "县级以上人民政府及其农业农村、生态环境等有关行政主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_959e08de7261_35 "未列入" true true false (fun _ => true) = none := by decide
example : check_959e08de7261_35 "县级以上人民政府及其农业农村、生态环境等有关行政主管部门" true true true (fun _ => true) = none := by decide
example : check_959e08de7261_35 "县级以上人民政府及其农业农村、生态环境等有关行政主管部门" false true false (fun _ => true) = none := by decide

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第十八条（节选）　卫生和计划生育以及食品和药品监督管理部门负责
明示办理主体与职责范围
-/
def subjects_ef23a25d815c_18 : List String := ["卫生和计划生育以及食品和药品监督管理部门"]
def check_ef23a25d815c_18 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ef23a25d815c_18 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "卫生和计划生育以及食品和药品监督管理部门负责" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_ef23a25d815c_18 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ef23a25d815c_18 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ef23a25d815c_18 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ef23a25d815c_18]
example : check_ef23a25d815c_18 "卫生和计划生育以及食品和药品监督管理部门" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_ef23a25d815c_18 "卫生和计划生育以及食品和药品监督管理部门" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_ef23a25d815c_18 "未列入" true true false (fun _ => true) = none := by decide
example : check_ef23a25d815c_18 "卫生和计划生育以及食品和药品监督管理部门" true true true (fun _ => true) = none := by decide
example : check_ef23a25d815c_18 "卫生和计划生育以及食品和药品监督管理部门" false true false (fun _ => true) = none := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第二十八条（节选）　邮政企业及其工作人员不得
行为限制对象与共同例外
-/
def subjects_1dd78c77459d_28 : List String := ["邮政企业及其工作人员"]
def check_1dd78c77459d_28 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1dd78c77459d_28 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "邮政企业及其工作人员不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_1dd78c77459d_28 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1dd78c77459d_28 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1dd78c77459d_28 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1dd78c77459d_28]
example : check_1dd78c77459d_28 "邮政企业及其工作人员" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_1dd78c77459d_28 "邮政企业及其工作人员" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_1dd78c77459d_28 "未列入" true true false (fun _ => true) = none := by decide
example : check_1dd78c77459d_28 "邮政企业及其工作人员" true true true (fun _ => true) = none := by decide
example : check_1dd78c77459d_28 "邮政企业及其工作人员" false true false (fun _ => true) = none := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第四十九条（节选）　邮政企业、快递企业及其工作人员不得
行为限制对象与共同例外
-/
def subjects_1dd78c77459d_49 : List String := ["邮政企业、快递企业及其工作人员"]
def check_1dd78c77459d_49 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_1dd78c77459d_49 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "邮政企业、快递企业及其工作人员不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_1dd78c77459d_49 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_1dd78c77459d_49 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_1dd78c77459d_49 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_1dd78c77459d_49]
example : check_1dd78c77459d_49 "邮政企业、快递企业及其工作人员" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_1dd78c77459d_49 "邮政企业、快递企业及其工作人员" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_1dd78c77459d_49 "未列入" true true false (fun _ => true) = none := by decide
example : check_1dd78c77459d_49 "邮政企业、快递企业及其工作人员" true true true (fun _ => true) = none := by decide
example : check_1dd78c77459d_49 "邮政企业、快递企业及其工作人员" false true false (fun _ => true) = none := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第七十三条（节选）　县级以上卫生健康、市场监督管理等有关部门应当
明示义务主体与共同条件
-/
def subjects_0e4ea36d8450_73 : List String := ["县级以上卫生健康、市场监督管理等有关部门"]
def check_0e4ea36d8450_73 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0e4ea36d8450_73 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上卫生健康、市场监督管理等有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0e4ea36d8450_73 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0e4ea36d8450_73 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0e4ea36d8450_73 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0e4ea36d8450_73]
example : check_0e4ea36d8450_73 "县级以上卫生健康、市场监督管理等有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0e4ea36d8450_73 "县级以上卫生健康、市场监督管理等有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0e4ea36d8450_73 "未列入" true true false (fun _ => true) = none := by decide
example : check_0e4ea36d8450_73 "县级以上卫生健康、市场监督管理等有关部门" true true true (fun _ => true) = none := by decide
example : check_0e4ea36d8450_73 "县级以上卫生健康、市场监督管理等有关部门" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
