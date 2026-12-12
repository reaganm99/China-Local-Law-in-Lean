import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第六条（节选）　生态环境主管部门负责东圳库区水环境保护的统一监督管理工作。
直接负责事项
-/
def check_e06f906e2bcf_6 : Rule := ⟨.direct, "生态环境主管部门", "东圳库区水环境保护的统一监督管理工作"⟩
theorem rule_e06f906e2bcf_6 (x : Record) :
    assess check_e06f906e2bcf_6 x = .missing ↔
      x.inScope check_e06f906e2bcf_6.office check_e06f906e2bcf_6.matter = .yes ∧
      allocation check_e06f906e2bcf_6 x = .yes ∧ x.performed check_e06f906e2bcf_6.office check_e06f906e2bcf_6.matter = .no :=
  missing_iff _ _
example : tests check_e06f906e2bcf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第三十八条（节选）　生态环境、水行政等主管部门和东圳水库管理机构应当按照各自职责建立动态巡查制度。
职责分工事项
-/
def check_e06f906e2bcf_38 : Rule := ⟨.allocated, "生态环境、水行政等主管部门和东圳水库管理机构", "建立动态巡查制度"⟩
theorem rule_e06f906e2bcf_38 (x : Record) :
    assess check_e06f906e2bcf_38 x = .missing ↔
      x.inScope check_e06f906e2bcf_38.office check_e06f906e2bcf_38.matter = .yes ∧
      allocation check_e06f906e2bcf_38 x = .yes ∧ x.performed check_e06f906e2bcf_38.office check_e06f906e2bcf_38.matter = .no :=
  missing_iff _ _
example : tests check_e06f906e2bcf_38 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第五条（节选）　教育、规划、住建、国土等有关部门按照各自职责，共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作。
职责分工事项
-/
def check_cd641ea89486_5 : Rule := ⟨.allocated, "教育、规划、住建、国土等有关部门", "共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作"⟩
theorem rule_cd641ea89486_5 (x : Record) :
    assess check_cd641ea89486_5 x = .missing ↔
      x.inScope check_cd641ea89486_5.office check_cd641ea89486_5.matter = .yes ∧
      allocation check_cd641ea89486_5 x = .yes ∧ x.performed check_cd641ea89486_5.office check_cd641ea89486_5.matter = .no :=
  missing_iff _ _
example : tests check_cd641ea89486_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第五十一条（节选）　常务委员会法制工作委员会负责备案规章的接收、登记、分送和存档等日常工作。
直接负责事项
-/
def check_2653133ec44d_51 : Rule := ⟨.direct, "常务委员会法制工作委员会", "备案规章的接收、登记、分送和存档等日常工作"⟩
theorem rule_2653133ec44d_51 (x : Record) :
    assess check_2653133ec44d_51 x = .missing ↔
      x.inScope check_2653133ec44d_51.office check_2653133ec44d_51.matter = .yes ∧
      allocation check_2653133ec44d_51 x = .yes ∧ x.performed check_2653133ec44d_51.office check_2653133ec44d_51.matter = .no :=
  missing_iff _ _
example : tests check_2653133ec44d_51 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《莆田市分级诊疗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783
原文节选
第四条（节选）　发展改革、民政、财政、人力资源和社会保障等部门应当在各自职责范围内，保障和促进分级诊疗工作。
职责分工事项
-/
def check_ead69f0e87cd_4 : Rule := ⟨.allocated, "发展改革、民政、财政、人力资源和社会保障等部门", "保障和促进分级诊疗工作"⟩
theorem rule_ead69f0e87cd_4 (x : Record) :
    assess check_ead69f0e87cd_4 x = .missing ↔
      x.inScope check_ead69f0e87cd_4.office check_ead69f0e87cd_4.matter = .yes ∧
      allocation check_ead69f0e87cd_4 x = .yes ∧ x.performed check_ead69f0e87cd_4.office check_ead69f0e87cd_4.matter = .no :=
  missing_iff _ _
example : tests check_ead69f0e87cd_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第六条（节选）　文化旅游主管部门负责文物保护的监督管理和非物质文化遗产的保护、保存工作。
直接负责事项
-/
def check_13d559671429_6 : Rule := ⟨.direct, "文化旅游主管部门", "文物保护的监督管理和非物质文化遗产的保护、保存工作"⟩
theorem rule_13d559671429_6 (x : Record) :
    assess check_13d559671429_6 x = .missing ↔
      x.inScope check_13d559671429_6.office check_13d559671429_6.matter = .yes ∧
      allocation check_13d559671429_6 x = .yes ∧ x.performed check_13d559671429_6.office check_13d559671429_6.matter = .no :=
  missing_iff _ _
example : tests check_13d559671429_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第六条（节选）　自然资源、农业农村、林业、海洋渔业等主管部门依照各自职责做好城市内河管理的相关工作。
职责分工事项
-/
def check_af721c0a1854_6 : Rule := ⟨.allocated, "自然资源、农业农村、林业、海洋渔业等主管部门", "做好城市内河管理的相关工作"⟩
theorem rule_af721c0a1854_6 (x : Record) :
    assess check_af721c0a1854_6 x = .missing ↔
      x.inScope check_af721c0a1854_6.office check_af721c0a1854_6.matter = .yes ∧
      allocation check_af721c0a1854_6 x = .yes ∧ x.performed check_af721c0a1854_6.office check_af721c0a1854_6.matter = .no :=
  missing_iff _ _
example : tests check_af721c0a1854_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第五条（节选）　自然资源主管部门负责山体保护范围内建设项目的规划管理和土地、矿产资源开发利用等行为的监督管理。
直接负责事项
-/
def check_d4e72af1d765_5 : Rule := ⟨.direct, "自然资源主管部门", "山体保护范围内建设项目的规划管理和土地、矿产资源开发利用等行为的监督管理"⟩
theorem rule_d4e72af1d765_5 (x : Record) :
    assess check_d4e72af1d765_5 x = .missing ↔
      x.inScope check_d4e72af1d765_5.office check_d4e72af1d765_5.matter = .yes ∧
      allocation check_d4e72af1d765_5 x = .yes ∧ x.performed check_d4e72af1d765_5.office check_d4e72af1d765_5.matter = .no :=
  missing_iff _ _
example : tests check_d4e72af1d765_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第五条（节选）　水行政主管部门负责流域水资源、河道保护、水利工程建设等监督管理工作。
直接负责事项
-/
def check_e0ba4add2a02_5 : Rule := ⟨.direct, "水行政主管部门", "流域水资源、河道保护、水利工程建设等监督管理工作"⟩
theorem rule_e0ba4add2a02_5 (x : Record) :
    assess check_e0ba4add2a02_5 x = .missing ↔
      x.inScope check_e0ba4add2a02_5.office check_e0ba4add2a02_5.matter = .yes ∧
      allocation check_e0ba4add2a02_5 x = .yes ∧ x.performed check_e0ba4add2a02_5.office check_e0ba4add2a02_5.matter = .no :=
  missing_iff _ _
example : tests check_e0ba4add2a02_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
