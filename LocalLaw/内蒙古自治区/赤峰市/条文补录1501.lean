import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第二十四条（节选）　鼓励金融机构开发适合小米产业发展的金融产品和服务。
鼓励事项
-/
def check_d2e50ce4c58f_24 : Rule := ⟨.encourage, "", none, "金融机构开发适合小米产业发展的金融产品和服务"⟩
theorem rule_d2e50ce4c58f_24 (e : Evidence) (c : Claim) :
    review check_d2e50ce4c58f_24 e c = .matchesText ↔ applies check_d2e50ce4c58f_24 e c :=
  matches_iff check_d2e50ce4c58f_24 e c
example : tests check_d2e50ce4c58f_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第九条（节选）　鼓励电动车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动车和不符合强制性国家标准的电动车。
鼓励事项
-/
def check_0519e3739ad1_9 : Rule := ⟨.encourage, "", none, "电动车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动车和不符合强制性国家标准的电动车"⟩
theorem rule_0519e3739ad1_9 (e : Evidence) (c : Claim) :
    review check_0519e3739ad1_9 e c = .matchesText ↔ applies check_0519e3739ad1_9 e c :=
  matches_iff check_0519e3739ad1_9 e c
example : tests check_0519e3739ad1_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第二十一条（节选）　鼓励商业保险企业开发符合电动车特点的第三者责任险、驾乘人员人身意外伤害险等保险产品。
鼓励事项
-/
def check_0519e3739ad1_21 : Rule := ⟨.encourage, "", none, "商业保险企业开发符合电动车特点的第三者责任险、驾乘人员人身意外伤害险等保险产品"⟩
theorem rule_0519e3739ad1_21 (e : Evidence) (c : Claim) :
    review check_0519e3739ad1_21 e c = .matchesText ↔ applies check_0519e3739ad1_21 e c :=
  matches_iff check_0519e3739ad1_21 e c
example : tests check_0519e3739ad1_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第二十五条（节选）　鼓励发展红山文化遗址群文化旅游创意产业。
鼓励事项
-/
def check_5bf3dd6a2f04_25 : Rule := ⟨.encourage, "", none, "发展红山文化遗址群文化旅游创意产业"⟩
theorem rule_5bf3dd6a2f04_25 (e : Evidence) (c : Claim) :
    review check_5bf3dd6a2f04_25 e c = .matchesText ↔ applies check_5bf3dd6a2f04_25 e c :=
  matches_iff check_5bf3dd6a2f04_25 e c
example : tests check_5bf3dd6a2f04_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
