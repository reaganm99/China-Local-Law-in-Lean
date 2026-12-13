import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第四十三条（节选）　事实绿地是指城市绿化过程中形成的大面积绿地。
条内完整释义与用语一致性
-/
def check_2d6f0502d85c_43 : Rule :=
  ⟨"事实绿地", "城市绿化过程中形成的大面积绿地"⟩
theorem rule_2d6f0502d85c_43 (e : Review) :
    assess check_2d6f0502d85c_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2d6f0502d85c_43.term = .yes ∧
      ((e.description check_2d6f0502d85c_43.meaning = .yes ∧ e.usage check_2d6f0502d85c_43.term = .no) ∨
       (e.description check_2d6f0502d85c_43.meaning = .no ∧ e.usage check_2d6f0502d85c_43.term = .yes)) :=
  conflict_iff check_2d6f0502d85c_43 e
example : tests check_2d6f0502d85c_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第四十五条（节选）　本条例所称城市绿化设施，包括亭、廊、花架、喷泉，假山、桌、凳、垃圾桶、护栏、围墙、硬化、灯线、变配电装置、园林雕塑、水面救援设施、小品及其他景观建筑等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2d6f0502d85c_45 : Rule := ⟨"城市绿化设施", "亭、廊、花架、喷泉，假山、桌、凳、垃圾桶、护栏、围墙、硬化、灯线、变配电装置、园林雕塑、水面救援设施、小品及其他景观建筑等"⟩
def included_2d6f0502d85c_45 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2d6f0502d85c_45.term = .yes ∧
  r.description check_2d6f0502d85c_45.meaning = .yes
theorem rule_2d6f0502d85c_45 (r : Review) (h : included_2d6f0502d85c_45 r) :
    assess check_2d6f0502d85c_45 r = .conflict ↔ r.usage check_2d6f0502d85c_45.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2d6f0502d85c_45 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2d6f0502d85c_45 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第三条（节选）　延河泉域保护范围包括阳城县大部、泽州县西部、沁水县南部。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9391715c42a3_3 : Rule := ⟨"延河泉域保护范围", "阳城县大部、泽州县西部、沁水县南部"⟩
def included_9391715c42a3_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9391715c42a3_3.term = .yes ∧
  r.description check_9391715c42a3_3.meaning = .yes
theorem rule_9391715c42a3_3 (r : Review) (h : included_9391715c42a3_3 r) :
    assess check_9391715c42a3_3 r = .conflict ↔ r.usage check_9391715c42a3_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9391715c42a3_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9391715c42a3_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第四条（节选）　三姑泉域保护范围包括城区、高平市、泽州县大部、陵川县中西部。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9391715c42a3_4 : Rule := ⟨"三姑泉域保护范围", "城区、高平市、泽州县大部、陵川县中西部"⟩
def included_9391715c42a3_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9391715c42a3_4.term = .yes ∧
  r.description check_9391715c42a3_4.meaning = .yes
theorem rule_9391715c42a3_4 (r : Review) (h : included_9391715c42a3_4 r) :
    assess check_9391715c42a3_4 r = .conflict ↔ r.usage check_9391715c42a3_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9391715c42a3_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9391715c42a3_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第三条（节选）　本条例所称电动车，包括电动自行车、电动普通摩托车（电动普通两轮摩托车和电动普通三轮摩托车）、电动轻便摩托车（电动轻便两轮摩托车和电动轻便三轮摩托车）、电动三轮汽车、四轮低速电动汽车。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_148d9875ddd9_3 : Rule := ⟨"电动车", "电动自行车、电动普通摩托车（电动普通两轮摩托车和电动普通三轮摩托车）、电动轻便摩托车（电动轻便两轮摩托车和电动轻便三轮摩托车）、电动三轮汽车、四轮低速电动汽车"⟩
def included_148d9875ddd9_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_148d9875ddd9_3.term = .yes ∧
  r.description check_148d9875ddd9_3.meaning = .yes
theorem rule_148d9875ddd9_3 (r : Review) (h : included_148d9875ddd9_3 r) :
    assess check_148d9875ddd9_3 r = .conflict ↔ r.usage check_148d9875ddd9_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_148d9875ddd9_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_148d9875ddd9_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
