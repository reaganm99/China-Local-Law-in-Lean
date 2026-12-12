import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文节选
第八条（节选）　支持人大代表联络站、基层立法联系点建立行政规范性文件意见征集机制。
支持事项
-/
def check_b1d85655ba10_8 : Rule := ⟨.support, "", none, "人大代表联络站、基层立法联系点建立行政规范性文件意见征集机制"⟩
theorem rule_b1d85655ba10_8 (e : Evidence) (c : Claim) :
    review check_b1d85655ba10_8 e c = .matchesText ↔ applies check_b1d85655ba10_8 e c :=
  matches_iff check_b1d85655ba10_8 e c
example : tests check_b1d85655ba10_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第十六条（节选）　鼓励市场开办者免收自产自销摊位使用费等相关费用。
鼓励事项
-/
def check_c6dcdc1f69a7_16 : Rule := ⟨.encourage, "", none, "市场开办者免收自产自销摊位使用费等相关费用"⟩
theorem rule_c6dcdc1f69a7_16 (e : Evidence) (c : Claim) :
    review check_c6dcdc1f69a7_16 e c = .matchesText ↔ applies check_c6dcdc1f69a7_16 e c :=
  matches_iff check_c6dcdc1f69a7_16 e c
example : tests check_c6dcdc1f69a7_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第二十条（节选）　鼓励销售净菜、冷鲜农产品和绿色低碳农产品、碳标签农产品。
鼓励事项
-/
def check_c6dcdc1f69a7_20 : Rule := ⟨.encourage, "", none, "销售净菜、冷鲜农产品和绿色低碳农产品、碳标签农产品"⟩
theorem rule_c6dcdc1f69a7_20 (e : Evidence) (c : Claim) :
    review check_c6dcdc1f69a7_20 e c = .matchesText ↔ applies check_c6dcdc1f69a7_20 e c :=
  matches_iff check_c6dcdc1f69a7_20 e c
example : tests check_c6dcdc1f69a7_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文节选
第九条（节选）　鼓励利用自然环境打造运动场景。
鼓励事项
-/
def check_62ccfc1bdc97_9 : Rule := ⟨.encourage, "", none, "利用自然环境打造运动场景"⟩
theorem rule_62ccfc1bdc97_9 (e : Evidence) (c : Claim) :
    review check_62ccfc1bdc97_9 e c = .matchesText ↔ applies check_62ccfc1bdc97_9 e c :=
  matches_iff check_62ccfc1bdc97_9 e c
example : tests check_62ccfc1bdc97_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文节选
第十九条（节选）　鼓励新闻媒体、社会组织参与太湖溇港遗产的宣传工作。
鼓励事项
-/
def check_4757eb847b6e_19 : Rule := ⟨.encourage, "", none, "新闻媒体、社会组织参与太湖溇港遗产的宣传工作"⟩
theorem rule_4757eb847b6e_19 (e : Evidence) (c : Claim) :
    review check_4757eb847b6e_19 e c = .matchesText ↔ applies check_4757eb847b6e_19 e c :=
  matches_iff check_4757eb847b6e_19 e c
example : tests check_4757eb847b6e_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第十条（节选）　鼓励低龄、健康老年人为高龄、失能、无人照顾等居家老年人提供生活帮助。
鼓励事项
-/
def check_0f1d40b64078_10 : Rule := ⟨.encourage, "", none, "低龄、健康老年人为高龄、失能、无人照顾等居家老年人提供生活帮助"⟩
theorem rule_0f1d40b64078_10 (e : Evidence) (c : Claim) :
    review check_0f1d40b64078_10 e c = .matchesText ↔ applies check_0f1d40b64078_10 e c :=
  matches_iff check_0f1d40b64078_10 e c
example : tests check_0f1d40b64078_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第十二条（节选）　支持社区综合服务设施和居家养老服务设施整合利用、资源共享。
支持事项
-/
def check_0f1d40b64078_12 : Rule := ⟨.support, "", none, "社区综合服务设施和居家养老服务设施整合利用、资源共享"⟩
theorem rule_0f1d40b64078_12 (e : Evidence) (c : Claim) :
    review check_0f1d40b64078_12 e c = .matchesText ↔ applies check_0f1d40b64078_12 e c :=
  matches_iff check_0f1d40b64078_12 e c
