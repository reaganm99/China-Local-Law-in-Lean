import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第五十九条（节选）　市、县（市、区）人民政府及其有关部门应当建立老年人家庭成员照护培训机制，组织养老机构、社会组织、社工机构、红十字会等开展养老照护、应急救护等知识和技能培训。
并列两项任务
-/
def check_76b65bc62918_59 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "建立老年人家庭成员照护培训机制", "组织养老机构、社会组织、社工机构、红十字会等开展养老照护、应急救护等知识和技能培训", []⟩
theorem rule_76b65bc62918_59 (x : Record) :
    review check_76b65bc62918_59 x = .missing ↔ gap check_76b65bc62918_59 x :=
  missing_iff check_76b65bc62918_59 x
example : tests check_76b65bc62918_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第八条（节选）　市、县（市、区）人民政府应当推动建立以气象灾害预警为先导的应急联防联动体系，健全气象灾害防御工作机制，完善气象灾害防御应急预案，提升气象灾害防御能力。
并列四项任务
-/
def check_a57559c58517_8 : Rule := ⟨"市、县（市、区）人民政府", "推动建立以气象灾害预警为先导的应急联防联动体系", "健全气象灾害防御工作机制", ["完善气象灾害防御应急预案", "提升气象灾害防御能力"]⟩
theorem rule_a57559c58517_8 (x : Record) :
    review check_a57559c58517_8 x = .missing ↔ gap check_a57559c58517_8 x :=
  missing_iff check_a57559c58517_8 x
example : tests check_a57559c58517_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加强港口、航线、锚地、海岛、临港工业区、渔业养殖区等海洋气象监测站点建设，强化涉海预警信息发布渠道和接收设施建设。
并列两项任务
-/
def check_a57559c58517_11 : Rule := ⟨"市、县（市、区）人民政府", "加强港口、航线、锚地、海岛、临港工业区、渔业养殖区等海洋气象监测站点建设", "强化涉海预警信息发布渠道和接收设施建设", []⟩
theorem rule_a57559c58517_11 (x : Record) :
    review check_a57559c58517_11 x = .missing ↔ gap check_a57559c58517_11 x :=
  missing_iff check_a57559c58517_11 x
example : tests check_a57559c58517_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第十三条（节选）　市、县（市）气象主管机构应当加强台风等对本市影响严重的气象灾害的气候特征分析和气候预测研究，开展气候风险区划。
并列两项任务
-/
def check_a57559c58517_13 : Rule := ⟨"市、县（市）气象主管机构", "加强台风等对本市影响严重的气象灾害的气候特征分析和气候预测研究", "开展气候风险区划", []⟩
theorem rule_a57559c58517_13 (x : Record) :
    review check_a57559c58517_13 x = .missing ↔ gap check_a57559c58517_13 x :=
  missing_iff check_a57559c58517_13 x
example : tests check_a57559c58517_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第三十条（节选）　市、县（市、区）人民政府应当采取节能减排、国土绿化、湿地保护、云水利用等生态环境保护措施，加强山水林田湖草沙系统保护和修复，改善气候条件，保护气候资源。
并列四项任务
-/
def check_a57559c58517_30 : Rule := ⟨"市、县（市、区）人民政府", "采取节能减排、国土绿化、湿地保护、云水利用等生态环境保护措施", "加强山水林田湖草沙系统保护和修复", ["改善气候条件", "保护气候资源"]⟩
theorem rule_a57559c58517_30 (x : Record) :
    review check_a57559c58517_30 x = .missing ↔ gap check_a57559c58517_30 x :=
  missing_iff check_a57559c58517_30 x
example : tests check_a57559c58517_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第十四条（节选）　市、县水行政主管部门应当组织河道保护、整治、利用的调查和评价，建立并完善河道登记制度和管理信息系统。
并列两项任务
-/
def check_094012389146_14 : Rule := ⟨"市、县水行政主管部门", "组织河道保护、整治、利用的调查和评价", "建立并完善河道登记制度和管理信息系统", []⟩
theorem rule_094012389146_14 (x : Record) :
    review check_094012389146_14 x = .missing ↔ gap check_094012389146_14 x :=
  missing_iff check_094012389146_14 x
