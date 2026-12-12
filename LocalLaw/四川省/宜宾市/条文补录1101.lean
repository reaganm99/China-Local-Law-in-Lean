import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第十条（节选）　市、县级人民政府应当建立健全激励机制，制定、落实农村生活环境保护管理各项激励政策措施。
并列两项任务
-/
def check_b4f1c5c264b9_10 : Rule := ⟨"市、县级人民政府", "建立健全激励机制", "制定、落实农村生活环境保护管理各项激励政策措施", []⟩
theorem rule_b4f1c5c264b9_10 (x : Record) :
    review check_b4f1c5c264b9_10 x = .missing ↔ gap check_b4f1c5c264b9_10 x :=
  missing_iff check_b4f1c5c264b9_10 x
example : tests check_b4f1c5c264b9_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第十三条（节选）　市、县级人民政府应当制定年度工作计划，加强推进农村厕所改造和粪污处理工作。
并列两项任务
-/
def check_b4f1c5c264b9_13 : Rule := ⟨"市、县级人民政府", "制定年度工作计划", "加强推进农村厕所改造和粪污处理工作", []⟩
theorem rule_b4f1c5c264b9_13 (x : Record) :
    review check_b4f1c5c264b9_13 x = .missing ↔ gap check_b4f1c5c264b9_13 x :=
  missing_iff check_b4f1c5c264b9_13 x
example : tests check_b4f1c5c264b9_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第三十三条（节选）　市、县级人民政府应当统筹本行政区域农村生活污水处理设施及配套管网建设，并保障其正常运行，提高农村生活污水收集处理能力。
并列三项任务
-/
def check_b4f1c5c264b9_33 : Rule := ⟨"市、县级人民政府", "统筹本行政区域农村生活污水处理设施及配套管网建设", "并保障其正常运行", ["提高农村生活污水收集处理能力"]⟩
theorem rule_b4f1c5c264b9_33 (x : Record) :
    review check_b4f1c5c264b9_33 x = .missing ↔ gap check_b4f1c5c264b9_33 x :=
  missing_iff check_b4f1c5c264b9_33 x
example : tests check_b4f1c5c264b9_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第三十九条（节选）　市、县级人民政府应当采取示范奖励等措施，鼓励畜禽分散饲养向集约饲养转变，扶持畜禽养殖污染防治设施建设。
并列三项任务
-/
def check_b4f1c5c264b9_39 : Rule := ⟨"市、县级人民政府", "采取示范奖励等措施", "鼓励畜禽分散饲养向集约饲养转变", ["扶持畜禽养殖污染防治设施建设"]⟩
theorem rule_b4f1c5c264b9_39 (x : Record) :
    review check_b4f1c5c264b9_39 x = .missing ↔ gap check_b4f1c5c264b9_39 x :=
  missing_iff check_b4f1c5c264b9_39 x
example : tests check_b4f1c5c264b9_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第二十条（节选）　市人民政府、南广河流域县级人民政府及其水行政主管部门应当加强水库等水工程的建设、管理和保护，提高流域水资源调控能力。
并列两项任务
-/
def check_3e0cae0666fa_20 : Rule := ⟨"市人民政府、南广河流域县级人民政府及其水行政主管部门", "加强水库等水工程的建设、管理和保护", "提高流域水资源调控能力", []⟩
theorem rule_3e0cae0666fa_20 (x : Record) :
    review check_3e0cae0666fa_20 x = .missing ↔ gap check_3e0cae0666fa_20 x :=
  missing_iff check_3e0cae0666fa_20 x
example : tests check_3e0cae0666fa_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第三十六条（节选）　市人民政府、南广河流域县级人民政府农业农村、生态环境等主管部门应当加强对生猪、肉牛等畜禽养殖重点领域的指导和监管，鼓励采取种植和养殖相结合等方式消纳利用畜禽粪污，促进畜禽养殖废弃物等综合利用。
并列三项任务
-/
def check_3e0cae0666fa_36 : Rule := ⟨"市人民政府、南广河流域县级人民政府农业农村、生态环境等主管部门", "加强对生猪、肉牛等畜禽养殖重点领域的指导和监管", "鼓励采取种植和养殖相结合等方式消纳利用畜禽粪污", ["促进畜禽养殖废弃物等综合利用"]⟩
theorem rule_3e0cae0666fa_36 (x : Record) :
    review check_3e0cae0666fa_36 x = .missing ↔ gap check_3e0cae0666fa_36 x :=
  missing_iff check_3e0cae0666fa_36 x
