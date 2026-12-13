import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第十二条（节选）　正常死亡遗体的火化，须由公安派出所或乡（镇）人民政府、街道办事处，或逝者生前所在单位、临终前的医疗机构出具死亡证明。
单字义务词与主语或事项与履行记录
-/
def check_1bbf353f357e_12 : Rule :=
  ⟨"正常死亡遗体的火化，", .subject, "须由公安派出所或乡（镇）人民政府、街道办事处，或逝者生前所在单位、临终前的医疗机构出具死亡证明"⟩
theorem rule_1bbf353f357e_12 (e : Evidence) :
    review check_1bbf353f357e_12 e = .supports ↔ e.scope check_1bbf353f357e_12.lead = .yes ∧
      e.subject check_1bbf353f357e_12.lead = .yes ∧ frameMatches check_1bbf353f357e_12 e = .yes ∧ e.excepted = .no ∧
      found check_1bbf353f357e_12 e true = true ∧ found check_1bbf353f357e_12 e false = false :=
  support_iff check_1bbf353f357e_12 e
example : tests check_1bbf353f357e_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
