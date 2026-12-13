import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第八条（节选）　产品质量监督检查包括监督抽查、定期监督检查、日常监督检查、跟踪监督检查等形式。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b58a1ca4ad30_8 : Rule := ⟨"产品质量监督检查", "监督抽查、定期监督检查、日常监督检查、跟踪监督检查等形式"⟩
def included_b58a1ca4ad30_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b58a1ca4ad30_8.term = .yes ∧
  r.description check_b58a1ca4ad30_8.meaning = .yes
theorem rule_b58a1ca4ad30_8 (r : Review) (h : included_b58a1ca4ad30_8 r) :
    assess check_b58a1ca4ad30_8 r = .conflict ↔ r.usage check_b58a1ca4ad30_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b58a1ca4ad30_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b58a1ca4ad30_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第三条（节选）　本条例所称人力资源服务机构，包括公共人力资源服务机构和经营性人力资源服务机构。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_60274f72c4ac_3 : Rule := ⟨"人力资源服务机构", "公共人力资源服务机构和经营性人力资源服务机构"⟩
def included_60274f72c4ac_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_60274f72c4ac_3.term = .yes ∧
  r.description check_60274f72c4ac_3.meaning = .yes
theorem rule_60274f72c4ac_3 (r : Review) (h : included_60274f72c4ac_3 r) :
    assess check_60274f72c4ac_3 r = .conflict ↔ r.usage check_60274f72c4ac_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_60274f72c4ac_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_60274f72c4ac_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第十二条（节选）　本条例所称司法鉴定机构包括司法机关内设的鉴定机构和依法设立的面向社会服务的司法鉴定机构。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d3a4547c00b5_12 : Rule := ⟨"司法鉴定机构", "司法机关内设的鉴定机构和依法设立的面向社会服务的司法鉴定机构"⟩
def included_d3a4547c00b5_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d3a4547c00b5_12.term = .yes ∧
  r.description check_d3a4547c00b5_12.meaning = .yes
theorem rule_d3a4547c00b5_12 (r : Review) (h : included_d3a4547c00b5_12 r) :
    assess check_d3a4547c00b5_12 r = .conflict ↔ r.usage check_d3a4547c00b5_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d3a4547c00b5_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d3a4547c00b5_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第二条（节选）　残疾人是指在心理、生理、人体结构上，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力的人。
条内完整释义与用语一致性
-/
def check_69a281abd2c7_2 : Rule :=
  ⟨"残疾人", "在心理、生理、人体结构上，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力的人"⟩
theorem rule_69a281abd2c7_2 (e : Review) :
    assess check_69a281abd2c7_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_69a281abd2c7_2.term = .yes ∧
      ((e.description check_69a281abd2c7_2.meaning = .yes ∧ e.usage check_69a281abd2c7_2.term = .no) ∨
       (e.description check_69a281abd2c7_2.meaning = .no ∧ e.usage check_69a281abd2c7_2.term = .yes)) :=
  conflict_iff check_69a281abd2c7_2 e
example : tests check_69a281abd2c7_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第五十一条（节选）　扶贫资金包括各级财政预算资金、地方政府债券、专项建设基金、政策性收益、国家开发性和政策性金融机构提供的融资贷款、社会捐赠资金等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_67d22869f36d_51 : Rule := ⟨"扶贫资金", "各级财政预算资金、地方政府债券、专项建设基金、政策性收益、国家开发性和政策性金融机构提供的融资贷款、社会捐赠资金等"⟩
def included_67d22869f36d_51 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_67d22869f36d_51.term = .yes ∧
  r.description check_67d22869f36d_51.meaning = .yes
theorem rule_67d22869f36d_51 (r : Review) (h : included_67d22869f36d_51 r) :
    assess check_67d22869f36d_51 r = .conflict ↔ r.usage check_67d22869f36d_51.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_67d22869f36d_51 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_67d22869f36d_51 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
