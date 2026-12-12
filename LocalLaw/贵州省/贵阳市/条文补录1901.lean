import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第九条（节选）　鼓励职业学校建立健全适应本地区经济和社会发展的专业调整机制，根据本地区经济社会发展和市场需求，培养服务新质生产力、急需紧缺型技能人才。
政策表述与事项
-/
def check_4877aba88b40_9 : Rule := ⟨"", [.encourage], .none, "职业学校建立健全适应本地区经济和社会发展的专业调整机制，根据本地区经济社会发展和市场需求，培养服务新质生产力、急需紧缺型技能人才"⟩
theorem rule_4877aba88b40_9 (e : Evidence) (cs : List Claim) :
    review check_4877aba88b40_9 e cs = .matchesText ↔ applies check_4877aba88b40_9 e cs :=
  matches_iff check_4877aba88b40_9 e cs
example : tests check_4877aba88b40_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第十条（节选）　鼓励和支持企业与普通高等学校、职业学校和职业培训机构联合开展职业教育和技能培训，促进产教深度融合。
政策表述与事项
-/
def check_4877aba88b40_10 : Rule := ⟨"", [.encourage, .support], .none, "企业与普通高等学校、职业学校和职业培训机构联合开展职业教育和技能培训，促进产教深度融合"⟩
theorem rule_4877aba88b40_10 (e : Evidence) (cs : List Claim) :
    review check_4877aba88b40_10 e cs = .matchesText ↔ applies check_4877aba88b40_10 e cs :=
  matches_iff check_4877aba88b40_10 e cs
example : tests check_4877aba88b40_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第十五条（节选）　鼓励农村集体经济组织、村民以及其他旅游经营者在保护生态环境、耕地的前提下，利用民居、田园、民俗风情等自然生态、人文景观资源，开展乡村旅游经营活动。
政策表述与事项
-/
def check_fbcf66140d21_15 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织、村民以及其他旅游经营者在保护生态环境、耕地的前提下，利用民居、田园、民俗风情等自然生态、人文景观资源，开展乡村旅游经营活动"⟩
theorem rule_fbcf66140d21_15 (e : Evidence) (cs : List Claim) :
    review check_fbcf66140d21_15 e cs = .matchesText ↔ applies check_fbcf66140d21_15 e cs :=
  matches_iff check_fbcf66140d21_15 e cs
example : tests check_fbcf66140d21_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第十八条（节选）　鼓励有条件的国家机关、社会团体、企事业单位向社会开放专用停车场，实行错时共享停车。
政策表述与资格
-/
def check_c803c10c221d_18 : Rule := ⟨"", [.encourage], .qualification "有条件的", "国家机关、社会团体、企事业单位向社会开放专用停车场，实行错时共享停车"⟩
theorem rule_c803c10c221d_18 (e : Evidence) (cs : List Claim) :
    review check_c803c10c221d_18 e cs = .matchesText ↔ applies check_c803c10c221d_18 e cs :=
  matches_iff check_c803c10c221d_18 e cs
example : tests check_c803c10c221d_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第十一条（节选）　鼓励卫生健康机构、健康医疗服务企业等按照有关数据标准、规范，利用可穿戴设备、智能健康电子产品、健康医疗移动应用等采集相关健康医疗数据，汇聚、存储到市级平台。
政策表述与事项
-/
def check_704c7a13bc7c_11 : Rule := ⟨"", [.encourage], .none, "卫生健康机构、健康医疗服务企业等按照有关数据标准、规范，利用可穿戴设备、智能健康电子产品、健康医疗移动应用等采集相关健康医疗数据，汇聚、存储到市级平台"⟩
theorem rule_704c7a13bc7c_11 (e : Evidence) (cs : List Claim) :
    review check_704c7a13bc7c_11 e cs = .matchesText ↔ applies check_704c7a13bc7c_11 e cs :=
  matches_iff check_704c7a13bc7c_11 e cs
example : tests check_704c7a13bc7c_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第六条（节选）　鼓励单位和个人投资建设公园，捐资建设公园、绿化广场。
政策表述与事项
-/
def check_6ed1ba1ef240_6 : Rule := ⟨"", [.encourage], .none, "单位和个人投资建设公园，捐资建设公园、绿化广场"⟩
theorem rule_6ed1ba1ef240_6 (e : Evidence) (cs : List Claim) :
    review check_6ed1ba1ef240_6 e cs = .matchesText ↔ applies check_6ed1ba1ef240_6 e cs :=
  matches_iff check_6ed1ba1ef240_6 e cs
