import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第二十二条（节选）　县（市、区）人民政府根据需要设置寄宿制学校，保障居住分散、交通不便的适龄儿童、少年入学接受义务教育。
所据情况和办理记录
-/
def check_98ff8c4e68c3_22 : Rule :=
  ⟨"县（市、区）人民政府", .circumstance, "根据需要", "设置寄宿制学校，保障居住分散、交通不便的适龄儿童、少年入学接受义务教育"⟩
theorem rule_98ff8c4e68c3_22 (e : Evidence) :
    review check_98ff8c4e68c3_22 e = .recorded ↔ e.scope check_98ff8c4e68c3_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_98ff8c4e68c3_22 e = .yes ∧ e.record check_98ff8c4e68c3_22.action = .yes ∧
      e.follows check_98ff8c4e68c3_22.basis check_98ff8c4e68c3_22.action = .yes :=
  recorded_iff check_98ff8c4e68c3_22 e
example : tests check_98ff8c4e68c3_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第三十一条（节选）　学校依照有关法律、法规和学校管理制度对学生进行管理。
明示办理依据和办理记录
-/
def check_98ff8c4e68c3_31 : Rule :=
  ⟨"学校", .standard, "依照有关法律、法规和学校管理制度", "对学生进行管理"⟩
theorem rule_98ff8c4e68c3_31 (e : Evidence) :
    review check_98ff8c4e68c3_31 e = .recorded ↔ e.scope check_98ff8c4e68c3_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_98ff8c4e68c3_31 e = .yes ∧ e.record check_98ff8c4e68c3_31.action = .yes ∧
      e.follows check_98ff8c4e68c3_31.basis check_98ff8c4e68c3_31.action = .yes :=
  recorded_iff check_98ff8c4e68c3_31 e
example : tests check_98ff8c4e68c3_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第二十六条（节选）　乡镇人民代表大会主席、副主席在本级人民代表大会闭会期间负责联系本级人民代表大会代表,根据主席团的安排组织代表开展活动,反映代表和群众对本级人民政府工作的建议、批评和意见,并负责处理主席团的日常工作。
明示办理依据和办理记录
-/
def check_f76d631a3164_26 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席在本级人民代表大会闭会期间负责联系本级人民代表大会代表,", .standard, "根据主席团的安排", "组织代表开展活动,反映代表和群众对本级人民政府工作的建议、批评和意见,并负责处理主席团的日常工作"⟩
theorem rule_f76d631a3164_26 (e : Evidence) :
    review check_f76d631a3164_26 e = .recorded ↔ e.scope check_f76d631a3164_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f76d631a3164_26 e = .yes ∧ e.record check_f76d631a3164_26.action = .yes ∧
      e.follows check_f76d631a3164_26.basis check_f76d631a3164_26.action = .yes :=
  recorded_iff check_f76d631a3164_26 e
example : tests check_f76d631a3164_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第四十条（节选）　常务委员会任命的国家工作人员依照《山东省实施宪法宣誓制度办法》进行宪法宣誓。
明示办理依据和办理记录
-/
def check_0328901fc30f_40 : Rule :=
  ⟨"常务委员会任命的国家工作人员", .standard, "依照《山东省实施宪法宣誓制度办法》", "进行宪法宣誓"⟩
theorem rule_0328901fc30f_40 (e : Evidence) :
    review check_0328901fc30f_40 e = .recorded ↔ e.scope check_0328901fc30f_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0328901fc30f_40 e = .yes ∧ e.record check_0328901fc30f_40.action = .yes ∧
      e.follows check_0328901fc30f_40.basis check_0328901fc30f_40.action = .yes :=
  recorded_iff check_0328901fc30f_40 e
example : tests check_0328901fc30f_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第五条（节选）　省、设区的市人民政府设立国有资产监督管理委员会，作为本级人民政府直属特设机构，根据本级人民政府授权履行出资人职责，依法对国家出资企业的国有资产进行监督管理。
授权范围和办理记录
-/
def check_d4ffc7ba2a70_5 : Rule :=
  ⟨"省、设区的市人民政府设立国有资产监督管理委员会，作为本级人民政府直属特设机构，", .authorization, "根据本级人民政府授权履行出资人职责", "依法对国家出资企业的国有资产进行监督管理"⟩