example : tests check_3e0cae0666fa_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第三十八条（节选）　市人民政府、南广河流域县级人民政府应当加快建立城乡生活垃圾分类投放、收集、运输和处理体系，实行城乡生活垃圾减量化、资源化、无害化处理。
并列两项任务
-/
def check_3e0cae0666fa_38 : Rule := ⟨"市人民政府、南广河流域县级人民政府", "加快建立城乡生活垃圾分类投放、收集、运输和处理体系", "实行城乡生活垃圾减量化、资源化、无害化处理", []⟩
theorem rule_3e0cae0666fa_38 (x : Record) :
    review check_3e0cae0666fa_38 x = .missing ↔ gap check_3e0cae0666fa_38 x :=
  missing_iff check_3e0cae0666fa_38 x
example : tests check_3e0cae0666fa_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第四十八条（节选）　市人民政府、南广河流域县级人民政府应当统筹地表水与地下水、常规水与非常规水，推进非常规水利用配套设施建设，提高非常规水利用比例。
并列三项任务
-/
def check_3e0cae0666fa_48 : Rule := ⟨"市人民政府、南广河流域县级人民政府", "统筹地表水与地下水、常规水与非常规水", "推进非常规水利用配套设施建设", ["提高非常规水利用比例"]⟩
theorem rule_3e0cae0666fa_48 (x : Record) :
    review check_3e0cae0666fa_48 x = .missing ↔ gap check_3e0cae0666fa_48 x :=
  missing_iff check_3e0cae0666fa_48 x
example : tests check_3e0cae0666fa_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第四条（节选）　市、县（区）人民政府应当加强对地下管线管理工作的领导，建立综合协调机制，协调解决地下管线规划、建设和管理工作中的重大事项。
并列三项任务
-/
def check_5791222809b9_4 : Rule := ⟨"市、县（区）人民政府", "加强对地下管线管理工作的领导", "建立综合协调机制", ["协调解决地下管线规划、建设和管理工作中的重大事项"]⟩
theorem rule_5791222809b9_4 (x : Record) :
    review check_5791222809b9_4 x = .missing ↔ gap check_5791222809b9_4 x :=
  missing_iff check_5791222809b9_4 x
example : tests check_5791222809b9_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第二十二条（节选）　市、县级人民政府应当推进海绵型城镇绿地建设，充分发挥绿地生态保护、休闲游憩、避险防灾、雨水吸纳、净化空气、降低噪音等功能。
并列两项任务
-/
def check_861b96fa9ff0_22 : Rule := ⟨"市、县级人民政府", "推进海绵型城镇绿地建设", "充分发挥绿地生态保护、休闲游憩、避险防灾、雨水吸纳、净化空气、降低噪音等功能", []⟩
theorem rule_861b96fa9ff0_22 (x : Record) :
    review check_861b96fa9ff0_22 x = .missing ↔ gap check_861b96fa9ff0_22 x :=
  missing_iff check_861b96fa9ff0_22 x
example : tests check_861b96fa9ff0_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第十四条（节选）　红十字会组织应当开展公益性社会化救护培训，提升公民救护能力。
并列两项任务
-/
def check_614c6c0a2801_14 : Rule := ⟨"红十字会组织", "开展公益性社会化救护培训", "提升公民救护能力", []⟩
theorem rule_614c6c0a2801_14 (x : Record) :
    review check_614c6c0a2801_14 x = .missing ↔ gap check_614c6c0a2801_14 x :=
  missing_iff check_614c6c0a2801_14 x
example : tests check_614c6c0a2801_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第十四条（节选）　市、县级人民政府应当加大城镇公共停车场建设的投入，并建立健全城镇公共停车场投资建设管理机制，规范引导多元化投资，推动共同投资建设、运营管理城镇公共停车场。
并列四项任务
-/
def check_2cebf5a3fb07_14 : Rule := ⟨"市、县级人民政府", "加大城镇公共停车场建设的投入", "并建立健全城镇公共停车场投资建设管理机制", ["规范引导多元化投资", "推动共同投资建设、运营管理城镇公共停车场"]⟩
theorem rule_2cebf5a3fb07_14 (x : Record) :
    review check_2cebf5a3fb07_14 x = .missing ↔ gap check_2cebf5a3fb07_14 x :=
  missing_iff check_2cebf5a3fb07_14 x
