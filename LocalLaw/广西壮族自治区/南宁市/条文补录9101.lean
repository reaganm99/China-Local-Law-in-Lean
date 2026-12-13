import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第十条（节选）　交通运输主管部门应当以服务质量等因素为主要竞标条件，择优确定经营者。
义务履行逐份记录核对
-/
def check_402b60b11e76_10 : Rule :=
  ⟨"交通运输主管部门", .duty, "以服务质量等因素为主要竞标条件，择优确定经营者"⟩
theorem rule_402b60b11e76_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_402b60b11e76_10 s allSeen xs = positive check_402b60b11e76_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_402b60b11e76_10 x) ∧
    (review check_402b60b11e76_10 s allSeen xs = negative check_402b60b11e76_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_402b60b11e76_10 xs = .no) :=
  ⟨positive_iff check_402b60b11e76_10 s allSeen xs, negative_iff check_402b60b11e76_10 s allSeen xs⟩
example : tests check_402b60b11e76_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第四条（节选）　市、城区人民政府应当分级分段组织领导本行政区域内城市内河湖泊保护管理工作，建立健全统筹协调机制，指导和协调解决城市内河湖泊保护管理中的有关问题。
义务履行逐份记录核对
-/
def check_fc0bdabb3c50_4 : Rule :=
  ⟨"市、城区人民政府", .duty, "分级分段组织领导本行政区域内城市内河湖泊保护管理工作，建立健全统筹协调机制，指导和协调解决城市内河湖泊保护管理中的有关问题"⟩
theorem rule_fc0bdabb3c50_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_fc0bdabb3c50_4 s allSeen xs = positive check_fc0bdabb3c50_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fc0bdabb3c50_4 x) ∧
    (review check_fc0bdabb3c50_4 s allSeen xs = negative check_fc0bdabb3c50_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fc0bdabb3c50_4 xs = .no) :=
  ⟨positive_iff check_fc0bdabb3c50_4 s allSeen xs, negative_iff check_fc0bdabb3c50_4 s allSeen xs⟩
example : tests check_fc0bdabb3c50_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第二十四条（节选）　殡葬服务单位应加强对殡葬服务设施的管理，更新、改造陈旧的火化设备，防止污染环境。
义务履行逐份记录核对
-/
def check_cb2c1575f409_24 : Rule :=
  ⟨"殡葬服务单位", .duty, "加强对殡葬服务设施的管理，更新、改造陈旧的火化设备，防止污染环境"⟩
theorem rule_cb2c1575f409_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_cb2c1575f409_24 s allSeen xs = positive check_cb2c1575f409_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cb2c1575f409_24 x) ∧
    (review check_cb2c1575f409_24 s allSeen xs = negative check_cb2c1575f409_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cb2c1575f409_24 xs = .no) :=
  ⟨positive_iff check_cb2c1575f409_24 s allSeen xs, negative_iff check_cb2c1575f409_24 s allSeen xs⟩
example : tests check_cb2c1575f409_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
