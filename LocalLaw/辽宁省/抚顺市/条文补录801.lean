import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第四条（节选）　工商、公安、物价、卫生、技术监督等有关部门应当按照各自的职责，共同做好体育市场的管理工作。
职责分工事项
-/
def check_cb23beb2c0ac_4 : Rule := ⟨.allocated, "工商、公安、物价、卫生、技术监督等有关部门", "共同做好体育市场的管理工作"⟩
theorem rule_cb23beb2c0ac_4 (x : Record) :
    assess check_cb23beb2c0ac_4 x = .missing ↔
      x.inScope check_cb23beb2c0ac_4.office check_cb23beb2c0ac_4.matter = .yes ∧
      allocation check_cb23beb2c0ac_4 x = .yes ∧ x.performed check_cb23beb2c0ac_4.office check_cb23beb2c0ac_4.matter = .no :=
  missing_iff _ _
example : tests check_cb23beb2c0ac_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第四条（节选）　市旅游行政管理部门负责本行政区域旅游产业发展的指导和监督管理工作。
直接负责事项
-/
def check_81282ad65c31_4 : Rule := ⟨.direct, "市旅游行政管理部门", "本行政区域旅游产业发展的指导和监督管理工作"⟩
theorem rule_81282ad65c31_4 (x : Record) :
    assess check_81282ad65c31_4 x = .missing ↔
      x.inScope check_81282ad65c31_4.office check_81282ad65c31_4.matter = .yes ∧
      allocation check_81282ad65c31_4 x = .yes ∧ x.performed check_81282ad65c31_4.office check_81282ad65c31_4.matter = .no :=
  missing_iff _ _
example : tests check_81282ad65c31_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第四条（节选）　市生态环境主管部门负责对本市行政区域内噪声污染防治实施统一监督管理。
直接负责事项
-/
def check_eddb072bf372_4 : Rule := ⟨.direct, "市生态环境主管部门", "对本市行政区域内噪声污染防治实施统一监督管理"⟩
theorem rule_eddb072bf372_4 (x : Record) :
    assess check_eddb072bf372_4 x = .missing ↔
      x.inScope check_eddb072bf372_4.office check_eddb072bf372_4.matter = .yes ∧
      allocation check_eddb072bf372_4 x = .yes ∧ x.performed check_eddb072bf372_4.office check_eddb072bf372_4.matter = .no :=
  missing_iff _ _
example : tests check_eddb072bf372_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第三条（节选）　市、县（区）人民政府有关部门在各自职责范围内，做好地方铁路管理的有关工作。
职责分工事项
-/
def check_970e82d344b8_3 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "做好地方铁路管理的有关工作"⟩
theorem rule_970e82d344b8_3 (x : Record) :
    assess check_970e82d344b8_3 x = .missing ↔
      x.inScope check_970e82d344b8_3.office check_970e82d344b8_3.matter = .yes ∧
      allocation check_970e82d344b8_3 x = .yes ∧ x.performed check_970e82d344b8_3.office check_970e82d344b8_3.matter = .no :=
  missing_iff _ _
example : tests check_970e82d344b8_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第九条（节选）　地方铁路管理机构负责对地方铁路建设工程质量实施监督管理。
直接负责事项
-/
def check_970e82d344b8_9 : Rule := ⟨.direct, "地方铁路管理机构", "对地方铁路建设工程质量实施监督管理"⟩
theorem rule_970e82d344b8_9 (x : Record) :
    assess check_970e82d344b8_9 x = .missing ↔
      x.inScope check_970e82d344b8_9.office check_970e82d344b8_9.matter = .yes ∧
      allocation check_970e82d344b8_9 x = .yes ∧ x.performed check_970e82d344b8_9.office check_970e82d344b8_9.matter = .no :=
  missing_iff _ _
