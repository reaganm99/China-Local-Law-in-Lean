import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第五条（节选）　市、县（区）教育、自然资源和规划、住房城乡建设主管部门按照各自职责，共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作。
职责分工事项
-/
def check_582952536ed1_5 : Rule := ⟨.allocated, "市、县（区）教育、自然资源和规划、住房城乡建设主管部门", "共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作"⟩
theorem rule_582952536ed1_5 (x : Record) :
    assess check_582952536ed1_5 x = .missing ↔
      x.inScope check_582952536ed1_5.office check_582952536ed1_5.matter = .yes ∧
      allocation check_582952536ed1_5 x = .yes ∧ x.performed check_582952536ed1_5.office check_582952536ed1_5.matter = .no :=
  missing_iff _ _
example : tests check_582952536ed1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第五条（节选）　市、县人民政府交通运输主管部门负责本行政区域内的城市公共汽电车客运的监督管理工作。
直接负责事项
-/
def check_897f0c3823e0_5 : Rule := ⟨.direct, "市、县人民政府交通运输主管部门", "本行政区域内的城市公共汽电车客运的监督管理工作"⟩
theorem rule_897f0c3823e0_5 (x : Record) :
    assess check_897f0c3823e0_5 x = .missing ↔
      x.inScope check_897f0c3823e0_5.office check_897f0c3823e0_5.matter = .yes ∧
      allocation check_897f0c3823e0_5 x = .yes ∧ x.performed check_897f0c3823e0_5.office check_897f0c3823e0_5.matter = .no :=
  missing_iff _ _
example : tests check_897f0c3823e0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第五条（节选）　市、县（区）人民政府城市市容环境卫生主管部门负责本行政区域的市容和环境卫生管理工作。
直接负责事项
-/
def check_b10c271d7b12_5 : Rule := ⟨.direct, "市、县（区）人民政府城市市容环境卫生主管部门", "本行政区域的市容和环境卫生管理工作"⟩
theorem rule_b10c271d7b12_5 (x : Record) :
    assess check_b10c271d7b12_5 x = .missing ↔
      x.inScope check_b10c271d7b12_5.office check_b10c271d7b12_5.matter = .yes ∧
      allocation check_b10c271d7b12_5 x = .yes ∧ x.performed check_b10c271d7b12_5.office check_b10c271d7b12_5.matter = .no :=
  missing_iff _ _
example : tests check_b10c271d7b12_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第五条（节选）　市、县、区人民政府环境卫生主管部门负责本行政区域内城市生活垃圾分类管理工作。
直接负责事项
-/
def check_7c1199979800_5 : Rule := ⟨.direct, "市、县、区人民政府环境卫生主管部门", "本行政区域内城市生活垃圾分类管理工作"⟩
theorem rule_7c1199979800_5 (x : Record) :
    assess check_7c1199979800_5 x = .missing ↔
      x.inScope check_7c1199979800_5.office check_7c1199979800_5.matter = .yes ∧
      allocation check_7c1199979800_5 x = .yes ∧ x.performed check_7c1199979800_5.office check_7c1199979800_5.matter = .no :=
  missing_iff _ _
example : tests check_7c1199979800_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第四条（节选）　市、县（区）城市绿化主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_669c880f94e6_4 : Rule := ⟨.direct, "市、县（区）城市绿化主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_669c880f94e6_4 (x : Record) :
    assess check_669c880f94e6_4 x = .missing ↔
      x.inScope check_669c880f94e6_4.office check_669c880f94e6_4.matter = .yes ∧
      allocation check_669c880f94e6_4 x = .yes ∧ x.performed check_669c880f94e6_4.office check_669c880f94e6_4.matter = .no :=
  missing_iff _ _
example : tests check_669c880f94e6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第二十一条（节选）　交通运输、生态环境等有关部门应当在各自职责范围内依法加强监督管理。
职责分工事项
-/
def check_d63706766b0d_21 : Rule := ⟨.allocated, "交通运输、生态环境等有关部门", "依法加强监督管理"⟩
theorem rule_d63706766b0d_21 (x : Record) :
    assess check_d63706766b0d_21 x = .missing ↔
      x.inScope check_d63706766b0d_21.office check_d63706766b0d_21.matter = .yes ∧
      allocation check_d63706766b0d_21 x = .yes ∧ x.performed check_d63706766b0d_21.office check_d63706766b0d_21.matter = .no :=
  missing_iff _ _
example : tests check_d63706766b0d_21 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第四条（节选）　发展改革、公安、财政、自然资源和规划、生态环境、住房城乡建设、交通运输、城市管理、农业农村、畜牧、文化广电和旅游、应急管理等部门应当按照各自职责，做好河湖保护与管理的相关工作。
职责分工事项
-/
def check_dca7a61bd553_4 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源和规划、生态环境、住房城乡建设、交通运输、城市管理、农业农村、畜牧、文化广电和旅游、应急管理等部门", "做好河湖保护与管理的相关工作"⟩
theorem rule_dca7a61bd553_4 (x : Record) :
    assess check_dca7a61bd553_4 x = .missing ↔
      x.inScope check_dca7a61bd553_4.office check_dca7a61bd553_4.matter = .yes ∧
      allocation check_dca7a61bd553_4 x = .yes ∧ x.performed check_dca7a61bd553_4.office check_dca7a61bd553_4.matter = .no :=
  missing_iff _ _
example : tests check_dca7a61bd553_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第六条（节选）　市、县、区物业管理主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_4a578a5cf8b0_6 : Rule := ⟨.direct, "市、县、区物业管理主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_4a578a5cf8b0_6 (x : Record) :
    assess check_4a578a5cf8b0_6 x = .missing ↔
      x.inScope check_4a578a5cf8b0_6.office check_4a578a5cf8b0_6.matter = .yes ∧
      allocation check_4a578a5cf8b0_6 x = .yes ∧ x.performed check_4a578a5cf8b0_6.office check_4a578a5cf8b0_6.matter = .no :=
  missing_iff _ _
example : tests check_4a578a5cf8b0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第四条（节选）　公安机关交通管理部门负责电动自行车注册登记、安装号牌和道路通行安全管理。
直接负责事项
-/
def check_ba19949f90c4_4 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车注册登记、安装号牌和道路通行安全管理"⟩
theorem rule_ba19949f90c4_4 (x : Record) :
    assess check_ba19949f90c4_4 x = .missing ↔
      x.inScope check_ba19949f90c4_4.office check_ba19949f90c4_4.matter = .yes ∧
      allocation check_ba19949f90c4_4 x = .yes ∧ x.performed check_ba19949f90c4_4.office check_ba19949f90c4_4.matter = .no :=
  missing_iff _ _
example : tests check_ba19949f90c4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
