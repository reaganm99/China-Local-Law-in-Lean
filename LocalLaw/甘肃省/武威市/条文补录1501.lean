import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第九条（节选）　鼓励单位和个人通过投资捐资、认种认养、志愿服务等形式参与城市绿化工作。
鼓励事项
-/
def check_4ab6886f219c_9 : Rule := ⟨.encourage, "", none, "单位和个人通过投资捐资、认种认养、志愿服务等形式参与城市绿化工作"⟩
theorem rule_4ab6886f219c_9 (e : Evidence) (c : Claim) :
    review check_4ab6886f219c_9 e c = .matchesText ↔ applies check_4ab6886f219c_9 e c :=
  matches_iff check_4ab6886f219c_9 e c
example : tests check_4ab6886f219c_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第十九条（节选）　鼓励机关单位、企业和商户向社会公众开放本单位停车场、卫生间和文化体育设施。
鼓励事项
-/
def check_1b3c8297760d_19 : Rule := ⟨.encourage, "", none, "机关单位、企业和商户向社会公众开放本单位停车场、卫生间和文化体育设施"⟩
theorem rule_1b3c8297760d_19 (e : Evidence) (c : Claim) :
    review check_1b3c8297760d_19 e c = .matchesText ↔ applies check_1b3c8297760d_19 e c :=
  matches_iff check_1b3c8297760d_19 e c
example : tests check_1b3c8297760d_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第九条（节选）　鼓励国家工作人员、现役军人和高等学校在校学生率先献血；
鼓励事项
-/
def check_cffd34ff9a46_9 : Rule := ⟨.encourage, "", none, "国家工作人员、现役军人和高等学校在校学生率先献血"⟩
theorem rule_cffd34ff9a46_9 (e : Evidence) (c : Claim) :
    review check_cffd34ff9a46_9 e c = .matchesText ↔ applies check_cffd34ff9a46_9 e c :=
  matches_iff check_cffd34ff9a46_9 e c
example : tests check_cffd34ff9a46_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第十四条（节选）　鼓励电动车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动车。
鼓励事项
-/
def check_c4522fdc9e03_14 : Rule := ⟨.encourage, "", none, "电动车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动车"⟩
theorem rule_c4522fdc9e03_14 (e : Evidence) (c : Claim) :
    review check_c4522fdc9e03_14 e c = .matchesText ↔ applies check_c4522fdc9e03_14 e c :=
  matches_iff check_c4522fdc9e03_14 e c
example : tests check_c4522fdc9e03_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第十九条（节选）　鼓励电动车所有人投保车辆第三者责任保险、人身意外伤害保险和财产损失保险。
鼓励事项
-/
def check_c4522fdc9e03_19 : Rule := ⟨.encourage, "", none, "电动车所有人投保车辆第三者责任保险、人身意外伤害保险和财产损失保险"⟩
theorem rule_c4522fdc9e03_19 (e : Evidence) (c : Claim) :
    review check_c4522fdc9e03_19 e c = .matchesText ↔ applies check_c4522fdc9e03_19 e c :=
  matches_iff check_c4522fdc9e03_19 e c
example : tests check_c4522fdc9e03_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第二十七条（节选）　鼓励、支持单位、组织和个人以捐资捐物、志愿服务等形式开展公益性治沙活动。
鼓励与支持事项
-/
def check_39c0eee88c4c_27 : Rule := ⟨.both, "", none, "单位、组织和个人以捐资捐物、志愿服务等形式开展公益性治沙活动"⟩
theorem rule_39c0eee88c4c_27 (e : Evidence) (c : Claim) :
    review check_39c0eee88c4c_27 e c = .matchesText ↔ applies check_39c0eee88c4c_27 e c :=
  matches_iff check_39c0eee88c4c_27 e c
example : tests check_39c0eee88c4c_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