example : tests check_6ed1ba1ef240_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第七条（节选）　鼓励、引导将爱路护路有关要求纳入村规民约和居民公约。
政策表述与事项
-/
def check_a64842f22181_7 : Rule := ⟨"", [.encourage, .guide], .none, "将爱路护路有关要求纳入村规民约和居民公约"⟩
theorem rule_a64842f22181_7 (e : Evidence) (cs : List Claim) :
    review check_a64842f22181_7 e cs = .matchesText ↔ applies check_a64842f22181_7 e cs :=
  matches_iff check_a64842f22181_7 e cs
example : tests check_a64842f22181_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第二十九条（节选）　鼓励农村村民、村级组织和社会力量依法盘活利用农村闲置宅基地和闲置住宅，通过自主经营、合作经营、委托经营等方式发展乡村产业。
政策表述与事项
-/
def check_bb6772669a0f_29 : Rule := ⟨"", [.encourage], .none, "农村村民、村级组织和社会力量依法盘活利用农村闲置宅基地和闲置住宅，通过自主经营、合作经营、委托经营等方式发展乡村产业"⟩
theorem rule_bb6772669a0f_29 (e : Evidence) (cs : List Claim) :
    review check_bb6772669a0f_29 e cs = .matchesText ↔ applies check_bb6772669a0f_29 e cs :=
  matches_iff check_bb6772669a0f_29 e cs
example : tests check_bb6772669a0f_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第八条（节选）　鼓励单位、社会组织和个人通过捐赠、资助、投资、提供技术或者志愿服务等方式，参与医疗急救事业。
政策表述与事项
-/
def check_6f5108229b78_8 : Rule := ⟨"", [.encourage], .none, "单位、社会组织和个人通过捐赠、资助、投资、提供技术或者志愿服务等方式，参与医疗急救事业"⟩
theorem rule_6f5108229b78_8 (e : Evidence) (cs : List Claim) :
    review check_6f5108229b78_8 e cs = .matchesText ↔ applies check_6f5108229b78_8 e cs :=
  matches_iff check_6f5108229b78_8 e cs
example : tests check_6f5108229b78_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第八条（节选）　鼓励各类投资者按照供水水源开发利用规划和产业政策，投资城市供水设施建设与经营服务。
政策表述与事项
-/
def check_22bbf3183a68_8 : Rule := ⟨"", [.encourage], .none, "各类投资者按照供水水源开发利用规划和产业政策，投资城市供水设施建设与经营服务"⟩
theorem rule_22bbf3183a68_8 (e : Evidence) (cs : List Claim) :
    review check_22bbf3183a68_8 e cs = .matchesText ↔ applies check_22bbf3183a68_8 e cs :=
  matches_iff check_22bbf3183a68_8 e cs
example : tests check_22bbf3183a68_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第五条（节选）　鼓励单位和个人投资经营城市公共客运，建设城市公共客运服务设施，逐步实行公司化、规模化经营。
政策表述与事项
-/
def check_77ce5fab741e_5 : Rule := ⟨"", [.encourage], .none, "单位和个人投资经营城市公共客运，建设城市公共客运服务设施，逐步实行公司化、规模化经营"⟩
theorem rule_77ce5fab741e_5 (e : Evidence) (cs : List Claim) :
    review check_77ce5fab741e_5 e cs = .matchesText ↔ applies check_77ce5fab741e_5 e cs :=
  matches_iff check_77ce5fab741e_5 e cs
example : tests check_77ce5fab741e_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第六条（节选）　鼓励和支持城市节约用水科研工作，提高城市节约用水的科学研究水平；
政策表述与事项
-/
def check_09ed195d39de_6 : Rule := ⟨"", [.encourage, .support], .none, "城市节约用水科研工作，提高城市节约用水的科学研究水平"⟩
theorem rule_09ed195d39de_6 (e : Evidence) (cs : List Claim) :
    review check_09ed195d39de_6 e cs = .matchesText ↔ applies check_09ed195d39de_6 e cs :=
  matches_iff check_09ed195d39de_6 e cs
