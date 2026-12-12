import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第七条（节选）　倡导建设无犬只文明小区。
政策表述与事项
-/
def check_9dc1ad2a1490_7 : Rule := ⟨"", [.advocate], .none, "建设无犬只文明小区"⟩
theorem rule_9dc1ad2a1490_7 (e : Evidence) (cs : List Claim) :
    review check_9dc1ad2a1490_7 e cs = .matchesText ↔ applies check_9dc1ad2a1490_7 e cs :=
  matches_iff check_9dc1ad2a1490_7 e cs
example : tests check_9dc1ad2a1490_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第十四条（节选）　鼓励和支持农村集体经济组织、村民委员会、村民小组和其他组织利用闲置、低效的农村集体建设用地和公共服务设施，建设农村养老服务设施，因地制宜为农村老年人提供互助养老、日间照料、托养居住等多样化养老服务。
政策表述与事项
-/
def check_2a31c16b0e0b_14 : Rule := ⟨"", [.encourage, .support], .none, "农村集体经济组织、村民委员会、村民小组和其他组织利用闲置、低效的农村集体建设用地和公共服务设施，建设农村养老服务设施，因地制宜为农村老年人提供互助养老、日间照料、托养居住等多样化养老服务"⟩
theorem rule_2a31c16b0e0b_14 (e : Evidence) (cs : List Claim) :
    review check_2a31c16b0e0b_14 e cs = .matchesText ↔ applies check_2a31c16b0e0b_14 e cs :=
  matches_iff check_2a31c16b0e0b_14 e cs
example : tests check_2a31c16b0e0b_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第二十三条（节选）　鼓励和支持医疗机构、养老机构、物业服务企业、家政服务企业以及其他社会组织和个人，组织开展居家社区养老服务，提供助餐、助浴、助洁、助急、助行、助医、照料看护等养老服务。
政策表述与事项
-/
def check_2a31c16b0e0b_23 : Rule := ⟨"", [.encourage, .support], .none, "医疗机构、养老机构、物业服务企业、家政服务企业以及其他社会组织和个人，组织开展居家社区养老服务，提供助餐、助浴、助洁、助急、助行、助医、照料看护等养老服务"⟩
theorem rule_2a31c16b0e0b_23 (e : Evidence) (cs : List Claim) :
    review check_2a31c16b0e0b_23 e cs = .matchesText ↔ applies check_2a31c16b0e0b_23 e cs :=
  matches_iff check_2a31c16b0e0b_23 e cs
example : tests check_2a31c16b0e0b_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第三十六条（节选）　鼓励有条件的社区（村）将日间照料中心与卫生所同步设置，实现资源共享。
政策表述与资格
-/
def check_2a31c16b0e0b_36 : Rule := ⟨"", [.encourage], .qualification "有条件的", "社区（村）将日间照料中心与卫生所同步设置，实现资源共享"⟩
theorem rule_2a31c16b0e0b_36 (e : Evidence) (cs : List Claim) :
    review check_2a31c16b0e0b_36 e cs = .matchesText ↔ applies check_2a31c16b0e0b_36 e cs :=
  matches_iff check_2a31c16b0e0b_36 e cs
example : tests check_2a31c16b0e0b_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第四十一条（节选）　鼓励养老服务与文化、旅游、体育、教育、健康、金融、家政、物业等行业融合发展，依托气候、森林等资源，开展旅居康养、森林康养、运动康养等特色康养服务。
政策表述与事项
-/
def check_2a31c16b0e0b_41 : Rule := ⟨"", [.encourage], .none, "养老服务与文化、旅游、体育、教育、健康、金融、家政、物业等行业融合发展，依托气候、森林等资源，开展旅居康养、森林康养、运动康养等特色康养服务"⟩
theorem rule_2a31c16b0e0b_41 (e : Evidence) (cs : List Claim) :
    review check_2a31c16b0e0b_41 e cs = .matchesText ↔ applies check_2a31c16b0e0b_41 e cs :=
  matches_iff check_2a31c16b0e0b_41 e cs
example : tests check_2a31c16b0e0b_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第四十二条（节选）　鼓励和支持有条件的集体经济组织、村民委员会依法将集体经济收益，用于为老年人提供养老服务。
政策表述与资格
-/
def check_2a31c16b0e0b_42 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "集体经济组织、村民委员会依法将集体经济收益，用于为老年人提供养老服务"⟩
theorem rule_2a31c16b0e0b_42 (e : Evidence) (cs : List Claim) :
    review check_2a31c16b0e0b_42 e cs = .matchesText ↔ applies check_2a31c16b0e0b_42 e cs :=
  matches_iff check_2a31c16b0e0b_42 e cs
