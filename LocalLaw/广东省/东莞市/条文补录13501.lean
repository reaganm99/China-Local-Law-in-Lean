import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第三十二条（节选）　房屋权属不清或者房屋所有权人下落不明时，实际使用人或者财产代管人应当按照前款规定承担房屋管理维护责任。
转引依据与办理记录
-/
def check_6f9e7ad19338_32 : Rule :=
  ⟨"房屋权属不清或者房屋所有权人下落不明时，实际使用人或者财产代管人应当", "前款规定", "承担房屋管理维护责任", .direct⟩
theorem rule_6f9e7ad19338_32 (e : Evidence) :
    documented check_6f9e7ad19338_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_6f9e7ad19338_32.matter = .yes ∧
      e.identified check_6f9e7ad19338_32.basis = .yes ∧ e.fits check_6f9e7ad19338_32.matter check_6f9e7ad19338_32.basis = .yes ∧
      condition check_6f9e7ad19338_32.mode e = true ∧ e.performed check_6f9e7ad19338_32.basis check_6f9e7ad19338_32.action = .yes :=
  documented_iff check_6f9e7ad19338_32 e
example : tests check_6f9e7ad19338_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第三十五条（节选）　对违反本条例规定的行为，依照相关法律、法规予以处理。
转引依据与办理记录
-/
def check_3dc571c50201_35 : Rule :=
  ⟨"对违反本条例规定的行为，", "相关法律、法规", "予以处理", .direct⟩
theorem rule_3dc571c50201_35 (e : Evidence) :
    documented check_3dc571c50201_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_3dc571c50201_35.matter = .yes ∧
      e.identified check_3dc571c50201_35.basis = .yes ∧ e.fits check_3dc571c50201_35.matter check_3dc571c50201_35.basis = .yes ∧
      condition check_3dc571c50201_35.mode e = true ∧ e.performed check_3dc571c50201_35.basis check_3dc571c50201_35.action = .yes :=
  documented_iff check_3dc571c50201_35 e
example : tests check_3dc571c50201_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第四十七条（节选）　具备饮用水功能的地下水源地及水质的保护、监督和管理依据有关法律法规执行。
转引依据与办理记录
-/
def check_9e981f3d65a4_47 : Rule :=
  ⟨"具备饮用水功能的地下水源地及水质的保护、监督和管理", "有关法律法规", "执行", .direct⟩
theorem rule_9e981f3d65a4_47 (e : Evidence) :
    documented check_9e981f3d65a4_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_9e981f3d65a4_47.matter = .yes ∧
      e.identified check_9e981f3d65a4_47.basis = .yes ∧ e.fits check_9e981f3d65a4_47.matter check_9e981f3d65a4_47.basis = .yes ∧
      condition check_9e981f3d65a4_47.mode e = true ∧ e.performed check_9e981f3d65a4_47.basis check_9e981f3d65a4_47.action = .yes :=
  documented_iff check_9e981f3d65a4_47 e
example : tests check_9e981f3d65a4_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
