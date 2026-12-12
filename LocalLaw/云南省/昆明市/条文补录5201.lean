import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第四条（节选）　涉及不可移动文物、地下文物、名人故（旧）居、传统地名、古树名木、工业遗产、非物质文化遗产、世界文化遗产、世界自然遗产、风景名胜等，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_1fb030bb8a9d_4 : Rule :=
  ⟨"涉及不可移动文物、地下文物、名人故（旧）居、传统地名、古树名木、工业遗产、非物质文化遗产、世界文化遗产、世界自然遗产、风景名胜等，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_1fb030bb8a9d_4 (e : Evidence) :
    review check_1fb030bb8a9d_4 e = .conforms ↔ aligned check_1fb030bb8a9d_4 e :=
  aligned_iff check_1fb030bb8a9d_4 e
example : tests check_1fb030bb8a9d_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第三十五条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当报所在地县（市、区）人民政府相关行政主管部门批准，批准前应当征求公众、专家和利害关系人的意见，并依照有关法律、法规的规定办理相关手续。
两类引用要求核对
-/
def check_1fb030bb8a9d_35 : Rule :=
  ⟨"对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当报所在地县（市、区）人民政府相关行政主管部门批准，批准前应当征求公众、专家和利害关系人的意见，并", "依照有关法律、法规的规定", .laws, (some .regulations), "办理相关手续"⟩
theorem rule_1fb030bb8a9d_35 (e : Evidence) :
    review check_1fb030bb8a9d_35 e = .conforms ↔ aligned check_1fb030bb8a9d_35 e :=
  aligned_iff check_1fb030bb8a9d_35 e
example : tests check_1fb030bb8a9d_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第三十六条（节选）　市场监管、农业农村、园林绿化、林草、自然资源规划等相关部门按照相关法律规定及各自职责，依法做好污泥处理处置后的产品使用的监督管理工作。
单类引用要求核对
-/
def check_b731d81dfe0d_36 : Rule :=
  ⟨"市场监管、农业农村、园林绿化、林草、自然资源规划等相关部门", "按照相关法律规定", .laws, none, "及各自职责，依法做好污泥处理处置后的产品使用的监督管理工作"⟩
theorem rule_b731d81dfe0d_36 (e : Evidence) :
    review check_b731d81dfe0d_36 e = .conforms ↔ aligned check_b731d81dfe0d_36 e :=
  aligned_iff check_b731d81dfe0d_36 e
example : tests check_b731d81dfe0d_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第三十六条（节选）　本市行政区域外及境外的志愿服务组织或者志愿者到本市从事志愿服务活动的，按照国家有关规定执行。
单类引用要求核对
-/
def check_1c29325dfb70_36 : Rule :=
  ⟨"本市行政区域外及境外的志愿服务组织或者志愿者到本市从事志愿服务活动的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_1c29325dfb70_36 (e : Evidence) :
    review check_1c29325dfb70_36 e = .conforms ↔ aligned check_1c29325dfb70_36 e :=
  aligned_iff check_1c29325dfb70_36 e
example : tests check_1c29325dfb70_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第二十四条（节选）　公墓墓穴、骨灰存放格位的使用周期，按照国家和省相关规定执行。
两类引用要求核对
-/
def check_966939bbf22f_24 : Rule :=
  ⟨"公墓墓穴、骨灰存放格位的使用周期，", "按照国家和省相关规定", .national, (some .provincial), "执行"⟩
theorem rule_966939bbf22f_24 (e : Evidence) :
    review check_966939bbf22f_24 e = .conforms ↔ aligned check_966939bbf22f_24 e :=
  aligned_iff check_966939bbf22f_24 e
example : tests check_966939bbf22f_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第六条（节选）　本市实行生猪定点屠宰厂（场）分级管理制度，分级管理按照国家相关规定执行。
单类引用要求核对
-/
def check_a2b58e7ec9d4_6 : Rule :=
  ⟨"本市实行生猪定点屠宰厂（场）分级管理制度，分级管理", "按照国家相关规定", .national, none, "执行"⟩
theorem rule_a2b58e7ec9d4_6 (e : Evidence) :
    review check_a2b58e7ec9d4_6 e = .conforms ↔ aligned check_a2b58e7ec9d4_6 e :=
  aligned_iff check_a2b58e7ec9d4_6 e
example : tests check_a2b58e7ec9d4_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第十二条（节选）　石寨山大遗址保护区划依照有关法律、行政法规的规定划定并公布。
两类引用要求核对
-/
def check_f78206499c73_12 : Rule :=
  ⟨"石寨山大遗址保护区划", "依照有关法律、行政法规的规定", .laws, (some .administrative), "划定并公布"⟩
theorem rule_f78206499c73_12 (e : Evidence) :
    review check_f78206499c73_12 e = .conforms ↔ aligned check_f78206499c73_12 e :=
  aligned_iff check_f78206499c73_12 e
example : tests check_f78206499c73_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第十一条（节选）　为实施石林风景名胜区规划，可以依法征收石林风景名胜区保护范围内集体所有的土地和单位、个人所有的房屋及其他不动产，并按照国家有关规定给予补偿。
单类引用要求核对
-/
def check_55771e4f3040_11 : Rule :=
  ⟨"为实施石林风景名胜区规划，可以依法征收石林风景名胜区保护范围内集体所有的土地和单位、个人所有的房屋及其他不动产，并", "按照国家有关规定", .national, none, "给予补偿"⟩
theorem rule_55771e4f3040_11 (e : Evidence) :
    review check_55771e4f3040_11 e = .conforms ↔ aligned check_55771e4f3040_11 e :=
  aligned_iff check_55771e4f3040_11 e
example : tests check_55771e4f3040_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
