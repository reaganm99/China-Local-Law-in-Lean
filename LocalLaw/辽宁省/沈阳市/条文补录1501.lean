import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第六条（节选）　鼓励单位和个人以捐赠、资助、提供技术服务或者提出建议等方式参与历史文化名城的保护工作。
鼓励事项
-/
def check_cdd50cb917f6_6 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、资助、提供技术服务或者提出建议等方式参与历史文化名城的保护工作"⟩
theorem rule_cdd50cb917f6_6 (e : Evidence) (c : Claim) :
    review check_cdd50cb917f6_6 e c = .matchesText ↔ applies check_cdd50cb917f6_6 e c :=
  matches_iff check_cdd50cb917f6_6 e c
example : tests check_cdd50cb917f6_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第三十条（节选）　支持教育、研究机构培养专业人才以及名老艺人传徒授艺。
支持事项
-/
def check_cdd50cb917f6_30 : Rule := ⟨.support, "", none, "教育、研究机构培养专业人才以及名老艺人传徒授艺"⟩
theorem rule_cdd50cb917f6_30 (e : Evidence) (c : Claim) :
    review check_cdd50cb917f6_30 e c = .matchesText ↔ applies check_cdd50cb917f6_30 e c :=
  matches_iff check_cdd50cb917f6_30 e c
example : tests check_cdd50cb917f6_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第八条（节选）　鼓励在法治框架内积极探索原创性、差异化的优化营商环境具体措施；
鼓励事项
-/
def check_1374f146715e_8 : Rule := ⟨.encourage, "", none, "在法治框架内积极探索原创性、差异化的优化营商环境具体措施"⟩
theorem rule_1374f146715e_8 (e : Evidence) (c : Claim) :
    review check_1374f146715e_8 e c = .matchesText ↔ applies check_1374f146715e_8 e c :=
  matches_iff check_1374f146715e_8 e c
example : tests check_1374f146715e_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第二十二条（节选）　鼓励和支持开展文化、艺术、体育等人文领域的国际交流与合作。
鼓励与支持事项
-/
def check_1374f146715e_22 : Rule := ⟨.both, "", none, "开展文化、艺术、体育等人文领域的国际交流与合作"⟩
theorem rule_1374f146715e_22 (e : Evidence) (c : Claim) :
    review check_1374f146715e_22 e c = .matchesText ↔ applies check_1374f146715e_22 e c :=
  matches_iff check_1374f146715e_22 e c
example : tests check_1374f146715e_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第十三条（节选）　鼓励小额贷款公司、金融租赁公司等机构依法为中小企业提供融资服务。
鼓励事项
-/
def check_47043b4c55d2_13 : Rule := ⟨.encourage, "", none, "小额贷款公司、金融租赁公司等机构依法为中小企业提供融资服务"⟩
theorem rule_47043b4c55d2_13 (e : Evidence) (c : Claim) :
    review check_47043b4c55d2_13 e c = .matchesText ↔ applies check_47043b4c55d2_13 e c :=
  matches_iff check_47043b4c55d2_13 e c
example : tests check_47043b4c55d2_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第十五条（节选）　鼓励有条件的中小企业上市融资。
鼓励事项
-/
def check_47043b4c55d2_15 : Rule := ⟨.encourage, "", some "有条件的", "中小企业上市融资"⟩
theorem rule_47043b4c55d2_15 (e : Evidence) (c : Claim) :
    review check_47043b4c55d2_15 e c = .matchesText ↔ applies check_47043b4c55d2_15 e c :=
  matches_iff check_47043b4c55d2_15 e c
example : tests check_47043b4c55d2_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第十六条（节选）　鼓励个人、法人及其他组织提供社会资金与创业项目的合作平台服务。
鼓励事项
-/
def check_47043b4c55d2_16 : Rule := ⟨.encourage, "", none, "个人、法人及其他组织提供社会资金与创业项目的合作平台服务"⟩
theorem rule_47043b4c55d2_16 (e : Evidence) (c : Claim) :
    review check_47043b4c55d2_16 e c = .matchesText ↔ applies check_47043b4c55d2_16 e c :=
  matches_iff check_47043b4c55d2_16 e c
