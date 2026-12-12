import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第十三条（节选）　支持市场主体引进国内外高层次人才。
支持事项
-/
def check_8fb5e13079f6_13 : Rule := ⟨.support, "", none, "市场主体引进国内外高层次人才"⟩
theorem rule_8fb5e13079f6_13 (e : Evidence) (c : Claim) :
    review check_8fb5e13079f6_13 e c = .matchesText ↔ applies check_8fb5e13079f6_13 e c :=
  matches_iff check_8fb5e13079f6_13 e c
example : tests check_8fb5e13079f6_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第十五条（节选）　鼓励利用政府储备用地、待建土地、空闲厂区、边角空地、桥下空间等闲置场地依法设置临时停车场。
鼓励事项
-/
def check_1bd7a1e7e2e0_15 : Rule := ⟨.encourage, "", none, "利用政府储备用地、待建土地、空闲厂区、边角空地、桥下空间等闲置场地依法设置临时停车场"⟩
theorem rule_1bd7a1e7e2e0_15 (e : Evidence) (c : Claim) :
    review check_1bd7a1e7e2e0_15 e c = .matchesText ↔ applies check_1bd7a1e7e2e0_15 e c :=
  matches_iff check_1bd7a1e7e2e0_15 e c
example : tests check_1bd7a1e7e2e0_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第三十三条（节选）　鼓励住宅小区与周边单位错时共享停车资源。
鼓励事项
-/
def check_1bd7a1e7e2e0_33 : Rule := ⟨.encourage, "", none, "住宅小区与周边单位错时共享停车资源"⟩
theorem rule_1bd7a1e7e2e0_33 (e : Evidence) (c : Claim) :
    review check_1bd7a1e7e2e0_33 e c = .matchesText ↔ applies check_1bd7a1e7e2e0_33 e c :=
  matches_iff check_1bd7a1e7e2e0_33 e c
example : tests check_1bd7a1e7e2e0_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第十四条（节选）　鼓励和支持社会力量参与城市书房基础设施建设。
鼓励与支持事项
-/
def check_0c6c2b6f14c4_14 : Rule := ⟨.both, "", none, "社会力量参与城市书房基础设施建设"⟩
theorem rule_0c6c2b6f14c4_14 (e : Evidence) (c : Claim) :
    review check_0c6c2b6f14c4_14 e c = .matchesText ↔ applies check_0c6c2b6f14c4_14 e c :=
  matches_iff check_0c6c2b6f14c4_14 e c
example : tests check_0c6c2b6f14c4_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第十七条（节选）　鼓励和支持公民、法人或者其他组织建设出版物发行网点和经营性阅读设施。
鼓励与支持事项
-/
def check_0c6c2b6f14c4_17 : Rule := ⟨.both, "", none, "公民、法人或者其他组织建设出版物发行网点和经营性阅读设施"⟩
theorem rule_0c6c2b6f14c4_17 (e : Evidence) (c : Claim) :
    review check_0c6c2b6f14c4_17 e c = .matchesText ↔ applies check_0c6c2b6f14c4_17 e c :=
  matches_iff check_0c6c2b6f14c4_17 e c
example : tests check_0c6c2b6f14c4_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第二十七条（节选）　鼓励和支持大中专院校图书馆、科研单位图书馆及其他类型的专业图书馆向社会开放。
鼓励与支持事项
-/
def check_0c6c2b6f14c4_27 : Rule := ⟨.both, "", none, "大中专院校图书馆、科研单位图书馆及其他类型的专业图书馆向社会开放"⟩
theorem rule_0c6c2b6f14c4_27 (e : Evidence) (c : Claim) :
    review check_0c6c2b6f14c4_27 e c = .matchesText ↔ applies check_0c6c2b6f14c4_27 e c :=
  matches_iff check_0c6c2b6f14c4_27 e c
example : tests check_0c6c2b6f14c4_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第三十九条（节选）　鼓励和支持互联网运营机构设置公共阅读服务平台。
鼓励与支持事项
-/
def check_0c6c2b6f14c4_39 : Rule := ⟨.both, "", none, "互联网运营机构设置公共阅读服务平台"⟩
theorem rule_0c6c2b6f14c4_39 (e : Evidence) (c : Claim) :
    review check_0c6c2b6f14c4_39 e c = .matchesText ↔ applies check_0c6c2b6f14c4_39 e c :=
  matches_iff check_0c6c2b6f14c4_39 e c
