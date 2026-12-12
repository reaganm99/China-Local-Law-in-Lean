import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第三十一条（节选）　鼓励自然人、法人和非法人组织在依法设立的数据交易场所开展数据交易。
鼓励事项
-/
def check_b7eb3b047e78_31 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织在依法设立的数据交易场所开展数据交易"⟩
theorem rule_b7eb3b047e78_31 (e : Evidence) (c : Claim) :
    review check_b7eb3b047e78_31 e c = .matchesText ↔ applies check_b7eb3b047e78_31 e c :=
  matches_iff check_b7eb3b047e78_31 e c
example : tests check_b7eb3b047e78_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第三十二条（节选）　支持在石油化工、智慧城市、智能制造、现代物流、文化旅游、智慧农业等领域培育行业性、产业化数据商。
支持事项
-/
def check_b7eb3b047e78_32 : Rule := ⟨.support, "", none, "在石油化工、智慧城市、智能制造、现代物流、文化旅游、智慧农业等领域培育行业性、产业化数据商"⟩
theorem rule_b7eb3b047e78_32 (e : Evidence) (c : Claim) :
    review check_b7eb3b047e78_32 e c = .matchesText ↔ applies check_b7eb3b047e78_32 e c :=
  matches_iff check_b7eb3b047e78_32 e c
example : tests check_b7eb3b047e78_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第四十四条（节选）　鼓励企业事业单位、行业协会设立首席数据官。
鼓励事项
-/
def check_b7eb3b047e78_44 : Rule := ⟨.encourage, "", none, "企业事业单位、行业协会设立首席数据官"⟩
theorem rule_b7eb3b047e78_44 (e : Evidence) (c : Claim) :
    review check_b7eb3b047e78_44 e c = .matchesText ↔ applies check_b7eb3b047e78_44 e c :=
  matches_iff check_b7eb3b047e78_44 e c
example : tests check_b7eb3b047e78_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第四十六条（节选）　支持高等学校、科研机构与企业联合培养复合型人才。
支持事项
-/
def check_b7eb3b047e78_46 : Rule := ⟨.support, "", none, "高等学校、科研机构与企业联合培养复合型人才"⟩
theorem rule_b7eb3b047e78_46 (e : Evidence) (c : Claim) :
    review check_b7eb3b047e78_46 e c = .matchesText ↔ applies check_b7eb3b047e78_46 e c :=
  matches_iff check_b7eb3b047e78_46 e c
example : tests check_b7eb3b047e78_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第十一条（节选）　鼓励残疾人参加意外伤害以及补充养老、医疗、重大疾病等商业保险。
鼓励事项
-/
def check_4df25df5a7c3_11 : Rule := ⟨.encourage, "", none, "残疾人参加意外伤害以及补充养老、医疗、重大疾病等商业保险"⟩
theorem rule_4df25df5a7c3_11 (e : Evidence) (c : Claim) :
    review check_4df25df5a7c3_11 e c = .matchesText ↔ applies check_4df25df5a7c3_11 e c :=
  matches_iff check_4df25df5a7c3_11 e c
example : tests check_4df25df5a7c3_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第十二条（节选）　鼓励医疗评定机构对相关费用予以减免。
鼓励事项
-/
def check_4df25df5a7c3_12 : Rule := ⟨.encourage, "", none, "医疗评定机构对相关费用予以减免"⟩
theorem rule_4df25df5a7c3_12 (e : Evidence) (c : Claim) :
    review check_4df25df5a7c3_12 e c = .matchesText ↔ applies check_4df25df5a7c3_12 e c :=
  matches_iff check_4df25df5a7c3_12 e c
example : tests check_4df25df5a7c3_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
