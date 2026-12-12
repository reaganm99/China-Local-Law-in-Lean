import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第十七条（节选）　鼓励跨国公司在自贸试验区设立地区性总部、研发中心、销售中心、物流中心和结算中心。
鼓励事项
-/
def check_fa197034e485_17 : Rule := ⟨.encourage, "", none, "跨国公司在自贸试验区设立地区性总部、研发中心、销售中心、物流中心和结算中心"⟩
theorem rule_fa197034e485_17 (e : Evidence) (c : Claim) :
    review check_fa197034e485_17 e c = .matchesText ↔ applies check_fa197034e485_17 e c :=
  matches_iff check_fa197034e485_17 e c
example : tests check_fa197034e485_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第二十条（节选）　支持在自贸试验区内开展市场主体登记确认制改革试点。
支持事项
-/
def check_fa197034e485_20 : Rule := ⟨.support, "", none, "在自贸试验区内开展市场主体登记确认制改革试点"⟩
theorem rule_fa197034e485_20 (e : Evidence) (c : Claim) :
    review check_fa197034e485_20 e c = .matchesText ↔ applies check_fa197034e485_20 e c :=
  matches_iff check_fa197034e485_20 e c
example : tests check_fa197034e485_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第二十五条（节选）　鼓励开展大宗商品交易、保税展示交易、期货保税交割、汽车平行进口等新型贸易业务。
鼓励事项
-/
def check_fa197034e485_25 : Rule := ⟨.encourage, "", none, "开展大宗商品交易、保税展示交易、期货保税交割、汽车平行进口等新型贸易业务"⟩
theorem rule_fa197034e485_25 (e : Evidence) (c : Claim) :
    review check_fa197034e485_25 e c = .matchesText ↔ applies check_fa197034e485_25 e c :=
  matches_iff check_fa197034e485_25 e c
example : tests check_fa197034e485_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第二十八条（节选）　支持开展保税备货、境内交付模式的跨境电商保税展示业务。
支持事项
-/
def check_fa197034e485_28 : Rule := ⟨.support, "", none, "开展保税备货、境内交付模式的跨境电商保税展示业务"⟩
theorem rule_fa197034e485_28 (e : Evidence) (c : Claim) :
    review check_fa197034e485_28 e c = .matchesText ↔ applies check_fa197034e485_28 e c :=
  matches_iff check_fa197034e485_28 e c
example : tests check_fa197034e485_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第三十二条（节选）　鼓励发展航运金融、航运保险、国际船舶运输、国际航运经纪、国际船舶代理、国际船舶管理、国际船员服务和国际邮轮旅游等国际航运现代服务业。
鼓励事项
-/
def check_fa197034e485_32 : Rule := ⟨.encourage, "", none, "发展航运金融、航运保险、国际船舶运输、国际航运经纪、国际船舶代理、国际船舶管理、国际船员服务和国际邮轮旅游等国际航运现代服务业"⟩
theorem rule_fa197034e485_32 (e : Evidence) (c : Claim) :
    review check_fa197034e485_32 e c = .matchesText ↔ applies check_fa197034e485_32 e c :=
  matches_iff check_fa197034e485_32 e c
example : tests check_fa197034e485_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第三十八条（节选）　鼓励自贸试验区内企业利用境内外资源和市场进行跨境贸易和投融资。
鼓励事项
-/
def check_fa197034e485_38 : Rule := ⟨.encourage, "", none, "自贸试验区内企业利用境内外资源和市场进行跨境贸易和投融资"⟩
theorem rule_fa197034e485_38 (e : Evidence) (c : Claim) :
    review check_fa197034e485_38 e c = .matchesText ↔ applies check_fa197034e485_38 e c :=
  matches_iff check_fa197034e485_38 e c
example : tests check_fa197034e485_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第五十条（节选）　支持在自贸试验区内设立京津冀协同发展基金、京津冀产业结构调整基金。
支持事项
-/
def check_fa197034e485_50 : Rule := ⟨.support, "", none, "在自贸试验区内设立京津冀协同发展基金、京津冀产业结构调整基金"⟩
theorem rule_fa197034e485_50 (e : Evidence) (c : Claim) :
    review check_fa197034e485_50 e c = .matchesText ↔ applies check_fa197034e485_50 e c :=
  matches_iff check_fa197034e485_50 e c
example : tests check_fa197034e485_50 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第二十二条（节选）　鼓励企业、高等学校和研究开发机构参与国际标准化活动。
鼓励事项
-/
def check_3a3560ea55e1_22 : Rule := ⟨.encourage, "", none, "企业、高等学校和研究开发机构参与国际标准化活动"⟩
theorem rule_3a3560ea55e1_22 (e : Evidence) (c : Claim) :
    review check_3a3560ea55e1_22 e c = .matchesText ↔ applies check_3a3560ea55e1_22 e c :=
  matches_iff check_3a3560ea55e1_22 e c
example : tests check_3a3560ea55e1_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第二十四条（节选）　支持企业、高等学校、研究开发机构、风险投资机构在示范区共建产业技术创新联盟、知识产权联盟等创新合作组织。
支持事项
-/
def check_3a3560ea55e1_24 : Rule := ⟨.support, "", none, "企业、高等学校、研究开发机构、风险投资机构在示范区共建产业技术创新联盟、知识产权联盟等创新合作组织"⟩
theorem rule_3a3560ea55e1_24 (e : Evidence) (c : Claim) :
    review check_3a3560ea55e1_24 e c = .matchesText ↔ applies check_3a3560ea55e1_24 e c :=
  matches_iff check_3a3560ea55e1_24 e c
example : tests check_3a3560ea55e1_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第二十八条（节选）　鼓励商业银行在示范区设立科技金融专营机构；
鼓励事项
-/
def check_3a3560ea55e1_28 : Rule := ⟨.encourage, "", none, "商业银行在示范区设立科技金融专营机构"⟩
theorem rule_3a3560ea55e1_28 (e : Evidence) (c : Claim) :
    review check_3a3560ea55e1_28 e c = .matchesText ↔ applies check_3a3560ea55e1_28 e c :=
  matches_iff check_3a3560ea55e1_28 e c
example : tests check_3a3560ea55e1_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第三十三条（节选）　鼓励高等学校、研究开发机构和企业及其他组织之间实行人才双向流动。
鼓励事项
-/
def check_3a3560ea55e1_33 : Rule := ⟨.encourage, "", none, "高等学校、研究开发机构和企业及其他组织之间实行人才双向流动"⟩
theorem rule_3a3560ea55e1_33 (e : Evidence) (c : Claim) :
    review check_3a3560ea55e1_33 e c = .matchesText ↔ applies check_3a3560ea55e1_33 e c :=
  matches_iff check_3a3560ea55e1_33 e c
example : tests check_3a3560ea55e1_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第三十八条（节选）　支持示范区内企业、研究开发机构和科技人员依法开展国际科技合作与交流。
支持事项
-/
def check_3a3560ea55e1_38 : Rule := ⟨.support, "", none, "示范区内企业、研究开发机构和科技人员依法开展国际科技合作与交流"⟩
theorem rule_3a3560ea55e1_38 (e : Evidence) (c : Claim) :
    review check_3a3560ea55e1_38 e c = .matchesText ↔ applies check_3a3560ea55e1_38 e c :=
  matches_iff check_3a3560ea55e1_38 e c
example : tests check_3a3560ea55e1_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第三十九条（节选）　支持示范区内单位和个人通过自建、并购、合资、参股、租赁等方式在境外开展生产、研发、服务、投资等跨国经营活动；
支持事项
-/
def check_3a3560ea55e1_39 : Rule := ⟨.support, "", none, "示范区内单位和个人通过自建、并购、合资、参股、租赁等方式在境外开展生产、研发、服务、投资等跨国经营活动"⟩
theorem rule_3a3560ea55e1_39 (e : Evidence) (c : Claim) :
    review check_3a3560ea55e1_39 e c = .matchesText ↔ applies check_3a3560ea55e1_39 e c :=
  matches_iff check_3a3560ea55e1_39 e c
example : tests check_3a3560ea55e1_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第七条（节选）　鼓励企业、高等学校、科研机构、医疗卫生机构、社会组织等依法开展专利国际交流合作。
鼓励事项
-/
def check_2e1a026705c4_7 : Rule := ⟨.encourage, "", none, "企业、高等学校、科研机构、医疗卫生机构、社会组织等依法开展专利国际交流合作"⟩
theorem rule_2e1a026705c4_7 (e : Evidence) (c : Claim) :
    review check_2e1a026705c4_7 e c = .matchesText ↔ applies check_2e1a026705c4_7 e c :=
  matches_iff check_2e1a026705c4_7 e c
example : tests check_2e1a026705c4_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第九条（节选）　鼓励企业事业单位、社会团体、其他组织和个人参与专利知识和专利法律法规的宣传。
鼓励事项
-/
def check_2e1a026705c4_9 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体、其他组织和个人参与专利知识和专利法律法规的宣传"⟩
theorem rule_2e1a026705c4_9 (e : Evidence) (c : Claim) :
    review check_2e1a026705c4_9 e c = .matchesText ↔ applies check_2e1a026705c4_9 e c :=
  matches_iff check_2e1a026705c4_9 e c
example : tests check_2e1a026705c4_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第十三条（节选）　本市鼓励社会力量举办中医医疗机构。
鼓励事项
-/
def check_fe8bfe3d2452_13 : Rule := ⟨.encourage, "本市", none, "社会力量举办中医医疗机构"⟩
theorem rule_fe8bfe3d2452_13 (e : Evidence) (c : Claim) :
    review check_fe8bfe3d2452_13 e c = .matchesText ↔ applies check_fe8bfe3d2452_13 e c :=
  matches_iff check_fe8bfe3d2452_13 e c
example : tests check_fe8bfe3d2452_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第四十四条（节选）　鼓励组织和个人捐献有科学研究和临床应用价值的中医药文物、文献、秘方、验方、诊疗方法和技术工艺等。
鼓励事项
-/
def check_fe8bfe3d2452_44 : Rule := ⟨.encourage, "", none, "组织和个人捐献有科学研究和临床应用价值的中医药文物、文献、秘方、验方、诊疗方法和技术工艺等"⟩
theorem rule_fe8bfe3d2452_44 (e : Evidence) (c : Claim) :
    review check_fe8bfe3d2452_44 e c = .matchesText ↔ applies check_fe8bfe3d2452_44 e c :=
  matches_iff check_fe8bfe3d2452_44 e c
