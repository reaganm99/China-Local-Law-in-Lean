import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第六条（节选）　省人民政府林业主管部门负责三清山风景名胜区的监督管理工作。
直接负责事项
-/
def check_ecad950d4b36_6 : Rule := ⟨.direct, "省人民政府林业主管部门", "三清山风景名胜区的监督管理工作"⟩
theorem rule_ecad950d4b36_6 (x : Record) :
    assess check_ecad950d4b36_6 x = .missing ↔
      x.inScope check_ecad950d4b36_6.office check_ecad950d4b36_6.matter = .yes ∧
      allocation check_ecad950d4b36_6 x = .yes ∧ x.performed check_ecad950d4b36_6.office check_ecad950d4b36_6.matter = .no :=
  missing_iff _ _
example : tests check_ecad950d4b36_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第四条（节选）　县级以上人民政府管理专利工作的部门负责本行政区域内的专利创造、运用的促进以及专利保护、管理等工作。
直接负责事项
-/
def check_a0df11f840b3_4 : Rule := ⟨.direct, "县级以上人民政府管理专利工作的部门", "本行政区域内的专利创造、运用的促进以及专利保护、管理等工作"⟩
theorem rule_a0df11f840b3_4 (x : Record) :
    assess check_a0df11f840b3_4 x = .missing ↔
      x.inScope check_a0df11f840b3_4.office check_a0df11f840b3_4.matter = .yes ∧
      allocation check_a0df11f840b3_4 x = .yes ∧ x.performed check_a0df11f840b3_4.office check_a0df11f840b3_4.matter = .no :=
  missing_iff _ _
example : tests check_a0df11f840b3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第六条（节选）　省人民政府林业主管部门负责井冈山风景名胜区的监督管理工作。
直接负责事项
-/
def check_764ab554921e_6 : Rule := ⟨.direct, "省人民政府林业主管部门", "井冈山风景名胜区的监督管理工作"⟩
theorem rule_764ab554921e_6 (x : Record) :
    assess check_764ab554921e_6 x = .missing ↔
      x.inScope check_764ab554921e_6.office check_764ab554921e_6.matter = .yes ∧
      allocation check_764ab554921e_6 x = .yes ∧ x.performed check_764ab554921e_6.office check_764ab554921e_6.matter = .no :=
  missing_iff _ _
example : tests check_764ab554921e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第五条（节选）　县级以上人民政府发展改革、应急管理、住房和城乡建设、水利、公安、市场监督管理、生态环境等有关部门在各自职责范围内，做好交通建设工程质量与安全生产监督管理的相关工作。
职责分工事项
-/
def check_27bf1934bd0d_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、应急管理、住房和城乡建设、水利、公安、市场监督管理、生态环境等有关部门", "做好交通建设工程质量与安全生产监督管理的相关工作"⟩
theorem rule_27bf1934bd0d_5 (x : Record) :
    assess check_27bf1934bd0d_5 x = .missing ↔
      x.inScope check_27bf1934bd0d_5.office check_27bf1934bd0d_5.matter = .yes ∧
      allocation check_27bf1934bd0d_5 x = .yes ∧ x.performed check_27bf1934bd0d_5.office check_27bf1934bd0d_5.matter = .no :=
  missing_iff _ _
example : tests check_27bf1934bd0d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第三十七条（节选）　县级以上人民政府交通运输主管部门负责宣传、贯彻有关工程质量与安全生产的法律、法规；
直接负责事项
-/
def check_27bf1934bd0d_37 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "宣传、贯彻有关工程质量与安全生产的法律、法规"⟩
theorem rule_27bf1934bd0d_37 (x : Record) :
    assess check_27bf1934bd0d_37 x = .missing ↔
      x.inScope check_27bf1934bd0d_37.office check_27bf1934bd0d_37.matter = .yes ∧
      allocation check_27bf1934bd0d_37 x = .yes ∧ x.performed check_27bf1934bd0d_37.office check_27bf1934bd0d_37.matter = .no :=
  missing_iff _ _
example : tests check_27bf1934bd0d_37 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第六条（节选）　省、设区的市人民政府人力资源和社会保障主管部门负责本行政区域人力资源市场的统筹规划和综合管理工作。
直接负责事项
-/
def check_c2c209d22cd7_6 : Rule := ⟨.direct, "省、设区的市人民政府人力资源和社会保障主管部门", "本行政区域人力资源市场的统筹规划和综合管理工作"⟩
theorem rule_c2c209d22cd7_6 (x : Record) :
    assess check_c2c209d22cd7_6 x = .missing ↔
      x.inScope check_c2c209d22cd7_6.office check_c2c209d22cd7_6.matter = .yes ∧
      allocation check_c2c209d22cd7_6 x = .yes ∧ x.performed check_c2c209d22cd7_6.office check_c2c209d22cd7_6.matter = .no :=
  missing_iff _ _
example : tests check_c2c209d22cd7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第六条（节选）　县级以上人民政府人力资源和社会保障主管部门负责指导、协调、监督、检查工资集体合同的签订和履行。
直接负责事项
-/
def check_835ef11d152a_6 : Rule := ⟨.direct, "县级以上人民政府人力资源和社会保障主管部门", "指导、协调、监督、检查工资集体合同的签订和履行"⟩
theorem rule_835ef11d152a_6 (x : Record) :
    assess check_835ef11d152a_6 x = .missing ↔
      x.inScope check_835ef11d152a_6.office check_835ef11d152a_6.matter = .yes ∧
      allocation check_835ef11d152a_6 x = .yes ∧ x.performed check_835ef11d152a_6.office check_835ef11d152a_6.matter = .no :=
  missing_iff _ _
example : tests check_835ef11d152a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第五条（节选）　县级以上人民政府工业和信息化主管部门负责组织协调本行政区域内企业权益保护工作。
直接负责事项
-/
def check_0b1dfaaef8bd_5 : Rule := ⟨.direct, "县级以上人民政府工业和信息化主管部门", "组织协调本行政区域内企业权益保护工作"⟩
theorem rule_0b1dfaaef8bd_5 (x : Record) :
    assess check_0b1dfaaef8bd_5 x = .missing ↔
      x.inScope check_0b1dfaaef8bd_5.office check_0b1dfaaef8bd_5.matter = .yes ∧
      allocation check_0b1dfaaef8bd_5 x = .yes ∧ x.performed check_0b1dfaaef8bd_5.office check_0b1dfaaef8bd_5.matter = .no :=
  missing_iff _ _
example : tests check_0b1dfaaef8bd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第七条（节选）　设区的市、县（市、区）人民政府住房和城乡建设主管部门负责本行政区域内传统村落的保护和监督管理工作。
直接负责事项
-/
def check_ec49ceb88006_7 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府住房和城乡建设主管部门", "本行政区域内传统村落的保护和监督管理工作"⟩
theorem rule_ec49ceb88006_7 (x : Record) :
    assess check_ec49ceb88006_7 x = .missing ↔
      x.inScope check_ec49ceb88006_7.office check_ec49ceb88006_7.matter = .yes ∧
      allocation check_ec49ceb88006_7 x = .yes ∧ x.performed check_ec49ceb88006_7.office check_ec49ceb88006_7.matter = .no :=
  missing_iff _ _
example : tests check_ec49ceb88006_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第七条（节选）　其他有关部门和行业管理部门应当在各自的职责范围内，做好有关保护性矿种的管理工作。
职责分工事项
-/
def check_8c0f1066c9fe_7 : Rule := ⟨.allocated, "其他有关部门和行业管理部门", "做好有关保护性矿种的管理工作"⟩
theorem rule_8c0f1066c9fe_7 (x : Record) :
    assess check_8c0f1066c9fe_7 x = .missing ↔
      x.inScope check_8c0f1066c9fe_7.office check_8c0f1066c9fe_7.matter = .yes ∧
      allocation check_8c0f1066c9fe_7 x = .yes ∧ x.performed check_8c0f1066c9fe_7.office check_8c0f1066c9fe_7.matter = .no :=
  missing_iff _ _
example : tests check_8c0f1066c9fe_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第六条（节选）　绿化委员会办公室负责日常具体工作。
直接负责事项
-/
def check_2928b3afe208_6 : Rule := ⟨.direct, "绿化委员会办公室", "日常具体工作"⟩
theorem rule_2928b3afe208_6 (x : Record) :
    assess check_2928b3afe208_6 x = .missing ↔
      x.inScope check_2928b3afe208_6.office check_2928b3afe208_6.matter = .yes ∧
      allocation check_2928b3afe208_6 x = .yes ∧ x.performed check_2928b3afe208_6.office check_2928b3afe208_6.matter = .no :=
  missing_iff _ _
