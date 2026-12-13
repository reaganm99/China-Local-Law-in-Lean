import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第十九条（节选）　㵲阳河流域的城镇建设不得擅自调整㵲阳河水系，不得擅自填堵、缩窄、硬化㵲阳河行洪通道。
同句分段核对禁止与禁止
-/
def check_5a1b3fc336a1_19 : Rule :=
  ⟨⟨"㵲阳河流域的城镇建设", .ban, "擅自调整㵲阳河水系"⟩, ⟨"", .ban, "擅自填堵、缩窄、硬化㵲阳河行洪通道"⟩⟩
theorem rule_5a1b3fc336a1_19 (a b : Evidence) :
    review check_5a1b3fc336a1_19 a b =
      (interpret check_5a1b3fc336a1_19.first.mode .yes, interpret check_5a1b3fc336a1_19.second.mode .yes) ↔
      (a.applies check_5a1b3fc336a1_19.first = .yes ∧ a.occurrence check_5a1b3fc336a1_19.first = .yes) ∧
      (b.applies check_5a1b3fc336a1_19.second = .yes ∧ b.occurrence check_5a1b3fc336a1_19.second = .yes) :=
  review_iff check_5a1b3fc336a1_19 a b
example : tests check_5a1b3fc336a1_19 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第二十一条（节选）　利用㵲阳河水域或者水利设施开发各类旅游景观、水上活动、休闲娱乐等项目的，应当符合㵲阳河流域保护综合规划，并依法履行相关行政审批手续，不得影响防洪安全，并与㵲阳河自然和人文景观相协调。
同句分段核对义务与禁止
-/
def check_5a1b3fc336a1_21 : Rule :=
  ⟨⟨"利用㵲阳河水域或者水利设施开发各类旅游景观、水上活动、休闲娱乐等项目的，", .duty, "符合㵲阳河流域保护综合规划，并依法履行相关行政审批手续"⟩, ⟨"", .ban, "影响防洪安全，并与㵲阳河自然和人文景观相协调"⟩⟩
theorem rule_5a1b3fc336a1_21 (a b : Evidence) :
    review check_5a1b3fc336a1_21 a b =
      (interpret check_5a1b3fc336a1_21.first.mode .yes, interpret check_5a1b3fc336a1_21.second.mode .yes) ↔
      (a.applies check_5a1b3fc336a1_21.first = .yes ∧ a.occurrence check_5a1b3fc336a1_21.first = .yes) ∧
      (b.applies check_5a1b3fc336a1_21.second = .yes ∧ b.occurrence check_5a1b3fc336a1_21.second = .yes) :=
  review_iff check_5a1b3fc336a1_21 a b
example : tests check_5a1b3fc336a1_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第十八条（节选）　单位和住户应当将建筑垃圾堆放到指定地点，不得在非指定地点倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。
同句分段核对义务与禁止
-/
def check_1b92b0c33d88_18 : Rule :=
  ⟨⟨"单位和住户", .duty, "将建筑垃圾堆放到指定地点"⟩, ⟨"", .ban, "在非指定地点倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾"⟩⟩
theorem rule_1b92b0c33d88_18 (a b : Evidence) :
    review check_1b92b0c33d88_18 a b =
      (interpret check_1b92b0c33d88_18.first.mode .yes, interpret check_1b92b0c33d88_18.second.mode .yes) ↔
      (a.applies check_1b92b0c33d88_18.first = .yes ∧ a.occurrence check_1b92b0c33d88_18.first = .yes) ∧
      (b.applies check_1b92b0c33d88_18.second = .yes ∧ b.occurrence check_1b92b0c33d88_18.second = .yes) :=
  review_iff check_1b92b0c33d88_18 a b
example : tests check_1b92b0c33d88_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
