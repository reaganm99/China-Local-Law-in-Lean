import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第四十二条（节选）　违反本条例的行为，相关法律、行政法规对其法律责任有规定的，适用其规定；没有规定的，依照本条例规定执行。
两处明示条件及对应事项核对
-/
def check_7a1870422274_42 : Rule :=
  ⟨"违反本条例的行为，相关法律、行政法规对其法律责任有规定的", "适用其规定", "没有规定的", "依照本条例规定执行", .independent⟩
theorem rule_7a1870422274_42 (e : Evidence) :
    ((review check_7a1870422274_42 e).1 = .refer check_7a1870422274_42.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7a1870422274_42.first = .yes) ∧
    ((review check_7a1870422274_42 e).2 = .refer check_7a1870422274_42.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7a1870422274_42.second = .yes ∧ additional check_7a1870422274_42 e = .yes) :=
  review_iff check_7a1870422274_42 e
set_option maxRecDepth 4096 in
example : tests check_7a1870422274_42 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第四十三条（节选）　经预选确定的，按得票多少顺序排列；票数相等的，按姓名笔划顺序排列。
两处明示条件及对应事项核对
-/
def check_ca5e1d356da0_43 : Rule :=
  ⟨"经预选确定的", "按得票多少顺序排列", "票数相等的", "按姓名笔划顺序排列", .independent⟩
theorem rule_ca5e1d356da0_43 (e : Evidence) :
    ((review check_ca5e1d356da0_43 e).1 = .refer check_ca5e1d356da0_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ca5e1d356da0_43.first = .yes) ∧
    ((review check_ca5e1d356da0_43 e).2 = .refer check_ca5e1d356da0_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ca5e1d356da0_43.second = .yes ∧ additional check_ca5e1d356da0_43 e = .yes) :=
  review_iff check_ca5e1d356da0_43 e
set_option maxRecDepth 4096 in
example : tests check_ca5e1d356da0_43 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第四十一条（节选）　违反本条例第三十三条规定，拒绝视力残疾人携带导盲犬进入公共场所、乘坐公共交通工具的，由街道办事处、乡镇人民政府或者相关部门依据职权责令改正；拒不改正的，对相关单位和个人予以警告或者通报批评。
后续条件和初始情形分开核对
-/
def check_79c697495497_41 : Rule :=
  ⟨"违反本条例第三十三条规定，拒绝视力残疾人携带导盲犬进入公共场所、乘坐公共交通工具的", "由街道办事处、乡镇人民政府或者相关部门依据职权责令改正", "拒不改正的", "对相关单位和个人予以警告或者通报批评", .later⟩
theorem rule_79c697495497_41 (e : Evidence) :
    ((review check_79c697495497_41 e).1 = .refer check_79c697495497_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_79c697495497_41.first = .yes) ∧
    ((review check_79c697495497_41 e).2 = .refer check_79c697495497_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_79c697495497_41.second = .yes ∧ additional check_79c697495497_41 e = .yes) :=
  review_iff check_79c697495497_41 e
set_option maxRecDepth 4096 in
example : tests check_79c697495497_41 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第七十七条（节选）　对违反本条例规定的行为，有关法律、法规已经规定法律责任的，适用其规定；法律、法规没有规定的，适用本条例的规定。
两处明示条件及对应事项核对
-/
def check_c07088b7d566_77 : Rule :=
  ⟨"对违反本条例规定的行为，有关法律、法规已经规定法律责任的", "适用其规定", "法律、法规没有规定的", "适用本条例的规定", .independent⟩
theorem rule_c07088b7d566_77 (e : Evidence) :
    ((review check_c07088b7d566_77 e).1 = .refer check_c07088b7d566_77.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c07088b7d566_77.first = .yes) ∧
    ((review check_c07088b7d566_77 e).2 = .refer check_c07088b7d566_77.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c07088b7d566_77.second = .yes ∧ additional check_c07088b7d566_77 e = .yes) :=
  review_iff check_c07088b7d566_77 e
set_option maxRecDepth 4096 in
example : tests check_c07088b7d566_77 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第二十五条（节选）　公房尚未出售的，产权单位是业主；已出售的，购房人是业主。
两处明示条件及对应事项核对
-/
def check_f6387d871123_25 : Rule :=
  ⟨"公房尚未出售的", "产权单位是业主", "已出售的", "购房人是业主", .independent⟩
theorem rule_f6387d871123_25 (e : Evidence) :
    ((review check_f6387d871123_25 e).1 = .refer check_f6387d871123_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f6387d871123_25.first = .yes) ∧
    ((review check_f6387d871123_25 e).2 = .refer check_f6387d871123_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f6387d871123_25.second = .yes ∧ additional check_f6387d871123_25 e = .yes) :=
  review_iff check_f6387d871123_25 e
set_option maxRecDepth 4096 in
example : tests check_f6387d871123_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