example : tests check_970e82d344b8_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第三条（节选）　市城乡规划主管部门负责本市城乡规划管理工作。
直接负责事项
-/
def check_65f26fa73389_3 : Rule := ⟨.direct, "市城乡规划主管部门", "本市城乡规划管理工作"⟩
theorem rule_65f26fa73389_3 (x : Record) :
    assess check_65f26fa73389_3 x = .missing ↔
      x.inScope check_65f26fa73389_3.office check_65f26fa73389_3.matter = .yes ∧
      allocation check_65f26fa73389_3 x = .yes ∧ x.performed check_65f26fa73389_3.office check_65f26fa73389_3.matter = .no :=
  missing_iff _ _
example : tests check_65f26fa73389_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第四条（节选）　市发展和改革、财政、规划、国土、城管、水务、卫计、环保、质量技术监督、公安等部门按照各自职责，共同做好城市供水、用水管理工作。
职责分工事项
-/
def check_80292d0d0b18_4 : Rule := ⟨.allocated, "市发展和改革、财政、规划、国土、城管、水务、卫计、环保、质量技术监督、公安等部门", "共同做好城市供水、用水管理工作"⟩
theorem rule_80292d0d0b18_4 (x : Record) :
    assess check_80292d0d0b18_4 x = .missing ↔
      x.inScope check_80292d0d0b18_4.office check_80292d0d0b18_4.matter = .yes ∧
      allocation check_80292d0d0b18_4 x = .yes ∧ x.performed check_80292d0d0b18_4.office check_80292d0d0b18_4.matter = .no :=
  missing_iff _ _
example : tests check_80292d0d0b18_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第四条（节选）　市供热管理机构负责全市供热的指导、监督和管理工作。
直接负责事项
-/
def check_8169b94bbb00_4 : Rule := ⟨.direct, "市供热管理机构", "全市供热的指导、监督和管理工作"⟩
theorem rule_8169b94bbb00_4 (x : Record) :
    assess check_8169b94bbb00_4 x = .missing ↔
      x.inScope check_8169b94bbb00_4.office check_8169b94bbb00_4.matter = .yes ∧
      allocation check_8169b94bbb00_4 x = .yes ∧ x.performed check_8169b94bbb00_4.office check_8169b94bbb00_4.matter = .no :=
  missing_iff _ _
example : tests check_8169b94bbb00_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第五条（节选）　发展和改革、公安、财政、自然资源、生态环境、住房和城乡建设、应急管理、国资、税务等有关部门应当在各自的职责范围内，做好城市公共汽车客运相关工作。
职责分工事项
-/
def check_3b5b6e0a5ba0_5 : Rule := ⟨.allocated, "发展和改革、公安、财政、自然资源、生态环境、住房和城乡建设、应急管理、国资、税务等有关部门", "做好城市公共汽车客运相关工作"⟩
theorem rule_3b5b6e0a5ba0_5 (x : Record) :
    assess check_3b5b6e0a5ba0_5 x = .missing ↔
      x.inScope check_3b5b6e0a5ba0_5.office check_3b5b6e0a5ba0_5.matter = .yes ∧
      allocation check_3b5b6e0a5ba0_5 x = .yes ∧ x.performed check_3b5b6e0a5ba0_5.office check_3b5b6e0a5ba0_5.matter = .no :=
  missing_iff _ _
example : tests check_3b5b6e0a5ba0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第四条（节选）　市城市市容行政主管部门负责本市城市市容管理工作。
直接负责事项
-/
def check_f03b27fc5762_4 : Rule := ⟨.direct, "市城市市容行政主管部门", "本市城市市容管理工作"⟩
theorem rule_f03b27fc5762_4 (x : Record) :
    assess check_f03b27fc5762_4 x = .missing ↔
      x.inScope check_f03b27fc5762_4.office check_f03b27fc5762_4.matter = .yes ∧
      allocation check_f03b27fc5762_4 x = .yes ∧ x.performed check_f03b27fc5762_4.office check_f03b27fc5762_4.matter = .no :=
  missing_iff _ _
