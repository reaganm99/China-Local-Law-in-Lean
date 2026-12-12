import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第十六条（节选）　市人民政府向市人民代表大会及其常务委员会提出地方性法规案，在提请审议前，应当对涉及地方性法规草案的不同意见协调一致。
事前履责分支核对
-/
def check_d40e41838301_16 : Rule := ⟨"市人民政府向市人民代表大会及其常务委员会提出地方性法规案，在提请审议前", .before, "", .duty, "对涉及地方性法规草案的不同意见协调一致"⟩
theorem rule_d40e41838301_16 (e : Evidence) :
    favorable (review check_d40e41838301_16 e) ↔ supported check_d40e41838301_16 e :=
  review_iff check_d40e41838301_16 e
example : tests check_d40e41838301_16 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第四十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会有关工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_d40e41838301_41 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会有关工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_d40e41838301_41 (e : Evidence) :
    favorable (review check_d40e41838301_41 e) ↔ supported check_d40e41838301_41 e :=
  review_iff check_d40e41838301_41 e
example : tests check_d40e41838301_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第二十三条（节选）　饮用水水源水质未达到标准的，有关旗县区人民政府应当重新确定饮用水水源或者采取安装净水设施等措施，保障供水安全。
条件履责分支核对
-/
def check_53f7e8d3f7b3_23 : Rule := ⟨"饮用水水源水质未达到标准的", .caseFact, "有关旗县区人民政府", .duty, "重新确定饮用水水源或者采取安装净水设施等措施，保障供水安全"⟩
theorem rule_53f7e8d3f7b3_23 (e : Evidence) :
    favorable (review check_53f7e8d3f7b3_23 e) ↔ supported check_53f7e8d3f7b3_23 e :=
  review_iff check_53f7e8d3f7b3_23 e
example : tests check_53f7e8d3f7b3_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
