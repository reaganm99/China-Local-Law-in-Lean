import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第二十一条（节选）　鼓励养犬人和经营单位对所养犬只实行绝育。
鼓励事项
-/
def check_771c48d5516c_21 : Rule := ⟨.encourage, "", none, "养犬人和经营单位对所养犬只实行绝育"⟩
theorem rule_771c48d5516c_21 (e : Evidence) (c : Claim) :
    review check_771c48d5516c_21 e c = .matchesText ↔ applies check_771c48d5516c_21 e c :=
  matches_iff check_771c48d5516c_21 e c
example : tests check_771c48d5516c_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第六条（节选）　支持出租汽车驾驶员工会依法维护驾驶员合法权益。
支持事项
-/
def check_f6201bbfb285_6 : Rule := ⟨.support, "", none, "出租汽车驾驶员工会依法维护驾驶员合法权益"⟩
theorem rule_f6201bbfb285_6 (e : Evidence) (c : Claim) :
    review check_f6201bbfb285_6 e c = .matchesText ↔ applies check_f6201bbfb285_6 e c :=
  matches_iff check_f6201bbfb285_6 e c
example : tests check_f6201bbfb285_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第十七条（节选）　鼓励企业事业单位、社会组织和个人依法将闲置的场所、设施用于居家养老服务。
鼓励事项
-/
def check_85b183fcd6e9_17 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人依法将闲置的场所、设施用于居家养老服务"⟩
theorem rule_85b183fcd6e9_17 (e : Evidence) (c : Claim) :
    review check_85b183fcd6e9_17 e c = .matchesText ↔ applies check_85b183fcd6e9_17 e c :=
  matches_iff check_85b183fcd6e9_17 e c
example : tests check_85b183fcd6e9_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第十八条（节选）　鼓励老年人家庭进行日常生活设施适老化改造。
鼓励事项
-/
def check_85b183fcd6e9_18 : Rule := ⟨.encourage, "", none, "老年人家庭进行日常生活设施适老化改造"⟩
theorem rule_85b183fcd6e9_18 (e : Evidence) (c : Claim) :
    review check_85b183fcd6e9_18 e c = .matchesText ↔ applies check_85b183fcd6e9_18 e c :=
  matches_iff check_85b183fcd6e9_18 e c
example : tests check_85b183fcd6e9_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第二十四条（节选）　鼓励乡(镇)、街道社会工作站(室)为居家老年人提供关怀访视、安全指导、心理慰藉、文化娱乐等服务。
鼓励事项
-/
def check_85b183fcd6e9_24 : Rule := ⟨.encourage, "", none, "乡(镇)、街道社会工作站(室)为居家老年人提供关怀访视、安全指导、心理慰藉、文化娱乐等服务"⟩
theorem rule_85b183fcd6e9_24 (e : Evidence) (c : Claim) :
    review check_85b183fcd6e9_24 e c = .matchesText ↔ applies check_85b183fcd6e9_24 e c :=
  matches_iff check_85b183fcd6e9_24 e c
example : tests check_85b183fcd6e9_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第二十五条（节选）　鼓励养老机构、康养联合体为居家老年人提供上门照护、日间照料、短期托养等专业化服务。
鼓励事项
-/
def check_85b183fcd6e9_25 : Rule := ⟨.encourage, "", none, "养老机构、康养联合体为居家老年人提供上门照护、日间照料、短期托养等专业化服务"⟩
theorem rule_85b183fcd6e9_25 (e : Evidence) (c : Claim) :
    review check_85b183fcd6e9_25 e c = .matchesText ↔ applies check_85b183fcd6e9_25 e c :=
  matches_iff check_85b183fcd6e9_25 e c
example : tests check_85b183fcd6e9_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第三十条（节选）　鼓励和支持居家养老服务机构、养老机构、康养联合体投保养老服务机构综合保险,市、县(区)人民政府对投保的机构给予适当保费补贴。
鼓励与支持事项
-/
def check_85b183fcd6e9_30 : Rule := ⟨.both, "", none, "居家养老服务机构、养老机构、康养联合体投保养老服务机构综合保险,市、县(区)人民政府对投保的机构给予适当保费补贴"⟩
theorem rule_85b183fcd6e9_30 (e : Evidence) (c : Claim) :
    review check_85b183fcd6e9_30 e c = .matchesText ↔ applies check_85b183fcd6e9_30 e c :=
  matches_iff check_85b183fcd6e9_30 e c
example : tests check_85b183fcd6e9_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第三十一条（节选）　鼓励、支持商业保险机构开发商业性长期护理保险产品,保障老年人的护理需求。
鼓励与支持事项
-/
def check_85b183fcd6e9_31 : Rule := ⟨.both, "", none, "商业保险机构开发商业性长期护理保险产品,保障老年人的护理需求"⟩
theorem rule_85b183fcd6e9_31 (e : Evidence) (c : Claim) :
    review check_85b183fcd6e9_31 e c = .matchesText ↔ applies check_85b183fcd6e9_31 e c :=
  matches_iff check_85b183fcd6e9_31 e c