example : tests check_0f1d40b64078_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第十四条（节选）　鼓励农村集体经济组织依法使用集体土地为本组织成员建设非营利性居家养老服务用房。
鼓励事项
-/
def check_0f1d40b64078_14 : Rule := ⟨.encourage, "", none, "农村集体经济组织依法使用集体土地为本组织成员建设非营利性居家养老服务用房"⟩
theorem rule_0f1d40b64078_14 (e : Evidence) (c : Claim) :
    review check_0f1d40b64078_14 e c = .matchesText ↔ applies check_0f1d40b64078_14 e c :=
  matches_iff check_0f1d40b64078_14 e c
example : tests check_0f1d40b64078_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第二十二条（节选）　鼓励在人员密集场所设置母婴室、自动体外除颤仪等设施设备。
鼓励事项
-/
def check_e82a6e792077_22 : Rule := ⟨.encourage, "", none, "在人员密集场所设置母婴室、自动体外除颤仪等设施设备"⟩
theorem rule_e82a6e792077_22 (e : Evidence) (c : Claim) :
    review check_e82a6e792077_22 e c = .matchesText ↔ applies check_e82a6e792077_22 e c :=
  matches_iff check_e82a6e792077_22 e c
example : tests check_e82a6e792077_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第二十九条（节选）　支持符合条件的智能网联车辆企业在多层次资本市场融资。
支持事项
-/
def check_88b65eb38de8_29 : Rule := ⟨.support, "", some "符合条件的", "智能网联车辆企业在多层次资本市场融资"⟩
theorem rule_88b65eb38de8_29 (e : Evidence) (c : Claim) :
    review check_88b65eb38de8_29 e c = .matchesText ↔ applies check_88b65eb38de8_29 e c :=
  matches_iff check_88b65eb38de8_29 e c
example : tests check_88b65eb38de8_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第七条（节选）　鼓励、支持企业事业单位、社会组织、先进模范、专业人士参与法治宣传、人民调解、平安创建等活动。
鼓励与支持事项
-/
def check_595fdbf562f6_7 : Rule := ⟨.both, "", none, "企业事业单位、社会组织、先进模范、专业人士参与法治宣传、人民调解、平安创建等活动"⟩
theorem rule_595fdbf562f6_7 (e : Evidence) (c : Claim) :
    review check_595fdbf562f6_7 e c = .matchesText ↔ applies check_595fdbf562f6_7 e c :=
  matches_iff check_595fdbf562f6_7 e c
example : tests check_595fdbf562f6_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第十六条（节选）　支持村集体经济组织执行非生产性开支村务卡结算制度。
支持事项
-/
def check_595fdbf562f6_16 : Rule := ⟨.support, "", none, "村集体经济组织执行非生产性开支村务卡结算制度"⟩
theorem rule_595fdbf562f6_16 (e : Evidence) (c : Claim) :
    review check_595fdbf562f6_16 e c = .matchesText ↔ applies check_595fdbf562f6_16 e c :=
  matches_iff check_595fdbf562f6_16 e c
example : tests check_595fdbf562f6_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第二十一条（节选）　支持湖笔产业与文房、书画、会展和丝绸、茶叶等湖州特色产业融合发展。
支持事项
-/
def check_c360b4b296aa_21 : Rule := ⟨.support, "", none, "湖笔产业与文房、书画、会展和丝绸、茶叶等湖州特色产业融合发展"⟩
theorem rule_c360b4b296aa_21 (e : Evidence) (c : Claim) :
    review check_c360b4b296aa_21 e c = .matchesText ↔ applies check_c360b4b296aa_21 e c :=
  matches_iff check_c360b4b296aa_21 e c
example : tests check_c360b4b296aa_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第二十五条（节选）　鼓励湖笔生产经营者运用数字化等手段建立生产、销售、服务等全过程可追溯体系。
鼓励事项
-/
def check_c360b4b296aa_25 : Rule := ⟨.encourage, "", none, "湖笔生产经营者运用数字化等手段建立生产、销售、服务等全过程可追溯体系"⟩
theorem rule_c360b4b296aa_25 (e : Evidence) (c : Claim) :
    review check_c360b4b296aa_25 e c = .matchesText ↔ applies check_c360b4b296aa_25 e c :=
  matches_iff check_c360b4b296aa_25 e c