example : tests check_f03b27fc5762_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第四条（节选）　区环境卫生行政管理部门负责辖区内的环境卫生管理。
直接负责事项
-/
def check_06e405dce61d_4 : Rule := ⟨.direct, "区环境卫生行政管理部门", "辖区内的环境卫生管理"⟩
theorem rule_06e405dce61d_4 (x : Record) :
    assess check_06e405dce61d_4 x = .missing ↔
      x.inScope check_06e405dce61d_4.office check_06e405dce61d_4.matter = .yes ∧
      allocation check_06e405dce61d_4 x = .yes ∧ x.performed check_06e405dce61d_4.office check_06e405dce61d_4.matter = .no :=
  missing_iff _ _
example : tests check_06e405dce61d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第三条（节选）　市城市绿化行政主管部门负责本市城市绿化管理工作。
直接负责事项
-/
def check_f6ee7d367eff_3 : Rule := ⟨.direct, "市城市绿化行政主管部门", "本市城市绿化管理工作"⟩
theorem rule_f6ee7d367eff_3 (x : Record) :
    assess check_f6ee7d367eff_3 x = .missing ↔
      x.inScope check_f6ee7d367eff_3.office check_f6ee7d367eff_3.matter = .yes ∧
      allocation check_f6ee7d367eff_3 x = .yes ∧ x.performed check_f6ee7d367eff_3.office check_f6ee7d367eff_3.matter = .no :=
  missing_iff _ _
example : tests check_f6ee7d367eff_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第三条（节选）　规划、建设、公安、交通、水务、铁路等有关部门按照各自的职责做好城市道路管理工作。
职责分工事项
-/
def check_2a502540e6cd_3 : Rule := ⟨.allocated, "规划、建设、公安、交通、水务、铁路等有关部门", "做好城市道路管理工作"⟩
theorem rule_2a502540e6cd_3 (x : Record) :
    assess check_2a502540e6cd_3 x = .missing ↔
      x.inScope check_2a502540e6cd_3.office check_2a502540e6cd_3.matter = .yes ∧
      allocation check_2a502540e6cd_3 x = .yes ∧ x.performed check_2a502540e6cd_3.office check_2a502540e6cd_3.matter = .no :=
  missing_iff _ _
example : tests check_2a502540e6cd_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文节选
第四条（节选）　住房城乡建设主管部门负责建筑施工工地、建筑垃圾、生活垃圾堆场扬尘污染防治的监督管理。
直接负责事项
-/
def check_b6e44c453ae2_4 : Rule := ⟨.direct, "住房城乡建设主管部门", "建筑施工工地、建筑垃圾、生活垃圾堆场扬尘污染防治的监督管理"⟩
theorem rule_b6e44c453ae2_4 (x : Record) :
    assess check_b6e44c453ae2_4 x = .missing ↔
      x.inScope check_b6e44c453ae2_4.office check_b6e44c453ae2_4.matter = .yes ∧
      allocation check_b6e44c453ae2_4 x = .yes ∧ x.performed check_b6e44c453ae2_4.office check_b6e44c453ae2_4.matter = .no :=
  missing_iff _ _
example : tests check_b6e44c453ae2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第四条（节选）　公安、工商、财政、城管、税务、物价、质量技术监督等部门依照各自职责，依法做好客运出租汽车管理工作。
职责分工事项
-/
def check_b84f5c8a54a7_4 : Rule := ⟨.allocated, "公安、工商、财政、城管、税务、物价、质量技术监督等部门", "依法做好客运出租汽车管理工作"⟩
theorem rule_b84f5c8a54a7_4 (x : Record) :
    assess check_b84f5c8a54a7_4 x = .missing ↔
      x.inScope check_b84f5c8a54a7_4.office check_b84f5c8a54a7_4.matter = .yes ∧
      allocation check_b84f5c8a54a7_4 x = .yes ∧ x.performed check_b84f5c8a54a7_4.office check_b84f5c8a54a7_4.matter = .no :=
  missing_iff _ _