example : tests check_85b183fcd6e9_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第三十六条（节选）　支持社会力量参与居家养老服务,推动居家养老服务机构规模化、连锁化经营,发展具有海岛特色的居家养老服务机构。
支持事项
-/
def check_85b183fcd6e9_36 : Rule := ⟨.support, "", none, "社会力量参与居家养老服务,推动居家养老服务机构规模化、连锁化经营,发展具有海岛特色的居家养老服务机构"⟩
theorem rule_85b183fcd6e9_36 (e : Evidence) (c : Claim) :
    review check_85b183fcd6e9_36 e c = .matchesText ↔ applies check_85b183fcd6e9_36 e c :=
  matches_iff check_85b183fcd6e9_36 e c
example : tests check_85b183fcd6e9_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第三十九条（节选）　支持有条件的和资源利用率较低的公立医疗机构转型为老年康复护理机构,做好老年慢性病防治和康复护理相关工作。
支持事项
-/
def check_85b183fcd6e9_39 : Rule := ⟨.support, "", some "有条件的", "和资源利用率较低的公立医疗机构转型为老年康复护理机构,做好老年慢性病防治和康复护理相关工作"⟩
theorem rule_85b183fcd6e9_39 (e : Evidence) (c : Claim) :
    review check_85b183fcd6e9_39 e c = .matchesText ↔ applies check_85b183fcd6e9_39 e c :=
  matches_iff check_85b183fcd6e9_39 e c
example : tests check_85b183fcd6e9_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第四十条（节选）　支持建立乡(镇)、街道康养联合体,以区域性居家养老服务中心为主体,联合基层医疗卫生机构和康复护理机构,为老年人提供个性化、专业化医养康养服务。
支持事项
-/
def check_85b183fcd6e9_40 : Rule := ⟨.support, "", none, "建立乡(镇)、街道康养联合体,以区域性居家养老服务中心为主体,联合基层医疗卫生机构和康复护理机构,为老年人提供个性化、专业化医养康养服务"⟩
theorem rule_85b183fcd6e9_40 (e : Evidence) (c : Claim) :
    review check_85b183fcd6e9_40 e c = .matchesText ↔ applies check_85b183fcd6e9_40 e c :=
  matches_iff check_85b183fcd6e9_40 e c
example : tests check_85b183fcd6e9_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第二十条（节选）　鼓励沿街单位厕所向社会免费开放。
鼓励事项
-/
def check_93f0a4f444e3_20 : Rule := ⟨.encourage, "", none, "沿街单位厕所向社会免费开放"⟩
theorem rule_93f0a4f444e3_20 (e : Evidence) (c : Claim) :
    review check_93f0a4f444e3_20 e c = .matchesText ↔ applies check_93f0a4f444e3_20 e c :=
  matches_iff check_93f0a4f444e3_20 e c
example : tests check_93f0a4f444e3_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第六条（节选）　鼓励海岛民宿经营者加入民宿协会。
鼓励事项
-/
def check_2c5f88ec1d8a_6 : Rule := ⟨.encourage, "", none, "海岛民宿经营者加入民宿协会"⟩
theorem rule_2c5f88ec1d8a_6 (e : Evidence) (c : Claim) :
    review check_2c5f88ec1d8a_6 e c = .matchesText ↔ applies check_2c5f88ec1d8a_6 e c :=
  matches_iff check_2c5f88ec1d8a_6 e c
example : tests check_2c5f88ec1d8a_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第十条（节选）　支持城镇居民依法通过租赁、合作经营等方式利用符合规划要求、产权明晰的农村闲置房屋及相关设施经营海岛民宿；
支持事项
-/
def check_2c5f88ec1d8a_10 : Rule := ⟨.support, "", none, "城镇居民依法通过租赁、合作经营等方式利用符合规划要求、产权明晰的农村闲置房屋及相关设施经营海岛民宿"⟩
theorem rule_2c5f88ec1d8a_10 (e : Evidence) (c : Claim) :
    review check_2c5f88ec1d8a_10 e c = .matchesText ↔ applies check_2c5f88ec1d8a_10 e c :=
  matches_iff check_2c5f88ec1d8a_10 e c
example : tests check_2c5f88ec1d8a_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第十条（节选）　鼓励单位和个人对非法接收、贮存、运输和处置船舶污染物的行为进行监督、举报。
鼓励事项
-/
def check_490b523c692c_10 : Rule := ⟨.encourage, "", none, "单位和个人对非法接收、贮存、运输和处置船舶污染物的行为进行监督、举报"⟩
theorem rule_490b523c692c_10 (e : Evidence) (c : Claim) :
    review check_490b523c692c_10 e c = .matchesText ↔ applies check_490b523c692c_10 e c :=
  matches_iff check_490b523c692c_10 e c