example : tests check_09ed195d39de_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第七条（节选）　鼓励和引导社会资本投资建设和运营城市轨道交通，其合法权益受法律保护。
政策表述与事项
-/
def check_eb030e4753ed_7 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本投资建设和运营城市轨道交通，其合法权益受法律保护"⟩
theorem rule_eb030e4753ed_7 (e : Evidence) (cs : List Claim) :
    review check_eb030e4753ed_7 e cs = .matchesText ↔ applies check_eb030e4753ed_7 e cs :=
  matches_iff check_eb030e4753ed_7 e cs
example : tests check_eb030e4753ed_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市城镇居住区配套养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75
原文节选
第九条（节选）　鼓励支持社会力量无偿、低偿依法利用闲置的物业用房、社区服务用房等资源改造为养老服务设施，以普惠为导向，满足老年人就近养老需求。
政策表述与事项
-/
def check_f8a46b64dcfa_9 : Rule := ⟨"", [.encourage, .support], .none, "社会力量无偿、低偿依法利用闲置的物业用房、社区服务用房等资源改造为养老服务设施，以普惠为导向，满足老年人就近养老需求"⟩
theorem rule_f8a46b64dcfa_9 (e : Evidence) (cs : List Claim) :
    review check_f8a46b64dcfa_9 e cs = .matchesText ↔ applies check_f8a46b64dcfa_9 e cs :=
  matches_iff check_f8a46b64dcfa_9 e cs
example : tests check_f8a46b64dcfa_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第七条（节选）　鼓励社会各界按照市政设施发展规划，投资市政设施建设，投资者的合法权益受法律保护。
政策表述与事项
-/
def check_4af20b95db40_7 : Rule := ⟨"", [.encourage], .none, "社会各界按照市政设施发展规划，投资市政设施建设，投资者的合法权益受法律保护"⟩
theorem rule_4af20b95db40_7 (e : Evidence) (cs : List Claim) :
    review check_4af20b95db40_7 e cs = .matchesText ↔ applies check_4af20b95db40_7 e cs :=
  matches_iff check_4af20b95db40_7 e cs
example : tests check_4af20b95db40_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第十六条（节选）　鼓励有条件的村民委托具有工程设计资质的单位或者有工程建设执业资格的人员进行设计后施工，并且达到抗震设防要求及抗震技术标准。
政策表述与资格
-/
def check_d8e6ea65a6e3_16 : Rule := ⟨"", [.encourage], .qualification "有条件的", "村民委托具有工程设计资质的单位或者有工程建设执业资格的人员进行设计后施工，并且达到抗震设防要求及抗震技术标准"⟩
theorem rule_d8e6ea65a6e3_16 (e : Evidence) (cs : List Claim) :
    review check_d8e6ea65a6e3_16 e cs = .matchesText ↔ applies check_d8e6ea65a6e3_16 e cs :=
  matches_iff check_d8e6ea65a6e3_16 e cs
example : tests check_d8e6ea65a6e3_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文节选
第六条（节选）　本市倡导培育和发展具有地方特色的志愿服务文化。
政策表述与事项
-/
def check_ef55b5288561_6 : Rule := ⟨"本市", [.advocate], .none, "培育和发展具有地方特色的志愿服务文化"⟩
theorem rule_ef55b5288561_6 (e : Evidence) (cs : List Claim) :
    review check_ef55b5288561_6 e cs = .matchesText ↔ applies check_ef55b5288561_6 e cs :=
  matches_iff check_ef55b5288561_6 e cs
example : tests check_ef55b5288561_6 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第十条（节选）　倡导全社会践行文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法的社会公德，爱岗敬业、诚实守信、办事公道、热情服务、奉献社会的职业道德，尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助的家庭美德，爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律的个人品德。
政策表述与事项
-/
def check_25bb6aea62f4_10 : Rule := ⟨"", [.advocate], .none, "全社会践行文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法的社会公德，爱岗敬业、诚实守信、办事公道、热情服务、奉献社会的职业道德，尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助的家庭美德，爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律的个人品德"⟩
theorem rule_25bb6aea62f4_10 (e : Evidence) (cs : List Claim) :
    review check_25bb6aea62f4_10 e cs = .matchesText ↔ applies check_25bb6aea62f4_10 e cs :=
  matches_iff check_25bb6aea62f4_10 e cs
