import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第十七条（节选）　符合申请条件的村民，以户为单位向村级组织提出书面申请，并提供下列材料：（一）农村宅基地和建房（规划许可）申请表；（二）农村宅基地使用承诺书；（三）申请人身份证和家庭户口簿复印件；（四）房屋设计图纸。
列举事项的分项归属
-/
def check_76cfd516c917_17 : Rule :=
  ⟨"符合申请条件的村民，以户为单位向村级组织提出书面申请，并提供下列材料：", .candidate, ["农村宅基地和建房（规划许可）申请表", "农村宅基地使用承诺书", "申请人身份证和家庭户口簿复印件", "房屋设计图纸"]⟩
theorem rule_76cfd516c917_17 (e : Evidence) :
    confirmed check_76cfd516c917_17 e = true ↔ e.sameCase = true ∧ e.common check_76cfd516c917_17.head = .yes ∧
      (∃ s ∈ check_76cfd516c917_17.items, matched check_76cfd516c917_17 e s = true) ∧
      (requiresAll check_76cfd516c917_17.mode = true → ∀ s ∈ check_76cfd516c917_17.items, accounted check_76cfd516c917_17 e s = true) :=
  confirmed_iff check_76cfd516c917_17 e
set_option maxRecDepth 4096 in
example : tests check_76cfd516c917_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第二十四条（节选）　确有以下两类情形的，可以申请建设：（一）原有合法来源农村宅基地上村民自建房的改建、扩建和翻建，由乡（镇）人民政府征求市、县人民政府自然资源部门意见后，依照本条例相关规定审核；（二）村庄集体存量建设用地上农村公益事业和基础设施建设，可以在与在编的国土空间规划衔接的基础上，由规划许可审批部门审核。
列举事项的分项归属
-/
def check_76cfd516c917_24 : Rule :=
  ⟨"确有以下两类情形的，可以申请建设：", .candidate, ["原有合法来源农村宅基地上村民自建房的改建、扩建和翻建，由乡（镇）人民政府征求市、县人民政府自然资源部门意见后，依照本条例相关规定审核", "村庄集体存量建设用地上农村公益事业和基础设施建设，可以在与在编的国土空间规划衔接的基础上，由规划许可审批部门审核"]⟩
theorem rule_76cfd516c917_24 (e : Evidence) :
    confirmed check_76cfd516c917_24 e = true ↔ e.sameCase = true ∧ e.common check_76cfd516c917_24.head = .yes ∧
      (∃ s ∈ check_76cfd516c917_24.items, matched check_76cfd516c917_24 e s = true) ∧
      (requiresAll check_76cfd516c917_24.mode = true → ∀ s ∈ check_76cfd516c917_24.items, accounted check_76cfd516c917_24 e s = true) :=
  confirmed_iff check_76cfd516c917_24 e
set_option maxRecDepth 4096 in
example : tests check_76cfd516c917_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第八条（节选）　依法从事下列活动的，可以申请设立农民专业合作社：（一）种植业、养殖业；（二）农产品销售、加工、贮藏、运输；（三）农业生态休闲观光和民俗旅游；（四）农民家庭手工业；（五）农业机械作业服务；（六）农业技术推广应用及服务；（七）农村资金互助；（八）其他。
列举事项的分项归属
-/
def check_e843eefbe43f_8 : Rule :=
  ⟨"依法从事下列活动的，可以申请设立农民专业合作社：", .candidate, ["种植业、养殖业", "农产品销售、加工、贮藏、运输", "农业生态休闲观光和民俗旅游", "农民家庭手工业", "农业机械作业服务", "农业技术推广应用及服务", "农村资金互助", "其他"]⟩
theorem rule_e843eefbe43f_8 (e : Evidence) :
    confirmed check_e843eefbe43f_8 e = true ↔ e.sameCase = true ∧ e.common check_e843eefbe43f_8.head = .yes ∧
      (∃ s ∈ check_e843eefbe43f_8.items, matched check_e843eefbe43f_8 e s = true) ∧
      (requiresAll check_e843eefbe43f_8.mode = true → ∀ s ∈ check_e843eefbe43f_8.items, accounted check_e843eefbe43f_8 e s = true) :=
  confirmed_iff check_e843eefbe43f_8 e
set_option maxRecDepth 4096 in
example : tests check_e843eefbe43f_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第二十六条（节选）　发展新型墙体材料专项资金用于下列事项：（一）新型墙体材料生产技术改造和设备更新的贴息和补助；（二）新型墙体材料新产品、新工艺及应用技术的研究开发和推广应用补助；（三）新型墙体材料示范项目和农村新型墙体材料示范房建设及示范工程的补贴；（四）发展新型墙体材料的宣传和培训；（五）与发展新型墙体材料有关的其他支出。
列举事项的分项归属
-/
def check_fa05841297a5_26 : Rule :=
  ⟨"发展新型墙体材料专项资金用于下列事项：", .candidate, ["新型墙体材料生产技术改造和设备更新的贴息和补助", "新型墙体材料新产品、新工艺及应用技术的研究开发和推广应用补助", "新型墙体材料示范项目和农村新型墙体材料示范房建设及示范工程的补贴", "发展新型墙体材料的宣传和培训", "与发展新型墙体材料有关的其他支出"]⟩
