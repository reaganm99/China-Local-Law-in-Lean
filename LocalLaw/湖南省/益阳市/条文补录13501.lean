import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《益阳市中心城区资江两岸风貌管控若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d
原文节选
第十一条（节选）　本市行政区域内资江干流涉及的县（区）人民政府，可以参照本规定制定相关管控措施，加强对资江两岸风貌的管理。
参照依据与可比性记录
-/
def check_f82e0f3bdfe6_11 : Rule :=
  ⟨"本市行政区域内资江干流涉及的县（区）人民政府，可以", "本规定", "制定相关管控措施，加强对资江两岸风貌的管理", .reference⟩
theorem rule_f82e0f3bdfe6_11 (e : Evidence) :
    documented check_f82e0f3bdfe6_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_f82e0f3bdfe6_11.matter = .yes ∧
      e.identified check_f82e0f3bdfe6_11.basis = .yes ∧ e.fits check_f82e0f3bdfe6_11.matter check_f82e0f3bdfe6_11.basis = .yes ∧
      condition check_f82e0f3bdfe6_11.mode e = true ∧ e.performed check_f82e0f3bdfe6_11.basis check_f82e0f3bdfe6_11.action = .yes :=
  documented_iff check_f82e0f3bdfe6_11 e
example : tests check_f82e0f3bdfe6_11 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第二十一条（节选）　“安化黑茶”、“安化千两茶”等证明商标注册人应当按照使用管理规则对证明商标的使用进行有效管理或者控制。
转引依据与办理记录
-/
def check_7b9782f5cf34_21 : Rule :=
  ⟨"“安化黑茶”、“安化千两茶”等证明商标注册人应当", "使用管理规则", "对证明商标的使用进行有效管理或者控制", .direct⟩
theorem rule_7b9782f5cf34_21 (e : Evidence) :
    documented check_7b9782f5cf34_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_7b9782f5cf34_21.matter = .yes ∧
      e.identified check_7b9782f5cf34_21.basis = .yes ∧ e.fits check_7b9782f5cf34_21.matter check_7b9782f5cf34_21.basis = .yes ∧
      condition check_7b9782f5cf34_21.mode e = true ∧ e.performed check_7b9782f5cf34_21.basis check_7b9782f5cf34_21.action = .yes :=
  documented_iff check_7b9782f5cf34_21 e
example : tests check_7b9782f5cf34_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第四十五条（节选）　资江流域县（区）人民政府参照本章的规定，建立相应跨区域协作机制。
参照依据与可比性记录
-/
def check_3903067399c5_45 : Rule :=
  ⟨"资江流域县（区）人民政府", "本章的规定", "建立相应跨区域协作机制", .reference⟩
theorem rule_3903067399c5_45 (e : Evidence) :
    documented check_3903067399c5_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_3903067399c5_45.matter = .yes ∧
      e.identified check_3903067399c5_45.basis = .yes ∧ e.fits check_3903067399c5_45.matter check_3903067399c5_45.basis = .yes ∧
      condition check_3903067399c5_45.mode e = true ∧ e.performed check_3903067399c5_45.basis check_3903067399c5_45.action = .yes :=
  documented_iff check_3903067399c5_45 e
example : tests check_3903067399c5_45 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
