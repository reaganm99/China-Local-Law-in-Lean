import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第十一条（节选）　市农业农村、卫生健康、市场监督管理等主管部门应当落实中山特色菜生产、销售全过程监管，建立健全食品安全风险监测、评估机制和食品安全追溯体系，监督中山特色菜食品安全；
并列三项任务
-/
def check_684f81028ada_11 : Rule := ⟨"市农业农村、卫生健康、市场监督管理等主管部门", "落实中山特色菜生产、销售全过程监管", "建立健全食品安全风险监测、评估机制和食品安全追溯体系", ["监督中山特色菜食品安全"]⟩
theorem rule_684f81028ada_11 (x : Record) :
    review check_684f81028ada_11 x = .missing ↔ gap check_684f81028ada_11 x :=
  missing_iff check_684f81028ada_11 x
example : tests check_684f81028ada_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第二十条（节选）　市人力资源社会保障主管部门应当加强对中山特色菜行业的就业创业扶持，定期组织开展面向职业院校、技工院校相关专业学生以及餐饮业从业人员等群体的创业培训；
并列两项任务
-/
def check_684f81028ada_20 : Rule := ⟨"市人力资源社会保障主管部门", "加强对中山特色菜行业的就业创业扶持", "定期组织开展面向职业院校、技工院校相关专业学生以及餐饮业从业人员等群体的创业培训", []⟩
theorem rule_684f81028ada_20 (x : Record) :
    review check_684f81028ada_20 x = .missing ↔ gap check_684f81028ada_20 x :=
  missing_iff check_684f81028ada_20 x
example : tests check_684f81028ada_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第十六条（节选）　人力资源社会保障、农业农村等主管部门应当完善乡村工匠专业人才职称评价体系，引导农业农村人才参与乡村工匠职称评价工作。
并列两项任务
-/
def check_cc1e4a14e134_16 : Rule := ⟨"人力资源社会保障、农业农村等主管部门", "完善乡村工匠专业人才职称评价体系", "引导农业农村人才参与乡村工匠职称评价工作", []⟩
theorem rule_cc1e4a14e134_16 (x : Record) :
    review check_cc1e4a14e134_16 x = .missing ↔ gap check_cc1e4a14e134_16 x :=
  missing_iff check_cc1e4a14e134_16 x
example : tests check_cc1e4a14e134_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第三十二条（节选）　市人民政府应当构建多层面、跨镇街的产业合作协调机制，促进产业互补和产业合理布局。
并列两项任务
-/
def check_29b4573f3cc0_32 : Rule := ⟨"市人民政府", "构建多层面、跨镇街的产业合作协调机制", "促进产业互补和产业合理布局", []⟩
theorem rule_29b4573f3cc0_32 (x : Record) :
    review check_29b4573f3cc0_32 x = .missing ↔ gap check_29b4573f3cc0_32 x :=
  missing_iff check_29b4573f3cc0_32 x
example : tests check_29b4573f3cc0_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第四十一条（节选）　市人民政府及其有关部门应当加强企业上市指导，支持符合产业政策、具有发展潜力的企业上市、挂牌、融资；
并列两项任务
-/
def check_29b4573f3cc0_41 : Rule := ⟨"市人民政府及其有关部门", "加强企业上市指导", "支持符合产业政策、具有发展潜力的企业上市、挂牌、融资", []⟩
theorem rule_29b4573f3cc0_41 (x : Record) :
    review check_29b4573f3cc0_41 x = .missing ↔ gap check_29b4573f3cc0_41 x :=
  missing_iff check_29b4573f3cc0_41 x
example : tests check_29b4573f3cc0_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第五条（节选）　市、镇人民政府供水主管部门及供水企业应当建立完善投诉举报机制，及时处理用户投诉。
并列两项任务
-/
def check_16538e860a12_5 : Rule := ⟨"市、镇人民政府供水主管部门及供水企业", "建立完善投诉举报机制", "及时处理用户投诉", []⟩
theorem rule_16538e860a12_5 (x : Record) :
    review check_16538e860a12_5 x = .missing ↔ gap check_16538e860a12_5 x :=
  missing_iff check_16538e860a12_5 x
example : tests check_16538e860a12_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第七条（节选）　城市管理和综合执法部门应当建立市容和环境卫生投诉、举报受理制度，公布电话、信箱和电子邮箱等投诉、举报途径,及时依法对投诉、举报事项进行处理。
并列两项任务
-/
def check_1efbe0267573_7 : Rule := ⟨"城市管理和综合执法部门", "建立市容和环境卫生投诉、举报受理制度", "公布电话、信箱和电子邮箱等投诉、举报途径,及时依法对投诉、举报事项进行处理", []⟩
theorem rule_1efbe0267573_7 (x : Record) :
    review check_1efbe0267573_7 x = .missing ↔ gap check_1efbe0267573_7 x :=
  missing_iff check_1efbe0267573_7 x
example : tests check_1efbe0267573_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第三十二条（节选）　公共排水设施运营维护单位应当制定本单位公共排水、污水处理、内涝抢险、污水处理产生的污泥无害化处理处置的应急预案，配备必要的应急装备、器材，并组织演练。
并列三项任务
-/
def check_90f6773ccffc_32 : Rule := ⟨"公共排水设施运营维护单位", "制定本单位公共排水、污水处理、内涝抢险、污水处理产生的污泥无害化处理处置的应急预案", "配备必要的应急装备、器材", ["并组织演练"]⟩
theorem rule_90f6773ccffc_32 (x : Record) :
    review check_90f6773ccffc_32 x = .missing ↔ gap check_90f6773ccffc_32 x :=
  missing_iff check_90f6773ccffc_32 x
example : tests check_90f6773ccffc_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
