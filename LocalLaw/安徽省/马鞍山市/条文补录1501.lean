import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第八条（节选）　鼓励国家机关、企业事业单位、社会组织依法采购乡村旅游经营者提供的职工疗休养、春游秋游等服务。
鼓励事项
-/
def check_d7957285c5c0_8 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会组织依法采购乡村旅游经营者提供的职工疗休养、春游秋游等服务"⟩
theorem rule_d7957285c5c0_8 (e : Evidence) (c : Claim) :
    review check_d7957285c5c0_8 e c = .matchesText ↔ applies check_d7957285c5c0_8 e c :=
  matches_iff check_d7957285c5c0_8 e c
example : tests check_d7957285c5c0_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第十三条（节选）　鼓励依法利用符合生态环境保护和相关规划要求的荒山、荒坡、荒滩、废弃矿山、闲置水域、闲置用房等开发乡村旅游项目。
鼓励事项
-/
def check_d7957285c5c0_13 : Rule := ⟨.encourage, "", none, "依法利用符合生态环境保护和相关规划要求的荒山、荒坡、荒滩、废弃矿山、闲置水域、闲置用房等开发乡村旅游项目"⟩
theorem rule_d7957285c5c0_13 (e : Evidence) (c : Claim) :
    review check_d7957285c5c0_13 e c = .matchesText ↔ applies check_d7957285c5c0_13 e c :=
  matches_iff check_d7957285c5c0_13 e c
example : tests check_d7957285c5c0_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第十六条（节选）　鼓励有关单位、专家和公众依法参与健康影响评估活动。
鼓励事项
-/
def check_7ec458a6a509_16 : Rule := ⟨.encourage, "", none, "有关单位、专家和公众依法参与健康影响评估活动"⟩
theorem rule_7ec458a6a509_16 (e : Evidence) (c : Claim) :
    review check_7ec458a6a509_16 e c = .matchesText ↔ applies check_7ec458a6a509_16 e c :=
  matches_iff check_7ec458a6a509_16 e c
example : tests check_7ec458a6a509_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第四十二条（节选）　支持老年人开展社区邻里互助性养老服务。
支持事项
-/
def check_9fdd23174186_42 : Rule := ⟨.support, "", none, "老年人开展社区邻里互助性养老服务"⟩
theorem rule_9fdd23174186_42 (e : Evidence) (c : Claim) :
    review check_9fdd23174186_42 e c = .matchesText ↔ applies check_9fdd23174186_42 e c :=
  matches_iff check_9fdd23174186_42 e c
example : tests check_9fdd23174186_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第五十条（节选）　鼓励养老服务组织建立职业技能等级与薪酬待遇挂钩机制。
鼓励事项
-/
def check_9fdd23174186_50 : Rule := ⟨.encourage, "", none, "养老服务组织建立职业技能等级与薪酬待遇挂钩机制"⟩
theorem rule_9fdd23174186_50 (e : Evidence) (c : Claim) :
    review check_9fdd23174186_50 e c = .matchesText ↔ applies check_9fdd23174186_50 e c :=
  matches_iff check_9fdd23174186_50 e c
example : tests check_9fdd23174186_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第五十一条（节选）　鼓励和支持养老服务组织购买责任保险、护理员等工作人员人身意外保险。
鼓励与支持事项
-/
def check_9fdd23174186_51 : Rule := ⟨.both, "", none, "养老服务组织购买责任保险、护理员等工作人员人身意外保险"⟩
theorem rule_9fdd23174186_51 (e : Evidence) (c : Claim) :
    review check_9fdd23174186_51 e c = .matchesText ↔ applies check_9fdd23174186_51 e c :=
  matches_iff check_9fdd23174186_51 e c
example : tests check_9fdd23174186_51 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第十八条（节选）　支持国有资本、社会资本通过盘活存量与改扩建有机结合、政府和社会资本合作等方式参与城市更新。
支持事项
-/
def check_3c89a3d34a41_18 : Rule := ⟨.support, "", none, "国有资本、社会资本通过盘活存量与改扩建有机结合、政府和社会资本合作等方式参与城市更新"⟩
theorem rule_3c89a3d34a41_18 (e : Evidence) (c : Claim) :
    review check_3c89a3d34a41_18 e c = .matchesText ↔ applies check_3c89a3d34a41_18 e c :=
  matches_iff check_3c89a3d34a41_18 e c
