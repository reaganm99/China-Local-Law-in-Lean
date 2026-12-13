import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第三十四条（节选）　保修期满后，有约定的，按照约定执行；没有约定或者约定不明确的，按照业主专有部分面积所占比例确定。
两处明示条件及对应事项核对
-/
def check_c72ecc48ed37_34 : Rule :=
  ⟨"保修期满后，有约定的", "按照约定执行", "没有约定或者约定不明确的", "按照业主专有部分面积所占比例确定", .independent⟩
theorem rule_c72ecc48ed37_34 (e : Evidence) :
    ((review check_c72ecc48ed37_34 e).1 = .refer check_c72ecc48ed37_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c72ecc48ed37_34.first = .yes) ∧
    ((review check_c72ecc48ed37_34 e).2 = .refer check_c72ecc48ed37_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c72ecc48ed37_34.second = .yes ∧ additional check_c72ecc48ed37_34 e = .yes) :=
  review_iff check_c72ecc48ed37_34 e
set_option maxRecDepth 4096 in
example : tests check_c72ecc48ed37_34 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第二十条（节选）　精神障碍患者出院，本人没有能力办理出院手续的，监护人应当为其办理出院手续；监护人办理出院手续确有困难或者拒不办理出院手续的，由患者所在单位或者村（居）民委员会办理出院手续。
两处明示条件及对应事项核对
-/
def check_84890e31113d_20 : Rule :=
  ⟨"精神障碍患者出院，本人没有能力办理出院手续的", "监护人应当为其办理出院手续", "监护人办理出院手续确有困难或者拒不办理出院手续的", "由患者所在单位或者村（居）民委员会办理出院手续", .independent⟩
theorem rule_84890e31113d_20 (e : Evidence) :
    ((review check_84890e31113d_20 e).1 = .refer check_84890e31113d_20.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_84890e31113d_20.first = .yes) ∧
    ((review check_84890e31113d_20 e).2 = .refer check_84890e31113d_20.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_84890e31113d_20.second = .yes ∧ additional check_84890e31113d_20 e = .yes) :=
  review_iff check_84890e31113d_20 e
set_option maxRecDepth 4096 in
example : tests check_84890e31113d_20 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第十七条（节选）　电力管理部门对不予立案或者作出撤案处理的，应当书面说明理由并告知当事人；对供电企业及其用电检查人员错误中止用户供电的，应当责成供电企业即日向用户恢复供电。
两处明示条件及对应事项核对
-/
def check_e38e2c5daf31_17 : Rule :=
  ⟨"电力管理部门对不予立案或者作出撤案处理的", "应当书面说明理由并告知当事人", "对供电企业及其用电检查人员错误中止用户供电的", "应当责成供电企业即日向用户恢复供电", .independent⟩
theorem rule_e38e2c5daf31_17 (e : Evidence) :
    ((review check_e38e2c5daf31_17 e).1 = .refer check_e38e2c5daf31_17.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e38e2c5daf31_17.first = .yes) ∧
    ((review check_e38e2c5daf31_17 e).2 = .refer check_e38e2c5daf31_17.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e38e2c5daf31_17.second = .yes ∧ additional check_e38e2c5daf31_17 e = .yes) :=
  review_iff check_e38e2c5daf31_17 e
set_option maxRecDepth 4096 in
example : tests check_e38e2c5daf31_17 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