example : tests check_2928b3afe208_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第六条（节选）　发展改革、市场监督管理、公安、交通运输等部门应当按照各自职责，做好与农业机械有关的管理工作。
职责分工事项
-/
def check_da1a1e9ed21e_6 : Rule := ⟨.allocated, "发展改革、市场监督管理、公安、交通运输等部门", "做好与农业机械有关的管理工作"⟩
theorem rule_da1a1e9ed21e_6 (x : Record) :
    assess check_da1a1e9ed21e_6 x = .missing ↔
      x.inScope check_da1a1e9ed21e_6.office check_da1a1e9ed21e_6.matter = .yes ∧
      allocation check_da1a1e9ed21e_6 x = .yes ∧ x.performed check_da1a1e9ed21e_6.office check_da1a1e9ed21e_6.matter = .no :=
  missing_iff _ _
example : tests check_da1a1e9ed21e_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内农民专业合作社建设和发展的指导、扶持和服务工作。
直接负责事项
-/
def check_b3e0c991adfe_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内农民专业合作社建设和发展的指导、扶持和服务工作"⟩
theorem rule_b3e0c991adfe_5 (x : Record) :
    assess check_b3e0c991adfe_5 x = .missing ↔
      x.inScope check_b3e0c991adfe_5.office check_b3e0c991adfe_5.matter = .yes ∧
      allocation check_b3e0c991adfe_5 x = .yes ∧ x.performed check_b3e0c991adfe_5.office check_b3e0c991adfe_5.matter = .no :=
  missing_iff _ _
example : tests check_b3e0c991adfe_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内农田水利的管理和监督工作。
直接负责事项
-/
def check_be3134af0827_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内农田水利的管理和监督工作"⟩
theorem rule_be3134af0827_5 (x : Record) :
    assess check_be3134af0827_5 x = .missing ↔
      x.inScope check_be3134af0827_5.office check_be3134af0827_5.matter = .yes ∧
      allocation check_be3134af0827_5 x = .yes ∧ x.performed check_be3134af0827_5.office check_be3134af0827_5.matter = .no :=
  missing_iff _ _
example : tests check_be3134af0827_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第七条（节选）　公安、工商、教育、文化、价格等部门应当在各自的职责范围内，依法做好相关监督管理工作。
职责分工事项
-/
def check_246ea1019564_7 : Rule := ⟨.allocated, "公安、工商、教育、文化、价格等部门", "依法做好相关监督管理工作"⟩
theorem rule_246ea1019564_7 (x : Record) :
    assess check_246ea1019564_7 x = .missing ↔
      x.inScope check_246ea1019564_7.office check_246ea1019564_7.matter = .yes ∧
      allocation check_246ea1019564_7 x = .yes ∧ x.performed check_246ea1019564_7.office check_246ea1019564_7.matter = .no :=
  missing_iff _ _
example : tests check_246ea1019564_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第四条（节选）　省人民政府人力资源和社会保障主管部门负责组织、指导和协调全省劳动保障监察工作。
直接负责事项
-/
def check_03cd4416a7de_4 : Rule := ⟨.direct, "省人民政府人力资源和社会保障主管部门", "组织、指导和协调全省劳动保障监察工作"⟩
theorem rule_03cd4416a7de_4 (x : Record) :
    assess check_03cd4416a7de_4 x = .missing ↔
      x.inScope check_03cd4416a7de_4.office check_03cd4416a7de_4.matter = .yes ∧
      allocation check_03cd4416a7de_4 x = .yes ∧ x.performed check_03cd4416a7de_4.office check_03cd4416a7de_4.matter = .no :=
  missing_iff _ _
example : tests check_03cd4416a7de_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第十条（节选）　设区的市、县（市、区）医疗纠纷人民调解委员会负责本行政区域内医疗纠纷的人民调解工作。
直接负责事项
-/
def check_6bc161365c4e_10 : Rule := ⟨.direct, "设区的市、县（市、区）医疗纠纷人民调解委员会", "本行政区域内医疗纠纷的人民调解工作"⟩
theorem rule_6bc161365c4e_10 (x : Record) :
    assess check_6bc161365c4e_10 x = .missing ↔
      x.inScope check_6bc161365c4e_10.office check_6bc161365c4e_10.matter = .yes ∧
      allocation check_6bc161365c4e_10 x = .yes ∧ x.performed check_6bc161365c4e_10.office check_6bc161365c4e_10.matter = .no :=
  missing_iff _ _
example : tests check_6bc161365c4e_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第七条（节选）　各级公安、司法机关以及市场监督管理等部门应当按照各自职责，做好反窃电相关工作。
职责分工事项
-/
def check_d0bce740ef96_7 : Rule := ⟨.allocated, "各级公安、司法机关以及市场监督管理等部门", "做好反窃电相关工作"⟩
theorem rule_d0bce740ef96_7 (x : Record) :
    assess check_d0bce740ef96_7 x = .missing ↔
      x.inScope check_d0bce740ef96_7.office check_d0bce740ef96_7.matter = .yes ∧
      allocation check_d0bce740ef96_7 x = .yes ∧ x.performed check_d0bce740ef96_7.office check_d0bce740ef96_7.matter = .no :=
  missing_iff _ _
example : tests check_d0bce740ef96_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第五条（节选）　县级以上人民政府地质灾害防治主管部门负责本行政区域内地质灾害防治的组织、协调、指导、监督。
直接负责事项
-/
def check_7ae6630cecfb_5 : Rule := ⟨.direct, "县级以上人民政府地质灾害防治主管部门", "本行政区域内地质灾害防治的组织、协调、指导、监督"⟩
theorem rule_7ae6630cecfb_5 (x : Record) :
    assess check_7ae6630cecfb_5 x = .missing ↔
      x.inScope check_7ae6630cecfb_5.office check_7ae6630cecfb_5.matter = .yes ∧
      allocation check_7ae6630cecfb_5 x = .yes ∧ x.performed check_7ae6630cecfb_5.office check_7ae6630cecfb_5.matter = .no :=
  missing_iff _ _
example : tests check_7ae6630cecfb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第四十一条（节选）　乡镇人民政府、街道办事处和村（居）民委员会应当按照各自职责，做好地质灾害避让搬迁安置方案的具体落实工作。
职责分工事项
-/
def check_7ae6630cecfb_41 : Rule := ⟨.allocated, "乡镇人民政府、街道办事处和村（居）民委员会", "做好地质灾害避让搬迁安置方案的具体落实工作"⟩
theorem rule_7ae6630cecfb_41 (x : Record) :
    assess check_7ae6630cecfb_41 x = .missing ↔
      x.inScope check_7ae6630cecfb_41.office check_7ae6630cecfb_41.matter = .yes ∧
      allocation check_7ae6630cecfb_41 x = .yes ∧ x.performed check_7ae6630cecfb_41.office check_7ae6630cecfb_41.matter = .no :=
  missing_iff _ _
example : tests check_7ae6630cecfb_41 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第十二条（节选）　城市人民政府负责组织编制城市总体规划。
直接负责事项
-/
def check_e1b3cf9d3cad_12 : Rule := ⟨.direct, "城市人民政府", "组织编制城市总体规划"⟩
theorem rule_e1b3cf9d3cad_12 (x : Record) :
    assess check_e1b3cf9d3cad_12 x = .missing ↔
      x.inScope check_e1b3cf9d3cad_12.office check_e1b3cf9d3cad_12.matter = .yes ∧
      allocation check_e1b3cf9d3cad_12 x = .yes ∧ x.performed check_e1b3cf9d3cad_12.office check_e1b3cf9d3cad_12.matter = .no :=
  missing_iff _ _
