import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第六十条（节选）　山东大学西校区（原齐鲁大学）历史文化街区范围包含山东大学趵突泉校区以及山东大学齐鲁医院两个主要区域，东至趵突泉南路---山东大学第一附属小学西界，南至经十路，西至西双龙街和广场西沟，北至济南财政学校南界。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bf198918c95b_60 : Rule := ⟨"山东大学西校区（原齐鲁大学）历史文化街区范围", "山东大学趵突泉校区以及山东大学齐鲁医院两个主要区域，东至趵突泉南路---山东大学第一附属小学西界，南至经十路，西至西双龙街和广场西沟，北至济南财政学校南界"⟩
def included_bf198918c95b_60 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bf198918c95b_60.term = .yes ∧
  r.description check_bf198918c95b_60.meaning = .yes
theorem rule_bf198918c95b_60 (r : Review) (h : included_bf198918c95b_60 r) :
    assess check_bf198918c95b_60 r = .conflict ↔ r.usage check_bf198918c95b_60.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bf198918c95b_60 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bf198918c95b_60 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第五十二条（节选）　本条例所称城市供水设施，包括城市公共供水设施、自建供水设施和二次供水设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9af1d8333214_52 : Rule := ⟨"城市供水设施", "城市公共供水设施、自建供水设施和二次供水设施"⟩
def included_9af1d8333214_52 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9af1d8333214_52.term = .yes ∧
  r.description check_9af1d8333214_52.meaning = .yes
theorem rule_9af1d8333214_52 (r : Review) (h : included_9af1d8333214_52 r) :
    assess check_9af1d8333214_52 r = .conflict ↔ r.usage check_9af1d8333214_52.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9af1d8333214_52 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9af1d8333214_52 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第十一条（节选）　综合督导是指对一个行政区域的教育工作或一所学校及其他教育机构进行全面、系统的督导。
条内完整释义与用语一致性
-/
def check_193bb6ef1ee3_11 : Rule :=
  ⟨"综合督导", "对一个行政区域的教育工作或一所学校及其他教育机构进行全面、系统的督导"⟩
theorem rule_193bb6ef1ee3_11 (e : Review) :
    assess check_193bb6ef1ee3_11 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_193bb6ef1ee3_11.term = .yes ∧
      ((e.description check_193bb6ef1ee3_11.meaning = .yes ∧ e.usage check_193bb6ef1ee3_11.term = .no) ∨
       (e.description check_193bb6ef1ee3_11.meaning = .no ∧ e.usage check_193bb6ef1ee3_11.term = .yes)) :=
  conflict_iff check_193bb6ef1ee3_11 e
example : tests check_193bb6ef1ee3_11 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第三十二条（节选）　本条例所称烟草专用机械包括真空回潮机、切尖打把机、润叶机、润梗机、烟用喂料机、打叶机组、烟用加料机、加香机、储叶柜、储梗柜、储丝柜、蒸梗机、切丝机、烟用加温加湿机、烘丝机、冷丝机、烟丝膨胀装置、白肋烟干燥机、烟丝输送装置、烟用复烤机、烟用预压打包机、卷接机组及其单机、包装机组及其单机、滤棒成型机组及其单机、烟用装盘机、烟用卸盘机、滤棒输送装置、烟支输送储存装置、烟用装箱封箱装置、废烟支和烟丝回收装置、烟草薄片生产线、烟用铝箔纸成型机。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9a2180065b06_32 : Rule := ⟨"烟草专用机械", "真空回潮机、切尖打把机、润叶机、润梗机、烟用喂料机、打叶机组、烟用加料机、加香机、储叶柜、储梗柜、储丝柜、蒸梗机、切丝机、烟用加温加湿机、烘丝机、冷丝机、烟丝膨胀装置、白肋烟干燥机、烟丝输送装置、烟用复烤机、烟用预压打包机、卷接机组及其单机、包装机组及其单机、滤棒成型机组及其单机、烟用装盘机、烟用卸盘机、滤棒输送装置、烟支输送储存装置、烟用装箱封箱装置、废烟支和烟丝回收装置、烟草薄片生产线、烟用铝箔纸成型机"⟩
def included_9a2180065b06_32 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9a2180065b06_32.term = .yes ∧
  r.description check_9a2180065b06_32.meaning = .yes
theorem rule_9a2180065b06_32 (r : Review) (h : included_9a2180065b06_32 r) :
    assess check_9a2180065b06_32 r = .conflict ↔ r.usage check_9a2180065b06_32.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9a2180065b06_32 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9a2180065b06_32 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
