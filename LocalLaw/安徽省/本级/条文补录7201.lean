import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第十一条（节选）　传统村落实行名录保护制度。
制度运行与推行核对
-/
def check_83b51928d353_11 : Rule :=
  ⟨"传统村落", .stated, "", .operate, none, "名录保护制度"⟩
theorem rule_83b51928d353_11 (e : Evidence) :
    review check_83b51928d353_11 e = .matched ↔ confirmed check_83b51928d353_11 e :=
  matched_iff check_83b51928d353_11 e
example : tests check_83b51928d353_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第二十条（节选）　种子经营实行许可制度，
制度运行与推行核对
-/
def check_13d312b14424_20 : Rule :=
  ⟨"种子经营", .stated, "", .operate, none, "许可制度"⟩
theorem rule_13d312b14424_20 (e : Evidence) :
    review check_13d312b14424_20 e = .matched ↔ confirmed check_13d312b14424_20 e :=
  matched_iff check_13d312b14424_20 e
example : tests check_13d312b14424_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第三条（节选）　古树名木实行属地保护管理。
制度运行与推行核对
-/
def check_9b05e902156a_3 : Rule :=
  ⟨"古树名木", .stated, "", .operate, none, "属地保护管理"⟩
theorem rule_9b05e902156a_3 (e : Evidence) :
    review check_9b05e902156a_3 e = .matched ↔ confirmed check_9b05e902156a_3 e :=
  matched_iff check_9b05e902156a_3 e
example : tests check_9b05e902156a_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第二十二条（节选）　国家实行房地产抵押登记制度，
制度运行与推行核对
-/
def check_3134aba95732_22 : Rule :=
  ⟨"国家", .stated, "", .operate, none, "房地产抵押登记制度"⟩
theorem rule_3134aba95732_22 (e : Evidence) :
    review check_3134aba95732_22 e = .matched ↔ confirmed check_3134aba95732_22 e :=
  matched_iff check_3134aba95732_22 e
example : tests check_3134aba95732_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第十二条（节选）　幼儿园实行法人登记制度。
制度运行与推行核对
-/
def check_4a2203e96636_12 : Rule :=
  ⟨"幼儿园", .stated, "", .operate, none, "法人登记制度"⟩
theorem rule_4a2203e96636_12 (e : Evidence) :
    review check_4a2203e96636_12 e = .matched ↔ confirmed check_4a2203e96636_12 e :=
  matched_iff check_4a2203e96636_12 e
example : tests check_4a2203e96636_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第四十一条（节选）　各级人民政府建立学前教育资助制度，
制度建设动作核对
-/
def check_4a2203e96636_41 : Rule :=
  ⟨"各级人民政府", .stated, "", .establish, none, "学前教育资助制度"⟩
theorem rule_4a2203e96636_41 (e : Evidence) :
    review check_4a2203e96636_41 e = .matched ↔ confirmed check_4a2203e96636_41 e :=
  matched_iff check_4a2203e96636_41 e
example : tests check_4a2203e96636_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第六条（节选）　县级以上人民政府应急管理部门依法对本行政区域内安全生产工作实施综合监督管理。
制度运行与推行核对
-/
def check_685a58746ce8_6 : Rule :=
  ⟨"县级以上人民政府应急管理部门依法对本行政区域内安全生产工作", .stated, "", .implement, none, "综合监督管理"⟩
theorem rule_685a58746ce8_6 (e : Evidence) :
    review check_685a58746ce8_6 e = .matched ↔ confirmed check_685a58746ce8_6 e :=
  matched_iff check_685a58746ce8_6 e
example : tests check_685a58746ce8_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国产品质量法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761cf0d35d402e
原文节选
第三条（节选）　本省对产品质量实行以抽查为主要方式的监督检查制度。
制度运行与推行核对
-/
def check_2ddd2eea2da8_3 : Rule :=
  ⟨"本省对产品质量", .stated, "", .operate, none, "以抽查为主要方式的监督检查制度"⟩
theorem rule_2ddd2eea2da8_3 (e : Evidence) :
    review check_2ddd2eea2da8_3 e = .matched ↔ confirmed check_2ddd2eea2da8_3 e :=
  matched_iff check_2ddd2eea2da8_3 e
example : tests check_2ddd2eea2da8_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第十四条（节选）　县级以上人民政府建立健全失业保险制度，
制度建立和完善分项核对
-/
def check_f70dffa541a2_14 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, (some .strengthen), "失业保险制度"⟩
theorem rule_f70dffa541a2_14 (e : Evidence) :
    review check_f70dffa541a2_14 e = .matched ↔ confirmed check_f70dffa541a2_14 e :=
  matched_iff check_f70dffa541a2_14 e