example : tests check_25bb6aea62f4_10 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第十七条（节选）　鼓励高校、科研单位等开展文明城市建设理论与实践研究，为文明城市建设工作提供决策咨询。
政策表述与事项
-/
def check_25bb6aea62f4_17 : Rule := ⟨"", [.encourage], .none, "高校、科研单位等开展文明城市建设理论与实践研究，为文明城市建设工作提供决策咨询"⟩
theorem rule_25bb6aea62f4_17 (e : Evidence) (cs : List Claim) :
    review check_25bb6aea62f4_17 e cs = .matchesText ↔ applies check_25bb6aea62f4_17 e cs :=
  matches_iff check_25bb6aea62f4_17 e cs
example : tests check_25bb6aea62f4_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文节选
第七条（节选）　鼓励和支持企业、高等院校、科研机构、行业协会、产业联盟、基金会、新型智库等组织和个人参与数字经济发展活动，形成全社会共同促进数字经济发展的良好环境。
政策表述与事项
-/
def check_db32acbd181b_7 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构、行业协会、产业联盟、基金会、新型智库等组织和个人参与数字经济发展活动，形成全社会共同促进数字经济发展的良好环境"⟩
theorem rule_db32acbd181b_7 (e : Evidence) (cs : List Claim) :
    review check_db32acbd181b_7 e cs = .matchesText ↔ applies check_db32acbd181b_7 e cs :=
  matches_iff check_db32acbd181b_7 e cs
example : tests check_db32acbd181b_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文节选
第十七条（节选）　引导各类市场主体融合开发数据产品和服务，推动数据资源融通发展。
政策表述与事项
-/
def check_db32acbd181b_17 : Rule := ⟨"", [.guide], .none, "各类市场主体融合开发数据产品和服务，推动数据资源融通发展"⟩
theorem rule_db32acbd181b_17 (e : Evidence) (cs : List Claim) :
    review check_db32acbd181b_17 e cs = .matchesText ↔ applies check_db32acbd181b_17 e cs :=
  matches_iff check_db32acbd181b_17 e cs
example : tests check_db32acbd181b_17 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文节选
第十八条（节选）　支持市场主体探索数据资产定价机制，形成数据资产目录；
政策表述与事项
-/
def check_db32acbd181b_18 : Rule := ⟨"", [.support], .none, "市场主体探索数据资产定价机制，形成数据资产目录"⟩
theorem rule_db32acbd181b_18 (e : Evidence) (cs : List Claim) :
    review check_db32acbd181b_18 e cs = .matchesText ↔ applies check_db32acbd181b_18 e cs :=
  matches_iff check_db32acbd181b_18 e cs
example : tests check_db32acbd181b_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第十三条（节选）　鼓励经营性公墓建设占地面积小于国家规定标准或者地面不建墓基、地下不建硬质墓穴，墓碑小型化、微型化的节地生态型墓位。
政策表述与事项
-/
def check_db227fe0cec8_13 : Rule := ⟨"", [.encourage], .none, "经营性公墓建设占地面积小于国家规定标准或者地面不建墓基、地下不建硬质墓穴，墓碑小型化、微型化的节地生态型墓位"⟩
theorem rule_db227fe0cec8_13 (e : Evidence) (cs : List Claim) :
    review check_db227fe0cec8_13 e cs = .matchesText ↔ applies check_db227fe0cec8_13 e cs :=
  matches_iff check_db227fe0cec8_13 e cs
example : tests check_db227fe0cec8_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第十一条（节选）　鼓励和引导社会资金参与可再生能源建筑应用、民用建筑节能示范项目和既有民用建筑节能改造。
政策表述与事项
-/
def check_83ead596ad44_11 : Rule := ⟨"", [.encourage, .guide], .none, "社会资金参与可再生能源建筑应用、民用建筑节能示范项目和既有民用建筑节能改造"⟩
theorem rule_83ead596ad44_11 (e : Evidence) (cs : List Claim) :
    review check_83ead596ad44_11 e cs = .matchesText ↔ applies check_83ead596ad44_11 e cs :=
  matches_iff check_83ead596ad44_11 e cs
example : tests check_83ead596ad44_11 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第六条（节选）　鼓励多渠道投资建设水库，实行谁投资、谁经营、谁受益。
政策表述与事项
-/
def check_b13b2f2ff1ec_6 : Rule := ⟨"", [.encourage], .none, "多渠道投资建设水库，实行谁投资、谁经营、谁受益"⟩
theorem rule_b13b2f2ff1ec_6 (e : Evidence) (cs : List Claim) :
    review check_b13b2f2ff1ec_6 e cs = .matchesText ↔ applies check_b13b2f2ff1ec_6 e cs :=
  matches_iff check_b13b2f2ff1ec_6 e cs