example : tests check_47043b4c55d2_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第二十一条（节选）　鼓励社会组织投资建设创业基地。
鼓励事项
-/
def check_47043b4c55d2_21 : Rule := ⟨.encourage, "", none, "社会组织投资建设创业基地"⟩
theorem rule_47043b4c55d2_21 (e : Evidence) (c : Claim) :
    review check_47043b4c55d2_21 e c = .matchesText ↔ applies check_47043b4c55d2_21 e c :=
  matches_iff check_47043b4c55d2_21 e c
example : tests check_47043b4c55d2_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第二十五条（节选）　鼓励和支持中小企业与高等院校、科研院所、职业学校和各类培训中介机构建立定向、订单式人才培养计划。
鼓励与支持事项
-/
def check_47043b4c55d2_25 : Rule := ⟨.both, "", none, "中小企业与高等院校、科研院所、职业学校和各类培训中介机构建立定向、订单式人才培养计划"⟩
theorem rule_47043b4c55d2_25 (e : Evidence) (c : Claim) :
    review check_47043b4c55d2_25 e c = .matchesText ↔ applies check_47043b4c55d2_25 e c :=
  matches_iff check_47043b4c55d2_25 e c
example : tests check_47043b4c55d2_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第二十六条（节选）　鼓励建立为中小企业服务的技术研发机构和产业技术联盟。
鼓励事项
-/
def check_47043b4c55d2_26 : Rule := ⟨.encourage, "", none, "建立为中小企业服务的技术研发机构和产业技术联盟"⟩
theorem rule_47043b4c55d2_26 (e : Evidence) (c : Claim) :
    review check_47043b4c55d2_26 e c = .matchesText ↔ applies check_47043b4c55d2_26 e c :=
  matches_iff check_47043b4c55d2_26 e c
example : tests check_47043b4c55d2_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第二十七条（节选）　支持中小企业与大企业建立稳定的经济技术协作关系。
支持事项
-/
def check_47043b4c55d2_27 : Rule := ⟨.support, "", none, "中小企业与大企业建立稳定的经济技术协作关系"⟩
theorem rule_47043b4c55d2_27 (e : Evidence) (c : Claim) :
    review check_47043b4c55d2_27 e c = .matchesText ↔ applies check_47043b4c55d2_27 e c :=
  matches_iff check_47043b4c55d2_27 e c
example : tests check_47043b4c55d2_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第三十五条（节选）　鼓励个人、法人和其他组织兴办为中小企业提供社会化服务的中介机构。
鼓励事项
-/
def check_47043b4c55d2_35 : Rule := ⟨.encourage, "", none, "个人、法人和其他组织兴办为中小企业提供社会化服务的中介机构"⟩
theorem rule_47043b4c55d2_35 (e : Evidence) (c : Claim) :
    review check_47043b4c55d2_35 e c = .matchesText ↔ applies check_47043b4c55d2_35 e c :=
  matches_iff check_47043b4c55d2_35 e c
example : tests check_47043b4c55d2_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第七条（节选）　鼓励企业、事业单位、社会团体和个人投资兴建或者捐赠公共体育设施。
鼓励事项
-/
def check_e2642e249346_7 : Rule := ⟨.encourage, "", none, "企业、事业单位、社会团体和个人投资兴建或者捐赠公共体育设施"⟩
theorem rule_e2642e249346_7 (e : Evidence) (c : Claim) :
    review check_e2642e249346_7 e c = .matchesText ↔ applies check_e2642e249346_7 e c :=
  matches_iff check_e2642e249346_7 e c
example : tests check_e2642e249346_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第二十四条（节选）　鼓励单位和个人投资建设技术含量高、工艺先进的再生资源利用项目。
鼓励事项
-/
def check_66861cdfde92_24 : Rule := ⟨.encourage, "", none, "单位和个人投资建设技术含量高、工艺先进的再生资源利用项目"⟩
theorem rule_66861cdfde92_24 (e : Evidence) (c : Claim) :
    review check_66861cdfde92_24 e c = .matchesText ↔ applies check_66861cdfde92_24 e c :=
  matches_iff check_66861cdfde92_24 e c
example : tests check_66861cdfde92_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第六条（节选）　鼓励社会资金参与公共汽车客运设施的建设、维护和运营。
鼓励事项
-/
def check_d2495461dbe2_6 : Rule := ⟨.encourage, "", none, "社会资金参与公共汽车客运设施的建设、维护和运营"⟩
theorem rule_d2495461dbe2_6 (e : Evidence) (c : Claim) :
    review check_d2495461dbe2_6 e c = .matchesText ↔ applies check_d2495461dbe2_6 e c :=
  matches_iff check_d2495461dbe2_6 e c
