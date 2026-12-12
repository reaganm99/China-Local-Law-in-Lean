import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第十条（节选）　公园的出入口、主要园路、建筑物、构筑物、停车场出入口以及公共厕所等场所应当按照国家规定的标准设置无障碍设施。
依指定依据办理
-/
def check_5c0c15245c16_10 : Rule := ⟨.basis, "公园的出入口、主要园路、建筑物、构筑物、停车场出入口以及公共厕所等场所", "按照国家规定的标准", "设置无障碍设施"⟩
theorem rule_5c0c15245c16_10 (e : Evidence) :
    review check_5c0c15245c16_10 e = .complete ↔ fulfilled check_5c0c15245c16_10 e :=
  complete_iff check_5c0c15245c16_10 e
example : tests check_5c0c15245c16_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第十六条（节选）　活动结束后，应当及时清理现场，
及时办理
-/
def check_5c0c15245c16_16 : Rule := ⟨.time, "活动结束后，", "及时", "清理现场"⟩
theorem rule_5c0c15245c16_16 (e : Evidence) :
    review check_5c0c15245c16_16 e = .complete ↔ fulfilled check_5c0c15245c16_16 e :=
  complete_iff check_5c0c15245c16_16 e
example : tests check_5c0c15245c16_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第十七条（节选）　市、县城市管理主管部门应当会同生态环境部门按照国家声环境功能区分类的规定，
会同办理
-/
def check_5c0c15245c16_17 : Rule := ⟨.joint, "市、县城市管理主管部门", "会同生态环境部门", "按照国家声环境功能区分类的规定"⟩
theorem rule_5c0c15245c16_17 (e : Evidence) :
    review check_5c0c15245c16_17 e = .complete ↔ fulfilled check_5c0c15245c16_17 e :=
  complete_iff check_5c0c15245c16_17 e
example : tests check_5c0c15245c16_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第十八条（节选）　市、县、区人民政府生态环境主管部门，应当会同农业农村等部门做好农业废弃物、新污染物等污染防治工作。
会同办理
-/
def check_7695cffe7983_18 : Rule := ⟨.joint, "市、县、区人民政府生态环境主管部门，", "会同农业农村等部门", "做好农业废弃物、新污染物等污染防治工作"⟩
theorem rule_7695cffe7983_18 (e : Evidence) :
    review check_7695cffe7983_18 e = .complete ↔ fulfilled check_7695cffe7983_18 e :=
  complete_iff check_7695cffe7983_18 e
example : tests check_7695cffe7983_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第二十五条（节选）　畜禽养殖经营者应当及时对畜禽粪污进行收集、贮存、清运等处置，
及时办理
-/
def check_856b8d6d6417_25 : Rule := ⟨.time, "畜禽养殖经营者", "及时", "对畜禽粪污进行收集、贮存、清运等处置"⟩
theorem rule_856b8d6d6417_25 (e : Evidence) :
    review check_856b8d6d6417_25 e = .complete ↔ fulfilled check_856b8d6d6417_25 e :=
  complete_iff check_856b8d6d6417_25 e
example : tests check_856b8d6d6417_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第五条（节选）　收到举报的行政主管部门应当及时调查处理，
及时办理
-/
def check_dbaa281283b3_5 : Rule := ⟨.time, "收到举报的行政主管部门", "及时", "调查处理"⟩
theorem rule_dbaa281283b3_5 (e : Evidence) :
    review check_dbaa281283b3_5 e = .complete ↔ fulfilled check_dbaa281283b3_5 e :=
  complete_iff check_dbaa281283b3_5 e
example : tests check_dbaa281283b3_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第七条（节选）　市、县（区）人民政府生态环境主管部门应当会同有关部门编制地下水污染防治规划，
会同办理
-/
def check_dbaa281283b3_7 : Rule := ⟨.joint, "市、县（区）人民政府生态环境主管部门", "会同有关部门", "编制地下水污染防治规划"⟩
theorem rule_dbaa281283b3_7 (e : Evidence) :
    review check_dbaa281283b3_7 e = .complete ↔ fulfilled check_dbaa281283b3_7 e :=
  complete_iff check_dbaa281283b3_7 e
example : tests check_dbaa281283b3_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第十条（节选）　建设项目需要取用地下水的，应当按照国家和省有关规定申请取水许可，
依指定依据办理
-/
def check_dbaa281283b3_10 : Rule := ⟨.basis, "建设项目需要取用地下水的，", "按照国家和省有关规定", "申请取水许可"⟩
theorem rule_dbaa281283b3_10 (e : Evidence) :
    review check_dbaa281283b3_10 e = .complete ↔ fulfilled check_dbaa281283b3_10 e :=
  complete_iff check_dbaa281283b3_10 e