example : tests check_e1b3cf9d3cad_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第四条（节选）　县级以上人民政府房产主管部门负责管理本行政区域内的房地产开发、房屋产权产籍、房屋质量管理和竣工验收、城市房屋拆迁、房地产开发企业资质等级审批等管理工作。
直接负责事项
-/
def check_8f8537c30b88_4 : Rule := ⟨.direct, "县级以上人民政府房产主管部门", "管理本行政区域内的房地产开发、房屋产权产籍、房屋质量管理和竣工验收、城市房屋拆迁、房地产开发企业资质等级审批等管理工作"⟩
theorem rule_8f8537c30b88_4 (x : Record) :
    assess check_8f8537c30b88_4 x = .missing ↔
      x.inScope check_8f8537c30b88_4.office check_8f8537c30b88_4.matter = .yes ∧
      allocation check_8f8537c30b88_4 x = .yes ∧ x.performed check_8f8537c30b88_4.office check_8f8537c30b88_4.matter = .no :=
  missing_iff _ _
example : tests check_8f8537c30b88_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第五条（节选）　住房和城乡建设主管部门负责房屋建筑工地、市政基础设施建设工地扬尘的监督管理。
直接负责事项
-/
def check_22c0a992b1de_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋建筑工地、市政基础设施建设工地扬尘的监督管理"⟩
theorem rule_22c0a992b1de_5 (x : Record) :
    assess check_22c0a992b1de_5 x = .missing ↔
      x.inScope check_22c0a992b1de_5.office check_22c0a992b1de_5.matter = .yes ∧
      allocation check_22c0a992b1de_5 x = .yes ∧ x.performed check_22c0a992b1de_5.office check_22c0a992b1de_5.matter = .no :=
  missing_iff _ _
example : tests check_22c0a992b1de_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第七条（节选）　县级人民政府农业技术推广行政部门负责乡（镇）农业技术推广机构的人员编制和人事管理以及业务工作指导。
直接负责事项
-/
def check_87477599c5d5_7 : Rule := ⟨.direct, "县级人民政府农业技术推广行政部门", "乡（镇）农业技术推广机构的人员编制和人事管理以及业务工作指导"⟩
theorem rule_87477599c5d5_7 (x : Record) :
    assess check_87477599c5d5_7 x = .missing ↔
      x.inScope check_87477599c5d5_7.office check_87477599c5d5_7.matter = .yes ∧
      allocation check_87477599c5d5_7 x = .yes ∧ x.performed check_87477599c5d5_7.office check_87477599c5d5_7.matter = .no :=
  missing_iff _ _
example : tests check_87477599c5d5_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第五条（节选）　乡（镇）人民政府负责本行政区域内农村土地承包经营及承包经营合同管理的日常工作。
直接负责事项
-/
def check_e091b4510f99_5 : Rule := ⟨.direct, "乡（镇）人民政府", "本行政区域内农村土地承包经营及承包经营合同管理的日常工作"⟩
theorem rule_e091b4510f99_5 (x : Record) :
    assess check_e091b4510f99_5 x = .missing ↔
      x.inScope check_e091b4510f99_5.office check_e091b4510f99_5.matter = .yes ∧
      allocation check_e091b4510f99_5 x = .yes ∧ x.performed check_e091b4510f99_5.office check_e091b4510f99_5.matter = .no :=
  missing_iff _ _
example : tests check_e091b4510f99_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第四条（节选）　县级以上人民政府自然资源、农业农村主管部门按照各自职责做好本行政区域内耕地质量的保护工作。
职责分工事项
-/
def check_a99591739121_4 : Rule := ⟨.allocated, "县级以上人民政府自然资源、农业农村主管部门", "做好本行政区域内耕地质量的保护工作"⟩
theorem rule_a99591739121_4 (x : Record) :
    assess check_a99591739121_4 x = .missing ↔
      x.inScope check_a99591739121_4.office check_a99591739121_4.matter = .yes ∧
      allocation check_a99591739121_4 x = .yes ∧ x.performed check_a99591739121_4.office check_a99591739121_4.matter = .no :=
  missing_iff _ _
example : tests check_a99591739121_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第十五条（节选）　有产科的医疗、保健机构负责新生儿疾病筛查的取样和送检工作；
直接负责事项
-/
def check_930992925cd6_15 : Rule := ⟨.direct, "有产科的医疗、保健机构", "新生儿疾病筛查的取样和送检工作"⟩
theorem rule_930992925cd6_15 (x : Record) :
    assess check_930992925cd6_15 x = .missing ↔
      x.inScope check_930992925cd6_15.office check_930992925cd6_15.matter = .yes ∧
      allocation check_930992925cd6_15 x = .yes ∧ x.performed check_930992925cd6_15.office check_930992925cd6_15.matter = .no :=
  missing_iff _ _
example : tests check_930992925cd6_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、财政、农业农村、林业、自然资源、生态环境、交通运输、住房和城乡建设、气象等部门按照各自职责，依法做好水土流失预防和治理的有关工作。
职责分工事项
-/
def check_9635c3aa9001_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、工业和信息化、财政、农业农村、林业、自然资源、生态环境、交通运输、住房和城乡建设、气象等部门", "依法做好水土流失预防和治理的有关工作"⟩
theorem rule_9635c3aa9001_5 (x : Record) :
    assess check_9635c3aa9001_5 x = .missing ↔
      x.inScope check_9635c3aa9001_5.office check_9635c3aa9001_5.matter = .yes ∧
      allocation check_9635c3aa9001_5 x = .yes ∧ x.performed check_9635c3aa9001_5.office check_9635c3aa9001_5.matter = .no :=
  missing_iff _ _
example : tests check_9635c3aa9001_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第六条（节选）　省煤矿安全监察机构负责全省煤矿安全监察工作。
直接负责事项
-/
def check_837e4969f6ce_6 : Rule := ⟨.direct, "省煤矿安全监察机构", "全省煤矿安全监察工作"⟩
theorem rule_837e4969f6ce_6 (x : Record) :
    assess check_837e4969f6ce_6 x = .missing ↔
      x.inScope check_837e4969f6ce_6.office check_837e4969f6ce_6.matter = .yes ∧
      allocation check_837e4969f6ce_6 x = .yes ∧ x.performed check_837e4969f6ce_6.office check_837e4969f6ce_6.matter = .no :=
  missing_iff _ _
example : tests check_837e4969f6ce_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第六条（节选）　县级以上人民政府科技、财政、统计、市场监督管理、生态环境等部门在各自的职责范围内做好相关节能监督管理工作。
职责分工事项
-/
def check_c18e0e5a40f5_6 : Rule := ⟨.allocated, "县级以上人民政府科技、财政、统计、市场监督管理、生态环境等部门", "做好相关节能监督管理工作"⟩
theorem rule_c18e0e5a40f5_6 (x : Record) :
    assess check_c18e0e5a40f5_6 x = .missing ↔
      x.inScope check_c18e0e5a40f5_6.office check_c18e0e5a40f5_6.matter = .yes ∧
      allocation check_c18e0e5a40f5_6 x = .yes ∧ x.performed check_c18e0e5a40f5_6.office check_c18e0e5a40f5_6.matter = .no :=
  missing_iff _ _
example : tests check_c18e0e5a40f5_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第四条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_618dfc6ecd17_4 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_618dfc6ecd17_4 (x : Record) :
    assess check_618dfc6ecd17_4 x = .missing ↔
      x.inScope check_618dfc6ecd17_4.office check_618dfc6ecd17_4.matter = .yes ∧
      allocation check_618dfc6ecd17_4 x = .yes ∧ x.performed check_618dfc6ecd17_4.office check_618dfc6ecd17_4.matter = .no :=
  missing_iff _ _
example : tests check_618dfc6ecd17_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内家畜屠宰活动的监督管理。
直接负责事项
-/
def check_8049c53ef6ec_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内家畜屠宰活动的监督管理"⟩
theorem rule_8049c53ef6ec_5 (x : Record) :
    assess check_8049c53ef6ec_5 x = .missing ↔
      x.inScope check_8049c53ef6ec_5.office check_8049c53ef6ec_5.matter = .yes ∧
      allocation check_8049c53ef6ec_5 x = .yes ∧ x.performed check_8049c53ef6ec_5.office check_8049c53ef6ec_5.matter = .no :=
  missing_iff _ _
example : tests check_8049c53ef6ec_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第五条（节选）　有关部门和乡(镇)人民政府应当在各自职责范围内做好少数民族工作。
职责分工事项
-/
def check_6cb481994a2c_5 : Rule := ⟨.allocated, "有关部门和乡(镇)人民政府", "做好少数民族工作"⟩
theorem rule_6cb481994a2c_5 (x : Record) :
    assess check_6cb481994a2c_5 x = .missing ↔
      x.inScope check_6cb481994a2c_5.office check_6cb481994a2c_5.matter = .yes ∧
      allocation check_6cb481994a2c_5 x = .yes ∧ x.performed check_6cb481994a2c_5.office check_6cb481994a2c_5.matter = .no :=
  missing_iff _ _
