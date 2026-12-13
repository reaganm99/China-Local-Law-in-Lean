import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第九条（节选）　编制海绵城市建设专项规划应当坚持系统思维和韧性城市理念，依托长江以及金沙江、岷江等长江干支流水系和翠屏山、龙头山、七星山等山体形成的自然生态空间和地形地貌，加强城市生态环境治理，将控制雨水径流同防治城市内涝、促进雨水资源化利用相结合，科学规划建设海绵城市设施。
义务限定核对·原则要求
-/
def check_bc812ecb41d5_9 : Rule :=
  ⟨"编制海绵城市建设专项规划应当", .principle, "坚持系统思维和韧性城市理念，依托长江以及金沙江、岷江等长江干支流水系和翠屏山、龙头山、七星山等山体形成的自然生态空间和地形地貌，加强城市生态环境治理，将控制雨水径流同防治城市内涝、促进雨水资源化利用相结合，科学规划建设海绵城市设施"⟩
theorem rule_bc812ecb41d5_9 (e : Evidence) :
    (review check_bc812ecb41d5_9 e = .matched ↔
      e.scope check_bc812ecb41d5_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc812ecb41d5_9.conduct = .yes ∧ e.qualification check_bc812ecb41d5_9.aspect check_bc812ecb41d5_9.conduct = .yes) ∧
    (review check_bc812ecb41d5_9 e = .wrongQualification ↔
      e.scope check_bc812ecb41d5_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc812ecb41d5_9.conduct = .yes ∧ e.qualification check_bc812ecb41d5_9.aspect check_bc812ecb41d5_9.conduct = .no) :=
  outcomes check_bc812ecb41d5_9 e
example : tests check_bc812ecb41d5_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第二十三条（节选）　电动自行车应当在电动自行车停放场所、停放区域有序停放。
义务限定核对·时间地点或场合
-/
def check_9c7c73fd3ca0_23 : Rule :=
  ⟨"电动自行车应当", .occasion, "在电动自行车停放场所、停放区域有序停放"⟩
theorem rule_9c7c73fd3ca0_23 (e : Evidence) :
    (review check_9c7c73fd3ca0_23 e = .matched ↔
      e.scope check_9c7c73fd3ca0_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_9c7c73fd3ca0_23.conduct = .yes ∧ e.qualification check_9c7c73fd3ca0_23.aspect check_9c7c73fd3ca0_23.conduct = .yes) ∧
    (review check_9c7c73fd3ca0_23 e = .wrongQualification ↔
      e.scope check_9c7c73fd3ca0_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_9c7c73fd3ca0_23.conduct = .yes ∧ e.qualification check_9c7c73fd3ca0_23.aspect check_9c7c73fd3ca0_23.conduct = .no) :=
  outcomes check_9c7c73fd3ca0_23 e
example : tests check_9c7c73fd3ca0_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
