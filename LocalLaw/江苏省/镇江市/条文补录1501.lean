import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第二十七条（节选）　鼓励党（团）员、党代表、人大代表、政协委员业主积极参选业主委员会成员。
鼓励事项
-/
def check_d7f796a17a9e_27 : Rule := ⟨.encourage, "", none, "党（团）员、党代表、人大代表、政协委员业主积极参选业主委员会成员"⟩
theorem rule_d7f796a17a9e_27 (e : Evidence) (c : Claim) :
    review check_d7f796a17a9e_27 e c = .matchesText ↔ applies check_d7f796a17a9e_27 e c :=
  matches_iff check_d7f796a17a9e_27 e c
example : tests check_d7f796a17a9e_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第五十四条（节选）　鼓励物业服务企业统一管理在管项目周边的旧住宅小区。
鼓励事项
-/
def check_d7f796a17a9e_54 : Rule := ⟨.encourage, "", none, "物业服务企业统一管理在管项目周边的旧住宅小区"⟩
theorem rule_d7f796a17a9e_54 (e : Evidence) (c : Claim) :
    review check_d7f796a17a9e_54 e c = .matchesText ↔ applies check_d7f796a17a9e_54 e c :=
  matches_iff check_d7f796a17a9e_54 e c
example : tests check_d7f796a17a9e_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第十三条（节选）　鼓励在新建、改建农村公路时同步建设通信、供水、燃气、电力、照明、污水管网等市政公用设施。
鼓励事项
-/
def check_55469f52a95f_13 : Rule := ⟨.encourage, "", none, "在新建、改建农村公路时同步建设通信、供水、燃气、电力、照明、污水管网等市政公用设施"⟩
theorem rule_55469f52a95f_13 (e : Evidence) (c : Claim) :
    review check_55469f52a95f_13 e c = .matchesText ↔ applies check_55469f52a95f_13 e c :=
  matches_iff check_55469f52a95f_13 e c
example : tests check_55469f52a95f_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第十七条（节选）　鼓励学校组织学生到南朝陵墓石刻开展学习实践活动。
鼓励事项
-/
def check_c90b427a2c0c_17 : Rule := ⟨.encourage, "", none, "学校组织学生到南朝陵墓石刻开展学习实践活动"⟩
theorem rule_c90b427a2c0c_17 (e : Evidence) (c : Claim) :
    review check_c90b427a2c0c_17 e c = .matchesText ↔ applies check_c90b427a2c0c_17 e c :=
  matches_iff check_c90b427a2c0c_17 e c
example : tests check_c90b427a2c0c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第十九条（节选）　鼓励和支持单位、个人依法开展与南朝陵墓石刻相关的文艺作品创作。
鼓励与支持事项
-/
def check_c90b427a2c0c_19 : Rule := ⟨.both, "", none, "单位、个人依法开展与南朝陵墓石刻相关的文艺作品创作"⟩
theorem rule_c90b427a2c0c_19 (e : Evidence) (c : Claim) :
    review check_c90b427a2c0c_19 e c = .matchesText ↔ applies check_c90b427a2c0c_19 e c :=
  matches_iff check_c90b427a2c0c_19 e c
example : tests check_c90b427a2c0c_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第二十条（节选）　鼓励法官、检察官、人民警察、律师、基层法律服务工作者、信访工作人员、人民调解员、法治宣传员等进入网格开展法治宣传、矛盾纠纷排查化解、法律服务等工作。
鼓励事项
-/
def check_93acef6c4369_20 : Rule := ⟨.encourage, "", none, "法官、检察官、人民警察、律师、基层法律服务工作者、信访工作人员、人民调解员、法治宣传员等进入网格开展法治宣传、矛盾纠纷排查化解、法律服务等工作"⟩
theorem rule_93acef6c4369_20 (e : Evidence) (c : Claim) :
    review check_93acef6c4369_20 e c = .matchesText ↔ applies check_93acef6c4369_20 e c :=
  matches_iff check_93acef6c4369_20 e c
example : tests check_93acef6c4369_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第十九条（节选）　鼓励运用保险机制创新房屋安全管理方式。
鼓励事项
-/
def check_c5fafa6f8ab2_19 : Rule := ⟨.encourage, "", none, "运用保险机制创新房屋安全管理方式"⟩
theorem rule_c5fafa6f8ab2_19 (e : Evidence) (c : Claim) :
    review check_c5fafa6f8ab2_19 e c = .matchesText ↔ applies check_c5fafa6f8ab2_19 e c :=
  matches_iff check_c5fafa6f8ab2_19 e c
example : tests check_c5fafa6f8ab2_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第六条（节选）　鼓励单位和个人积极参与文明行为促进工作。
鼓励事项
-/
def check_a13ccf2e9f5c_6 : Rule := ⟨.encourage, "", none, "单位和个人积极参与文明行为促进工作"⟩
theorem rule_a13ccf2e9f5c_6 (e : Evidence) (c : Claim) :
    review check_a13ccf2e9f5c_6 e c = .matchesText ↔ applies check_a13ccf2e9f5c_6 e c :=
  matches_iff check_a13ccf2e9f5c_6 e c
