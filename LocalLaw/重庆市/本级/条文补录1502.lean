import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第二十六条（节选）　支持老年人投保人身健康保险和意外伤害保险。
支持事项
-/
def check_829fc067c267_26 : Rule := ⟨.support, "", none, "老年人投保人身健康保险和意外伤害保险"⟩
theorem rule_829fc067c267_26 (e : Evidence) (c : Claim) :
    review check_829fc067c267_26 e c = .matchesText ↔ applies check_829fc067c267_26 e c :=
  matches_iff check_829fc067c267_26 e c
example : tests check_829fc067c267_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第三十八条（节选）　鼓励老年人以及老年人家庭之间开展互助式养老。
鼓励事项
-/
def check_829fc067c267_38 : Rule := ⟨.encourage, "", none, "老年人以及老年人家庭之间开展互助式养老"⟩
theorem rule_829fc067c267_38 (e : Evidence) (c : Claim) :
    review check_829fc067c267_38 e c = .matchesText ↔ applies check_829fc067c267_38 e c :=
  matches_iff check_829fc067c267_38 e c
example : tests check_829fc067c267_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第六十三条（节选）　鼓励和支持社会力量举办老年教育机构。
鼓励与支持事项
-/
def check_829fc067c267_63 : Rule := ⟨.both, "", none, "社会力量举办老年教育机构"⟩
theorem rule_829fc067c267_63 (e : Evidence) (c : Claim) :
    review check_829fc067c267_63 e c = .matchesText ↔ applies check_829fc067c267_63 e c :=
  matches_iff check_829fc067c267_63 e c
example : tests check_829fc067c267_63 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第八条（节选）　鼓励用人单位和职工使用劳动合同示范文本。
鼓励事项
-/
def check_a8a6f7291199_8 : Rule := ⟨.encourage, "", none, "用人单位和职工使用劳动合同示范文本"⟩
theorem rule_a8a6f7291199_8 (e : Evidence) (c : Claim) :
    review check_a8a6f7291199_8 e c = .matchesText ↔ applies check_a8a6f7291199_8 e c :=
  matches_iff check_a8a6f7291199_8 e c
example : tests check_a8a6f7291199_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第十条（节选）　鼓励地质灾害影响区、临崖处、河道两侧低洼处等自然灾害高风险区域内的村（居）民搬迁到安全区域居住。
鼓励事项
-/
def check_7204e72cd1df_10 : Rule := ⟨.encourage, "", none, "地质灾害影响区、临崖处、河道两侧低洼处等自然灾害高风险区域内的村（居）民搬迁到安全区域居住"⟩
theorem rule_7204e72cd1df_10 (e : Evidence) (c : Claim) :
    review check_7204e72cd1df_10 e c = .matchesText ↔ applies check_7204e72cd1df_10 e c :=
  matches_iff check_7204e72cd1df_10 e c
example : tests check_7204e72cd1df_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第十二条（节选）　鼓励公民、法人和其他组织参与航道和通航建筑物的建设和运营。
鼓励事项
-/
def check_01b1d183b832_12 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与航道和通航建筑物的建设和运营"⟩
theorem rule_01b1d183b832_12 (e : Evidence) (c : Claim) :
    review check_01b1d183b832_12 e c = .matchesText ↔ applies check_01b1d183b832_12 e c :=
  matches_iff check_01b1d183b832_12 e c
example : tests check_01b1d183b832_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第三十一条（节选）　鼓励公众购买艾滋病自检试剂开展检测。
鼓励事项
-/
def check_bf2be12d91e4_31 : Rule := ⟨.encourage, "", none, "公众购买艾滋病自检试剂开展检测"⟩
theorem rule_bf2be12d91e4_31 (e : Evidence) (c : Claim) :
    review check_bf2be12d91e4_31 e c = .matchesText ↔ applies check_bf2be12d91e4_31 e c :=
  matches_iff check_bf2be12d91e4_31 e c
example : tests check_bf2be12d91e4_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第四十四条（节选）　鼓励和支持商业保险机构为感染者和病人提供适宜的商业医疗保险。
鼓励与支持事项
-/
def check_bf2be12d91e4_44 : Rule := ⟨.both, "", none, "商业保险机构为感染者和病人提供适宜的商业医疗保险"⟩
theorem rule_bf2be12d91e4_44 (e : Evidence) (c : Claim) :
    review check_bf2be12d91e4_44 e c = .matchesText ↔ applies check_bf2be12d91e4_44 e c :=
  matches_iff check_bf2be12d91e4_44 e c