example : tests check_c360b4b296aa_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第二十六条（节选）　鼓励湖笔行业协会、湖笔生产经营者制定实施具有国内先进水平的团体标准、企业标准。
鼓励事项
-/
def check_c360b4b296aa_26 : Rule := ⟨.encourage, "", none, "湖笔行业协会、湖笔生产经营者制定实施具有国内先进水平的团体标准、企业标准"⟩
theorem rule_c360b4b296aa_26 (e : Evidence) (c : Claim) :
    review check_c360b4b296aa_26 e c = .matchesText ↔ applies check_c360b4b296aa_26 e c :=
  matches_iff check_c360b4b296aa_26 e c
example : tests check_c360b4b296aa_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第八条（节选）　鼓励将生态文明典范城市建设的相关要求依法纳入村规民约、居民公约、业主管理规约和社会团体章程、行业协会章程。
鼓励事项
-/
def check_8e345b48dcf6_8 : Rule := ⟨.encourage, "", none, "将生态文明典范城市建设的相关要求依法纳入村规民约、居民公约、业主管理规约和社会团体章程、行业协会章程"⟩
theorem rule_8e345b48dcf6_8 (e : Evidence) (c : Claim) :
    review check_8e345b48dcf6_8 e c = .matchesText ↔ applies check_8e345b48dcf6_8 e c :=
  matches_iff check_8e345b48dcf6_8 e c
example : tests check_8e345b48dcf6_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第六十六条（节选）　鼓励未纳入生态环境信用评价范围的企业事业单位和其他生产经营者自愿申请参加生态环境信用评价。
鼓励事项
-/
def check_8e345b48dcf6_66 : Rule := ⟨.encourage, "", none, "未纳入生态环境信用评价范围的企业事业单位和其他生产经营者自愿申请参加生态环境信用评价"⟩
theorem rule_8e345b48dcf6_66 (e : Evidence) (c : Claim) :
    review check_8e345b48dcf6_66 e c = .matchesText ↔ applies check_8e345b48dcf6_66 e c :=
  matches_iff check_8e345b48dcf6_66 e c
example : tests check_8e345b48dcf6_66 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第七条（节选）　鼓励电梯管理责任人、维护保养单位以及相关人员投保电梯安全责任保险；
鼓励事项
-/
def check_f53673ae11d6_7 : Rule := ⟨.encourage, "", none, "电梯管理责任人、维护保养单位以及相关人员投保电梯安全责任保险"⟩
theorem rule_f53673ae11d6_7 (e : Evidence) (c : Claim) :
    review check_f53673ae11d6_7 e c = .matchesText ↔ applies check_f53673ae11d6_7 e c :=
  matches_iff check_f53673ae11d6_7 e c
example : tests check_f53673ae11d6_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第十条（节选）　支持企业和金融机构依法发行绿色债券,促进中长期绿色投资。
支持事项
-/
def check_27125dec9468_10 : Rule := ⟨.support, "", none, "企业和金融机构依法发行绿色债券,促进中长期绿色投资"⟩
theorem rule_27125dec9468_10 (e : Evidence) (c : Claim) :
    review check_27125dec9468_10 e c = .matchesText ↔ applies check_27125dec9468_10 e c :=
  matches_iff check_27125dec9468_10 e c
example : tests check_27125dec9468_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第十四条（节选）　支持金融机构通过资产证券化、产业投资基金、可转债投资、信托等形式,为绿色企业、绿色项目等提供金融服务。
支持事项
-/
def check_27125dec9468_14 : Rule := ⟨.support, "", none, "金融机构通过资产证券化、产业投资基金、可转债投资、信托等形式,为绿色企业、绿色项目等提供金融服务"⟩
theorem rule_27125dec9468_14 (e : Evidence) (c : Claim) :
    review check_27125dec9468_14 e c = .matchesText ↔ applies check_27125dec9468_14 e c :=
  matches_iff check_27125dec9468_14 e c
example : tests check_27125dec9468_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第十六条（节选）　鼓励小额贷款公司、融资担保公司、融资租赁公司等地方金融组织依法开发绿色金融产品,提供绿色金融服务。
鼓励事项
-/
def check_27125dec9468_16 : Rule := ⟨.encourage, "", none, "小额贷款公司、融资担保公司、融资租赁公司等地方金融组织依法开发绿色金融产品,提供绿色金融服务"⟩
theorem rule_27125dec9468_16 (e : Evidence) (c : Claim) :
    review check_27125dec9468_16 e c = .matchesText ↔ applies check_27125dec9468_16 e c :=
  matches_iff check_27125dec9468_16 e c