example : tests check_b84f5c8a54a7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第六条（节选）　县（区）民政部门负责本辖区居家养老服务工作。
直接负责事项
-/
def check_2adb98857260_6 : Rule := ⟨.direct, "县（区）民政部门", "本辖区居家养老服务工作"⟩
theorem rule_2adb98857260_6 (x : Record) :
    assess check_2adb98857260_6 x = .missing ↔
      x.inScope check_2adb98857260_6.office check_2adb98857260_6.matter = .yes ∧
      allocation check_2adb98857260_6 x = .yes ∧ x.performed check_2adb98857260_6.office check_2adb98857260_6.matter = .no :=
  missing_iff _ _
example : tests check_2adb98857260_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第四条（节选）　民政、财政、人事、教育等行政部门及其他有关部门应当根据各自职责做好与志愿服务活动相关的行政管理工作。
职责分工事项
-/
def check_50f6d1ab0b4c_4 : Rule := ⟨.allocated, "民政、财政、人事、教育等行政部门及其他有关部门", "做好与志愿服务活动相关的行政管理工作"⟩
theorem rule_50f6d1ab0b4c_4 (x : Record) :
    assess check_50f6d1ab0b4c_4 x = .missing ↔
      x.inScope check_50f6d1ab0b4c_4.office check_50f6d1ab0b4c_4.matter = .yes ∧
      allocation check_50f6d1ab0b4c_4 x = .yes ∧ x.performed check_50f6d1ab0b4c_4.office check_50f6d1ab0b4c_4.matter = .no :=
  missing_iff _ _
example : tests check_50f6d1ab0b4c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第四条（节选）　县（区）人民政府排水主管部门负责本行政区的排水管理工作。
直接负责事项
-/
def check_dab99ad0a425_4 : Rule := ⟨.direct, "县（区）人民政府排水主管部门", "本行政区的排水管理工作"⟩
theorem rule_dab99ad0a425_4 (x : Record) :
    assess check_dab99ad0a425_4 x = .missing ↔
      x.inScope check_dab99ad0a425_4.office check_dab99ad0a425_4.matter = .yes ∧
      allocation check_dab99ad0a425_4 x = .yes ∧ x.performed check_dab99ad0a425_4.office check_dab99ad0a425_4.matter = .no :=
  missing_iff _ _
example : tests check_dab99ad0a425_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第十八条（节选）　市排水主管部门负责市中心城区范围内污水排入排水管网许可证的核发和监管。
直接负责事项
-/
def check_dab99ad0a425_18 : Rule := ⟨.direct, "市排水主管部门", "市中心城区范围内污水排入排水管网许可证的核发和监管"⟩
theorem rule_dab99ad0a425_18 (x : Record) :
    assess check_dab99ad0a425_18 x = .missing ↔
      x.inScope check_dab99ad0a425_18.office check_dab99ad0a425_18.matter = .yes ∧
      allocation check_dab99ad0a425_18 x = .yes ∧ x.performed check_dab99ad0a425_18.office check_dab99ad0a425_18.matter = .no :=
  missing_iff _ _
example : tests check_dab99ad0a425_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第六条（节选）　市大数据主管部门负责市政务数据资源共享开放平台的运行、维护和管理；
直接负责事项
-/
def check_8ba5de0378f8_6 : Rule := ⟨.direct, "市大数据主管部门", "市政务数据资源共享开放平台的运行、维护和管理"⟩
theorem rule_8ba5de0378f8_6 (x : Record) :
    assess check_8ba5de0378f8_6 x = .missing ↔
      x.inScope check_8ba5de0378f8_6.office check_8ba5de0378f8_6.matter = .yes ∧
      allocation check_8ba5de0378f8_6 x = .yes ∧ x.performed check_8ba5de0378f8_6.office check_8ba5de0378f8_6.matter = .no :=
  missing_iff _ _