example : tests check_094012389146_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强红色文艺精品创作扶持，支持以东北抗联、解放战争、抗美援朝等红色资源为题材的文艺作品的创作和宣传。
并列两项任务
-/
def check_c4f8dae6f95c_26 : Rule := ⟨"市、县（市、区）人民政府", "加强红色文艺精品创作扶持", "支持以东北抗联、解放战争、抗美援朝等红色资源为题材的文艺作品的创作和宣传", []⟩
theorem rule_c4f8dae6f95c_26 (x : Record) :
    review check_c4f8dae6f95c_26 x = .missing ↔ gap check_c4f8dae6f95c_26 x :=
  missing_iff check_c4f8dae6f95c_26 x
example : tests check_c4f8dae6f95c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第三十条（节选）　市、县（市、区）人民政府应当建立健全红色资源保护利用多元投入体系，鼓励社会资本通过捐赠、依法设立基金等方式参与红色资源保护利用。
并列两项任务
-/
def check_c4f8dae6f95c_30 : Rule := ⟨"市、县（市、区）人民政府", "建立健全红色资源保护利用多元投入体系", "鼓励社会资本通过捐赠、依法设立基金等方式参与红色资源保护利用", []⟩
theorem rule_c4f8dae6f95c_30 (x : Record) :
    review check_c4f8dae6f95c_30 x = .missing ↔ gap check_c4f8dae6f95c_30 x :=
  missing_iff check_c4f8dae6f95c_30 x
example : tests check_c4f8dae6f95c_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加强东北地区红色资源保护利用的协同合作，促进红色资源共建共享，推动区域红色资源保护利用一体化高质量发展。
并列三项任务
-/
def check_c4f8dae6f95c_31 : Rule := ⟨"市、县（市、区）人民政府", "加强东北地区红色资源保护利用的协同合作", "促进红色资源共建共享", ["推动区域红色资源保护利用一体化高质量发展"]⟩
theorem rule_c4f8dae6f95c_31 (x : Record) :
    review check_c4f8dae6f95c_31 x = .missing ↔ gap check_c4f8dae6f95c_31 x :=
  missing_iff check_c4f8dae6f95c_31 x
example : tests check_c4f8dae6f95c_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强草莓产业发展工作的领导，完善产业发展政策体系，建立健全产业发展协调和联动机制，统筹协调解决产业发展中的重大问题。
并列四项任务
-/
def check_b7136f5f1f43_4 : Rule := ⟨"市、县（市、区）人民政府", "加强草莓产业发展工作的领导", "完善产业发展政策体系", ["建立健全产业发展协调和联动机制", "统筹协调解决产业发展中的重大问题"]⟩
theorem rule_b7136f5f1f43_4 (x : Record) :
    review check_b7136f5f1f43_4 x = .missing ↔ gap check_b7136f5f1f43_4 x :=
  missing_iff check_b7136f5f1f43_4 x
example : tests check_b7136f5f1f43_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第二十一条（节选）　市、县（市、区）农业农村主管部门、市场监督管理部门应当加强对各类农业投入品的监督管理，依法查处制售假冒伪劣和质量不合格的农药、肥料等农业投入品的行为。
并列两项任务
-/
def check_b7136f5f1f43_21 : Rule := ⟨"市、县（市、区）农业农村主管部门、市场监督管理部门", "加强对各类农业投入品的监督管理", "依法查处制售假冒伪劣和质量不合格的农药、肥料等农业投入品的行为", []⟩
theorem rule_b7136f5f1f43_21 (x : Record) :
    review check_b7136f5f1f43_21 x = .missing ↔ gap check_b7136f5f1f43_21 x :=
  missing_iff check_b7136f5f1f43_21 x