example : tests check_27125dec9468_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第二十一条（节选）　鼓励金融机构为绿色建筑项目提供融资及保险服务,推动绿色建筑和绿色金融协同发展。
鼓励事项
-/
def check_27125dec9468_21 : Rule := ⟨.encourage, "", none, "金融机构为绿色建筑项目提供融资及保险服务,推动绿色建筑和绿色金融协同发展"⟩
theorem rule_27125dec9468_21 (e : Evidence) (c : Claim) :
    review check_27125dec9468_21 e c = .matchesText ↔ applies check_27125dec9468_21 e c :=
  matches_iff check_27125dec9468_21 e c
example : tests check_27125dec9468_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第二十二条（节选）　鼓励银行业金融机构推动汽车消费贷款绿色低碳化,促进新能源交通工具推广和应用。
鼓励事项
-/
def check_27125dec9468_22 : Rule := ⟨.encourage, "", none, "银行业金融机构推动汽车消费贷款绿色低碳化,促进新能源交通工具推广和应用"⟩
theorem rule_27125dec9468_22 (e : Evidence) (c : Claim) :
    review check_27125dec9468_22 e c = .matchesText ↔ applies check_27125dec9468_22 e c :=
  matches_iff check_27125dec9468_22 e c
example : tests check_27125dec9468_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第二十四条（节选）　鼓励金融机构围绕垃圾分类、绿色出行、绿色消费等,创新绿色金融产品,促进形成绿色、低碳、安全、文明的生活方式。
鼓励事项
-/
def check_27125dec9468_24 : Rule := ⟨.encourage, "", none, "金融机构围绕垃圾分类、绿色出行、绿色消费等,创新绿色金融产品,促进形成绿色、低碳、安全、文明的生活方式"⟩
theorem rule_27125dec9468_24 (e : Evidence) (c : Claim) :
    review check_27125dec9468_24 e c = .matchesText ↔ applies check_27125dec9468_24 e c :=
  matches_iff check_27125dec9468_24 e c
example : tests check_27125dec9468_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第二十九条（节选）　支持市金融工作部门、中央金融管理部门驻湖机构依照工作职责,围绕绿色金融统计分析、监测评价、信息披露、监管引导等方面,建设并完善绿色金融数字化应用系统,提升监管和服务能力。
支持事项
-/
def check_27125dec9468_29 : Rule := ⟨.support, "", none, "市金融工作部门、中央金融管理部门驻湖机构依照工作职责,围绕绿色金融统计分析、监测评价、信息披露、监管引导等方面,建设并完善绿色金融数字化应用系统,提升监管和服务能力"⟩
theorem rule_27125dec9468_29 (e : Evidence) (c : Claim) :
    review check_27125dec9468_29 e c = .matchesText ↔ applies check_27125dec9468_29 e c :=
  matches_iff check_27125dec9468_29 e c
example : tests check_27125dec9468_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第三十八条（节选）　鼓励金融机构参与长三角一体化、长江经济带和省大湾区、大都市圈等发展战略,扩大绿色金融领域的交流和合作。
鼓励事项
-/
def check_27125dec9468_38 : Rule := ⟨.encourage, "", none, "金融机构参与长三角一体化、长江经济带和省大湾区、大都市圈等发展战略,扩大绿色金融领域的交流和合作"⟩
theorem rule_27125dec9468_38 (e : Evidence) (c : Claim) :
    review check_27125dec9468_38 e c = .matchesText ↔ applies check_27125dec9468_38 e c :=
  matches_iff check_27125dec9468_38 e c
example : tests check_27125dec9468_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第二十八条（节选）　鼓励有条件的村庄根据本地资源禀赋和产业发展情况编制产业发展规划。
鼓励事项
-/
def check_bc287a6484ac_28 : Rule := ⟨.encourage, "", some "有条件的", "村庄根据本地资源禀赋和产业发展情况编制产业发展规划"⟩
theorem rule_bc287a6484ac_28 (e : Evidence) (c : Claim) :
    review check_bc287a6484ac_28 e c = .matchesText ↔ applies check_bc287a6484ac_28 e c :=
  matches_iff check_bc287a6484ac_28 e c