example : tests check_8ba5de0378f8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第十二条（节选）　住房和城乡建设部门负责智慧城管、住房建设、市政管理、环境卫生、停车场位建设、供水供气供热及相关管理等工作形成的政务数据共享。
直接负责事项
-/
def check_8ba5de0378f8_12 : Rule := ⟨.direct, "住房和城乡建设部门", "智慧城管、住房建设、市政管理、环境卫生、停车场位建设、供水供气供热及相关管理等工作形成的政务数据共享"⟩
theorem rule_8ba5de0378f8_12 (x : Record) :
    assess check_8ba5de0378f8_12 x = .missing ↔
      x.inScope check_8ba5de0378f8_12.office check_8ba5de0378f8_12.matter = .yes ∧
      allocation check_8ba5de0378f8_12 x = .yes ∧ x.performed check_8ba5de0378f8_12.office check_8ba5de0378f8_12.matter = .no :=
  missing_iff _ _
example : tests check_8ba5de0378f8_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第十三条（节选）　交通运输管理部门负责公路管理、铁路管理、城市公共客运管理、出租车及相关管理等工作形成的政务数据共享。
直接负责事项
-/
def check_8ba5de0378f8_13 : Rule := ⟨.direct, "交通运输管理部门", "公路管理、铁路管理、城市公共客运管理、出租车及相关管理等工作形成的政务数据共享"⟩
theorem rule_8ba5de0378f8_13 (x : Record) :
    assess check_8ba5de0378f8_13 x = .missing ↔
      x.inScope check_8ba5de0378f8_13.office check_8ba5de0378f8_13.matter = .yes ∧
      allocation check_8ba5de0378f8_13 x = .yes ∧ x.performed check_8ba5de0378f8_13.office check_8ba5de0378f8_13.matter = .no :=
  missing_iff _ _
example : tests check_8ba5de0378f8_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第十四条（节选）　自然资源管理部门负责基础地理、国土空间规划、土地、林业、地质、矿产及相关管理等工作形成的政务数据共享。
直接负责事项
-/
def check_8ba5de0378f8_14 : Rule := ⟨.direct, "自然资源管理部门", "基础地理、国土空间规划、土地、林业、地质、矿产及相关管理等工作形成的政务数据共享"⟩
theorem rule_8ba5de0378f8_14 (x : Record) :
    assess check_8ba5de0378f8_14 x = .missing ↔
      x.inScope check_8ba5de0378f8_14.office check_8ba5de0378f8_14.matter = .yes ∧
      allocation check_8ba5de0378f8_14 x = .yes ∧ x.performed check_8ba5de0378f8_14.office check_8ba5de0378f8_14.matter = .no :=
  missing_iff _ _
example : tests check_8ba5de0378f8_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第十五条（节选）　生态环境管理部门负责水、大气、土壤、工业等环境监测和辐射安全、防护、医疗废物经营等相关管理等工作形成的政务数据共享。
直接负责事项
-/
def check_8ba5de0378f8_15 : Rule := ⟨.direct, "生态环境管理部门", "水、大气、土壤、工业等环境监测和辐射安全、防护、医疗废物经营等相关管理等工作形成的政务数据共享"⟩
theorem rule_8ba5de0378f8_15 (x : Record) :
    assess check_8ba5de0378f8_15 x = .missing ↔
      x.inScope check_8ba5de0378f8_15.office check_8ba5de0378f8_15.matter = .yes ∧
      allocation check_8ba5de0378f8_15 x = .yes ∧ x.performed check_8ba5de0378f8_15.office check_8ba5de0378f8_15.matter = .no :=
  missing_iff _ _
