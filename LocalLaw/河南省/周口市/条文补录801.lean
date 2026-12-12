import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第五条（节选）　市、县（市）、区人民政府卫生健康主管部门负责本行政区域内中医药服务管理工作。
直接负责事项
-/
def check_672dc4b1f792_5 : Rule := ⟨.direct, "市、县（市）、区人民政府卫生健康主管部门", "本行政区域内中医药服务管理工作"⟩
theorem rule_672dc4b1f792_5 (x : Record) :
    assess check_672dc4b1f792_5 x = .missing ↔
      x.inScope check_672dc4b1f792_5.office check_672dc4b1f792_5.matter = .yes ∧
      allocation check_672dc4b1f792_5 x = .yes ∧ x.performed check_672dc4b1f792_5.office check_672dc4b1f792_5.matter = .no :=
  missing_iff _ _
example : tests check_672dc4b1f792_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第五条（节选）　市、县（市、区）人民政府城市市容环境卫生行政主管部门负责行政区域内的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_36b59f62c8a6_5 : Rule := ⟨.direct, "市、县（市、区）人民政府城市市容环境卫生行政主管部门", "行政区域内的城市市容和环境卫生管理工作"⟩
theorem rule_36b59f62c8a6_5 (x : Record) :
    assess check_36b59f62c8a6_5 x = .missing ↔
      x.inScope check_36b59f62c8a6_5.office check_36b59f62c8a6_5.matter = .yes ∧
      allocation check_36b59f62c8a6_5 x = .yes ∧ x.performed check_36b59f62c8a6_5.office check_36b59f62c8a6_5.matter = .no :=
  missing_iff _ _
example : tests check_36b59f62c8a6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第五条（节选）　市城市绿化行政主管部门负责本市城市规划区的绿化工作。
直接负责事项
-/
def check_c638dae2c9b7_5 : Rule := ⟨.direct, "市城市绿化行政主管部门", "本市城市规划区的绿化工作"⟩
theorem rule_c638dae2c9b7_5 (x : Record) :
    assess check_c638dae2c9b7_5 x = .missing ↔
      x.inScope check_c638dae2c9b7_5.office check_c638dae2c9b7_5.matter = .yes ∧
      allocation check_c638dae2c9b7_5 x = .yes ∧ x.performed check_c638dae2c9b7_5.office check_c638dae2c9b7_5.matter = .no :=
  missing_iff _ _
example : tests check_c638dae2c9b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第三十条（节选）　市、县（市、区）住房城乡建设部门和其他有关部门应当按照各自职责，加强对楼（屋）顶扬尘污染防治的管理、监督和指导。
职责分工事项
-/
def check_d287388a737c_30 : Rule := ⟨.allocated, "市、县（市、区）住房城乡建设部门和其他有关部门", "加强对楼（屋）顶扬尘污染防治的管理、监督和指导"⟩
theorem rule_d287388a737c_30 (x : Record) :
    assess check_d287388a737c_30 x = .missing ↔
      x.inScope check_d287388a737c_30.office check_d287388a737c_30.matter = .yes ∧
      allocation check_d287388a737c_30 x = .yes ∧ x.performed check_d287388a737c_30.office check_d287388a737c_30.matter = .no :=
  missing_iff _ _
example : tests check_d287388a737c_30 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第五条（节选）　卫生健康部门负责本行政区域内老年人健康服务和医养结合工作。
直接负责事项
-/
def check_c46b76b7736f_5 : Rule := ⟨.direct, "卫生健康部门", "本行政区域内老年人健康服务和医养结合工作"⟩
theorem rule_c46b76b7736f_5 (x : Record) :
    assess check_c46b76b7736f_5 x = .missing ↔
      x.inScope check_c46b76b7736f_5.office check_c46b76b7736f_5.matter = .yes ∧
      allocation check_c46b76b7736f_5 x = .yes ∧ x.performed check_c46b76b7736f_5.office check_c46b76b7736f_5.matter = .no :=
  missing_iff _ _