example : tests check_b13b2f2ff1ec_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第十三条（节选）　鼓励、支持合理利用水库的水利资源、设施设备和技术等优势，采取多种所有制经济形式，有规划地开展综合经营。
政策表述与事项
-/
def check_b13b2f2ff1ec_13 : Rule := ⟨"", [.encourage, .support], .none, "合理利用水库的水利资源、设施设备和技术等优势，采取多种所有制经济形式，有规划地开展综合经营"⟩
theorem rule_b13b2f2ff1ec_13 (e : Evidence) (cs : List Claim) :
    review check_b13b2f2ff1ec_13 e cs = .matchesText ↔ applies check_b13b2f2ff1ec_13 e cs :=
  matches_iff check_b13b2f2ff1ec_13 e cs
example : tests check_b13b2f2ff1ec_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第三十五条（节选）　鼓励和支持驻社区单位、社区居民开展邻里互助等自助活动，对社区老幼病残等困难群体提供救助。
政策表述与事项
-/
def check_9eca3a134421_35 : Rule := ⟨"", [.encourage, .support], .none, "驻社区单位、社区居民开展邻里互助等自助活动，对社区老幼病残等困难群体提供救助"⟩
theorem rule_9eca3a134421_35 (e : Evidence) (cs : List Claim) :
    review check_9eca3a134421_35 e cs = .matchesText ↔ applies check_9eca3a134421_35 e cs :=
  matches_iff check_9eca3a134421_35 e cs
example : tests check_9eca3a134421_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第四十四条（节选）　鼓励社区戒毒康复人员自谋职业、自主创业，扶持其融入社会。
政策表述与事项
-/
def check_454554ce01c4_44 : Rule := ⟨"", [.encourage], .none, "社区戒毒康复人员自谋职业、自主创业，扶持其融入社会"⟩
theorem rule_454554ce01c4_44 (e : Evidence) (cs : List Claim) :
    review check_454554ce01c4_44 e cs = .matchesText ↔ applies check_454554ce01c4_44 e cs :=
  matches_iff check_454554ce01c4_44 e cs
example : tests check_454554ce01c4_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第四十五条（节选）　鼓励、支持职业学校、职业技能培训机构自行开展或者与人力资源社会保障主管部门、乡（镇）人民政府、街道办事处合作，对社区戒毒康复人员进行职业技能培训。
政策表述与事项
-/
def check_454554ce01c4_45 : Rule := ⟨"", [.encourage, .support], .none, "职业学校、职业技能培训机构自行开展或者与人力资源社会保障主管部门、乡（镇）人民政府、街道办事处合作，对社区戒毒康复人员进行职业技能培训"⟩
theorem rule_454554ce01c4_45 (e : Evidence) (cs : List Claim) :
    review check_454554ce01c4_45 e cs = .matchesText ↔ applies check_454554ce01c4_45 e cs :=
  matches_iff check_454554ce01c4_45 e cs
example : tests check_454554ce01c4_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第二十三条（节选）　鼓励境内外社会组织和个人设立科普基金，用于资助科普事业。
政策表述与事项
-/
def check_c61c8de13d92_23 : Rule := ⟨"", [.encourage], .none, "境内外社会组织和个人设立科普基金，用于资助科普事业"⟩
theorem rule_c61c8de13d92_23 (e : Evidence) (cs : List Claim) :
    review check_c61c8de13d92_23 e cs = .matchesText ↔ applies check_c61c8de13d92_23 e cs :=
  matches_iff check_c61c8de13d92_23 e cs
example : tests check_c61c8de13d92_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第十五条（节选）　鼓励、支持企业牵头组建创新联合体，与科研机构、高等学校建立联合研究开发机构、技术转移机构、产业技术创新联盟等，推进共性关键技术研究以及产业化，提升产业核心竞争力。
政策表述与事项
-/
def check_8cbb6ac70293_15 : Rule := ⟨"", [.encourage, .support], .none, "企业牵头组建创新联合体，与科研机构、高等学校建立联合研究开发机构、技术转移机构、产业技术创新联盟等，推进共性关键技术研究以及产业化，提升产业核心竞争力"⟩
theorem rule_8cbb6ac70293_15 (e : Evidence) (cs : List Claim) :
    review check_8cbb6ac70293_15 e cs = .matchesText ↔ applies check_8cbb6ac70293_15 e cs :=
  matches_iff check_8cbb6ac70293_15 e cs
