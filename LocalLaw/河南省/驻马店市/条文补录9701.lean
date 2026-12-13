import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第二十四条（节选）　绿地保护和管理责任单位或者专业养护单位应当根据树木生长情况，按照树木修剪技术规范定期对树木进行修剪。
应为事项正反记录核对
-/
def check_7b62e7946981_24 : Rule :=
  ⟨"绿地保护和管理责任单位或者专业养护单位", .duty, "根据树木生长情况，按照树木修剪技术规范定期对树木进行修剪"⟩
theorem rule_7b62e7946981_24 (e : Evidence) :
    (review check_7b62e7946981_24 e = present check_7b62e7946981_24.mode ↔ eligible check_7b62e7946981_24 e ∧
      e.confirms check_7b62e7946981_24.conduct = .yes ∧ e.refutes check_7b62e7946981_24.conduct = .no) ∧
    (review check_7b62e7946981_24 e = absent check_7b62e7946981_24.mode ↔ eligible check_7b62e7946981_24 e ∧
      e.confirms check_7b62e7946981_24.conduct = .no ∧ e.refutes check_7b62e7946981_24.conduct = .yes) ∧
    (review check_7b62e7946981_24 e = .conflict ↔ eligible check_7b62e7946981_24 e ∧
      e.confirms check_7b62e7946981_24.conduct = .yes ∧ e.refutes check_7b62e7946981_24.conduct = .yes) :=
  outcomes check_7b62e7946981_24 e
example : tests check_7b62e7946981_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第七条（节选）　施工图审查机构应当对建设工程施工图设计文件有关电梯配置中涉及工程强制性标准的内容依法进行审查。
应为事项正反记录核对
-/
def check_a070b3695fb3_7 : Rule :=
  ⟨"施工图审查机构", .duty, "对建设工程施工图设计文件有关电梯配置中涉及工程强制性标准的内容依法进行审查"⟩
theorem rule_a070b3695fb3_7 (e : Evidence) :
    (review check_a070b3695fb3_7 e = present check_a070b3695fb3_7.mode ↔ eligible check_a070b3695fb3_7 e ∧
      e.confirms check_a070b3695fb3_7.conduct = .yes ∧ e.refutes check_a070b3695fb3_7.conduct = .no) ∧
    (review check_a070b3695fb3_7 e = absent check_a070b3695fb3_7.mode ↔ eligible check_a070b3695fb3_7 e ∧
      e.confirms check_a070b3695fb3_7.conduct = .no ∧ e.refutes check_a070b3695fb3_7.conduct = .yes) ∧
    (review check_a070b3695fb3_7 e = .conflict ↔ eligible check_a070b3695fb3_7 e ∧
      e.confirms check_a070b3695fb3_7.conduct = .yes ∧ e.refutes check_a070b3695fb3_7.conduct = .yes) :=
  outcomes check_a070b3695fb3_7 e
example : tests check_a070b3695fb3_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
