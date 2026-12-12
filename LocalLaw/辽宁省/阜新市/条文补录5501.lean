import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文节选
第十条（节选）　商品经营者与服务提供者应当依法经营、诚信经营、公平竞争、文明服务，自觉保障消费者合法权益。
依法履行事项核对
-/
def check_a14bdb803209_10 : Rule := ⟨"", "商品经营者与服务提供者", .duty, "经营、诚信经营、公平竞争、文明服务，自觉保障消费者合法权益"⟩
theorem rule_a14bdb803209_10 (e : Evidence) :
    review check_a14bdb803209_10 e = .confirmed ↔ verified check_a14bdb803209_10 e :=
  verified_iff check_a14bdb803209_10 e
example : tests check_a14bdb803209_10 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文节选
第十五条（节选）　温泉水资源开发利用中，涉及矿产资源、水资源、生态保护等方面违法行为的，由各相关部门依法予以处罚。
依法办理主体核对
-/
def check_690f2cf3bbcb_15 : Rule := ⟨"温泉水资源开发利用中，涉及矿产资源、水资源、生态保护等方面违法行为的，", "各相关部门", .assigned, "予以处罚"⟩
theorem rule_690f2cf3bbcb_15 (e : Evidence) :
    review check_690f2cf3bbcb_15 e = .confirmed ↔ verified check_690f2cf3bbcb_15 e :=
  verified_iff check_690f2cf3bbcb_15 e
example : tests check_690f2cf3bbcb_15 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