example : tests check_fe8bfe3d2452_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第二十一条（节选）　本市鼓励社会力量兴办托育机构。
鼓励事项
-/
def check_a0fc0b3c2f55_21 : Rule := ⟨.encourage, "本市", none, "社会力量兴办托育机构"⟩
theorem rule_a0fc0b3c2f55_21 (e : Evidence) (c : Claim) :
    review check_a0fc0b3c2f55_21 e c = .matchesText ↔ applies check_a0fc0b3c2f55_21 e c :=
  matches_iff check_a0fc0b3c2f55_21 e c
example : tests check_a0fc0b3c2f55_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第三十条（节选）　支持用人单位与人力资源服务机构以及行业协会、商会、学会等社会组织合作引才。
支持事项
-/
def check_78f151ec4977_30 : Rule := ⟨.support, "", none, "用人单位与人力资源服务机构以及行业协会、商会、学会等社会组织合作引才"⟩
theorem rule_78f151ec4977_30 (e : Evidence) (c : Claim) :
    review check_78f151ec4977_30 e c = .matchesText ↔ applies check_78f151ec4977_30 e c :=
  matches_iff check_78f151ec4977_30 e c
example : tests check_78f151ec4977_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第三十一条（节选）　本市鼓励用人单位通过项目合作、成果转化、技术引进等方式引进人才智力。
鼓励事项
-/
def check_78f151ec4977_31 : Rule := ⟨.encourage, "本市", none, "用人单位通过项目合作、成果转化、技术引进等方式引进人才智力"⟩
theorem rule_78f151ec4977_31 (e : Evidence) (c : Claim) :
    review check_78f151ec4977_31 e c = .matchesText ↔ applies check_78f151ec4977_31 e c :=
  matches_iff check_78f151ec4977_31 e c
example : tests check_78f151ec4977_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第三十五条（节选）　本市支持持有境外职业资格的人才来津工作或者开展交流合作。
支持事项
-/
def check_78f151ec4977_35 : Rule := ⟨.support, "本市", none, "持有境外职业资格的人才来津工作或者开展交流合作"⟩
theorem rule_78f151ec4977_35 (e : Evidence) (c : Claim) :
    review check_78f151ec4977_35 e c = .matchesText ↔ applies check_78f151ec4977_35 e c :=
  matches_iff check_78f151ec4977_35 e c
example : tests check_78f151ec4977_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第五十四条（节选）　鼓励保险机构开发推出覆盖研发、创业以及人才健康等领域的保险产品。
鼓励事项
-/
def check_78f151ec4977_54 : Rule := ⟨.encourage, "", none, "保险机构开发推出覆盖研发、创业以及人才健康等领域的保险产品"⟩
theorem rule_78f151ec4977_54 (e : Evidence) (c : Claim) :
    review check_78f151ec4977_54 e c = .matchesText ↔ applies check_78f151ec4977_54 e c :=
  matches_iff check_78f151ec4977_54 e c
example : tests check_78f151ec4977_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第六十条（节选）　鼓励专业化、国际化的社会组织和民间力量参与人文交流具体项目运作。
鼓励事项
-/
def check_f1fa9058ea0b_60 : Rule := ⟨.encourage, "", none, "专业化、国际化的社会组织和民间力量参与人文交流具体项目运作"⟩
theorem rule_f1fa9058ea0b_60 (e : Evidence) (c : Claim) :
    review check_f1fa9058ea0b_60 e c = .matchesText ↔ applies check_f1fa9058ea0b_60 e c :=
  matches_iff check_f1fa9058ea0b_60 e c
example : tests check_f1fa9058ea0b_60 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第三十四条（节选）　鼓励律师事务所、仲裁机构、调解组织、公证机构等法律服务机构为会展活动提供高效、专业的法律服务。
鼓励事项
-/
def check_cadd6af4b158_34 : Rule := ⟨.encourage, "", none, "律师事务所、仲裁机构、调解组织、公证机构等法律服务机构为会展活动提供高效、专业的法律服务"⟩
theorem rule_cadd6af4b158_34 (e : Evidence) (c : Claim) :
    review check_cadd6af4b158_34 e c = .matchesText ↔ applies check_cadd6af4b158_34 e c :=
  matches_iff check_cadd6af4b158_34 e c
example : tests check_cadd6af4b158_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第十五条（节选）　本市鼓励引导各类投资主体投资商业及其相关产业。
鼓励事项
-/
def check_40171d116b14_15 : Rule := ⟨.encourage, "本市", none, "引导各类投资主体投资商业及其相关产业"⟩
theorem rule_40171d116b14_15 (e : Evidence) (c : Claim) :
    review check_40171d116b14_15 e c = .matchesText ↔ applies check_40171d116b14_15 e c :=
  matches_iff check_40171d116b14_15 e c
example : tests check_40171d116b14_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第二十四条（节选）　本市鼓励金融机构开展动产、仓单、商铺经营权、租赁权等质押融资。
鼓励事项
-/
def check_40171d116b14_24 : Rule := ⟨.encourage, "本市", none, "金融机构开展动产、仓单、商铺经营权、租赁权等质押融资"⟩
theorem rule_40171d116b14_24 (e : Evidence) (c : Claim) :
    review check_40171d116b14_24 e c = .matchesText ↔ applies check_40171d116b14_24 e c :=
  matches_iff check_40171d116b14_24 e c
example : tests check_40171d116b14_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第二十五条（节选）　鼓励商业企业面向高等学校、中等职业学校提供实习、实训岗位；
鼓励事项
-/
def check_40171d116b14_25 : Rule := ⟨.encourage, "", none, "商业企业面向高等学校、中等职业学校提供实习、实训岗位"⟩
theorem rule_40171d116b14_25 (e : Evidence) (c : Claim) :
    review check_40171d116b14_25 e c = .matchesText ↔ applies check_40171d116b14_25 e c :=
  matches_iff check_40171d116b14_25 e c
example : tests check_40171d116b14_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第三十九条（节选）　鼓励、支持符合条件的大数据企业依法进入资本市场融资。
鼓励与支持事项
-/
def check_2523c83fab3b_39 : Rule := ⟨.both, "", some "符合条件的", "大数据企业依法进入资本市场融资"⟩
theorem rule_2523c83fab3b_39 (e : Evidence) (c : Claim) :
    review check_2523c83fab3b_39 e c = .matchesText ↔ applies check_2523c83fab3b_39 e c :=
  matches_iff check_2523c83fab3b_39 e c
example : tests check_2523c83fab3b_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第四十四条（节选）　鼓励引进国际和国家级大数据科研机构在本市设立研发中心。
鼓励事项
-/
def check_2523c83fab3b_44 : Rule := ⟨.encourage, "", none, "引进国际和国家级大数据科研机构在本市设立研发中心"⟩
theorem rule_2523c83fab3b_44 (e : Evidence) (c : Claim) :
    review check_2523c83fab3b_44 e c = .matchesText ↔ applies check_2523c83fab3b_44 e c :=
  matches_iff check_2523c83fab3b_44 e c
example : tests check_2523c83fab3b_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第十条（节选）　本市鼓励企业、高等学校、科研院所、社会组织、个人等各类主体在天开高教科创园开展创新创业活动。
鼓励事项
-/
def check_02801c824f6b_10 : Rule := ⟨.encourage, "本市", none, "企业、高等学校、科研院所、社会组织、个人等各类主体在天开高教科创园开展创新创业活动"⟩
theorem rule_02801c824f6b_10 (e : Evidence) (c : Claim) :
    review check_02801c824f6b_10 e c = .matchesText ↔ applies check_02801c824f6b_10 e c :=
  matches_iff check_02801c824f6b_10 e c
example : tests check_02801c824f6b_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第十一条（节选）　鼓励企业、高等学校、科研院所、学术团体、行业协会等对在天开高教科创园建设和发展中作出贡献的单位和个人给予奖励。
鼓励事项
-/
def check_02801c824f6b_11 : Rule := ⟨.encourage, "", none, "企业、高等学校、科研院所、学术团体、行业协会等对在天开高教科创园建设和发展中作出贡献的单位和个人给予奖励"⟩
theorem rule_02801c824f6b_11 (e : Evidence) (c : Claim) :
    review check_02801c824f6b_11 e c = .matchesText ↔ applies check_02801c824f6b_11 e c :=
  matches_iff check_02801c824f6b_11 e c
example : tests check_02801c824f6b_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第二十条（节选）　支持高等学校、科研院所和企业等将科学仪器和实验设施面向社会开放服务。
支持事项
-/
def check_02801c824f6b_20 : Rule := ⟨.support, "", none, "高等学校、科研院所和企业等将科学仪器和实验设施面向社会开放服务"⟩
theorem rule_02801c824f6b_20 (e : Evidence) (c : Claim) :
    review check_02801c824f6b_20 e c = .matchesText ↔ applies check_02801c824f6b_20 e c :=
  matches_iff check_02801c824f6b_20 e c
example : tests check_02801c824f6b_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第二十七条（节选）　支持企业、高等学校、科研院所将其科技成果进场交易。
支持事项
-/
def check_02801c824f6b_27 : Rule := ⟨.support, "", none, "企业、高等学校、科研院所将其科技成果进场交易"⟩
theorem rule_02801c824f6b_27 (e : Evidence) (c : Claim) :
    review check_02801c824f6b_27 e c = .matchesText ↔ applies check_02801c824f6b_27 e c :=
  matches_iff check_02801c824f6b_27 e c
example : tests check_02801c824f6b_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第二十八条（节选）　支持专业化技术转移机构为天开高教科创园提供技术经纪、科技成果评价、技术产权股权交易等服务。
支持事项
-/
def check_02801c824f6b_28 : Rule := ⟨.support, "", none, "专业化技术转移机构为天开高教科创园提供技术经纪、科技成果评价、技术产权股权交易等服务"⟩
theorem rule_02801c824f6b_28 (e : Evidence) (c : Claim) :
    review check_02801c824f6b_28 e c = .matchesText ↔ applies check_02801c824f6b_28 e c :=
  matches_iff check_02801c824f6b_28 e c
example : tests check_02801c824f6b_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第三十七条（节选）　支持在天开高教科创园组建高级职称评审委员会。
支持事项
-/
def check_02801c824f6b_37 : Rule := ⟨.support, "", none, "在天开高教科创园组建高级职称评审委员会"⟩
theorem rule_02801c824f6b_37 (e : Evidence) (c : Claim) :
    review check_02801c824f6b_37 e c = .matchesText ↔ applies check_02801c824f6b_37 e c :=
  matches_iff check_02801c824f6b_37 e c