example : tests check_bf2be12d91e4_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第六条（节选）　鼓励和支持社会资本依法参与轨道交通项目的建设、运营。
鼓励与支持事项
-/
def check_ffbbccced29c_6 : Rule := ⟨.both, "", none, "社会资本依法参与轨道交通项目的建设、运营"⟩
theorem rule_ffbbccced29c_6 (e : Evidence) (c : Claim) :
    review check_ffbbccced29c_6 e c = .matchesText ↔ applies check_ffbbccced29c_6 e c :=
  matches_iff check_ffbbccced29c_6 e c
example : tests check_ffbbccced29c_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第七条（节选）　鼓励和支持志愿者参与遗体和人体器官捐献工作。
鼓励与支持事项
-/
def check_68808a260b78_7 : Rule := ⟨.both, "", none, "志愿者参与遗体和人体器官捐献工作"⟩
theorem rule_68808a260b78_7 (e : Evidence) (c : Claim) :
    review check_68808a260b78_7 e c = .matchesText ↔ applies check_68808a260b78_7 e c :=
  matches_iff check_68808a260b78_7 e c
example : tests check_68808a260b78_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第四十六条（节选）　支持快递灵活用工人员以个人身份自愿缴存住房公积金。
支持事项
-/
def check_579a902cfc87_46 : Rule := ⟨.support, "", none, "快递灵活用工人员以个人身份自愿缴存住房公积金"⟩
theorem rule_579a902cfc87_46 (e : Evidence) (c : Claim) :
    review check_579a902cfc87_46 e c = .matchesText ↔ applies check_579a902cfc87_46 e c :=
  matches_iff check_579a902cfc87_46 e c
example : tests check_579a902cfc87_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第十三条（节选）　鼓励保险机构开展野生动物致害赔偿保险业务。
鼓励事项
-/
def check_697194218e5e_13 : Rule := ⟨.encourage, "", none, "保险机构开展野生动物致害赔偿保险业务"⟩
theorem rule_697194218e5e_13 (e : Evidence) (c : Claim) :
    review check_697194218e5e_13 e c = .matchesText ↔ applies check_697194218e5e_13 e c :=
  matches_iff check_697194218e5e_13 e c
example : tests check_697194218e5e_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第十六条（节选）　鼓励依托人才公寓、青年驿站等为创业青年提供短期免费过渡性住房。
鼓励事项
-/
def check_ea51b41c1ea1_16 : Rule := ⟨.encourage, "", none, "依托人才公寓、青年驿站等为创业青年提供短期免费过渡性住房"⟩
theorem rule_ea51b41c1ea1_16 (e : Evidence) (c : Claim) :
    review check_ea51b41c1ea1_16 e c = .matchesText ↔ applies check_ea51b41c1ea1_16 e c :=
  matches_iff check_ea51b41c1ea1_16 e c
example : tests check_ea51b41c1ea1_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第三十条（节选）　鼓励和支持结合发展文化旅游、民俗节庆活动开发利用具有生产性、表演性或者观赏性的非物质文化遗产代表性项目。
鼓励与支持事项
-/
def check_004e049e1fa0_30 : Rule := ⟨.both, "", none, "结合发展文化旅游、民俗节庆活动开发利用具有生产性、表演性或者观赏性的非物质文化遗产代表性项目"⟩
theorem rule_004e049e1fa0_30 (e : Evidence) (c : Claim) :
    review check_004e049e1fa0_30 e c = .matchesText ↔ applies check_004e049e1fa0_30 e c :=
  matches_iff check_004e049e1fa0_30 e c
example : tests check_004e049e1fa0_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第二十一条（节选）　鼓励重庆火锅产业经营者接收普通高等学校、职业学校、培训机构相关专业学生实习实训。
鼓励事项
-/
def check_e17ec1af8ed5_21 : Rule := ⟨.encourage, "", none, "重庆火锅产业经营者接收普通高等学校、职业学校、培训机构相关专业学生实习实训"⟩
theorem rule_e17ec1af8ed5_21 (e : Evidence) (c : Claim) :
    review check_e17ec1af8ed5_21 e c = .matchesText ↔ applies check_e17ec1af8ed5_21 e c :=
  matches_iff check_e17ec1af8ed5_21 e c
example : tests check_e17ec1af8ed5_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第二十五条（节选）　鼓励开展重庆火锅相关学术研究以及文学、艺术、影视等创作。
鼓励事项
-/
def check_e17ec1af8ed5_25 : Rule := ⟨.encourage, "", none, "开展重庆火锅相关学术研究以及文学、艺术、影视等创作"⟩
theorem rule_e17ec1af8ed5_25 (e : Evidence) (c : Claim) :
    review check_e17ec1af8ed5_25 e c = .matchesText ↔ applies check_e17ec1af8ed5_25 e c :=
  matches_iff check_e17ec1af8ed5_25 e c
example : tests check_e17ec1af8ed5_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