example : tests check_d2495461dbe2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第七条（节选）　鼓励和支持在公共汽车客运行业应用智能化等先进的科学技术及管理方法；
鼓励与支持事项
-/
def check_d2495461dbe2_7 : Rule := ⟨.both, "", none, "在公共汽车客运行业应用智能化等先进的科学技术及管理方法"⟩
theorem rule_d2495461dbe2_7 (e : Evidence) (c : Claim) :
    review check_d2495461dbe2_7 e c = .matchesText ↔ applies check_d2495461dbe2_7 e c :=
  matches_iff check_d2495461dbe2_7 e c
example : tests check_d2495461dbe2_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第八条（节选）　鼓励社会资本依法参与城市地下空间开发利用。
鼓励事项
-/
def check_bb6f50f8b131_8 : Rule := ⟨.encourage, "", none, "社会资本依法参与城市地下空间开发利用"⟩
theorem rule_bb6f50f8b131_8 (e : Evidence) (c : Claim) :
    review check_bb6f50f8b131_8 e c = .matchesText ↔ applies check_bb6f50f8b131_8 e c :=
  matches_iff check_bb6f50f8b131_8 e c
example : tests check_bb6f50f8b131_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第十五条（节选）　鼓励城市地下空间整体连片开发建设。
鼓励事项
-/
def check_bb6f50f8b131_15 : Rule := ⟨.encourage, "", none, "城市地下空间整体连片开发建设"⟩
theorem rule_bb6f50f8b131_15 (e : Evidence) (c : Claim) :
    review check_bb6f50f8b131_15 e c = .matchesText ↔ applies check_bb6f50f8b131_15 e c :=
  matches_iff check_bb6f50f8b131_15 e c
example : tests check_bb6f50f8b131_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第十一条（节选）　鼓励建设停车楼、地下停车场、机械式立体停车库等集约化停车场。
鼓励事项
-/
def check_2429ea763ce3_11 : Rule := ⟨.encourage, "", none, "建设停车楼、地下停车场、机械式立体停车库等集约化停车场"⟩
theorem rule_2429ea763ce3_11 (e : Evidence) (c : Claim) :
    review check_2429ea763ce3_11 e c = .matchesText ↔ applies check_2429ea763ce3_11 e c :=
  matches_iff check_2429ea763ce3_11 e c
example : tests check_2429ea763ce3_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第二十二条（节选）　鼓励各类配建停车场委托停车企业进行专业化管理。
鼓励事项
-/
def check_2429ea763ce3_22 : Rule := ⟨.encourage, "", none, "各类配建停车场委托停车企业进行专业化管理"⟩
theorem rule_2429ea763ce3_22 (e : Evidence) (c : Claim) :
    review check_2429ea763ce3_22 e c = .matchesText ↔ applies check_2429ea763ce3_22 e c :=
  matches_iff check_2429ea763ce3_22 e c
example : tests check_2429ea763ce3_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第七条（节选）　鼓励社会组织以及市场主体、新社会阶层、社会工作者和志愿者等社会力量参与城市社区建设。
鼓励事项
-/
def check_d4a0d6f40023_7 : Rule := ⟨.encourage, "", none, "社会组织以及市场主体、新社会阶层、社会工作者和志愿者等社会力量参与城市社区建设"⟩
theorem rule_d4a0d6f40023_7 (e : Evidence) (c : Claim) :
    review check_d4a0d6f40023_7 e c = .matchesText ↔ applies check_d4a0d6f40023_7 e c :=
  matches_iff check_d4a0d6f40023_7 e c
example : tests check_d4a0d6f40023_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第二十四条（节选）　鼓励物业服务企业参与城市社区治理活动。
鼓励事项
-/
def check_d4a0d6f40023_24 : Rule := ⟨.encourage, "", none, "物业服务企业参与城市社区治理活动"⟩
theorem rule_d4a0d6f40023_24 (e : Evidence) (c : Claim) :
    review check_d4a0d6f40023_24 e c = .matchesText ↔ applies check_d4a0d6f40023_24 e c :=
  matches_iff check_d4a0d6f40023_24 e c