example : tests check_0c6c2b6f14c4_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第四十四条（节选）　鼓励和支持公民、法人和其他组织捐赠出版物用于全民阅读服务。
鼓励与支持事项
-/
def check_0c6c2b6f14c4_44 : Rule := ⟨.both, "", none, "公民、法人和其他组织捐赠出版物用于全民阅读服务"⟩
theorem rule_0c6c2b6f14c4_44 (e : Evidence) (c : Claim) :
    review check_0c6c2b6f14c4_44 e c = .matchesText ↔ applies check_0c6c2b6f14c4_44 e c :=
  matches_iff check_0c6c2b6f14c4_44 e c
example : tests check_0c6c2b6f14c4_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第二十三条（节选）　鼓励依法设立的民间动物保护组织、社会团体开展犬只的收容救助工作。
鼓励事项
-/
def check_65ac9a69cffc_23 : Rule := ⟨.encourage, "", none, "依法设立的民间动物保护组织、社会团体开展犬只的收容救助工作"⟩
theorem rule_65ac9a69cffc_23 (e : Evidence) (c : Claim) :
    review check_65ac9a69cffc_23 e c = .matchesText ↔ applies check_65ac9a69cffc_23 e c :=
  matches_iff check_65ac9a69cffc_23 e c
example : tests check_65ac9a69cffc_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第三十八条（节选）　鼓励和支持符合条件的执业医师和注册护士到养老机构设立的医疗机构和服务场所执业。
鼓励与支持事项
-/
def check_bd1639866ec0_38 : Rule := ⟨.both, "", some "符合条件的", "执业医师和注册护士到养老机构设立的医疗机构和服务场所执业"⟩
theorem rule_bd1639866ec0_38 (e : Evidence) (c : Claim) :
    review check_bd1639866ec0_38 e c = .matchesText ↔ applies check_bd1639866ec0_38 e c :=
  matches_iff check_bd1639866ec0_38 e c
example : tests check_bd1639866ec0_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第十二条（节选）　鼓励保留传统风貌建筑原有的院落形式、外观样式、内部结构、建筑材料以及传统装饰等。
鼓励事项
-/
def check_9f80de44b6b3_12 : Rule := ⟨.encourage, "", none, "保留传统风貌建筑原有的院落形式、外观样式、内部结构、建筑材料以及传统装饰等"⟩
theorem rule_9f80de44b6b3_12 (e : Evidence) (c : Claim) :
    review check_9f80de44b6b3_12 e c = .matchesText ↔ applies check_9f80de44b6b3_12 e c :=
  matches_iff check_9f80de44b6b3_12 e c
example : tests check_9f80de44b6b3_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第三十九条（节选）　鼓励和支持企业、高等院校、科研机构、学术团体、行业协会、产业联盟、基金会等组织和个人参与数字经济发展活动。
鼓励与支持事项
-/
def check_2e22afbcfe0a_39 : Rule := ⟨.both, "", none, "企业、高等院校、科研机构、学术团体、行业协会、产业联盟、基金会等组织和个人参与数字经济发展活动"⟩
theorem rule_2e22afbcfe0a_39 (e : Evidence) (c : Claim) :
    review check_2e22afbcfe0a_39 e c = .matchesText ↔ applies check_2e22afbcfe0a_39 e c :=
  matches_iff check_2e22afbcfe0a_39 e c
example : tests check_2e22afbcfe0a_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第三十二条（节选）　鼓励无偿献血和自愿捐献遗体、人体器官、组织。
鼓励事项
-/
def check_b4325cb4e769_32 : Rule := ⟨.encourage, "", none, "无偿献血和自愿捐献遗体、人体器官、组织"⟩
theorem rule_b4325cb4e769_32 (e : Evidence) (c : Claim) :
    review check_b4325cb4e769_32 e c = .matchesText ↔ applies check_b4325cb4e769_32 e c :=
  matches_iff check_b4325cb4e769_32 e c
