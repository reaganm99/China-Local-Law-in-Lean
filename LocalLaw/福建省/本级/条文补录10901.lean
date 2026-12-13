import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第七条（节选）　按照统筹管理、分级负责、精干高效的原则，建立权责明确、部门协调、运行高效的自贸试验区管理体制。
明示办理依据和办理记录
-/
def check_8238a70eabf2_7 : Rule :=
  ⟨"", .standard, "按照统筹管理、分级负责、精干高效的原则", "建立权责明确、部门协调、运行高效的自贸试验区管理体制"⟩
theorem rule_8238a70eabf2_7 (e : Evidence) :
    review check_8238a70eabf2_7 e = .recorded ↔ e.scope check_8238a70eabf2_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8238a70eabf2_7 e = .yes ∧ e.record check_8238a70eabf2_7.action = .yes ∧
      e.follows check_8238a70eabf2_7.basis check_8238a70eabf2_7.action = .yes :=
  recorded_iff check_8238a70eabf2_7 e
example : tests check_8238a70eabf2_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第十七条（节选）　负面清单之内的领域，按照特别管理措施的要求实行准入管理。
明示办理依据和办理记录
-/
def check_8238a70eabf2_17 : Rule :=
  ⟨"负面清单之内的领域，", .standard, "按照特别管理措施的要求", "实行准入管理"⟩
theorem rule_8238a70eabf2_17 (e : Evidence) :
    review check_8238a70eabf2_17 e = .recorded ↔ e.scope check_8238a70eabf2_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8238a70eabf2_17 e = .yes ∧ e.record check_8238a70eabf2_17.action = .yes ∧
      e.follows check_8238a70eabf2_17.basis check_8238a70eabf2_17.action = .yes :=
  recorded_iff check_8238a70eabf2_17 e
example : tests check_8238a70eabf2_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第六条（节选）　省人民代表大会及其常务委员会依照宪法、法律规定的权限，制定地方性法规。
授权范围和办理记录
-/
def check_a8dc95d80edd_6 : Rule :=
  ⟨"省人民代表大会及其常务委员会", .authorization, "依照宪法、法律规定的权限", "制定地方性法规"⟩
theorem rule_a8dc95d80edd_6 (e : Evidence) :
    review check_a8dc95d80edd_6 e = .recorded ↔ e.scope check_a8dc95d80edd_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a8dc95d80edd_6 e = .yes ∧ e.record check_a8dc95d80edd_6.action = .yes ∧
      e.follows check_a8dc95d80edd_6.basis check_a8dc95d80edd_6.action = .yes :=
  recorded_iff check_a8dc95d80edd_6 e
example : tests check_a8dc95d80edd_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第六十四条（节选）　常务委员会根据实际需要设立基层立法联系点，建立完善联系与指导机制，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_a8dc95d80edd_64 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，建立完善联系与指导机制，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_a8dc95d80edd_64 (e : Evidence) :
    review check_a8dc95d80edd_64 e = .recorded ↔ e.scope check_a8dc95d80edd_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a8dc95d80edd_64 e = .yes ∧ e.record check_a8dc95d80edd_64.action = .yes ∧
      e.follows check_a8dc95d80edd_64.basis check_a8dc95d80edd_64.action = .yes :=
  recorded_iff check_a8dc95d80edd_64 e
example : tests check_a8dc95d80edd_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第九条（节选）　（九）根据省人民检察院检察长的建议，撤换下级人民检察院检察长、副检察长、检察委员会委员。
所据情况和办理记录
-/
def check_810702b3ed5d_9 : Rule :=
  ⟨"（九）", .circumstance, "根据省人民检察院检察长的建议", "撤换下级人民检察院检察长、副检察长、检察委员会委员"⟩
theorem rule_810702b3ed5d_9 (e : Evidence) :
    review check_810702b3ed5d_9 e = .recorded ↔ e.scope check_810702b3ed5d_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_810702b3ed5d_9 e = .yes ∧ e.record check_810702b3ed5d_9.action = .yes ∧
      e.follows check_810702b3ed5d_9.basis check_810702b3ed5d_9.action = .yes :=
  recorded_iff check_810702b3ed5d_9 e