example : tests check_dbaa281283b3_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第二十二条（节选）　市、县（区）人民政府水行政主管部门应当会同自然资源、生态环境等部门建立地下水监测数据资料共享机制和通报制度，
会同办理
-/
def check_dbaa281283b3_22 : Rule := ⟨.joint, "市、县（区）人民政府水行政主管部门", "会同自然资源、生态环境等部门", "建立地下水监测数据资料共享机制和通报制度"⟩
theorem rule_dbaa281283b3_22 (e : Evidence) :
    review check_dbaa281283b3_22 e = .complete ↔ fulfilled check_dbaa281283b3_22 e :=
  complete_iff check_dbaa281283b3_22 e
example : tests check_dbaa281283b3_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第十九条（节选）　工程竣工后应当及时清理施工现场。
及时办理
-/
def check_c9df224107f8_19 : Rule := ⟨.time, "工程竣工后", "及时", "清理施工现场"⟩
theorem rule_c9df224107f8_19 (e : Evidence) :
    review check_c9df224107f8_19 e = .complete ↔ fulfilled check_c9df224107f8_19 e :=
  complete_iff check_c9df224107f8_19 e
example : tests check_c9df224107f8_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第十一条（节选）　市环境卫生主管部门应当会同有关部门制定生活垃圾分类设施设置标准，
会同办理
-/
def check_2c08dbbbb647_11 : Rule := ⟨.joint, "市环境卫生主管部门", "会同有关部门", "制定生活垃圾分类设施设置标准"⟩
theorem rule_2c08dbbbb647_11 (e : Evidence) :
    review check_2c08dbbbb647_11 e = .complete ↔ fulfilled check_2c08dbbbb647_11 e :=
  complete_iff check_2c08dbbbb647_11 e
example : tests check_2c08dbbbb647_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第十六条（节选）　环境卫生主管部门应当及时公布有资质的生活垃圾收集、运输、处理企业的名单和联系方式。
及时办理
-/
def check_2c08dbbbb647_16 : Rule := ⟨.time, "环境卫生主管部门", "及时", "公布有资质的生活垃圾收集、运输、处理企业的名单和联系方式"⟩
theorem rule_2c08dbbbb647_16 (e : Evidence) :
    review check_2c08dbbbb647_16 e = .complete ↔ fulfilled check_2c08dbbbb647_16 e :=
  complete_iff check_2c08dbbbb647_16 e
example : tests check_2c08dbbbb647_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第二十一条（节选）　市人民政府民政主管部门应当会同财政、人力资源社会保障部门按照有关规定对从事养老服务工作的人员给予入职补贴、养老护理人员岗位补贴等。
会同办理
-/
def check_cf4b205d10d3_21 : Rule := ⟨.joint, "市人民政府民政主管部门", "会同财政、人力资源社会保障部门", "按照有关规定对从事养老服务工作的人员给予入职补贴、养老护理人员岗位补贴等"⟩
theorem rule_cf4b205d10d3_21 (e : Evidence) :
    review check_cf4b205d10d3_21 e = .complete ↔ fulfilled check_cf4b205d10d3_21 e :=
  complete_iff check_cf4b205d10d3_21 e
example : tests check_cf4b205d10d3_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第二十三条（节选）　市、县、区人民政府民政主管部门应当会同人力资源社会保障部门开展养老服务职业技能培训和等级认定，
会同办理
-/
def check_cf4b205d10d3_23 : Rule := ⟨.joint, "市、县、区人民政府民政主管部门", "会同人力资源社会保障部门", "开展养老服务职业技能培训和等级认定"⟩
theorem rule_cf4b205d10d3_23 (e : Evidence) :
    review check_cf4b205d10d3_23 e = .complete ↔ fulfilled check_cf4b205d10d3_23 e :=
  complete_iff check_cf4b205d10d3_23 e
example : tests check_cf4b205d10d3_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第七条（节选）　市、县（区）人民政府发展改革部门应当会同本级住房和城乡建设、生态环境等行政主管部门编制循环经济生态城市建设中长期规划，
会同办理
-/
def check_815670e9a2aa_7 : Rule := ⟨.joint, "市、县（区）人民政府发展改革部门", "会同本级住房和城乡建设、生态环境等行政主管部门", "编制循环经济生态城市建设中长期规划"⟩
theorem rule_815670e9a2aa_7 (e : Evidence) :
    review check_815670e9a2aa_7 e = .complete ↔ fulfilled check_815670e9a2aa_7 e :=
  complete_iff check_815670e9a2aa_7 e
example : tests check_815670e9a2aa_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第二十六条（节选）　市、县（区）人民政府负责机关事务管理的机构应当会同财政、发展改革等行政主管部门制定公共机构用能、用水、用油等主要支出的定额指标和支出标准，
会同办理
-/
def check_815670e9a2aa_26 : Rule := ⟨.joint, "市、县（区）人民政府负责机关事务管理的机构", "会同财政、发展改革等行政主管部门", "制定公共机构用能、用水、用油等主要支出的定额指标和支出标准"⟩
theorem rule_815670e9a2aa_26 (e : Evidence) :
    review check_815670e9a2aa_26 e = .complete ↔ fulfilled check_815670e9a2aa_26 e :=
  complete_iff check_815670e9a2aa_26 e
example : tests check_815670e9a2aa_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