example : tests check_d4a0d6f40023_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第三十三条（节选）　鼓励机关、企业事业单位、社会团体等驻城市社区单位与城市社区开展区域性共建活动。
鼓励事项
-/
def check_d4a0d6f40023_33 : Rule := ⟨.encourage, "", none, "机关、企业事业单位、社会团体等驻城市社区单位与城市社区开展区域性共建活动"⟩
theorem rule_d4a0d6f40023_33 (e : Evidence) (c : Claim) :
    review check_d4a0d6f40023_33 e c = .matchesText ↔ applies check_d4a0d6f40023_33 e c :=
  matches_iff check_d4a0d6f40023_33 e c
example : tests check_d4a0d6f40023_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第十条（节选）　鼓励建立和发展居家养老服务行业协会。
鼓励事项
-/
def check_cc39fc899056_10 : Rule := ⟨.encourage, "", none, "建立和发展居家养老服务行业协会"⟩
theorem rule_cc39fc899056_10 (e : Evidence) (c : Claim) :
    review check_cc39fc899056_10 e c = .matchesText ↔ applies check_cc39fc899056_10 e c :=
  matches_iff check_cc39fc899056_10 e c
example : tests check_cc39fc899056_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第十六条（节选）　鼓励和支持符合条件的住宅加装电梯。
鼓励与支持事项
-/
def check_cc39fc899056_16 : Rule := ⟨.both, "", some "符合条件的", "住宅加装电梯"⟩
theorem rule_cc39fc899056_16 (e : Evidence) (c : Claim) :
    review check_cc39fc899056_16 e c = .matchesText ↔ applies check_cc39fc899056_16 e c :=
  matches_iff check_cc39fc899056_16 e c
example : tests check_cc39fc899056_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第十八条（节选）　鼓励发展农村幸福院、养老大院等互助式农村养老服务模式。
鼓励事项
-/
def check_cc39fc899056_18 : Rule := ⟨.encourage, "", none, "发展农村幸福院、养老大院等互助式农村养老服务模式"⟩
theorem rule_cc39fc899056_18 (e : Evidence) (c : Claim) :
    review check_cc39fc899056_18 e c = .matchesText ↔ applies check_cc39fc899056_18 e c :=
  matches_iff check_cc39fc899056_18 e c
example : tests check_cc39fc899056_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第十一条（节选）　鼓励建筑工程采用工程总承包方式组织工程建设。
鼓励事项
-/
def check_8c80b917b285_11 : Rule := ⟨.encourage, "", none, "建筑工程采用工程总承包方式组织工程建设"⟩
theorem rule_8c80b917b285_11 (e : Evidence) (c : Claim) :
    review check_8c80b917b285_11 e c = .matchesText ↔ applies check_8c80b917b285_11 e c :=
  matches_iff check_8c80b917b285_11 e c
example : tests check_8c80b917b285_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第二十七条（节选）　鼓励志愿者利用自己的专业知识和技能在教育、科技、文化旅游、体育、医疗、法律、心理、环境保护、应急救援等领域提供专业志愿服务。
鼓励事项
-/
def check_f4a13763b3db_27 : Rule := ⟨.encourage, "", none, "志愿者利用自己的专业知识和技能在教育、科技、文化旅游、体育、医疗、法律、心理、环境保护、应急救援等领域提供专业志愿服务"⟩
theorem rule_f4a13763b3db_27 (e : Evidence) (c : Claim) :
    review check_f4a13763b3db_27 e c = .matchesText ↔ applies check_f4a13763b3db_27 e c :=
  matches_iff check_f4a13763b3db_27 e c
example : tests check_f4a13763b3db_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第三十一条（节选）　鼓励和支持国家机关、企业事业单位、人民团体、社会组织等成立志愿服务队伍开展专业志愿服务活动；
鼓励与支持事项
-/
def check_f4a13763b3db_31 : Rule := ⟨.both, "", none, "国家机关、企业事业单位、人民团体、社会组织等成立志愿服务队伍开展专业志愿服务活动"⟩
theorem rule_f4a13763b3db_31 (e : Evidence) (c : Claim) :
    review check_f4a13763b3db_31 e c = .matchesText ↔ applies check_f4a13763b3db_31 e c :=
  matches_iff check_f4a13763b3db_31 e c
example : tests check_f4a13763b3db_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第三十六条（节选）　鼓励对志愿服务组织和志愿服务活动进行捐赠、资助。
鼓励事项
-/
def check_f4a13763b3db_36 : Rule := ⟨.encourage, "", none, "对志愿服务组织和志愿服务活动进行捐赠、资助"⟩
theorem rule_f4a13763b3db_36 (e : Evidence) (c : Claim) :
    review check_f4a13763b3db_36 e c = .matchesText ↔ applies check_f4a13763b3db_36 e c :=
  matches_iff check_f4a13763b3db_36 e c