example : tests check_490b523c692c_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第七条（节选）　鼓励电梯安装、使用、维护保养等单位投保电梯安全责任保险。
鼓励事项
-/
def check_c08b5b96b71b_7 : Rule := ⟨.encourage, "", none, "电梯安装、使用、维护保养等单位投保电梯安全责任保险"⟩
theorem rule_c08b5b96b71b_7 (e : Evidence) (c : Claim) :
    review check_c08b5b96b71b_7 e c = .matchesText ↔ applies check_c08b5b96b71b_7 e c :=
  matches_iff check_c08b5b96b71b_7 e c
example : tests check_c08b5b96b71b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第十四条（节选）　鼓励既有电梯使用单位在电梯机房、轿厢内安装空气调节器等环境温度控制设施、设备。
鼓励事项
-/
def check_c08b5b96b71b_14 : Rule := ⟨.encourage, "", none, "既有电梯使用单位在电梯机房、轿厢内安装空气调节器等环境温度控制设施、设备"⟩
theorem rule_c08b5b96b71b_14 (e : Evidence) (c : Claim) :
    review check_c08b5b96b71b_14 e c = .matchesText ↔ applies check_c08b5b96b71b_14 e c :=
  matches_iff check_c08b5b96b71b_14 e c
example : tests check_c08b5b96b71b_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第六条（节选）　鼓励开展国（境）内外科技合作和交流。
鼓励事项
-/
def check_f721f1f9ba54_6 : Rule := ⟨.encourage, "", none, "开展国（境）内外科技合作和交流"⟩
theorem rule_f721f1f9ba54_6 (e : Evidence) (c : Claim) :
    review check_f721f1f9ba54_6 e c = .matchesText ↔ applies check_f721f1f9ba54_6 e c :=
  matches_iff check_f721f1f9ba54_6 e c
example : tests check_f721f1f9ba54_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第十七条（节选）　支持企业、高等院校、科研机构和其他组织将先进技术、科研成果转化为标准。
支持事项
-/
def check_f721f1f9ba54_17 : Rule := ⟨.support, "", none, "企业、高等院校、科研机构和其他组织将先进技术、科研成果转化为标准"⟩
theorem rule_f721f1f9ba54_17 (e : Evidence) (c : Claim) :
    review check_f721f1f9ba54_17 e c = .matchesText ↔ applies check_f721f1f9ba54_17 e c :=
  matches_iff check_f721f1f9ba54_17 e c
example : tests check_f721f1f9ba54_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第十八条（节选）　鼓励社会力量设立科学技术奖项或者奖励基金。
鼓励事项
-/
def check_f721f1f9ba54_18 : Rule := ⟨.encourage, "", none, "社会力量设立科学技术奖项或者奖励基金"⟩
theorem rule_f721f1f9ba54_18 (e : Evidence) (c : Claim) :
    review check_f721f1f9ba54_18 e c = .matchesText ↔ applies check_f721f1f9ba54_18 e c :=
  matches_iff check_f721f1f9ba54_18 e c
example : tests check_f721f1f9ba54_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第二十三条（节选）　鼓励和支持企业、科研机构、产业园区等建立院士工作站（室）、博士后科研工作站等高端人才集聚平台。
鼓励与支持事项
-/
def check_f721f1f9ba54_23 : Rule := ⟨.both, "", none, "企业、科研机构、产业园区等建立院士工作站（室）、博士后科研工作站等高端人才集聚平台"⟩
theorem rule_f721f1f9ba54_23 (e : Evidence) (c : Claim) :
    review check_f721f1f9ba54_23 e c = .matchesText ↔ applies check_f721f1f9ba54_23 e c :=
  matches_iff check_f721f1f9ba54_23 e c
example : tests check_f721f1f9ba54_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第四十二条（节选）　鼓励科技人员在科技创新过程中自由探索、勇于承担风险。
鼓励事项
-/
def check_f721f1f9ba54_42 : Rule := ⟨.encourage, "", none, "科技人员在科技创新过程中自由探索、勇于承担风险"⟩
theorem rule_f721f1f9ba54_42 (e : Evidence) (c : Claim) :
    review check_f721f1f9ba54_42 e c = .matchesText ↔ applies check_f721f1f9ba54_42 e c :=
  matches_iff check_f721f1f9ba54_42 e c
example : tests check_f721f1f9ba54_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第七条（节选）　支持工会、共青团、妇联、工商联、残联等人民团体发挥自身优势,积极参与网格化服务管理。
支持事项
-/
def check_17ccaf099dbb_7 : Rule := ⟨.support, "", none, "工会、共青团、妇联、工商联、残联等人民团体发挥自身优势,积极参与网格化服务管理"⟩
theorem rule_17ccaf099dbb_7 (e : Evidence) (c : Claim) :
    review check_17ccaf099dbb_7 e c = .matchesText ↔ applies check_17ccaf099dbb_7 e c :=
  matches_iff check_17ccaf099dbb_7 e c
example : tests check_17ccaf099dbb_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