example : tests check_6cb481994a2c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第七条（节选）　发展改革、财政、工业和信息化、住房和城乡建设、交通运输、商务、农业农村、教育、市场监督管理、税务、统计、审计等部门按照各自的职责分工，共同做好促进就业工作。
职责分工事项
-/
def check_57e3d3b5b0ff_7 : Rule := ⟨.allocated, "发展改革、财政、工业和信息化、住房和城乡建设、交通运输、商务、农业农村、教育、市场监督管理、税务、统计、审计等部门", "共同做好促进就业工作"⟩
theorem rule_57e3d3b5b0ff_7 (x : Record) :
    assess check_57e3d3b5b0ff_7 x = .missing ↔
      x.inScope check_57e3d3b5b0ff_7.office check_57e3d3b5b0ff_7.matter = .yes ∧
      allocation check_57e3d3b5b0ff_7 x = .yes ∧ x.performed check_57e3d3b5b0ff_7.office check_57e3d3b5b0ff_7.matter = .no :=
  missing_iff _ _
example : tests check_57e3d3b5b0ff_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第七条（节选）　各级人民政府负责山林权属争议的调处。
直接负责事项
-/
def check_a044e6e804ab_7 : Rule := ⟨.direct, "各级人民政府", "山林权属争议的调处"⟩
theorem rule_a044e6e804ab_7 (x : Record) :
    assess check_a044e6e804ab_7 x = .missing ↔
      x.inScope check_a044e6e804ab_7.office check_a044e6e804ab_7.matter = .yes ∧
      allocation check_a044e6e804ab_7 x = .yes ∧ x.performed check_a044e6e804ab_7.office check_a044e6e804ab_7.matter = .no :=
  missing_iff _ _
example : tests check_a044e6e804ab_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第二十七条（节选）　广播电视行政部门负责监督管理、审查广播电视节目的内容和质量。
直接负责事项
-/
def check_3c7c0a43d31e_27 : Rule := ⟨.direct, "广播电视行政部门", "监督管理、审查广播电视节目的内容和质量"⟩
theorem rule_3c7c0a43d31e_27 (x : Record) :
    assess check_3c7c0a43d31e_27 x = .missing ↔
      x.inScope check_3c7c0a43d31e_27.office check_3c7c0a43d31e_27.matter = .yes ∧
      allocation check_3c7c0a43d31e_27 x = .yes ∧ x.performed check_3c7c0a43d31e_27.office check_3c7c0a43d31e_27.matter = .no :=
  missing_iff _ _
example : tests check_3c7c0a43d31e_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第三十三条（节选）　广播电视行政部门负责指导、监管广播电视广告播放。
直接负责事项
-/
def check_3c7c0a43d31e_33 : Rule := ⟨.direct, "广播电视行政部门", "指导、监管广播电视广告播放"⟩
theorem rule_3c7c0a43d31e_33 (x : Record) :
    assess check_3c7c0a43d31e_33 x = .missing ↔
      x.inScope check_3c7c0a43d31e_33.office check_3c7c0a43d31e_33.matter = .yes ∧
      allocation check_3c7c0a43d31e_33 x = .yes ∧ x.performed check_3c7c0a43d31e_33.office check_3c7c0a43d31e_33.matter = .no :=
  missing_iff _ _
example : tests check_3c7c0a43d31e_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第二十五条（节选）　县级以上人民政府民政、财政、审计部门及其派出机构应当按照各自职责加强对家庭优待金统筹工作的管理、审计和监督。
职责分工事项
-/
def check_b1f4b07838ae_25 : Rule := ⟨.allocated, "县级以上人民政府民政、财政、审计部门及其派出机构", "加强对家庭优待金统筹工作的管理、审计和监督"⟩
theorem rule_b1f4b07838ae_25 (x : Record) :
    assess check_b1f4b07838ae_25 x = .missing ↔
      x.inScope check_b1f4b07838ae_25.office check_b1f4b07838ae_25.matter = .yes ∧
      allocation check_b1f4b07838ae_25 x = .yes ∧ x.performed check_b1f4b07838ae_25.office check_b1f4b07838ae_25.matter = .no :=
  missing_iff _ _
example : tests check_b1f4b07838ae_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第七条（节选）　设区的市、县（市、区）人民政府其他相关部门按照各自职责承担征收土地有关工作。
职责分工事项
-/
def check_d6a105acbdd2_7 : Rule := ⟨.allocated, "设区的市、县（市、区）人民政府其他相关部门", "承担征收土地有关工作"⟩
theorem rule_d6a105acbdd2_7 (x : Record) :
    assess check_d6a105acbdd2_7 x = .missing ↔
      x.inScope check_d6a105acbdd2_7.office check_d6a105acbdd2_7.matter = .yes ∧
      allocation check_d6a105acbdd2_7 x = .yes ∧ x.performed check_d6a105acbdd2_7.office check_d6a105acbdd2_7.matter = .no :=
  missing_iff _ _
example : tests check_d6a105acbdd2_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第九条（节选）　工商、规划行政管理部门负责监督实施户外广告设施设置规划。
直接负责事项
-/
def check_c1007b3c4dc5_9 : Rule := ⟨.direct, "工商、规划行政管理部门", "监督实施户外广告设施设置规划"⟩
theorem rule_c1007b3c4dc5_9 (x : Record) :
    assess check_c1007b3c4dc5_9 x = .missing ↔
      x.inScope check_c1007b3c4dc5_9.office check_c1007b3c4dc5_9.matter = .yes ∧
      allocation check_c1007b3c4dc5_9 x = .yes ∧ x.performed check_c1007b3c4dc5_9.office check_c1007b3c4dc5_9.matter = .no :=
  missing_iff _ _
example : tests check_c1007b3c4dc5_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第七条（节选）　各级科学技术主管部门负责技术市场的监督管理工作。
直接负责事项
-/
def check_36dcc2842532_7 : Rule := ⟨.direct, "各级科学技术主管部门", "技术市场的监督管理工作"⟩
theorem rule_36dcc2842532_7 (x : Record) :
    assess check_36dcc2842532_7 x = .missing ↔
      x.inScope check_36dcc2842532_7.office check_36dcc2842532_7.matter = .yes ∧
      allocation check_36dcc2842532_7 x = .yes ∧ x.performed check_36dcc2842532_7.office check_36dcc2842532_7.matter = .no :=
  missing_iff _ _
example : tests check_36dcc2842532_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第五条（节选）　省人民政府工业和信息化主管部门负责统筹推进大数据产业发展、工业数字化、工业和信息化领域数据安全管理等工作。
直接负责事项
-/
def check_bd71bb2d39e5_5 : Rule := ⟨.direct, "省人民政府工业和信息化主管部门", "统筹推进大数据产业发展、工业数字化、工业和信息化领域数据安全管理等工作"⟩
theorem rule_bd71bb2d39e5_5 (x : Record) :
    assess check_bd71bb2d39e5_5 x = .missing ↔
      x.inScope check_bd71bb2d39e5_5.office check_bd71bb2d39e5_5.matter = .yes ∧
      allocation check_bd71bb2d39e5_5 x = .yes ∧ x.performed check_bd71bb2d39e5_5.office check_bd71bb2d39e5_5.matter = .no :=
  missing_iff _ _
example : tests check_bd71bb2d39e5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第二十三条（节选）　县级以上人民政府数据主管部门负责审查和统筹本级非公共数据采购需求。
直接负责事项
-/
def check_bd71bb2d39e5_23 : Rule := ⟨.direct, "县级以上人民政府数据主管部门", "审查和统筹本级非公共数据采购需求"⟩
theorem rule_bd71bb2d39e5_23 (x : Record) :
    assess check_bd71bb2d39e5_23 x = .missing ↔
      x.inScope check_bd71bb2d39e5_23.office check_bd71bb2d39e5_23.matter = .yes ∧
      allocation check_bd71bb2d39e5_23 x = .yes ∧ x.performed check_bd71bb2d39e5_23.office check_bd71bb2d39e5_23.matter = .no :=
  missing_iff _ _