example : tests check_f4a13763b3db_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第四十一条（节选）　鼓励商业银行、会计师事务所、律师事务所、公证机构等为志愿服务组织减免资金证明、审计、法律咨询、公证等服务费用。
鼓励事项
-/
def check_f4a13763b3db_41 : Rule := ⟨.encourage, "", none, "商业银行、会计师事务所、律师事务所、公证机构等为志愿服务组织减免资金证明、审计、法律咨询、公证等服务费用"⟩
theorem rule_f4a13763b3db_41 (e : Evidence) (c : Claim) :
    review check_f4a13763b3db_41 e c = .matchesText ↔ applies check_f4a13763b3db_41 e c :=
  matches_iff check_f4a13763b3db_41 e c
example : tests check_f4a13763b3db_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第四十四条（节选）　鼓励通信运营商、广告发布者、信息网络服务提供者免费向社会发布真实合法的志愿服务公益信息。
鼓励事项
-/
def check_f4a13763b3db_44 : Rule := ⟨.encourage, "", none, "通信运营商、广告发布者、信息网络服务提供者免费向社会发布真实合法的志愿服务公益信息"⟩
theorem rule_f4a13763b3db_44 (e : Evidence) (c : Claim) :
    review check_f4a13763b3db_44 e c = .matchesText ↔ applies check_f4a13763b3db_44 e c :=
  matches_iff check_f4a13763b3db_44 e c
example : tests check_f4a13763b3db_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第三十条（节选）　支持制造、金融、能源、农业、水利、交通、医疗、教育、建筑等重点领域关键软件研发应用。
支持事项
-/
def check_290cf068bc0e_30 : Rule := ⟨.support, "", none, "制造、金融、能源、农业、水利、交通、医疗、教育、建筑等重点领域关键软件研发应用"⟩
theorem rule_290cf068bc0e_30 (e : Evidence) (c : Claim) :
    review check_290cf068bc0e_30 e c = .matchesText ↔ applies check_290cf068bc0e_30 e c :=
  matches_iff check_290cf068bc0e_30 e c
example : tests check_290cf068bc0e_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第四条（节选）　鼓励残疾人自尊、自信、自强、自立。
鼓励事项
-/
def check_b8507bae058c_4 : Rule := ⟨.encourage, "", none, "残疾人自尊、自信、自强、自立"⟩
theorem rule_b8507bae058c_4 (e : Evidence) (c : Claim) :
    review check_b8507bae058c_4 e c = .matchesText ↔ applies check_b8507bae058c_4 e c :=
  matches_iff check_b8507bae058c_4 e c
example : tests check_b8507bae058c_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第十八条（节选）　鼓励民办就业服务机构免费为残疾人提供职业培训和岗位推荐。
鼓励事项
-/
def check_b8507bae058c_18 : Rule := ⟨.encourage, "", none, "民办就业服务机构免费为残疾人提供职业培训和岗位推荐"⟩
theorem rule_b8507bae058c_18 (e : Evidence) (c : Claim) :
    review check_b8507bae058c_18 e c = .matchesText ↔ applies check_b8507bae058c_18 e c :=
  matches_iff check_b8507bae058c_18 e c
example : tests check_b8507bae058c_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第十九条（节选）　鼓励新闻媒体刊播助残公益广告。
鼓励事项
-/
def check_b8507bae058c_19 : Rule := ⟨.encourage, "", none, "新闻媒体刊播助残公益广告"⟩
theorem rule_b8507bae058c_19 (e : Evidence) (c : Claim) :
    review check_b8507bae058c_19 e c = .matchesText ↔ applies check_b8507bae058c_19 e c :=
  matches_iff check_b8507bae058c_19 e c
example : tests check_b8507bae058c_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第二十六条（节选）　鼓励电信和广播电视服务单位对肢体、智力、精神和多重残疾人家庭给予减免互联网接入服务费、有线电视和数字电视等费用。
鼓励事项
-/
def check_b8507bae058c_26 : Rule := ⟨.encourage, "", none, "电信和广播电视服务单位对肢体、智力、精神和多重残疾人家庭给予减免互联网接入服务费、有线电视和数字电视等费用"⟩
theorem rule_b8507bae058c_26 (e : Evidence) (c : Claim) :
    review check_b8507bae058c_26 e c = .matchesText ↔ applies check_b8507bae058c_26 e c :=
  matches_iff check_b8507bae058c_26 e c