example : tests check_8ba5de0378f8_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第十六条（节选）　公安部门负责户籍人口、车辆管理、养犬管理、交通安全、数字社区建设及相关管理等工作形成的政务数据共享。
直接负责事项
-/
def check_8ba5de0378f8_16 : Rule := ⟨.direct, "公安部门", "户籍人口、车辆管理、养犬管理、交通安全、数字社区建设及相关管理等工作形成的政务数据共享"⟩
theorem rule_8ba5de0378f8_16 (x : Record) :
    assess check_8ba5de0378f8_16 x = .missing ↔
      x.inScope check_8ba5de0378f8_16.office check_8ba5de0378f8_16.matter = .yes ∧
      allocation check_8ba5de0378f8_16 x = .yes ∧ x.performed check_8ba5de0378f8_16.office check_8ba5de0378f8_16.matter = .no :=
  missing_iff _ _
example : tests check_8ba5de0378f8_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第十七条（节选）　应急管理部门负责煤矿、非煤矿山、危险化学品、冶金等工贸行业安全生产及相关应急管理等工作形成的政务数据共享。
直接负责事项
-/
def check_8ba5de0378f8_17 : Rule := ⟨.direct, "应急管理部门", "煤矿、非煤矿山、危险化学品、冶金等工贸行业安全生产及相关应急管理等工作形成的政务数据共享"⟩
theorem rule_8ba5de0378f8_17 (x : Record) :
    assess check_8ba5de0378f8_17 x = .missing ↔
      x.inScope check_8ba5de0378f8_17.office check_8ba5de0378f8_17.matter = .yes ∧
      allocation check_8ba5de0378f8_17 x = .yes ∧ x.performed check_8ba5de0378f8_17.office check_8ba5de0378f8_17.matter = .no :=
  missing_iff _ _
example : tests check_8ba5de0378f8_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第十八条（节选）　市场监督管理部门负责市场开办单位和场内经营者信息及市场管理等工作形成的政务数据共享。
直接负责事项
-/
def check_8ba5de0378f8_18 : Rule := ⟨.direct, "市场监督管理部门", "市场开办单位和场内经营者信息及市场管理等工作形成的政务数据共享"⟩
theorem rule_8ba5de0378f8_18 (x : Record) :
    assess check_8ba5de0378f8_18 x = .missing ↔
      x.inScope check_8ba5de0378f8_18.office check_8ba5de0378f8_18.matter = .yes ∧
      allocation check_8ba5de0378f8_18 x = .yes ∧ x.performed check_8ba5de0378f8_18.office check_8ba5de0378f8_18.matter = .no :=
  missing_iff _ _
example : tests check_8ba5de0378f8_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第五条（节选）　市、县（区）人民政府有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会应当按照各自职责，做好文明行为促进工作。
职责分工事项
-/
def check_87b01219eacf_5 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会", "做好文明行为促进工作"⟩
theorem rule_87b01219eacf_5 (x : Record) :
    assess check_87b01219eacf_5 x = .missing ↔
      x.inScope check_87b01219eacf_5.office check_87b01219eacf_5.matter = .yes ∧
      allocation check_87b01219eacf_5 x = .yes ∧ x.performed check_87b01219eacf_5.office check_87b01219eacf_5.matter = .no :=
  missing_iff _ _
example : tests check_87b01219eacf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第五条（节选）　市市场监督管理部门负责对机动车停车服务进行价格监督检查。
直接负责事项
-/
def check_6ed75a1ca7b4_5 : Rule := ⟨.direct, "市市场监督管理部门", "对机动车停车服务进行价格监督检查"⟩
theorem rule_6ed75a1ca7b4_5 (x : Record) :
    assess check_6ed75a1ca7b4_5 x = .missing ↔
      x.inScope check_6ed75a1ca7b4_5.office check_6ed75a1ca7b4_5.matter = .yes ∧
      allocation check_6ed75a1ca7b4_5 x = .yes ∧ x.performed check_6ed75a1ca7b4_5.office check_6ed75a1ca7b4_5.matter = .no :=
  missing_iff _ _