example : tests check_810702b3ed5d_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第十二条（节选）　常务委员会举行会议的时候，召开全体会议和分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_4a0f2003a56d_12 : Rule :=
  ⟨"常务委员会举行会议的时候，召开全体会议和分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_4a0f2003a56d_12 (e : Evidence) :
    review check_4a0f2003a56d_12 e = .recorded ↔ e.scope check_4a0f2003a56d_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4a0f2003a56d_12 e = .yes ∧ e.record check_4a0f2003a56d_12.action = .yes ∧
      e.follows check_4a0f2003a56d_12.basis check_4a0f2003a56d_12.action = .yes :=
  recorded_iff check_4a0f2003a56d_12 e
example : tests check_4a0f2003a56d_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第三十二条（节选）　省人民代表大会代表向大会提出的建议、批评和意见，以及提出的议案经主席团决定作为建议、批评和意见处理的，按照《福建省人民代表大会代表建议、批评和意见办理工作规定》办理。
明示办理依据和办理记录
-/
def check_5c39907991c8_32 : Rule :=
  ⟨"省人民代表大会代表向大会提出的建议、批评和意见，以及提出的议案经主席团决定作为建议、批评和意见处理的，", .standard, "按照《福建省人民代表大会代表建议、批评和意见办理工作规定》", "办理"⟩
theorem rule_5c39907991c8_32 (e : Evidence) :
    review check_5c39907991c8_32 e = .recorded ↔ e.scope check_5c39907991c8_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5c39907991c8_32 e = .yes ∧ e.record check_5c39907991c8_32.action = .yes ∧
      e.follows check_5c39907991c8_32.basis check_5c39907991c8_32.action = .yes :=
  recorded_iff check_5c39907991c8_32 e
example : tests check_5c39907991c8_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第二十三条（节选）　工商业联合会按照法律、法规和章程规定，协助政府开展优化营商环境的服务和指导工作，探索建立适应市场主体发展需要的服务载体和机制，发挥宣传政策、反映诉求、维护权益的作用。
明示办理依据和办理记录
-/
def check_4cd3ec951b68_23 : Rule :=
  ⟨"工商业联合会", .standard, "按照法律、法规和章程规定", "协助政府开展优化营商环境的服务和指导工作，探索建立适应市场主体发展需要的服务载体和机制，发挥宣传政策、反映诉求、维护权益的作用"⟩
theorem rule_4cd3ec951b68_23 (e : Evidence) :
    review check_4cd3ec951b68_23 e = .recorded ↔ e.scope check_4cd3ec951b68_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4cd3ec951b68_23 e = .yes ∧ e.record check_4cd3ec951b68_23.action = .yes ∧
      e.follows check_4cd3ec951b68_23.basis check_4cd3ec951b68_23.action = .yes :=
  recorded_iff check_4cd3ec951b68_23 e
example : tests check_4cd3ec951b68_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第十一条（节选）　散装水泥专用汽车、混凝土搅拌运输车、混凝土泵车、预拌砂浆运输车、流动罐自装卸运输车的公路及桥梁通行费，根据国家鼓励发展散装水泥的政策，享受优惠。
明示办理依据和办理记录
-/
def check_c40d9fef15ef_11 : Rule :=
  ⟨"散装水泥专用汽车、混凝土搅拌运输车、混凝土泵车、预拌砂浆运输车、流动罐自装卸运输车的公路及桥梁通行费，", .standard, "根据国家鼓励发展散装水泥的政策", "享受优惠"⟩
theorem rule_c40d9fef15ef_11 (e : Evidence) :
    review check_c40d9fef15ef_11 e = .recorded ↔ e.scope check_c40d9fef15ef_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c40d9fef15ef_11 e = .yes ∧ e.record check_c40d9fef15ef_11.action = .yes ∧
      e.follows check_c40d9fef15ef_11.basis check_c40d9fef15ef_11.action = .yes :=
  recorded_iff check_c40d9fef15ef_11 e
