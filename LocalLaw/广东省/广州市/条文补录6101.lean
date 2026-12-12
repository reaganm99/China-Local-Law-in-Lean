import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第五十条（节选）　市人民代表大会常务委员会开展执法检查时，市人民政府应当向执法检查组作法规实施情况的报告，报告包括以下主要内容：（一）法规的实施情况，包括法规规定的主要制度的落实情况、法规规定职责的履行情况、法规要求制定的具体办法或者实施细则的制定情况、法规的宣传情况等；（二）有关行政管理部门、单位及其工作人员违反法规规定被追究行政责任的情况；
列举前两项归类核对
-/
def check_d6ee9170b8fc_50 : Rule :=
  ⟨"市人民代表大会常务委员会开展执法检查时，市人民政府应当向执法检查组作法规实施情况的报告，报告包括以下主要内容", .member, "法规的实施情况，包括法规规定的主要制度的落实情况、法规规定职责的履行情况、法规要求制定的具体办法或者实施细则的制定情况、法规的宣传情况等", "有关行政管理部门、单位及其工作人员违反法规规定被追究行政责任的情况"⟩
theorem rule_d6ee9170b8fc_50 (e : Evidence) (i : Position) :
    review check_d6ee9170b8fc_50 e i = .listed ↔
    e.applies check_d6ee9170b8fc_50 i (words check_d6ee9170b8fc_50 i) = .yes ∧
    e.fact check_d6ee9170b8fc_50 i (words check_d6ee9170b8fc_50 i) = .yes :=
  positive_iff check_d6ee9170b8fc_50 e i
example : tests check_d6ee9170b8fc_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第四十一条（节选）　游人依法享有以下权利：（一）进行游览、休闲、健身、娱乐活动；（二）劝阻违反规定的游园行为；
列举前两项归类核对
-/
def check_7f49e8eb3eca_41 : Rule :=
  ⟨"游人依法享有以下权利", .member, "进行游览、休闲、健身、娱乐活动", "劝阻违反规定的游园行为"⟩
theorem rule_7f49e8eb3eca_41 (e : Evidence) (i : Position) :
    review check_7f49e8eb3eca_41 e i = .listed ↔
    e.applies check_7f49e8eb3eca_41 i (words check_7f49e8eb3eca_41 i) = .yes ∧
    e.fact check_7f49e8eb3eca_41 i (words check_7f49e8eb3eca_41 i) = .yes :=
  positive_iff check_7f49e8eb3eca_41 e i
example : tests check_7f49e8eb3eca_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第九条（节选）　本市历史文化名城的保护对象包括下列内容：（一）历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落、历史名园、特色风貌林荫路，文物、历史建筑、传统风貌建筑、革命遗存、古树名木及古树后续资源、非物质文化遗产、传统地名等法律、法规规定的保护对象；（二）历史城区、工业遗产、农业文化遗产、水务遗产、历史水系、近代铁路线遗迹、南粤古驿道、传统街巷；
列举前两项归类核对
-/
def check_f9130055c8cc_9 : Rule :=
  ⟨"本市历史文化名城的保护对象包括下列内容", .member, "历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落、历史名园、特色风貌林荫路，文物、历史建筑、传统风貌建筑、革命遗存、古树名木及古树后续资源、非物质文化遗产、传统地名等法律、法规规定的保护对象", "历史城区、工业遗产、农业文化遗产、水务遗产、历史水系、近代铁路线遗迹、南粤古驿道、传统街巷"⟩
theorem rule_f9130055c8cc_9 (e : Evidence) (i : Position) :
    review check_f9130055c8cc_9 e i = .listed ↔
    e.applies check_f9130055c8cc_9 i (words check_f9130055c8cc_9 i) = .yes ∧
    e.fact check_f9130055c8cc_9 i (words check_f9130055c8cc_9 i) = .yes :=
  positive_iff check_f9130055c8cc_9 e i
example : tests check_f9130055c8cc_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第二十一条（节选）　历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落的保护责任人应当按照保护规划和下列要求履行保护责任：（一）保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性；（二）开展日常巡查，发现危害历史文化遗产行为及时制止，依法处理或者告知相关行政管理部门；
列举前两项分别核对
-/
def check_f9130055c8cc_21 : Rule :=
  ⟨"历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落的保护责任人应当按照保护规划和下列要求履行保护责任", .must, "保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性", "开展日常巡查，发现危害历史文化遗产行为及时制止，依法处理或者告知相关行政管理部门"⟩