example : tests check_6ed75a1ca7b4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第十二条（节选）　市、县（区）自然资源主管部门负责集体林木、林地的登记工作；
直接负责事项
-/
def check_6de4a3562e15_12 : Rule := ⟨.direct, "市、县（区）自然资源主管部门", "集体林木、林地的登记工作"⟩
theorem rule_6de4a3562e15_12 (x : Record) :
    assess check_6de4a3562e15_12 x = .missing ↔
      x.inScope check_6de4a3562e15_12.office check_6de4a3562e15_12.matter = .yes ∧
      allocation check_6de4a3562e15_12 x = .yes ∧ x.performed check_6de4a3562e15_12.office check_6de4a3562e15_12.matter = .no :=
  missing_iff _ _
example : tests check_6de4a3562e15_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第五条（节选）　市、县（区）水行政主管部门负责本行政区域内的水土保持工作。
直接负责事项
-/
def check_6a6006ead327_5 : Rule := ⟨.direct, "市、县（区）水行政主管部门", "本行政区域内的水土保持工作"⟩
theorem rule_6a6006ead327_5 (x : Record) :
    assess check_6a6006ead327_5 x = .missing ↔
      x.inScope check_6a6006ead327_5.office check_6a6006ead327_5.matter = .yes ∧
      allocation check_6a6006ead327_5 x = .yes ∧ x.performed check_6a6006ead327_5.office check_6a6006ead327_5.matter = .no :=
  missing_iff _ _
example : tests check_6a6006ead327_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第四条（节选）　市物业管理主管部门负责本市行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_59f22f234ef8_4 : Rule := ⟨.direct, "市物业管理主管部门", "本市行政区域内物业管理活动的监督管理工作"⟩
theorem rule_59f22f234ef8_4 (x : Record) :
    assess check_59f22f234ef8_4 x = .missing ↔
      x.inScope check_59f22f234ef8_4.office check_59f22f234ef8_4.matter = .yes ∧
      allocation check_59f22f234ef8_4 x = .yes ∧ x.performed check_59f22f234ef8_4.office check_59f22f234ef8_4.matter = .no :=
  missing_iff _ _
example : tests check_59f22f234ef8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第七条（节选）　县（区）住房和城乡建设部门负责本行政区域内生活垃圾分类投放、收集、运输、处置的协调管理、监督检查等工作。
直接负责事项
-/
def check_5bd3e7a2b4f3_7 : Rule := ⟨.direct, "县（区）住房和城乡建设部门", "本行政区域内生活垃圾分类投放、收集、运输、处置的协调管理、监督检查等工作"⟩
theorem rule_5bd3e7a2b4f3_7 (x : Record) :
    assess check_5bd3e7a2b4f3_7 x = .missing ↔
      x.inScope check_5bd3e7a2b4f3_7.office check_5bd3e7a2b4f3_7.matter = .yes ∧
      allocation check_5bd3e7a2b4f3_7 x = .yes ∧ x.performed check_5bd3e7a2b4f3_7.office check_5bd3e7a2b4f3_7.matter = .no :=
  missing_iff _ _
example : tests check_5bd3e7a2b4f3_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第四条（节选）　市国土资源行政主管部门负责全市矿山地质环境保护的监督管理。
直接负责事项
-/
def check_c77d50ab62f6_4 : Rule := ⟨.direct, "市国土资源行政主管部门", "全市矿山地质环境保护的监督管理"⟩
theorem rule_c77d50ab62f6_4 (x : Record) :
    assess check_c77d50ab62f6_4 x = .missing ↔
      x.inScope check_c77d50ab62f6_4.office check_c77d50ab62f6_4.matter = .yes ∧
      allocation check_c77d50ab62f6_4 x = .yes ∧ x.performed check_c77d50ab62f6_4.office check_c77d50ab62f6_4.matter = .no :=
  missing_iff _ _
