import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第二条（节选）　法律法规对住宅物业管理有规定的，依照其规定执行。
转引依据与办理记录
-/
def check_594403bd1123_2 : Rule :=
  ⟨"法律法规对住宅物业管理有规定的，", "其规定", "执行", .direct⟩
theorem rule_594403bd1123_2 (e : Evidence) :
    documented check_594403bd1123_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_594403bd1123_2.matter = .yes ∧
      e.identified check_594403bd1123_2.basis = .yes ∧ e.fits check_594403bd1123_2.matter check_594403bd1123_2.basis = .yes ∧
      condition check_594403bd1123_2.mode e = true ∧ e.performed check_594403bd1123_2.basis check_594403bd1123_2.action = .yes :=
  documented_iff check_594403bd1123_2 e
example : tests check_594403bd1123_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第七条（节选）　住宅物业管理区域的划分依据本省有关规定执行。
转引依据与办理记录
-/
def check_594403bd1123_7 : Rule :=
  ⟨"住宅物业管理区域的划分", "本省有关规定", "执行", .direct⟩
theorem rule_594403bd1123_7 (e : Evidence) :
    documented check_594403bd1123_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_594403bd1123_7.matter = .yes ∧
      e.identified check_594403bd1123_7.basis = .yes ∧ e.fits check_594403bd1123_7.matter check_594403bd1123_7.basis = .yes ∧
      condition check_594403bd1123_7.mode e = true ∧ e.performed check_594403bd1123_7.basis check_594403bd1123_7.action = .yes :=
  documented_iff check_594403bd1123_7 e
example : tests check_594403bd1123_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第三十条（节选）　住宅物业、与单幢住宅楼结构相连的非住宅物业的业主应当按照国家和本省有关规定交存、使用建筑物及其附属设施的维修资金。
转引依据与办理记录
-/
def check_594403bd1123_30 : Rule :=
  ⟨"住宅物业、与单幢住宅楼结构相连的非住宅物业的业主应当", "国家和本省有关规定", "交存、使用建筑物及其附属设施的维修资金", .direct⟩
theorem rule_594403bd1123_30 (e : Evidence) :
    documented check_594403bd1123_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_594403bd1123_30.matter = .yes ∧
      e.identified check_594403bd1123_30.basis = .yes ∧ e.fits check_594403bd1123_30.matter check_594403bd1123_30.basis = .yes ∧
      condition check_594403bd1123_30.mode e = true ∧ e.performed check_594403bd1123_30.basis check_594403bd1123_30.action = .yes :=
  documented_iff check_594403bd1123_30 e
example : tests check_594403bd1123_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第十七条（节选）　新建、改建、扩建居民住宅区、异地搬迁安置点，应当按照有关规定、标准，规划和建设配套的公共文化设施。
转引依据与办理记录
-/
def check_0d34c929c5ad_17 : Rule :=
  ⟨"新建、改建、扩建居民住宅区、异地搬迁安置点，应当", "有关规定、标准", "规划和建设配套的公共文化设施", .direct⟩
theorem rule_0d34c929c5ad_17 (e : Evidence) :
    documented check_0d34c929c5ad_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_0d34c929c5ad_17.matter = .yes ∧
      e.identified check_0d34c929c5ad_17.basis = .yes ∧ e.fits check_0d34c929c5ad_17.matter check_0d34c929c5ad_17.basis = .yes ∧
      condition check_0d34c929c5ad_17.mode e = true ∧ e.performed check_0d34c929c5ad_17.basis check_0d34c929c5ad_17.action = .yes :=
  documented_iff check_0d34c929c5ad_17 e
example : tests check_0d34c929c5ad_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第六条（节选）　合作市行政区域内的单位和有劳动能力的公民，应当按照法律法规规定，履行植树义务。
转引依据与办理记录
-/
def check_7ff6ed31e8b0_6 : Rule :=
  ⟨"合作市行政区域内的单位和有劳动能力的公民，应当", "法律法规规定", "履行植树义务", .direct⟩
theorem rule_7ff6ed31e8b0_6 (e : Evidence) :
    documented check_7ff6ed31e8b0_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_7ff6ed31e8b0_6.matter = .yes ∧
      e.identified check_7ff6ed31e8b0_6.basis = .yes ∧ e.fits check_7ff6ed31e8b0_6.matter check_7ff6ed31e8b0_6.basis = .yes ∧
      condition check_7ff6ed31e8b0_6.mode e = true ∧ e.performed check_7ff6ed31e8b0_6.basis check_7ff6ed31e8b0_6.action = .yes :=
  documented_iff check_7ff6ed31e8b0_6 e