example : tests check_02801c824f6b_37 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第四十八条（节选）　支持符合条件的天开高教科创园企业在境内外多层次资本市场开展挂牌上市、发行债券、并购重组、再融资等活动。
支持事项
-/
def check_02801c824f6b_48 : Rule := ⟨.support, "", some "符合条件的", "天开高教科创园企业在境内外多层次资本市场开展挂牌上市、发行债券、并购重组、再融资等活动"⟩
theorem rule_02801c824f6b_48 (e : Evidence) (c : Claim) :
    review check_02801c824f6b_48 e c = .matchesText ↔ applies check_02801c824f6b_48 e c :=
  matches_iff check_02801c824f6b_48 e c
example : tests check_02801c824f6b_48 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第五十二条（节选）　支持天开高教科创园在规划、土地、不动产登记等政策创新方面先行先试。
支持事项
-/
def check_02801c824f6b_52 : Rule := ⟨.support, "", none, "天开高教科创园在规划、土地、不动产登记等政策创新方面先行先试"⟩
theorem rule_02801c824f6b_52 (e : Evidence) (c : Claim) :
    review check_02801c824f6b_52 e c = .matchesText ↔ applies check_02801c824f6b_52 e c :=
  matches_iff check_02801c824f6b_52 e c
example : tests check_02801c824f6b_52 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第二十六条（节选）　鼓励第三方机构开展智能制造能力成熟度评估。
鼓励事项
-/
def check_e318fffd971c_26 : Rule := ⟨.encourage, "", none, "第三方机构开展智能制造能力成熟度评估"⟩
theorem rule_e318fffd971c_26 (e : Evidence) (c : Claim) :
    review check_e318fffd971c_26 e c = .matchesText ↔ applies check_e318fffd971c_26 e c :=
  matches_iff check_e318fffd971c_26 e c
example : tests check_e318fffd971c_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第三十一条（节选）　鼓励金融机构为产业链上下游企业提供供应链融资服务。
鼓励事项
-/
def check_e318fffd971c_31 : Rule := ⟨.encourage, "", none, "金融机构为产业链上下游企业提供供应链融资服务"⟩
theorem rule_e318fffd971c_31 (e : Evidence) (c : Claim) :
    review check_e318fffd971c_31 e c = .matchesText ↔ applies check_e318fffd971c_31 e c :=
  matches_iff check_e318fffd971c_31 e c
example : tests check_e318fffd971c_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第三十二条（节选）　支持智能制造装备等制造业融资租赁债权资产证券化。
支持事项
-/
def check_e318fffd971c_32 : Rule := ⟨.support, "", none, "智能制造装备等制造业融资租赁债权资产证券化"⟩
theorem rule_e318fffd971c_32 (e : Evidence) (c : Claim) :
    review check_e318fffd971c_32 e c = .matchesText ↔ applies check_e318fffd971c_32 e c :=
  matches_iff check_e318fffd971c_32 e c
example : tests check_e318fffd971c_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第六条（节选）　鼓励和支持智能网联汽车相关行业协会、商会、产业与技术联盟等社会组织的建设和发展。
鼓励与支持事项
-/
def check_2deb94a4c7e5_6 : Rule := ⟨.both, "", none, "智能网联汽车相关行业协会、商会、产业与技术联盟等社会组织的建设和发展"⟩
theorem rule_2deb94a4c7e5_6 (e : Evidence) (c : Claim) :
    review check_2deb94a4c7e5_6 e c = .matchesText ↔ applies check_2deb94a4c7e5_6 e c :=
  matches_iff check_2deb94a4c7e5_6 e c
example : tests check_2deb94a4c7e5_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第十条（节选）　鼓励智能网联汽车领域的国家、市科技重大专项和重点研发计划项目研究成果在本市产业化应用。
鼓励事项
-/
def check_2deb94a4c7e5_10 : Rule := ⟨.encourage, "", none, "智能网联汽车领域的国家、市科技重大专项和重点研发计划项目研究成果在本市产业化应用"⟩
theorem rule_2deb94a4c7e5_10 (e : Evidence) (c : Claim) :
    review check_2deb94a4c7e5_10 e c = .matchesText ↔ applies check_2deb94a4c7e5_10 e c :=
  matches_iff check_2deb94a4c7e5_10 e c
example : tests check_2deb94a4c7e5_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第十条（节选）　本市支持天使投资、创业投资等机构投资初创期科技企业和高投入、高风险、高产出的科技成果转化项目。
支持事项
-/
def check_6fa23c517bf7_10 : Rule := ⟨.support, "本市", none, "天使投资、创业投资等机构投资初创期科技企业和高投入、高风险、高产出的科技成果转化项目"⟩
theorem rule_6fa23c517bf7_10 (e : Evidence) (c : Claim) :
    review check_6fa23c517bf7_10 e c = .matchesText ↔ applies check_6fa23c517bf7_10 e c :=
  matches_iff check_6fa23c517bf7_10 e c
example : tests check_6fa23c517bf7_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第十四条（节选）　鼓励利用非财政资金设立的科技项目的承担者提交相关科技报告。
鼓励事项
-/
def check_6fa23c517bf7_14 : Rule := ⟨.encourage, "", none, "利用非财政资金设立的科技项目的承担者提交相关科技报告"⟩
theorem rule_6fa23c517bf7_14 (e : Evidence) (c : Claim) :
    review check_6fa23c517bf7_14 e c = .matchesText ↔ applies check_6fa23c517bf7_14 e c :=
  matches_iff check_6fa23c517bf7_14 e c
example : tests check_6fa23c517bf7_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第三十一条（节选）　支持国有企业职工通过兼职或者离岗创业从事科技成果转化活动。
支持事项
-/
def check_6fa23c517bf7_31 : Rule := ⟨.support, "", none, "国有企业职工通过兼职或者离岗创业从事科技成果转化活动"⟩
theorem rule_6fa23c517bf7_31 (e : Evidence) (c : Claim) :
    review check_6fa23c517bf7_31 e c = .matchesText ↔ applies check_6fa23c517bf7_31 e c :=
  matches_iff check_6fa23c517bf7_31 e c
example : tests check_6fa23c517bf7_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第四十条（节选）　本市支持创办以科技成果转化为主要内容、专业服务水平高、创新资源配置优、产业辐射带动作用强的科技企业孵化机构。
支持事项
-/
def check_6fa23c517bf7_40 : Rule := ⟨.support, "本市", none, "创办以科技成果转化为主要内容、专业服务水平高、创新资源配置优、产业辐射带动作用强的科技企业孵化机构"⟩
theorem rule_6fa23c517bf7_40 (e : Evidence) (c : Claim) :
    review check_6fa23c517bf7_40 e c = .matchesText ↔ applies check_6fa23c517bf7_40 e c :=
  matches_iff check_6fa23c517bf7_40 e c
example : tests check_6fa23c517bf7_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第七条（节选）　鼓励对全民健身事业提供捐赠和赞助。
鼓励事项
-/
def check_ccea61a72eec_7 : Rule := ⟨.encourage, "", none, "对全民健身事业提供捐赠和赞助"⟩
theorem rule_ccea61a72eec_7 (e : Evidence) (c : Claim) :
    review check_ccea61a72eec_7 e c = .matchesText ↔ applies check_ccea61a72eec_7 e c :=
  matches_iff check_ccea61a72eec_7 e c
example : tests check_ccea61a72eec_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第十五条（节选）　鼓励各类单项、行业和人群体育协会承接或者举办有体育爱好者广泛参与的专项体育赛事。
鼓励事项
-/
def check_ccea61a72eec_15 : Rule := ⟨.encourage, "", none, "各类单项、行业和人群体育协会承接或者举办有体育爱好者广泛参与的专项体育赛事"⟩
theorem rule_ccea61a72eec_15 (e : Evidence) (c : Claim) :
    review check_ccea61a72eec_15 e c = .matchesText ↔ applies check_ccea61a72eec_15 e c :=
  matches_iff check_ccea61a72eec_15 e c
example : tests check_ccea61a72eec_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第十六条（节选）　本市支持社会体育指导员向公众传授健身技能、组织健身活动、普及科学健身知识。
支持事项
-/
def check_ccea61a72eec_16 : Rule := ⟨.support, "本市", none, "社会体育指导员向公众传授健身技能、组织健身活动、普及科学健身知识"⟩
theorem rule_ccea61a72eec_16 (e : Evidence) (c : Claim) :
    review check_ccea61a72eec_16 e c = .matchesText ↔ applies check_ccea61a72eec_16 e c :=
  matches_iff check_ccea61a72eec_16 e c
example : tests check_ccea61a72eec_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第三十二条（节选）　鼓励民办学校体育场地设施向公众开放。
鼓励事项
-/
def check_ccea61a72eec_32 : Rule := ⟨.encourage, "", none, "民办学校体育场地设施向公众开放"⟩
theorem rule_ccea61a72eec_32 (e : Evidence) (c : Claim) :
    review check_ccea61a72eec_32 e c = .matchesText ↔ applies check_ccea61a72eec_32 e c :=
  matches_iff check_ccea61a72eec_32 e c
example : tests check_ccea61a72eec_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第三十三条（节选）　鼓励利用商业性体育设施承办全民健身公益活动。
鼓励事项
-/
def check_ccea61a72eec_33 : Rule := ⟨.encourage, "", none, "利用商业性体育设施承办全民健身公益活动"⟩
theorem rule_ccea61a72eec_33 (e : Evidence) (c : Claim) :
    review check_ccea61a72eec_33 e c = .matchesText ↔ applies check_ccea61a72eec_33 e c :=
  matches_iff check_ccea61a72eec_33 e c
example : tests check_ccea61a72eec_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第四十六条（节选）　本市鼓励全民健身活动的组织者、健身场所管理者依法投保有关责任保险。
鼓励事项
-/
def check_ccea61a72eec_46 : Rule := ⟨.encourage, "本市", none, "全民健身活动的组织者、健身场所管理者依法投保有关责任保险"⟩
theorem rule_ccea61a72eec_46 (e : Evidence) (c : Claim) :
    review check_ccea61a72eec_46 e c = .matchesText ↔ applies check_ccea61a72eec_46 e c :=
  matches_iff check_ccea61a72eec_46 e c
example : tests check_ccea61a72eec_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第六条（节选）　鼓励国家机关、企业事业单位和其他组织开展本单位全民阅读活动。
鼓励事项
-/
def check_9bfd96fc31c7_6 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他组织开展本单位全民阅读活动"⟩
theorem rule_9bfd96fc31c7_6 (e : Evidence) (c : Claim) :
    review check_9bfd96fc31c7_6 e c = .matchesText ↔ applies check_9bfd96fc31c7_6 e c :=
  matches_iff check_9bfd96fc31c7_6 e c