example : tests check_c40d9fef15ef_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第八条（节选）　农民向国家缴纳的资源费，按照法律、法规、规章规定的计征标准缴纳。
明示办理依据和办理记录
-/
def check_0e82387f850e_8 : Rule :=
  ⟨"农民向国家缴纳的资源费，", .standard, "按照法律、法规、规章规定的计征标准", "缴纳"⟩
theorem rule_0e82387f850e_8 (e : Evidence) :
    review check_0e82387f850e_8 e = .recorded ↔ e.scope check_0e82387f850e_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0e82387f850e_8 e = .yes ∧ e.record check_0e82387f850e_8.action = .yes ∧
      e.follows check_0e82387f850e_8.basis check_0e82387f850e_8.action = .yes :=
  recorded_iff check_0e82387f850e_8 e
example : tests check_0e82387f850e_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第十四条（节选）　村提留、乡统筹费以及农村义务工和劳动积累工的使用，按照国务院《农民承担费用和劳务管理条例》和《福建省农民承担费用和劳务管理规定》执行。
明示办理依据和办理记录
-/
def check_0e82387f850e_14 : Rule :=
  ⟨"村提留、乡统筹费以及农村义务工和劳动积累工的使用，", .standard, "按照国务院《农民承担费用和劳务管理条例》和《福建省农民承担费用和劳务管理规定》", "执行"⟩
theorem rule_0e82387f850e_14 (e : Evidence) :
    review check_0e82387f850e_14 e = .recorded ↔ e.scope check_0e82387f850e_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0e82387f850e_14 e = .yes ∧ e.record check_0e82387f850e_14.action = .yes ∧
      e.follows check_0e82387f850e_14.basis check_0e82387f850e_14.action = .yes :=
  recorded_iff check_0e82387f850e_14 e
example : tests check_0e82387f850e_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第七条（节选）　人大专门委员会、人大常委会工作机构，在人大常委会的领导下，按照职责分工具体承担相关规范性文件的审查工作。
授权范围和办理记录
-/
def check_74d45ed4ac3e_7 : Rule :=
  ⟨"人大专门委员会、人大常委会工作机构，在人大常委会的领导下，", .authorization, "按照职责分工", "具体承担相关规范性文件的审查工作"⟩
theorem rule_74d45ed4ac3e_7 (e : Evidence) :
    review check_74d45ed4ac3e_7 e = .recorded ↔ e.scope check_74d45ed4ac3e_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_74d45ed4ac3e_7 e = .yes ∧ e.record check_74d45ed4ac3e_7.action = .yes ∧
      e.follows check_74d45ed4ac3e_7.basis check_74d45ed4ac3e_7.action = .yes :=
  recorded_iff check_74d45ed4ac3e_7 e
example : tests check_74d45ed4ac3e_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第十三条（节选）　县级以上地方各级人大常委会依法审查备案的规范性文件，研究处理有关国家机关、社会组织、企业事业单位或者公民提出的审查要求或者审查建议，根据需要组织专项审查或者开展联合审查。
所据情况和办理记录
-/
def check_74d45ed4ac3e_13 : Rule :=
  ⟨"县级以上地方各级人大常委会依法审查备案的规范性文件，研究处理有关国家机关、社会组织、企业事业单位或者公民提出的审查要求或者审查建议，", .circumstance, "根据需要", "组织专项审查或者开展联合审查"⟩
theorem rule_74d45ed4ac3e_13 (e : Evidence) :
    review check_74d45ed4ac3e_13 e = .recorded ↔ e.scope check_74d45ed4ac3e_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_74d45ed4ac3e_13 e = .yes ∧ e.record check_74d45ed4ac3e_13.action = .yes ∧
      e.follows check_74d45ed4ac3e_13.basis check_74d45ed4ac3e_13.action = .yes :=
  recorded_iff check_74d45ed4ac3e_13 e