example : tests check_3c89a3d34a41_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第十条（节选）　鼓励单位和个人积极参与扶贫、济困、扶老、救孤、恤病、助残、优抚、救灾、助学等慈善公益活动。
鼓励事项
-/
def check_7a374cbff06e_10 : Rule := ⟨.encourage, "", none, "单位和个人积极参与扶贫、济困、扶老、救孤、恤病、助残、优抚、救灾、助学等慈善公益活动"⟩
theorem rule_7a374cbff06e_10 (e : Evidence) (c : Claim) :
    review check_7a374cbff06e_10 e c = .matchesText ↔ applies check_7a374cbff06e_10 e c :=
  matches_iff check_7a374cbff06e_10 e c
example : tests check_7a374cbff06e_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第十二条（节选）　鼓励单位和个人对实施见义勇为的人员及时予以援助。
鼓励事项
-/
def check_7a374cbff06e_12 : Rule := ⟨.encourage, "", none, "单位和个人对实施见义勇为的人员及时予以援助"⟩
theorem rule_7a374cbff06e_12 (e : Evidence) (c : Claim) :
    review check_7a374cbff06e_12 e c = .matchesText ↔ applies check_7a374cbff06e_12 e c :=
  matches_iff check_7a374cbff06e_12 e c
example : tests check_7a374cbff06e_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第十四条（节选）　鼓励国家机关、企事业单位、社会团体、其他组织积极参与文明单位、文明行业等创建活动。
鼓励事项
-/
def check_7a374cbff06e_14 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位、社会团体、其他组织积极参与文明单位、文明行业等创建活动"⟩
theorem rule_7a374cbff06e_14 (e : Evidence) (c : Claim) :
    review check_7a374cbff06e_14 e c = .matchesText ↔ applies check_7a374cbff06e_14 e c :=
  matches_iff check_7a374cbff06e_14 e c
example : tests check_7a374cbff06e_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文节选
第六条（节选）　鼓励保险机构开发气象灾害保险产品。
鼓励事项
-/
def check_b17968234f49_6 : Rule := ⟨.encourage, "", none, "保险机构开发气象灾害保险产品"⟩
theorem rule_b17968234f49_6 (e : Evidence) (c : Claim) :
    review check_b17968234f49_6 e c = .matchesText ↔ applies check_b17968234f49_6 e c :=
  matches_iff check_b17968234f49_6 e c
example : tests check_b17968234f49_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第八条（节选）　鼓励电梯使用、维护保养、检验检测等单位投保电梯安全责任保险。
鼓励事项
-/
def check_65c545c4f346_8 : Rule := ⟨.encourage, "", none, "电梯使用、维护保养、检验检测等单位投保电梯安全责任保险"⟩
theorem rule_65c545c4f346_8 (e : Evidence) (c : Claim) :
    review check_65c545c4f346_8 e c = .matchesText ↔ applies check_65c545c4f346_8 e c :=
  matches_iff check_65c545c4f346_8 e c
example : tests check_65c545c4f346_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第二十三条（节选）　鼓励风景名胜区内的农村集体经济组织、村（居）民通过入股、租赁、合作等方式参与风景名胜区的旅游服务和项目经营。
鼓励事项
-/
def check_0d0b2a2ed124_23 : Rule := ⟨.encourage, "", none, "风景名胜区内的农村集体经济组织、村（居）民通过入股、租赁、合作等方式参与风景名胜区的旅游服务和项目经营"⟩
theorem rule_0d0b2a2ed124_23 (e : Evidence) (c : Claim) :
    review check_0d0b2a2ed124_23 e c = .matchesText ↔ applies check_0d0b2a2ed124_23 e c :=
  matches_iff check_0d0b2a2ed124_23 e c
example : tests check_0d0b2a2ed124_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
