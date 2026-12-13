import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第三条（节选）　本条例所称城市综合管理，包括市政公用设施、市容环境卫生和园林绿化管理，以及经依法确定的，与城市管理密切相关、需要纳入统一管理的公共空间秩序、违法建设治理、生态环境保护、交通和应急等方面的部分事项管理。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_43dd72750018_3 : Rule := ⟨"城市综合管理", "市政公用设施、市容环境卫生和园林绿化管理，以及经依法确定的，与城市管理密切相关、需要纳入统一管理的公共空间秩序、违法建设治理、生态环境保护、交通和应急等方面的部分事项管理"⟩
def included_43dd72750018_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_43dd72750018_3.term = .yes ∧
  r.description check_43dd72750018_3.meaning = .yes
theorem rule_43dd72750018_3 (r : Review) (h : included_43dd72750018_3 r) :
    assess check_43dd72750018_3 r = .conflict ↔ r.usage check_43dd72750018_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_43dd72750018_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_43dd72750018_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