example : tests check_74d45ed4ac3e_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第八条（节选）　工资总额的组成按照国家统计局的统一规定执行。
明示办理依据和办理记录
-/
def check_0bf2f3cfdc27_8 : Rule :=
  ⟨"工资总额的组成", .standard, "按照国家统计局的统一规定", "执行"⟩
theorem rule_0bf2f3cfdc27_8 (e : Evidence) :
    review check_0bf2f3cfdc27_8 e = .recorded ↔ e.scope check_0bf2f3cfdc27_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0bf2f3cfdc27_8 e = .yes ∧ e.record check_0bf2f3cfdc27_8.action = .yes ∧
      e.follows check_0bf2f3cfdc27_8.basis check_0bf2f3cfdc27_8.action = .yes :=
  recorded_iff check_0bf2f3cfdc27_8 e
example : tests check_0bf2f3cfdc27_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第二条（节选）　县级以上农业、林业、渔业、水利水电、气象、农机等行政部门（以下统称农业技术推广行政部门）在同级人民政府的领导下，按照各自的职责，负责本行政区域内有关的农业技术推广工作。
授权范围和办理记录
-/
def check_80597f834cfb_2 : Rule :=
  ⟨"县级以上农业、林业、渔业、水利水电、气象、农机等行政部门（以下统称农业技术推广行政部门）在同级人民政府的领导下，", .authorization, "按照各自的职责", "负责本行政区域内有关的农业技术推广工作"⟩
theorem rule_80597f834cfb_2 (e : Evidence) :
    review check_80597f834cfb_2 e = .recorded ↔ e.scope check_80597f834cfb_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_80597f834cfb_2 e = .yes ∧ e.record check_80597f834cfb_2.action = .yes ∧
      e.follows check_80597f834cfb_2.basis check_80597f834cfb_2.action = .yes :=
  recorded_iff check_80597f834cfb_2 e
example : tests check_80597f834cfb_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第二条（节选）　常务委员会依据监督法等法律、法规和本办法行使监督职权。
明示办理依据和办理记录
-/
def check_0b08bedcdc43_2 : Rule :=
  ⟨"常务委员会", .standard, "依据监督法等法律、法规和本办法", "行使监督职权"⟩
theorem rule_0b08bedcdc43_2 (e : Evidence) :
    review check_0b08bedcdc43_2 e = .recorded ↔ e.scope check_0b08bedcdc43_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0b08bedcdc43_2 e = .yes ∧ e.record check_0b08bedcdc43_2.action = .yes ∧
      e.follows check_0b08bedcdc43_2.basis check_0b08bedcdc43_2.action = .yes :=
  recorded_iff check_0b08bedcdc43_2 e
example : tests check_0b08bedcdc43_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第二十四条（节选）　常务委员会根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《福建省预算审查监督条例》，确定对决算草案和预算执行情况报告的重点审查内容。
明示办理依据和办理记录
-/
def check_0b08bedcdc43_24 : Rule :=
  ⟨"常务委员会", .standard, "根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《福建省预算审查监督条例》", "确定对决算草案和预算执行情况报告的重点审查内容"⟩
theorem rule_0b08bedcdc43_24 (e : Evidence) :
    review check_0b08bedcdc43_24 e = .recorded ↔ e.scope check_0b08bedcdc43_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0b08bedcdc43_24 e = .yes ∧ e.record check_0b08bedcdc43_24.action = .yes ∧
      e.follows check_0b08bedcdc43_24.basis check_0b08bedcdc43_24.action = .yes :=
  recorded_iff check_0b08bedcdc43_24 e
example : tests check_0b08bedcdc43_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第四条（节选）　各级残疾人联合会代表残疾人的共同利益，维护残疾人的合法权益，依照法律、法规、章程或者接受政府委托，开展残疾人工作，为残疾人服务。
授权范围和办理记录
-/
def check_1b7ae0a399a8_4 : Rule :=
  ⟨"各级残疾人联合会代表残疾人的共同利益，维护残疾人的合法权益，", .authorization, "依照法律、法规、章程或者接受政府委托", "开展残疾人工作，为残疾人服务"⟩