example : tests check_8cbb6ac70293_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第二十二条（节选）　鼓励科研机构、高等学校设置一定比例的创新型岗位、流动岗位，吸引具有创新实践经验的企业家、科技人才兼职。
政策表述与事项
-/
def check_8cbb6ac70293_22 : Rule := ⟨"", [.encourage], .none, "科研机构、高等学校设置一定比例的创新型岗位、流动岗位，吸引具有创新实践经验的企业家、科技人才兼职"⟩
theorem rule_8cbb6ac70293_22 (e : Evidence) (cs : List Claim) :
    review check_8cbb6ac70293_22 e cs = .matchesText ↔ applies check_8cbb6ac70293_22 e cs :=
  matches_iff check_8cbb6ac70293_22 e cs
example : tests check_8cbb6ac70293_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第二十三条（节选）　鼓励、支持高等学校围绕本市科技创新开展学科建设和人才培养，并围绕本市重点产业设立产业学院和开设相关专业。
政策表述与事项
-/
def check_8cbb6ac70293_23 : Rule := ⟨"", [.encourage, .support], .none, "高等学校围绕本市科技创新开展学科建设和人才培养，并围绕本市重点产业设立产业学院和开设相关专业"⟩
theorem rule_8cbb6ac70293_23 (e : Evidence) (cs : List Claim) :
    review check_8cbb6ac70293_23 e cs = .matchesText ↔ applies check_8cbb6ac70293_23 e cs :=
  matches_iff check_8cbb6ac70293_23 e cs
example : tests check_8cbb6ac70293_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第四十条（节选）　鼓励商业银行建立聚焦科技企业信贷服务的风险控制和激励考核机制，创新科技金融产品，开展信用贷款和知识产权、股权、应收账款质押贷款等融资业务。
政策表述与事项
-/
def check_8cbb6ac70293_40 : Rule := ⟨"", [.encourage], .none, "商业银行建立聚焦科技企业信贷服务的风险控制和激励考核机制，创新科技金融产品，开展信用贷款和知识产权、股权、应收账款质押贷款等融资业务"⟩
theorem rule_8cbb6ac70293_40 (e : Evidence) (cs : List Claim) :
    review check_8cbb6ac70293_40 e cs = .matchesText ↔ applies check_8cbb6ac70293_40 e cs :=
  matches_iff check_8cbb6ac70293_40 e cs
example : tests check_8cbb6ac70293_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第四十一条（节选）　鼓励保险机构依法为科技企业开展科技保险业务，创新保险产品和服务，在产品研发、生产、销售各环节以及数据安全、知识产权保护、首台（套）重大技术装备等方面提供保险服务，建立科技企业保险理赔快速通道。
政策表述与事项
-/
def check_8cbb6ac70293_41 : Rule := ⟨"", [.encourage], .none, "保险机构依法为科技企业开展科技保险业务，创新保险产品和服务，在产品研发、生产、销售各环节以及数据安全、知识产权保护、首台（套）重大技术装备等方面提供保险服务，建立科技企业保险理赔快速通道"⟩
theorem rule_8cbb6ac70293_41 (e : Evidence) (cs : List Claim) :
    review check_8cbb6ac70293_41 e cs = .matchesText ↔ applies check_8cbb6ac70293_41 e cs :=
  matches_iff check_8cbb6ac70293_41 e cs
example : tests check_8cbb6ac70293_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第三十五条（节选）　鼓励、支持辖区居民、企事业单位和其他社会组织开展邻里互助等活动，为辖区困难群体提供救助。
政策表述与事项
-/
def check_84d00649208b_35 : Rule := ⟨"", [.encourage, .support], .none, "辖区居民、企事业单位和其他社会组织开展邻里互助等活动，为辖区困难群体提供救助"⟩
theorem rule_84d00649208b_35 (e : Evidence) (cs : List Claim) :
    review check_84d00649208b_35 e cs = .matchesText ↔ applies check_84d00649208b_35 e cs :=
  matches_iff check_84d00649208b_35 e cs
