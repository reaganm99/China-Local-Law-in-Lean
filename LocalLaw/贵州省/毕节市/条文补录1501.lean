import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第十条（节选）　鼓励充分合理利用旧厂房、仓库、老旧商业设施、学校闲置设施、闲置空地等闲置资源建设体育设施。
鼓励事项
-/
def check_00e1b4ab477f_10 : Rule := ⟨.encourage, "", none, "充分合理利用旧厂房、仓库、老旧商业设施、学校闲置设施、闲置空地等闲置资源建设体育设施"⟩
theorem rule_00e1b4ab477f_10 (e : Evidence) (c : Claim) :
    review check_00e1b4ab477f_10 e c = .matchesText ↔ applies check_00e1b4ab477f_10 e c :=
  matches_iff check_00e1b4ab477f_10 e c
example : tests check_00e1b4ab477f_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第十一条（节选）　鼓励企业、事业单位、社会团体和个人参与投资建设体育设施。
鼓励事项
-/
def check_00e1b4ab477f_11 : Rule := ⟨.encourage, "", none, "企业、事业单位、社会团体和个人参与投资建设体育设施"⟩
theorem rule_00e1b4ab477f_11 (e : Evidence) (c : Claim) :
    review check_00e1b4ab477f_11 e c = .matchesText ↔ applies check_00e1b4ab477f_11 e c :=
  matches_iff check_00e1b4ab477f_11 e c
example : tests check_00e1b4ab477f_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第二十条（节选）　鼓励具备开放条件的体育设施管理单位为开放的体育设施投保有关责任保险。
鼓励事项
-/
def check_00e1b4ab477f_20 : Rule := ⟨.encourage, "", none, "具备开放条件的体育设施管理单位为开放的体育设施投保有关责任保险"⟩
theorem rule_00e1b4ab477f_20 (e : Evidence) (c : Claim) :
    review check_00e1b4ab477f_20 e c = .matchesText ↔ applies check_00e1b4ab477f_20 e c :=
  matches_iff check_00e1b4ab477f_20 e c
example : tests check_00e1b4ab477f_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第五条（节选）　鼓励开展新技术、新设备等新型节能环保供热的研究开发和推广使用。
鼓励事项
-/
def check_16409ff17925_5 : Rule := ⟨.encourage, "", none, "开展新技术、新设备等新型节能环保供热的研究开发和推广使用"⟩
theorem rule_16409ff17925_5 (e : Evidence) (c : Claim) :
    review check_16409ff17925_5 e c = .matchesText ↔ applies check_16409ff17925_5 e c :=
  matches_iff check_16409ff17925_5 e c
example : tests check_16409ff17925_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第十一条（节选）　鼓励合理利用城市边角地、空闲地、拆违腾退土地等其他可利用空间规划建设口袋公园。
鼓励事项
-/
def check_04dc8b47d38f_11 : Rule := ⟨.encourage, "", none, "合理利用城市边角地、空闲地、拆违腾退土地等其他可利用空间规划建设口袋公园"⟩
theorem rule_04dc8b47d38f_11 (e : Evidence) (c : Claim) :
    review check_04dc8b47d38f_11 e c = .matchesText ↔ applies check_04dc8b47d38f_11 e c :=
  matches_iff check_04dc8b47d38f_11 e c
example : tests check_04dc8b47d38f_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第二十五条（节选）　鼓励和支持人民调解员、专家、律师和法律服务工作者等人员依托调解组织依法设立个人调解工作室。
鼓励与支持事项
-/
def check_8818c79ee13a_25 : Rule := ⟨.both, "", none, "人民调解员、专家、律师和法律服务工作者等人员依托调解组织依法设立个人调解工作室"⟩
theorem rule_8818c79ee13a_25 (e : Evidence) (c : Claim) :
    review check_8818c79ee13a_25 e c = .matchesText ↔ applies check_8818c79ee13a_25 e c :=
  matches_iff check_8818c79ee13a_25 e c