example : tests check_c77d50ab62f6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第九条（节选）　专家委员会负责对红色资源保护利用工作提供咨询、对列入和退出红色资源名录的项目开展论证等活动。
直接负责事项
-/
def check_b828ce1a951d_9 : Rule := ⟨.direct, "专家委员会", "对红色资源保护利用工作提供咨询、对列入和退出红色资源名录的项目开展论证等活动"⟩
theorem rule_b828ce1a951d_9 (x : Record) :
    assess check_b828ce1a951d_9 x = .missing ↔
      x.inScope check_b828ce1a951d_9.office check_b828ce1a951d_9.matter = .yes ∧
      allocation check_b828ce1a951d_9 x = .yes ∧ x.performed check_b828ce1a951d_9.office check_b828ce1a951d_9.matter = .no :=
  missing_iff _ _
example : tests check_b828ce1a951d_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第四条（节选）　市、县（区）老龄工作机构负责协调、指导、督促、检查老年人权益保障的具体工作。
直接负责事项
-/
def check_1d737ae02982_4 : Rule := ⟨.direct, "市、县（区）老龄工作机构", "协调、指导、督促、检查老年人权益保障的具体工作"⟩
theorem rule_1d737ae02982_4 (x : Record) :
    assess check_1d737ae02982_4 x = .missing ↔
      x.inScope check_1d737ae02982_4.office check_1d737ae02982_4.matter = .yes ∧
      allocation check_1d737ae02982_4 x = .yes ∧ x.performed check_1d737ae02982_4.office check_1d737ae02982_4.matter = .no :=
  missing_iff _ _
example : tests check_1d737ae02982_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第四条（节选）　市、县、区人民政府科学技术行政部门负责本行政区域内自主创新促进工作的综合管理和统筹协调。
直接负责事项
-/
def check_a3d245287a44_4 : Rule := ⟨.direct, "市、县、区人民政府科学技术行政部门", "本行政区域内自主创新促进工作的综合管理和统筹协调"⟩
theorem rule_a3d245287a44_4 (x : Record) :
    assess check_a3d245287a44_4 x = .missing ↔
      x.inScope check_a3d245287a44_4.office check_a3d245287a44_4.matter = .yes ∧
      allocation check_a3d245287a44_4 x = .yes ∧ x.performed check_a3d245287a44_4.office check_a3d245287a44_4.matter = .no :=
  missing_iff _ _
example : tests check_a3d245287a44_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第六条（节选）　市和县（区）人民政府有关部门在各自的职责范围内负责节能监督管理工作。
职责分工事项
-/
def check_8cf206011961_6 : Rule := ⟨.allocated, "市和县（区）人民政府有关部门", "负责节能监督管理工作"⟩
theorem rule_8cf206011961_6 (x : Record) :
    assess check_8cf206011961_6 x = .missing ↔
      x.inScope check_8cf206011961_6.office check_8cf206011961_6.matter = .yes ∧
      allocation check_8cf206011961_6 x = .yes ∧ x.performed check_8cf206011961_6.office check_8cf206011961_6.matter = .no :=
  missing_iff _ _
example : tests check_8cf206011961_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第六条（节选）　市非税收入管理机构负责对县非税收入收缴管理工作的监督指导。
直接负责事项
-/
def check_4b58b5f2d0f0_6 : Rule := ⟨.direct, "市非税收入管理机构", "对县非税收入收缴管理工作的监督指导"⟩
theorem rule_4b58b5f2d0f0_6 (x : Record) :
    assess check_4b58b5f2d0f0_6 x = .missing ↔
      x.inScope check_4b58b5f2d0f0_6.office check_4b58b5f2d0f0_6.matter = .yes ∧
      allocation check_4b58b5f2d0f0_6 x = .yes ∧ x.performed check_4b58b5f2d0f0_6.office check_4b58b5f2d0f0_6.matter = .no :=
  missing_iff _ _
example : tests check_4b58b5f2d0f0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
