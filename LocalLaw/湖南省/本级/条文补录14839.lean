import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第二十九条（节选）　乡镇人民代表大会主席、副主席可以组织代表就乡镇财政管理事项进行视察、调查，乡镇人民政府及其有关单位和个人应当予以配合，如实反映情况。
选项和义务分句分别核对
-/
def check_a3165bd450e6_29 : Rule :=
  ⟨⟨"乡镇人民代表大会主席、副主席", .option, "组织代表就乡镇财政管理事项进行视察、调查"⟩, ⟨"乡镇人民政府及其有关单位和个人", .duty, "予以配合，如实反映情况"⟩⟩
theorem rule_a3165bd450e6_29 (a b : Evidence) :
    verified check_a3165bd450e6_29.first a (review check_a3165bd450e6_29 a b).1 ∧
    verified check_a3165bd450e6_29.second b (review check_a3165bd450e6_29 a b).2 :=
  verified_pair check_a3165bd450e6_29 a b
example : tests check_a3165bd450e6_29 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第二十三条（节选）　法律援助人员不得向受援人及其亲属收取钱物或者牟取其他利益；未经法律援助机构批准不得终止援助或者委托他人办理指派的法律援助事项。
禁令和禁令分句分别核对
-/
def check_750fb3fb3356_23 : Rule :=
  ⟨⟨"法律援助人员", .ban, "向受援人及其亲属收取钱物或者牟取其他利益"⟩, ⟨"未经法律援助机构批准", .ban, "终止援助或者委托他人办理指派的法律援助事项"⟩⟩
theorem rule_750fb3fb3356_23 (a b : Evidence) :
    verified check_750fb3fb3356_23.first a (review check_750fb3fb3356_23 a b).1 ∧
    verified check_750fb3fb3356_23.second b (review check_750fb3fb3356_23 a b).2 :=
  verified_pair check_750fb3fb3356_23 a b
example : tests check_750fb3fb3356_23 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第十四条（节选）　因城市改造、重点建设等确需迁移邮政营业场所或者邮件处理场所的，城乡规划主管部门应当按照方便用邮、就近安置和不少于原有面积的原则，对邮政营业场所或者邮件处理场所的重新设置作出规划；城乡规划主管部门在作出规划前，应当征求相关邮政企业的意见。
义务和义务分句分别核对
-/
def check_02f218506635_14 : Rule :=
  ⟨⟨"因城市改造、重点建设等确需迁移邮政营业场所或者邮件处理场所的，城乡规划主管部门", .duty, "按照方便用邮、就近安置和不少于原有面积的原则，对邮政营业场所或者邮件处理场所的重新设置作出规划"⟩, ⟨"城乡规划主管部门在作出规划前，", .duty, "征求相关邮政企业的意见"⟩⟩
theorem rule_02f218506635_14 (a b : Evidence) :
    verified check_02f218506635_14.first a (review check_02f218506635_14 a b).1 ∧
    verified check_02f218506635_14.second b (review check_02f218506635_14 a b).2 :=
  verified_pair check_02f218506635_14 a b
example : tests check_02f218506635_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第二十七条（节选）　邮政企业应当加强对邮政普遍服务补贴资金使用的管理，做到专款专用，不得挪作他用。
义务和禁令分句分别核对
-/
def check_02f218506635_27 : Rule :=
  ⟨⟨"邮政企业", .duty, "加强对邮政普遍服务补贴资金使用的管理，做到专款专用"⟩, ⟨"", .ban, "挪作他用"⟩⟩
theorem rule_02f218506635_27 (a b : Evidence) :
    verified check_02f218506635_27.first a (review check_02f218506635_27 a b).1 ∧
    verified check_02f218506635_27.second b (review check_02f218506635_27 a b).2 :=
  verified_pair check_02f218506635_27 a b
example : tests check_02f218506635_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
