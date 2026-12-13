import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第二十三条（节选）　自然人、法人和非法人组织可以
行使选择权的主体范围
-/
def subjects_d2f6b02d9abf_23 : List String := ["自然人、法人和非法人组织"]
def check_d2f6b02d9abf_23 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_d2f6b02d9abf_23 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "自然人、法人和非法人组织可以" then "已作选择" else "未作选择")
  else none
theorem rule_d2f6b02d9abf_23 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_d2f6b02d9abf_23 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_d2f6b02d9abf_23 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_d2f6b02d9abf_23]
example : check_d2f6b02d9abf_23 "自然人、法人和非法人组织" true true false (fun _ => true) = some "已作选择" := by decide
example : check_d2f6b02d9abf_23 "自然人、法人和非法人组织" true true false (fun _ => false) = some "未作选择" := by decide
example : check_d2f6b02d9abf_23 "未列入" true true false (fun _ => true) = none := by decide
example : check_d2f6b02d9abf_23 "自然人、法人和非法人组织" true true true (fun _ => true) = none := by decide
example : check_d2f6b02d9abf_23 "自然人、法人和非法人组织" false true false (fun _ => true) = none := by decide

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第十六条（节选）　设区的市、自治州人民政府可以根据本行政区域大气环境质量状况和机动车排放污染程度，划定禁止或者限制高排放机动车行驶的区域和时段，并向社会公布
行使选择权的主体范围
-/
def subjects_f247cf0f2efd_16 : List String := ["设区的市、自治州人民政府"]
def check_f247cf0f2efd_16 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_f247cf0f2efd_16 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "设区的市、自治州人民政府可以根据本行政区域大气环境质量状况和机动车排放污染程度，划定禁止或者限制高排放机动车行驶的区域和时段，并向社会公布" then "已作选择" else "未作选择")
  else none
theorem rule_f247cf0f2efd_16 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_f247cf0f2efd_16 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_f247cf0f2efd_16 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_f247cf0f2efd_16]
example : check_f247cf0f2efd_16 "设区的市、自治州人民政府" true true false (fun _ => true) = some "已作选择" := by decide
example : check_f247cf0f2efd_16 "设区的市、自治州人民政府" true true false (fun _ => false) = some "未作选择" := by decide
example : check_f247cf0f2efd_16 "未列入" true true false (fun _ => true) = none := by decide
example : check_f247cf0f2efd_16 "设区的市、自治州人民政府" true true true (fun _ => true) = none := by decide
example : check_f247cf0f2efd_16 "设区的市、自治州人民政府" false true false (fun _ => true) = none := by decide

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第三十一条（节选）　安全生产监督管理、城市管理、环境保护、规划、工商行政管理、国土资源、交通运输、水利、文化等政府有关部门应当
明示义务主体与共同条件
-/
def subjects_9d2f422ff47c_31 : List String := ["安全生产监督管理、城市管理、环境保护、规划、工商行政管理、国土资源、交通运输、水利、文化等政府有关部门"]
def check_9d2f422ff47c_31 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_9d2f422ff47c_31 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "安全生产监督管理、城市管理、环境保护、规划、工商行政管理、国土资源、交通运输、水利、文化等政府有关部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_9d2f422ff47c_31 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_9d2f422ff47c_31 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_9d2f422ff47c_31 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_9d2f422ff47c_31]
example : check_9d2f422ff47c_31 "安全生产监督管理、城市管理、环境保护、规划、工商行政管理、国土资源、交通运输、水利、文化等政府有关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_9d2f422ff47c_31 "安全生产监督管理、城市管理、环境保护、规划、工商行政管理、国土资源、交通运输、水利、文化等政府有关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_9d2f422ff47c_31 "未列入" true true false (fun _ => true) = none := by decide
example : check_9d2f422ff47c_31 "安全生产监督管理、城市管理、环境保护、规划、工商行政管理、国土资源、交通运输、水利、文化等政府有关部门" true true true (fun _ => true) = none := by decide
example : check_9d2f422ff47c_31 "安全生产监督管理、城市管理、环境保护、规划、工商行政管理、国土资源、交通运输、水利、文化等政府有关部门" false true false (fun _ => true) = none := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第三条（节选）　乡镇人民政府、城市街道办事处应当明确相应的机构和人员
明示义务主体与共同条件
-/
def subjects_796b1feae33f_3 : List String := ["乡镇人民政府", "城市街道办事处"]
def check_796b1feae33f_3 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_796b1feae33f_3 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "乡镇人民政府、城市街道办事处应当明确相应的机构和人员" then "已记载履行" else "缺履行记录")
  else none