theorem rule_d4ffc7ba2a70_5 (e : Evidence) :
    review check_d4ffc7ba2a70_5 e = .recorded ↔ e.scope check_d4ffc7ba2a70_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d4ffc7ba2a70_5 e = .yes ∧ e.record check_d4ffc7ba2a70_5.action = .yes ∧
      e.follows check_d4ffc7ba2a70_5.basis check_d4ffc7ba2a70_5.action = .yes :=
  recorded_iff check_d4ffc7ba2a70_5 e
example : tests check_d4ffc7ba2a70_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第六条（节选）　县级以上人民政府以及有关部门按照各自职责负责对本条例的实施进行监督、检查。
授权范围和办理记录
-/
def check_fcd91a0acfee_6 : Rule :=
  ⟨"县级以上人民政府以及有关部门", .authorization, "按照各自职责", "负责对本条例的实施进行监督、检查"⟩
theorem rule_fcd91a0acfee_6 (e : Evidence) :
    review check_fcd91a0acfee_6 e = .recorded ↔ e.scope check_fcd91a0acfee_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fcd91a0acfee_6 e = .yes ∧ e.record check_fcd91a0acfee_6.action = .yes ∧
      e.follows check_fcd91a0acfee_6.basis check_fcd91a0acfee_6.action = .yes :=
  recorded_iff check_fcd91a0acfee_6 e
example : tests check_fcd91a0acfee_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第五条（节选）　发展改革、工业和信息化、财政、生态环境、市场监督管理等部门按照职责分工，做好相关供热管理工作。
授权范围和办理记录
-/
def check_a01acc47c94e_5 : Rule :=
  ⟨"发展改革、工业和信息化、财政、生态环境、市场监督管理等部门", .authorization, "按照职责分工", "做好相关供热管理工作"⟩
theorem rule_a01acc47c94e_5 (e : Evidence) :
    review check_a01acc47c94e_5 e = .recorded ↔ e.scope check_a01acc47c94e_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a01acc47c94e_5 e = .yes ∧ e.record check_a01acc47c94e_5.action = .yes ∧
      e.follows check_a01acc47c94e_5.basis check_a01acc47c94e_5.action = .yes :=
  recorded_iff check_a01acc47c94e_5 e
example : tests check_a01acc47c94e_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第五条（节选）　其他有关主管部门依照同级人民政府规定的职责，负责本行业的农业机械的管理工作。
授权范围和办理记录
-/
def check_cac238dd912a_5 : Rule :=
  ⟨"其他有关主管部门", .authorization, "依照同级人民政府规定的职责", "负责本行业的农业机械的管理工作"⟩
theorem rule_cac238dd912a_5 (e : Evidence) :
    review check_cac238dd912a_5 e = .recorded ↔ e.scope check_cac238dd912a_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cac238dd912a_5 e = .yes ∧ e.record check_cac238dd912a_5.action = .yes ∧
      e.follows check_cac238dd912a_5.basis check_cac238dd912a_5.action = .yes :=
  recorded_iff check_cac238dd912a_5 e
example : tests check_cac238dd912a_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第二条（节选）　国家机关、事业单位、社会团体和与其建立劳动关系的劳动者，订立、履行、变更、解除或者终止劳动合同，依照本条例执行。
明示办理依据和办理记录
-/
def check_7912c8cb29ce_2 : Rule :=
  ⟨"国家机关、事业单位、社会团体和与其建立劳动关系的劳动者，订立、履行、变更、解除或者终止劳动合同，", .standard, "依照本条例", "执行"⟩
theorem rule_7912c8cb29ce_2 (e : Evidence) :
    review check_7912c8cb29ce_2 e = .recorded ↔ e.scope check_7912c8cb29ce_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7912c8cb29ce_2 e = .yes ∧ e.record check_7912c8cb29ce_2.action = .yes ∧
      e.follows check_7912c8cb29ce_2.basis check_7912c8cb29ce_2.action = .yes :=
  recorded_iff check_7912c8cb29ce_2 e
