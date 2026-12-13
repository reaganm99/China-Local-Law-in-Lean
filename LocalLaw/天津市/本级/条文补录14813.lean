import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第五十四条（节选）　鼓励单位和个人对土壤污染行为进行举报，经查证属实的，按照有关规定对举报人给予奖励。
转引依据与办理记录
-/
def check_3edf90c2581f_54 : Rule :=
  ⟨"鼓励单位和个人对土壤污染行为进行举报，经查证属实的，", "有关规定", "对举报人给予奖励", .direct⟩
theorem rule_3edf90c2581f_54 (e : Evidence) :
    documented check_3edf90c2581f_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_3edf90c2581f_54.matter = .yes ∧
      e.identified check_3edf90c2581f_54.basis = .yes ∧ e.fits check_3edf90c2581f_54.matter check_3edf90c2581f_54.basis = .yes ∧
      condition check_3edf90c2581f_54.mode e = true ∧ e.performed check_3edf90c2581f_54.basis check_3edf90c2581f_54.action = .yes :=
  documented_iff check_3edf90c2581f_54 e
example : tests check_3edf90c2581f_54 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第二十八条（节选）　支持银行业金融机构等依据法律法规，接受符合贷款业务需要的担保方式，并为民营经济组织提供应收账款、仓单、股权、知识产权等权利质押贷款。
转引依据与办理记录
-/
def check_faf73ea8e947_28 : Rule :=
  ⟨"支持银行业金融机构等", "法律法规", "接受符合贷款业务需要的担保方式，并为民营经济组织提供应收账款、仓单、股权、知识产权等权利质押贷款", .direct⟩
theorem rule_faf73ea8e947_28 (e : Evidence) :
    documented check_faf73ea8e947_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_faf73ea8e947_28.matter = .yes ∧
      e.identified check_faf73ea8e947_28.basis = .yes ∧ e.fits check_faf73ea8e947_28.matter check_faf73ea8e947_28.basis = .yes ∧
      condition check_faf73ea8e947_28.mode e = true ∧ e.performed check_faf73ea8e947_28.basis check_faf73ea8e947_28.action = .yes :=
  documented_iff check_faf73ea8e947_28 e
example : tests check_faf73ea8e947_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