example : tests check_bd71bb2d39e5_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第四条（节选）　各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_bd47c9e6c64a_4 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_bd47c9e6c64a_4 (x : Record) :
    assess check_bd47c9e6c64a_4 x = .missing ↔
      x.inScope check_bd47c9e6c64a_4.office check_bd47c9e6c64a_4.matter = .yes ∧
      allocation check_bd47c9e6c64a_4 x = .yes ∧ x.performed check_bd47c9e6c64a_4.office check_bd47c9e6c64a_4.matter = .no :=
  missing_iff _ _
example : tests check_bd47c9e6c64a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第五条（节选）　公安、市场监督管理、住房和城乡建设、海关等部门在各自职责范围内，负责有关的文物保护工作。
职责分工事项
-/
def check_bd47c9e6c64a_5 : Rule := ⟨.allocated, "公安、市场监督管理、住房和城乡建设、海关等部门", "负责有关的文物保护工作"⟩
theorem rule_bd47c9e6c64a_5 (x : Record) :
    assess check_bd47c9e6c64a_5 x = .missing ↔
      x.inScope check_bd47c9e6c64a_5.office check_bd47c9e6c64a_5.matter = .yes ∧
      allocation check_bd47c9e6c64a_5 x = .yes ∧ x.performed check_bd47c9e6c64a_5.office check_bd47c9e6c64a_5.matter = .no :=
  missing_iff _ _
example : tests check_bd47c9e6c64a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第五条（节选）　县级以上人民政府文化和旅游主管部门负责本行政区域内旅游业的统筹协调、产业促进、公共服务和监督管理工作。
直接负责事项
-/
def check_d2e73a7c2a80_5 : Rule := ⟨.direct, "县级以上人民政府文化和旅游主管部门", "本行政区域内旅游业的统筹协调、产业促进、公共服务和监督管理工作"⟩
theorem rule_d2e73a7c2a80_5 (x : Record) :
    assess check_d2e73a7c2a80_5 x = .missing ↔
      x.inScope check_d2e73a7c2a80_5.office check_d2e73a7c2a80_5.matter = .yes ∧
      allocation check_d2e73a7c2a80_5 x = .yes ∧ x.performed check_d2e73a7c2a80_5.office check_d2e73a7c2a80_5.matter = .no :=
  missing_iff _ _
example : tests check_d2e73a7c2a80_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第五条（节选）　省无线电管理机构负责本省行政区域内的无线电管理工作。
直接负责事项
-/
def check_7afb6123e475_5 : Rule := ⟨.direct, "省无线电管理机构", "本省行政区域内的无线电管理工作"⟩
theorem rule_7afb6123e475_5 (x : Record) :
    assess check_7afb6123e475_5 x = .missing ↔
      x.inScope check_7afb6123e475_5.office check_7afb6123e475_5.matter = .yes ∧
      allocation check_7afb6123e475_5 x = .yes ∧ x.performed check_7afb6123e475_5.office check_7afb6123e475_5.matter = .no :=
  missing_iff _ _
example : tests check_7afb6123e475_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第六条（节选）　设区的市、县（市、区）人民政府林业主管部门负责本行政区域内林产品质量安全监督管理工作。
直接负责事项
-/
def check_cf7acbb8e847_6 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府林业主管部门", "本行政区域内林产品质量安全监督管理工作"⟩
theorem rule_cf7acbb8e847_6 (x : Record) :
    assess check_cf7acbb8e847_6 x = .missing ↔
      x.inScope check_cf7acbb8e847_6.office check_cf7acbb8e847_6.matter = .yes ∧
      allocation check_cf7acbb8e847_6 x = .yes ∧ x.performed check_cf7acbb8e847_6.office check_cf7acbb8e847_6.matter = .no :=
  missing_iff _ _
example : tests check_cf7acbb8e847_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第五条（节选）　县级以上人民政府有关部门根据各自职责，管理本部门、本行业的标准化工作。
职责分工事项
-/
def check_21da0d8f9015_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "管理本部门、本行业的标准化工作"⟩
theorem rule_21da0d8f9015_5 (x : Record) :
    assess check_21da0d8f9015_5 x = .missing ↔
      x.inScope check_21da0d8f9015_5.office check_21da0d8f9015_5.matter = .yes ∧
      allocation check_21da0d8f9015_5 x = .yes ∧ x.performed check_21da0d8f9015_5.office check_21da0d8f9015_5.matter = .no :=
  missing_iff _ _
example : tests check_21da0d8f9015_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第五条（节选）　设区的市和县级人民政府林业主管部门负责本行政区域内森林公园的监督管理工作。
直接负责事项
-/
def check_afc61c98027f_5 : Rule := ⟨.direct, "设区的市和县级人民政府林业主管部门", "本行政区域内森林公园的监督管理工作"⟩
theorem rule_afc61c98027f_5 (x : Record) :
    assess check_afc61c98027f_5 x = .missing ↔
      x.inScope check_afc61c98027f_5.office check_afc61c98027f_5.matter = .yes ∧
      allocation check_afc61c98027f_5 x = .yes ∧ x.performed check_afc61c98027f_5.office check_afc61c98027f_5.matter = .no :=
  missing_iff _ _
example : tests check_afc61c98027f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第六条（节选）　县级以上人民政府林业主管部门负责本行政区域内森林资源转让的管理工作。
直接负责事项
-/
def check_9b197cccc512_6 : Rule := ⟨.direct, "县级以上人民政府林业主管部门", "本行政区域内森林资源转让的管理工作"⟩
theorem rule_9b197cccc512_6 (x : Record) :
    assess check_9b197cccc512_6 x = .missing ↔
      x.inScope check_9b197cccc512_6.office check_9b197cccc512_6.matter = .yes ∧
      allocation check_9b197cccc512_6 x = .yes ∧ x.performed check_9b197cccc512_6.office check_9b197cccc512_6.matter = .no :=
  missing_iff _ _
example : tests check_9b197cccc512_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第五条（节选）　县级以上人民政府劳动和社会保障行政部门及其他有关部门在各自的职责范围内，负责有关的民办教育工作。
职责分工事项
-/
def check_f367c1328ca0_5 : Rule := ⟨.allocated, "县级以上人民政府劳动和社会保障行政部门及其他有关部门", "负责有关的民办教育工作"⟩
theorem rule_f367c1328ca0_5 (x : Record) :
    assess check_f367c1328ca0_5 x = .missing ↔
      x.inScope check_f367c1328ca0_5.office check_f367c1328ca0_5.matter = .yes ∧
      allocation check_f367c1328ca0_5 x = .yes ∧ x.performed check_f367c1328ca0_5.office check_f367c1328ca0_5.matter = .no :=
  missing_iff _ _
example : tests check_f367c1328ca0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第七条（节选）　县级以上人民政府水行政主管部门负责本行政区域内水资源的统一管理和监督工作。
直接负责事项
-/
def check_a0bbe7789089_7 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内水资源的统一管理和监督工作"⟩
theorem rule_a0bbe7789089_7 (x : Record) :
    assess check_a0bbe7789089_7 x = .missing ↔
      x.inScope check_a0bbe7789089_7.office check_a0bbe7789089_7.matter = .yes ∧
      allocation check_a0bbe7789089_7 x = .yes ∧ x.performed check_a0bbe7789089_7.office check_a0bbe7789089_7.matter = .no :=
  missing_iff _ _
example : tests check_a0bbe7789089_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第十四条（节选）　各经济管理机构负责本行业内企业事业单位经营管理人员的法律知识培训、考核工作。
直接负责事项
-/
def check_cfff438c4e64_14 : Rule := ⟨.direct, "各经济管理机构", "本行业内企业事业单位经营管理人员的法律知识培训、考核工作"⟩
theorem rule_cfff438c4e64_14 (x : Record) :
    assess check_cfff438c4e64_14 x = .missing ↔
      x.inScope check_cfff438c4e64_14.office check_cfff438c4e64_14.matter = .yes ∧
      allocation check_cfff438c4e64_14 x = .yes ∧ x.performed check_cfff438c4e64_14.office check_cfff438c4e64_14.matter = .no :=
  missing_iff _ _