example : tests check_b4325cb4e769_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第三十三条（节选）　鼓励为他人提供力所能及的帮助。
鼓励事项
-/
def check_b4325cb4e769_33 : Rule := ⟨.encourage, "", none, "为他人提供力所能及的帮助"⟩
theorem rule_b4325cb4e769_33 (e : Evidence) (c : Claim) :
    review check_b4325cb4e769_33 e c = .matchesText ↔ applies check_b4325cb4e769_33 e c :=
  matches_iff check_b4325cb4e769_33 e c
example : tests check_b4325cb4e769_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第三十四条（节选）　鼓励在人口密集的公共场所设置自动体外除颤器等急救设备。
鼓励事项
-/
def check_b4325cb4e769_34 : Rule := ⟨.encourage, "", none, "在人口密集的公共场所设置自动体外除颤器等急救设备"⟩
theorem rule_b4325cb4e769_34 (e : Evidence) (c : Claim) :
    review check_b4325cb4e769_34 e c = .matchesText ↔ applies check_b4325cb4e769_34 e c :=
  matches_iff check_b4325cb4e769_34 e c
example : tests check_b4325cb4e769_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第三十八条（节选）　鼓励开展创建文明单位、文明村镇、文明家庭、文明社区、文明校园等群众性精神文明创建活动。
鼓励事项
-/
def check_b4325cb4e769_38 : Rule := ⟨.encourage, "", none, "开展创建文明单位、文明村镇、文明家庭、文明社区、文明校园等群众性精神文明创建活动"⟩
theorem rule_b4325cb4e769_38 (e : Evidence) (c : Claim) :
    review check_b4325cb4e769_38 e c = .matchesText ↔ applies check_b4325cb4e769_38 e c :=
  matches_iff check_b4325cb4e769_38 e c
example : tests check_b4325cb4e769_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第十七条（节选）　鼓励和支持融资租赁、典当、信托等机构为民营经济组织提供融资服务。
鼓励与支持事项
-/
def check_e5b0635233d0_17 : Rule := ⟨.both, "", none, "融资租赁、典当、信托等机构为民营经济组织提供融资服务"⟩
theorem rule_e5b0635233d0_17 (e : Evidence) (c : Claim) :
    review check_e5b0635233d0_17 e c = .matchesText ↔ applies check_e5b0635233d0_17 e c :=
  matches_iff check_e5b0635233d0_17 e c
example : tests check_e5b0635233d0_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第十九条（节选）　鼓励和支持中介机构为民营经济组织提供公益性服务。
鼓励与支持事项
-/
def check_e5b0635233d0_19 : Rule := ⟨.both, "", none, "中介机构为民营经济组织提供公益性服务"⟩
theorem rule_e5b0635233d0_19 (e : Evidence) (c : Claim) :
    review check_e5b0635233d0_19 e c = .matchesText ↔ applies check_e5b0635233d0_19 e c :=
  matches_iff check_e5b0635233d0_19 e c
example : tests check_e5b0635233d0_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第十三条（节选）　鼓励和支持有条件的区（市）设置船舶保管场所。
鼓励与支持事项
-/
def check_f8f28f0c95a6_13 : Rule := ⟨.both, "", some "有条件的", "区（市）设置船舶保管场所"⟩
theorem rule_f8f28f0c95a6_13 (e : Evidence) (c : Claim) :
    review check_f8f28f0c95a6_13 e c = .matchesText ↔ applies check_f8f28f0c95a6_13 e c :=
  matches_iff check_f8f28f0c95a6_13 e c
example : tests check_f8f28f0c95a6_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第四十七条（节选）　鼓励单位和个人向海上搜救事业进行捐赠。
鼓励事项
-/
def check_f8f28f0c95a6_47 : Rule := ⟨.encourage, "", none, "单位和个人向海上搜救事业进行捐赠"⟩
theorem rule_f8f28f0c95a6_47 (e : Evidence) (c : Claim) :
    review check_f8f28f0c95a6_47 e c = .matchesText ↔ applies check_f8f28f0c95a6_47 e c :=
  matches_iff check_f8f28f0c95a6_47 e c
