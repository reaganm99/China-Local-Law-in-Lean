import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第三十九条（节选）　违反本条例的规定，单位不办理住房公积金缴存登记或者不为职工办理住房公积金账户设立手续以及单位逾期不缴或者少缴住房公积金的，由公积金管理中心按照国务院《住房公积金管理条例》予以处理。
转引依据与办理记录
-/
def check_e181b4e11718_39 : Rule :=
  ⟨"违反本条例的规定，单位不办理住房公积金缴存登记或者不为职工办理住房公积金账户设立手续以及单位逾期不缴或者少缴住房公积金的，由公积金管理中心", "国务院《住房公积金管理条例》", "予以处理", .direct⟩
theorem rule_e181b4e11718_39 (e : Evidence) :
    documented check_e181b4e11718_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_e181b4e11718_39.matter = .yes ∧
      e.identified check_e181b4e11718_39.basis = .yes ∧ e.fits check_e181b4e11718_39.matter check_e181b4e11718_39.basis = .yes ∧
      condition check_e181b4e11718_39.mode e = true ∧ e.performed check_e181b4e11718_39.basis check_e181b4e11718_39.action = .yes :=
  documented_iff check_e181b4e11718_39 e
example : tests check_e181b4e11718_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第四十二条（节选）　全国人民代表大会代表和湖北省人民代表大会代表，就本市各方面工作向市人民代表大会及其常务委员会提出的建议，参照本条例办理。
参照依据与可比性记录
-/
def check_17f5b6d06518_42 : Rule :=
  ⟨"全国人民代表大会代表和湖北省人民代表大会代表，就本市各方面工作向市人民代表大会及其常务委员会提出的建议，", "本条例", "办理", .reference⟩
theorem rule_17f5b6d06518_42 (e : Evidence) :
    documented check_17f5b6d06518_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_17f5b6d06518_42.matter = .yes ∧
      e.identified check_17f5b6d06518_42.basis = .yes ∧ e.fits check_17f5b6d06518_42.matter check_17f5b6d06518_42.basis = .yes ∧
      condition check_17f5b6d06518_42.mode e = true ∧ e.performed check_17f5b6d06518_42.basis check_17f5b6d06518_42.action = .yes :=
  documented_iff check_17f5b6d06518_42 e
example : tests check_17f5b6d06518_42 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第五十二条（节选）　对于违反城市更新相关规定的行为，任何单位和个人有权向城市更新、规划、建设等部门投诉、举报，有关部门应当按照有关规定进行处理。
转引依据与办理记录
-/
def check_88e8154fb0b1_52 : Rule :=
  ⟨"对于违反城市更新相关规定的行为，任何单位和个人有权向城市更新、规划、建设等部门投诉、举报，有关部门应当", "有关规定", "进行处理", .direct⟩
theorem rule_88e8154fb0b1_52 (e : Evidence) :
    documented check_88e8154fb0b1_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_88e8154fb0b1_52.matter = .yes ∧
      e.identified check_88e8154fb0b1_52.basis = .yes ∧ e.fits check_88e8154fb0b1_52.matter check_88e8154fb0b1_52.basis = .yes ∧
      condition check_88e8154fb0b1_52.mode e = true ∧ e.performed check_88e8154fb0b1_52.basis check_88e8154fb0b1_52.action = .yes :=
  documented_iff check_88e8154fb0b1_52 e
example : tests check_88e8154fb0b1_52 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第二十六条（节选）　本条例第二条第二款规定以外的政府与社会资本合作项目的审计监督，参照本条例执行。
参照依据与可比性记录
-/
def check_d6ecd238b10b_26 : Rule :=
  ⟨"本条例第二条第二款规定以外的政府与社会资本合作项目的审计监督，", "本条例", "执行", .reference⟩
theorem rule_d6ecd238b10b_26 (e : Evidence) :
    documented check_d6ecd238b10b_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_d6ecd238b10b_26.matter = .yes ∧
      e.identified check_d6ecd238b10b_26.basis = .yes ∧ e.fits check_d6ecd238b10b_26.matter check_d6ecd238b10b_26.basis = .yes ∧
      condition check_d6ecd238b10b_26.mode e = true ∧ e.performed check_d6ecd238b10b_26.basis check_d6ecd238b10b_26.action = .yes :=
  documented_iff check_d6ecd238b10b_26 e
example : tests check_d6ecd238b10b_26 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第三十九条（节选）　武汉市人民政府可依据本条例制定或授权开发区管委会制定有关单项规定。
转引依据与办理记录
-/
def check_159c8e3f5e67_39 : Rule :=
  ⟨"武汉市人民政府可", "本条例", "制定或授权开发区管委会制定有关单项规定", .direct⟩
theorem rule_159c8e3f5e67_39 (e : Evidence) :
    documented check_159c8e3f5e67_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_159c8e3f5e67_39.matter = .yes ∧
      e.identified check_159c8e3f5e67_39.basis = .yes ∧ e.fits check_159c8e3f5e67_39.matter check_159c8e3f5e67_39.basis = .yes ∧
      condition check_159c8e3f5e67_39.mode e = true ∧ e.performed check_159c8e3f5e67_39.basis check_159c8e3f5e67_39.action = .yes :=
  documented_iff check_159c8e3f5e67_39 e
example : tests check_159c8e3f5e67_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