example : tests check_9bfd96fc31c7_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第十四条（节选）　鼓励国家机关、企业事业单位和社会组织根据自身特点和条件创办品牌阅读活动。
鼓励事项
-/
def check_9bfd96fc31c7_14 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和社会组织根据自身特点和条件创办品牌阅读活动"⟩
theorem rule_9bfd96fc31c7_14 (e : Evidence) (c : Claim) :
    review check_9bfd96fc31c7_14 e c = .matchesText ↔ applies check_9bfd96fc31c7_14 e c :=
  matches_iff check_9bfd96fc31c7_14 e c
example : tests check_9bfd96fc31c7_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第十八条（节选）　鼓励和支持开展数字阅读、有声阅读、视频阅读、云课堂等多媒体阅读活动。
鼓励与支持事项
-/
def check_9bfd96fc31c7_18 : Rule := ⟨.both, "", none, "开展数字阅读、有声阅读、视频阅读、云课堂等多媒体阅读活动"⟩
theorem rule_9bfd96fc31c7_18 (e : Evidence) (c : Claim) :
    review check_9bfd96fc31c7_18 e c = .matchesText ↔ applies check_9bfd96fc31c7_18 e c :=
  matches_iff check_9bfd96fc31c7_18 e c
example : tests check_9bfd96fc31c7_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第十九条（节选）　鼓励高等学校和相关科研机构开展阅读推广理论研究。
鼓励事项
-/
def check_9bfd96fc31c7_19 : Rule := ⟨.encourage, "", none, "高等学校和相关科研机构开展阅读推广理论研究"⟩
theorem rule_9bfd96fc31c7_19 (e : Evidence) (c : Claim) :
    review check_9bfd96fc31c7_19 e c = .matchesText ↔ applies check_9bfd96fc31c7_19 e c :=
  matches_iff check_9bfd96fc31c7_19 e c
example : tests check_9bfd96fc31c7_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第二十条（节选）　鼓励出版弘扬中华优秀传统文化、普及科学知识以及具有本市历史文化内涵和地方特色的出版物。
鼓励事项
-/
def check_9bfd96fc31c7_20 : Rule := ⟨.encourage, "", none, "出版弘扬中华优秀传统文化、普及科学知识以及具有本市历史文化内涵和地方特色的出版物"⟩
theorem rule_9bfd96fc31c7_20 (e : Evidence) (c : Claim) :
    review check_9bfd96fc31c7_20 e c = .matchesText ↔ applies check_9bfd96fc31c7_20 e c :=
  matches_iff check_9bfd96fc31c7_20 e c
example : tests check_9bfd96fc31c7_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第二十六条（节选）　支持社会资金用于扶持公益性阅读组织、培育阅读推广人、帮助特殊和困难群体阅读等活动。
支持事项
-/
def check_9bfd96fc31c7_26 : Rule := ⟨.support, "", none, "社会资金用于扶持公益性阅读组织、培育阅读推广人、帮助特殊和困难群体阅读等活动"⟩
theorem rule_9bfd96fc31c7_26 (e : Evidence) (c : Claim) :
    review check_9bfd96fc31c7_26 e c = .matchesText ↔ applies check_9bfd96fc31c7_26 e c :=
  matches_iff check_9bfd96fc31c7_26 e c
example : tests check_9bfd96fc31c7_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第十九条（节选）　本市鼓励公共文化设施管理单位投保公众责任险。
鼓励事项
-/
def check_41fc1e2ce7db_19 : Rule := ⟨.encourage, "本市", none, "公共文化设施管理单位投保公众责任险"⟩
theorem rule_41fc1e2ce7db_19 (e : Evidence) (c : Claim) :
    review check_41fc1e2ce7db_19 e c = .matchesText ↔ applies check_41fc1e2ce7db_19 e c :=
  matches_iff check_41fc1e2ce7db_19 e c
example : tests check_41fc1e2ce7db_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第二十九条（节选）　本市鼓励和支持机关、学校、企业事业单位的文化体育设施向公众开放。
鼓励与支持事项
-/
def check_41fc1e2ce7db_29 : Rule := ⟨.both, "本市", none, "机关、学校、企业事业单位的文化体育设施向公众开放"⟩
theorem rule_41fc1e2ce7db_29 (e : Evidence) (c : Claim) :
    review check_41fc1e2ce7db_29 e c = .matchesText ↔ applies check_41fc1e2ce7db_29 e c :=
  matches_iff check_41fc1e2ce7db_29 e c
example : tests check_41fc1e2ce7db_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第三十五条（节选）　鼓励和支持开展中华优秀传统文化、爱国主义影片等进校园活动。
鼓励与支持事项
-/
def check_41fc1e2ce7db_35 : Rule := ⟨.both, "", none, "开展中华优秀传统文化、爱国主义影片等进校园活动"⟩
theorem rule_41fc1e2ce7db_35 (e : Evidence) (c : Claim) :
    review check_41fc1e2ce7db_35 e c = .matchesText ↔ applies check_41fc1e2ce7db_35 e c :=
  matches_iff check_41fc1e2ce7db_35 e c
example : tests check_41fc1e2ce7db_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第四十九条（节选）　鼓励和支持文化专业人员、高校毕业生和志愿者到基层从事公共文化服务工作。
鼓励与支持事项
-/
def check_41fc1e2ce7db_49 : Rule := ⟨.both, "", none, "文化专业人员、高校毕业生和志愿者到基层从事公共文化服务工作"⟩
theorem rule_41fc1e2ce7db_49 (e : Evidence) (c : Claim) :
    review check_41fc1e2ce7db_49 e c = .matchesText ↔ applies check_41fc1e2ce7db_49 e c :=
  matches_iff check_41fc1e2ce7db_49 e c
example : tests check_41fc1e2ce7db_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第三十四条（节选）　鼓励在大型住宅区、公共建筑群、大型商业综合体、大型公共文化场所和建筑高度超过百米的公共建筑建设高于国家标准的公共消防设施和建筑消防设施。
鼓励事项
-/
def check_dfe24e93943f_34 : Rule := ⟨.encourage, "", none, "在大型住宅区、公共建筑群、大型商业综合体、大型公共文化场所和建筑高度超过百米的公共建筑建设高于国家标准的公共消防设施和建筑消防设施"⟩
theorem rule_dfe24e93943f_34 (e : Evidence) (c : Claim) :
    review check_dfe24e93943f_34 e c = .matchesText ↔ applies check_dfe24e93943f_34 e c :=
  matches_iff check_dfe24e93943f_34 e c
example : tests check_dfe24e93943f_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第六条（节选）　本市鼓励自然人、法人和其他组织以多种方式参与公园建设和管理。
鼓励事项
-/
def check_f36e820925ef_6 : Rule := ⟨.encourage, "本市", none, "自然人、法人和其他组织以多种方式参与公园建设和管理"⟩
theorem rule_f36e820925ef_6 (e : Evidence) (c : Claim) :
    review check_f36e820925ef_6 e c = .matchesText ↔ applies check_f36e820925ef_6 e c :=
  matches_iff check_f36e820925ef_6 e c
example : tests check_f36e820925ef_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第二十九条（节选）　本市鼓励爱园护绿志愿服务活动。
鼓励事项
-/
def check_f36e820925ef_29 : Rule := ⟨.encourage, "本市", none, "爱园护绿志愿服务活动"⟩
theorem rule_f36e820925ef_29 (e : Evidence) (c : Claim) :
    review check_f36e820925ef_29 e c = .matchesText ↔ applies check_f36e820925ef_29 e c :=
  matches_iff check_f36e820925ef_29 e c
example : tests check_f36e820925ef_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第二十二条（节选）　支持养老机构向社区延伸服务。
支持事项
-/
def check_c1f051990a50_22 : Rule := ⟨.support, "", none, "养老机构向社区延伸服务"⟩
theorem rule_c1f051990a50_22 (e : Evidence) (c : Claim) :
    review check_c1f051990a50_22 e c = .matchesText ↔ applies check_c1f051990a50_22 e c :=
  matches_iff check_c1f051990a50_22 e c
example : tests check_c1f051990a50_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第二十三条（节选）　鼓励和支持利用社区公共服务设施和社会场所组织开展适合老年人的群众性文化体育娱乐、老年教育活动。
鼓励与支持事项
-/
def check_c1f051990a50_23 : Rule := ⟨.both, "", none, "利用社区公共服务设施和社会场所组织开展适合老年人的群众性文化体育娱乐、老年教育活动"⟩
theorem rule_c1f051990a50_23 (e : Evidence) (c : Claim) :
    review check_c1f051990a50_23 e c = .matchesText ↔ applies check_c1f051990a50_23 e c :=
  matches_iff check_c1f051990a50_23 e c
example : tests check_c1f051990a50_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第二十九条（节选）　鼓励社会力量兴办的养老机构收住失能半失能老年人。
鼓励事项
-/
def check_c1f051990a50_29 : Rule := ⟨.encourage, "", none, "社会力量兴办的养老机构收住失能半失能老年人"⟩
theorem rule_c1f051990a50_29 (e : Evidence) (c : Claim) :
    review check_c1f051990a50_29 e c = .matchesText ↔ applies check_c1f051990a50_29 e c :=
  matches_iff check_c1f051990a50_29 e c
example : tests check_c1f051990a50_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第三十八条（节选）　鼓励和支持符合条件的执业医师、注册护士到养老机构设立的医疗机构执业。
鼓励与支持事项
-/
def check_c1f051990a50_38 : Rule := ⟨.both, "", some "符合条件的", "执业医师、注册护士到养老机构设立的医疗机构执业"⟩
theorem rule_c1f051990a50_38 (e : Evidence) (c : Claim) :
    review check_c1f051990a50_38 e c = .matchesText ↔ applies check_c1f051990a50_38 e c :=
  matches_iff check_c1f051990a50_38 e c
example : tests check_c1f051990a50_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第六条（节选）　鼓励用农业机械化手段提高农业资源循环利用和生态环境保护水平。
鼓励事项
-/
def check_140d55b85f46_6 : Rule := ⟨.encourage, "", none, "用农业机械化手段提高农业资源循环利用和生态环境保护水平"⟩
theorem rule_140d55b85f46_6 (e : Evidence) (c : Claim) :
    review check_140d55b85f46_6 e c = .matchesText ↔ applies check_140d55b85f46_6 e c :=
  matches_iff check_140d55b85f46_6 e c