example : tests check_cfff438c4e64_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第十八条（节选）　公安、劳动等有关部门应当根据各自职责，做好流动人口的法制宣传教育工作。
职责分工事项
-/
def check_cfff438c4e64_18 : Rule := ⟨.allocated, "公安、劳动等有关部门", "做好流动人口的法制宣传教育工作"⟩
theorem rule_cfff438c4e64_18 (x : Record) :
    assess check_cfff438c4e64_18 x = .missing ↔
      x.inScope check_cfff438c4e64_18.office check_cfff438c4e64_18.matter = .yes ∧
      allocation check_cfff438c4e64_18 x = .yes ∧ x.performed check_cfff438c4e64_18.office check_cfff438c4e64_18.matter = .no :=
  missing_iff _ _
example : tests check_cfff438c4e64_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内测绘工作的统一监督管理。
直接负责事项
-/
def check_7233263cad29_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内测绘工作的统一监督管理"⟩
theorem rule_7233263cad29_4 (x : Record) :
    assess check_7233263cad29_4 x = .missing ↔
      x.inScope check_7233263cad29_4.office check_7233263cad29_4.matter = .yes ∧
      allocation check_7233263cad29_4 x = .yes ∧ x.performed check_7233263cad29_4.office check_7233263cad29_4.matter = .no :=
  missing_iff _ _
example : tests check_7233263cad29_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第四十九条（节选）　消防救援机构、住房和城乡建设主管部门及其他有关部门按照各自职责对其进行监督。
职责分工事项
-/
def check_af7a4912421b_49 : Rule := ⟨.allocated, "消防救援机构、住房和城乡建设主管部门及其他有关部门", "对其进行监督"⟩
theorem rule_af7a4912421b_49 (x : Record) :
    assess check_af7a4912421b_49 x = .missing ↔
      x.inScope check_af7a4912421b_49.office check_af7a4912421b_49.matter = .yes ∧
      allocation check_af7a4912421b_49 x = .yes ∧ x.performed check_af7a4912421b_49.office check_af7a4912421b_49.matter = .no :=
  missing_iff _ _
example : tests check_af7a4912421b_49 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第四条（节选）　县级以上人民政府价格主管部门负责本行政区域内的涉案物品价格鉴证监督管理工作。
直接负责事项
-/
def check_d005060d1f86_4 : Rule := ⟨.direct, "县级以上人民政府价格主管部门", "本行政区域内的涉案物品价格鉴证监督管理工作"⟩
theorem rule_d005060d1f86_4 (x : Record) :
    assess check_d005060d1f86_4 x = .missing ↔
      x.inScope check_d005060d1f86_4.office check_d005060d1f86_4.matter = .yes ∧
      allocation check_d005060d1f86_4 x = .yes ∧ x.performed check_d005060d1f86_4.office check_d005060d1f86_4.matter = .no :=
  missing_iff _ _
example : tests check_d005060d1f86_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第四条（节选）　发展改革、财政、水利、林业、自然资源、交通运输、生态环境、卫生健康、商务、市场监督管理、公安、应急管理、海关等部门按照各自的职责，负责渔业管理的相关工作。
职责分工事项
-/
def check_1aa3b7c3a431_4 : Rule := ⟨.allocated, "发展改革、财政、水利、林业、自然资源、交通运输、生态环境、卫生健康、商务、市场监督管理、公安、应急管理、海关等部门", "负责渔业管理的相关工作"⟩
theorem rule_1aa3b7c3a431_4 (x : Record) :
    assess check_1aa3b7c3a431_4 x = .missing ↔
      x.inScope check_1aa3b7c3a431_4.office check_1aa3b7c3a431_4.matter = .yes ∧
      allocation check_1aa3b7c3a431_4 x = .yes ∧ x.performed check_1aa3b7c3a431_4.office check_1aa3b7c3a431_4.matter = .no :=
  missing_iff _ _
example : tests check_1aa3b7c3a431_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第三十六条（节选）　县级以上人民政府渔业主管部门负责对渔业水域的污染情况进行监测。
直接负责事项
-/
def check_1aa3b7c3a431_36 : Rule := ⟨.direct, "县级以上人民政府渔业主管部门", "对渔业水域的污染情况进行监测"⟩
theorem rule_1aa3b7c3a431_36 (x : Record) :
    assess check_1aa3b7c3a431_36 x = .missing ↔
      x.inScope check_1aa3b7c3a431_36.office check_1aa3b7c3a431_36.matter = .yes ∧
      allocation check_1aa3b7c3a431_36 x = .yes ∧ x.performed check_1aa3b7c3a431_36.office check_1aa3b7c3a431_36.matter = .no :=
  missing_iff _ _
example : tests check_1aa3b7c3a431_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第三条（节选）　各级公安、市场监督管理、海关、交通运输、铁路、民航、邮政管理等部门应当在各自职责范围内配合烟草专卖主管部门做好烟草专卖管理工作。
职责分工事项
-/
def check_e30e448815a4_3 : Rule := ⟨.allocated, "各级公安、市场监督管理、海关、交通运输、铁路、民航、邮政管理等部门", "配合烟草专卖主管部门做好烟草专卖管理工作"⟩
theorem rule_e30e448815a4_3 (x : Record) :
    assess check_e30e448815a4_3 x = .missing ↔
      x.inScope check_e30e448815a4_3.office check_e30e448815a4_3.matter = .yes ∧
      allocation check_e30e448815a4_3 x = .yes ∧ x.performed check_e30e448815a4_3.office check_e30e448815a4_3.matter = .no :=
  missing_iff _ _
example : tests check_e30e448815a4_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第五条（节选）　县级以上人民政府特种设备安全监督管理部门负责本行政区域内特种设备安全的监督管理。
直接负责事项
-/
def check_b111b306bc3f_5 : Rule := ⟨.direct, "县级以上人民政府特种设备安全监督管理部门", "本行政区域内特种设备安全的监督管理"⟩
theorem rule_b111b306bc3f_5 (x : Record) :
    assess check_b111b306bc3f_5 x = .missing ↔
      x.inScope check_b111b306bc3f_5.office check_b111b306bc3f_5.matter = .yes ∧
      allocation check_b111b306bc3f_5 x = .yes ∧ x.performed check_b111b306bc3f_5.office check_b111b306bc3f_5.matter = .no :=
  missing_iff _ _
example : tests check_b111b306bc3f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第二十七条（节选）　县级以上人民政府特种设备安全监督管理部门负责本行政区域内电梯使用安全的监督管理。
直接负责事项
-/
def check_b111b306bc3f_27 : Rule := ⟨.direct, "县级以上人民政府特种设备安全监督管理部门", "本行政区域内电梯使用安全的监督管理"⟩
theorem rule_b111b306bc3f_27 (x : Record) :
    assess check_b111b306bc3f_27 x = .missing ↔
      x.inScope check_b111b306bc3f_27.office check_b111b306bc3f_27.matter = .yes ∧
      allocation check_b111b306bc3f_27 x = .yes ∧ x.performed check_b111b306bc3f_27.office check_b111b306bc3f_27.matter = .no :=
  missing_iff _ _
example : tests check_b111b306bc3f_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第六条（节选）　省人民政府住房和城乡建设主管部门负责组织、协调、指导和监督全省生活垃圾管理工作。
直接负责事项
-/
def check_65e1f07e5d9b_6 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "组织、协调、指导和监督全省生活垃圾管理工作"⟩
theorem rule_65e1f07e5d9b_6 (x : Record) :
    assess check_65e1f07e5d9b_6 x = .missing ↔
      x.inScope check_65e1f07e5d9b_6.office check_65e1f07e5d9b_6.matter = .yes ∧
      allocation check_65e1f07e5d9b_6 x = .yes ∧ x.performed check_65e1f07e5d9b_6.office check_65e1f07e5d9b_6.matter = .no :=
  missing_iff _ _
example : tests check_65e1f07e5d9b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第五十五条（节选）　村民委员会负责村内生活垃圾的分类收集；
直接负责事项
-/
def check_65e1f07e5d9b_55 : Rule := ⟨.direct, "村民委员会", "村内生活垃圾的分类收集"⟩
theorem rule_65e1f07e5d9b_55 (x : Record) :
    assess check_65e1f07e5d9b_55 x = .missing ↔
      x.inScope check_65e1f07e5d9b_55.office check_65e1f07e5d9b_55.matter = .yes ∧
      allocation check_65e1f07e5d9b_55 x = .yes ∧ x.performed check_65e1f07e5d9b_55.office check_65e1f07e5d9b_55.matter = .no :=
  missing_iff _ _