theorem rule_796b1feae33f_3 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_796b1feae33f_3 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_796b1feae33f_3 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_796b1feae33f_3]
example : check_796b1feae33f_3 "乡镇人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_796b1feae33f_3 "城市街道办事处" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_796b1feae33f_3 "未列入" true true false (fun _ => true) = none := by decide
example : check_796b1feae33f_3 "乡镇人民政府" true true true (fun _ => true) = none := by decide
example : check_796b1feae33f_3 "乡镇人民政府" false true false (fun _ => true) = none := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第二十二条（节选）　旅店、歌舞厅、酒吧、网吧、休闲会馆、俱乐部、美容美发、桑拿、足浴等经营服务场所及其从业人员不得
行为限制对象与共同例外
-/
def subjects_796b1feae33f_22 : List String := ["旅店、歌舞厅、酒吧、网吧、休闲会馆、俱乐部、美容美发、桑拿、足浴等经营服务场所及其从业人员"]
def check_796b1feae33f_22 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_796b1feae33f_22 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "旅店、歌舞厅、酒吧、网吧、休闲会馆、俱乐部、美容美发、桑拿、足浴等经营服务场所及其从业人员不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_796b1feae33f_22 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_796b1feae33f_22 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_796b1feae33f_22 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_796b1feae33f_22]
example : check_796b1feae33f_22 "旅店、歌舞厅、酒吧、网吧、休闲会馆、俱乐部、美容美发、桑拿、足浴等经营服务场所及其从业人员" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_796b1feae33f_22 "旅店、歌舞厅、酒吧、网吧、休闲会馆、俱乐部、美容美发、桑拿、足浴等经营服务场所及其从业人员" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_796b1feae33f_22 "未列入" true true false (fun _ => true) = none := by decide
example : check_796b1feae33f_22 "旅店、歌舞厅、酒吧、网吧、休闲会馆、俱乐部、美容美发、桑拿、足浴等经营服务场所及其从业人员" true true true (fun _ => true) = none := by decide
example : check_796b1feae33f_22 "旅店、歌舞厅、酒吧、网吧、休闲会馆、俱乐部、美容美发、桑拿、足浴等经营服务场所及其从业人员" false true false (fun _ => true) = none := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第六条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_6541e4dba106_6 : List String := ["单位", "个人"]
def check_6541e4dba106_6 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6541e4dba106_6 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_6541e4dba106_6 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6541e4dba106_6 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6541e4dba106_6 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6541e4dba106_6]
example : check_6541e4dba106_6 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_6541e4dba106_6 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_6541e4dba106_6 "未列入" true true false (fun _ => true) = none := by decide
example : check_6541e4dba106_6 "单位" true true true (fun _ => true) = none := by decide
example : check_6541e4dba106_6 "单位" false true false (fun _ => true) = none := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第十四条（节选）　省人民政府及其科学技术主管部门应当
明示义务主体与共同条件
-/
def subjects_6541e4dba106_14 : List String := ["省人民政府及其科学技术主管部门"]
def check_6541e4dba106_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_6541e4dba106_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "省人民政府及其科学技术主管部门应当" then "已记载履行" else "缺履行记录")
  else none
