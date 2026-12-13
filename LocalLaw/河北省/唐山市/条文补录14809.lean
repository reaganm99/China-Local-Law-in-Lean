import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第六十九条（节选）　建筑物维修，在国家规定保修期内由建设单位负责，不得故意拖延；保修期满后，保修期内报告的维修事项，应当由建设单位完成维修。
同句分段核对禁止与义务
-/
def check_25c00395baee_69 : Rule :=
  ⟨⟨"建筑物维修，在国家规定保修期内由建设单位负责，", .ban, "故意拖延"⟩, ⟨"保修期满后，保修期内报告的维修事项，", .duty, "由建设单位完成维修"⟩⟩
theorem rule_25c00395baee_69 (a b : Evidence) :
    review check_25c00395baee_69 a b =
      (interpret check_25c00395baee_69.first.mode .yes, interpret check_25c00395baee_69.second.mode .yes) ↔
      (a.applies check_25c00395baee_69.first = .yes ∧ a.occurrence check_25c00395baee_69.first = .yes) ∧
      (b.applies check_25c00395baee_69.second = .yes ∧ b.occurrence check_25c00395baee_69.second = .yes) :=
  review_iff check_25c00395baee_69 a b
example : tests check_25c00395baee_69 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第二十一条（节选）　未成年人的父母或者其他监护人在干预未成年人不良行为时遇到困难的，可以向学校、村（居）民委员会或者有关社会组织等寻求帮助，相关机构或者组织应当及时提供帮助。
同句分段核对可选行为与义务
-/
def check_81ba530044de_21 : Rule :=
  ⟨⟨"未成年人的父母或者其他监护人在干预未成年人不良行为时遇到困难的，", .option, "向学校、村（居）民委员会或者有关社会组织等寻求帮助"⟩, ⟨"相关机构或者组织", .duty, "及时提供帮助"⟩⟩
theorem rule_81ba530044de_21 (a b : Evidence) :
    review check_81ba530044de_21 a b =
      (interpret check_81ba530044de_21.first.mode .yes, interpret check_81ba530044de_21.second.mode .yes) ↔
      (a.applies check_81ba530044de_21.first = .yes ∧ a.occurrence check_81ba530044de_21.first = .yes) ∧
      (b.applies check_81ba530044de_21.second = .yes ∧ b.occurrence check_81ba530044de_21.second = .yes) :=
  review_iff check_81ba530044de_21 a b
example : tests check_81ba530044de_21 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