example : tests check_140d55b85f46_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第九条（节选）　支持农业机械生产者开展农业机械装备领域的关键共性核心技术研究和新型智能高效农业机械装备研究开发。
支持事项
-/
def check_140d55b85f46_9 : Rule := ⟨.support, "", none, "农业机械生产者开展农业机械装备领域的关键共性核心技术研究和新型智能高效农业机械装备研究开发"⟩
theorem rule_140d55b85f46_9 (e : Evidence) (c : Claim) :
    review check_140d55b85f46_9 e c = .matchesText ↔ applies check_140d55b85f46_9 e c :=
  matches_iff check_140d55b85f46_9 e c
example : tests check_140d55b85f46_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第十五条（节选）　本市鼓励和支持企业、科研机构、农业生产经营组织等引进高水平农业机械化人才。
鼓励与支持事项
-/
def check_140d55b85f46_15 : Rule := ⟨.both, "本市", none, "企业、科研机构、农业生产经营组织等引进高水平农业机械化人才"⟩
theorem rule_140d55b85f46_15 (e : Evidence) (c : Claim) :
    review check_140d55b85f46_15 e c = .matchesText ↔ applies check_140d55b85f46_15 e c :=
  matches_iff check_140d55b85f46_15 e c
example : tests check_140d55b85f46_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第三十一条（节选）　支持统筹利用相关专项资金和优惠政策进行农业机械关键核心技术研发和应用。
支持事项
-/
def check_140d55b85f46_31 : Rule := ⟨.support, "", none, "统筹利用相关专项资金和优惠政策进行农业机械关键核心技术研发和应用"⟩
theorem rule_140d55b85f46_31 (e : Evidence) (c : Claim) :
    review check_140d55b85f46_31 e c = .matchesText ↔ applies check_140d55b85f46_31 e c :=
  matches_iff check_140d55b85f46_31 e c
example : tests check_140d55b85f46_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第三条（节选）　鼓励社会各类组织和个人为农民专业合作社发展提供服务。
鼓励事项
-/
def check_d0155772349b_3 : Rule := ⟨.encourage, "", none, "社会各类组织和个人为农民专业合作社发展提供服务"⟩
theorem rule_d0155772349b_3 (e : Evidence) (c : Claim) :
    review check_d0155772349b_3 e c = .matchesText ↔ applies check_d0155772349b_3 e c :=
  matches_iff check_d0155772349b_3 e c
example : tests check_d0155772349b_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第十五条（节选）　鼓励农民专业合作社之间开展合作经营。
鼓励事项
-/
def check_d0155772349b_15 : Rule := ⟨.encourage, "", none, "农民专业合作社之间开展合作经营"⟩
theorem rule_d0155772349b_15 (e : Evidence) (c : Claim) :
    review check_d0155772349b_15 e c = .matchesText ↔ applies check_d0155772349b_15 e c :=
  matches_iff check_d0155772349b_15 e c
example : tests check_d0155772349b_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第二十三条（节选）　鼓励金融机构面向农民专业合作社开展农业订单、农用生产设施、农业机械、土地承包经营权、林权、水域滩涂使用权等抵押、质押贷款业务。
鼓励事项
-/
def check_d0155772349b_23 : Rule := ⟨.encourage, "", none, "金融机构面向农民专业合作社开展农业订单、农用生产设施、农业机械、土地承包经营权、林权、水域滩涂使用权等抵押、质押贷款业务"⟩
theorem rule_d0155772349b_23 (e : Evidence) (c : Claim) :
    review check_d0155772349b_23 e c = .matchesText ↔ applies check_d0155772349b_23 e c :=
  matches_iff check_d0155772349b_23 e c
example : tests check_d0155772349b_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第三十二条（节选）　鼓励和支持超市、农产品批发市场等商业企业在市场信息、加工包装技术、储运、产品价格、摊位费收取等方面给农民专业合作社提供服务和优惠。
鼓励与支持事项
-/
def check_d0155772349b_32 : Rule := ⟨.both, "", none, "超市、农产品批发市场等商业企业在市场信息、加工包装技术、储运、产品价格、摊位费收取等方面给农民专业合作社提供服务和优惠"⟩
theorem rule_d0155772349b_32 (e : Evidence) (c : Claim) :
    review check_d0155772349b_32 e c = .matchesText ↔ applies check_d0155772349b_32 e c :=
  matches_iff check_d0155772349b_32 e c
example : tests check_d0155772349b_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第十五条（节选）　支持华侨、华侨投资设立的企业和华侨社会组织进行专利申请、商标注册、著作权登记以及知识产权评估、交易等活动。
支持事项
-/
def check_afcb3a1cbe7d_15 : Rule := ⟨.support, "", none, "华侨、华侨投资设立的企业和华侨社会组织进行专利申请、商标注册、著作权登记以及知识产权评估、交易等活动"⟩
theorem rule_afcb3a1cbe7d_15 (e : Evidence) (c : Claim) :
    review check_afcb3a1cbe7d_15 e c = .matchesText ↔ applies check_afcb3a1cbe7d_15 e c :=
  matches_iff check_afcb3a1cbe7d_15 e c
example : tests check_afcb3a1cbe7d_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第二十一条（节选）　鼓励和支持华侨、华侨投资设立的企业和华侨社会组织依法自愿参与公益事业和慈善活动。
鼓励与支持事项
-/
def check_afcb3a1cbe7d_21 : Rule := ⟨.both, "", none, "华侨、华侨投资设立的企业和华侨社会组织依法自愿参与公益事业和慈善活动"⟩
theorem rule_afcb3a1cbe7d_21 (e : Evidence) (c : Claim) :
    review check_afcb3a1cbe7d_21 e c = .matchesText ↔ applies check_afcb3a1cbe7d_21 e c :=
  matches_iff check_afcb3a1cbe7d_21 e c
example : tests check_afcb3a1cbe7d_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第三十九条（节选）　鼓励当地居民、村民参与历史文化名镇、名村、街区等的保护利用。
鼓励事项
-/
def check_cb0a147a2168_39 : Rule := ⟨.encourage, "", none, "当地居民、村民参与历史文化名镇、名村、街区等的保护利用"⟩
theorem rule_cb0a147a2168_39 (e : Evidence) (c : Claim) :
    review check_cb0a147a2168_39 e c = .matchesText ↔ applies check_cb0a147a2168_39 e c :=
  matches_iff check_cb0a147a2168_39 e c
example : tests check_cb0a147a2168_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第五十六条（节选）　鼓励农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅。
鼓励事项
-/
def check_a4b35057b5bb_56 : Rule := ⟨.encourage, "", none, "农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅"⟩
theorem rule_a4b35057b5bb_56 (e : Evidence) (c : Claim) :
    review check_a4b35057b5bb_56 e c = .matchesText ↔ applies check_a4b35057b5bb_56 e c :=
  matches_iff check_a4b35057b5bb_56 e c
example : tests check_a4b35057b5bb_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第十条（节选）　鼓励单位和个人对非法金融活动进行投诉和举报。
鼓励事项
-/
def check_c6df7d35eabf_10 : Rule := ⟨.encourage, "", none, "单位和个人对非法金融活动进行投诉和举报"⟩
theorem rule_c6df7d35eabf_10 (e : Evidence) (c : Claim) :
    review check_c6df7d35eabf_10 e c = .matchesText ↔ applies check_c6df7d35eabf_10 e c :=
  matches_iff check_c6df7d35eabf_10 e c
example : tests check_c6df7d35eabf_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第三条（节选）　鼓励职工自愿参加个人储蓄性养老保险。
鼓励事项
-/
def check_8f06f2d45a09_3 : Rule := ⟨.encourage, "", none, "职工自愿参加个人储蓄性养老保险"⟩
theorem rule_8f06f2d45a09_3 (e : Evidence) (c : Claim) :
    review check_8f06f2d45a09_3 e c = .matchesText ↔ applies check_8f06f2d45a09_3 e c :=
  matches_iff check_8f06f2d45a09_3 e c
example : tests check_8f06f2d45a09_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第四十六条（节选）　支持有条件的医疗机构建设产医研用深度融合的研究型医院或者示范性研究型病房。
支持事项
-/
def check_1b004e01d568_46 : Rule := ⟨.support, "", some "有条件的", "医疗机构建设产医研用深度融合的研究型医院或者示范性研究型病房"⟩
theorem rule_1b004e01d568_46 (e : Evidence) (c : Claim) :
    review check_1b004e01d568_46 e c = .matchesText ↔ applies check_1b004e01d568_46 e c :=
  matches_iff check_1b004e01d568_46 e c
example : tests check_1b004e01d568_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第五十六条（节选）　支持开展真实世界数据的研究和实践探索。
支持事项
-/
def check_1b004e01d568_56 : Rule := ⟨.support, "", none, "开展真实世界数据的研究和实践探索"⟩
theorem rule_1b004e01d568_56 (e : Evidence) (c : Claim) :
    review check_1b004e01d568_56 e c = .matchesText ↔ applies check_1b004e01d568_56 e c :=
  matches_iff check_1b004e01d568_56 e c
example : tests check_1b004e01d568_56 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第六条（节选）　鼓励和支持开发、利用太阳能、风能、地热能、浅层地温能等清洁能源；
鼓励与支持事项
-/
def check_9a0d228dba15_6 : Rule := ⟨.both, "", none, "开发、利用太阳能、风能、地热能、浅层地温能等清洁能源"⟩
theorem rule_9a0d228dba15_6 (e : Evidence) (c : Claim) :
    review check_9a0d228dba15_6 e c = .matchesText ↔ applies check_9a0d228dba15_6 e c :=
  matches_iff check_9a0d228dba15_6 e c
example : tests check_9a0d228dba15_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第四十六条（节选）　鼓励提前淘汰高污染排放机动车和非道路移动机械。
鼓励事项
-/
def check_9a0d228dba15_46 : Rule := ⟨.encourage, "", none, "提前淘汰高污染排放机动车和非道路移动机械"⟩
theorem rule_9a0d228dba15_46 (e : Evidence) (c : Claim) :
    review check_9a0d228dba15_46 e c = .matchesText ↔ applies check_9a0d228dba15_46 e c :=
  matches_iff check_9a0d228dba15_46 e c
example : tests check_9a0d228dba15_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第三十八条（节选）　鼓励将具有大运河天津段文化遗产特色的经典性元素、标志性符号合理应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名。
鼓励事项
-/
def check_3456a7933764_38 : Rule := ⟨.encourage, "", none, "将具有大运河天津段文化遗产特色的经典性元素、标志性符号合理应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名"⟩
theorem rule_3456a7933764_38 (e : Evidence) (c : Claim) :
    review check_3456a7933764_38 e c = .matchesText ↔ applies check_3456a7933764_38 e c :=
  matches_iff check_3456a7933764_38 e c
