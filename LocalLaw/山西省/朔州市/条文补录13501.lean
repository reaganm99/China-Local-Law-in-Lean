import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第二十四条（节选）　常务委员会会议审议人事任免案、罢免案、撤职案，依照有关法律法规进行。
转引依据与办理记录
-/
def check_75b84e53d7f9_24 : Rule :=
  ⟨"常务委员会会议审议人事任免案、罢免案、撤职案，", "有关法律法规", "进行", .direct⟩
theorem rule_75b84e53d7f9_24 (e : Evidence) :
    documented check_75b84e53d7f9_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_75b84e53d7f9_24.matter = .yes ∧
      e.identified check_75b84e53d7f9_24.basis = .yes ∧ e.fits check_75b84e53d7f9_24.matter check_75b84e53d7f9_24.basis = .yes ∧
      condition check_75b84e53d7f9_24.mode e = true ∧ e.performed check_75b84e53d7f9_24.basis check_75b84e53d7f9_24.action = .yes :=
  documented_iff check_75b84e53d7f9_24 e
example : tests check_75b84e53d7f9_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第四十七条（节选）　常务委员会副主任，副市长的候选人数应比应选人数多一人至三人，常务委员会委员的候选人数应比应选人数多十分之一至五分之一，由市人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。
转引依据与办理记录
-/
def check_6dfd6f3d15ff_47 : Rule :=
  ⟨"常务委员会副主任，副市长的候选人数应比应选人数多一人至三人，常务委员会委员的候选人数应比应选人数多十分之一至五分之一，由市人民代表大会", "应选人数在选举办法中规定", "具体差额数，进行差额选举", .direct⟩
theorem rule_6dfd6f3d15ff_47 (e : Evidence) :
    documented check_6dfd6f3d15ff_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_6dfd6f3d15ff_47.matter = .yes ∧
      e.identified check_6dfd6f3d15ff_47.basis = .yes ∧ e.fits check_6dfd6f3d15ff_47.matter check_6dfd6f3d15ff_47.basis = .yes ∧
      condition check_6dfd6f3d15ff_47.mode e = true ∧ e.performed check_6dfd6f3d15ff_47.basis check_6dfd6f3d15ff_47.action = .yes :=
  documented_iff check_6dfd6f3d15ff_47 e
example : tests check_6dfd6f3d15ff_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第六十二条（节选）　委托所得收益，用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
转引依据与办理记录
-/
def check_038f39fadb8d_62 : Rule :=
  ⟨"委托所得收益，用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分", "业主大会的决定", "使用", .direct⟩
theorem rule_038f39fadb8d_62 (e : Evidence) :
    documented check_038f39fadb8d_62 e = true ↔ e.sameVersion = true ∧ e.inScope check_038f39fadb8d_62.matter = .yes ∧
      e.identified check_038f39fadb8d_62.basis = .yes ∧ e.fits check_038f39fadb8d_62.matter check_038f39fadb8d_62.basis = .yes ∧
      condition check_038f39fadb8d_62.mode e = true ∧ e.performed check_038f39fadb8d_62.basis check_038f39fadb8d_62.action = .yes :=
  documented_iff check_038f39fadb8d_62 e
example : tests check_038f39fadb8d_62 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