theorem rule_1b7ae0a399a8_4 (e : Evidence) :
    review check_1b7ae0a399a8_4 e = .recorded ↔ e.scope check_1b7ae0a399a8_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1b7ae0a399a8_4 e = .yes ∧ e.record check_1b7ae0a399a8_4.action = .yes ∧
      e.follows check_1b7ae0a399a8_4.basis check_1b7ae0a399a8_4.action = .yes :=
  recorded_iff check_1b7ae0a399a8_4 e
example : tests check_1b7ae0a399a8_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第二十五条（节选）　工程监理单位的法定代表人、总监理工程师及有关工程监理人员，按照各自的职责对所监理的工程施工质量承担相应的监理责任。
授权范围和办理记录
-/
def check_e9cdd2da3691_25 : Rule :=
  ⟨"工程监理单位的法定代表人、总监理工程师及有关工程监理人员，", .authorization, "按照各自的职责", "对所监理的工程施工质量承担相应的监理责任"⟩
theorem rule_e9cdd2da3691_25 (e : Evidence) :
    review check_e9cdd2da3691_25 e = .recorded ↔ e.scope check_e9cdd2da3691_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e9cdd2da3691_25 e = .yes ∧ e.record check_e9cdd2da3691_25.action = .yes ∧
      e.follows check_e9cdd2da3691_25.basis check_e9cdd2da3691_25.action = .yes :=
  recorded_iff check_e9cdd2da3691_25 e
example : tests check_e9cdd2da3691_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第十六条（节选）　乡（镇）村镇建设管理站按照村镇规划要求，确定建设项目用地位置和范围并提出建设工程规划设计要求。
明示办理依据和办理记录
-/
def check_75a7ddc08d4e_16 : Rule :=
  ⟨"乡（镇）村镇建设管理站", .standard, "按照村镇规划要求", "确定建设项目用地位置和范围并提出建设工程规划设计要求"⟩
theorem rule_75a7ddc08d4e_16 (e : Evidence) :
    review check_75a7ddc08d4e_16 e = .recorded ↔ e.scope check_75a7ddc08d4e_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_75a7ddc08d4e_16 e = .yes ∧ e.record check_75a7ddc08d4e_16.action = .yes ∧
      e.follows check_75a7ddc08d4e_16.basis check_75a7ddc08d4e_16.action = .yes :=
  recorded_iff check_75a7ddc08d4e_16 e
example : tests check_75a7ddc08d4e_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第十八条（节选）　核心保护区和一般控制区的范围，按照武夷山国家公园总体规划确定。
明示办理依据和办理记录
-/
def check_3111ea86d4ef_18 : Rule :=
  ⟨"核心保护区和一般控制区的范围，", .standard, "按照武夷山国家公园总体规划", "确定"⟩
theorem rule_3111ea86d4ef_18 (e : Evidence) :
    review check_3111ea86d4ef_18 e = .recorded ↔ e.scope check_3111ea86d4ef_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3111ea86d4ef_18 e = .yes ∧ e.record check_3111ea86d4ef_18.action = .yes ∧
      e.follows check_3111ea86d4ef_18.basis check_3111ea86d4ef_18.action = .yes :=
  recorded_iff check_3111ea86d4ef_18 e
example : tests check_3111ea86d4ef_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第九条（节选）　设区的市、县（市、区）人民政府水行政主管部门会同发展和改革等有关部门和下一级有关人民政府，依据上一级区域水资源综合规划和所在河流的流域综合规划，依法编制本行政区域的水资源综合规划，报同级人民政府批准，并报上一级人民政府水行政主管部门备案。
明示办理依据和办理记录
-/
def check_2cd644869775_9 : Rule :=
  ⟨"设区的市、县（市、区）人民政府水行政主管部门会同发展和改革等有关部门和下一级有关人民政府，", .standard, "依据上一级区域水资源综合规划和所在河流的流域综合规划", "依法编制本行政区域的水资源综合规划，报同级人民政府批准，并报上一级人民政府水行政主管部门备案"⟩