example : tests check_bc287a6484ac_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第三十一条（节选）　鼓励依托农村自然环境和人文资源发展乡村旅游产业。
鼓励事项
-/
def check_bc287a6484ac_31 : Rule := ⟨.encourage, "", none, "依托农村自然环境和人文资源发展乡村旅游产业"⟩
theorem rule_bc287a6484ac_31 (e : Evidence) (c : Claim) :
    review check_bc287a6484ac_31 e c = .matchesText ↔ applies check_bc287a6484ac_31 e c :=
  matches_iff check_bc287a6484ac_31 e c
example : tests check_bc287a6484ac_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第三十四条（节选）　鼓励和支持金融、保险机构为农村的产业发展提供融资、保险产品和服务。
鼓励与支持事项
-/
def check_bc287a6484ac_34 : Rule := ⟨.both, "", none, "金融、保险机构为农村的产业发展提供融资、保险产品和服务"⟩
theorem rule_bc287a6484ac_34 (e : Evidence) (c : Claim) :
    review check_bc287a6484ac_34 e c = .matchesText ↔ applies check_bc287a6484ac_34 e c :=
  matches_iff check_bc287a6484ac_34 e c
example : tests check_bc287a6484ac_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第三十七条（节选）　鼓励和支持有关部门和高等院校、科研院所等单位开展美丽乡村产业发展研究。
鼓励与支持事项
-/
def check_bc287a6484ac_37 : Rule := ⟨.both, "", none, "有关部门和高等院校、科研院所等单位开展美丽乡村产业发展研究"⟩
theorem rule_bc287a6484ac_37 (e : Evidence) (c : Claim) :
    review check_bc287a6484ac_37 e c = .matchesText ↔ applies check_bc287a6484ac_37 e c :=
  matches_iff check_bc287a6484ac_37 e c
example : tests check_bc287a6484ac_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第四十条（节选）　鼓励村民会议依照法定程序将美丽乡村建设行为规范纳入村规民约。
鼓励事项
-/
def check_bc287a6484ac_40 : Rule := ⟨.encourage, "", none, "村民会议依照法定程序将美丽乡村建设行为规范纳入村规民约"⟩
theorem rule_bc287a6484ac_40 (e : Evidence) (c : Claim) :
    review check_bc287a6484ac_40 e c = .matchesText ↔ applies check_bc287a6484ac_40 e c :=
  matches_iff check_bc287a6484ac_40 e c
example : tests check_bc287a6484ac_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第十三条（节选）　支持建设停车楼、地下停车场或者安装机械式立体停车设备。
支持事项
-/
def check_613df14624c2_13 : Rule := ⟨.support, "", none, "建设停车楼、地下停车场或者安装机械式立体停车设备"⟩
theorem rule_613df14624c2_13 (e : Evidence) (c : Claim) :
    review check_613df14624c2_13 e c = .matchesText ↔ applies check_613df14624c2_13 e c :=
  matches_iff check_613df14624c2_13 e c
example : tests check_613df14624c2_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第二十九条（节选）　鼓励住宅小区与周边单位通过错时共享、车位预约等方式互相开放停车场。
鼓励事项
-/
def check_613df14624c2_29 : Rule := ⟨.encourage, "", none, "住宅小区与周边单位通过错时共享、车位预约等方式互相开放停车场"⟩
theorem rule_613df14624c2_29 (e : Evidence) (c : Claim) :
    review check_613df14624c2_29 e c = .matchesText ↔ applies check_613df14624c2_29 e c :=
  matches_iff check_613df14624c2_29 e c
example : tests check_613df14624c2_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第三十一条（节选）　鼓励经营性停车场提供车位预约、无感支付、通行后付费等智慧便民服务。
鼓励事项
-/
def check_613df14624c2_31 : Rule := ⟨.encourage, "", none, "经营性停车场提供车位预约、无感支付、通行后付费等智慧便民服务"⟩
theorem rule_613df14624c2_31 (e : Evidence) (c : Claim) :
    review check_613df14624c2_31 e c = .matchesText ↔ applies check_613df14624c2_31 e c :=
  matches_iff check_613df14624c2_31 e c
example : tests check_613df14624c2_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第三十二条（节选）　支持停车服务企业规模化、规范化、专业化发展。
支持事项
-/
def check_613df14624c2_32 : Rule := ⟨.support, "", none, "停车服务企业规模化、规范化、专业化发展"⟩
theorem rule_613df14624c2_32 (e : Evidence) (c : Claim) :
    review check_613df14624c2_32 e c = .matchesText ↔ applies check_613df14624c2_32 e c :=
  matches_iff check_613df14624c2_32 e c
example : tests check_613df14624c2_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
