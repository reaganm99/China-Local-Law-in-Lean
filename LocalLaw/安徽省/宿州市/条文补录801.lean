import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第五条（节选）　市、县（区）城市管理部门负责本行政区域内公园的行业管理、业务指导和监督检查；
直接负责事项
-/
def check_ad63e44c3c02_5 : Rule := ⟨.direct, "市、县（区）城市管理部门", "本行政区域内公园的行业管理、业务指导和监督检查"⟩
theorem rule_ad63e44c3c02_5 (x : Record) :
    assess check_ad63e44c3c02_5 x = .missing ↔
      x.inScope check_ad63e44c3c02_5.office check_ad63e44c3c02_5.matter = .yes ∧
      allocation check_ad63e44c3c02_5 x = .yes ∧ x.performed check_ad63e44c3c02_5.office check_ad63e44c3c02_5.matter = .no :=
  missing_iff _ _
example : tests check_ad63e44c3c02_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第五条（节选）　市、县（区）人民政府市场监管部门负责本行政区域内制止餐饮浪费行为工作的行业管理。
直接负责事项
-/
def check_a359bb679691_5 : Rule := ⟨.direct, "市、县（区）人民政府市场监管部门", "本行政区域内制止餐饮浪费行为工作的行业管理"⟩
theorem rule_a359bb679691_5 (x : Record) :
    assess check_a359bb679691_5 x = .missing ↔
      x.inScope check_a359bb679691_5.office check_a359bb679691_5.matter = .yes ∧
      allocation check_a359bb679691_5 x = .yes ∧ x.performed check_a359bb679691_5.office check_a359bb679691_5.matter = .no :=
  missing_iff _ _
example : tests check_a359bb679691_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第四条（节选）　镇人民政府负责本行政区域的绿化工作。
直接负责事项
-/
def check_1f22c159645e_4 : Rule := ⟨.direct, "镇人民政府", "本行政区域的绿化工作"⟩
theorem rule_1f22c159645e_4 (x : Record) :
    assess check_1f22c159645e_4 x = .missing ↔
      x.inScope check_1f22c159645e_4.office check_1f22c159645e_4.matter = .yes ∧
      allocation check_1f22c159645e_4 x = .yes ∧ x.performed check_1f22c159645e_4.office check_1f22c159645e_4.matter = .no :=
  missing_iff _ _
example : tests check_1f22c159645e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第三条（节选）　市、埇桥区人民政府市场监督管理、生态环境、文化和旅游等有关部门、夹沟镇人民政府按照各自职责，做好夹沟香稻米保护和发展有关工作。
职责分工事项
-/
def check_5457261f9b26_3 : Rule := ⟨.allocated, "市、埇桥区人民政府市场监督管理、生态环境、文化和旅游等有关部门、夹沟镇人民政府", "做好夹沟香稻米保护和发展有关工作"⟩
theorem rule_5457261f9b26_3 (x : Record) :
    assess check_5457261f9b26_3 x = .missing ↔
      x.inScope check_5457261f9b26_3.office check_5457261f9b26_3.matter = .yes ∧
      allocation check_5457261f9b26_3 x = .yes ∧ x.performed check_5457261f9b26_3.office check_5457261f9b26_3.matter = .no :=
  missing_iff _ _
example : tests check_5457261f9b26_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第七条（节选）　市、县（区）人民政府退役军人事务部门负责淮海战役红色资源中烈士纪念设施的保护利用、监督以及烈士褒扬纪念等工作。
直接负责事项
-/
def check_194f2de6a466_7 : Rule := ⟨.direct, "市、县（区）人民政府退役军人事务部门", "淮海战役红色资源中烈士纪念设施的保护利用、监督以及烈士褒扬纪念等工作"⟩
theorem rule_194f2de6a466_7 (x : Record) :
    assess check_194f2de6a466_7 x = .missing ↔
      x.inScope check_194f2de6a466_7.office check_194f2de6a466_7.matter = .yes ∧
      allocation check_194f2de6a466_7 x = .yes ∧ x.performed check_194f2de6a466_7.office check_194f2de6a466_7.matter = .no :=
  missing_iff _ _
example : tests check_194f2de6a466_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第四条（节选）　市、砀山县人民政府农业农村部门负责砀山酥梨产业发展的统筹协调、指导、服务和监督管理等工作。
直接负责事项
-/
def check_e0b3d5aa808d_4 : Rule := ⟨.direct, "市、砀山县人民政府农业农村部门", "砀山酥梨产业发展的统筹协调、指导、服务和监督管理等工作"⟩
theorem rule_e0b3d5aa808d_4 (x : Record) :
    assess check_e0b3d5aa808d_4 x = .missing ↔
      x.inScope check_e0b3d5aa808d_4.office check_e0b3d5aa808d_4.matter = .yes ∧
      allocation check_e0b3d5aa808d_4 x = .yes ∧ x.performed check_e0b3d5aa808d_4.office check_e0b3d5aa808d_4.matter = .no :=
  missing_iff _ _
example : tests check_e0b3d5aa808d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第四条（节选）　市、县（区）人民政府国土资源行政主管部门负责本行政区域内采石场修复的监督管理工作。
直接负责事项
-/
def check_5c8d379578ef_4 : Rule := ⟨.direct, "市、县（区）人民政府国土资源行政主管部门", "本行政区域内采石场修复的监督管理工作"⟩
theorem rule_5c8d379578ef_4 (x : Record) :
    assess check_5c8d379578ef_4 x = .missing ↔
      x.inScope check_5c8d379578ef_4.office check_5c8d379578ef_4.matter = .yes ∧
      allocation check_5c8d379578ef_4 x = .yes ∧ x.performed check_5c8d379578ef_4.office check_5c8d379578ef_4.matter = .no :=
  missing_iff _ _
example : tests check_5c8d379578ef_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第三条（节选）　市、县（区）人民政府文化和旅游部门负责本行政区域内非物质文化遗产工作。
直接负责事项
-/
def check_84a1fb93c52a_3 : Rule := ⟨.direct, "市、县（区）人民政府文化和旅游部门", "本行政区域内非物质文化遗产工作"⟩
theorem rule_84a1fb93c52a_3 (x : Record) :
    assess check_84a1fb93c52a_3 x = .missing ↔
      x.inScope check_84a1fb93c52a_3.office check_84a1fb93c52a_3.matter = .yes ∧
      allocation check_84a1fb93c52a_3 x = .yes ∧ x.performed check_84a1fb93c52a_3.office check_84a1fb93c52a_3.matter = .no :=
  missing_iff _ _
example : tests check_84a1fb93c52a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第六条（节选）　市、县（区）人民政府水行政主管部门负责本行政区域内饮用水水资源的统一监督管理和饮用水水源地确定的具体工作。
直接负责事项
-/
def check_3287b0b949c7_6 : Rule := ⟨.direct, "市、县（区）人民政府水行政主管部门", "本行政区域内饮用水水资源的统一监督管理和饮用水水源地确定的具体工作"⟩
theorem rule_3287b0b949c7_6 (x : Record) :
    assess check_3287b0b949c7_6 x = .missing ↔
      x.inScope check_3287b0b949c7_6.office check_3287b0b949c7_6.matter = .yes ∧
      allocation check_3287b0b949c7_6 x = .yes ∧ x.performed check_3287b0b949c7_6.office check_3287b0b949c7_6.matter = .no :=
  missing_iff _ _
example : tests check_3287b0b949c7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