theorem rule_f9130055c8cc_21 (e : Evidence) (i : Position) :
    review check_f9130055c8cc_21 e i = .fulfilled ↔
    e.applies check_f9130055c8cc_21 i (words check_f9130055c8cc_21 i) = .yes ∧
    e.fact check_f9130055c8cc_21 i (words check_f9130055c8cc_21 i) = .yes :=
  positive_iff check_f9130055c8cc_21 e i
example : tests check_f9130055c8cc_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第四十八条（节选）　区人民政府应当对历史文化遗产集中的区域，在符合其历史文化价值、传统格局和历史风貌的前提下，制定产业引导政策，引导优化资源配置，具体引导措施包括：（一）扶持和培育老字号、非物质文化遗产代表项目，以及承载历史文化价值的商业、产业等；（二）培育产业集群生态，因地制宜引入高等院校、科研机构、文化艺术机构、创新型旗舰企业、大师和名人工作室等；
列举前两项归类核对
-/
def check_f9130055c8cc_48 : Rule :=
  ⟨"区人民政府应当对历史文化遗产集中的区域，在符合其历史文化价值、传统格局和历史风貌的前提下，制定产业引导政策，引导优化资源配置，具体引导措施包括", .member, "扶持和培育老字号、非物质文化遗产代表项目，以及承载历史文化价值的商业、产业等", "培育产业集群生态，因地制宜引入高等院校、科研机构、文化艺术机构、创新型旗舰企业、大师和名人工作室等"⟩
theorem rule_f9130055c8cc_48 (e : Evidence) (i : Position) :
    review check_f9130055c8cc_48 e i = .listed ↔
    e.applies check_f9130055c8cc_48 i (words check_f9130055c8cc_48 i) = .yes ∧
    e.fact check_f9130055c8cc_48 i (words check_f9130055c8cc_48 i) = .yes :=
  positive_iff check_f9130055c8cc_48 e i
example : tests check_f9130055c8cc_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第十一条（节选）　市级国土空间总体规划是国土空间保护、开发、利用、修复的总体安排，主要包括下列内容：（一）落实国家安全、区域协调发展和主体功能区等国家重大战略；（二）建立农业、生态、城镇等主体功能空间总体格局，明确用地用海布局、生态空间结构，制定空间开发保护目标与策略指引；
列举前两项归类核对
-/
def check_394abda6a156_11 : Rule :=
  ⟨"市级国土空间总体规划是国土空间保护、开发、利用、修复的总体安排，主要包括下列内容", .member, "落实国家安全、区域协调发展和主体功能区等国家重大战略", "建立农业、生态、城镇等主体功能空间总体格局，明确用地用海布局、生态空间结构，制定空间开发保护目标与策略指引"⟩
theorem rule_394abda6a156_11 (e : Evidence) (i : Position) :
    review check_394abda6a156_11 e i = .listed ↔
    e.applies check_394abda6a156_11 i (words check_394abda6a156_11 i) = .yes ∧
    e.fact check_394abda6a156_11 i (words check_394abda6a156_11 i) = .yes :=
  positive_iff check_394abda6a156_11 e i
example : tests check_394abda6a156_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第十二条（节选）　城市轨道交通沿线设立城市轨道交通控制保护区，其范围包括：（一）地下车站与隧道结构外边线外侧五十米内；（二）地面和高架车站以及线路轨道结构外边线外侧三十米内；
列举前两项归类核对
-/
def check_bd6d64d17615_12 : Rule :=
  ⟨"城市轨道交通沿线设立城市轨道交通控制保护区，其范围包括", .member, "地下车站与隧道结构外边线外侧五十米内", "地面和高架车站以及线路轨道结构外边线外侧三十米内"⟩
theorem rule_bd6d64d17615_12 (e : Evidence) (i : Position) :
    review check_bd6d64d17615_12 e i = .listed ↔
    e.applies check_bd6d64d17615_12 i (words check_bd6d64d17615_12 i) = .yes ∧
    e.fact check_bd6d64d17615_12 i (words check_bd6d64d17615_12 i) = .yes :=
  positive_iff check_bd6d64d17615_12 e i
example : tests check_bd6d64d17615_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第十六条（节选）　房地产中介服务合同一般包括下列主要内容：（一）当事人姓名或者名称和住所；（二）项目名称、内容及要求；
列举前两项归类核对
-/
def check_b8ecd6139c28_16 : Rule :=
  ⟨"房地产中介服务合同一般包括下列主要内容", .member, "当事人姓名或者名称和住所", "项目名称、内容及要求"⟩