theorem rule_2cd644869775_9 (e : Evidence) :
    review check_2cd644869775_9 e = .recorded ↔ e.scope check_2cd644869775_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2cd644869775_9 e = .yes ∧ e.record check_2cd644869775_9.action = .yes ∧
      e.follows check_2cd644869775_9.basis check_2cd644869775_9.action = .yes :=
  recorded_iff check_2cd644869775_9 e
example : tests check_2cd644869775_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第四条（节选）　县级以上地方人民政府发改、财政、科技、市场监管以及其他有关部门按照各自职责，依法做好种子管理相关工作。
授权范围和办理记录
-/
def check_8bdf4ba8a836_4 : Rule :=
  ⟨"县级以上地方人民政府发改、财政、科技、市场监管以及其他有关部门", .authorization, "按照各自职责", "依法做好种子管理相关工作"⟩
theorem rule_8bdf4ba8a836_4 (e : Evidence) :
    review check_8bdf4ba8a836_4 e = .recorded ↔ e.scope check_8bdf4ba8a836_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8bdf4ba8a836_4 e = .yes ∧ e.record check_8bdf4ba8a836_4.action = .yes ∧
      e.follows check_8bdf4ba8a836_4.basis check_8bdf4ba8a836_4.action = .yes :=
  recorded_iff check_8bdf4ba8a836_4 e
example : tests check_8bdf4ba8a836_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第五条（节选）　预算部门依照财务隶属关系对所属预算单位的财务收支情况实施监督。
所据情况和办理记录
-/
def check_69957600e75c_5 : Rule :=
  ⟨"预算部门", .circumstance, "依照财务隶属关系对所属预算单位的财务收支情况", "实施监督"⟩
theorem rule_69957600e75c_5 (e : Evidence) :
    review check_69957600e75c_5 e = .recorded ↔ e.scope check_69957600e75c_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_69957600e75c_5 e = .yes ∧ e.record check_69957600e75c_5.action = .yes ∧
      e.follows check_69957600e75c_5.basis check_69957600e75c_5.action = .yes :=
  recorded_iff check_69957600e75c_5 e
example : tests check_69957600e75c_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第七条（节选）　县级以上地方人民政府其他有关部门，按照各自的职责分工，负责有关的防洪工作。
授权范围和办理记录
-/
def check_f0948cd3f72e_7 : Rule :=
  ⟨"县级以上地方人民政府其他有关部门，", .authorization, "按照各自的职责分工", "负责有关的防洪工作"⟩
theorem rule_f0948cd3f72e_7 (e : Evidence) :
    review check_f0948cd3f72e_7 e = .recorded ↔ e.scope check_f0948cd3f72e_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f0948cd3f72e_7 e = .yes ∧ e.record check_f0948cd3f72e_7.action = .yes ∧
      e.follows check_f0948cd3f72e_7.basis check_f0948cd3f72e_7.action = .yes :=
  recorded_iff check_f0948cd3f72e_7 e
example : tests check_f0948cd3f72e_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第十六条（节选）　县级以上地方人民政府文化主管部门根据评审委员会的审议意见和公示处理结果，拟定本级代表性项目名录，报同级人民政府批准并公布。
所据情况和办理记录
-/
def check_a7b32e078eb1_16 : Rule :=
  ⟨"县级以上地方人民政府文化主管部门", .circumstance, "根据评审委员会的审议意见和公示处理结果", "拟定本级代表性项目名录，报同级人民政府批准并公布"⟩
theorem rule_a7b32e078eb1_16 (e : Evidence) :
    review check_a7b32e078eb1_16 e = .recorded ↔ e.scope check_a7b32e078eb1_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a7b32e078eb1_16 e = .yes ∧ e.record check_a7b32e078eb1_16.action = .yes ∧
      e.follows check_a7b32e078eb1_16.basis check_a7b32e078eb1_16.action = .yes :=
  recorded_iff check_a7b32e078eb1_16 e
example : tests check_a7b32e078eb1_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
