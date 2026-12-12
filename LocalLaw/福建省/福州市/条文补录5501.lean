import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第十三条（节选）　未取得建设用地规划许可证和建设用地批准书，擅自占用、改变中学、小学、幼儿园建设用地的，由市城乡规划主管部门和市国土资源主管部门依法予以处罚。
依法办理主体核对
-/
def check_1979440c2432_13 : Rule := ⟨"未取得建设用地规划许可证和建设用地批准书，擅自占用、改变中学、小学、幼儿园建设用地的，", "市城乡规划主管部门和市国土资源主管部门", .assigned, "予以处罚"⟩
theorem rule_1979440c2432_13 (e : Evidence) :
    review check_1979440c2432_13 e = .confirmed ↔ verified check_1979440c2432_13 e :=
  verified_iff check_1979440c2432_13 e
example : tests check_1979440c2432_13 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第二十八条（节选）　在勘查、开采、取用、经营温泉活动中，违反环境保护规定，污染或破坏环境的，由环境保护部门依法处理。
依法办理主体核对
-/
def check_dd06532b5e90_28 : Rule := ⟨"在勘查、开采、取用、经营温泉活动中，违反环境保护规定，污染或破坏环境的，", "环境保护部门", .assigned, "处理"⟩
theorem rule_dd06532b5e90_28 (e : Evidence) :
    review check_dd06532b5e90_28 e = .confirmed ↔ verified check_dd06532b5e90_28 e :=
  verified_iff check_dd06532b5e90_28 e
example : tests check_dd06532b5e90_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第十条（节选）　特许经营的，由市人民政府依法采取招标、拍卖等方式将一定范围和期限内城市供水的特许经营权授予符合条件的城市供水企业。
依法办理主体核对
-/
def check_d57f67a8d2c5_10 : Rule := ⟨"特许经营的，", "市人民政府", .assigned, "采取招标、拍卖等方式将一定范围和期限内城市供水的特许经营权授予符合条件的城市供水企业"⟩
theorem rule_d57f67a8d2c5_10 (e : Evidence) :
    review check_d57f67a8d2c5_10 e = .confirmed ↔ verified check_d57f67a8d2c5_10 e :=
  verified_iff check_d57f67a8d2c5_10 e
example : tests check_d57f67a8d2c5_10 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第二十六条（节选）　违反本办法第十二条第二款规定的，由批准机关依法收回被改作他用的公园绿化用地，并由使用单位补偿经济损失。
依法办理主体核对
-/
def check_db2744900f6b_26 : Rule := ⟨"违反本办法第十二条第二款规定的，", "批准机关", .assigned, "收回被改作他用的公园绿化用地，并由使用单位补偿经济损失"⟩
theorem rule_db2744900f6b_26 (e : Evidence) :
    review check_db2744900f6b_26 e = .confirmed ↔ verified check_db2744900f6b_26 e :=
  verified_iff check_db2744900f6b_26 e
example : tests check_db2744900f6b_26 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第二十九条（节选）　未经规划部门审批，擅自进行城市排水设施工程规划建设的，由规划管理部门依法处罚。
依法办理主体核对
-/
def check_148c18c0bd02_29 : Rule := ⟨"未经规划部门审批，擅自进行城市排水设施工程规划建设的，", "规划管理部门", .assigned, "处罚"⟩
theorem rule_148c18c0bd02_29 (e : Evidence) :
    review check_148c18c0bd02_29 e = .confirmed ↔ verified check_148c18c0bd02_29 e :=
  verified_iff check_148c18c0bd02_29 e
example : tests check_148c18c0bd02_29 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第三十七条（节选）　违反本办法规定，擅自在街道两侧和公共场地搭建临时建筑物、构筑物或者其他设施的，由市市容和环境卫生行政主管部门依法强制拆除。
依法办理主体核对
-/
def check_37220ab34002_37 : Rule := ⟨"违反本办法规定，擅自在街道两侧和公共场地搭建临时建筑物、构筑物或者其他设施的，", "市市容和环境卫生行政主管部门", .assigned, "强制拆除"⟩
theorem rule_37220ab34002_37 (e : Evidence) :
    review check_37220ab34002_37 e = .confirmed ↔ verified check_37220ab34002_37 e :=
  verified_iff check_37220ab34002_37 e
example : tests check_37220ab34002_37 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第十九条（节选）　违反有关森林、土地、保护野生动植物、森林防火、水土保持、殡葬管理等法律、法规规定的，由林业行政主管部门或相关部门依法处罚。
依法办理主体核对
-/
def check_f7de1b83eb1d_19 : Rule := ⟨"违反有关森林、土地、保护野生动植物、森林防火、水土保持、殡葬管理等法律、法规规定的，", "林业行政主管部门或相关部门", .assigned, "处罚"⟩
theorem rule_f7de1b83eb1d_19 (e : Evidence) :
    review check_f7de1b83eb1d_19 e = .confirmed ↔ verified check_f7de1b83eb1d_19 e :=
  verified_iff check_f7de1b83eb1d_19 e
example : tests check_f7de1b83eb1d_19 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第三十五条（节选）　轨道交通沿线设立控制保护区和特别保护区，具体范围由市人民政府依法划定。
依法办理主体核对
-/
def check_c1c8ed7b74ac_35 : Rule := ⟨"轨道交通沿线设立控制保护区和特别保护区，具体范围", "市人民政府", .assigned, "划定"⟩
theorem rule_c1c8ed7b74ac_35 (e : Evidence) :
    review check_c1c8ed7b74ac_35 e = .confirmed ↔ verified check_c1c8ed7b74ac_35 e :=
  verified_iff check_c1c8ed7b74ac_35 e
example : tests check_c1c8ed7b74ac_35 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第二十四条（节选）　违反本规定第十八条第二款规定，在文化生态保护区内改变与非物质文化遗产相互依存的自然景观和人居环境的，由文化、自然资源和规划、城乡建设等主管部门依法处理。
依法办理主体核对
-/
def check_f3a21e21da68_24 : Rule := ⟨"违反本规定第十八条第二款规定，在文化生态保护区内改变与非物质文化遗产相互依存的自然景观和人居环境的，", "文化、自然资源和规划、城乡建设等主管部门", .assigned, "处理"⟩
theorem rule_f3a21e21da68_24 (e : Evidence) :
    review check_f3a21e21da68_24 e = .confirmed ↔ verified check_f3a21e21da68_24 e :=
  verified_iff check_f3a21e21da68_24 e
example : tests check_f3a21e21da68_24 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
