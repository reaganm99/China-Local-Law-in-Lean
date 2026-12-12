import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第四十七条（节选）　物业管理区域内，供水、供电、供气、通讯、有线电视等专业经营单位应当服务到最终用户，并向最终用户收费；
并列行为核对
-/
def check_d79d5dd38fd4_47 : Rule := ⟨"物业管理区域内，供水、供电、供气、通讯、有线电视等专业经营单位", "服务到最终用户", .none, "向最终用户收费"⟩
theorem rule_d79d5dd38fd4_47 (e : Evidence) :
    review check_d79d5dd38fd4_47 e = .met ↔ fulfilled check_d79d5dd38fd4_47 e :=
  met_iff check_d79d5dd38fd4_47 e
example : tests check_d79d5dd38fd4_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第七十七条（节选）　对配套设施不齐全、环境质量较差的物业管理区域，市、区人民政府应当组织进行改造整治，并制定政策鼓励和支持业主自主开展改造提升，
并列行为核对
-/
def check_d79d5dd38fd4_77 : Rule := ⟨"对配套设施不齐全、环境质量较差的物业管理区域，市、区人民政府", "组织进行改造整治", .none, "制定政策鼓励和支持业主自主开展改造提升"⟩
theorem rule_d79d5dd38fd4_77 (e : Evidence) :
    review check_d79d5dd38fd4_77 e = .met ↔ fulfilled check_d79d5dd38fd4_77 e :=
  met_iff check_d79d5dd38fd4_77 e
example : tests check_d79d5dd38fd4_77 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第十九条（节选）　向市人民代表大会提出地方性法规案，应当同时提出地方性法规草案文本及其说明、条文注释稿，并提供必要的参阅资料。
并列行为核对
-/
def check_2dca31dee04a_19 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出地方性法规草案文本及其说明、条文注释稿", .none, "提供必要的参阅资料"⟩
theorem rule_2dca31dee04a_19 (e : Evidence) :
    review check_2dca31dee04a_19 e = .met ↔ fulfilled check_2dca31dee04a_19 e :=
  met_iff check_2dca31dee04a_19 e
example : tests check_2dca31dee04a_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第三十二条（节选）　向市人民代表大会常务委员会提出地方性法规案，应当同时提出地方性法规草案文本及其说明、条文注释稿，并提供必要的参阅资料。
并列行为核对
-/
def check_2dca31dee04a_32 : Rule := ⟨"向市人民代表大会常务委员会提出地方性法规案，", "同时提出地方性法规草案文本及其说明、条文注释稿", .none, "提供必要的参阅资料"⟩
theorem rule_2dca31dee04a_32 (e : Evidence) :
    review check_2dca31dee04a_32 e = .met ↔ fulfilled check_2dca31dee04a_32 e :=
  met_iff check_2dca31dee04a_32 e
example : tests check_2dca31dee04a_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第十九条（节选）　码头、矿山、填埋场和消纳场应当实施分区作业，并采取密闭、围挡、遮盖、清扫、洒水等有效扬尘污染防治措施。
并列行为核对
-/
def check_c1a3000fc9b2_19 : Rule := ⟨"码头、矿山、填埋场和消纳场", "实施分区作业", .none, "采取密闭、围挡、遮盖、清扫、洒水等有效扬尘污染防治措施"⟩
theorem rule_c1a3000fc9b2_19 (e : Evidence) :
    review check_c1a3000fc9b2_19 e = .met ↔ fulfilled check_c1a3000fc9b2_19 e :=
  met_iff check_c1a3000fc9b2_19 e
example : tests check_c1a3000fc9b2_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第二十条（节选）　运输煤炭、垃圾、砂石、渣土、土方、灰浆等散装、流体物料的车辆，应当全封闭装载，并保持车体整洁，
并列行为核对
-/
def check_c1a3000fc9b2_20 : Rule := ⟨"运输煤炭、垃圾、砂石、渣土、土方、灰浆等散装、流体物料的车辆，", "全封闭装载", .none, "保持车体整洁"⟩
theorem rule_c1a3000fc9b2_20 (e : Evidence) :
    review check_c1a3000fc9b2_20 e = .met ↔ fulfilled check_c1a3000fc9b2_20 e :=
  met_iff check_c1a3000fc9b2_20 e
example : tests check_c1a3000fc9b2_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第四十六条（节选）　利用财政资金建立的网站、服务平台和应用程序等应当逐步满足信息交流无障碍的标准，建设无障碍浏览功能，逐步实现对网站页面放大缩小、前进后退、更换配色、浏览辅助定位等功能，并且提供语音朗读和转换功能。
并列行为核对
-/
def check_ad368ed28607_46 : Rule := ⟨"利用财政资金建立的网站、服务平台和应用程序等", "逐步满足信息交流无障碍的标准，建设无障碍浏览功能，逐步实现对网站页面放大缩小、前进后退、更换配色、浏览辅助定位等功能", .none, "提供语音朗读和转换功能"⟩
theorem rule_ad368ed28607_46 (e : Evidence) :
    review check_ad368ed28607_46 e = .met ↔ fulfilled check_ad368ed28607_46 e :=
  met_iff check_ad368ed28607_46 e
example : tests check_ad368ed28607_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