example : tests check_2cebf5a3fb07_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第七条（节选）　市、县级人民政府及其有关部门应当加强海绵城市建设管理的宣传，普及海绵城市知识。
并列两项任务
-/
def check_bc812ecb41d5_7 : Rule := ⟨"市、县级人民政府及其有关部门", "加强海绵城市建设管理的宣传", "普及海绵城市知识", []⟩
theorem rule_bc812ecb41d5_7 (x : Record) :
    review check_bc812ecb41d5_7 x = .missing ↔ gap check_bc812ecb41d5_7 x :=
  missing_iff check_bc812ecb41d5_7 x
example : tests check_bc812ecb41d5_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第二十二条（节选）　市、县级人民政府应当制定非常规水资源利用政策，统筹配置集蓄雨水、再生水等非常规水资源，提高非常规水利用比例。
并列三项任务
-/
def check_bc812ecb41d5_22 : Rule := ⟨"市、县级人民政府", "制定非常规水资源利用政策", "统筹配置集蓄雨水、再生水等非常规水资源", ["提高非常规水利用比例"]⟩
theorem rule_bc812ecb41d5_22 (x : Record) :
    review check_bc812ecb41d5_22 x = .missing ↔ gap check_bc812ecb41d5_22 x :=
  missing_iff check_bc812ecb41d5_22 x
example : tests check_bc812ecb41d5_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第三条（节选）　市、县级人民政府应当加强电动自行车管理工作的领导，建立职责明确、部门协同、各方参与的管理工作机制。
并列两项任务
-/
def check_9c7c73fd3ca0_3 : Rule := ⟨"市、县级人民政府", "加强电动自行车管理工作的领导", "建立职责明确、部门协同、各方参与的管理工作机制", []⟩
theorem rule_9c7c73fd3ca0_3 (x : Record) :
    review check_9c7c73fd3ca0_3 x = .missing ↔ gap check_9c7c73fd3ca0_3 x :=
  missing_iff check_9c7c73fd3ca0_3 x
example : tests check_9c7c73fd3ca0_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第二十条（节选）　市、县级人民政府农业农村主管部门应当加强对茶种植过程中农药、肥料等农业投入品的服务指导、监督管理，推广使用生物有机肥和绿色防控技术。
并列两项任务
-/
def check_e092c89d0bea_20 : Rule := ⟨"市、县级人民政府农业农村主管部门", "加强对茶种植过程中农药、肥料等农业投入品的服务指导、监督管理", "推广使用生物有机肥和绿色防控技术", []⟩
theorem rule_e092c89d0bea_20 (x : Record) :
    review check_e092c89d0bea_20 x = .missing ↔ gap check_e092c89d0bea_20 x :=
  missing_iff check_e092c89d0bea_20 x
example : tests check_e092c89d0bea_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第二十一条（节选）　市、县级人民政府应当支持茶生产经营主体进行技术创新、设备升级、标准化建设以及产业链延伸等，推动传统加工向智能化、精细化、高附加值方向转型。
并列两项任务
-/
def check_e092c89d0bea_21 : Rule := ⟨"市、县级人民政府", "支持茶生产经营主体进行技术创新、设备升级、标准化建设以及产业链延伸等", "推动传统加工向智能化、精细化、高附加值方向转型", []⟩
theorem rule_e092c89d0bea_21 (x : Record) :
    review check_e092c89d0bea_21 x = .missing ↔ gap check_e092c89d0bea_21 x :=
  missing_iff check_e092c89d0bea_21 x
example : tests check_e092c89d0bea_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第二十三条（节选）　市、县级人民政府应当支持企业申请使用区域公用品牌，引导提升区域公用品牌影响力。
并列两项任务
-/
def check_e092c89d0bea_23 : Rule := ⟨"市、县级人民政府", "支持企业申请使用区域公用品牌", "引导提升区域公用品牌影响力", []⟩
theorem rule_e092c89d0bea_23 (x : Record) :
    review check_e092c89d0bea_23 x = .missing ↔ gap check_e092c89d0bea_23 x :=
  missing_iff check_e092c89d0bea_23 x
example : tests check_e092c89d0bea_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第二十四条（节选）　市、县级人民政府应当支持茶科研、茶科技创新，促进茶科技成果转化，建立茶科技服务体系。
并列三项任务
-/
def check_e092c89d0bea_24 : Rule := ⟨"市、县级人民政府", "支持茶科研、茶科技创新", "促进茶科技成果转化", ["建立茶科技服务体系"]⟩
theorem rule_e092c89d0bea_24 (x : Record) :
    review check_e092c89d0bea_24 x = .missing ↔ gap check_e092c89d0bea_24 x :=
  missing_iff check_e092c89d0bea_24 x
example : tests check_e092c89d0bea_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
