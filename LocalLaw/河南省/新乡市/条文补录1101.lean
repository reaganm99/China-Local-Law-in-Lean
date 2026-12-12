import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第二十三条（节选）　文物、公安、自然资源和规划、生态环境、住房城乡建设、城市管理、消防救援等部门和机构应当加强协作，建立信息共享、联合执法、合作监管等工作机制，促进不可移动文物保护。
并列三项任务
-/
def check_0b76e1a64b9a_23 : Rule := ⟨"文物、公安、自然资源和规划、生态环境、住房城乡建设、城市管理、消防救援等部门和机构", "加强协作", "建立信息共享、联合执法、合作监管等工作机制", ["促进不可移动文物保护"]⟩
theorem rule_0b76e1a64b9a_23 (x : Record) :
    review check_0b76e1a64b9a_23 x = .missing ↔ gap check_0b76e1a64b9a_23 x :=
  missing_iff check_0b76e1a64b9a_23 x
example : tests check_0b76e1a64b9a_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当制定相关政策，鼓励社会组织和个人捐资助学。
并列两项任务
-/
def check_bc5d833a08e2_25 : Rule := ⟨"市、县（市、区）人民政府", "制定相关政策", "鼓励社会组织和个人捐资助学", []⟩
theorem rule_bc5d833a08e2_25 (x : Record) :
    review check_bc5d833a08e2_25 x = .missing ↔ gap check_bc5d833a08e2_25 x :=
  missing_iff check_bc5d833a08e2_25 x
example : tests check_bc5d833a08e2_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第四十一条（节选）　市、卫河流域县级人民政府水行政主管部门应当加强卫河流域控制性水工程、标准化堤防等防洪工程体系建设，实施病险水库除险加固和山洪、泥石流灾害防治；
并列两项任务
-/
def check_83843349cb10_41 : Rule := ⟨"市、卫河流域县级人民政府水行政主管部门", "加强卫河流域控制性水工程、标准化堤防等防洪工程体系建设", "实施病险水库除险加固和山洪、泥石流灾害防治", []⟩
theorem rule_83843349cb10_41 (x : Record) :
    review check_83843349cb10_41 x = .missing ↔ gap check_83843349cb10_41 x :=
  missing_iff check_83843349cb10_41 x
example : tests check_83843349cb10_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第七条（节选）　市、县（市、区）人民政府应当鼓励和支持城市市容和环境卫生科学技术的研究和推广，引导社会资本参与城市环境卫生设施的建设和经营，推进城市市容和环境卫生服务市场化和社会化；
并列三项任务
-/
def check_c7acdcf67786_7 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持城市市容和环境卫生科学技术的研究和推广", "引导社会资本参与城市环境卫生设施的建设和经营", ["推进城市市容和环境卫生服务市场化和社会化"]⟩
theorem rule_c7acdcf67786_7 (x : Record) :
    review check_c7acdcf67786_7 x = .missing ↔ gap check_c7acdcf67786_7 x :=
  missing_iff check_c7acdcf67786_7 x
example : tests check_c7acdcf67786_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第十三条（节选）　城市市容和环境卫生行政主管部门应当建立城市市容和环境卫生责任区考评机制，加强对城市市容和环境卫生责任区制度落实情况的指导、监督、检查。
并列两项任务
-/
def check_c7acdcf67786_13 : Rule := ⟨"城市市容和环境卫生行政主管部门", "建立城市市容和环境卫生责任区考评机制", "加强对城市市容和环境卫生责任区制度落实情况的指导、监督、检查", []⟩
theorem rule_c7acdcf67786_13 (x : Record) :
    review check_c7acdcf67786_13 x = .missing ↔ gap check_c7acdcf67786_13 x :=
  missing_iff check_c7acdcf67786_13 x
example : tests check_c7acdcf67786_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第十五条（节选）　市、县（市）、区人民政府住房城乡建设部门应当建立建筑垃圾资源化利用产品清单，明确资源化利用产品质量、标识、应用范围、使用比例等要求。
并列两项任务
-/
def check_fc7c392e9bd1_15 : Rule := ⟨"市、县（市）、区人民政府住房城乡建设部门", "建立建筑垃圾资源化利用产品清单", "明确资源化利用产品质量、标识、应用范围、使用比例等要求", []⟩
theorem rule_fc7c392e9bd1_15 (x : Record) :
    review check_fc7c392e9bd1_15 x = .missing ↔ gap check_fc7c392e9bd1_15 x :=
  missing_iff check_fc7c392e9bd1_15 x
