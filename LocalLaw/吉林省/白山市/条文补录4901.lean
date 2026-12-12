import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第二十条（节选）　各级人民政府及其有关部门、企业事业单位和其他社会组织应当依托石人血泪山爱国主义教育基地，广泛开展传承和弘扬爱国主义宣传教育活动，铭记历史、砥砺前行。石人血泪山保护工作机构应当为传承和弘扬爱国主义教育活动提供支持。
两项义务分句核对
-/
def check_97fb5d52596e_20 : Rule :=
  ⟨⟨"各级人民政府及其有关部门、企业事业单位和其他社会组织", .must, "依托石人血泪山爱国主义教育基地，广泛开展传承和弘扬爱国主义宣传教育活动，铭记历史、砥砺前行"⟩, ⟨"石人血泪山保护工作机构", .must, "为传承和弘扬爱国主义教育活动提供支持"⟩⟩
theorem rule_97fb5d52596e_20 (e : Evidence) :
    review check_97fb5d52596e_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_97fb5d52596e_20.first = .yes ∧ e.happened true check_97fb5d52596e_20.first = desired .must) ∧
      (e.applies false check_97fb5d52596e_20.second = .yes ∧ e.happened false check_97fb5d52596e_20.second = desired .must) :=
  both_iff check_97fb5d52596e_20 e
example : tests check_97fb5d52596e_20 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第十二条（节选）　餐厨垃圾产生、收运、处理单位应当建立台账，真实、完整记录餐厨垃圾来源、数量、去向、处理方法、产品流向、运行数据等情况。餐厨垃圾收运、处理单位应当于每月底向环境卫生主管部门报送餐厨垃圾收运、处理情况统计报表。
两项义务分句核对
-/
def check_807655db570e_12 : Rule :=
  ⟨⟨"餐厨垃圾产生、收运、处理单位", .must, "建立台账，真实、完整记录餐厨垃圾来源、数量、去向、处理方法、产品流向、运行数据等情况"⟩, ⟨"餐厨垃圾收运、处理单位", .must, "于每月底向环境卫生主管部门报送餐厨垃圾收运、处理情况统计报表"⟩⟩
theorem rule_807655db570e_12 (e : Evidence) :
    review check_807655db570e_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_807655db570e_12.first = .yes ∧ e.happened true check_807655db570e_12.first = desired .must) ∧
      (e.applies false check_807655db570e_12.second = .yes ∧ e.happened false check_807655db570e_12.second = desired .must) :=
  both_iff check_807655db570e_12 e
example : tests check_807655db570e_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
