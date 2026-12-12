import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第五条（节选）　电梯使用管理人应当开展电梯安全知识宣传，引导公众正确使用电梯。
并列两项任务
-/
def check_7de882cb0b8e_5 : Rule := ⟨"电梯使用管理人", "开展电梯安全知识宣传", "引导公众正确使用电梯", []⟩
theorem rule_7de882cb0b8e_5 (x : Record) :
    review check_7de882cb0b8e_5 x = .missing ↔ gap check_7de882cb0b8e_5 x :=
  missing_iff check_7de882cb0b8e_5 x
example : tests check_7de882cb0b8e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第五条（节选）　市、县（区）人民政府应当加强科技金融服务平台建设，支持科技型企业上市融资和债券市场融资，构建多元化、多渠道、多层次的科技投融资服务体系。
并列三项任务
-/
def check_7ff552eea3f1_5 : Rule := ⟨"市、县（区）人民政府", "加强科技金融服务平台建设", "支持科技型企业上市融资和债券市场融资", ["构建多元化、多渠道、多层次的科技投融资服务体系"]⟩
theorem rule_7ff552eea3f1_5 (x : Record) :
    review check_7ff552eea3f1_5 x = .missing ↔ gap check_7ff552eea3f1_5 x :=
  missing_iff check_7ff552eea3f1_5 x
example : tests check_7ff552eea3f1_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第七条（节选）　市、县（区）人民政府应当推动数字经济发展，加强数据中心、工业互联网、农业物联网等新型基础设施投资建设和应用创新，支持传统企业数字化转型和技术改造，推广应用低成本、模块化智能制造设备和系统。
并列四项任务
-/
def check_7ff552eea3f1_7 : Rule := ⟨"市、县（区）人民政府", "推动数字经济发展", "加强数据中心、工业互联网、农业物联网等新型基础设施投资建设和应用创新", ["支持传统企业数字化转型和技术改造", "推广应用低成本、模块化智能制造设备和系统"]⟩
theorem rule_7ff552eea3f1_7 (x : Record) :
    review check_7ff552eea3f1_7 x = .missing ↔ gap check_7ff552eea3f1_7 x :=
  missing_iff check_7ff552eea3f1_7 x
example : tests check_7ff552eea3f1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第八条（节选）　市、县（区）人民政府应当加快推进高能级科技创新平台建设，加强科技创新区域合作、产业合作、校地合作、校企合作和校校合作，支持开展共性技术联合攻关。
并列三项任务
-/
def check_7ff552eea3f1_8 : Rule := ⟨"市、县（区）人民政府", "加快推进高能级科技创新平台建设", "加强科技创新区域合作、产业合作、校地合作、校企合作和校校合作", ["支持开展共性技术联合攻关"]⟩
theorem rule_7ff552eea3f1_8 (x : Record) :
    review check_7ff552eea3f1_8 x = .missing ↔ gap check_7ff552eea3f1_8 x :=
  missing_iff check_7ff552eea3f1_8 x
example : tests check_7ff552eea3f1_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第十二条（节选）　市、县（区）人民政府应当支持重大高新技术成果实施转化和产业化，支持双一流高等学校、国家科研院所在本市设立产业技术研究机构和科技成果转移转化中心，支持建设和运营技术转移、技术评估、技术经纪和专利代理等科学技术中介和创新创业服务机构。
并列三项任务
-/
def check_7ff552eea3f1_12 : Rule := ⟨"市、县（区）人民政府", "支持重大高新技术成果实施转化和产业化", "支持双一流高等学校、国家科研院所在本市设立产业技术研究机构和科技成果转移转化中心", ["支持建设和运营技术转移、技术评估、技术经纪和专利代理等科学技术中介和创新创业服务机构"]⟩
theorem rule_7ff552eea3f1_12 (x : Record) :
    review check_7ff552eea3f1_12 x = .missing ↔ gap check_7ff552eea3f1_12 x :=
  missing_iff check_7ff552eea3f1_12 x
example : tests check_7ff552eea3f1_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第十五条（节选）　市人民政府科学技术主管部门应当征求工业和信息化、市场监督管理、农业农村、住房和城乡建设等部门意见建立本市创新产品推广应用指导目录，提高创新产品的市场认知度。
并列两项任务
-/
def check_7ff552eea3f1_15 : Rule := ⟨"市人民政府科学技术主管部门", "征求工业和信息化、市场监督管理、农业农村、住房和城乡建设等部门意见建立本市创新产品推广应用指导目录", "提高创新产品的市场认知度", []⟩
theorem rule_7ff552eea3f1_15 (x : Record) :
    review check_7ff552eea3f1_15 x = .missing ↔ gap check_7ff552eea3f1_15 x :=
  missing_iff check_7ff552eea3f1_15 x
example : tests check_7ff552eea3f1_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第六条（节选）　市、县（区）人民政府应当组织公安机关交通管理、自然资源、城市管理、园林绿化、交通运输等有关部门科学规划城乡道路，设置方便电动自行车通行的设施。
并列两项任务
-/
def check_3508e9d211d4_6 : Rule := ⟨"市、县（区）人民政府", "组织公安机关交通管理、自然资源、城市管理、园林绿化、交通运输等有关部门科学规划城乡道路", "设置方便电动自行车通行的设施", []⟩
theorem rule_3508e9d211d4_6 (x : Record) :
    review check_3508e9d211d4_6 x = .missing ↔ gap check_3508e9d211d4_6 x :=
  missing_iff check_3508e9d211d4_6 x
example : tests check_3508e9d211d4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第十八条（节选）　市、县（区）人民政府及相关主管部门应当采取措施，引导电动自行车所有人投保第三者责任险、驾驶人人身意外伤害险等险种。
并列两项任务
-/
def check_3508e9d211d4_18 : Rule := ⟨"市、县（区）人民政府及相关主管部门", "采取措施", "引导电动自行车所有人投保第三者责任险、驾驶人人身意外伤害险等险种", []⟩
theorem rule_3508e9d211d4_18 (x : Record) :
    review check_3508e9d211d4_18 x = .missing ↔ gap check_3508e9d211d4_18 x :=
  missing_iff check_3508e9d211d4_18 x
example : tests check_3508e9d211d4_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第五条（节选）　市、县（区）人民政府应当加强对门前三包管理工作的组织领导，建立健全工作协调机制，保障工作经费，统筹相关公共设施建设，提高公共服务水平。
并列五项任务
-/
def check_8a5e562fd23f_5 : Rule := ⟨"市、县（区）人民政府", "加强对门前三包管理工作的组织领导", "建立健全工作协调机制", ["保障工作经费", "统筹相关公共设施建设", "提高公共服务水平"]⟩
theorem rule_8a5e562fd23f_5 (x : Record) :
    review check_8a5e562fd23f_5 x = .missing ↔ gap check_8a5e562fd23f_5 x :=
  missing_iff check_8a5e562fd23f_5 x
example : tests check_8a5e562fd23f_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