example : tests check_2a31c16b0e0b_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第四十四条（节选）　鼓励保险业金融机构开发专属养老服务保险产品，配合推进落实长期护理保险制度，发挥保险资金长期投资优势，加大对养老领域上下游产业投资力度。
政策表述与事项
-/
def check_2a31c16b0e0b_44 : Rule := ⟨"", [.encourage], .none, "保险业金融机构开发专属养老服务保险产品，配合推进落实长期护理保险制度，发挥保险资金长期投资优势，加大对养老领域上下游产业投资力度"⟩
theorem rule_2a31c16b0e0b_44 (e : Evidence) (cs : List Claim) :
    review check_2a31c16b0e0b_44 e cs = .matchesText ↔ applies check_2a31c16b0e0b_44 e cs :=
  matches_iff check_2a31c16b0e0b_44 e cs
example : tests check_2a31c16b0e0b_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第五十条（节选）　支持国有资本设立养老产业投资基金，重点投向智慧养老、康复辅助器具、老年用品制造等领域。
政策表述与事项
-/
def check_2a31c16b0e0b_50 : Rule := ⟨"", [.support], .none, "国有资本设立养老产业投资基金，重点投向智慧养老、康复辅助器具、老年用品制造等领域"⟩
theorem rule_2a31c16b0e0b_50 (e : Evidence) (cs : List Claim) :
    review check_2a31c16b0e0b_50 e cs = .matchesText ↔ applies check_2a31c16b0e0b_50 e cs :=
  matches_iff check_2a31c16b0e0b_50 e cs
example : tests check_2a31c16b0e0b_50 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第六条（节选）　鼓励在城市照明建设、运行维护中使用节能环保的新技术、新工艺、新材料、新光源，提高城市照明的科学技术水平。
政策表述与事项
-/
def check_d4a65dce4aa6_6 : Rule := ⟨"", [.encourage], .none, "在城市照明建设、运行维护中使用节能环保的新技术、新工艺、新材料、新光源，提高城市照明的科学技术水平"⟩
theorem rule_d4a65dce4aa6_6 (e : Evidence) (cs : List Claim) :
    review check_d4a65dce4aa6_6 e cs = .matchesText ↔ applies check_d4a65dce4aa6_6 e cs :=
  matches_iff check_d4a65dce4aa6_6 e cs
example : tests check_d4a65dce4aa6_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第三十一条（节选）　支持推广使用节能环保的照明新技术、新产品、新设备，及时淘汰高耗低效的照明产品，开展绿色节能环保智慧照明活动。
政策表述与事项
-/
def check_d4a65dce4aa6_31 : Rule := ⟨"", [.support], .none, "推广使用节能环保的照明新技术、新产品、新设备，及时淘汰高耗低效的照明产品，开展绿色节能环保智慧照明活动"⟩
theorem rule_d4a65dce4aa6_31 (e : Evidence) (cs : List Claim) :
    review check_d4a65dce4aa6_31 e cs = .matchesText ↔ applies check_d4a65dce4aa6_31 e cs :=
  matches_iff check_d4a65dce4aa6_31 e cs
example : tests check_d4a65dce4aa6_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第十一条（节选）　倡导和鼓励公民采取绿色、低碳、节俭的生活、工作方式，使用有利于环境与资源保护的日用品，优先选择步行、骑车或者乘坐公共交通工具出行，节约水、电、气、热等资源和能源。
政策表述与事项
-/
def check_44829883b391_11 : Rule := ⟨"", [.advocate, .encourage], .none, "公民采取绿色、低碳、节俭的生活、工作方式，使用有利于环境与资源保护的日用品，优先选择步行、骑车或者乘坐公共交通工具出行，节约水、电、气、热等资源和能源"⟩
theorem rule_44829883b391_11 (e : Evidence) (cs : List Claim) :
    review check_44829883b391_11 e cs = .matchesText ↔ applies check_44829883b391_11 e cs :=
  matches_iff check_44829883b391_11 e cs
