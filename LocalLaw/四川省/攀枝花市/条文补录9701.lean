import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第二十三条（节选）　自然保护区所在地县级以上地方人民政府文化广播电视和旅游主管部门应当结合自然保护区建设，挖掘攀枝花苏铁文化，培育攀枝花苏铁文化品牌，塑造鲜明独特的文化旅游形象标识，促进攀枝花苏铁文化创意产业发展。
应为事项正反记录核对
-/
def check_b63c04058019_23 : Rule :=
  ⟨"自然保护区所在地县级以上地方人民政府文化广播电视和旅游主管部门", .duty, "结合自然保护区建设，挖掘攀枝花苏铁文化，培育攀枝花苏铁文化品牌，塑造鲜明独特的文化旅游形象标识，促进攀枝花苏铁文化创意产业发展"⟩
theorem rule_b63c04058019_23 (e : Evidence) :
    (review check_b63c04058019_23 e = present check_b63c04058019_23.mode ↔ eligible check_b63c04058019_23 e ∧
      e.confirms check_b63c04058019_23.conduct = .yes ∧ e.refutes check_b63c04058019_23.conduct = .no) ∧
    (review check_b63c04058019_23 e = absent check_b63c04058019_23.mode ↔ eligible check_b63c04058019_23 e ∧
      e.confirms check_b63c04058019_23.conduct = .no ∧ e.refutes check_b63c04058019_23.conduct = .yes) ∧
    (review check_b63c04058019_23 e = .conflict ↔ eligible check_b63c04058019_23 e ∧
      e.confirms check_b63c04058019_23.conduct = .yes ∧ e.refutes check_b63c04058019_23.conduct = .yes) :=
  outcomes check_b63c04058019_23 e
example : tests check_b63c04058019_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第三十八条（节选）　对社会反响强烈、群众反映集中的不文明行为，精神文明建设工作机构和有关部门可以在报纸、电视、网站等媒体、媒介上依法曝光。
可选事项正反记录核对
-/
def check_541bb13ef9fa_38 : Rule :=
  ⟨"对社会反响强烈、群众反映集中的不文明行为，精神文明建设工作机构和有关部门", .choice, "在报纸、电视、网站等媒体、媒介上依法曝光"⟩
theorem rule_541bb13ef9fa_38 (e : Evidence) :
    (review check_541bb13ef9fa_38 e = present check_541bb13ef9fa_38.mode ↔ eligible check_541bb13ef9fa_38 e ∧
      e.confirms check_541bb13ef9fa_38.conduct = .yes ∧ e.refutes check_541bb13ef9fa_38.conduct = .no) ∧
    (review check_541bb13ef9fa_38 e = absent check_541bb13ef9fa_38.mode ↔ eligible check_541bb13ef9fa_38 e ∧
      e.confirms check_541bb13ef9fa_38.conduct = .no ∧ e.refutes check_541bb13ef9fa_38.conduct = .yes) ∧
    (review check_541bb13ef9fa_38 e = .conflict ↔ eligible check_541bb13ef9fa_38 e ∧
      e.confirms check_541bb13ef9fa_38.conduct = .yes ∧ e.refutes check_541bb13ef9fa_38.conduct = .yes) :=
  outcomes check_541bb13ef9fa_38 e
example : tests check_541bb13ef9fa_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