example : tests check_65e1f07e5d9b_55 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第五条（节选）　县级以上人民政府公安机关交通管理部门负责查处拼装、非法改装的电动自行车上道路行驶等违法行为。
直接负责事项
-/
def check_f06651661462_5 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "查处拼装、非法改装的电动自行车上道路行驶等违法行为"⟩
theorem rule_f06651661462_5 (x : Record) :
    assess check_f06651661462_5 x = .missing ↔
      x.inScope check_f06651661462_5.office check_f06651661462_5.matter = .yes ∧
      allocation check_f06651661462_5 x = .yes ∧ x.performed check_f06651661462_5.office check_f06651661462_5.matter = .no :=
  missing_iff _ _
example : tests check_f06651661462_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第六条（节选）　县级以上人民政府地质矿产主管部门负责本行政区域内矿产资源规划、勘查、开采和矿山地质环境保护监督管理工作。
直接负责事项
-/
def check_bf45389dc0e3_6 : Rule := ⟨.direct, "县级以上人民政府地质矿产主管部门", "本行政区域内矿产资源规划、勘查、开采和矿山地质环境保护监督管理工作"⟩
theorem rule_bf45389dc0e3_6 (x : Record) :
    assess check_bf45389dc0e3_6 x = .missing ↔
      x.inScope check_bf45389dc0e3_6.office check_bf45389dc0e3_6.matter = .yes ∧
      allocation check_bf45389dc0e3_6 x = .yes ∧ x.performed check_bf45389dc0e3_6.office check_bf45389dc0e3_6.matter = .no :=
  missing_iff _ _
example : tests check_bf45389dc0e3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第八条（节选）　县级以上人民政府人力资源社会保障主管部门负责本行政区域内社会保障卡发放、管理。
直接负责事项
-/
def check_d885dd701812_8 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障主管部门", "本行政区域内社会保障卡发放、管理"⟩
theorem rule_d885dd701812_8 (x : Record) :
    assess check_d885dd701812_8 x = .missing ↔
      x.inScope check_d885dd701812_8.office check_d885dd701812_8.matter = .yes ∧
      allocation check_d885dd701812_8 x = .yes ∧ x.performed check_d885dd701812_8.office check_d885dd701812_8.matter = .no :=
  missing_iff _ _
example : tests check_d885dd701812_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第六条（节选）　县级以上人民政府其他有关部门按照各自的职责范围，负责有关的科普工作。
职责分工事项
-/
def check_3e9b7ef3c1a1_6 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责有关的科普工作"⟩
theorem rule_3e9b7ef3c1a1_6 (x : Record) :
    assess check_3e9b7ef3c1a1_6 x = .missing ↔
      x.inScope check_3e9b7ef3c1a1_6.office check_3e9b7ef3c1a1_6.matter = .yes ∧
      allocation check_3e9b7ef3c1a1_6 x = .yes ∧ x.performed check_3e9b7ef3c1a1_6.office check_3e9b7ef3c1a1_6.matter = .no :=
  missing_iff _ _
example : tests check_3e9b7ef3c1a1_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第五条（节选）　省人民政府科学技术主管部门负责全省科技创新工作的统筹协调、服务保障和监督实施。
直接负责事项
-/
def check_c0971a342a03_5 : Rule := ⟨.direct, "省人民政府科学技术主管部门", "全省科技创新工作的统筹协调、服务保障和监督实施"⟩
theorem rule_c0971a342a03_5 (x : Record) :
    assess check_c0971a342a03_5 x = .missing ↔
      x.inScope check_c0971a342a03_5.office check_c0971a342a03_5.matter = .yes ∧
      allocation check_c0971a342a03_5 x = .yes ∧ x.performed check_c0971a342a03_5.office check_c0971a342a03_5.matter = .no :=
  missing_iff _ _
example : tests check_c0971a342a03_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第六条（节选）　县级以上人民政府劳动保障行政部门负责本行政区域内的考核鉴定管理工作。
直接负责事项
-/
def check_1ca409835cf5_6 : Rule := ⟨.direct, "县级以上人民政府劳动保障行政部门", "本行政区域内的考核鉴定管理工作"⟩
theorem rule_1ca409835cf5_6 (x : Record) :
    assess check_1ca409835cf5_6 x = .missing ↔
      x.inScope check_1ca409835cf5_6.office check_1ca409835cf5_6.matter = .yes ∧
      allocation check_1ca409835cf5_6 x = .yes ∧ x.performed check_1ca409835cf5_6.office check_1ca409835cf5_6.matter = .no :=
  missing_iff _ _
example : tests check_1ca409835cf5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文节选
第四条（节选）　县级以上人民政府发展改革、教育、公安、民政、财政、生态环境、住房城乡建设、交通运输、文化和旅游、应急管理、审计、市场监督管理等部门按照各自职责，协同做好自然资源监督检查工作。
职责分工事项
-/
def check_b5ac868be2cc_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、教育、公安、民政、财政、生态环境、住房城乡建设、交通运输、文化和旅游、应急管理、审计、市场监督管理等部门", "协同做好自然资源监督检查工作"⟩
theorem rule_b5ac868be2cc_4 (x : Record) :
    assess check_b5ac868be2cc_4 x = .missing ↔
      x.inScope check_b5ac868be2cc_4.office check_b5ac868be2cc_4.matter = .yes ∧
      allocation check_b5ac868be2cc_4 x = .yes ∧ x.performed check_b5ac868be2cc_4.office check_b5ac868be2cc_4.matter = .no :=
  missing_iff _ _
example : tests check_b5ac868be2cc_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第五条（节选）　县级以上人民政府交通运输主管部门负责组织领导本行政区域的道路运输管理工作。
直接负责事项
-/
def check_27675f8628bd_5 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "组织领导本行政区域的道路运输管理工作"⟩
theorem rule_27675f8628bd_5 (x : Record) :
    assess check_27675f8628bd_5 x = .missing ↔
      x.inScope check_27675f8628bd_5.office check_27675f8628bd_5.matter = .yes ∧
      allocation check_27675f8628bd_5 x = .yes ∧ x.performed check_27675f8628bd_5.office check_27675f8628bd_5.matter = .no :=
  missing_iff _ _
example : tests check_27675f8628bd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第七条（节选）　县级以上人民政府卫生主管部门负责本行政区域内遗体捐献的管理监督工作。
直接负责事项
-/
def check_81daaf1c6ef2_7 : Rule := ⟨.direct, "县级以上人民政府卫生主管部门", "本行政区域内遗体捐献的管理监督工作"⟩
theorem rule_81daaf1c6ef2_7 (x : Record) :
    assess check_81daaf1c6ef2_7 x = .missing ↔
      x.inScope check_81daaf1c6ef2_7.office check_81daaf1c6ef2_7.matter = .yes ∧
      allocation check_81daaf1c6ef2_7 x = .yes ∧ x.performed check_81daaf1c6ef2_7.office check_81daaf1c6ef2_7.matter = .no :=
  missing_iff _ _
example : tests check_81daaf1c6ef2_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第三条（节选）　省邮政管理部门负责本省邮政普遍服务和邮政市场的监督管理工作。
直接负责事项
-/
def check_16f0dc247c9c_3 : Rule := ⟨.direct, "省邮政管理部门", "本省邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_16f0dc247c9c_3 (x : Record) :
    assess check_16f0dc247c9c_3 x = .missing ↔
      x.inScope check_16f0dc247c9c_3.office check_16f0dc247c9c_3.matter = .yes ∧
      allocation check_16f0dc247c9c_3 x = .yes ∧ x.performed check_16f0dc247c9c_3.office check_16f0dc247c9c_3.matter = .no :=
  missing_iff _ _
example : tests check_16f0dc247c9c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内采石取土的监督管理工作。
直接负责事项
-/
def check_def7f30fb3e0_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内采石取土的监督管理工作"⟩
theorem rule_def7f30fb3e0_4 (x : Record) :
    assess check_def7f30fb3e0_4 x = .missing ↔
      x.inScope check_def7f30fb3e0_4.office check_def7f30fb3e0_4.matter = .yes ∧
      allocation check_def7f30fb3e0_4 x = .yes ∧ x.performed check_def7f30fb3e0_4.office check_def7f30fb3e0_4.matter = .no :=
  missing_iff _ _