example : tests check_7ff6ed31e8b0_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第八条（节选）　自治州、合作市人民政府应当加强宣传，提高公民爱护森林、保护森林的意识，对绿化工作作出显著成绩的单位或者个人按照有关规定给予表彰和奖励。
转引依据与办理记录
-/
def check_7ff6ed31e8b0_8 : Rule :=
  ⟨"自治州、合作市人民政府应当加强宣传，提高公民爱护森林、保护森林的意识，对绿化工作作出显著成绩的单位或者个人", "有关规定", "给予表彰和奖励", .direct⟩
theorem rule_7ff6ed31e8b0_8 (e : Evidence) :
    documented check_7ff6ed31e8b0_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_7ff6ed31e8b0_8.matter = .yes ∧
      e.identified check_7ff6ed31e8b0_8.basis = .yes ∧ e.fits check_7ff6ed31e8b0_8.matter check_7ff6ed31e8b0_8.basis = .yes ∧
      condition check_7ff6ed31e8b0_8.mode e = true ∧ e.performed check_7ff6ed31e8b0_8.basis check_7ff6ed31e8b0_8.action = .yes :=
  documented_iff check_7ff6ed31e8b0_8 e
example : tests check_7ff6ed31e8b0_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第二十二条（节选）　森林资源权属的确认和登记、林木、林地所有权和使用权争议处理，依照《中华人民共和国民法典》《中华人民共和国森林法》《中华人民共和国土地管理法》及相关法律法规的规定执行。
转引依据与办理记录
-/
def check_7ff6ed31e8b0_22 : Rule :=
  ⟨"森林资源权属的确认和登记、林木、林地所有权和使用权争议处理，", "《中华人民共和国民法典》《中华人民共和国森林法》《中华人民共和国土地管理法》及相关法律法规的规定", "执行", .direct⟩
theorem rule_7ff6ed31e8b0_22 (e : Evidence) :
    documented check_7ff6ed31e8b0_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_7ff6ed31e8b0_22.matter = .yes ∧
      e.identified check_7ff6ed31e8b0_22.basis = .yes ∧ e.fits check_7ff6ed31e8b0_22.matter check_7ff6ed31e8b0_22.basis = .yes ∧
      condition check_7ff6ed31e8b0_22.mode e = true ∧ e.performed check_7ff6ed31e8b0_22.basis check_7ff6ed31e8b0_22.action = .yes :=
  documented_iff check_7ff6ed31e8b0_22 e
example : tests check_7ff6ed31e8b0_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第二十一条（节选）　热用户应当按照供热用热合同约定及时交付热费。
转引依据与办理记录
-/
def check_8b75c0677101_21 : Rule :=
  ⟨"热用户应当", "供热用热合同约定", "及时交付热费", .direct⟩
theorem rule_8b75c0677101_21 (e : Evidence) :
    documented check_8b75c0677101_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_8b75c0677101_21.matter = .yes ∧
      e.identified check_8b75c0677101_21.basis = .yes ∧ e.fits check_8b75c0677101_21.matter check_8b75c0677101_21.basis = .yes ∧
      condition check_8b75c0677101_21.mode e = true ∧ e.performed check_8b75c0677101_21.basis check_8b75c0677101_21.action = .yes :=
  documented_iff check_8b75c0677101_21 e
example : tests check_8b75c0677101_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第四十七条（节选）　自治州、洮河流域县（市）人民政府应当按照黄河流域生态保护和高质量发展规划、国土空间规划和生态环境分区管控的要求，调整产业结构，优化产业布局，推动产业转型升级，推进产业向高端化、绿色化、智能化、融合化方向发展，构建洮河流域绿色产业体系。
转引依据与办理记录
-/
def check_276f5d20afaa_47 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府应当", "黄河流域生态保护和高质量发展规划、国土空间规划和生态环境分区管控的要求", "调整产业结构，优化产业布局，推动产业转型升级，推进产业向高端化、绿色化、智能化、融合化方向发展，构建洮河流域绿色产业体系", .direct⟩
theorem rule_276f5d20afaa_47 (e : Evidence) :
    documented check_276f5d20afaa_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_276f5d20afaa_47.matter = .yes ∧
      e.identified check_276f5d20afaa_47.basis = .yes ∧ e.fits check_276f5d20afaa_47.matter check_276f5d20afaa_47.basis = .yes ∧
      condition check_276f5d20afaa_47.mode e = true ∧ e.performed check_276f5d20afaa_47.basis check_276f5d20afaa_47.action = .yes :=
  documented_iff check_276f5d20afaa_47 e
