import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第十二条（节选）　常务委员会举行会议的时候，召开全体会议和分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_9873515ea450_12 : Rule :=
  ⟨"常务委员会举行会议的时候，召开全体会议和分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_9873515ea450_12 (e : Evidence) :
    review check_9873515ea450_12 e = .recorded ↔ e.scope check_9873515ea450_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9873515ea450_12 e = .yes ∧ e.record check_9873515ea450_12.action = .yes ∧
      e.follows check_9873515ea450_12.basis check_9873515ea450_12.action = .yes :=
  recorded_iff check_9873515ea450_12 e
example : tests check_9873515ea450_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第三十二条（节选）　市人民代表大会审议地方性法规，按照《长春市制定地方性法规的规定》执行。
明示办理依据和办理记录
-/
def check_ba56b5dabdff_32 : Rule :=
  ⟨"市人民代表大会审议地方性法规，", .standard, "按照《长春市制定地方性法规的规定》", "执行"⟩
theorem rule_ba56b5dabdff_32 (e : Evidence) :
    review check_ba56b5dabdff_32 e = .recorded ↔ e.scope check_ba56b5dabdff_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ba56b5dabdff_32 e = .yes ∧ e.record check_ba56b5dabdff_32.action = .yes ∧
      e.follows check_ba56b5dabdff_32.basis check_ba56b5dabdff_32.action = .yes :=
  recorded_iff check_ba56b5dabdff_32 e
example : tests check_ba56b5dabdff_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第三条（节选）　伊通河城区段管理范围为城市规划区内的伊通河两岸堤防之间的水域、岛屿、滩地、行洪区，两岸堤防及护堤地（含园林景观地），具体管理范围由市人民政府依据城市总体规划确定。
明示办理依据和办理记录
-/
def check_e9fe6c53d35b_3 : Rule :=
  ⟨"伊通河城区段管理范围为城市规划区内的伊通河两岸堤防之间的水域、岛屿、滩地、行洪区，两岸堤防及护堤地（含园林景观地），具体管理范围由市人民政府", .standard, "依据城市总体规划", "确定"⟩
theorem rule_e9fe6c53d35b_3 (e : Evidence) :
    review check_e9fe6c53d35b_3 e = .recorded ↔ e.scope check_e9fe6c53d35b_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e9fe6c53d35b_3 e = .yes ∧ e.record check_e9fe6c53d35b_3.action = .yes ∧
      e.follows check_e9fe6c53d35b_3.basis check_e9fe6c53d35b_3.action = .yes :=
  recorded_iff check_e9fe6c53d35b_3 e
example : tests check_e9fe6c53d35b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第七条（节选）　市人民政府的农业、林业、畜牧、水利、渔业、农机、蔬菜等行政主管部门（以下统称农业技术推广行政部门），按照各自的职责，负责全市范围内的农业技术推广领导工作。
授权范围和办理记录
-/
def check_f2cfa542b52f_7 : Rule :=
  ⟨"市人民政府的农业、林业、畜牧、水利、渔业、农机、蔬菜等行政主管部门（以下统称农业技术推广行政部门），", .authorization, "按照各自的职责", "负责全市范围内的农业技术推广领导工作"⟩
theorem rule_f2cfa542b52f_7 (e : Evidence) :
    review check_f2cfa542b52f_7 e = .recorded ↔ e.scope check_f2cfa542b52f_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f2cfa542b52f_7 e = .yes ∧ e.record check_f2cfa542b52f_7.action = .yes ∧
      e.follows check_f2cfa542b52f_7.basis check_f2cfa542b52f_7.action = .yes :=
  recorded_iff check_f2cfa542b52f_7 e
example : tests check_f2cfa542b52f_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第四十五条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_3808b0159140_45 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_3808b0159140_45 (e : Evidence) :
    review check_3808b0159140_45 e = .recorded ↔ e.scope check_3808b0159140_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3808b0159140_45 e = .yes ∧ e.record check_3808b0159140_45.action = .yes ∧
      e.follows check_3808b0159140_45.basis check_3808b0159140_45.action = .yes :=
  recorded_iff check_3808b0159140_45 e
