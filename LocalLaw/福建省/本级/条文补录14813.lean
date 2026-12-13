import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第十条（节选）　县级以上地方人民政府及地方总工会对遵守劳动法律法规、维护职工合法权益和开展工会劳动法律监督成绩显著的单位和个人，按照有关规定给予表彰奖励。
转引依据与办理记录
-/
def check_65c6174df4a3_10 : Rule :=
  ⟨"县级以上地方人民政府及地方总工会对遵守劳动法律法规、维护职工合法权益和开展工会劳动法律监督成绩显著的单位和个人，", "有关规定", "给予表彰奖励", .direct⟩
theorem rule_65c6174df4a3_10 (e : Evidence) :
    documented check_65c6174df4a3_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_65c6174df4a3_10.matter = .yes ∧
      e.identified check_65c6174df4a3_10.basis = .yes ∧ e.fits check_65c6174df4a3_10.matter check_65c6174df4a3_10.basis = .yes ∧
      condition check_65c6174df4a3_10.mode e = true ∧ e.performed check_65c6174df4a3_10.basis check_65c6174df4a3_10.action = .yes :=
  documented_iff check_65c6174df4a3_10 e
example : tests check_65c6174df4a3_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第三十七条（节选）　盗伐、滥伐林木的，按照森林法第三十九条和森林法实施条例第三十八条、第三十九条处理。
转引依据与办理记录
-/
def check_16e65e9f344c_37 : Rule :=
  ⟨"盗伐、滥伐林木的，", "森林法第三十九条和森林法实施条例第三十八条、第三十九条", "处理", .direct⟩
theorem rule_16e65e9f344c_37 (e : Evidence) :
    documented check_16e65e9f344c_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_16e65e9f344c_37.matter = .yes ∧
      e.identified check_16e65e9f344c_37.basis = .yes ∧ e.fits check_16e65e9f344c_37.matter check_16e65e9f344c_37.basis = .yes ∧
      condition check_16e65e9f344c_37.mode e = true ∧ e.performed check_16e65e9f344c_37.basis check_16e65e9f344c_37.action = .yes :=
  documented_iff check_16e65e9f344c_37 e
example : tests check_16e65e9f344c_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第四十七条（节选）　实施海上搜寻救助时，涉及遇险船舶、海上设施等财产救助的，依照《中华人民共和国海商法》等有关法律、法规的规定实施。
转引依据与办理记录
-/
def check_f310a655a25c_47 : Rule :=
  ⟨"实施海上搜寻救助时，涉及遇险船舶、海上设施等财产救助的，", "《中华人民共和国海商法》等有关法律、法规的规定", "实施", .direct⟩
theorem rule_f310a655a25c_47 (e : Evidence) :
    documented check_f310a655a25c_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_f310a655a25c_47.matter = .yes ∧
      e.identified check_f310a655a25c_47.basis = .yes ∧ e.fits check_f310a655a25c_47.matter check_f310a655a25c_47.basis = .yes ∧
      condition check_f310a655a25c_47.mode e = true ∧ e.performed check_f310a655a25c_47.basis check_f310a655a25c_47.action = .yes :=
  documented_iff check_f310a655a25c_47 e
example : tests check_f310a655a25c_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第二十二条（节选）　渔业船舶所有权和国籍的登记，由渔政渔港监督机构按照国家有关规定办理。
转引依据与办理记录
-/
def check_e15f6fdb746a_22 : Rule :=
  ⟨"渔业船舶所有权和国籍的登记，由渔政渔港监督机构", "国家有关规定", "办理", .direct⟩
theorem rule_e15f6fdb746a_22 (e : Evidence) :
    documented check_e15f6fdb746a_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_e15f6fdb746a_22.matter = .yes ∧
      e.identified check_e15f6fdb746a_22.basis = .yes ∧ e.fits check_e15f6fdb746a_22.matter check_e15f6fdb746a_22.basis = .yes ∧
      condition check_e15f6fdb746a_22.mode e = true ∧ e.performed check_e15f6fdb746a_22.basis check_e15f6fdb746a_22.action = .yes :=
  documented_iff check_e15f6fdb746a_22 e
example : tests check_e15f6fdb746a_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第十条（节选）　经营印刷业、报废机动车回收业、互联网上网服务营业场所，依照国务院《印刷业管理条例》、《报废汽车回收管理办法》、《互联网上网服务营业场所管理条例》等国家有关法律、法规执行。
转引依据与办理记录
-/
def check_c4cdc9040c4a_10 : Rule :=
  ⟨"经营印刷业、报废机动车回收业、互联网上网服务营业场所，", "国务院《印刷业管理条例》、《报废汽车回收管理办法》、《互联网上网服务营业场所管理条例》等国家有关法律、法规", "执行", .direct⟩
theorem rule_c4cdc9040c4a_10 (e : Evidence) :
    documented check_c4cdc9040c4a_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_c4cdc9040c4a_10.matter = .yes ∧
      e.identified check_c4cdc9040c4a_10.basis = .yes ∧ e.fits check_c4cdc9040c4a_10.matter check_c4cdc9040c4a_10.basis = .yes ∧
      condition check_c4cdc9040c4a_10.mode e = true ∧ e.performed check_c4cdc9040c4a_10.basis check_c4cdc9040c4a_10.action = .yes :=
  documented_iff check_c4cdc9040c4a_10 e
example : tests check_c4cdc9040c4a_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