example : tests check_44829883b391_11 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第十二条（节选）　倡导和鼓励实行分餐制用餐，使用公筷公勺。
政策表述与事项
-/
def check_44829883b391_12 : Rule := ⟨"", [.advocate, .encourage], .none, "实行分餐制用餐，使用公筷公勺"⟩
theorem rule_44829883b391_12 (e : Evidence) (cs : List Claim) :
    review check_44829883b391_12 e cs = .matchesText ↔ applies check_44829883b391_12 e cs :=
  matches_iff check_44829883b391_12 e cs
example : tests check_44829883b391_12 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第十三条（节选）　倡导和鼓励公民参与生活垃圾源头减量，减少使用一次性用品，减少使用塑料购物袋。
政策表述与事项
-/
def check_44829883b391_13 : Rule := ⟨"", [.advocate, .encourage], .none, "公民参与生活垃圾源头减量，减少使用一次性用品，减少使用塑料购物袋"⟩
theorem rule_44829883b391_13 (e : Evidence) (cs : List Claim) :
    review check_44829883b391_13 e cs = .matchesText ↔ applies check_44829883b391_13 e cs :=
  matches_iff check_44829883b391_13 e cs
example : tests check_44829883b391_13 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第十六条（节选）　倡导和鼓励公民不办满月圆锁、庆生祝寿、升学入伍、建房乔迁、商铺开业、百日周年等事宜，反对请客操办，反对收受礼金。
政策表述与事项
-/
def check_44829883b391_16 : Rule := ⟨"", [.advocate, .encourage], .none, "公民不办满月圆锁、庆生祝寿、升学入伍、建房乔迁、商铺开业、百日周年等事宜，反对请客操办，反对收受礼金"⟩
theorem rule_44829883b391_16 (e : Evidence) (cs : List Claim) :
    review check_44829883b391_16 e cs = .matchesText ↔ applies check_44829883b391_16 e cs :=
  matches_iff check_44829883b391_16 e cs
example : tests check_44829883b391_16 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第十七条（节选）　倡导和鼓励公民见义勇为、抢险救灾救人，依法制止违法犯罪行为。
政策表述与事项
-/
def check_44829883b391_17 : Rule := ⟨"", [.advocate, .encourage], .none, "公民见义勇为、抢险救灾救人，依法制止违法犯罪行为"⟩
theorem rule_44829883b391_17 (e : Evidence) (cs : List Claim) :
    review check_44829883b391_17 e cs = .matchesText ↔ applies check_44829883b391_17 e cs :=
  matches_iff check_44829883b391_17 e cs
example : tests check_44829883b391_17 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第十八条（节选）　倡导和鼓励公民、法人和其他组织开展扶贫帮困、慈善捐助、支教助学、义演义诊等公益活动。
政策表述与事项
-/
def check_44829883b391_18 : Rule := ⟨"", [.advocate, .encourage], .none, "公民、法人和其他组织开展扶贫帮困、慈善捐助、支教助学、义演义诊等公益活动"⟩
theorem rule_44829883b391_18 (e : Evidence) (cs : List Claim) :
    review check_44829883b391_18 e cs = .matchesText ↔ applies check_44829883b391_18 e cs :=
  matches_iff check_44829883b391_18 e cs
example : tests check_44829883b391_18 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第二十条（节选）　倡导和鼓励开展志愿服务活动，保障志愿者和志愿服务组织的合法权益，为志愿活动的开展提供便利。
政策表述与事项
-/
def check_44829883b391_20 : Rule := ⟨"", [.advocate, .encourage], .none, "开展志愿服务活动，保障志愿者和志愿服务组织的合法权益，为志愿活动的开展提供便利"⟩
theorem rule_44829883b391_20 (e : Evidence) (cs : List Claim) :
    review check_44829883b391_20 e cs = .matchesText ↔ applies check_44829883b391_20 e cs :=
  matches_iff check_44829883b391_20 e cs
example : tests check_44829883b391_20 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第二十一条（节选）　倡导和鼓励家庭立家规、传家训、树家风，加强家教家风建设，树立尊老爱幼、男女平等、夫妻和睦、相互扶助、邻里相助的社会风尚。
政策表述与事项
-/
def check_44829883b391_21 : Rule := ⟨"", [.advocate, .encourage], .none, "家庭立家规、传家训、树家风，加强家教家风建设，树立尊老爱幼、男女平等、夫妻和睦、相互扶助、邻里相助的社会风尚"⟩
theorem rule_44829883b391_21 (e : Evidence) (cs : List Claim) :
    review check_44829883b391_21 e cs = .matchesText ↔ applies check_44829883b391_21 e cs :=
  matches_iff check_44829883b391_21 e cs
