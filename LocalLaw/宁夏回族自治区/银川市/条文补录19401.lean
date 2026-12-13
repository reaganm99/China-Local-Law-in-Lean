import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第十七条（节选）　全民健身设施包括公共体育设施和学校体育设施、居民住宅区的体育设施、经营性体育设施以及国家机关、企业事业单位和其他组织等单位内部的体育设施等用于全民健身活动的建（构）筑物、场地和设备。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4e84499d2e10_17 : Rule := ⟨"全民健身设施", "公共体育设施和学校体育设施、居民住宅区的体育设施、经营性体育设施以及国家机关、企业事业单位和其他组织等单位内部的体育设施等用于全民健身活动的建（构）筑物、场地和设备"⟩
def included_4e84499d2e10_17 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4e84499d2e10_17.term = .yes ∧
  r.description check_4e84499d2e10_17.meaning = .yes
theorem rule_4e84499d2e10_17 (r : Review) (h : included_4e84499d2e10_17 r) :
    assess check_4e84499d2e10_17 r = .conflict ↔ r.usage check_4e84499d2e10_17.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4e84499d2e10_17 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4e84499d2e10_17 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第八条（节选）　本条例所称城市供水设施包括城市供水水库、水厂、水源井、输配水管网、清水池，二次供水设施、水池、水表井、阀门井、注册水表、消火栓井、供水专用配电线路等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_148f56f02fb0_8 : Rule := ⟨"城市供水设施", "城市供水水库、水厂、水源井、输配水管网、清水池，二次供水设施、水池、水表井、阀门井、注册水表、消火栓井、供水专用配电线路等"⟩
def included_148f56f02fb0_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_148f56f02fb0_8.term = .yes ∧
  r.description check_148f56f02fb0_8.meaning = .yes
theorem rule_148f56f02fb0_8 (r : Review) (h : included_148f56f02fb0_8 r) :
    assess check_148f56f02fb0_8 r = .conflict ↔ r.usage check_148f56f02fb0_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_148f56f02fb0_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_148f56f02fb0_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《银川市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128131272539d
原文节选
第二条（节选）　本办法所称市外人士，包括外国人、华侨、港澳台同胞和国内非本市公民。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a1a482f196f5_2 : Rule := ⟨"市外人士", "外国人、华侨、港澳台同胞和国内非本市公民"⟩
def included_a1a482f196f5_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a1a482f196f5_2.term = .yes ∧
  r.description check_a1a482f196f5_2.meaning = .yes
theorem rule_a1a482f196f5_2 (r : Review) (h : included_a1a482f196f5_2 r) :
    assess check_a1a482f196f5_2 r = .conflict ↔ r.usage check_a1a482f196f5_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a1a482f196f5_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a1a482f196f5_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第三条（节选）　本条例所称餐厨垃圾，是指除居民日常生活以外的食品加工、饮食服务、单位供餐等活动中产生的食物残余、食品加工废料和废弃食用油脂。
条内完整释义与用语一致性
-/
def check_9ae426393193_3 : Rule :=
  ⟨"餐厨垃圾", "除居民日常生活以外的食品加工、饮食服务、单位供餐等活动中产生的食物残余、食品加工废料和废弃食用油脂"⟩
theorem rule_9ae426393193_3 (e : Review) :
    assess check_9ae426393193_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9ae426393193_3.term = .yes ∧
      ((e.description check_9ae426393193_3.meaning = .yes ∧ e.usage check_9ae426393193_3.term = .no) ∨
       (e.description check_9ae426393193_3.meaning = .no ∧ e.usage check_9ae426393193_3.term = .yes)) :=
  conflict_iff check_9ae426393193_3 e
example : tests check_9ae426393193_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