example : tests check_fc7c392e9bd1_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第五条（节选）　城市绿化行政主管部门应当加强城市绿化的科学研究，推广新材料、新技术、新成果，鼓励和推进海绵型园林绿地建设，鼓励和推行立体绿化，建设节约型园林绿化城市。
并列五项任务
-/
def check_bb090d543ca6_5 : Rule := ⟨"城市绿化行政主管部门", "加强城市绿化的科学研究", "推广新材料、新技术、新成果", ["鼓励和推进海绵型园林绿地建设", "鼓励和推行立体绿化", "建设节约型园林绿化城市"]⟩
theorem rule_bb090d543ca6_5 (x : Record) :
    review check_bb090d543ca6_5 x = .missing ↔ gap check_bb090d543ca6_5 x :=
  missing_iff check_bb090d543ca6_5 x
example : tests check_bb090d543ca6_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强大气污染防治信息化建设，建立和完善大气环境监测监控体系。
并列两项任务
-/
def check_91996095d3f3_7 : Rule := ⟨"市、县（市、区）人民政府", "加强大气污染防治信息化建设", "建立和完善大气环境监测监控体系", []⟩
theorem rule_91996095d3f3_7 (x : Record) :
    review check_91996095d3f3_7 x = .missing ↔ gap check_91996095d3f3_7 x :=
  missing_iff check_91996095d3f3_7 x
example : tests check_91996095d3f3_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第十六条（节选）　市、县（市）、区人民政府应当组织政务服务管理部门、政务服务部门加强政务数据汇聚融合、共享开放和开发利用，编制政务数据资源开放清单，发挥政务数据的基础资源和创新引擎作用，培育数字经济新产业、新业态，推动传统产业转型升级和新兴产业高质量发展。
并列五项任务
-/
def check_2ddb49be5c22_16 : Rule := ⟨"市、县（市）、区人民政府", "组织政务服务管理部门、政务服务部门加强政务数据汇聚融合、共享开放和开发利用", "编制政务数据资源开放清单", ["发挥政务数据的基础资源和创新引擎作用", "培育数字经济新产业、新业态", "推动传统产业转型升级和新兴产业高质量发展"]⟩
theorem rule_2ddb49be5c22_16 (x : Record) :
    review check_2ddb49be5c22_16 x = .missing ↔ gap check_2ddb49be5c22_16 x :=
  missing_iff check_2ddb49be5c22_16 x
example : tests check_2ddb49be5c22_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第二十八条（节选）　市、县（市）、区人民政府应当编制并公布中介服务事项清单，实行定期评估、动态管理。
并列两项任务
-/
def check_2ddb49be5c22_28 : Rule := ⟨"市、县（市）、区人民政府", "编制并公布中介服务事项清单", "实行定期评估、动态管理", []⟩
theorem rule_2ddb49be5c22_28 (x : Record) :
    review check_2ddb49be5c22_28 x = .missing ↔ gap check_2ddb49be5c22_28 x :=
  missing_iff check_2ddb49be5c22_28 x
example : tests check_2ddb49be5c22_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当加强对本级政务服务部门和下级人民政府政务服务工作的指导监督，建立完善政务服务考核、奖惩机制。
并列两项任务
-/
def check_2ddb49be5c22_31 : Rule := ⟨"市、县（市）、区人民政府", "加强对本级政务服务部门和下级人民政府政务服务工作的指导监督", "建立完善政务服务考核、奖惩机制", []⟩
theorem rule_2ddb49be5c22_31 (x : Record) :
    review check_2ddb49be5c22_31 x = .missing ↔ gap check_2ddb49be5c22_31 x :=
  missing_iff check_2ddb49be5c22_31 x
example : tests check_2ddb49be5c22_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第十九条（节选）　市、县（市）、区人民政府应当组织应急管理、卫生健康、民政等部门建立应急志愿服务体系，培育医疗、救援、科技、心理疏导等专业志愿队伍，完善联动配合、信息共享、培训演练等工作机制。
并列三项任务
-/
def check_7455332e5ef5_19 : Rule := ⟨"市、县（市）、区人民政府", "组织应急管理、卫生健康、民政等部门建立应急志愿服务体系", "培育医疗、救援、科技、心理疏导等专业志愿队伍", ["完善联动配合、信息共享、培训演练等工作机制"]⟩
theorem rule_7455332e5ef5_19 (x : Record) :
    review check_7455332e5ef5_19 x = .missing ↔ gap check_7455332e5ef5_19 x :=
  missing_iff check_7455332e5ef5_19 x
example : tests check_7455332e5ef5_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第八条（节选）　市、县（市）、区水行政主管部门应当建立数字化、网络化、智能化的智慧水利体系，推进信息共享，提高河道监督管理水平。
并列三项任务
-/
def check_1804721f0bae_8 : Rule := ⟨"市、县（市）、区水行政主管部门", "建立数字化、网络化、智能化的智慧水利体系", "推进信息共享", ["提高河道监督管理水平"]⟩
theorem rule_1804721f0bae_8 (x : Record) :
    review check_1804721f0bae_8 x = .missing ↔ gap check_1804721f0bae_8 x :=
  missing_iff check_1804721f0bae_8 x
example : tests check_1804721f0bae_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
