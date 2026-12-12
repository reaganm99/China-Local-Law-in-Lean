import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第四条（节选）　市、区人民政府城市管理主管部门负责本辖区建筑物外立面的监督管理工作。
直接负责事项
-/
def check_7972b8d2b3c5_4 : Rule := ⟨.direct, "市、区人民政府城市管理主管部门", "本辖区建筑物外立面的监督管理工作"⟩
theorem rule_7972b8d2b3c5_4 (x : Record) :
    assess check_7972b8d2b3c5_4 x = .missing ↔
      x.inScope check_7972b8d2b3c5_4.office check_7972b8d2b3c5_4.matter = .yes ∧
      allocation check_7972b8d2b3c5_4 x = .yes ∧ x.performed check_7972b8d2b3c5_4.office check_7972b8d2b3c5_4.matter = .no :=
  missing_iff _ _
example : tests check_7972b8d2b3c5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第七条（节选）　市人民政府住房和城市更新、城市管理、林业和园林、文化和旅游、生态环境、水利和湖泊、财政等部门应当按照各自职责，依法开展城区滨江风貌管理相关工作。
职责分工事项
-/
def check_6fdaed2cfb66_7 : Rule := ⟨.allocated, "市人民政府住房和城市更新、城市管理、林业和园林、文化和旅游、生态环境、水利和湖泊、财政等部门", "依法开展城区滨江风貌管理相关工作"⟩
theorem rule_6fdaed2cfb66_7 (x : Record) :
    assess check_6fdaed2cfb66_7 x = .missing ↔
      x.inScope check_6fdaed2cfb66_7.office check_6fdaed2cfb66_7.matter = .yes ∧
      allocation check_6fdaed2cfb66_7 x = .yes ∧ x.performed check_6fdaed2cfb66_7.office check_6fdaed2cfb66_7.matter = .no :=
  missing_iff _ _
example : tests check_6fdaed2cfb66_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第五条（节选）　市、区人民政府城市园林绿化主管部门负责城区重点绿地保护工作。
直接负责事项
-/
def check_b0a44e93ee50_5 : Rule := ⟨.direct, "市、区人民政府城市园林绿化主管部门", "城区重点绿地保护工作"⟩
theorem rule_b0a44e93ee50_5 (x : Record) :
    assess check_b0a44e93ee50_5 x = .missing ↔
      x.inScope check_b0a44e93ee50_5.office check_b0a44e93ee50_5.matter = .yes ∧
      allocation check_b0a44e93ee50_5 x = .yes ∧ x.performed check_b0a44e93ee50_5.office check_b0a44e93ee50_5.matter = .no :=
  missing_iff _ _
example : tests check_b0a44e93ee50_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第六条（节选）　住房和城市更新主管部门负责市政基础设施工程、装饰装修工程等扬尘污染防治监督管理工作。
直接负责事项
-/
def check_31de57e66cc9_6 : Rule := ⟨.direct, "住房和城市更新主管部门", "市政基础设施工程、装饰装修工程等扬尘污染防治监督管理工作"⟩
theorem rule_31de57e66cc9_6 (x : Record) :
    assess check_31de57e66cc9_6 x = .missing ↔
      x.inScope check_31de57e66cc9_6.office check_31de57e66cc9_6.matter = .yes ∧
      allocation check_31de57e66cc9_6 x = .yes ∧ x.performed check_31de57e66cc9_6.office check_31de57e66cc9_6.matter = .no :=
  missing_iff _ _
example : tests check_31de57e66cc9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第五条（节选）　水行政主管部门负责流域水安全、水资源、生态流量、水土保持、水域岸线等的管理、保护与综合利用工作。
直接负责事项
-/
def check_5322ac292f95_5 : Rule := ⟨.direct, "水行政主管部门", "流域水安全、水资源、生态流量、水土保持、水域岸线等的管理、保护与综合利用工作"⟩
theorem rule_5322ac292f95_5 (x : Record) :
    assess check_5322ac292f95_5 x = .missing ↔
      x.inScope check_5322ac292f95_5.office check_5322ac292f95_5.matter = .yes ∧
      allocation check_5322ac292f95_5 x = .yes ∧ x.performed check_5322ac292f95_5.office check_5322ac292f95_5.matter = .no :=
  missing_iff _ _
example : tests check_5322ac292f95_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第五条（节选）　发展改革、财政、自然资源和规划、水利和湖泊、生态环境、交通运输、应急管理、城市管理、林业和园林、气象等部门应当根据各自职责做好海绵城市建设管理工作。
职责分工事项
-/
def check_1c53010df2f2_5 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、水利和湖泊、生态环境、交通运输、应急管理、城市管理、林业和园林、气象等部门", "做好海绵城市建设管理工作"⟩
theorem rule_1c53010df2f2_5 (x : Record) :
    assess check_1c53010df2f2_5 x = .missing ↔
      x.inScope check_1c53010df2f2_5.office check_1c53010df2f2_5.matter = .yes ∧
      allocation check_1c53010df2f2_5 x = .yes ∧ x.performed check_1c53010df2f2_5.office check_1c53010df2f2_5.matter = .no :=
  missing_iff _ _
example : tests check_1c53010df2f2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第七条（节选）　市人民政府水行政主管部门负责流域水资源保护和开发利用工作。
直接负责事项
-/
def check_97c124674c42_7 : Rule := ⟨.direct, "市人民政府水行政主管部门", "流域水资源保护和开发利用工作"⟩
theorem rule_97c124674c42_7 (x : Record) :
    assess check_97c124674c42_7 x = .missing ↔
      x.inScope check_97c124674c42_7.office check_97c124674c42_7.matter = .yes ∧
      allocation check_97c124674c42_7 x = .yes ∧ x.performed check_97c124674c42_7.office check_97c124674c42_7.matter = .no :=
  missing_iff _ _
example : tests check_97c124674c42_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
