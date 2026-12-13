import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第四十七条（节选）　宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，按照法律和国家有关规定管理和使用；
明确转引的办理依据及事项
-/
def check_111af4b3a8ea_47 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，", "法律和国家有关规定", "管理和使用", .direct⟩
theorem rule_111af4b3a8ea_47 (e : Evidence) :
    documented check_111af4b3a8ea_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_111af4b3a8ea_47.matter = .yes ∧
      e.identified check_111af4b3a8ea_47.basis = .yes ∧ e.fits check_111af4b3a8ea_47.matter check_111af4b3a8ea_47.basis = .yes ∧
      condition check_111af4b3a8ea_47.mode e = true ∧ e.performed check_111af4b3a8ea_47.basis check_111af4b3a8ea_47.action = .yes :=
  documented_iff check_111af4b3a8ea_47 e
example : tests check_111af4b3a8ea_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第三十八条（节选）　对符合条件、向社会开放科研基础设施和大型仪器设备等科技资源的单位，按照有关规定予以补贴。
明确转引的办理依据及事项
-/
def check_f6a8a87281b7_38 : Rule :=
  ⟨"对符合条件、向社会开放科研基础设施和大型仪器设备等科技资源的单位，", "有关规定", "予以补贴", .direct⟩
theorem rule_f6a8a87281b7_38 (e : Evidence) :
    documented check_f6a8a87281b7_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_f6a8a87281b7_38.matter = .yes ∧
      e.identified check_f6a8a87281b7_38.basis = .yes ∧ e.fits check_f6a8a87281b7_38.matter check_f6a8a87281b7_38.basis = .yes ∧
      condition check_f6a8a87281b7_38.mode e = true ∧ e.performed check_f6a8a87281b7_38.basis check_f6a8a87281b7_38.action = .yes :=
  documented_iff check_f6a8a87281b7_38 e
example : tests check_f6a8a87281b7_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第二条（节选）　本行政区域内各级司法、行政执法机关的执法人员，在执法活动中造成的错案和执法过错，依照本条例追究责任。
明确转引的办理依据及事项
-/
def check_cf68aa3299a4_2 : Rule :=
  ⟨"本行政区域内各级司法、行政执法机关的执法人员，在执法活动中造成的错案和执法过错，", "本条例", "追究责任", .direct⟩
theorem rule_cf68aa3299a4_2 (e : Evidence) :
    documented check_cf68aa3299a4_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_cf68aa3299a4_2.matter = .yes ∧
      e.identified check_cf68aa3299a4_2.basis = .yes ∧ e.fits check_cf68aa3299a4_2.matter check_cf68aa3299a4_2.basis = .yes ∧
      condition check_cf68aa3299a4_2.mode e = true ∧ e.performed check_cf68aa3299a4_2.basis check_cf68aa3299a4_2.action = .yes :=
  documented_iff check_cf68aa3299a4_2 e
example : tests check_cf68aa3299a4_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第八条（节选）　各级人民政府对预防未成年人犯罪工作有显著成绩的组织和个人，按照国家和本省有关规定给予表彰和奖励。
明确转引的办理依据及事项
-/
def check_b7359f663cf3_8 : Rule :=
  ⟨"各级人民政府对预防未成年人犯罪工作有显著成绩的组织和个人，", "国家和本省有关规定", "给予表彰和奖励", .direct⟩
theorem rule_b7359f663cf3_8 (e : Evidence) :
    documented check_b7359f663cf3_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_b7359f663cf3_8.matter = .yes ∧
      e.identified check_b7359f663cf3_8.basis = .yes ∧ e.fits check_b7359f663cf3_8.matter check_b7359f663cf3_8.basis = .yes ∧
      condition check_b7359f663cf3_8.mode e = true ∧ e.performed check_b7359f663cf3_8.basis check_b7359f663cf3_8.action = .yes :=
  documented_iff check_b7359f663cf3_8 e
example : tests check_b7359f663cf3_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