theorem rule_fa05841297a5_26 (e : Evidence) :
    confirmed check_fa05841297a5_26 e = true ↔ e.sameCase = true ∧ e.common check_fa05841297a5_26.head = .yes ∧
      (∃ s ∈ check_fa05841297a5_26.items, matched check_fa05841297a5_26 e s = true) ∧
      (requiresAll check_fa05841297a5_26.mode = true → ∀ s ∈ check_fa05841297a5_26.items, accounted check_fa05841297a5_26 e s = true) :=
  confirmed_iff check_fa05841297a5_26 e
set_option maxRecDepth 4096 in
example : tests check_fa05841297a5_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第十三条（节选）　市、县（市、区）商业网点主管部门的职责：（一）贯彻有关商业网点规划、建设、使用和管理的法律、法规、方针、政策；（二）会同城乡规划主管部门制定商业网点发展规划，会同有关部门编制商业网点建设计划。
职责清单中适用项目的记录
-/
def check_8a78364c442b_13 : Rule :=
  ⟨"市、县（市、区）商业网点主管部门的职责：", .role, ["贯彻有关商业网点规划、建设、使用和管理的法律、法规、方针、政策", "会同城乡规划主管部门制定商业网点发展规划，会同有关部门编制商业网点建设计划"]⟩
theorem rule_8a78364c442b_13 (e : Evidence) :
    confirmed check_8a78364c442b_13 e = true ↔ e.sameCase = true ∧ e.common check_8a78364c442b_13.head = .yes ∧
      (∃ s ∈ check_8a78364c442b_13.items, matched check_8a78364c442b_13 e s = true) ∧
      (requiresAll check_8a78364c442b_13.mode = true → ∀ s ∈ check_8a78364c442b_13.items, accounted check_8a78364c442b_13 e s = true) :=
  confirmed_iff check_8a78364c442b_13 e
set_option maxRecDepth 4096 in
example : tests check_8a78364c442b_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第二十三条（节选）　城市桥梁安全保护范围为：（一）跨越汾河桥梁的安全保护范围为桥梁主体垂直投影面及两侧各五十米范围内的区域，引桥垂直投影面及两侧各三十米范围内的区域；（二）跨越汾河以外水域桥梁的安全保护范围为桥梁主体垂直投影面及两侧各三十米范围内的区域；（三）人行天桥的安全保护范围为桥梁主体垂直投影面及两侧各五米范围内的区域；（四）涵洞、地下通道和跨越城市道路的桥梁、立交桥、高架桥的安全保护范围为相关城市道路红线范围内的区域。
列举事项的分项归属
-/
def check_51625aff058f_23 : Rule :=
  ⟨"城市桥梁安全保护范围为：", .candidate, ["跨越汾河桥梁的安全保护范围为桥梁主体垂直投影面及两侧各五十米范围内的区域，引桥垂直投影面及两侧各三十米范围内的区域", "跨越汾河以外水域桥梁的安全保护范围为桥梁主体垂直投影面及两侧各三十米范围内的区域", "人行天桥的安全保护范围为桥梁主体垂直投影面及两侧各五米范围内的区域", "涵洞、地下通道和跨越城市道路的桥梁、立交桥、高架桥的安全保护范围为相关城市道路红线范围内的区域"]⟩
theorem rule_51625aff058f_23 (e : Evidence) :
    confirmed check_51625aff058f_23 e = true ↔ e.sameCase = true ∧ e.common check_51625aff058f_23.head = .yes ∧
      (∃ s ∈ check_51625aff058f_23.items, matched check_51625aff058f_23 e s = true) ∧
      (requiresAll check_51625aff058f_23.mode = true → ∀ s ∈ check_51625aff058f_23.items, accounted check_51625aff058f_23 e s = true) :=
  confirmed_iff check_51625aff058f_23 e
set_option maxRecDepth 4096 in
example : tests check_51625aff058f_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第九条（节选）　财政投资评审的方式：（一）项目预、决（结）算全过程评审；（二）项目预、决（结）算单项评审；（三）项目现场跟踪评审或者抽样评审；（四）专项核查财政性资金使用情况；（五）其他方式。
列举事项的分项归属
-/
def check_e3a1147da111_9 : Rule :=
  ⟨"财政投资评审的方式：", .candidate, ["项目预、决（结）算全过程评审", "项目预、决（结）算单项评审", "项目现场跟踪评审或者抽样评审", "专项核查财政性资金使用情况", "其他方式"]⟩
theorem rule_e3a1147da111_9 (e : Evidence) :
    confirmed check_e3a1147da111_9 e = true ↔ e.sameCase = true ∧ e.common check_e3a1147da111_9.head = .yes ∧
      (∃ s ∈ check_e3a1147da111_9.items, matched check_e3a1147da111_9 e s = true) ∧
      (requiresAll check_e3a1147da111_9.mode = true → ∀ s ∈ check_e3a1147da111_9.items, accounted check_e3a1147da111_9 e s = true) :=
  confirmed_iff check_e3a1147da111_9 e
set_option maxRecDepth 4096 in
example : tests check_e3a1147da111_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