example : tests check_3456a7933764_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第十九条（节选）　鼓励幼儿园接收能够适应幼儿园集体生活和教育的残疾学龄前儿童随班就读。
鼓励事项
-/
def check_14e681cbdce0_19 : Rule := ⟨.encourage, "", none, "幼儿园接收能够适应幼儿园集体生活和教育的残疾学龄前儿童随班就读"⟩
theorem rule_14e681cbdce0_19 (e : Evidence) (c : Claim) :
    review check_14e681cbdce0_19 e c = .matchesText ↔ applies check_14e681cbdce0_19 e c :=
  matches_iff check_14e681cbdce0_19 e c
example : tests check_14e681cbdce0_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第二十五条（节选）　鼓励学生的监护人投保学生人身意外伤害保险。
鼓励事项
-/
def check_3812ede41d41_25 : Rule := ⟨.encourage, "", none, "学生的监护人投保学生人身意外伤害保险"⟩
theorem rule_3812ede41d41_25 (e : Evidence) (c : Claim) :
    review check_3812ede41d41_25 e c = .matchesText ↔ applies check_3812ede41d41_25 e c :=
  matches_iff check_3812ede41d41_25 e c
example : tests check_3812ede41d41_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第五十二条（节选）　本市支持中介服务机构依法开展安全生产评价、检测、检验等社会化服务。
支持事项
-/
def check_7628bfb9f148_52 : Rule := ⟨.support, "本市", none, "中介服务机构依法开展安全生产评价、检测、检验等社会化服务"⟩
theorem rule_7628bfb9f148_52 (e : Evidence) (c : Claim) :
    review check_7628bfb9f148_52 e c = .matchesText ↔ applies check_7628bfb9f148_52 e c :=
  matches_iff check_7628bfb9f148_52 e c
example : tests check_7628bfb9f148_52 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第八条（节选）　本市鼓励和支持培养引进农业技术推广人才和农业科技人员、高等院校毕业生到基层从事农业技术推广工作。
鼓励与支持事项
-/
def check_dbe5e9489fa4_8 : Rule := ⟨.both, "本市", none, "培养引进农业技术推广人才和农业科技人员、高等院校毕业生到基层从事农业技术推广工作"⟩
theorem rule_dbe5e9489fa4_8 (e : Evidence) (c : Claim) :
    review check_dbe5e9489fa4_8 e c = .matchesText ↔ applies check_dbe5e9489fa4_8 e c :=
  matches_iff check_dbe5e9489fa4_8 e c
example : tests check_dbe5e9489fa4_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第二十六条（节选）　本市鼓励具备相应条件的技术评价机构向市场提供农业技术先进性、适用性和安全性评估论证等服务。
鼓励事项
-/
def check_dbe5e9489fa4_26 : Rule := ⟨.encourage, "本市", some "具备相应条件的", "技术评价机构向市场提供农业技术先进性、适用性和安全性评估论证等服务"⟩
theorem rule_dbe5e9489fa4_26 (e : Evidence) (c : Claim) :
    review check_dbe5e9489fa4_26 e c = .matchesText ↔ applies check_dbe5e9489fa4_26 e c :=
  matches_iff check_dbe5e9489fa4_26 e c
example : tests check_dbe5e9489fa4_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第九条（节选）　鼓励公民或者组织扶养、扶助老年人并与老年人签订亲友扶养、认亲扶养或者其他扶养、扶助协议。
鼓励事项
-/
def check_cfb3ec064d78_9 : Rule := ⟨.encourage, "", none, "公民或者组织扶养、扶助老年人并与老年人签订亲友扶养、认亲扶养或者其他扶养、扶助协议"⟩
theorem rule_cfb3ec064d78_9 (e : Evidence) (c : Claim) :
    review check_cfb3ec064d78_9 e c = .matchesText ↔ applies check_cfb3ec064d78_9 e c :=
  matches_iff check_cfb3ec064d78_9 e c
example : tests check_cfb3ec064d78_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第十条（节选）　鼓励二级及以上医疗机构对经家庭医生转诊的签约居民提供优先接诊、优先检查、优先住院等服务。
鼓励事项
-/
def check_6fb6a990c229_10 : Rule := ⟨.encourage, "", none, "二级及以上医疗机构对经家庭医生转诊的签约居民提供优先接诊、优先检查、优先住院等服务"⟩
theorem rule_6fb6a990c229_10 (e : Evidence) (c : Claim) :
    review check_6fb6a990c229_10 e c = .matchesText ↔ applies check_6fb6a990c229_10 e c :=
  matches_iff check_6fb6a990c229_10 e c
example : tests check_6fb6a990c229_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第十一条（节选）　本市鼓励和支持自然人、法人和非法人组织为家庭教育事业进行捐赠或者提供志愿服务。
鼓励与支持事项
-/
def check_c3fd5a83cc88_11 : Rule := ⟨.both, "本市", none, "自然人、法人和非法人组织为家庭教育事业进行捐赠或者提供志愿服务"⟩
theorem rule_c3fd5a83cc88_11 (e : Evidence) (c : Claim) :
    review check_c3fd5a83cc88_11 e c = .matchesText ↔ applies check_c3fd5a83cc88_11 e c :=
  matches_iff check_c3fd5a83cc88_11 e c
example : tests check_c3fd5a83cc88_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第二十六条（节选）　鼓励自然人、法人和非法人组织依法设立非营利性家庭教育服务机构。
鼓励事项
-/
def check_c3fd5a83cc88_26 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织依法设立非营利性家庭教育服务机构"⟩
theorem rule_c3fd5a83cc88_26 (e : Evidence) (c : Claim) :
    review check_c3fd5a83cc88_26 e c = .matchesText ↔ applies check_c3fd5a83cc88_26 e c :=
  matches_iff check_c3fd5a83cc88_26 e c
example : tests check_c3fd5a83cc88_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第三十七条（节选）　鼓励面向社会和本单位职工开展家庭教育指导服务。
鼓励事项
-/
def check_c3fd5a83cc88_37 : Rule := ⟨.encourage, "", none, "面向社会和本单位职工开展家庭教育指导服务"⟩
theorem rule_c3fd5a83cc88_37 (e : Evidence) (c : Claim) :
    review check_c3fd5a83cc88_37 e c = .matchesText ↔ applies check_c3fd5a83cc88_37 e c :=
  matches_iff check_c3fd5a83cc88_37 e c
example : tests check_c3fd5a83cc88_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第四十三条（节选）　鼓励社会工作者、志愿者参与学校、社区等单位开展的公益性家庭教育指导服务和实践活动。
鼓励事项
-/
def check_c3fd5a83cc88_43 : Rule := ⟨.encourage, "", none, "社会工作者、志愿者参与学校、社区等单位开展的公益性家庭教育指导服务和实践活动"⟩
theorem rule_c3fd5a83cc88_43 (e : Evidence) (c : Claim) :
    review check_c3fd5a83cc88_43 e c = .matchesText ↔ applies check_c3fd5a83cc88_43 e c :=
  matches_iff check_c3fd5a83cc88_43 e c
example : tests check_c3fd5a83cc88_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第十三条（节选）　各级人民政府鼓励和支持开展职业培训。
鼓励与支持事项
-/
def check_afe5a4bb5fd6_13 : Rule := ⟨.both, "各级人民政府", none, "开展职业培训"⟩
theorem rule_afe5a4bb5fd6_13 (e : Evidence) (c : Claim) :
    review check_afe5a4bb5fd6_13 e c = .matchesText ↔ applies check_afe5a4bb5fd6_13 e c :=
  matches_iff check_afe5a4bb5fd6_13 e c
example : tests check_afe5a4bb5fd6_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第十七条（节选）　支持在中国（天津）自由贸易试验区内开展登记确认制改革试点。
支持事项
-/
def check_7ca75783b055_17 : Rule := ⟨.support, "", none, "在中国（天津）自由贸易试验区内开展登记确认制改革试点"⟩
theorem rule_7ca75783b055_17 (e : Evidence) (c : Claim) :
    review check_7ca75783b055_17 e c = .matchesText ↔ applies check_7ca75783b055_17 e c :=
  matches_iff check_7ca75783b055_17 e c
example : tests check_7ca75783b055_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第六十九条（节选）　鼓励和支持志愿服务组织、志愿者依法有序开展市容和环境卫生管理相关的宣传动员、市容维护、环境清洁等志愿服务活动。
鼓励与支持事项
-/
def check_d33e5e249ba3_69 : Rule := ⟨.both, "", none, "志愿服务组织、志愿者依法有序开展市容和环境卫生管理相关的宣传动员、市容维护、环境清洁等志愿服务活动"⟩
theorem rule_d33e5e249ba3_69 (e : Evidence) (c : Claim) :
    review check_d33e5e249ba3_69 e c = .matchesText ↔ applies check_d33e5e249ba3_69 e c :=
  matches_iff check_d33e5e249ba3_69 e c
example : tests check_d33e5e249ba3_69 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第十八条（节选）　鼓励和支持志愿服务组织、志愿者在维护社会稳定、平安法治宣传、矛盾纠纷化解、心理健康指导等方面开展志愿服务。
鼓励与支持事项
-/
def check_28bde0b0a6f8_18 : Rule := ⟨.both, "", none, "志愿服务组织、志愿者在维护社会稳定、平安法治宣传、矛盾纠纷化解、心理健康指导等方面开展志愿服务"⟩
theorem rule_28bde0b0a6f8_18 (e : Evidence) (c : Claim) :
    review check_28bde0b0a6f8_18 e c = .matchesText ↔ applies check_28bde0b0a6f8_18 e c :=
  matches_iff check_28bde0b0a6f8_18 e c
example : tests check_28bde0b0a6f8_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第六条（节选）　鼓励农村村民个人建房采用建筑节能措施。
鼓励事项
-/
def check_733c1a1fa6bb_6 : Rule := ⟨.encourage, "", none, "农村村民个人建房采用建筑节能措施"⟩
theorem rule_733c1a1fa6bb_6 (e : Evidence) (c : Claim) :
    review check_733c1a1fa6bb_6 e c = .matchesText ↔ applies check_733c1a1fa6bb_6 e c :=
  matches_iff check_733c1a1fa6bb_6 e c
example : tests check_733c1a1fa6bb_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第二十四条（节选）　鼓励建设单位、施工单位优先使用办理产品保险的建筑节能材料和设备。
鼓励事项
-/
def check_733c1a1fa6bb_24 : Rule := ⟨.encourage, "", none, "建设单位、施工单位优先使用办理产品保险的建筑节能材料和设备"⟩
theorem rule_733c1a1fa6bb_24 (e : Evidence) (c : Claim) :
    review check_733c1a1fa6bb_24 e c = .matchesText ↔ applies check_733c1a1fa6bb_24 e c :=
  matches_iff check_733c1a1fa6bb_24 e c
