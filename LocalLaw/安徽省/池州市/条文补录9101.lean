import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第二十五条（节选）　市和县、区人民政府应当整合律师、公证、司法鉴定等公共法律服务资源，创新公共法律服务模式，为市场主体提供法律服务和纠纷解决途径。
义务履行逐份记录核对
-/
def check_61756dabb70e_25 : Rule :=
  ⟨"市和县、区人民政府", .duty, "整合律师、公证、司法鉴定等公共法律服务资源，创新公共法律服务模式，为市场主体提供法律服务和纠纷解决途径"⟩
theorem rule_61756dabb70e_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_61756dabb70e_25 s allSeen xs = positive check_61756dabb70e_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_61756dabb70e_25 x) ∧
    (review check_61756dabb70e_25 s allSeen xs = negative check_61756dabb70e_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_61756dabb70e_25 xs = .no) :=
  ⟨positive_iff check_61756dabb70e_25 s allSeen xs, negative_iff check_61756dabb70e_25 s allSeen xs⟩
example : tests check_61756dabb70e_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第六十三条（节选）　市人民政府可以根据本条例制定城市管理方面的具体实施办法。
可选行为逐份记录核对
-/
def check_9ddf1a8e5ec8_63 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定城市管理方面的具体实施办法"⟩
theorem rule_9ddf1a8e5ec8_63 (s allSeen : Fact) (xs : List Entry) :
    (review check_9ddf1a8e5ec8_63 s allSeen xs = positive check_9ddf1a8e5ec8_63.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9ddf1a8e5ec8_63 x) ∧
    (review check_9ddf1a8e5ec8_63 s allSeen xs = negative check_9ddf1a8e5ec8_63.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9ddf1a8e5ec8_63 xs = .no) :=
  ⟨positive_iff check_9ddf1a8e5ec8_63 s allSeen xs, negative_iff check_9ddf1a8e5ec8_63 s allSeen xs⟩
example : tests check_9ddf1a8e5ec8_63 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
