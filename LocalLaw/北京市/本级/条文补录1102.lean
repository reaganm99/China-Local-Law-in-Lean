import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第四十六条（节选）　公安机关应当配备和完善轨道交通治安、消防专用应急设备，建立与本市轨道交通发展相适应的消防专业应急救援队伍。
并列两项任务
-/
def check_74c873796ae2_46 : Rule := ⟨"公安机关", "配备和完善轨道交通治安、消防专用应急设备", "建立与本市轨道交通发展相适应的消防专业应急救援队伍", []⟩
theorem rule_74c873796ae2_46 (x : Record) :
    review check_74c873796ae2_46 x = .missing ↔ gap check_74c873796ae2_46 x :=
  missing_iff check_74c873796ae2_46 x
example : tests check_74c873796ae2_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第四十二条（节选）　市、区人民政府应当加强社会急救能力建设，组织开展社会急救技能培训和急救知识的宣传普及等工作。
并列两项任务
-/
def check_07bdbb0617bb_42 : Rule := ⟨"市、区人民政府", "加强社会急救能力建设", "组织开展社会急救技能培训和急救知识的宣传普及等工作", []⟩
theorem rule_07bdbb0617bb_42 (x : Record) :
    review check_07bdbb0617bb_42 x = .missing ↔ gap check_07bdbb0617bb_42 x :=
  missing_iff check_07bdbb0617bb_42 x
example : tests check_07bdbb0617bb_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第三条（节选）　市、区人民政府应当加强对本行政区域内非机动车管理工作的领导，建立工作协调机制；
并列两项任务
-/
def check_3b6d4c5db074_3 : Rule := ⟨"市、区人民政府", "加强对本行政区域内非机动车管理工作的领导", "建立工作协调机制", []⟩
theorem rule_3b6d4c5db074_3 (x : Record) :
    review check_3b6d4c5db074_3 x = .missing ↔ gap check_3b6d4c5db074_3 x :=
  missing_iff check_3b6d4c5db074_3 x
example : tests check_3b6d4c5db074_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第五条（节选）　本市行政区域内的国家机关、企业事业单位、社会团体以及其他组织应当落实安全管理主体责任，建立健全非机动车内部管理制度，做好非机动车规范停放、安全充电等管理工作，加强对本单位人员非机动车道路交通安全、消防安全等法律法规和安全常识的宣传教育。
并列四项任务
-/
def check_3b6d4c5db074_5 : Rule := ⟨"本市行政区域内的国家机关、企业事业单位、社会团体以及其他组织", "落实安全管理主体责任", "建立健全非机动车内部管理制度", ["做好非机动车规范停放、安全充电等管理工作", "加强对本单位人员非机动车道路交通安全、消防安全等法律法规和安全常识的宣传教育"]⟩
theorem rule_3b6d4c5db074_5 (x : Record) :
    review check_3b6d4c5db074_5 x = .missing ↔ gap check_3b6d4c5db074_5 x :=
  missing_iff check_3b6d4c5db074_5 x
example : tests check_3b6d4c5db074_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第五条（节选）　市、区人民政府应当加强对非物质文化遗产保护、保存工作的组织领导，完善体制机制和政策保障；
并列两项任务
-/
def check_b5d83e6244aa_5 : Rule := ⟨"市、区人民政府", "加强对非物质文化遗产保护、保存工作的组织领导", "完善体制机制和政策保障", []⟩
theorem rule_b5d83e6244aa_5 (x : Record) :
    review check_b5d83e6244aa_5 x = .missing ↔ gap check_b5d83e6244aa_5 x :=
  missing_iff check_b5d83e6244aa_5 x
example : tests check_b5d83e6244aa_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第二十九条（节选）　市、区文化和旅游主管部门应当建立评估制度，组织对项目保护单位履行职责的情况进行评估。
并列两项任务
-/
def check_b5d83e6244aa_29 : Rule := ⟨"市、区文化和旅游主管部门", "建立评估制度", "组织对项目保护单位履行职责的情况进行评估", []⟩
theorem rule_b5d83e6244aa_29 (x : Record) :
    review check_b5d83e6244aa_29 x = .missing ↔ gap check_b5d83e6244aa_29 x :=
  missing_iff check_b5d83e6244aa_29 x
example : tests check_b5d83e6244aa_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第四十条（节选）　市、区人民政府应当加强对属于代表性项目组成部分的建筑物、构筑物、场所、遗迹及其附属物的保护，设立保护标志，并建立档案；
并列三项任务
-/
def check_b5d83e6244aa_40 : Rule := ⟨"市、区人民政府", "加强对属于代表性项目组成部分的建筑物、构筑物、场所、遗迹及其附属物的保护", "设立保护标志", ["并建立档案"]⟩
theorem rule_b5d83e6244aa_40 (x : Record) :
    review check_b5d83e6244aa_40 x = .missing ↔ gap check_b5d83e6244aa_40 x :=
  missing_iff check_b5d83e6244aa_40 x
example : tests check_b5d83e6244aa_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第四十七条（节选）　市、区人民政府及其有关部门应当采取措施，建立非物质文化遗产与科技、文化创意、健康等产业融合发展的合作平台，推动项目保护单位、高校和研究机构开展产学研融合和校企合作。
并列三项任务
-/
def check_b5d83e6244aa_47 : Rule := ⟨"市、区人民政府及其有关部门", "采取措施", "建立非物质文化遗产与科技、文化创意、健康等产业融合发展的合作平台", ["推动项目保护单位、高校和研究机构开展产学研融合和校企合作"]⟩
theorem rule_b5d83e6244aa_47 (x : Record) :
    review check_b5d83e6244aa_47 x = .missing ↔ gap check_b5d83e6244aa_47 x :=
  missing_iff check_b5d83e6244aa_47 x
example : tests check_b5d83e6244aa_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第十条（节选）　市人民政府有关部门应当支持和配合开发区管委会的工作，加强对开发区管委会职能机构的业务指导。
并列两项任务
-/
def check_a4db9d566f2a_10 : Rule := ⟨"市人民政府有关部门", "支持和配合开发区管委会的工作", "加强对开发区管委会职能机构的业务指导", []⟩
theorem rule_a4db9d566f2a_10 (x : Record) :
    review check_a4db9d566f2a_10 x = .missing ↔ gap check_a4db9d566f2a_10 x :=
  missing_iff check_a4db9d566f2a_10 x
example : tests check_a4db9d566f2a_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