example : tests check_b8507bae058c_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第二十六条（节选）　鼓励社会资金多元化、多渠道投资既有建筑节能改造。
鼓励事项
-/
def check_55810b30d087_26 : Rule := ⟨.encourage, "", none, "社会资金多元化、多渠道投资既有建筑节能改造"⟩
theorem rule_55810b30d087_26 (e : Evidence) (c : Claim) :
    review check_55810b30d087_26 e c = .matchesText ↔ applies check_55810b30d087_26 e c :=
  matches_iff check_55810b30d087_26 e c
example : tests check_55810b30d087_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第三十九条（节选）　鼓励公益性社会组织和志愿者队伍等社会力量有序参与气象灾害防御知识宣传、应急演练、灾情收集、灾害救援等气象灾害防御活动。
鼓励事项
-/
def check_2fdd046dfc54_39 : Rule := ⟨.encourage, "", none, "公益性社会组织和志愿者队伍等社会力量有序参与气象灾害防御知识宣传、应急演练、灾情收集、灾害救援等气象灾害防御活动"⟩
theorem rule_2fdd046dfc54_39 (e : Evidence) (c : Claim) :
    review check_2fdd046dfc54_39 e c = .matchesText ↔ applies check_2fdd046dfc54_39 e c :=
  matches_iff check_2fdd046dfc54_39 e c
example : tests check_2fdd046dfc54_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第四十条（节选）　鼓励和支持保险机构开发气象指数保险等各类气象灾害保险产品。
鼓励与支持事项
-/
def check_2fdd046dfc54_40 : Rule := ⟨.both, "", none, "保险机构开发气象指数保险等各类气象灾害保险产品"⟩
theorem rule_2fdd046dfc54_40 (e : Evidence) (c : Claim) :
    review check_2fdd046dfc54_40 e c = .matchesText ↔ applies check_2fdd046dfc54_40 e c :=
  matches_iff check_2fdd046dfc54_40 e c
example : tests check_2fdd046dfc54_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第五十七条（节选）　鼓励和支持畜禽养殖场建设畜禽粪污的综合利用或者无害化处理设施。
鼓励与支持事项
-/
def check_f52b376657da_57 : Rule := ⟨.both, "", none, "畜禽养殖场建设畜禽粪污的综合利用或者无害化处理设施"⟩
theorem rule_f52b376657da_57 (e : Evidence) (c : Claim) :
    review check_f52b376657da_57 e c = .matchesText ↔ applies check_f52b376657da_57 e c :=
  matches_iff check_f52b376657da_57 e c
example : tests check_f52b376657da_57 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第三十条（节选）　鼓励居民燃气用户安装燃气泄漏报警和自动切断装置；
鼓励事项
-/
def check_0c4013472330_30 : Rule := ⟨.encourage, "", none, "居民燃气用户安装燃气泄漏报警和自动切断装置"⟩
theorem rule_0c4013472330_30 (e : Evidence) (c : Claim) :
    review check_0c4013472330_30 e c = .matchesText ↔ applies check_0c4013472330_30 e c :=
  matches_iff check_0c4013472330_30 e c
example : tests check_0c4013472330_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第十五条（节选）　鼓励净菜上市和合理包装产品。
鼓励事项
-/
def check_06c0477e609c_15 : Rule := ⟨.encourage, "", none, "净菜上市和合理包装产品"⟩
theorem rule_06c0477e609c_15 (e : Evidence) (c : Claim) :
    review check_06c0477e609c_15 e c = .matchesText ↔ applies check_06c0477e609c_15 e c :=
  matches_iff check_06c0477e609c_15 e c
example : tests check_06c0477e609c_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第八条（节选）　鼓励电梯生产、使用、维护保养单位投保电梯安全责任保险。
鼓励事项
-/
def check_14b30ad9922a_8 : Rule := ⟨.encourage, "", none, "电梯生产、使用、维护保养单位投保电梯安全责任保险"⟩
theorem rule_14b30ad9922a_8 (e : Evidence) (c : Claim) :
    review check_14b30ad9922a_8 e c = .matchesText ↔ applies check_14b30ad9922a_8 e c :=
  matches_iff check_14b30ad9922a_8 e c