example : tests check_7912c8cb29ce_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第二条（节选）　县级以上人民政府人力资源社会保障行政部门对机关、事业组织、社会团体遵守有关社会保障法律、法规的情况进行监察，依照本条例执行。
明示办理依据和办理记录
-/
def check_87fc29f19990_2 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门对机关、事业组织、社会团体遵守有关社会保障法律、法规的情况进行监察，", .standard, "依照本条例", "执行"⟩
theorem rule_87fc29f19990_2 (e : Evidence) :
    review check_87fc29f19990_2 e = .recorded ↔ e.scope check_87fc29f19990_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_87fc29f19990_2 e = .yes ∧ e.record check_87fc29f19990_2.action = .yes ∧
      e.follows check_87fc29f19990_2.basis check_87fc29f19990_2.action = .yes :=
  recorded_iff check_87fc29f19990_2 e
example : tests check_87fc29f19990_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第五十四条（节选）　省人民代表大会常务委员会法制工作机构按照统筹协调、提前介入、跟踪审查、严格把关的原则，加强对设区的市的人民代表大会及其常务委员会立法工作的指导。
明示办理依据和办理记录
-/
def check_0a3ad8d73c99_54 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作机构", .standard, "按照统筹协调、提前介入、跟踪审查、严格把关的原则", "加强对设区的市的人民代表大会及其常务委员会立法工作的指导"⟩
theorem rule_0a3ad8d73c99_54 (e : Evidence) :
    review check_0a3ad8d73c99_54 e = .recorded ↔ e.scope check_0a3ad8d73c99_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0a3ad8d73c99_54 e = .yes ∧ e.record check_0a3ad8d73c99_54.action = .yes ∧
      e.follows check_0a3ad8d73c99_54.basis check_0a3ad8d73c99_54.action = .yes :=
  recorded_iff check_0a3ad8d73c99_54 e
example : tests check_0a3ad8d73c99_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第七十条（节选）　地方性法规解释草案经省人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_0a3ad8d73c99_70 : Rule :=
  ⟨"地方性法规解释草案经省人民代表大会常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_0a3ad8d73c99_70 (e : Evidence) :
    review check_0a3ad8d73c99_70 e = .recorded ↔ e.scope check_0a3ad8d73c99_70.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0a3ad8d73c99_70 e = .yes ∧ e.record check_0a3ad8d73c99_70.action = .yes ∧
      e.follows check_0a3ad8d73c99_70.basis check_0a3ad8d73c99_70.action = .yes :=
  recorded_iff check_0a3ad8d73c99_70 e
example : tests check_0a3ad8d73c99_70 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第七十六条（节选）　省人民代表大会常务委员会根据实际需要设立基层立法联系点，加强省人民代表大会常务委员会主任会议组成人员、省人民代表大会专门委员会与基层立法联系点的联系与指导，深入听取基层群众和有关方面对地方性法规草案和地方立法工作的意见。
所据情况和办理记录
-/
def check_0a3ad8d73c99_76 : Rule :=
  ⟨"省人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，加强省人民代表大会常务委员会主任会议组成人员、省人民代表大会专门委员会与基层立法联系点的联系与指导，深入听取基层群众和有关方面对地方性法规草案和地方立法工作的意见"⟩
theorem rule_0a3ad8d73c99_76 (e : Evidence) :
    review check_0a3ad8d73c99_76 e = .recorded ↔ e.scope check_0a3ad8d73c99_76.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0a3ad8d73c99_76 e = .yes ∧ e.record check_0a3ad8d73c99_76.action = .yes ∧
      e.follows check_0a3ad8d73c99_76.basis check_0a3ad8d73c99_76.action = .yes :=
  recorded_iff check_0a3ad8d73c99_76 e
example : tests check_0a3ad8d73c99_76 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第十二条（节选）　城镇居住区配套幼儿园由当地人民政府投资建设或者由开发建设单位按照约定代为建设。
明示办理依据和办理记录
-/
def check_1aa457435d95_12 : Rule :=
  ⟨"城镇居住区配套幼儿园由当地人民政府投资建设或者由开发建设单位", .standard, "按照约定", "代为建设"⟩
theorem rule_1aa457435d95_12 (e : Evidence) :
    review check_1aa457435d95_12 e = .recorded ↔ e.scope check_1aa457435d95_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1aa457435d95_12 e = .yes ∧ e.record check_1aa457435d95_12.action = .yes ∧
      e.follows check_1aa457435d95_12.basis check_1aa457435d95_12.action = .yes :=
  recorded_iff check_1aa457435d95_12 e