example : tests check_733c1a1fa6bb_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第六条（节选）　鼓励推行建设工程质量保险制度。
鼓励事项
-/
def check_300eb0c46c61_6 : Rule := ⟨.encourage, "", none, "推行建设工程质量保险制度"⟩
theorem rule_300eb0c46c61_6 (e : Evidence) (c : Claim) :
    review check_300eb0c46c61_6 e c = .matchesText ↔ applies check_300eb0c46c61_6 e c :=
  matches_iff check_300eb0c46c61_6 e c
example : tests check_300eb0c46c61_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第二十三条（节选）　鼓励志愿者、志愿服务组织优先为未成年人、老年人、残疾人和其他有特殊困难的群体提供志愿服务；
鼓励事项
-/
def check_b53dc4842997_23 : Rule := ⟨.encourage, "", none, "志愿者、志愿服务组织优先为未成年人、老年人、残疾人和其他有特殊困难的群体提供志愿服务"⟩
theorem rule_b53dc4842997_23 (e : Evidence) (c : Claim) :
    review check_b53dc4842997_23 e c = .matchesText ↔ applies check_b53dc4842997_23 e c :=
  matches_iff check_b53dc4842997_23 e c
example : tests check_b53dc4842997_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第三十三条（节选）　鼓励企业事业单位、基层群众性自治组织和其他组织为开展志愿服务活动提供场所和其他便利条件。
鼓励事项
-/
def check_b53dc4842997_33 : Rule := ⟨.encourage, "", none, "企业事业单位、基层群众性自治组织和其他组织为开展志愿服务活动提供场所和其他便利条件"⟩
theorem rule_b53dc4842997_33 (e : Evidence) (c : Claim) :
    review check_b53dc4842997_33 e c = .matchesText ↔ applies check_b53dc4842997_33 e c :=
  matches_iff check_b53dc4842997_33 e c
example : tests check_b53dc4842997_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第二十九条（节选）　鼓励由社会力量举办的养老机构为抚恤优待对象提供优先、优惠服务。
鼓励事项
-/
def check_aa359b6e4a3e_29 : Rule := ⟨.encourage, "", none, "由社会力量举办的养老机构为抚恤优待对象提供优先、优惠服务"⟩
theorem rule_aa359b6e4a3e_29 (e : Evidence) (c : Claim) :
    review check_aa359b6e4a3e_29 e c = .matchesText ↔ applies check_aa359b6e4a3e_29 e c :=
  matches_iff check_aa359b6e4a3e_29 e c
example : tests check_aa359b6e4a3e_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第十五条（节选）　鼓励单位制定内部控制吸烟奖惩制度。
鼓励事项
-/
def check_50f9571e3ab5_15 : Rule := ⟨.encourage, "", none, "单位制定内部控制吸烟奖惩制度"⟩
theorem rule_50f9571e3ab5_15 (e : Evidence) (c : Claim) :
    review check_50f9571e3ab5_15 e c = .matchesText ↔ applies check_50f9571e3ab5_15 e c :=
  matches_iff check_50f9571e3ab5_15 e c
example : tests check_50f9571e3ab5_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第二十九条（节选）　支持引入国际国内班轮公司设立航运基地。
支持事项
-/
def check_72f30b0c0fa3_29 : Rule := ⟨.support, "", none, "引入国际国内班轮公司设立航运基地"⟩
theorem rule_72f30b0c0fa3_29 (e : Evidence) (c : Claim) :
    review check_72f30b0c0fa3_29 e c = .matchesText ↔ applies check_72f30b0c0fa3_29 e c :=
  matches_iff check_72f30b0c0fa3_29 e c
example : tests check_72f30b0c0fa3_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第三十四条（节选）　本市鼓励金融机构为航运相关企业提供融资、结算、风险管理、财务顾问、信息咨询等金融服务。
鼓励事项
-/
def check_72f30b0c0fa3_34 : Rule := ⟨.encourage, "本市", none, "金融机构为航运相关企业提供融资、结算、风险管理、财务顾问、信息咨询等金融服务"⟩
theorem rule_72f30b0c0fa3_34 (e : Evidence) (c : Claim) :
    review check_72f30b0c0fa3_34 e c = .matchesText ↔ applies check_72f30b0c0fa3_34 e c :=
  matches_iff check_72f30b0c0fa3_34 e c
example : tests check_72f30b0c0fa3_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第四十四条（节选）　鼓励航运企业以及相关机构引进各类高层次航运人才。
鼓励事项
-/
def check_72f30b0c0fa3_44 : Rule := ⟨.encourage, "", none, "航运企业以及相关机构引进各类高层次航运人才"⟩
theorem rule_72f30b0c0fa3_44 (e : Evidence) (c : Claim) :
    review check_72f30b0c0fa3_44 e c = .matchesText ↔ applies check_72f30b0c0fa3_44 e c :=
  matches_iff check_72f30b0c0fa3_44 e c
example : tests check_72f30b0c0fa3_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第四十五条（节选）　支持港航相关企业打造天津航运文化品牌。
支持事项
-/
def check_72f30b0c0fa3_45 : Rule := ⟨.support, "", none, "港航相关企业打造天津航运文化品牌"⟩
theorem rule_72f30b0c0fa3_45 (e : Evidence) (c : Claim) :
    review check_72f30b0c0fa3_45 e c = .matchesText ↔ applies check_72f30b0c0fa3_45 e c :=
  matches_iff check_72f30b0c0fa3_45 e c
example : tests check_72f30b0c0fa3_45 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第十八条（节选）　鼓励和支持开发海河观光、大运河沿线风貌游览、亲海旅游等水上旅游航线和产品。
鼓励与支持事项
-/
def check_5945dc7423fb_18 : Rule := ⟨.both, "", none, "开发海河观光、大运河沿线风貌游览、亲海旅游等水上旅游航线和产品"⟩
theorem rule_5945dc7423fb_18 (e : Evidence) (c : Claim) :
    review check_5945dc7423fb_18 e c = .matchesText ↔ applies check_5945dc7423fb_18 e c :=
  matches_iff check_5945dc7423fb_18 e c
example : tests check_5945dc7423fb_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第四十一条（节选）　鼓励社会团体、企业制定高于旅游推荐性标准相关技术要求的团体标准、企业标准。
鼓励事项
-/
def check_5945dc7423fb_41 : Rule := ⟨.encourage, "", none, "社会团体、企业制定高于旅游推荐性标准相关技术要求的团体标准、企业标准"⟩
theorem rule_5945dc7423fb_41 (e : Evidence) (c : Claim) :
    review check_5945dc7423fb_41 e c = .matchesText ↔ applies check_5945dc7423fb_41 e c :=
  matches_iff check_5945dc7423fb_41 e c
example : tests check_5945dc7423fb_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第二十条（节选）　鼓励社会团体制定高于推荐性标准相关技术要求和具有国际先进水平的团体标准。
鼓励事项
-/
def check_59b6e4cc1dc8_20 : Rule := ⟨.encourage, "", none, "社会团体制定高于推荐性标准相关技术要求和具有国际先进水平的团体标准"⟩
theorem rule_59b6e4cc1dc8_20 (e : Evidence) (c : Claim) :
    review check_59b6e4cc1dc8_20 e c = .matchesText ↔ applies check_59b6e4cc1dc8_20 e c :=
  matches_iff check_59b6e4cc1dc8_20 e c
example : tests check_59b6e4cc1dc8_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第二十二条（节选）　鼓励团体标准、企业标准通过标准信息公共服务平台向社会公开。
鼓励事项
-/
def check_59b6e4cc1dc8_22 : Rule := ⟨.encourage, "", none, "团体标准、企业标准通过标准信息公共服务平台向社会公开"⟩
theorem rule_59b6e4cc1dc8_22 (e : Evidence) (c : Claim) :
    review check_59b6e4cc1dc8_22 e c = .matchesText ↔ applies check_59b6e4cc1dc8_22 e c :=
  matches_iff check_59b6e4cc1dc8_22 e c
example : tests check_59b6e4cc1dc8_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第二十三条（节选）　鼓励社会团体公开其团体标准的全文或者主要技术内容。
鼓励事项
-/
def check_59b6e4cc1dc8_23 : Rule := ⟨.encourage, "", none, "社会团体公开其团体标准的全文或者主要技术内容"⟩
theorem rule_59b6e4cc1dc8_23 (e : Evidence) (c : Claim) :
    review check_59b6e4cc1dc8_23 e c = .matchesText ↔ applies check_59b6e4cc1dc8_23 e c :=
  matches_iff check_59b6e4cc1dc8_23 e c
example : tests check_59b6e4cc1dc8_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第二十八条（节选）　本市鼓励将标准化建设相关指标纳入创新型企业、企业技术中心、天津品牌指数等的评价工作中。
鼓励事项
-/
def check_59b6e4cc1dc8_28 : Rule := ⟨.encourage, "本市", none, "将标准化建设相关指标纳入创新型企业、企业技术中心、天津品牌指数等的评价工作中"⟩
theorem rule_59b6e4cc1dc8_28 (e : Evidence) (c : Claim) :
    review check_59b6e4cc1dc8_28 e c = .matchesText ↔ applies check_59b6e4cc1dc8_28 e c :=
  matches_iff check_59b6e4cc1dc8_28 e c
example : tests check_59b6e4cc1dc8_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第七条（节选）　鼓励和支持开展多种形式的档案领域国际交流与合作。
鼓励与支持事项
-/
def check_a01d2347a516_7 : Rule := ⟨.both, "", none, "开展多种形式的档案领域国际交流与合作"⟩
theorem rule_a01d2347a516_7 (e : Evidence) (c : Claim) :
    review check_a01d2347a516_7 e c = .matchesText ↔ applies check_a01d2347a516_7 e c :=
  matches_iff check_a01d2347a516_7 e c
example : tests check_a01d2347a516_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第二十条（节选）　鼓励单位和个人将属于其所有的对国家和社会具有重要保存价值的档案捐献给国家档案馆。
鼓励事项
-/
def check_a01d2347a516_20 : Rule := ⟨.encourage, "", none, "单位和个人将属于其所有的对国家和社会具有重要保存价值的档案捐献给国家档案馆"⟩
theorem rule_a01d2347a516_20 (e : Evidence) (c : Claim) :
    review check_a01d2347a516_20 e c = .matchesText ↔ applies check_a01d2347a516_20 e c :=
  matches_iff check_a01d2347a516_20 e c