example : tests check_f70dffa541a2_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第二十九条（节选）　县级以上人民政府建立健全公共就业服务体系，
制度建立和完善分项核对
-/
def check_f70dffa541a2_29 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, (some .strengthen), "公共就业服务体系"⟩
theorem rule_f70dffa541a2_29 (e : Evidence) :
    review check_f70dffa541a2_29 e = .matched ↔ confirmed check_f70dffa541a2_29 e :=
  matched_iff check_f70dffa541a2_29 e
example : tests check_f70dffa541a2_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第三十五条（节选）　县级以上人民政府建立失业预警制度和失业调控机制，
制度建设动作核对
-/
def check_f70dffa541a2_35 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "失业预警制度和失业调控机制"⟩
theorem rule_f70dffa541a2_35 (e : Evidence) :
    review check_f70dffa541a2_35 e = .matched ↔ confirmed check_f70dffa541a2_35 e :=
  matched_iff check_f70dffa541a2_35 e
example : tests check_f70dffa541a2_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第三十八条（节选）　县级以上人民政府建立健全政府购买培训成果机制，
制度建立和完善分项核对
-/
def check_f70dffa541a2_38 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, (some .strengthen), "政府购买培训成果机制"⟩
theorem rule_f70dffa541a2_38 (e : Evidence) :
    review check_f70dffa541a2_38 e = .matched ↔ confirmed check_f70dffa541a2_38 e :=
  matched_iff check_f70dffa541a2_38 e
example : tests check_f70dffa541a2_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第四十条（节选）　县级以上人民政府建立统一的农村劳动者转移就业的培训管理机制，
制度建设动作核对
-/
def check_f70dffa541a2_40 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "统一的农村劳动者转移就业的培训管理机制"⟩
theorem rule_f70dffa541a2_40 (e : Evidence) :
    review check_f70dffa541a2_40 e = .matched ↔ confirmed check_f70dffa541a2_40 e :=
  matched_iff check_f70dffa541a2_40 e
example : tests check_f70dffa541a2_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第四十一条（节选）　县级以上人民政府建立劳动预备制度，
制度建设动作核对
-/
def check_f70dffa541a2_41 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "劳动预备制度"⟩
theorem rule_f70dffa541a2_41 (e : Evidence) :
    review check_f70dffa541a2_41 e = .matched ↔ confirmed check_f70dffa541a2_41 e :=
  matched_iff check_f70dffa541a2_41 e
example : tests check_f70dffa541a2_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第四十三条（节选）　各级人民政府建立健全就业援助制度，
制度建立和完善分项核对
-/
def check_f70dffa541a2_43 : Rule :=
  ⟨"各级人民政府", .stated, "", .establish, (some .strengthen), "就业援助制度"⟩
theorem rule_f70dffa541a2_43 (e : Evidence) :
    review check_f70dffa541a2_43 e = .matched ↔ confirmed check_f70dffa541a2_43 e :=
  matched_iff check_f70dffa541a2_43 e
example : tests check_f70dffa541a2_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第四条（节选）　省人民政府建立标准化协调机制，
制度建设动作核对
-/
def check_bf4738d333a2_4 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "标准化协调机制"⟩
theorem rule_bf4738d333a2_4 (e : Evidence) :
    review check_bf4738d333a2_4 e = .matched ↔ confirmed check_bf4738d333a2_4 e :=
  matched_iff check_bf4738d333a2_4 e
example : tests check_bf4738d333a2_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第八条（节选）　引江济淮工程输水干线全面建立省、市、县、乡四级河长制体系。
制度建设动作核对
-/
def check_69948308459d_8 : Rule :=
  ⟨"引江济淮工程输水干线", .stated, "全面", .establish, none, "省、市、县、乡四级河长制体系"⟩
theorem rule_69948308459d_8 (e : Evidence) :
    review check_69948308459d_8 e = .matched ↔ confirmed check_69948308459d_8 e :=
  matched_iff check_69948308459d_8 e
example : tests check_69948308459d_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第六条（节选）　人民法院建立健全诉讼与劳动争议仲裁、调解相衔接的工作制度，
制度建立和完善分项核对
-/
def check_e09639a590d7_6 : Rule :=
  ⟨"人民法院", .stated, "", .establish, (some .strengthen), "诉讼与劳动争议仲裁、调解相衔接的工作制度"⟩
theorem rule_e09639a590d7_6 (e : Evidence) :
    review check_e09639a590d7_6 e = .matched ↔ confirmed check_e09639a590d7_6 e :=
  matched_iff check_e09639a590d7_6 e
example : tests check_e09639a590d7_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第十一条（节选）　省及淮河流域县级以上人民政府交通运输部门对船舶污染水域的防治实施监督管理。
制度运行与推行核对
-/
def check_4cf22a455649_11 : Rule :=
  ⟨"省及淮河流域县级以上人民政府交通运输部门对船舶污染水域的防治", .stated, "", .implement, none, "监督管理"⟩
