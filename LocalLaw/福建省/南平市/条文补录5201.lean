import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第二十九条（节选）　科技特派员履职期间取得的知识产权归属和利益分配办法，依照有关法律规定执行。
单类引用要求核对
-/
def check_1337f75b0e61_29 : Rule :=
  ⟨"科技特派员履职期间取得的知识产权归属和利益分配办法，", "依照有关法律规定", .laws, none, "执行"⟩
theorem rule_1337f75b0e61_29 (e : Evidence) :
    review check_1337f75b0e61_29 e = .conforms ↔ aligned check_1337f75b0e61_29 e :=
  aligned_iff check_1337f75b0e61_29 e
example : tests check_1337f75b0e61_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第八条（节选）　所有权人和使用权人可以按照有关法律、法规的规定，参与管理朱子文化遗存保护的相关事务。
两类引用要求核对
-/
def check_e2baa7a7ae66_8 : Rule :=
  ⟨"所有权人和使用权人可以", "按照有关法律、法规的规定", .laws, (some .regulations), "参与管理朱子文化遗存保护的相关事务"⟩
theorem rule_e2baa7a7ae66_8 (e : Evidence) :
    review check_e2baa7a7ae66_8 e = .conforms ↔ aligned check_e2baa7a7ae66_8 e :=
  aligned_iff check_e2baa7a7ae66_8 e
example : tests check_e2baa7a7ae66_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第十五条（节选）　河岸生态地保护纳入自然资源资产离任审计，按照国家有关规定，对依法属于审计监督对象，负有自然资源资产管理和生态环境保护责任的领导干部开展自然资源资产离任审计。
单类引用要求核对
-/
def check_bbaf48241c89_15 : Rule :=
  ⟨"河岸生态地保护纳入自然资源资产离任审计，", "按照国家有关规定", .national, none, "对依法属于审计监督对象，负有自然资源资产管理和生态环境保护责任的领导干部开展自然资源资产离任审计"⟩
theorem rule_bbaf48241c89_15 (e : Evidence) :
    review check_bbaf48241c89_15 e = .conforms ↔ aligned check_bbaf48241c89_15 e :=
  aligned_iff check_bbaf48241c89_15 e
example : tests check_bbaf48241c89_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