example : tests check_a01d2347a516_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第四十五条（节选）　鼓励和支持有条件的机关、团体、企业事业单位和其他组织按照有关标准建设数字档案室。
鼓励与支持事项
-/
def check_a01d2347a516_45 : Rule := ⟨.both, "", some "有条件的", "机关、团体、企业事业单位和其他组织按照有关标准建设数字档案室"⟩
theorem rule_a01d2347a516_45 (e : Evidence) (c : Claim) :
    review check_a01d2347a516_45 e c = .matchesText ↔ applies check_a01d2347a516_45 e c :=
  matches_iff check_a01d2347a516_45 e c
example : tests check_a01d2347a516_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第二十七条（节选）　本市鼓励和支持建立植物保护社会化服务组织。
鼓励与支持事项
-/
def check_ecb1b01eda90_27 : Rule := ⟨.both, "本市", none, "建立植物保护社会化服务组织"⟩
theorem rule_ecb1b01eda90_27 (e : Evidence) (c : Claim) :
    review check_ecb1b01eda90_27 e c = .matchesText ↔ applies check_ecb1b01eda90_27 e c :=
  matches_iff check_ecb1b01eda90_27 e c
example : tests check_ecb1b01eda90_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第三十九条（节选）　鼓励和支持无障碍辅助设备、专用产品、交通工具、信息交流技术及产品的研制、开发、应用。
鼓励与支持事项
-/
def check_f1feda06fcc4_39 : Rule := ⟨.both, "", none, "无障碍辅助设备、专用产品、交通工具、信息交流技术及产品的研制、开发、应用"⟩
theorem rule_f1feda06fcc4_39 (e : Evidence) (c : Claim) :
    review check_f1feda06fcc4_39 e c = .matchesText ↔ applies check_f1feda06fcc4_39 e c :=
  matches_iff check_f1feda06fcc4_39 e c
example : tests check_f1feda06fcc4_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第四十二条（节选）　鼓励民办学校依法开展各类职业技能培训和岗位培训。
鼓励事项
-/
def check_34d0618c519f_42 : Rule := ⟨.encourage, "", none, "民办学校依法开展各类职业技能培训和岗位培训"⟩
theorem rule_34d0618c519f_42 (e : Evidence) (c : Claim) :
    review check_34d0618c519f_42 e c = .matchesText ↔ applies check_34d0618c519f_42 e c :=
  matches_iff check_34d0618c519f_42 e c
example : tests check_34d0618c519f_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第四十七条（节选）　鼓励企业捐资助学。
鼓励事项
-/
def check_34d0618c519f_47 : Rule := ⟨.encourage, "", none, "企业捐资助学"⟩
theorem rule_34d0618c519f_47 (e : Evidence) (c : Claim) :
    review check_34d0618c519f_47 e c = .matchesText ↔ applies check_34d0618c519f_47 e c :=
  matches_iff check_34d0618c519f_47 e c
example : tests check_34d0618c519f_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第三十条（节选）　支持符合条件的民营经济组织在境内外多层次资本市场开展挂牌上市、发行债券、并购重组、再融资等活动。
支持事项
-/
def check_faf73ea8e947_30 : Rule := ⟨.support, "", some "符合条件的", "民营经济组织在境内外多层次资本市场开展挂牌上市、发行债券、并购重组、再融资等活动"⟩
theorem rule_faf73ea8e947_30 (e : Evidence) (c : Claim) :
    review check_faf73ea8e947_30 e c = .matchesText ↔ applies check_faf73ea8e947_30 e c :=
  matches_iff check_faf73ea8e947_30 e c
example : tests check_faf73ea8e947_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第三十五条（节选）　鼓励大型企业的科研基础设施向民营经济组织开放。
鼓励事项
-/
def check_faf73ea8e947_35 : Rule := ⟨.encourage, "", none, "大型企业的科研基础设施向民营经济组织开放"⟩
theorem rule_faf73ea8e947_35 (e : Evidence) (c : Claim) :
    review check_faf73ea8e947_35 e c = .matchesText ↔ applies check_faf73ea8e947_35 e c :=
  matches_iff check_faf73ea8e947_35 e c
example : tests check_faf73ea8e947_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第四十一条（节选）　鼓励民营经济组织建立和完善知识产权内部管理和保护机制。
鼓励事项
-/
def check_faf73ea8e947_41 : Rule := ⟨.encourage, "", none, "民营经济组织建立和完善知识产权内部管理和保护机制"⟩
theorem rule_faf73ea8e947_41 (e : Evidence) (c : Claim) :
    review check_faf73ea8e947_41 e c = .matchesText ↔ applies check_faf73ea8e947_41 e c :=
  matches_iff check_faf73ea8e947_41 e c
example : tests check_faf73ea8e947_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第四十三条（节选）　鼓励民营经济组织通过产业更新升级、综合整治等方式盘活存量土地和低效用地。
鼓励事项
-/
def check_faf73ea8e947_43 : Rule := ⟨.encourage, "", none, "民营经济组织通过产业更新升级、综合整治等方式盘活存量土地和低效用地"⟩
theorem rule_faf73ea8e947_43 (e : Evidence) (c : Claim) :
    review check_faf73ea8e947_43 e c = .matchesText ↔ applies check_faf73ea8e947_43 e c :=
  matches_iff check_faf73ea8e947_43 e c
example : tests check_faf73ea8e947_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第五十一条（节选）　鼓励有条件的民营经济组织建立完善中国特色现代企业制度。
鼓励事项
-/
def check_faf73ea8e947_51 : Rule := ⟨.encourage, "", some "有条件的", "民营经济组织建立完善中国特色现代企业制度"⟩
theorem rule_faf73ea8e947_51 (e : Evidence) (c : Claim) :
    review check_faf73ea8e947_51 e c = .matchesText ↔ applies check_faf73ea8e947_51 e c :=
  matches_iff check_faf73ea8e947_51 e c
example : tests check_faf73ea8e947_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第五十二条（节选）　支持民营经济组织在发展经济、扩大就业、改善民生、科技创新、绿色低碳转型等方面积极发挥作用。
支持事项
-/
def check_faf73ea8e947_52 : Rule := ⟨.support, "", none, "民营经济组织在发展经济、扩大就业、改善民生、科技创新、绿色低碳转型等方面积极发挥作用"⟩
theorem rule_faf73ea8e947_52 (e : Evidence) (c : Claim) :
    review check_faf73ea8e947_52 e c = .matchesText ↔ applies check_faf73ea8e947_52 e c :=
  matches_iff check_faf73ea8e947_52 e c
example : tests check_faf73ea8e947_52 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第十一条（节选）　鼓励个人、企业和其他组织对法治宣传教育工作进行公益性投入。
鼓励事项
-/
def check_aac27703cae1_11 : Rule := ⟨.encourage, "", none, "个人、企业和其他组织对法治宣传教育工作进行公益性投入"⟩
theorem rule_aac27703cae1_11 (e : Evidence) (c : Claim) :
    review check_aac27703cae1_11 e c = .matchesText ↔ applies check_aac27703cae1_11 e c :=
  matches_iff check_aac27703cae1_11 e c
example : tests check_aac27703cae1_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第二十五条（节选）　鼓励法官、检察官、行政执法人员、律师、法学专家学者、法学院学生、基层法律服务工作者等开展普法志愿服务。
鼓励事项
-/
def check_aac27703cae1_25 : Rule := ⟨.encourage, "", none, "法官、检察官、行政执法人员、律师、法学专家学者、法学院学生、基层法律服务工作者等开展普法志愿服务"⟩
theorem rule_aac27703cae1_25 (e : Evidence) (c : Claim) :
    review check_aac27703cae1_25 e c = .matchesText ↔ applies check_aac27703cae1_25 e c :=
  matches_iff check_aac27703cae1_25 e c
example : tests check_aac27703cae1_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第十条（节选）　鼓励和支持因地制宜采用先进的、科学的养殖方式从事养殖生产。
鼓励与支持事项
-/
def check_d30e0f7c973c_10 : Rule := ⟨.both, "", none, "因地制宜采用先进的、科学的养殖方式从事养殖生产"⟩
theorem rule_d30e0f7c973c_10 (e : Evidence) (c : Claim) :
    review check_d30e0f7c973c_10 e c = .matchesText ↔ applies check_d30e0f7c973c_10 e c :=
  matches_iff check_d30e0f7c973c_10 e c
example : tests check_d30e0f7c973c_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第七条（节选）　鼓励单位和个人依法通过捐赠、资助、志愿服务等多种形式参与湿地保护活动。
鼓励事项
-/
def check_39ebd596ca3b_7 : Rule := ⟨.encourage, "", none, "单位和个人依法通过捐赠、资助、志愿服务等多种形式参与湿地保护活动"⟩
theorem rule_39ebd596ca3b_7 (e : Evidence) (c : Claim) :
    review check_39ebd596ca3b_7 e c = .matchesText ↔ applies check_39ebd596ca3b_7 e c :=
  matches_iff check_39ebd596ca3b_7 e c
example : tests check_39ebd596ca3b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第三十四条（节选）　鼓励湿地生态保护地区与湿地生态受益地区人民政府通过协商或者市场机制进行地区间生态保护补偿。
鼓励事项
-/
def check_39ebd596ca3b_34 : Rule := ⟨.encourage, "", none, "湿地生态保护地区与湿地生态受益地区人民政府通过协商或者市场机制进行地区间生态保护补偿"⟩
theorem rule_39ebd596ca3b_34 (e : Evidence) (c : Claim) :
    review check_39ebd596ca3b_34 e c = .matchesText ↔ applies check_39ebd596ca3b_34 e c :=
  matches_iff check_39ebd596ca3b_34 e c
example : tests check_39ebd596ca3b_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第七条（节选）　鼓励有能力的单位提供特种设备安全节能专业服务。
鼓励事项
-/
def check_d171608ee244_7 : Rule := ⟨.encourage, "", none, "有能力的单位提供特种设备安全节能专业服务"⟩
theorem rule_d171608ee244_7 (e : Evidence) (c : Claim) :
    review check_d171608ee244_7 e c = .matchesText ↔ applies check_d171608ee244_7 e c :=
  matches_iff check_d171608ee244_7 e c
example : tests check_d171608ee244_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第十四条（节选）　鼓励特种设备制造单位对其制造的特种设备进行日常维护保养。
鼓励事项
-/
def check_d171608ee244_14 : Rule := ⟨.encourage, "", none, "特种设备制造单位对其制造的特种设备进行日常维护保养"⟩
theorem rule_d171608ee244_14 (e : Evidence) (c : Claim) :
    review check_d171608ee244_14 e c = .matchesText ↔ applies check_d171608ee244_14 e c :=
  matches_iff check_d171608ee244_14 e c
example : tests check_d171608ee244_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
