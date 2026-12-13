import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第六十五条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_d1e809aaf680_65 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_d1e809aaf680_65 (e : Evidence) :
    (review check_d1e809aaf680_65 e = present check_d1e809aaf680_65.mode ↔ eligible check_d1e809aaf680_65 e ∧
      e.confirms check_d1e809aaf680_65.conduct = .yes ∧ e.refutes check_d1e809aaf680_65.conduct = .no) ∧
    (review check_d1e809aaf680_65 e = absent check_d1e809aaf680_65.mode ↔ eligible check_d1e809aaf680_65 e ∧
      e.confirms check_d1e809aaf680_65.conduct = .no ∧ e.refutes check_d1e809aaf680_65.conduct = .yes) ∧
    (review check_d1e809aaf680_65 e = .conflict ↔ eligible check_d1e809aaf680_65 e ∧
      e.confirms check_d1e809aaf680_65.conduct = .yes ∧ e.refutes check_d1e809aaf680_65.conduct = .yes) :=
  outcomes check_d1e809aaf680_65 e
example : tests check_d1e809aaf680_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第十五条（节选）　常务委员会会议应当运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
应为事项正反记录核对
-/
def check_b1cd00625b3f_15 : Rule :=
  ⟨"常务委员会会议", .duty, "运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_b1cd00625b3f_15 (e : Evidence) :
    (review check_b1cd00625b3f_15 e = present check_b1cd00625b3f_15.mode ↔ eligible check_b1cd00625b3f_15 e ∧
      e.confirms check_b1cd00625b3f_15.conduct = .yes ∧ e.refutes check_b1cd00625b3f_15.conduct = .no) ∧
    (review check_b1cd00625b3f_15 e = absent check_b1cd00625b3f_15.mode ↔ eligible check_b1cd00625b3f_15 e ∧
      e.confirms check_b1cd00625b3f_15.conduct = .no ∧ e.refutes check_b1cd00625b3f_15.conduct = .yes) ∧
    (review check_b1cd00625b3f_15 e = .conflict ↔ eligible check_b1cd00625b3f_15 e ∧
      e.confirms check_b1cd00625b3f_15.conduct = .yes ∧ e.refutes check_b1cd00625b3f_15.conduct = .yes) :=
  outcomes check_b1cd00625b3f_15 e
example : tests check_b1cd00625b3f_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