example : tests check_3808b0159140_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第三十九条（节选）　长春新区、中韩（长春）国际合作示范区、长春经济技术开发区、长春汽车经济技术开发区、长春净月高新技术产业开发区、长春莲花山生态旅游度假区管理委员会按照本条例规定，负责具体组织实施本辖区内房屋征收与补偿工作。
明示办理依据和办理记录
-/
def check_71d2fef7b361_39 : Rule :=
  ⟨"长春新区、中韩（长春）国际合作示范区、长春经济技术开发区、长春汽车经济技术开发区、长春净月高新技术产业开发区、长春莲花山生态旅游度假区管理委员会", .standard, "按照本条例规定", "负责具体组织实施本辖区内房屋征收与补偿工作"⟩
theorem rule_71d2fef7b361_39 (e : Evidence) :
    review check_71d2fef7b361_39 e = .recorded ↔ e.scope check_71d2fef7b361_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_71d2fef7b361_39 e = .yes ∧ e.record check_71d2fef7b361_39.action = .yes ∧
      e.follows check_71d2fef7b361_39.basis check_71d2fef7b361_39.action = .yes :=
  recorded_iff check_71d2fef7b361_39 e
example : tests check_71d2fef7b361_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第四十五条（节选）　社区综合服务设施的供暖、水电、燃气等费用按照当地居（村）民使用价格标准收取。
明示办理依据和办理记录
-/
def check_913c11d90d70_45 : Rule :=
  ⟨"社区综合服务设施的供暖、水电、燃气等费用", .standard, "按照当地居（村）民使用价格标准", "收取"⟩
theorem rule_913c11d90d70_45 (e : Evidence) :
    review check_913c11d90d70_45 e = .recorded ↔ e.scope check_913c11d90d70_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_913c11d90d70_45 e = .yes ∧ e.record check_913c11d90d70_45.action = .yes ∧
      e.follows check_913c11d90d70_45.basis check_913c11d90d70_45.action = .yes :=
  recorded_iff check_913c11d90d70_45 e
example : tests check_913c11d90d70_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第二十二条（节选）　市、县级人民政府农业、蔬菜行政主管部门根据当地实际情况制定永久基本农田内耕地地力分等定级办法并组织实施，对永久基本农田的耕地位置、利用类型和地力分等定级登记造册，建立健全档案资料。
所据情况和办理记录
-/
def check_ed6aa9107147_22 : Rule :=
  ⟨"市、县级人民政府农业、蔬菜行政主管部门", .circumstance, "根据当地实际情况", "制定永久基本农田内耕地地力分等定级办法并组织实施，对永久基本农田的耕地位置、利用类型和地力分等定级登记造册，建立健全档案资料"⟩
theorem rule_ed6aa9107147_22 (e : Evidence) :
    review check_ed6aa9107147_22 e = .recorded ↔ e.scope check_ed6aa9107147_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ed6aa9107147_22 e = .yes ∧ e.record check_ed6aa9107147_22.action = .yes ∧
      e.follows check_ed6aa9107147_22.basis check_ed6aa9107147_22.action = .yes :=
  recorded_iff check_ed6aa9107147_22 e
example : tests check_ed6aa9107147_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第二十一条（节选）　直接从江河、湖泊或者地下取用水资源的，按照批准的取水许可和取水计划执行。
明示办理依据和办理记录
-/
def check_3cc866b87cd9_21 : Rule :=
  ⟨"直接从江河、湖泊或者地下取用水资源的，", .standard, "按照批准的取水许可和取水计划", "执行"⟩
theorem rule_3cc866b87cd9_21 (e : Evidence) :
    review check_3cc866b87cd9_21 e = .recorded ↔ e.scope check_3cc866b87cd9_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3cc866b87cd9_21 e = .yes ∧ e.record check_3cc866b87cd9_21.action = .yes ∧
      e.follows check_3cc866b87cd9_21.basis check_3cc866b87cd9_21.action = .yes :=
  recorded_iff check_3cc866b87cd9_21 e
example : tests check_3cc866b87cd9_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