example : tests check_44829883b391_21 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第二十二条（节选）　倡导和鼓励开展文明城市、文明村镇、文明景区、文明社区、文明单位、文明校园、文明家庭等文明创建活动。
政策表述与事项
-/
def check_44829883b391_22 : Rule := ⟨"", [.advocate, .encourage], .none, "开展文明城市、文明村镇、文明景区、文明社区、文明单位、文明校园、文明家庭等文明创建活动"⟩
theorem rule_44829883b391_22 (e : Evidence) (cs : List Claim) :
    review check_44829883b391_22 e cs = .matchesText ↔ applies check_44829883b391_22 e cs :=
  matches_iff check_44829883b391_22 e cs
example : tests check_44829883b391_22 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第二十六条（节选）　鼓励和支持用人单位在招聘工作人员时，同等条件下优先录用和聘用道德模范、文明市民、优秀志愿者等先进人物。
政策表述与事项
-/
def check_44829883b391_26 : Rule := ⟨"", [.encourage, .support], .none, "用人单位在招聘工作人员时，同等条件下优先录用和聘用道德模范、文明市民、优秀志愿者等先进人物"⟩
theorem rule_44829883b391_26 (e : Evidence) (cs : List Claim) :
    review check_44829883b391_26 e cs = .matchesText ↔ applies check_44829883b391_26 e cs :=
  matches_iff check_44829883b391_26 e cs
example : tests check_44829883b391_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第二十八条（节选）　鼓励和支持公民积极参与全民阅读等活动，提高思想道德素质和科学文化素质。
政策表述与事项
-/
def check_44829883b391_28 : Rule := ⟨"", [.encourage, .support], .none, "公民积极参与全民阅读等活动，提高思想道德素质和科学文化素质"⟩
theorem rule_44829883b391_28 (e : Evidence) (cs : List Claim) :
    review check_44829883b391_28 e cs = .matchesText ↔ applies check_44829883b391_28 e cs :=
  matches_iff check_44829883b391_28 e cs
example : tests check_44829883b391_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第二十九条（节选）　鼓励再生资源回收经营者在住宅区、商场、超市、便利店等设置便民回收点或者回收设施，建立预约回收平台，公开交易可回收物的目录以及价格，通过定点回收和上门回收等方式，提高回收率。
政策表述与事项
-/
def check_49cfae28f287_29 : Rule := ⟨"", [.encourage], .none, "再生资源回收经营者在住宅区、商场、超市、便利店等设置便民回收点或者回收设施，建立预约回收平台，公开交易可回收物的目录以及价格，通过定点回收和上门回收等方式，提高回收率"⟩
theorem rule_49cfae28f287_29 (e : Evidence) (cs : List Claim) :
    review check_49cfae28f287_29 e cs = .matchesText ↔ applies check_49cfae28f287_29 e cs :=
  matches_iff check_49cfae28f287_29 e cs
example : tests check_49cfae28f287_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第八条（节选）　鼓励电梯生产、经营、使用、维护保养、检验、检测等单位投保电梯安全责任相关保险，提高电梯事故预防、应急处置和赔付能力。
政策表述与事项
-/
def check_c8d1b7493e21_8 : Rule := ⟨"", [.encourage], .none, "电梯生产、经营、使用、维护保养、检验、检测等单位投保电梯安全责任相关保险，提高电梯事故预防、应急处置和赔付能力"⟩
theorem rule_c8d1b7493e21_8 (e : Evidence) (cs : List Claim) :
    review check_c8d1b7493e21_8 e cs = .matchesText ↔ applies check_c8d1b7493e21_8 e cs :=
  matches_iff check_c8d1b7493e21_8 e cs
example : tests check_c8d1b7493e21_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第二十条（节选）　鼓励电梯维护保养单位利用物联网技术、无纸化电子维护保养记录等信息化手段，对电梯维护保养行为和维护保养质量实施过程监控。
政策表述与事项
-/
def check_c8d1b7493e21_20 : Rule := ⟨"", [.encourage], .none, "电梯维护保养单位利用物联网技术、无纸化电子维护保养记录等信息化手段，对电梯维护保养行为和维护保养质量实施过程监控"⟩
theorem rule_c8d1b7493e21_20 (e : Evidence) (cs : List Claim) :
    review check_c8d1b7493e21_20 e cs = .matchesText ↔ applies check_c8d1b7493e21_20 e cs :=
  matches_iff check_c8d1b7493e21_20 e cs
example : tests check_c8d1b7493e21_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
