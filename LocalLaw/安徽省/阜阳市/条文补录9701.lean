import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第九条（节选）　市场主体需要单项许可证的，有关部门应当予以提供。
应为事项正反记录核对
-/
def check_3c6a2eefc720_9 : Rule :=
  ⟨"市场主体需要单项许可证的，有关部门", .duty, "予以提供"⟩
theorem rule_3c6a2eefc720_9 (e : Evidence) :
    (review check_3c6a2eefc720_9 e = present check_3c6a2eefc720_9.mode ↔ eligible check_3c6a2eefc720_9 e ∧
      e.confirms check_3c6a2eefc720_9.conduct = .yes ∧ e.refutes check_3c6a2eefc720_9.conduct = .no) ∧
    (review check_3c6a2eefc720_9 e = absent check_3c6a2eefc720_9.mode ↔ eligible check_3c6a2eefc720_9 e ∧
      e.confirms check_3c6a2eefc720_9.conduct = .no ∧ e.refutes check_3c6a2eefc720_9.conduct = .yes) ∧
    (review check_3c6a2eefc720_9 e = .conflict ↔ eligible check_3c6a2eefc720_9 e ∧
      e.confirms check_3c6a2eefc720_9.conduct = .yes ∧ e.refutes check_3c6a2eefc720_9.conduct = .yes) :=
  outcomes check_3c6a2eefc720_9 e
example : tests check_3c6a2eefc720_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第十条（节选）　有关部门应当及时对承诺人的承诺履行情况进行核查。
应为事项正反记录核对
-/
def check_3c6a2eefc720_10 : Rule :=
  ⟨"有关部门", .duty, "及时对承诺人的承诺履行情况进行核查"⟩
theorem rule_3c6a2eefc720_10 (e : Evidence) :
    (review check_3c6a2eefc720_10 e = present check_3c6a2eefc720_10.mode ↔ eligible check_3c6a2eefc720_10 e ∧
      e.confirms check_3c6a2eefc720_10.conduct = .yes ∧ e.refutes check_3c6a2eefc720_10.conduct = .no) ∧
    (review check_3c6a2eefc720_10 e = absent check_3c6a2eefc720_10.mode ↔ eligible check_3c6a2eefc720_10 e ∧
      e.confirms check_3c6a2eefc720_10.conduct = .no ∧ e.refutes check_3c6a2eefc720_10.conduct = .yes) ∧
    (review check_3c6a2eefc720_10 e = .conflict ↔ eligible check_3c6a2eefc720_10 e ∧
      e.confirms check_3c6a2eefc720_10.conduct = .yes ∧ e.refutes check_3c6a2eefc720_10.conduct = .yes) :=
  outcomes check_3c6a2eefc720_10 e
example : tests check_3c6a2eefc720_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第三十一条（节选）　全面推行工程建设项目分级分类管理，有关部门应当根据项目性质、投资规模、风险程度等，分别制定审批流程图，明确审批事项、审批时限及申报材料清单。
应为事项正反记录核对
-/
def check_3c6a2eefc720_31 : Rule :=
  ⟨"全面推行工程建设项目分级分类管理，有关部门", .duty, "根据项目性质、投资规模、风险程度等，分别制定审批流程图，明确审批事项、审批时限及申报材料清单"⟩
theorem rule_3c6a2eefc720_31 (e : Evidence) :
    (review check_3c6a2eefc720_31 e = present check_3c6a2eefc720_31.mode ↔ eligible check_3c6a2eefc720_31 e ∧
      e.confirms check_3c6a2eefc720_31.conduct = .yes ∧ e.refutes check_3c6a2eefc720_31.conduct = .no) ∧
    (review check_3c6a2eefc720_31 e = absent check_3c6a2eefc720_31.mode ↔ eligible check_3c6a2eefc720_31 e ∧
      e.confirms check_3c6a2eefc720_31.conduct = .no ∧ e.refutes check_3c6a2eefc720_31.conduct = .yes) ∧
    (review check_3c6a2eefc720_31 e = .conflict ↔ eligible check_3c6a2eefc720_31 e ∧
      e.confirms check_3c6a2eefc720_31.conduct = .yes ∧ e.refutes check_3c6a2eefc720_31.conduct = .yes) :=
  outcomes check_3c6a2eefc720_31 e
example : tests check_3c6a2eefc720_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第十三条（节选）　设有建筑外墙外保温系统的高层民用建筑，物业服务企业或者管理单位应当在主入口及周边相关显著位置，设置提示性和警示性标识，标示外墙外保温材料的燃烧性能、防火要求。
应为事项正反记录核对
-/
def check_d5d737dec897_13 : Rule :=
  ⟨"设有建筑外墙外保温系统的高层民用建筑，物业服务企业或者管理单位", .duty, "在主入口及周边相关显著位置，设置提示性和警示性标识，标示外墙外保温材料的燃烧性能、防火要求"⟩
theorem rule_d5d737dec897_13 (e : Evidence) :
    (review check_d5d737dec897_13 e = present check_d5d737dec897_13.mode ↔ eligible check_d5d737dec897_13 e ∧
      e.confirms check_d5d737dec897_13.conduct = .yes ∧ e.refutes check_d5d737dec897_13.conduct = .no) ∧
    (review check_d5d737dec897_13 e = absent check_d5d737dec897_13.mode ↔ eligible check_d5d737dec897_13 e ∧
      e.confirms check_d5d737dec897_13.conduct = .no ∧ e.refutes check_d5d737dec897_13.conduct = .yes) ∧
    (review check_d5d737dec897_13 e = .conflict ↔ eligible check_d5d737dec897_13 e ∧
      e.confirms check_d5d737dec897_13.conduct = .yes ∧ e.refutes check_d5d737dec897_13.conduct = .yes) :=
  outcomes check_d5d737dec897_13 e
example : tests check_d5d737dec897_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