example : tests check_1aa457435d95_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第十一条（节选）　宗教团体按照章程开展活动，协助人民政府贯彻落实法律、法规、规章和政策，维护信教公民的合法权益。
明示办理依据和办理记录
-/
def check_7c497a7af6eb_11 : Rule :=
  ⟨"宗教团体", .standard, "按照章程", "开展活动，协助人民政府贯彻落实法律、法规、规章和政策，维护信教公民的合法权益"⟩
theorem rule_7c497a7af6eb_11 (e : Evidence) :
    review check_7c497a7af6eb_11 e = .recorded ↔ e.scope check_7c497a7af6eb_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7c497a7af6eb_11 e = .yes ∧ e.record check_7c497a7af6eb_11.action = .yes ∧
      e.follows check_7c497a7af6eb_11.basis check_7c497a7af6eb_11.action = .yes :=
  recorded_iff check_7c497a7af6eb_11 e
example : tests check_7c497a7af6eb_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第三十五条（节选）　县级以上的地方各级人民代表大会代表根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。
明示办理依据和办理记录
-/
def check_23bea56af515_35 : Rule :=
  ⟨"县级以上的地方各级人民代表大会代表", .standard, "根据本级人民代表大会或者本级人民代表大会常务委员会的决定", "参加关于特定问题的调查委员会"⟩
theorem rule_23bea56af515_35 (e : Evidence) :
    review check_23bea56af515_35 e = .recorded ↔ e.scope check_23bea56af515_35.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_23bea56af515_35 e = .yes ∧ e.record check_23bea56af515_35.action = .yes ∧
      e.follows check_23bea56af515_35.basis check_23bea56af515_35.action = .yes :=
  recorded_iff check_23bea56af515_35 e
example : tests check_23bea56af515_35 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第五十四条（节选）　人民法院发挥审判职能，按照最有利于未成年人的原则，依法保障未成年人人身权、财产权等合法权益。
明示办理依据和办理记录
-/
def check_bb709dcc5de3_54 : Rule :=
  ⟨"人民法院发挥审判职能，", .standard, "按照最有利于未成年人的原则", "依法保障未成年人人身权、财产权等合法权益"⟩
theorem rule_bb709dcc5de3_54 (e : Evidence) :
    review check_bb709dcc5de3_54 e = .recorded ↔ e.scope check_bb709dcc5de3_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bb709dcc5de3_54 e = .yes ∧ e.record check_bb709dcc5de3_54.action = .yes ∧
      e.follows check_bb709dcc5de3_54.basis check_bb709dcc5de3_54.action = .yes :=
  recorded_iff check_bb709dcc5de3_54 e
example : tests check_bb709dcc5de3_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第三十一条（节选）　县级以上人民政府标准化行政主管部门、有关部门依据法定职责,对标准的实施情况进行监督检查。
所据情况和办理记录
-/
def check_9a2c971c9263_31 : Rule :=
  ⟨"县级以上人民政府标准化行政主管部门、有关部门", .circumstance, "依据法定职责,对标准的实施情况", "进行监督检查"⟩
theorem rule_9a2c971c9263_31 (e : Evidence) :
    review check_9a2c971c9263_31 e = .recorded ↔ e.scope check_9a2c971c9263_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9a2c971c9263_31 e = .yes ∧ e.record check_9a2c971c9263_31.action = .yes ∧
      e.follows check_9a2c971c9263_31.basis check_9a2c971c9263_31.action = .yes :=
  recorded_iff check_9a2c971c9263_31 e
example : tests check_9a2c971c9263_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第四条（节选）　县级以上人民政府发展改革、财政、科技、市场监督管理等部门依照法定职责做好相关工作。
授权范围和办理记录
-/
def check_d9e5e12fe0d8_4 : Rule :=
  ⟨"县级以上人民政府发展改革、财政、科技、市场监督管理等部门", .authorization, "依照法定职责", "做好相关工作"⟩
theorem rule_d9e5e12fe0d8_4 (e : Evidence) :
    review check_d9e5e12fe0d8_4 e = .recorded ↔ e.scope check_d9e5e12fe0d8_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d9e5e12fe0d8_4 e = .yes ∧ e.record check_d9e5e12fe0d8_4.action = .yes ∧
      e.follows check_d9e5e12fe0d8_4.basis check_d9e5e12fe0d8_4.action = .yes :=
  recorded_iff check_d9e5e12fe0d8_4 e
example : tests check_d9e5e12fe0d8_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