example : tests check_def7f30fb3e0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第五条（节选）　县级以上人民政府负责管理地震工作的部门或者机构承担本级人民政府抗震救灾指挥机构的日常工作。
直接负责事项
-/
def check_ee0c0e3e8790_5 : Rule := ⟨.direct, "县级以上人民政府", "管理地震工作的部门或者机构承担本级人民政府抗震救灾指挥机构的日常工作"⟩
theorem rule_ee0c0e3e8790_5 (x : Record) :
    assess check_ee0c0e3e8790_5 x = .missing ↔
      x.inScope check_ee0c0e3e8790_5.office check_ee0c0e3e8790_5.matter = .yes ∧
      allocation check_ee0c0e3e8790_5 x = .yes ∧ x.performed check_ee0c0e3e8790_5.office check_ee0c0e3e8790_5.matter = .no :=
  missing_iff _ _
example : tests check_ee0c0e3e8790_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第七条（节选）　县级以上人民政府交通运输、水利、电力、通信等有关主管部门负责专业建设工程的工程建设强制性标准实施和施工的监督管理。
直接负责事项
-/
def check_ee0c0e3e8790_7 : Rule := ⟨.direct, "县级以上人民政府交通运输、水利、电力、通信等有关主管部门", "专业建设工程的工程建设强制性标准实施和施工的监督管理"⟩
theorem rule_ee0c0e3e8790_7 (x : Record) :
    assess check_ee0c0e3e8790_7 x = .missing ↔
      x.inScope check_ee0c0e3e8790_7.office check_ee0c0e3e8790_7.matter = .yes ∧
      allocation check_ee0c0e3e8790_7 x = .yes ∧ x.performed check_ee0c0e3e8790_7.office check_ee0c0e3e8790_7.matter = .no :=
  missing_iff _ _
example : tests check_ee0c0e3e8790_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第十六条（节选）　县级以上人民政府负责管理地震工作的部门或者机构会同公安机关联合设立地震监测设施保护标志。
直接负责事项
-/
def check_ee0c0e3e8790_16 : Rule := ⟨.direct, "县级以上人民政府", "管理地震工作的部门或者机构会同公安机关联合设立地震监测设施保护标志"⟩
theorem rule_ee0c0e3e8790_16 (x : Record) :
    assess check_ee0c0e3e8790_16 x = .missing ↔
      x.inScope check_ee0c0e3e8790_16.office check_ee0c0e3e8790_16.matter = .yes ∧
      allocation check_ee0c0e3e8790_16 x = .yes ∧ x.performed check_ee0c0e3e8790_16.office check_ee0c0e3e8790_16.matter = .no :=
  missing_iff _ _
example : tests check_ee0c0e3e8790_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第二十四条（节选）　省人民政府住房和城乡建设主管部门负责在超限高层建筑工程初步设计阶段实施抗震设防审批。
直接负责事项
-/
def check_ee0c0e3e8790_24 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "在超限高层建筑工程初步设计阶段实施抗震设防审批"⟩
theorem rule_ee0c0e3e8790_24 (x : Record) :
    assess check_ee0c0e3e8790_24 x = .missing ↔
      x.inScope check_ee0c0e3e8790_24.office check_ee0c0e3e8790_24.matter = .yes ∧
      allocation check_ee0c0e3e8790_24 x = .yes ∧ x.performed check_ee0c0e3e8790_24.office check_ee0c0e3e8790_24.matter = .no :=
  missing_iff _ _
example : tests check_ee0c0e3e8790_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第十一条（节选）　县级以上人民政府市场监督管理部门负责对生产、销售的非道路移动机械用燃料、氮氧化物还原剂、发动机油、润滑油添加剂以及其他添加剂等有关产品的质量进行监督检查。
直接负责事项
-/
def check_272ee52d9bcb_11 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "对生产、销售的非道路移动机械用燃料、氮氧化物还原剂、发动机油、润滑油添加剂以及其他添加剂等有关产品的质量进行监督检查"⟩
theorem rule_272ee52d9bcb_11 (x : Record) :
    assess check_272ee52d9bcb_11 x = .missing ↔
      x.inScope check_272ee52d9bcb_11.office check_272ee52d9bcb_11.matter = .yes ∧
      allocation check_272ee52d9bcb_11 x = .yes ∧ x.performed check_272ee52d9bcb_11.office check_272ee52d9bcb_11.matter = .no :=
  missing_iff _ _
example : tests check_272ee52d9bcb_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第五条（节选）　县级以上人民政府市场监督管理部门负责对本行政区域内食品小作坊、小餐饮、小食杂店和食品小摊贩的生产经营活动实施监督管理。
直接负责事项
-/
def check_b335a1bc4d0c_5 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "对本行政区域内食品小作坊、小餐饮、小食杂店和食品小摊贩的生产经营活动实施监督管理"⟩
theorem rule_b335a1bc4d0c_5 (x : Record) :
    assess check_b335a1bc4d0c_5 x = .missing ↔
      x.inScope check_b335a1bc4d0c_5.office check_b335a1bc4d0c_5.matter = .yes ∧
      allocation check_b335a1bc4d0c_5 x = .yes ∧ x.performed check_b335a1bc4d0c_5.office check_b335a1bc4d0c_5.matter = .no :=
  missing_iff _ _
example : tests check_b335a1bc4d0c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第三条（节选）　县级以上人民政府卫生健康主管部门负责本辖区碘缺乏危害的防治和碘盐的卫生监督管理。
直接负责事项
-/
def check_b01f28c022a5_3 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本辖区碘缺乏危害的防治和碘盐的卫生监督管理"⟩
theorem rule_b01f28c022a5_3 (x : Record) :
    assess check_b01f28c022a5_3 x = .missing ↔
      x.inScope check_b01f28c022a5_3.office check_b01f28c022a5_3.matter = .yes ∧
      allocation check_b01f28c022a5_3 x = .yes ∧ x.performed check_b01f28c022a5_3.office check_b01f28c022a5_3.matter = .no :=
  missing_iff _ _
example : tests check_b01f28c022a5_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第五条（节选）　教育主管部门负责中小学生消除碘缺乏危害知识教育。
直接负责事项
-/
def check_b01f28c022a5_5 : Rule := ⟨.direct, "教育主管部门", "中小学生消除碘缺乏危害知识教育"⟩
theorem rule_b01f28c022a5_5 (x : Record) :
    assess check_b01f28c022a5_5 x = .missing ↔
      x.inScope check_b01f28c022a5_5.office check_b01f28c022a5_5.matter = .yes ∧
      allocation check_b01f28c022a5_5 x = .yes ∧ x.performed check_b01f28c022a5_5.office check_b01f28c022a5_5.matter = .no :=
  missing_iff _ _
example : tests check_b01f28c022a5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第二十一条（节选）　县级以上人民政府卫生健康主管部门负责对本地区食盐加碘消除碘缺乏危害的卫生监督和碘盐的卫生监督以及防治效果评估。
直接负责事项
-/
def check_b01f28c022a5_21 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "对本地区食盐加碘消除碘缺乏危害的卫生监督和碘盐的卫生监督以及防治效果评估"⟩
theorem rule_b01f28c022a5_21 (x : Record) :
    assess check_b01f28c022a5_21 x = .missing ↔
      x.inScope check_b01f28c022a5_21.office check_b01f28c022a5_21.matter = .yes ∧
      allocation check_b01f28c022a5_21 x = .yes ∧ x.performed check_b01f28c022a5_21.office check_b01f28c022a5_21.matter = .no :=
  missing_iff _ _
example : tests check_b01f28c022a5_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第五条（节选）　省人民政府林业主管部门负责龙虎山和龟峰风景名胜区的监督管理工作。
直接负责事项
-/
def check_f49e4e0b1b01_5 : Rule := ⟨.direct, "省人民政府林业主管部门", "龙虎山和龟峰风景名胜区的监督管理工作"⟩
theorem rule_f49e4e0b1b01_5 (x : Record) :
    assess check_f49e4e0b1b01_5 x = .missing ↔
      x.inScope check_f49e4e0b1b01_5.office check_f49e4e0b1b01_5.matter = .yes ∧
      allocation check_f49e4e0b1b01_5 x = .yes ∧ x.performed check_f49e4e0b1b01_5.office check_f49e4e0b1b01_5.matter = .no :=
  missing_iff _ _
example : tests check_f49e4e0b1b01_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