example : tests check_8818c79ee13a_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第十九条（节选）　鼓励在村规民约、居民公约、管理规约、社团章程中约定文明行为准则内容。
鼓励事项
-/
def check_4000e221409e_19 : Rule := ⟨.encourage, "", none, "在村规民约、居民公约、管理规约、社团章程中约定文明行为准则内容"⟩
theorem rule_4000e221409e_19 (e : Evidence) (c : Claim) :
    review check_4000e221409e_19 e c = .matchesText ↔ applies check_4000e221409e_19 e c :=
  matches_iff check_4000e221409e_19 e c
example : tests check_4000e221409e_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第二十八条（节选）　鼓励和支持开展文明城市、文明单位、文明村镇、文明家庭、文明校园等群众性精神文明创建活动。
鼓励与支持事项
-/
def check_4000e221409e_28 : Rule := ⟨.both, "", none, "开展文明城市、文明单位、文明村镇、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_4000e221409e_28 (e : Evidence) (c : Claim) :
    review check_4000e221409e_28 e c = .matchesText ↔ applies check_4000e221409e_28 e c :=
  matches_iff check_4000e221409e_28 e c
example : tests check_4000e221409e_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第三十五条（节选）　鼓励和支持村民委员会、居民委员会制定村规民约、居民公约对背街小巷乱停乱放进行自我管理。
鼓励与支持事项
-/
def check_4000e221409e_35 : Rule := ⟨.both, "", none, "村民委员会、居民委员会制定村规民约、居民公约对背街小巷乱停乱放进行自我管理"⟩
theorem rule_4000e221409e_35 (e : Evidence) (c : Claim) :
    review check_4000e221409e_35 e c = .matchesText ↔ applies check_4000e221409e_35 e c :=
  matches_iff check_4000e221409e_35 e c
example : tests check_4000e221409e_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第三十六条（节选）　支持企业、社会团体和其他组织建立犬尸等动物尸体无害化处理场所。
支持事项
-/
def check_4000e221409e_36 : Rule := ⟨.support, "", none, "企业、社会团体和其他组织建立犬尸等动物尸体无害化处理场所"⟩
theorem rule_4000e221409e_36 (e : Evidence) (c : Claim) :
    review check_4000e221409e_36 e c = .matchesText ↔ applies check_4000e221409e_36 e c :=
  matches_iff check_4000e221409e_36 e c
example : tests check_4000e221409e_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8
原文节选
第七条（节选）　鼓励引导成立志愿者献血队伍。
鼓励事项
-/
def check_05b12bb88ba2_7 : Rule := ⟨.encourage, "", none, "引导成立志愿者献血队伍"⟩
theorem rule_05b12bb88ba2_7 (e : Evidence) (c : Claim) :
    review check_05b12bb88ba2_7 e c = .matchesText ↔ applies check_05b12bb88ba2_7 e c :=
  matches_iff check_05b12bb88ba2_7 e c
example : tests check_05b12bb88ba2_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8
原文节选
第十条（节选）　鼓励行业协会、商会选择有行业特色、纪念意义的时间作为本行业的无偿献血月。
鼓励事项
-/
def check_05b12bb88ba2_10 : Rule := ⟨.encourage, "", none, "行业协会、商会选择有行业特色、纪念意义的时间作为本行业的无偿献血月"⟩
theorem rule_05b12bb88ba2_10 (e : Evidence) (c : Claim) :
    review check_05b12bb88ba2_10 e c = .matchesText ↔ applies check_05b12bb88ba2_10 e c :=
  matches_iff check_05b12bb88ba2_10 e c
example : tests check_05b12bb88ba2_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第六条（节选）　鼓励单位和个人开展与织金古城保护相关的科学研究、学术交流、技术创新、人才培养、宣传教育、志愿服务等工作。
鼓励事项
-/
def check_3ce9f09745cc_6 : Rule := ⟨.encourage, "", none, "单位和个人开展与织金古城保护相关的科学研究、学术交流、技术创新、人才培养、宣传教育、志愿服务等工作"⟩
theorem rule_3ce9f09745cc_6 (e : Evidence) (c : Claim) :
    review check_3ce9f09745cc_6 e c = .matchesText ↔ applies check_3ce9f09745cc_6 e c :=
  matches_iff check_3ce9f09745cc_6 e c
example : tests check_3ce9f09745cc_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
