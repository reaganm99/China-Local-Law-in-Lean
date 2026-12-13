import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第十三条（节选）　双槐树遗址保护区域包括保护范围和建设控制地带。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_999762774db8_13 : Rule := ⟨"双槐树遗址保护区域", "保护范围和建设控制地带"⟩
def included_999762774db8_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_999762774db8_13.term = .yes ∧
  r.description check_999762774db8_13.meaning = .yes
theorem rule_999762774db8_13 (r : Review) (h : included_999762774db8_13 r) :
    assess check_999762774db8_13 r = .conflict ↔ r.usage check_999762774db8_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_999762774db8_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_999762774db8_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第六十一条（节选）　自建设施供水，是指城市建成区范围内用水单位经依法审批以其自行建设的供水设施向本单位的生活、生产和其他活动提供用水。
条内完整释义与用语一致性
-/
def check_9ce0e58db64b_61 : Rule :=
  ⟨"自建设施供水", "城市建成区范围内用水单位经依法审批以其自行建设的供水设施向本单位的生活、生产和其他活动提供用水"⟩
theorem rule_9ce0e58db64b_61 (e : Review) :
    assess check_9ce0e58db64b_61 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9ce0e58db64b_61.term = .yes ∧
      ((e.description check_9ce0e58db64b_61.meaning = .yes ∧ e.usage check_9ce0e58db64b_61.term = .no) ∨
       (e.description check_9ce0e58db64b_61.meaning = .no ∧ e.usage check_9ce0e58db64b_61.term = .yes)) :=
  conflict_iff check_9ce0e58db64b_61 e
example : tests check_9ce0e58db64b_61 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第三十二条（节选）　房地产拍卖是指房地产权利人委托拍卖人以公开竞价的方式转让房地产。
条内完整释义与用语一致性
-/
def check_1f60d6f30c91_32 : Rule :=
  ⟨"房地产拍卖", "房地产权利人委托拍卖人以公开竞价的方式转让房地产"⟩
theorem rule_1f60d6f30c91_32 (e : Review) :
    assess check_1f60d6f30c91_32 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1f60d6f30c91_32.term = .yes ∧
      ((e.description check_1f60d6f30c91_32.meaning = .yes ∧ e.usage check_1f60d6f30c91_32.term = .no) ∨
       (e.description check_1f60d6f30c91_32.meaning = .no ∧ e.usage check_1f60d6f30c91_32.term = .yes)) :=
  conflict_iff check_1f60d6f30c91_32 e
example : tests check_1f60d6f30c91_32 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第三十八条（节选）　房地产中介服务机构包括房地产咨询机构、房地产价格评估机构、房地产经纪机构、房屋置业担保机构等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1f60d6f30c91_38 : Rule := ⟨"房地产中介服务机构", "房地产咨询机构、房地产价格评估机构、房地产经纪机构、房屋置业担保机构等"⟩
def included_1f60d6f30c91_38 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1f60d6f30c91_38.term = .yes ∧
  r.description check_1f60d6f30c91_38.meaning = .yes
theorem rule_1f60d6f30c91_38 (r : Review) (h : included_1f60d6f30c91_38 r) :
    assess check_1f60d6f30c91_38 r = .conflict ↔ r.usage check_1f60d6f30c91_38.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1f60d6f30c91_38 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1f60d6f30c91_38 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
