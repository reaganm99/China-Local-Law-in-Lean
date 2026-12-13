import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第九条（节选）　鼓励通过捐赠等方式设立仰韶文化遗址保护社会基金，专门用于仰韶文化遗址保护，任何组织和个人不得侵占、挪用。
禁止事项正反记录核对
-/
def check_249386732b22_9 : Rule :=
  ⟨"鼓励通过捐赠等方式设立仰韶文化遗址保护社会基金，专门用于仰韶文化遗址保护，任何组织和个人", .ban, "侵占、挪用"⟩
theorem rule_249386732b22_9 (e : Evidence) :
    (review check_249386732b22_9 e = present check_249386732b22_9.mode ↔ eligible check_249386732b22_9 e ∧
      e.confirms check_249386732b22_9.conduct = .yes ∧ e.refutes check_249386732b22_9.conduct = .no) ∧
    (review check_249386732b22_9 e = absent check_249386732b22_9.mode ↔ eligible check_249386732b22_9 e ∧
      e.confirms check_249386732b22_9.conduct = .no ∧ e.refutes check_249386732b22_9.conduct = .yes) ∧
    (review check_249386732b22_9 e = .conflict ↔ eligible check_249386732b22_9 e ∧
      e.confirms check_249386732b22_9.conduct = .yes ∧ e.refutes check_249386732b22_9.conduct = .yes) :=
  outcomes check_249386732b22_9 e
example : tests check_249386732b22_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第十六条（节选）　环境协调区内，新建、改建、扩建房屋的，应当根据传统村落保护发展规划总体要求，做好自然环境保护，为核心保护区和建设控制地带提供良好的保护屏障和景观背景。
应为事项正反记录核对
-/
def check_f9f1e2a64f0d_16 : Rule :=
  ⟨"环境协调区内，新建、改建、扩建房屋的，", .duty, "根据传统村落保护发展规划总体要求，做好自然环境保护，为核心保护区和建设控制地带提供良好的保护屏障和景观背景"⟩
theorem rule_f9f1e2a64f0d_16 (e : Evidence) :
    (review check_f9f1e2a64f0d_16 e = present check_f9f1e2a64f0d_16.mode ↔ eligible check_f9f1e2a64f0d_16 e ∧
      e.confirms check_f9f1e2a64f0d_16.conduct = .yes ∧ e.refutes check_f9f1e2a64f0d_16.conduct = .no) ∧
    (review check_f9f1e2a64f0d_16 e = absent check_f9f1e2a64f0d_16.mode ↔ eligible check_f9f1e2a64f0d_16 e ∧
      e.confirms check_f9f1e2a64f0d_16.conduct = .no ∧ e.refutes check_f9f1e2a64f0d_16.conduct = .yes) ∧
    (review check_f9f1e2a64f0d_16 e = .conflict ↔ eligible check_f9f1e2a64f0d_16 e ∧
      e.confirms check_f9f1e2a64f0d_16.conduct = .yes ∧ e.refutes check_f9f1e2a64f0d_16.conduct = .yes) :=
  outcomes check_f9f1e2a64f0d_16 e
example : tests check_f9f1e2a64f0d_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第二十七条（节选）　住宿、餐饮以及机关、院校等产生厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。
应为事项正反记录核对
-/
def check_82213b7c4ea9_27 : Rule :=
  ⟨"住宿、餐饮以及机关、院校等产生厨余垃圾的单位和其他生产经营者，", .duty, "将厨余垃圾交由具备相应资质条件的单位进行无害化处理"⟩
theorem rule_82213b7c4ea9_27 (e : Evidence) :
    (review check_82213b7c4ea9_27 e = present check_82213b7c4ea9_27.mode ↔ eligible check_82213b7c4ea9_27 e ∧
      e.confirms check_82213b7c4ea9_27.conduct = .yes ∧ e.refutes check_82213b7c4ea9_27.conduct = .no) ∧
    (review check_82213b7c4ea9_27 e = absent check_82213b7c4ea9_27.mode ↔ eligible check_82213b7c4ea9_27 e ∧
      e.confirms check_82213b7c4ea9_27.conduct = .no ∧ e.refutes check_82213b7c4ea9_27.conduct = .yes) ∧
    (review check_82213b7c4ea9_27 e = .conflict ↔ eligible check_82213b7c4ea9_27 e ∧
      e.confirms check_82213b7c4ea9_27.conduct = .yes ∧ e.refutes check_82213b7c4ea9_27.conduct = .yes) :=
  outcomes check_82213b7c4ea9_27 e
example : tests check_82213b7c4ea9_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_6706978b09b5_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_6706978b09b5_3 (e : Evidence) :
    (review check_6706978b09b5_3 e = present check_6706978b09b5_3.mode ↔ eligible check_6706978b09b5_3 e ∧
      e.confirms check_6706978b09b5_3.conduct = .yes ∧ e.refutes check_6706978b09b5_3.conduct = .no) ∧
    (review check_6706978b09b5_3 e = absent check_6706978b09b5_3.mode ↔ eligible check_6706978b09b5_3 e ∧
      e.confirms check_6706978b09b5_3.conduct = .no ∧ e.refutes check_6706978b09b5_3.conduct = .yes) ∧
    (review check_6706978b09b5_3 e = .conflict ↔ eligible check_6706978b09b5_3 e ∧
      e.confirms check_6706978b09b5_3.conduct = .yes ∧ e.refutes check_6706978b09b5_3.conduct = .yes) :=
  outcomes check_6706978b09b5_3 e
example : tests check_6706978b09b5_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
