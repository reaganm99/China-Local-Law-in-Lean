import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第八条（节选）　自然保护区的面积和保护区界线，由林业主管部门征求有关乡、镇人民政府的意见后提出方案，经所在市、县、自治县人民政府同意，按照本条例第三条规定报批。
转引依据与办理记录
-/
def check_ad12079c27ff_8 : Rule :=
  ⟨"自然保护区的面积和保护区界线，由林业主管部门征求有关乡、镇人民政府的意见后提出方案，经所在市、县、自治县人民政府同意，", "本条例第三条规定", "报批", .direct⟩
theorem rule_ad12079c27ff_8 (e : Evidence) :
    documented check_ad12079c27ff_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_ad12079c27ff_8.matter = .yes ∧
      e.identified check_ad12079c27ff_8.basis = .yes ∧ e.fits check_ad12079c27ff_8.matter check_ad12079c27ff_8.basis = .yes ∧
      condition check_ad12079c27ff_8.mode e = true ∧ e.performed check_ad12079c27ff_8.basis check_ad12079c27ff_8.action = .yes :=
  documented_iff check_ad12079c27ff_8 e
example : tests check_ad12079c27ff_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第二十八条（节选）　从对外开放港口出境入境的船舶，按照国家有关规定办理出境入境边防检查手续。
转引依据与办理记录
-/
def check_a3235f4120e7_28 : Rule :=
  ⟨"从对外开放港口出境入境的船舶，", "国家有关规定", "办理出境入境边防检查手续", .direct⟩
theorem rule_a3235f4120e7_28 (e : Evidence) :
    documented check_a3235f4120e7_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_a3235f4120e7_28.matter = .yes ∧
      e.identified check_a3235f4120e7_28.basis = .yes ∧ e.fits check_a3235f4120e7_28.matter check_a3235f4120e7_28.basis = .yes ∧
      condition check_a3235f4120e7_28.mode e = true ∧ e.performed check_a3235f4120e7_28.basis check_a3235f4120e7_28.action = .yes :=
  documented_iff check_a3235f4120e7_28 e
example : tests check_a3235f4120e7_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第十六条（节选）　代理招商贡献突出的，按照有关规定给予奖励。
转引依据与办理记录
-/
def check_f121466f2ac8_16 : Rule :=
  ⟨"代理招商贡献突出的，", "有关规定", "给予奖励", .direct⟩
theorem rule_f121466f2ac8_16 (e : Evidence) :
    documented check_f121466f2ac8_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_f121466f2ac8_16.matter = .yes ∧
      e.identified check_f121466f2ac8_16.basis = .yes ∧ e.fits check_f121466f2ac8_16.matter check_f121466f2ac8_16.basis = .yes ∧
      condition check_f121466f2ac8_16.mode e = true ∧ e.performed check_f121466f2ac8_16.basis check_f121466f2ac8_16.action = .yes :=
  documented_iff check_f121466f2ac8_16 e
example : tests check_f121466f2ac8_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