example : tests check_c46b76b7736f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第六条（节选）　市、淮阳区人民政府林业、水利、环境保护、规划、国土资源、文化旅游等行政主管部门应当按照各自职责，共同做好淮阳龙湖保护工作。
职责分工事项
-/
def check_9205a9b4e796_6 : Rule := ⟨.allocated, "市、淮阳区人民政府林业、水利、环境保护、规划、国土资源、文化旅游等行政主管部门", "共同做好淮阳龙湖保护工作"⟩
theorem rule_9205a9b4e796_6 (x : Record) :
    assess check_9205a9b4e796_6 x = .missing ↔
      x.inScope check_9205a9b4e796_6.office check_9205a9b4e796_6.matter = .yes ∧
      allocation check_9205a9b4e796_6 x = .yes ∧ x.performed check_9205a9b4e796_6.office check_9205a9b4e796_6.matter = .no :=
  missing_iff _ _
example : tests check_9205a9b4e796_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第六条（节选）　发展改革、公安、财政、自然资源和规划、生态环境、城市管理、交通运输、水利、农业农村、文化和旅游、应急管理、市场监管等部门按照各自职责，协同做好港口和航道的相关工作。
职责分工事项
-/
def check_d8893af754f2_6 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源和规划、生态环境、城市管理、交通运输、水利、农业农村、文化和旅游、应急管理、市场监管等部门", "协同做好港口和航道的相关工作"⟩
theorem rule_d8893af754f2_6 (x : Record) :
    assess check_d8893af754f2_6 x = .missing ↔
      x.inScope check_d8893af754f2_6.office check_d8893af754f2_6.matter = .yes ∧
      allocation check_d8893af754f2_6 x = .yes ∧ x.performed check_d8893af754f2_6.office check_d8893af754f2_6.matter = .no :=
  missing_iff _ _
example : tests check_d8893af754f2_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第五条（节选）　发展改革、公安、财政、自然资源和规划、住房城乡建设、城市管理、农业农村、文化广电和旅游、应急管理等有关部门按照各自职责，做好贾鲁河流域相关工作。
职责分工事项
-/
def check_d6b620e80e3c_5 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源和规划、住房城乡建设、城市管理、农业农村、文化广电和旅游、应急管理等有关部门", "做好贾鲁河流域相关工作"⟩
theorem rule_d6b620e80e3c_5 (x : Record) :
    assess check_d6b620e80e3c_5 x = .missing ↔
      x.inScope check_d6b620e80e3c_5.office check_d6b620e80e3c_5.matter = .yes ∧
      allocation check_d6b620e80e3c_5 x = .yes ∧ x.performed check_d6b620e80e3c_5.office check_d6b620e80e3c_5.matter = .no :=
  missing_iff _ _
example : tests check_d6b620e80e3c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第七条（节选）　市、县人民政府发展改革、科技、工业和信息化、财政、人力资源和社会保障、自然资源和规划、生态环境、交通运输等部门应当按照各自职责做好与农高区发展促进的相关工作。
职责分工事项
-/
def check_35dabc10bc83_7 : Rule := ⟨.allocated, "市、县人民政府发展改革、科技、工业和信息化、财政、人力资源和社会保障、自然资源和规划、生态环境、交通运输等部门", "做好与农高区发展促进的相关工作"⟩
theorem rule_35dabc10bc83_7 (x : Record) :
    assess check_35dabc10bc83_7 x = .missing ↔
      x.inScope check_35dabc10bc83_7.office check_35dabc10bc83_7.matter = .yes ∧
      allocation check_35dabc10bc83_7 x = .yes ∧ x.performed check_35dabc10bc83_7.office check_35dabc10bc83_7.matter = .no :=
  missing_iff _ _
example : tests check_35dabc10bc83_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第三十五条（节选）　市人民政府有关部门和县人民政府、乡镇人民政府应当按照各自职责，为农高区内的集体经济组织依法经营管理农村集体资金、资产、资源提供管理监督、指导服务和权益维护等服务保障工作。
职责分工事项
-/
def check_35dabc10bc83_35 : Rule := ⟨.allocated, "市人民政府有关部门和县人民政府、乡镇人民政府", "为农高区内的集体经济组织依法经营管理农村集体资金、资产、资源提供管理监督、指导服务和权益维护等服务保障工作"⟩
theorem rule_35dabc10bc83_35 (x : Record) :
    assess check_35dabc10bc83_35 x = .missing ↔
      x.inScope check_35dabc10bc83_35.office check_35dabc10bc83_35.matter = .yes ∧
      allocation check_35dabc10bc83_35 x = .yes ∧ x.performed check_35dabc10bc83_35.office check_35dabc10bc83_35.matter = .no :=
  missing_iff _ _
example : tests check_35dabc10bc83_35 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
