import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第二条（节选）　㵲阳河流域内世界自然遗产地、自然保护区、风景名胜区、国家森林公园等的管理保护，依照有关法律法规规定执行。
转引依据与办理记录
-/
def check_5a1b3fc336a1_2 : Rule :=
  ⟨"㵲阳河流域内世界自然遗产地、自然保护区、风景名胜区、国家森林公园等的管理保护，", "有关法律法规规定", "执行", .direct⟩
theorem rule_5a1b3fc336a1_2 (e : Evidence) :
    documented check_5a1b3fc336a1_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_5a1b3fc336a1_2.matter = .yes ∧
      e.identified check_5a1b3fc336a1_2.basis = .yes ∧ e.fits check_5a1b3fc336a1_2.matter check_5a1b3fc336a1_2.basis = .yes ∧
      condition check_5a1b3fc336a1_2.mode e = true ∧ e.performed check_5a1b3fc336a1_2.basis check_5a1b3fc336a1_2.action = .yes :=
  documented_iff check_5a1b3fc336a1_2 e
example : tests check_5a1b3fc336a1_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第五十七条（节选）　㵲阳河流域其他支流的管理保护，可以参照本条例执行。
参照依据与可比性记录
-/
def check_5a1b3fc336a1_57 : Rule :=
  ⟨"㵲阳河流域其他支流的管理保护，可以", "本条例", "执行", .reference⟩
theorem rule_5a1b3fc336a1_57 (e : Evidence) :
    documented check_5a1b3fc336a1_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_5a1b3fc336a1_57.matter = .yes ∧
      e.identified check_5a1b3fc336a1_57.basis = .yes ∧ e.fits check_5a1b3fc336a1_57.matter check_5a1b3fc336a1_57.basis = .yes ∧
      condition check_5a1b3fc336a1_57.mode e = true ∧ e.performed check_5a1b3fc336a1_57.basis check_5a1b3fc336a1_57.action = .yes :=
  documented_iff check_5a1b3fc336a1_57 e
example : tests check_5a1b3fc336a1_57 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第十四条（节选）　重点保护区域严格按照《中华人民共和国自然保护区条例》和《国家级自然公园管理办法（试行）》等法规执行。
转引依据与办理记录
-/
def check_97375c274624_14 : Rule :=
  ⟨"重点保护区域严格", "《中华人民共和国自然保护区条例》和《国家级自然公园管理办法（试行）》等法规", "执行", .direct⟩
theorem rule_97375c274624_14 (e : Evidence) :
    documented check_97375c274624_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_97375c274624_14.matter = .yes ∧
      e.identified check_97375c274624_14.basis = .yes ∧ e.fits check_97375c274624_14.matter check_97375c274624_14.basis = .yes ∧
      condition check_97375c274624_14.mode e = true ∧ e.performed check_97375c274624_14.basis check_97375c274624_14.action = .yes :=
  documented_iff check_97375c274624_14 e
example : tests check_97375c274624_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第七条（节选）　对在隆里古城保护工作中做出突出贡献的单位和个人，按照国家和省的有关规定予以表彰和奖励。
转引依据与办理记录
-/
def check_7f70057ee054_7 : Rule :=
  ⟨"对在隆里古城保护工作中做出突出贡献的单位和个人，", "国家和省的有关规定", "予以表彰和奖励", .direct⟩
theorem rule_7f70057ee054_7 (e : Evidence) :
    documented check_7f70057ee054_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_7f70057ee054_7.matter = .yes ∧
      e.identified check_7f70057ee054_7.basis = .yes ∧ e.fits check_7f70057ee054_7.matter check_7f70057ee054_7.basis = .yes ∧
      condition check_7f70057ee054_7.mode e = true ∧ e.performed check_7f70057ee054_7.basis check_7f70057ee054_7.action = .yes :=
  documented_iff check_7f70057ee054_7 e
example : tests check_7f70057ee054_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第十四条（节选）　隆里古城保护范围内的文物保护，按照文物保护法律法规的规定执行。
转引依据与办理记录
-/
def check_7f70057ee054_14 : Rule :=
  ⟨"隆里古城保护范围内的文物保护，", "文物保护法律法规的规定", "执行", .direct⟩
theorem rule_7f70057ee054_14 (e : Evidence) :
    documented check_7f70057ee054_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_7f70057ee054_14.matter = .yes ∧
      e.identified check_7f70057ee054_14.basis = .yes ∧ e.fits check_7f70057ee054_14.matter check_7f70057ee054_14.basis = .yes ∧
      condition check_7f70057ee054_14.mode e = true ∧ e.performed check_7f70057ee054_14.basis check_7f70057ee054_14.action = .yes :=
  documented_iff check_7f70057ee054_14 e
example : tests check_7f70057ee054_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
