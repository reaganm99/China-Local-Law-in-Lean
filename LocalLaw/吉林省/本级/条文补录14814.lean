import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第二十六条（节选）　吉林莫莫格国家级自然保护区、吉林波罗湖国家级自然保护区参照本条例执行。
参照依据与可比性记录
-/
def check_a52e78b2d8da_26 : Rule :=
  ⟨"吉林莫莫格国家级自然保护区、吉林波罗湖国家级自然保护区", "本条例", "执行", .reference⟩
theorem rule_a52e78b2d8da_26 (e : Evidence) :
    documented check_a52e78b2d8da_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_a52e78b2d8da_26.matter = .yes ∧
      e.identified check_a52e78b2d8da_26.basis = .yes ∧ e.fits check_a52e78b2d8da_26.matter check_a52e78b2d8da_26.basis = .yes ∧
      condition check_a52e78b2d8da_26.mode e = true ∧ e.performed check_a52e78b2d8da_26.basis check_a52e78b2d8da_26.action = .yes :=
  documented_iff check_a52e78b2d8da_26 e
example : tests check_a52e78b2d8da_26 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第八十五条（节选）　制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等涉及经营主体经济活动的地方性法规、政府规章和其他规范性文件，应当采取实地调研、座谈会、论证会、听证会等形式，充分听取、合理采纳经营主体和行业协会、商会的意见和建议，并按照国家有关规定开展公平竞争审查，评估对市场竞争的影响，防止排除、限制市场竞争。
转引依据与办理记录
-/
def check_f3f86511181f_85 : Rule :=
  ⟨"制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等涉及经营主体经济活动的地方性法规、政府规章和其他规范性文件，应当采取实地调研、座谈会、论证会、听证会等形式，充分听取、合理采纳经营主体和行业协会、商会的意见和建议，并", "国家有关规定", "开展公平竞争审查，评估对市场竞争的影响，防止排除、限制市场竞争", .direct⟩
theorem rule_f3f86511181f_85 (e : Evidence) :
    documented check_f3f86511181f_85 e = true ↔ e.sameVersion = true ∧ e.inScope check_f3f86511181f_85.matter = .yes ∧
      e.identified check_f3f86511181f_85.basis = .yes ∧ e.fits check_f3f86511181f_85.matter check_f3f86511181f_85.basis = .yes ∧
      condition check_f3f86511181f_85.mode e = true ∧ e.performed check_f3f86511181f_85.basis check_f3f86511181f_85.action = .yes :=
  documented_iff check_f3f86511181f_85 e
example : tests check_f3f86511181f_85 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第二十三条（节选）　使用采伐迹地种植人参的，依照本条例第二十七条规定执行。
转引依据与办理记录
-/
def check_090c60e210c8_23 : Rule :=
  ⟨"使用采伐迹地种植人参的，", "本条例第二十七条规定", "执行", .direct⟩
theorem rule_090c60e210c8_23 (e : Evidence) :
    documented check_090c60e210c8_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_090c60e210c8_23.matter = .yes ∧
      e.identified check_090c60e210c8_23.basis = .yes ∧ e.fits check_090c60e210c8_23.matter check_090c60e210c8_23.basis = .yes ∧
      condition check_090c60e210c8_23.mode e = true ∧ e.performed check_090c60e210c8_23.basis check_090c60e210c8_23.action = .yes :=
  documented_iff check_090c60e210c8_23 e
example : tests check_090c60e210c8_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
