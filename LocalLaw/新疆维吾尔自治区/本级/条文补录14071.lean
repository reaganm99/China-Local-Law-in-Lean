import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第五十一条（节选）　用人单位分支机构经用人单位授权同意，与分支机构的职工方就有关事项进行集体协商和签订、履行集体合同，依照本条例执行。
转引依据与办理记录
-/
def check_505ecf508649_51 : Rule :=
  ⟨"用人单位分支机构经用人单位授权同意，与分支机构的职工方就有关事项进行集体协商和签订、履行集体合同，", "本条例", "执行", .direct⟩
theorem rule_505ecf508649_51 (e : Evidence) :
    documented check_505ecf508649_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_505ecf508649_51.matter = .yes ∧
      e.identified check_505ecf508649_51.basis = .yes ∧ e.fits check_505ecf508649_51.matter check_505ecf508649_51.basis = .yes ∧
      condition check_505ecf508649_51.mode e = true ∧ e.performed check_505ecf508649_51.basis check_505ecf508649_51.action = .yes :=
  documented_iff check_505ecf508649_51 e
example : tests check_505ecf508649_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第四十九条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_6ebf0ceac28a_49 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_6ebf0ceac28a_49 (e : Evidence) :
    documented check_6ebf0ceac28a_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_6ebf0ceac28a_49.matter = .yes ∧
      e.identified check_6ebf0ceac28a_49.basis = .yes ∧ e.fits check_6ebf0ceac28a_49.matter check_6ebf0ceac28a_49.basis = .yes ∧
      condition check_6ebf0ceac28a_49.mode e = true ∧ e.performed check_6ebf0ceac28a_49.basis check_6ebf0ceac28a_49.action = .yes :=
  documented_iff check_6ebf0ceac28a_49 e
example : tests check_6ebf0ceac28a_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第十二条（节选）　食品小作坊、小餐饮店依法需要进行环境影响评价的，应当依照环境影响评价有关法律法规执行。
转引依据与办理记录
-/
def check_60dd0b435128_12 : Rule :=
  ⟨"食品小作坊、小餐饮店依法需要进行环境影响评价的，应当", "环境影响评价有关法律法规", "执行", .direct⟩
theorem rule_60dd0b435128_12 (e : Evidence) :
    documented check_60dd0b435128_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_60dd0b435128_12.matter = .yes ∧
      e.identified check_60dd0b435128_12.basis = .yes ∧ e.fits check_60dd0b435128_12.matter check_60dd0b435128_12.basis = .yes ∧
      condition check_60dd0b435128_12.mode e = true ∧ e.performed check_60dd0b435128_12.basis check_60dd0b435128_12.action = .yes :=
  documented_iff check_60dd0b435128_12 e
example : tests check_60dd0b435128_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第五十三条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩通过电子商务平台经营相关活动的，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_60dd0b435128_53 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩通过电子商务平台经营相关活动的，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_60dd0b435128_53 (e : Evidence) :
    documented check_60dd0b435128_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_60dd0b435128_53.matter = .yes ∧
      e.identified check_60dd0b435128_53.basis = .yes ∧ e.fits check_60dd0b435128_53.matter check_60dd0b435128_53.basis = .yes ∧
      condition check_60dd0b435128_53.mode e = true ∧ e.performed check_60dd0b435128_53.basis check_60dd0b435128_53.action = .yes :=
  documented_iff check_60dd0b435128_53 e
example : tests check_60dd0b435128_53 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第四十四条（节选）　在高速公路收费站区、互通区、服务区等高速公路用地范围内设置广告设施等非公路标志，以及利用跨越高速公路的设施悬挂广告设施等非公路标志，应当按照国家和自治区有关规定办理。
转引依据与办理记录
-/
def check_da3c012ad40b_44 : Rule :=
  ⟨"在高速公路收费站区、互通区、服务区等高速公路用地范围内设置广告设施等非公路标志，以及利用跨越高速公路的设施悬挂广告设施等非公路标志，应当", "国家和自治区有关规定", "办理", .direct⟩
theorem rule_da3c012ad40b_44 (e : Evidence) :
    documented check_da3c012ad40b_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_da3c012ad40b_44.matter = .yes ∧
      e.identified check_da3c012ad40b_44.basis = .yes ∧ e.fits check_da3c012ad40b_44.matter check_da3c012ad40b_44.basis = .yes ∧
      condition check_da3c012ad40b_44.mode e = true ∧ e.performed check_da3c012ad40b_44.basis check_da3c012ad40b_44.action = .yes :=
  documented_iff check_da3c012ad40b_44 e
example : tests check_da3c012ad40b_44 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第六十二条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_da3c012ad40b_62 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_da3c012ad40b_62 (e : Evidence) :
    documented check_da3c012ad40b_62 e = true ↔ e.sameVersion = true ∧ e.inScope check_da3c012ad40b_62.matter = .yes ∧
      e.identified check_da3c012ad40b_62.basis = .yes ∧ e.fits check_da3c012ad40b_62.matter check_da3c012ad40b_62.basis = .yes ∧
      condition check_da3c012ad40b_62.mode e = true ∧ e.performed check_da3c012ad40b_62.basis check_da3c012ad40b_62.action = .yes :=
  documented_iff check_da3c012ad40b_62 e
example : tests check_da3c012ad40b_62 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第六十五条（节选）　在国家和自治区高速公路网规划线位上的一级公路的规划、建设、养护、运营、使用、管理和服务及其相关活动，参照本条例规定执行。
参照依据与可比性记录
-/
def check_da3c012ad40b_65 : Rule :=
  ⟨"在国家和自治区高速公路网规划线位上的一级公路的规划、建设、养护、运营、使用、管理和服务及其相关活动，", "本条例规定", "执行", .reference⟩
theorem rule_da3c012ad40b_65 (e : Evidence) :
    documented check_da3c012ad40b_65 e = true ↔ e.sameVersion = true ∧ e.inScope check_da3c012ad40b_65.matter = .yes ∧
      e.identified check_da3c012ad40b_65.basis = .yes ∧ e.fits check_da3c012ad40b_65.matter check_da3c012ad40b_65.basis = .yes ∧
      condition check_da3c012ad40b_65.mode e = true ∧ e.performed check_da3c012ad40b_65.basis check_da3c012ad40b_65.action = .yes :=
  documented_iff check_da3c012ad40b_65 e
example : tests check_da3c012ad40b_65 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