example : tests check_276f5d20afaa_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第二条（节选）　自治州行政区域内草原禁牧、休牧管理依照有关法律法规规定执行。
转引依据与办理记录
-/
def check_5d437548f3d9_2 : Rule :=
  ⟨"自治州行政区域内草原禁牧、休牧管理", "有关法律法规规定", "执行", .direct⟩
theorem rule_5d437548f3d9_2 (e : Evidence) :
    documented check_5d437548f3d9_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_5d437548f3d9_2.matter = .yes ∧
      e.identified check_5d437548f3d9_2.basis = .yes ∧ e.fits check_5d437548f3d9_2.matter check_5d437548f3d9_2.basis = .yes ∧
      condition check_5d437548f3d9_2.mode e = true ∧ e.performed check_5d437548f3d9_2.basis check_5d437548f3d9_2.action = .yes :=
  documented_iff check_5d437548f3d9_2 e
example : tests check_5d437548f3d9_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第二十九条（节选）　自治州、县（市）人民政府应当整合黄河文化资源，按照相关规划与规定要求，依法推进落实黄河国家文化公园甘南段建设任务，突出民俗文化、农耕文化、游牧文化、生态文化等特色黄河文化资源，构建黄河文化标识体系，推进文化甘南建设。
转引依据与办理记录
-/
def check_730c99375a64_29 : Rule :=
  ⟨"自治州、县（市）人民政府应当整合黄河文化资源，", "相关规划与规定要求", "依法推进落实黄河国家文化公园甘南段建设任务，突出民俗文化、农耕文化、游牧文化、生态文化等特色黄河文化资源，构建黄河文化标识体系，推进文化甘南建设", .direct⟩
theorem rule_730c99375a64_29 (e : Evidence) :
    documented check_730c99375a64_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_730c99375a64_29.matter = .yes ∧
      e.identified check_730c99375a64_29.basis = .yes ∧ e.fits check_730c99375a64_29.matter check_730c99375a64_29.basis = .yes ∧
      condition check_730c99375a64_29.mode e = true ∧ e.performed check_730c99375a64_29.basis check_730c99375a64_29.action = .yes :=
  documented_iff check_730c99375a64_29 e
example : tests check_730c99375a64_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第三十六条（节选）　州人民政府及其有关部门在编制涉及黄河文化保护的相关规划时，应当加强与三市（州）人民政府及其有关部门的沟通，根据黄河文化保护传承弘扬规划要求，做好规划目标的协调统一和规划措施的相互衔接，共同推进黄河文化区域一体化保护。
转引依据与办理记录
-/
def check_730c99375a64_36 : Rule :=
  ⟨"州人民政府及其有关部门在编制涉及黄河文化保护的相关规划时，应当加强与三市（州）人民政府及其有关部门的沟通，", "黄河文化保护传承弘扬规划要求", "做好规划目标的协调统一和规划措施的相互衔接，共同推进黄河文化区域一体化保护", .direct⟩
theorem rule_730c99375a64_36 (e : Evidence) :
    documented check_730c99375a64_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_730c99375a64_36.matter = .yes ∧
      e.identified check_730c99375a64_36.basis = .yes ∧ e.fits check_730c99375a64_36.matter check_730c99375a64_36.basis = .yes ∧
      condition check_730c99375a64_36.mode e = true ∧ e.performed check_730c99375a64_36.basis check_730c99375a64_36.action = .yes :=
  documented_iff check_730c99375a64_36 e
example : tests check_730c99375a64_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第四十五条（节选）　黄河文化保护专项基金依照法律法规的规定使用和管理，接受社会监督。
转引依据与办理记录
-/
def check_730c99375a64_45 : Rule :=
  ⟨"黄河文化保护专项基金", "法律法规的规定", "使用和管理，接受社会监督", .direct⟩
theorem rule_730c99375a64_45 (e : Evidence) :
    documented check_730c99375a64_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_730c99375a64_45.matter = .yes ∧
      e.identified check_730c99375a64_45.basis = .yes ∧ e.fits check_730c99375a64_45.matter check_730c99375a64_45.basis = .yes ∧
      condition check_730c99375a64_45.mode e = true ∧ e.performed check_730c99375a64_45.basis check_730c99375a64_45.action = .yes :=
  documented_iff check_730c99375a64_45 e
example : tests check_730c99375a64_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