theorem rule_6541e4dba106_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_6541e4dba106_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_6541e4dba106_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_6541e4dba106_14]
example : check_6541e4dba106_14 "省人民政府及其科学技术主管部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_6541e4dba106_14 "省人民政府及其科学技术主管部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_6541e4dba106_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_6541e4dba106_14 "省人民政府及其科学技术主管部门" true true true (fun _ => true) = none := by decide
example : check_6541e4dba106_14 "省人民政府及其科学技术主管部门" false true false (fun _ => true) = none := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第九条（节选）　森林经营者应当选用良种壮苗适地适树造林
明示义务主体与共同条件
-/
def subjects_0dada6e1046a_9 : List String := ["森林经营者"]
def check_0dada6e1046a_9 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_0dada6e1046a_9 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "森林经营者应当选用良种壮苗适地适树造林" then "已记载履行" else "缺履行记录")
  else none
theorem rule_0dada6e1046a_9 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_0dada6e1046a_9 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_0dada6e1046a_9 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_0dada6e1046a_9]
example : check_0dada6e1046a_9 "森林经营者" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_0dada6e1046a_9 "森林经营者" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_0dada6e1046a_9 "未列入" true true false (fun _ => true) = none := by decide
example : check_0dada6e1046a_9 "森林经营者" true true true (fun _ => true) = none := by decide
example : check_0dada6e1046a_9 "森林经营者" false true false (fun _ => true) = none := by decide

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第十四条（节选）　通用机场所在地人民政府及其相关部门应当会同民航主管部门，按照国家规定划定通用机场净空保护区域、电磁环境保护区域和禁止、限制建设噪声敏感建筑物的区域，并依法实施管理
明示义务主体与共同条件
-/
def subjects_32d2c9be3bea_14 : List String := ["通用机场所在地人民政府及其相关部门"]
def check_32d2c9be3bea_14 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_32d2c9be3bea_14 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "通用机场所在地人民政府及其相关部门应当会同民航主管部门，按照国家规定划定通用机场净空保护区域、电磁环境保护区域和禁止、限制建设噪声敏感建筑物的区域，并依法实施管理" then "已记载履行" else "缺履行记录")
  else none
theorem rule_32d2c9be3bea_14 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_32d2c9be3bea_14 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_32d2c9be3bea_14 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_32d2c9be3bea_14]
example : check_32d2c9be3bea_14 "通用机场所在地人民政府及其相关部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_32d2c9be3bea_14 "通用机场所在地人民政府及其相关部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_32d2c9be3bea_14 "未列入" true true false (fun _ => true) = none := by decide
example : check_32d2c9be3bea_14 "通用机场所在地人民政府及其相关部门" true true true (fun _ => true) = none := by decide
example : check_32d2c9be3bea_14 "通用机场所在地人民政府及其相关部门" false true false (fun _ => true) = none := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第三十四条（节选）　快递企业及其从业人员不得
行为限制对象与共同例外
-/
def subjects_02f218506635_34 : List String := ["快递企业及其从业人员"]
def check_02f218506635_34 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_02f218506635_34 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "快递企业及其从业人员不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_02f218506635_34 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_02f218506635_34 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_02f218506635_34 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_02f218506635_34]
example : check_02f218506635_34 "快递企业及其从业人员" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_02f218506635_34 "快递企业及其从业人员" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_02f218506635_34 "未列入" true true false (fun _ => true) = none := by decide
example : check_02f218506635_34 "快递企业及其从业人员" true true true (fun _ => true) = none := by decide
example : check_02f218506635_34 "快递企业及其从业人员" false true false (fun _ => true) = none := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第三十七条（节选）　任何单位和个人不得
行为限制对象与共同例外
-/
def subjects_02f218506635_37 : List String := ["单位", "个人"]
def check_02f218506635_37 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_02f218506635_37 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "任何单位和个人不得" then "记载受限行为" else "未见受限行为")
  else none
theorem rule_02f218506635_37 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_02f218506635_37 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_02f218506635_37 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_02f218506635_37]
example : check_02f218506635_37 "单位" true true false (fun _ => true) = some "记载受限行为" := by decide
example : check_02f218506635_37 "个人" true true false (fun _ => false) = some "未见受限行为" := by decide
example : check_02f218506635_37 "未列入" true true false (fun _ => true) = none := by decide
example : check_02f218506635_37 "单位" true true true (fun _ => true) = none := by decide
example : check_02f218506635_37 "单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement
