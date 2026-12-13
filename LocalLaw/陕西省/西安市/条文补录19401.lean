import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第十二条（节选）　文物古迹保护档案包括历代重要遗址、古建筑、纪念性建筑、宗教建筑、名人故居、特色民居、历史文化名镇名村的历史照片、图纸、历史记载、修缮记录及其他有保存价值的档案材料。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9c186aef0df5_12 : Rule := ⟨"文物古迹保护档案", "历代重要遗址、古建筑、纪念性建筑、宗教建筑、名人故居、特色民居、历史文化名镇名村的历史照片、图纸、历史记载、修缮记录及其他有保存价值的档案材料"⟩
def included_9c186aef0df5_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9c186aef0df5_12.term = .yes ∧
  r.description check_9c186aef0df5_12.meaning = .yes
theorem rule_9c186aef0df5_12 (r : Review) (h : included_9c186aef0df5_12 r) :
    assess check_9c186aef0df5_12 r = .conflict ↔ r.usage check_9c186aef0df5_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9c186aef0df5_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9c186aef0df5_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第七十九条（节选）　本条例中开发区是指西安高新技术产业开发区、西安经济技术开发区、西安曲江新区、西安浐灞生态区、西安国际港务区、陕西航空经济技术开发区、陕西航天经济技术开发区。
条内完整释义与用语一致性
-/
def check_c9ea1e6622f2_79 : Rule :=
  ⟨"本条例中开发区", "西安高新技术产业开发区、西安经济技术开发区、西安曲江新区、西安浐灞生态区、西安国际港务区、陕西航空经济技术开发区、陕西航天经济技术开发区"⟩
theorem rule_c9ea1e6622f2_79 (e : Review) :
    assess check_c9ea1e6622f2_79 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c9ea1e6622f2_79.term = .yes ∧
      ((e.description check_c9ea1e6622f2_79.meaning = .yes ∧ e.usage check_c9ea1e6622f2_79.term = .no) ∨
       (e.description check_c9ea1e6622f2_79.meaning = .no ∧ e.usage check_c9ea1e6622f2_79.term = .yes)) :=
  conflict_iff check_c9ea1e6622f2_79 e
example : tests check_c9ea1e6622f2_79 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第二十三条（节选）　房屋安全鉴定是指房屋安全鉴定机构对房屋安全状况进行的鉴别和判定。
条内完整释义与用语一致性
-/
def check_6308d9e71cf0_23 : Rule :=
  ⟨"房屋安全鉴定", "房屋安全鉴定机构对房屋安全状况进行的鉴别和判定"⟩
theorem rule_6308d9e71cf0_23 (e : Review) :
    assess check_6308d9e71cf0_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6308d9e71cf0_23.term = .yes ∧
      ((e.description check_6308d9e71cf0_23.meaning = .yes ∧ e.usage check_6308d9e71cf0_23.term = .no) ∨
       (e.description check_6308d9e71cf0_23.meaning = .no ∧ e.usage check_6308d9e71cf0_23.term = .yes)) :=
  conflict_iff check_6308d9e71cf0_23 e
example : tests check_6308d9e71cf0_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第三条（节选）　扬尘是指地表松散颗粒物在自然力或人力作用下进入到空气环境中形成的一定粒径范围的空气颗粒物，主要分为土壤扬尘、施工扬尘、道路扬尘和堆场扬尘。
条内完整释义与用语一致性
-/
def check_725e4391ea74_3 : Rule :=
  ⟨"扬尘", "地表松散颗粒物在自然力或人力作用下进入到空气环境中形成的一定粒径范围的空气颗粒物，主要分为土壤扬尘、施工扬尘、道路扬尘和堆场扬尘"⟩
theorem rule_725e4391ea74_3 (e : Review) :
    assess check_725e4391ea74_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_725e4391ea74_3.term = .yes ∧
      ((e.description check_725e4391ea74_3.meaning = .yes ∧ e.usage check_725e4391ea74_3.term = .no) ∨
       (e.description check_725e4391ea74_3.meaning = .no ∧ e.usage check_725e4391ea74_3.term = .yes)) :=
  conflict_iff check_725e4391ea74_3 e
example : tests check_725e4391ea74_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第三条（节选）　本条例所称灞河重点区域包括西安奥体中心片区、西安国际会展中心片区、西安国际会议中心片区及相关区域。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fb8aa0af7602_3 : Rule := ⟨"灞河重点区域", "西安奥体中心片区、西安国际会展中心片区、西安国际会议中心片区及相关区域"⟩
def included_fb8aa0af7602_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fb8aa0af7602_3.term = .yes ∧
  r.description check_fb8aa0af7602_3.meaning = .yes
theorem rule_fb8aa0af7602_3 (r : Review) (h : included_fb8aa0af7602_3 r) :
    assess check_fb8aa0af7602_3 r = .conflict ↔ r.usage check_fb8aa0af7602_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fb8aa0af7602_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fb8aa0af7602_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第七条（节选）　黑河引水系统的引水设施包括引水管渠及其附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f1c3fa3435d7_7 : Rule := ⟨"黑河引水系统的引水设施", "引水管渠及其附属设施"⟩
def included_f1c3fa3435d7_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f1c3fa3435d7_7.term = .yes ∧
  r.description check_f1c3fa3435d7_7.meaning = .yes
theorem rule_f1c3fa3435d7_7 (r : Review) (h : included_f1c3fa3435d7_7 r) :
    assess check_f1c3fa3435d7_7 r = .conflict ↔ r.usage check_f1c3fa3435d7_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f1c3fa3435d7_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f1c3fa3435d7_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
