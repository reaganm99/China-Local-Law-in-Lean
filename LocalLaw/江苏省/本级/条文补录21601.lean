import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第一百零四条（节选）　不动产登记机构登记错误给他人造成损害，依照法律规定承担赔偿责任。
明确转引的办理依据及事项
-/
def check_4b6702646b86_104 : Rule :=
  ⟨"不动产登记机构登记错误给他人造成损害，", "法律规定", "承担赔偿责任", .direct⟩
theorem rule_4b6702646b86_104 (e : Evidence) :
    documented check_4b6702646b86_104 e = true ↔ e.sameVersion = true ∧ e.inScope check_4b6702646b86_104.matter = .yes ∧
      e.identified check_4b6702646b86_104.basis = .yes ∧ e.fits check_4b6702646b86_104.matter check_4b6702646b86_104.basis = .yes ∧
      condition check_4b6702646b86_104.mode e = true ∧ e.performed check_4b6702646b86_104.basis check_4b6702646b86_104.action = .yes :=
  documented_iff check_4b6702646b86_104 e
example : tests check_4b6702646b86_104 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第三十五条（节选）　税务机关应当依法按时足额征收用人单位和职工个人应当缴纳的基本医疗保险费，按照规定征收城乡居民基本医疗保险费。
明确转引的办理依据及事项
-/
def check_270edf5e71bd_35 : Rule :=
  ⟨"税务机关应当依法按时足额征收用人单位和职工个人应当缴纳的基本医疗保险费，", "照规定", "征收城乡居民基本医疗保险费", .direct⟩
theorem rule_270edf5e71bd_35 (e : Evidence) :
    documented check_270edf5e71bd_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_270edf5e71bd_35.matter = .yes ∧
      e.identified check_270edf5e71bd_35.basis = .yes ∧ e.fits check_270edf5e71bd_35.matter check_270edf5e71bd_35.basis = .yes ∧
      condition check_270edf5e71bd_35.mode e = true ∧ e.performed check_270edf5e71bd_35.basis check_270edf5e71bd_35.action = .yes :=
  documented_iff check_270edf5e71bd_35 e
example : tests check_270edf5e71bd_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第二十三条（节选）　农业生产中直接用于作物种植和畜禽水产养殖等设施用地（以下称设施农业用地）管理，按照国家和省有关规定执行。
明确转引的办理依据及事项
-/
def check_9ab3ca9b6267_23 : Rule :=
  ⟨"农业生产中直接用于作物种植和畜禽水产养殖等设施用地（以下称设施农业用地）管理，", "国家和省有关规定", "执行", .direct⟩
theorem rule_9ab3ca9b6267_23 (e : Evidence) :
    documented check_9ab3ca9b6267_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_9ab3ca9b6267_23.matter = .yes ∧
      e.identified check_9ab3ca9b6267_23.basis = .yes ∧ e.fits check_9ab3ca9b6267_23.matter check_9ab3ca9b6267_23.basis = .yes ∧
      condition check_9ab3ca9b6267_23.mode e = true ∧ e.performed check_9ab3ca9b6267_23.basis check_9ab3ca9b6267_23.action = .yes :=
  documented_iff check_9ab3ca9b6267_23 e
example : tests check_9ab3ca9b6267_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第四十条（节选）　宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，依照法律和国家有关规定管理和使用；
明确转引的办理依据及事项
-/
def check_35d9f85b351c_40 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，", "法律和国家有关规定", "管理和使用", .direct⟩
theorem rule_35d9f85b351c_40 (e : Evidence) :
    documented check_35d9f85b351c_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_35d9f85b351c_40.matter = .yes ∧
      e.identified check_35d9f85b351c_40.basis = .yes ∧ e.fits check_35d9f85b351c_40.matter check_35d9f85b351c_40.basis = .yes ∧
      condition check_35d9f85b351c_40.mode e = true ∧ e.performed check_35d9f85b351c_40.basis check_35d9f85b351c_40.action = .yes :=
  documented_iff check_35d9f85b351c_40 e
example : tests check_35d9f85b351c_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第九条（节选）　其他设区的市、县（市、区）人民政府及其指定的部门按照省人民政府的要求，负责本行政区域内的核事故应急管理工作。
明确转引的办理依据及事项
-/
def check_933d4736365f_9 : Rule :=
  ⟨"其他设区的市、县（市、区）人民政府及其指定的部门", "省人民政府的要求", "负责本行政区域内的核事故应急管理工作", .direct⟩
theorem rule_933d4736365f_9 (e : Evidence) :
    documented check_933d4736365f_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_933d4736365f_9.matter = .yes ∧
      e.identified check_933d4736365f_9.basis = .yes ∧ e.fits check_933d4736365f_9.matter check_933d4736365f_9.basis = .yes ∧
      condition check_933d4736365f_9.mode e = true ∧ e.performed check_933d4736365f_9.basis check_933d4736365f_9.action = .yes :=
  documented_iff check_933d4736365f_9 e
example : tests check_933d4736365f_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第六十二条（节选）　饮用水应急水源或者备用水源的保护参照饮用水水源保护的相关规定执行。
参照办理的可比性及事项
-/
def check_68c7c935e7ba_62 : Rule :=
  ⟨"饮用水应急水源或者备用水源的保护", "饮用水水源保护的相关规定", "执行", .reference⟩
theorem rule_68c7c935e7ba_62 (e : Evidence) :
    documented check_68c7c935e7ba_62 e = true ↔ e.sameVersion = true ∧ e.inScope check_68c7c935e7ba_62.matter = .yes ∧
      e.identified check_68c7c935e7ba_62.basis = .yes ∧ e.fits check_68c7c935e7ba_62.matter check_68c7c935e7ba_62.basis = .yes ∧
      condition check_68c7c935e7ba_62.mode e = true ∧ e.performed check_68c7c935e7ba_62.basis check_68c7c935e7ba_62.action = .yes :=
  documented_iff check_68c7c935e7ba_62 e
example : tests check_68c7c935e7ba_62 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第九条（节选）　对在预防未成年人犯罪工作中有显著成绩的组织和个人，按照国家和省有关规定给予表彰、奖励。
明确转引的办理依据及事项
-/
def check_e484e80ff537_9 : Rule :=
  ⟨"对在预防未成年人犯罪工作中有显著成绩的组织和个人，", "国家和省有关规定", "给予表彰、奖励", .direct⟩
theorem rule_e484e80ff537_9 (e : Evidence) :
    documented check_e484e80ff537_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_e484e80ff537_9.matter = .yes ∧
      e.identified check_e484e80ff537_9.basis = .yes ∧ e.fits check_e484e80ff537_9.matter check_e484e80ff537_9.basis = .yes ∧
      condition check_e484e80ff537_9.mode e = true ∧ e.performed check_e484e80ff537_9.basis check_e484e80ff537_9.action = .yes :=
  documented_iff check_e484e80ff537_9 e
example : tests check_e484e80ff537_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