example : tests check_84d00649208b_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第八条（节选）　鼓励单位和个人参与道路交通文明行为促进工作，对道路交通安全工作提出建议,劝阻、投诉举报道路交通违法行为。
政策表述与事项
-/
def check_ff29260a9f8b_8 : Rule := ⟨"", [.encourage], .none, "单位和个人参与道路交通文明行为促进工作，对道路交通安全工作提出建议,劝阻、投诉举报道路交通违法行为"⟩
theorem rule_ff29260a9f8b_8 (e : Evidence) (cs : List Claim) :
    review check_ff29260a9f8b_8 e cs = .matchesText ↔ applies check_ff29260a9f8b_8 e cs :=
  matches_iff check_ff29260a9f8b_8 e cs
example : tests check_ff29260a9f8b_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第十九条（节选）　鼓励自然人、法人和非法人组织通过捐赠、资助、提供技术或者志愿服务等方式，参与青岩古镇的保护。
政策表述与事项
-/
def check_d95d3177fdf7_19 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织通过捐赠、资助、提供技术或者志愿服务等方式，参与青岩古镇的保护"⟩
theorem rule_d95d3177fdf7_19 (e : Evidence) (cs : List Claim) :
    review check_d95d3177fdf7_19 e cs = .matchesText ↔ applies check_d95d3177fdf7_19 e cs :=
  matches_iff check_d95d3177fdf7_19 e cs
example : tests check_d95d3177fdf7_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第六条（节选）　鼓励境内外企业、其他经济组织和个人在综保区投资、兴办企业或者设立机构，依法经营，其资产、收益以及其他合法权益依法受保护。
政策表述与事项
-/
def check_61a23c41406f_6 : Rule := ⟨"", [.encourage], .none, "境内外企业、其他经济组织和个人在综保区投资、兴办企业或者设立机构，依法经营，其资产、收益以及其他合法权益依法受保护"⟩
theorem rule_61a23c41406f_6 (e : Evidence) (cs : List Claim) :
    review check_61a23c41406f_6 e cs = .matchesText ↔ applies check_61a23c41406f_6 e cs :=
  matches_iff check_61a23c41406f_6 e cs
example : tests check_61a23c41406f_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第六条（节选）　鼓励和支持高新区改革、创新人事管理制度，建立多种形式的用人机制和分配激励机制。
政策表述与事项
-/
def check_fbb5fd33cf3d_6 : Rule := ⟨"", [.encourage, .support], .none, "高新区改革、创新人事管理制度，建立多种形式的用人机制和分配激励机制"⟩
theorem rule_fbb5fd33cf3d_6 (e : Evidence) (cs : List Claim) :
    review check_fbb5fd33cf3d_6 e cs = .matchesText ↔ applies check_fbb5fd33cf3d_6 e cs :=
  matches_iff check_fbb5fd33cf3d_6 e cs
example : tests check_fbb5fd33cf3d_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第十一条（节选）　鼓励和支持企业、其他组织和个人，在高新区投资兴办高新技术企业，设立研究开发机构或者地区总部。
政策表述与事项
-/
def check_fbb5fd33cf3d_11 : Rule := ⟨"", [.encourage, .support], .none, "企业、其他组织和个人，在高新区投资兴办高新技术企业，设立研究开发机构或者地区总部"⟩
theorem rule_fbb5fd33cf3d_11 (e : Evidence) (cs : List Claim) :
    review check_fbb5fd33cf3d_11 e cs = .matchesText ↔ applies check_fbb5fd33cf3d_11 e cs :=
  matches_iff check_fbb5fd33cf3d_11 e cs
example : tests check_fbb5fd33cf3d_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第十四条（节选）　鼓励和支持企业、高等院校、科研机构以及个人在高新区从事技术创新项目的研究、开发，进行专利申请、商标注册、软件著作权登记。
政策表述与事项
-/
def check_fbb5fd33cf3d_14 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构以及个人在高新区从事技术创新项目的研究、开发，进行专利申请、商标注册、软件著作权登记"⟩
theorem rule_fbb5fd33cf3d_14 (e : Evidence) (cs : List Claim) :
    review check_fbb5fd33cf3d_14 e cs = .matchesText ↔ applies check_fbb5fd33cf3d_14 e cs :=
  matches_iff check_fbb5fd33cf3d_14 e cs
example : tests check_fbb5fd33cf3d_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