theorem rule_4cf22a455649_11 (e : Evidence) :
    review check_4cf22a455649_11 e = .matched ↔ confirmed check_4cf22a455649_11 e :=
  matched_iff check_4cf22a455649_11 e
example : tests check_4cf22a455649_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第三十一条（节选）　淮河流域实行重点水污染物排放总量控制制度。
制度运行与推行核对
-/
def check_4cf22a455649_31 : Rule :=
  ⟨"淮河流域", .stated, "", .operate, none, "重点水污染物排放总量控制制度"⟩
theorem rule_4cf22a455649_31 (e : Evidence) :
    review check_4cf22a455649_31 e = .matched ↔ confirmed check_4cf22a455649_31 e :=
  matched_iff check_4cf22a455649_31 e
example : tests check_4cf22a455649_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第三十八条（节选）　湖泊实行河长制管理。
制度运行与推行核对
-/
def check_859254ef0180_38 : Rule :=
  ⟨"湖泊", .stated, "", .operate, none, "河长制管理"⟩
theorem rule_859254ef0180_38 (e : Evidence) :
    review check_859254ef0180_38 e = .matched ↔ confirmed check_859254ef0180_38 e :=
  matched_iff check_859254ef0180_38 e
example : tests check_859254ef0180_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第二十二条（节选）　本省建立行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系，
制度建设动作核对
-/
def check_ba9d82092c0d_22 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系"⟩
theorem rule_ba9d82092c0d_22 (e : Evidence) :
    review check_ba9d82092c0d_22 e = .matched ↔ confirmed check_ba9d82092c0d_22 e :=
  matched_iff check_ba9d82092c0d_22 e
example : tests check_ba9d82092c0d_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第二条（节选）　血吸虫病防治（以下简称血防）实行预防为主、科学防治、依靠群众、综合治理的方针和政府领导、部门协作、社会参与的工作机制。
制度运行与推行核对
-/
def check_8719fa7cbd7e_2 : Rule :=
  ⟨"血吸虫病防治（以下简称血防）", .stated, "", .operate, none, "预防为主、科学防治、依靠群众、综合治理的方针和政府领导、部门协作、社会参与的工作机制"⟩
theorem rule_8719fa7cbd7e_2 (e : Evidence) :
    review check_8719fa7cbd7e_2 e = .matched ↔ confirmed check_8719fa7cbd7e_2 e :=
  matched_iff check_8719fa7cbd7e_2 e
example : tests check_8719fa7cbd7e_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第三条（节选）　血防工作实行政府目标管理责任制，
制度运行与推行核对
-/
def check_8719fa7cbd7e_3 : Rule :=
  ⟨"血防工作", .stated, "", .operate, none, "政府目标管理责任制"⟩
theorem rule_8719fa7cbd7e_3 (e : Evidence) :
    review check_8719fa7cbd7e_3 e = .matched ↔ confirmed check_8719fa7cbd7e_3 e :=
  matched_iff check_8719fa7cbd7e_3 e
example : tests check_8719fa7cbd7e_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第十九条（节选）　出租汽车客运经营实行出租汽车经营资格许可、车辆营运许可和驾驶员客运资格许可制度。
制度运行与推行核对
-/
def check_36842c2a0965_19 : Rule :=
  ⟨"出租汽车客运经营", .stated, "", .operate, none, "出租汽车经营资格许可、车辆营运许可和驾驶员客运资格许可制度"⟩
theorem rule_36842c2a0965_19 (e : Evidence) :
    review check_36842c2a0965_19 e = .matched ↔ confirmed check_36842c2a0965_19 e :=
  matched_iff check_36842c2a0965_19 e
example : tests check_36842c2a0965_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第五十三条（节选）　县级以上人民政府实行食品安全监督管理责任制，
制度运行与推行核对
-/
def check_fc44524b33ec_53 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .operate, none, "食品安全监督管理责任制"⟩
theorem rule_fc44524b33ec_53 (e : Evidence) :
    review check_fc44524b33ec_53 e = .matched ↔ confirmed check_fc44524b33ec_53 e :=
  matched_iff check_fc44524b33ec_53 e
example : tests check_fc44524b33ec_53 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第七条（节选）　省人民政府生态环境主管部门对巢湖流域水污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_f2a9deaf6849_7 : Rule :=
  ⟨"省人民政府生态环境主管部门对巢湖流域水污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_f2a9deaf6849_7 (e : Evidence) :
    review check_f2a9deaf6849_7 e = .matched ↔ confirmed check_f2a9deaf6849_7 e :=
  matched_iff check_f2a9deaf6849_7 e
example : tests check_f2a9deaf6849_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