theorem rule_b8ecd6139c28_16 (e : Evidence) (i : Position) :
    review check_b8ecd6139c28_16 e i = .listed ↔
    e.applies check_b8ecd6139c28_16 i (words check_b8ecd6139c28_16 i) = .yes ∧
    e.fact check_b8ecd6139c28_16 i (words check_b8ecd6139c28_16 i) = .yes :=
  positive_iff check_b8ecd6139c28_16 e i
example : tests check_b8ecd6139c28_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第七条（节选）　教育经费投入来源包括：（一）财政专项用于教育的拨款；（二）专项用于教育的税费；
列举前两项归类核对
-/
def check_82e2f0530a7e_7 : Rule :=
  ⟨"教育经费投入来源包括", .member, "财政专项用于教育的拨款", "专项用于教育的税费"⟩
theorem rule_82e2f0530a7e_7 (e : Evidence) (i : Position) :
    review check_82e2f0530a7e_7 e i = .listed ↔
    e.applies check_82e2f0530a7e_7 i (words check_82e2f0530a7e_7 i) = .yes ∧
    e.fact check_82e2f0530a7e_7 i (words check_82e2f0530a7e_7 i) = .yes :=
  positive_iff check_82e2f0530a7e_7 e i
example : tests check_82e2f0530a7e_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第九十四条（节选）　物业服务区域内依法属于全体业主所有的共有资金包括：（一）利用共用部位、共用设施设备经营产生的收入，在扣除合理成本之后所得收益；（二）管理规约、业主大会议事规则约定或者业主大会决定由全体业主共同分摊缴交的费用；
列举前两项归类核对
-/
def check_0297df22a88d_94 : Rule :=
  ⟨"物业服务区域内依法属于全体业主所有的共有资金包括", .member, "利用共用部位、共用设施设备经营产生的收入，在扣除合理成本之后所得收益", "管理规约、业主大会议事规则约定或者业主大会决定由全体业主共同分摊缴交的费用"⟩
theorem rule_0297df22a88d_94 (e : Evidence) (i : Position) :
    review check_0297df22a88d_94 e i = .listed ↔
    e.applies check_0297df22a88d_94 i (words check_0297df22a88d_94 i) = .yes ∧
    e.fact check_0297df22a88d_94 i (words check_0297df22a88d_94 i) = .yes :=
  positive_iff check_0297df22a88d_94 e i
example : tests check_0297df22a88d_94 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第七十一条（节选）　本条例所称绿地是指已建成的、在建的和绿化规划确定的绿地，包括：（一）公共绿地，是指向公众开放的各级综合性公园和专类公园、社区公园、带状公园、农村公园、游园、防护绿地、街旁绿地、道路和广场绿地、河涌附属绿地等；（二）单位附属绿地，是指机关、团体、部队、学校、企事业单位用地范围内的绿地；
列举前两项归类核对
-/
def check_68e198947cb1_71 : Rule :=
  ⟨"本条例所称绿地是指已建成的、在建的和绿化规划确定的绿地，包括", .member, "公共绿地，是指向公众开放的各级综合性公园和专类公园、社区公园、带状公园、农村公园、游园、防护绿地、街旁绿地、道路和广场绿地、河涌附属绿地等", "单位附属绿地，是指机关、团体、部队、学校、企事业单位用地范围内的绿地"⟩
theorem rule_68e198947cb1_71 (e : Evidence) (i : Position) :
    review check_68e198947cb1_71 e i = .listed ↔
    e.applies check_68e198947cb1_71 i (words check_68e198947cb1_71 i) = .yes ∧
    e.fact check_68e198947cb1_71 i (words check_68e198947cb1_71 i) = .yes :=
  positive_iff check_68e198947cb1_71 e i
example : tests check_68e198947cb1_71 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第十五条（节选）　审计机关应当履行下列预防职务犯罪的职责：（一）依法进行审计监督，实行主要负责人任期经济责任审计制度；（二）加强对职务犯罪易发、多发行业及领域的审计监督，并将审计结果向社会公开；
列举前两项分别核对
-/
def check_d5f65e098446_15 : Rule :=
  ⟨"审计机关应当履行下列预防职务犯罪的职责", .must, "依法进行审计监督，实行主要负责人任期经济责任审计制度", "加强对职务犯罪易发、多发行业及领域的审计监督，并将审计结果向社会公开"⟩
theorem rule_d5f65e098446_15 (e : Evidence) (i : Position) :
    review check_d5f65e098446_15 e i = .fulfilled ↔
    e.applies check_d5f65e098446_15 i (words check_d5f65e098446_15 i) = .yes ∧
    e.fact check_d5f65e098446_15 i (words check_d5f65e098446_15 i) = .yes :=
  positive_iff check_d5f65e098446_15 e i
example : tests check_d5f65e098446_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