example : tests check_14b30ad9922a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第十三条（节选）　鼓励在用电梯安装物联网电梯系统。
鼓励事项
-/
def check_14b30ad9922a_13 : Rule := ⟨.encourage, "", none, "在用电梯安装物联网电梯系统"⟩
theorem rule_14b30ad9922a_13 (e : Evidence) (c : Claim) :
    review check_14b30ad9922a_13 e c = .matchesText ↔ applies check_14b30ad9922a_13 e c :=
  matches_iff check_14b30ad9922a_13 e c
example : tests check_14b30ad9922a_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第七条（节选）　鼓励和支持广播、电视、报刊、网络等媒体通过多种形式开展知识产权公益宣传。
鼓励与支持事项
-/
def check_e39de1ad2ede_7 : Rule := ⟨.both, "", none, "广播、电视、报刊、网络等媒体通过多种形式开展知识产权公益宣传"⟩
theorem rule_e39de1ad2ede_7 (e : Evidence) (c : Claim) :
    review check_e39de1ad2ede_7 e c = .matchesText ↔ applies check_e39de1ad2ede_7 e c :=
  matches_iff check_e39de1ad2ede_7 e c
example : tests check_e39de1ad2ede_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第十九条（节选）　鼓励人民调解组织、行业协会以及其他社会组织建立知识产权纠纷调解机制。
鼓励事项
-/
def check_e39de1ad2ede_19 : Rule := ⟨.encourage, "", none, "人民调解组织、行业协会以及其他社会组织建立知识产权纠纷调解机制"⟩
theorem rule_e39de1ad2ede_19 (e : Evidence) (c : Claim) :
    review check_e39de1ad2ede_19 e c = .matchesText ↔ applies check_e39de1ad2ede_19 e c :=
  matches_iff check_e39de1ad2ede_19 e c
example : tests check_e39de1ad2ede_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第三十一条（节选）　鼓励企业、高等院校、科研机构和社会组织依法采取转让、许可、入股、质押融资等方式运用知识产权。
鼓励事项
-/
def check_e39de1ad2ede_31 : Rule := ⟨.encourage, "", none, "企业、高等院校、科研机构和社会组织依法采取转让、许可、入股、质押融资等方式运用知识产权"⟩
theorem rule_e39de1ad2ede_31 (e : Evidence) (c : Claim) :
    review check_e39de1ad2ede_31 e c = .matchesText ↔ applies check_e39de1ad2ede_31 e c :=
  matches_iff check_e39de1ad2ede_31 e c
example : tests check_e39de1ad2ede_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第十条（节选）　鼓励高等院校、科研机构开展社会信用专业教学和理论研究。
鼓励事项
-/
def check_7964b1f8de6f_10 : Rule := ⟨.encourage, "", none, "高等院校、科研机构开展社会信用专业教学和理论研究"⟩
theorem rule_7964b1f8de6f_10 (e : Evidence) (c : Claim) :
    review check_7964b1f8de6f_10 e c = .matchesText ↔ applies check_7964b1f8de6f_10 e c :=
  matches_iff check_7964b1f8de6f_10 e c
example : tests check_7964b1f8de6f_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第三十二条（节选）　鼓励市场主体对守信主体采取优惠便利、增加交易机会等降低交易成本的措施；
鼓励事项
-/
def check_7964b1f8de6f_32 : Rule := ⟨.encourage, "", none, "市场主体对守信主体采取优惠便利、增加交易机会等降低交易成本的措施"⟩
theorem rule_7964b1f8de6f_32 (e : Evidence) (c : Claim) :
    review check_7964b1f8de6f_32 e c = .matchesText ↔ applies check_7964b1f8de6f_32 e c :=
  matches_iff check_7964b1f8de6f_32 e c
example : tests check_7964b1f8de6f_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第四十二条（节选）　鼓励有关部门和单位与社会信用服务机构在社会信用信息归集、采集、共享、大数据分析、风险预警、失信案例核查、失信行为跟踪监测等方面开展合作。
鼓励事项
-/
def check_7964b1f8de6f_42 : Rule := ⟨.encourage, "", none, "有关部门和单位与社会信用服务机构在社会信用信息归集、采集、共享、大数据分析、风险预警、失信案例核查、失信行为跟踪监测等方面开展合作"⟩
theorem rule_7964b1f8de6f_42 (e : Evidence) (c : Claim) :
    review check_7964b1f8de6f_42 e c = .matchesText ↔ applies check_7964b1f8de6f_42 e c :=
  matches_iff check_7964b1f8de6f_42 e c
