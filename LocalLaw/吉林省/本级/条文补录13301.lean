import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第二条（节选）　省人大常委会批准民族自治地方自治条例和单行条例应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为主线，推进中华民族共同体建设。
同一义务下的连续要求记录
-/
def check_43fe1e81f13c_2 : Rule :=
  ⟨"省人大常委会批准民族自治地方自治条例和单行条例", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "以铸牢中华民族共同体意识为主线", "推进中华民族共同体建设"]⟩
theorem rule_43fe1e81f13c_2 (e : Evidence) :
    complete check_43fe1e81f13c_2 e = true ↔ e.sameCase = true ∧ e.context check_43fe1e81f13c_2.subject = .yes ∧
      (∃ a ∈ check_43fe1e81f13c_2.actions, documented check_43fe1e81f13c_2 e a = true) ∧
      ∀ a ∈ check_43fe1e81f13c_2.actions, e.applicable a = .no ∨ documented check_43fe1e81f13c_2 e a = true :=
  complete_iff check_43fe1e81f13c_2 e
set_option maxRecDepth 4096 in
example : tests check_43fe1e81f13c_2 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第十一条（节选）　评审委员会成员应当客观公正地履行职责，遵守职业道德，保守商业秘密，对作出的评审意见承担责任。
同一义务下的连续要求记录
-/
def check_ab354f853351_11 : Rule :=
  ⟨"评审委员会成员", ["客观公正地履行职责", "遵守职业道德", "保守商业秘密", "对作出的评审意见承担责任"]⟩
theorem rule_ab354f853351_11 (e : Evidence) :
    complete check_ab354f853351_11 e = true ↔ e.sameCase = true ∧ e.context check_ab354f853351_11.subject = .yes ∧
      (∃ a ∈ check_ab354f853351_11.actions, documented check_ab354f853351_11 e a = true) ∧
      ∀ a ∈ check_ab354f853351_11.actions, e.applicable a = .no ∨ documented check_ab354f853351_11 e a = true :=
  complete_iff check_ab354f853351_11 e
set_option maxRecDepth 4096 in
example : tests check_ab354f853351_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第十二条（节选）　高等学校、党校（行政学院）、社会主义学院、干部学院、哲学社会科学研究机构和各类智库等应当发挥各自优势，开展哲学社会科学普及活动，为公众提供哲学社会科学普及服务。
同一义务下的连续要求记录
-/
def check_1496b6826732_12 : Rule :=
  ⟨"高等学校、党校（行政学院）、社会主义学院、干部学院、哲学社会科学研究机构和各类智库等", ["发挥各自优势", "开展哲学社会科学普及活动", "为公众提供哲学社会科学普及服务"]⟩
theorem rule_1496b6826732_12 (e : Evidence) :
    complete check_1496b6826732_12 e = true ↔ e.sameCase = true ∧ e.context check_1496b6826732_12.subject = .yes ∧
      (∃ a ∈ check_1496b6826732_12.actions, documented check_1496b6826732_12 e a = true) ∧
      ∀ a ∈ check_1496b6826732_12.actions, e.applicable a = .no ∨ documented check_1496b6826732_12 e a = true :=
  complete_iff check_1496b6826732_12 e
set_option maxRecDepth 4096 in
example : tests check_1496b6826732_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家。
同一义务下的连续要求记录
-/
def check_cd18224d19e5_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推进中国特色社会主义法治体系建设", "保障在法治轨道上全面建设社会主义现代化国家"]⟩
theorem rule_cd18224d19e5_3 (e : Evidence) :
    complete check_cd18224d19e5_3 e = true ↔ e.sameCase = true ∧ e.context check_cd18224d19e5_3.subject = .yes ∧
      (∃ a ∈ check_cd18224d19e5_3.actions, documented check_cd18224d19e5_3 e a = true) ∧
      ∀ a ∈ check_cd18224d19e5_3.actions, e.applicable a = .no ∨ documented check_cd18224d19e5_3 e a = true :=
  complete_iff check_cd18224d19e5_3 e
set_option maxRecDepth 4096 in
example : tests check_cd18224d19e5_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第九条（节选）　铁路沿线应当根据管理需要合理划分路段，实行“双段长”工作责任制。
同一义务下的连续要求记录
-/
def check_72b5d14dd88c_9 : Rule :=
  ⟨"铁路沿线", ["根据管理需要合理划分路段", "实行“双段长”工作责任制"]⟩
theorem rule_72b5d14dd88c_9 (e : Evidence) :
    complete check_72b5d14dd88c_9 e = true ↔ e.sameCase = true ∧ e.context check_72b5d14dd88c_9.subject = .yes ∧
      (∃ a ∈ check_72b5d14dd88c_9.actions, documented check_72b5d14dd88c_9 e a = true) ∧
      ∀ a ∈ check_72b5d14dd88c_9.actions, e.applicable a = .no ∨ documented check_72b5d14dd88c_9 e a = true :=
  complete_iff check_72b5d14dd88c_9 e
set_option maxRecDepth 4096 in
example : tests check_72b5d14dd88c_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
