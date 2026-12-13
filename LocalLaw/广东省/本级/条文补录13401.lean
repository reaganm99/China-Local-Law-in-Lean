import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第六十四条（节选）　县级以上人民政府应当定期组织对中小企业促进工作情况的监督检查，对违反《中华人民共和国中小企业促进法》和本条例的行为及时予以纠正，并对直接负责的主管人员和其他直接责任人员依法给予处分。
机构身份与应办事项记录
-/
def check_319a5831a2b3_64 : Rule :=
  ⟨"县级以上人民政府", "定期组织对中小企业促进工作情况的监督检查，对违反《中华人民共和国中小企业促进法》和本条例的行为及时予以纠正，并对直接负责的主管人员和其他直接责任人员依法给予处分", .duty⟩
theorem rule_319a5831a2b3_64 (e : Evidence) :
    review check_319a5831a2b3_64 e = finding check_319a5831a2b3_64.role true ↔ e.sameCase = true ∧
    e.identity check_319a5831a2b3_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_319a5831a2b3_64.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_319a5831a2b3_64.office check_319a5831a2b3_64.remit = .yes :=
  seen_iff check_319a5831a2b3_64 e
example : tests check_319a5831a2b3_64 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第三十二条（节选）　预售的商品房所在地的市、县房地产交易登记机构负责监督管理商品房预售款收存和使用。
机构身份与职责记录
-/
def check_104061040fa4_32 : Rule :=
  ⟨"预售的商品房所在地的市、县房地产交易登记机构", "监督管理商品房预售款收存和使用", .responsible⟩
theorem rule_104061040fa4_32 (e : Evidence) :
    review check_104061040fa4_32 e = finding check_104061040fa4_32.role true ↔ e.sameCase = true ∧
    e.identity check_104061040fa4_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_104061040fa4_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_104061040fa4_32.office check_104061040fa4_32.remit = .yes :=
  seen_iff check_104061040fa4_32 e
example : tests check_104061040fa4_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第三条（节选）　县级以上人民政府侨务部门是同级人民政府主管本行政区域内侨务工作的职能部门，组织协调有关部门做好保护归侨、侨眷的合法权益的工作，并对《中华人民共和国归侨侨眷权益保护法》和本办法的实施负有督促检查的职责。
机构身份与职责记录
-/
def check_a17c065ff8c9_3 : Rule :=
  ⟨"县级以上人民政府侨务部门是同级人民政府", "本行政区域内侨务工作的职能部门，组织协调有关部门做好保护归侨、侨眷的合法权益的工作，并对《中华人民共和国归侨侨眷权益保护法》和本办法的实施负有督促检查的职责", .responsible⟩
theorem rule_a17c065ff8c9_3 (e : Evidence) :
    review check_a17c065ff8c9_3 e = finding check_a17c065ff8c9_3.role true ↔ e.sameCase = true ∧
    e.identity check_a17c065ff8c9_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a17c065ff8c9_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a17c065ff8c9_3.office check_a17c065ff8c9_3.remit = .yes :=
  seen_iff check_a17c065ff8c9_3 e
example : tests check_a17c065ff8c9_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第三十四条（节选）　县级以上人民政府人力资源社会保障等有关部门应当公开举报投诉方式，受理公民、法人或者其他组织对违反本条例行为的举报投诉，并及时依法处理。
机构身份与应办事项记录
-/
def check_eeaad685b987_34 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障等有关部门", "公开举报投诉方式，受理公民、法人或者其他组织对违反本条例行为的举报投诉，并及时依法处理", .duty⟩
theorem rule_eeaad685b987_34 (e : Evidence) :
    review check_eeaad685b987_34 e = finding check_eeaad685b987_34.role true ↔ e.sameCase = true ∧
    e.identity check_eeaad685b987_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eeaad685b987_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eeaad685b987_34.office check_eeaad685b987_34.remit = .yes :=
  seen_iff check_eeaad685b987_34 e
example : tests check_eeaad685b987_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第二十三条（节选）　受灾地区县级以上人民政府负责本行政区域动员社会力量参与救灾的实施工作，并根据实际情况在当地设立社会力量参与救灾志愿服务机构，统筹协调和安排志愿服务活动。
机构身份与职责记录
-/
def check_2602c837660d_23 : Rule :=
  ⟨"受灾地区县级以上人民政府", "本行政区域动员社会力量参与救灾的实施工作，并根据实际情况在当地设立社会力量参与救灾志愿服务机构，统筹协调和安排志愿服务活动", .responsible⟩
theorem rule_2602c837660d_23 (e : Evidence) :
    review check_2602c837660d_23 e = finding check_2602c837660d_23.role true ↔ e.sameCase = true ∧
    e.identity check_2602c837660d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2602c837660d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2602c837660d_23.office check_2602c837660d_23.remit = .yes :=
  seen_iff check_2602c837660d_23 e
example : tests check_2602c837660d_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第六条（节选）　乡镇人民政府、街道办事处负责受理社会救助申请、调查审核，具体工作由其社会救助经办机构或者经办人员承担。
机构身份与职责记录
-/
def check_8df9b92c80c1_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "受理社会救助申请、调查审核，具体工作由其社会救助经办机构或者经办人员承担", .responsible⟩
theorem rule_8df9b92c80c1_6 (e : Evidence) :
    review check_8df9b92c80c1_6 e = finding check_8df9b92c80c1_6.role true ↔ e.sameCase = true ∧
    e.identity check_8df9b92c80c1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df9b92c80c1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df9b92c80c1_6.office check_8df9b92c80c1_6.remit = .yes :=
  seen_iff check_8df9b92c80c1_6 e
example : tests check_8df9b92c80c1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第五十九条（节选）　未成年人的父母或者其他监护人、学校、居民委员会、村民委员会应当协助司法机关以及有关部门做好接受社区矫正、刑满释放的未成年人的安置帮教工作。
机构身份与应办事项记录
-/
def check_f20e1015ece9_59 : Rule :=
  ⟨"未成年人的父母或者其他监护人、学校、居民委员会、村民委员会", "协助司法机关以及有关部门做好接受社区矫正、刑满释放的未成年人的安置帮教工作", .duty⟩
theorem rule_f20e1015ece9_59 (e : Evidence) :
    review check_f20e1015ece9_59 e = finding check_f20e1015ece9_59.role true ↔ e.sameCase = true ∧
    e.identity check_f20e1015ece9_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f20e1015ece9_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f20e1015ece9_59.office check_f20e1015ece9_59.remit = .yes :=
  seen_iff check_f20e1015ece9_59 e
example : tests check_f20e1015ece9_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