example : tests check_7964b1f8de6f_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第十二条（节选）　支持科学技术研究开发机构、高等学校、企业独立或者联合建立科技创新平台。
支持事项
-/
def check_c66ead70a2b7_12 : Rule := ⟨.support, "", none, "科学技术研究开发机构、高等学校、企业独立或者联合建立科技创新平台"⟩
theorem rule_c66ead70a2b7_12 (e : Evidence) (c : Claim) :
    review check_c66ead70a2b7_12 e c = .matchesText ↔ applies check_c66ead70a2b7_12 e c :=
  matches_iff check_c66ead70a2b7_12 e c
example : tests check_c66ead70a2b7_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第十三条（节选）　支持汽车及零部件、通用机械装备、电力装备等传统产业向高端化、智能化、绿色化转型升级；
支持事项
-/
def check_c66ead70a2b7_13 : Rule := ⟨.support, "", none, "汽车及零部件、通用机械装备、电力装备等传统产业向高端化、智能化、绿色化转型升级"⟩
theorem rule_c66ead70a2b7_13 (e : Evidence) (c : Claim) :
    review check_c66ead70a2b7_13 e c = .matchesText ↔ applies check_c66ead70a2b7_13 e c :=
  matches_iff check_c66ead70a2b7_13 e c
example : tests check_c66ead70a2b7_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第二十四条（节选）　鼓励和支持企业建立研发准备金制度。
鼓励与支持事项
-/
def check_c66ead70a2b7_24 : Rule := ⟨.both, "", none, "企业建立研发准备金制度"⟩
theorem rule_c66ead70a2b7_24 (e : Evidence) (c : Claim) :
    review check_c66ead70a2b7_24 e c = .matchesText ↔ applies check_c66ead70a2b7_24 e c :=
  matches_iff check_c66ead70a2b7_24 e c
example : tests check_c66ead70a2b7_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第二十九条（节选）　支持国内外科学技术研究开发机构参与本市科学技术研究、开发和科技成果转化活动。
支持事项
-/
def check_c66ead70a2b7_29 : Rule := ⟨.support, "", none, "国内外科学技术研究开发机构参与本市科学技术研究、开发和科技成果转化活动"⟩
theorem rule_c66ead70a2b7_29 (e : Evidence) (c : Claim) :
    review check_c66ead70a2b7_29 e c = .matchesText ↔ applies check_c66ead70a2b7_29 e c :=
  matches_iff check_c66ead70a2b7_29 e c
example : tests check_c66ead70a2b7_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第五条（节选）　鼓励和支持防治职业病和保护劳动者健康的技术研究及其推广应用。
鼓励与支持事项
-/
def check_2510e7210ace_5 : Rule := ⟨.both, "", none, "防治职业病和保护劳动者健康的技术研究及其推广应用"⟩
theorem rule_2510e7210ace_5 (e : Evidence) (c : Claim) :
    review check_2510e7210ace_5 e c = .matchesText ↔ applies check_2510e7210ace_5 e c :=
  matches_iff check_2510e7210ace_5 e c
example : tests check_2510e7210ace_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第六条（节选）　鼓励和支持公民、法人和其他组织通过捐赠、资助等方式参与院前医疗急救事业。
鼓励与支持事项
-/
def check_12142d42b192_6 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过捐赠、资助等方式参与院前医疗急救事业"⟩
theorem rule_12142d42b192_6 (e : Evidence) (c : Claim) :
    review check_12142d42b192_6 e c = .matchesText ↔ applies check_12142d42b192_6 e c :=
  matches_iff check_12142d42b192_6 e c
example : tests check_12142d42b192_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第十三条（节选）　鼓励消防救援人员、公安警辅人员、保安、教师、公共交通工具的驾驶员和乘务员、导游等参加急救培训并掌握急救技能。
鼓励事项
-/
def check_12142d42b192_13 : Rule := ⟨.encourage, "", none, "消防救援人员、公安警辅人员、保安、教师、公共交通工具的驾驶员和乘务员、导游等参加急救培训并掌握急救技能"⟩
theorem rule_12142d42b192_13 (e : Evidence) (c : Claim) :
    review check_12142d42b192_13 e c = .matchesText ↔ applies check_12142d42b192_13 e c :=
  matches_iff check_12142d42b192_13 e c
example : tests check_12142d42b192_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
