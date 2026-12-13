import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第十一条（节选）　铁道部、交通部的所属单位职工探亲办法，可按各自主管部的具体规定执行。
明确转引的办理依据及事项
-/
def check_fab5dfd5c1aa_11 : Rule :=
  ⟨"铁道部、交通部的所属单位职工探亲办法，可", "各自主管部的具体规定", "执行", .direct⟩
theorem rule_fab5dfd5c1aa_11 (e : Evidence) :
    documented check_fab5dfd5c1aa_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_fab5dfd5c1aa_11.matter = .yes ∧
      e.identified check_fab5dfd5c1aa_11.basis = .yes ∧ e.fits check_fab5dfd5c1aa_11.matter check_fab5dfd5c1aa_11.basis = .yes ∧
      condition check_fab5dfd5c1aa_11.mode e = true ∧ e.performed check_fab5dfd5c1aa_11.basis check_fab5dfd5c1aa_11.action = .yes :=
  documented_iff check_fab5dfd5c1aa_11 e
example : tests check_fab5dfd5c1aa_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第十条（节选）　南水北调工程的管理范围按照依法征收征用的工程用地范围划定。
明确转引的办理依据及事项
-/
def check_fc34e37477a7_10 : Rule :=
  ⟨"南水北调工程的管理范围", "依法征收征用的工程用地范围", "划定", .direct⟩
theorem rule_fc34e37477a7_10 (e : Evidence) :
    documented check_fc34e37477a7_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_fc34e37477a7_10.matter = .yes ∧
      e.identified check_fc34e37477a7_10.basis = .yes ∧ e.fits check_fc34e37477a7_10.matter check_fc34e37477a7_10.basis = .yes ∧
      condition check_fc34e37477a7_10.mode e = true ∧ e.performed check_fc34e37477a7_10.basis check_fc34e37477a7_10.action = .yes :=
  documented_iff check_fc34e37477a7_10 e
example : tests check_fc34e37477a7_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第二十三条（节选）　台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工以及随行家属，在住宿、医疗、交通、通讯以及旅游、养老、文化、健身、娱乐等生活消费方面，按照规定享受与所在地居民同等待遇。
明确转引的办理依据及事项
-/
def check_78a160f67446_23 : Rule :=
  ⟨"台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工以及随行家属，在住宿、医疗、交通、通讯以及旅游、养老、文化、健身、娱乐等生活消费方面，", "照规定", "享受与所在地居民同等待遇", .direct⟩
theorem rule_78a160f67446_23 (e : Evidence) :
    documented check_78a160f67446_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_78a160f67446_23.matter = .yes ∧
      e.identified check_78a160f67446_23.basis = .yes ∧ e.fits check_78a160f67446_23.matter check_78a160f67446_23.basis = .yes ∧
      condition check_78a160f67446_23.mode e = true ∧ e.performed check_78a160f67446_23.basis check_78a160f67446_23.action = .yes :=
  documented_iff check_78a160f67446_23 e
example : tests check_78a160f67446_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第六条（节选）　应急管理、农业农村、水利、生态环境、自然资源、住房城乡建设、民政、交通运输、通信、文化和旅游、海洋等有关部门按照职责分工做好相关的气象灾害防御工作。
明确转引的办理依据及事项
-/
def check_be091daf549b_6 : Rule :=
  ⟨"应急管理、农业农村、水利、生态环境、自然资源、住房城乡建设、民政、交通运输、通信、文化和旅游、海洋等有关部门", "职责分工", "做好相关的气象灾害防御工作", .direct⟩
theorem rule_be091daf549b_6 (e : Evidence) :
    documented check_be091daf549b_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_be091daf549b_6.matter = .yes ∧
      e.identified check_be091daf549b_6.basis = .yes ∧ e.fits check_be091daf549b_6.matter check_be091daf549b_6.basis = .yes ∧
      condition check_be091daf549b_6.mode e = true ∧ e.performed check_be091daf549b_6.basis check_be091daf549b_6.action = .yes :=
  documented_iff check_be091daf549b_6 e
example : tests check_be091daf549b_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第九条（节选）　对举报有功的单位和个人，按照有关规定给予奖励。
明确转引的办理依据及事项
-/
def check_6858842852fa_9 : Rule :=
  ⟨"对举报有功的单位和个人，", "有关规定", "给予奖励", .direct⟩
theorem rule_6858842852fa_9 (e : Evidence) :
    documented check_6858842852fa_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_6858842852fa_9.matter = .yes ∧
      e.identified check_6858842852fa_9.basis = .yes ∧ e.fits check_6858842852fa_9.matter check_6858842852fa_9.basis = .yes ∧
      condition check_6858842852fa_9.mode e = true ∧ e.performed check_6858842852fa_9.basis check_6858842852fa_9.action = .yes :=
  documented_iff check_6858842852fa_9 e
example : tests check_6858842852fa_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第九条（节选）　对在突发事件应急保障工作中做出显著成绩的单位和个人，按照规定给予奖励。
明确转引的办理依据及事项
-/
def check_b3e14f148fa0_9 : Rule :=
  ⟨"对在突发事件应急保障工作中做出显著成绩的单位和个人，", "照规定", "给予奖励", .direct⟩
theorem rule_b3e14f148fa0_9 (e : Evidence) :
    documented check_b3e14f148fa0_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_b3e14f148fa0_9.matter = .yes ∧
      e.identified check_b3e14f148fa0_9.basis = .yes ∧ e.fits check_b3e14f148fa0_9.matter check_b3e14f148fa0_9.basis = .yes ∧
      condition check_b3e14f148fa0_9.mode e = true ∧ e.performed check_b3e14f148fa0_9.basis check_b3e14f148fa0_9.action = .yes :=
  documented_iff check_b3e14f148fa0_9 e
example : tests check_b3e14f148fa0_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