example : tests check_b7136f5f1f43_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第三十条（节选）　市、县（市、区）农业农村主管部门应当加强对草莓生产环节质量安全的监督管理，推动落实草莓标准化生产和产品质量安全可追溯制度，推进草莓种植绿色化、管理规范化、经营集约化。
并列三项任务
-/
def check_b7136f5f1f43_30 : Rule := ⟨"市、县（市、区）农业农村主管部门", "加强对草莓生产环节质量安全的监督管理", "推动落实草莓标准化生产和产品质量安全可追溯制度", ["推进草莓种植绿色化、管理规范化、经营集约化"]⟩
theorem rule_b7136f5f1f43_30 (x : Record) :
    review check_b7136f5f1f43_30 x = .missing ↔ gap check_b7136f5f1f43_30 x :=
  missing_iff check_b7136f5f1f43_30 x
example : tests check_b7136f5f1f43_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第三十四条（节选）　市、县（市、区）人民政府有关部门应当统筹利用广播、电视、报刊、互联网和新媒体平台，采取多种形式加强草莓产业的宣传和推介，提升丹东草莓品牌知名度和影响力。
并列三项任务
-/
def check_b7136f5f1f43_34 : Rule := ⟨"市、县（市、区）人民政府有关部门", "统筹利用广播、电视、报刊、互联网和新媒体平台", "采取多种形式加强草莓产业的宣传和推介", ["提升丹东草莓品牌知名度和影响力"]⟩
theorem rule_b7136f5f1f43_34 (x : Record) :
    review check_b7136f5f1f43_34 x = .missing ↔ gap check_b7136f5f1f43_34 x :=
  missing_iff check_b7136f5f1f43_34 x
example : tests check_b7136f5f1f43_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第三十七条（节选）　市、县（市、区）农业农村主管部门、市场监督管理部门及公安机关应当加强丹东草莓农产品地理标志、地理标志证明商标、植物新品种权、专利等知识产权的保护、推广和应用，依法查处伪造、冒用农产品地理标志、侵犯注册商标专用权、植物新品种权和制售假冒伪劣产品的行为，推动开展跨区域执法协作和维权援助，维护草莓产业市场秩序，保护消费者和草莓生产经营者的合法权益。
并列五项任务
-/
def check_b7136f5f1f43_37 : Rule := ⟨"市、县（市、区）农业农村主管部门、市场监督管理部门及公安机关", "加强丹东草莓农产品地理标志、地理标志证明商标、植物新品种权、专利等知识产权的保护、推广和应用", "依法查处伪造、冒用农产品地理标志、侵犯注册商标专用权、植物新品种权和制售假冒伪劣产品的行为", ["推动开展跨区域执法协作和维权援助", "维护草莓产业市场秩序", "保护消费者和草莓生产经营者的合法权益"]⟩
theorem rule_b7136f5f1f43_37 (x : Record) :
    review check_b7136f5f1f43_37 x = .missing ↔ gap check_b7136f5f1f43_37 x :=
  missing_iff check_b7136f5f1f43_37 x
example : tests check_b7136f5f1f43_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第三十九条（节选）　市、县（市、区）人民政府及有关部门应当建立草莓种植、加工、流通等全产业链信用体系，实施安全守信联合激励和失信联合惩戒，推进产品质量安全信用信息的应用和管理。
并列三项任务
-/
def check_b7136f5f1f43_39 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "建立草莓种植、加工、流通等全产业链信用体系", "实施安全守信联合激励和失信联合惩戒", ["推进产品质量安全信用信息的应用和管理"]⟩
theorem rule_b7136f5f1f43_39 (x : Record) :
    review check_b7136f5f1f43_39 x = .missing ↔ gap check_b7136f5f1f43_39 x :=
  missing_iff check_b7136f5f1f43_39 x
example : tests check_b7136f5f1f43_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