example : tests check_f8f28f0c95a6_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第十条（节选）　鼓励符合条件的海洋牧场申报创建国家级、省级海洋牧场示范区。
鼓励事项
-/
def check_2775d25e9fc9_10 : Rule := ⟨.encourage, "", some "符合条件的", "海洋牧场申报创建国家级、省级海洋牧场示范区"⟩
theorem rule_2775d25e9fc9_10 (e : Evidence) (c : Claim) :
    review check_2775d25e9fc9_10 e c = .matchesText ↔ applies check_2775d25e9fc9_10 e c :=
  matches_iff check_2775d25e9fc9_10 e c
example : tests check_2775d25e9fc9_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第六条（节选）　鼓励、支持单位和个人开展海洋生态环境保护公益活动。
鼓励与支持事项
-/
def check_e4c982dcb40d_6 : Rule := ⟨.both, "", none, "单位和个人开展海洋生态环境保护公益活动"⟩
theorem rule_e4c982dcb40d_6 (e : Evidence) (c : Claim) :
    review check_e4c982dcb40d_6 e c = .matchesText ↔ applies check_e4c982dcb40d_6 e c :=
  matches_iff check_e4c982dcb40d_6 e c
example : tests check_e4c982dcb40d_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第十八条（节选）　鼓励海洋牧场建设项目向深远海域推进发展。
鼓励事项
-/
def check_e4c982dcb40d_18 : Rule := ⟨.encourage, "", none, "海洋牧场建设项目向深远海域推进发展"⟩
theorem rule_e4c982dcb40d_18 (e : Evidence) (c : Claim) :
    review check_e4c982dcb40d_18 e c = .matchesText ↔ applies check_e4c982dcb40d_18 e c :=
  matches_iff check_e4c982dcb40d_18 e c
example : tests check_e4c982dcb40d_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第十条（节选）　鼓励社会力量通过捐赠、出资、设立基金、委托研究开发等方式投入基础研究。
鼓励事项
-/
def check_fe5095ff7cc8_10 : Rule := ⟨.encourage, "", none, "社会力量通过捐赠、出资、设立基金、委托研究开发等方式投入基础研究"⟩
theorem rule_fe5095ff7cc8_10 (e : Evidence) (c : Claim) :
    review check_fe5095ff7cc8_10 e c = .matchesText ↔ applies check_fe5095ff7cc8_10 e c :=
  matches_iff check_fe5095ff7cc8_10 e c
example : tests check_fe5095ff7cc8_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第二十六条（节选）　鼓励将老旧商业设施、闲置楼宇、存量工业房产等按照规定转型为孵化载体。
鼓励事项
-/
def check_fe5095ff7cc8_26 : Rule := ⟨.encourage, "", none, "将老旧商业设施、闲置楼宇、存量工业房产等按照规定转型为孵化载体"⟩
theorem rule_fe5095ff7cc8_26 (e : Evidence) (c : Claim) :
    review check_fe5095ff7cc8_26 e c = .matchesText ↔ applies check_fe5095ff7cc8_26 e c :=
  matches_iff check_fe5095ff7cc8_26 e c
example : tests check_fe5095ff7cc8_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第四十条（节选）　鼓励在境外工作的科技人员和外籍人才来本市从事科技创新工作。
鼓励事项
-/
def check_fe5095ff7cc8_40 : Rule := ⟨.encourage, "", none, "在境外工作的科技人员和外籍人才来本市从事科技创新工作"⟩
theorem rule_fe5095ff7cc8_40 (e : Evidence) (c : Claim) :
    review check_fe5095ff7cc8_40 e c = .matchesText ↔ applies check_fe5095ff7cc8_40 e c :=
  matches_iff check_fe5095ff7cc8_40 e c
example : tests check_fe5095ff7cc8_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第四十一条（节选）　鼓励企业与科学技术研究开发机构、高等学校等建立产学研融合、多学科交叉的高水平科技人才培养模式。
鼓励事项
-/
def check_fe5095ff7cc8_41 : Rule := ⟨.encourage, "", none, "企业与科学技术研究开发机构、高等学校等建立产学研融合、多学科交叉的高水平科技人才培养模式"⟩
theorem rule_fe5095ff7cc8_41 (e : Evidence) (c : Claim) :
    review check_fe5095ff7cc8_41 e c = .matchesText ↔ applies check_fe5095ff7cc8_41 e c :=
  matches_iff check_fe5095ff7cc8_41 e c
example : tests check_fe5095ff7cc8_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