example : tests check_a13ccf2e9f5c_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第十三条（节选）　鼓励和支持国家机关、企业事业单位、社会团体、基层群众性自治组织等对其工作人员的文明行为进行表扬或者奖励。
鼓励与支持事项
-/
def check_a13ccf2e9f5c_13 : Rule := ⟨.both, "", none, "国家机关、企业事业单位、社会团体、基层群众性自治组织等对其工作人员的文明行为进行表扬或者奖励"⟩
theorem rule_a13ccf2e9f5c_13 (e : Evidence) (c : Claim) :
    review check_a13ccf2e9f5c_13 e c = .matchesText ↔ applies check_a13ccf2e9f5c_13 e c :=
  matches_iff check_a13ccf2e9f5c_13 e c
example : tests check_a13ccf2e9f5c_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第十六条（节选）　鼓励和支持个人参加志愿服务活动和依法设立志愿服务组织。
鼓励与支持事项
-/
def check_a13ccf2e9f5c_16 : Rule := ⟨.both, "", none, "个人参加志愿服务活动和依法设立志愿服务组织"⟩
theorem rule_a13ccf2e9f5c_16 (e : Evidence) (c : Claim) :
    review check_a13ccf2e9f5c_16 e c = .matchesText ↔ applies check_a13ccf2e9f5c_16 e c :=
  matches_iff check_a13ccf2e9f5c_16 e c
example : tests check_a13ccf2e9f5c_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文节选
第十五条（节选）　鼓励心理健康专业机构为未成年残疾人及其家长提供免费的心理健康服务。
鼓励事项
-/
def check_f7c25936246c_15 : Rule := ⟨.encourage, "", none, "心理健康专业机构为未成年残疾人及其家长提供免费的心理健康服务"⟩
theorem rule_f7c25936246c_15 (e : Evidence) (c : Claim) :
    review check_f7c25936246c_15 e c = .matchesText ↔ applies check_f7c25936246c_15 e c :=
  matches_iff check_f7c25936246c_15 e c
example : tests check_f7c25936246c_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第四条（节选）　鼓励有条件的镇人民政府、街道办事处设立档案馆或者档案中心。
鼓励事项
-/
def check_4b1b80d56c97_4 : Rule := ⟨.encourage, "", some "有条件的", "镇人民政府、街道办事处设立档案馆或者档案中心"⟩
theorem rule_4b1b80d56c97_4 (e : Evidence) (c : Claim) :
    review check_4b1b80d56c97_4 e c = .matchesText ↔ applies check_4b1b80d56c97_4 e c :=
  matches_iff check_4b1b80d56c97_4 e c
example : tests check_4b1b80d56c97_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第十九条（节选）　鼓励单位和个人向档案馆捐献档案资料。
鼓励事项
-/
def check_4b1b80d56c97_19 : Rule := ⟨.encourage, "", none, "单位和个人向档案馆捐献档案资料"⟩
theorem rule_4b1b80d56c97_19 (e : Evidence) (c : Claim) :
    review check_4b1b80d56c97_19 e c = .matchesText ↔ applies check_4b1b80d56c97_19 e c :=
  matches_iff check_4b1b80d56c97_19 e c
example : tests check_4b1b80d56c97_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第二十四条（节选）　鼓励机关、团体、企业事业单位和其他组织以及个人依法申请产品研发、生产技艺等档案数据知识产权登记。
鼓励事项
-/
def check_4b1b80d56c97_24 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位和其他组织以及个人依法申请产品研发、生产技艺等档案数据知识产权登记"⟩
theorem rule_4b1b80d56c97_24 (e : Evidence) (c : Claim) :
    review check_4b1b80d56c97_24 e c = .matchesText ↔ applies check_4b1b80d56c97_24 e c :=
  matches_iff check_4b1b80d56c97_24 e c
example : tests check_4b1b80d56c97_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第三十八条（节选）　鼓励、支持社会力量从事消防职业教育和消防安全培训。
鼓励与支持事项
-/
def check_5f98bc38da1f_38 : Rule := ⟨.both, "", none, "社会力量从事消防职业教育和消防安全培训"⟩
theorem rule_5f98bc38da1f_38 (e : Evidence) (c : Claim) :
    review check_5f98bc38da1f_38 e c = .matchesText ↔ applies check_5f98bc38da1f_38 e c :=
  matches_iff check_5f98bc38da1f_38 e c
example : tests check_5f98bc38da1f_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第十九条（节选）　鼓励和支持社会资金投资镇江香醋产业；
鼓励与支持事项
-/
def check_f257aa95d353_19 : Rule := ⟨.both, "", none, "社会资金投资镇江香醋产业"⟩
theorem rule_f257aa95d353_19 (e : Evidence) (c : Claim) :
    review check_f257aa95d353_19 e c = .matchesText ↔ applies check_f257aa95d353_19 e c :=
  matches_iff check_f257aa95d353_19 e c
example : tests check_f257aa95d353_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
