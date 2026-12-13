import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第十二条（节选）　风景区内的河床、溪流、泉水、瀑布、深潭等，除按照风景区规划进行整修、利用外，应当保护原貌，不得截流、改向或者进行其他人为改变。
义务和禁令分句分别核对
-/
def check_e398a73395eb_12 : Rule :=
  ⟨⟨"风景区内的河床、溪流、泉水、瀑布、深潭等，除按照风景区规划进行整修、利用外，", .duty, "保护原貌"⟩, ⟨"", .ban, "截流、改向或者进行其他人为改变"⟩⟩
theorem rule_e398a73395eb_12 (a b : Evidence) :
    verified check_e398a73395eb_12.first a (review check_e398a73395eb_12 a b).1 ∧
    verified check_e398a73395eb_12.second b (review check_e398a73395eb_12 a b).2 :=
  verified_pair check_e398a73395eb_12 a b
example : tests check_e398a73395eb_12 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bea140abc
原文节选
第六条（节选）　省人民代表大会会议每次可以允许20名以下公民旁听；常务委员会会议每次可以允许8名以下公民旁听。
选项和选项分句分别核对
-/
def check_0d81353fb96d_6 : Rule :=
  ⟨⟨"省人民代表大会会议每次", .option, "允许20名以下公民旁听"⟩, ⟨"常务委员会会议每次", .option, "允许8名以下公民旁听"⟩⟩
theorem rule_0d81353fb96d_6 (a b : Evidence) :
    verified check_0d81353fb96d_6.first a (review check_0d81353fb96d_6 a b).1 ∧
    verified check_0d81353fb96d_6.second b (review check_0d81353fb96d_6 a b).2 :=
  verified_pair check_0d81353fb96d_6 a b
example : tests check_0d81353fb96d_6 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第三十条（节选）　代表议案一般应当在省人民代表大会会议期间提出；符合议案基本条件的，也可以在大会闭会期间提出。
义务和选项分句分别核对
-/
def check_718df954bca4_30 : Rule :=
  ⟨⟨"代表议案一般", .duty, "在省人民代表大会会议期间提出"⟩, ⟨"符合议案基本条件的，也", .option, "在大会闭会期间提出"⟩⟩
theorem rule_718df954bca4_30 (a b : Evidence) :
    verified check_718df954bca4_30.first a (review check_718df954bca4_30 a b).1 ∧
    verified check_718df954bca4_30.second b (review check_718df954bca4_30 a b).2 :=
  verified_pair check_718df954bca4_30 a b
example : tests check_718df954bca4_30 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第五十二条（节选）　省人民代表大会选举全国人民代表大会代表，各政党、各人民团体可以联合或者单独推荐代表候选人，代表十人以上联名，也可以推荐代表候选人。
选项和选项分句分别核对
-/
def check_718df954bca4_52 : Rule :=
  ⟨⟨"省人民代表大会选举全国人民代表大会代表，各政党、各人民团体", .option, "联合或者单独推荐代表候选人，代表十人以上联名"⟩, ⟨"也", .option, "推荐代表候选人"⟩⟩
theorem rule_718df954bca4_52 (a b : Evidence) :
    verified check_718df954bca4_52.first a (review check_718df954bca4_52 a b).1 ∧
    verified check_718df954bca4_52.second b (review check_718df954bca4_52 a b).2 :=
  verified_pair check_718df954bca4_52 a b
example : tests check_718df954bca4_52 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第九条（节选）　经营者采用网络、电视等方式销售商品的，除遵守本条例第七条的规定外，还应当在醒目位置标示商品的运输费用、配送方式、价款支付方式等内容；给予优惠的，应当明确标示优惠方式。
义务和义务分句分别核对
-/
def check_5ab207dc2548_9 : Rule :=
  ⟨⟨"经营者采用网络、电视等方式销售商品的，除遵守本条例第七条的规定外，还", .duty, "在醒目位置标示商品的运输费用、配送方式、价款支付方式等内容"⟩, ⟨"给予优惠的，", .duty, "明确标示优惠方式"⟩⟩
theorem rule_5ab207dc2548_9 (a b : Evidence) :
    verified check_5ab207dc2548_9.first a (review check_5ab207dc2548_9 a b).1 ∧
    verified check_5ab207dc2548_9.second b (review check_5ab207dc2548_9 a b).2 :=
  verified_pair check_5ab207dc2548_9 a b
example : tests check_5ab207dc2548_9 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第三十八条（节选）　各级人民政府和有关部门应当优化窗口服务力量配置，县级以上政府政务服务管理机构应当按照国家有关规定，加强综合窗口服务能力建设。
义务和义务分句分别核对
-/
def check_7582db11e014_38 : Rule :=
  ⟨⟨"各级人民政府和有关部门", .duty, "优化窗口服务力量配置"⟩, ⟨"县级以上政府政务服务管理机构", .duty, "按照国家有关规定，加强综合窗口服务能力建设"⟩⟩
theorem rule_7582db11e014_38 (a b : Evidence) :
    verified check_7582db11e014_38.first a (review check_7582db11e014_38 a b).1 ∧
    verified check_7582db11e014_38.second b (review check_7582db11e014_38 a b).2 :=
  verified_pair check_7582db11e014_38 a b
example : tests check_7582db11e014_38 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第十六条（节选）　检察机关和监察机关的工作人员必须秉公办案，不得滥用职权、徇私舞弊，违者应依法处理。
义务和禁令分句分别核对
-/
def check_16e73e429b23_16 : Rule :=
  ⟨⟨"检察机关和监察机关的工作人员", .duty, "秉公办案"⟩, ⟨"", .ban, "滥用职权、徇私舞弊，违者应依法处理"⟩⟩
theorem rule_16e73e429b23_16 (a b : Evidence) :
    verified check_16e73e429b23_16.first a (review check_16e73e429b23_16 a b).1 ∧
    verified check_16e73e429b23_16.second b (review check_16e73e429b23_16 a b).2 :=
  verified_pair check_16e73e429b23_16 a b
example : tests check_16e73e429b23_16 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第三十九条（节选）　当事人以及其他个人或者组织虚构、隐瞒事实，提供虚假证明材料的，公证机构应当向有关部门和单位通报和举报，并及时将有关信息向征信系统归集，有关部门和单位应当依法进行处理。
义务和义务分句分别核对
-/
def check_76c26e2caae5_39 : Rule :=
  ⟨⟨"当事人以及其他个人或者组织虚构、隐瞒事实，提供虚假证明材料的，公证机构", .duty, "向有关部门和单位通报和举报，并及时将有关信息向征信系统归集"⟩, ⟨"有关部门和单位", .duty, "依法进行处理"⟩⟩
theorem rule_76c26e2caae5_39 (a b : Evidence) :
    verified check_76c26e2caae5_39.first a (review check_76c26e2caae5_39 a b).1 ∧
    verified check_76c26e2caae5_39.second b (review check_76c26e2caae5_39 a b).2 :=
  verified_pair check_76c26e2caae5_39 a b
example : tests check_76c26e2caae5_39 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第二十四条（节选）　乡镇人民政府应当发挥村民委员会和村民对农村公路养护的作用，可以采取建立群众性、专业性养护组织或者个人分段承包等方式，对乡道、村道实施日常养护。
义务和选项分句分别核对
-/
def check_77511b143c63_24 : Rule :=
  ⟨⟨"乡镇人民政府", .duty, "发挥村民委员会和村民对农村公路养护的作用"⟩, ⟨"", .option, "采取建立群众性、专业性养护组织或者个人分段承包等方式，对乡道、村道实施日常养护"⟩⟩
theorem rule_77511b143c63_24 (a b : Evidence) :
    verified check_77511b143c63_24.first a (review check_77511b143c63_24 a b).1 ∧
    verified check_77511b143c63_24.second b (review check_77511b143c63_24 a b).2 :=
  verified_pair check_77511b143c63_24 a b
example : tests check_77511b143c63_24 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第十五条（节选）　城镇建设应当有计划地应用厌氧消化技术，兴建沼气净化工程，并与主体工程同步设计、施工，农村能源管理机构应当及时提供技术指导并参与验收。
义务和义务分句分别核对
-/
def check_4d620c48defe_15 : Rule :=
  ⟨⟨"城镇建设", .duty, "有计划地应用厌氧消化技术，兴建沼气净化工程，并与主体工程同步设计、施工"⟩, ⟨"农村能源管理机构", .duty, "及时提供技术指导并参与验收"⟩⟩
theorem rule_4d620c48defe_15 (a b : Evidence) :
    verified check_4d620c48defe_15.first a (review check_4d620c48defe_15 a b).1 ∧
    verified check_4d620c48defe_15.second b (review check_4d620c48defe_15 a b).2 :=
  verified_pair check_4d620c48defe_15 a b
example : tests check_4d620c48defe_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第三十条（节选）　司法鉴定机构对同一鉴定事项，应当指定或者选择二名司法鉴定人鉴定；对复杂、疑难或者特殊鉴定事项，可以指定或者选择多名司法鉴定人鉴定。
义务和选项分句分别核对
-/
def check_f750bbe7913a_30 : Rule :=
  ⟨⟨"司法鉴定机构对同一鉴定事项，", .duty, "指定或者选择二名司法鉴定人鉴定"⟩, ⟨"对复杂、疑难或者特殊鉴定事项，", .option, "指定或者选择多名司法鉴定人鉴定"⟩⟩
theorem rule_f750bbe7913a_30 (a b : Evidence) :
    verified check_f750bbe7913a_30.first a (review check_f750bbe7913a_30 a b).1 ∧
    verified check_f750bbe7913a_30.second b (review check_f750bbe7913a_30 a b).2 :=
  verified_pair check_f750bbe7913a_30 a b
example : tests check_f750bbe7913a_30 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文节选
第五条（节选）　候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。
选项和选项分句分别核对
-/
def check_9f16616b1ed6_5 : Rule :=
  ⟨⟨"候选人数", .option, "多一人，进行差额选举"⟩, ⟨"如果提名的候选人只有一人，也", .option, "等额选举"⟩⟩
theorem rule_9f16616b1ed6_5 (a b : Evidence) :
    verified check_9f16616b1ed6_5.first a (review check_9f16616b1ed6_5 a b).1 ∧
    verified check_9f16616b1ed6_5.second b (review check_9f16616b1ed6_5 a b).2 :=
  verified_pair check_9f16616b1ed6_5 a b
example : tests check_9f16616b1ed6_5 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第十条（节选）　县级以上人民政府地方志工作机构可以采用查阅、摘抄、复制等形式，向国家机关、社会团体、企业事业单位以及其他社会组织和个人征集相关的地方志资料，有关单位和个人应当为其提供支持。
选项和义务分句分别核对
-/
def check_bb83bd2a6dde_10 : Rule :=
  ⟨⟨"县级以上人民政府地方志工作机构", .option, "采用查阅、摘抄、复制等形式，向国家机关、社会团体、企业事业单位以及其他社会组织和个人征集相关的地方志资料"⟩, ⟨"有关单位和个人", .duty, "为其提供支持"⟩⟩
theorem rule_bb83bd2a6dde_10 (a b : Evidence) :
    verified check_bb83bd2a6dde_10.first a (review check_bb83bd2a6dde_10 a b).1 ∧
    verified check_bb83bd2a6dde_10.second b (review check_bb83bd2a6dde_10 a b).2 :=
  verified_pair check_bb83bd2a6dde_10 a b
example : tests check_bb83bd2a6dde_10 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第三十四条（节选）　人民检察院办理符合和解法定条件的公诉案件、民事公益诉讼案件、民事行政申诉案件等，可以建议或者引导当事人达成和解；经当事人同意，也可以邀请相关组织或者个人参与协商和解。
选项和选项分句分别核对
-/
def check_45e59abc919f_34 : Rule :=
  ⟨⟨"人民检察院办理符合和解法定条件的公诉案件、民事公益诉讼案件、民事行政申诉案件等，", .option, "建议或者引导当事人达成和解"⟩, ⟨"经当事人同意，也", .option, "邀请相关组织或者个人参与协商和解"⟩⟩
theorem rule_45e59abc919f_34 (a b : Evidence) :
    verified check_45e59abc919f_34.first a (review check_45e59abc919f_34 a b).1 ∧
    verified check_45e59abc919f_34.second b (review check_45e59abc919f_34 a b).2 :=
  verified_pair check_45e59abc919f_34 a b
example : tests check_45e59abc919f_34 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第四十五条（节选）　数据采集人、持有人、管理人和使用人应当采取技术措施和其他必要措施，确保其收集、存储的个人信息数据安全，防止信息数据泄露、篡改、丢失；发生或者可能发生个人信息数据泄露、篡改、丢失的，应当及时采取补救措施，按照规定告知自然人并向有关主管部门报告。
义务和义务分句分别核对
-/
def check_c9e07fee6bf6_45 : Rule :=
  ⟨⟨"数据采集人、持有人、管理人和使用人", .duty, "采取技术措施和其他必要措施，确保其收集、存储的个人信息数据安全，防止信息数据泄露、篡改、丢失"⟩, ⟨"发生或者可能发生个人信息数据泄露、篡改、丢失的，", .duty, "及时采取补救措施，按照规定告知自然人并向有关主管部门报告"⟩⟩
theorem rule_c9e07fee6bf6_45 (a b : Evidence) :
    verified check_c9e07fee6bf6_45.first a (review check_c9e07fee6bf6_45 a b).1 ∧
    verified check_c9e07fee6bf6_45.second b (review check_c9e07fee6bf6_45 a b).2 :=
  verified_pair check_c9e07fee6bf6_45 a b
example : tests check_c9e07fee6bf6_45 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第二十三条（节选）　公共图书馆应当通过其网站或者其他方式向社会公告本馆的服务内容、开放时间、借阅规则等；因故闭馆或者更改开放时间的，除遇不可抗力外，应当提前公告。
义务和义务分句分别核对
-/
def check_497408186716_23 : Rule :=
  ⟨⟨"公共图书馆", .duty, "通过其网站或者其他方式向社会公告本馆的服务内容、开放时间、借阅规则等"⟩, ⟨"因故闭馆或者更改开放时间的，除遇不可抗力外，", .duty, "提前公告"⟩⟩
theorem rule_497408186716_23 (a b : Evidence) :
    verified check_497408186716_23.first a (review check_497408186716_23 a b).1 ∧
    verified check_497408186716_23.second b (review check_497408186716_23 a b).2 :=
  verified_pair check_497408186716_23 a b
example : tests check_497408186716_23 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第三十二条（节选）　按照自愿、有偿和平等协商的原则，承包方可以依法采取转包、出租、互换、转让或者其他方式进行土地承包经营权流转，任何单位和个人不得强迫或者阻碍。
选项和禁令分句分别核对
-/
def check_f13257741bc5_32 : Rule :=
  ⟨⟨"按照自愿、有偿和平等协商的原则，承包方", .option, "依法采取转包、出租、互换、转让或者其他方式进行土地承包经营权流转"⟩, ⟨"任何单位和个人", .ban, "强迫或者阻碍"⟩⟩
theorem rule_f13257741bc5_32 (a b : Evidence) :
    verified check_f13257741bc5_32.first a (review check_f13257741bc5_32 a b).1 ∧
    verified check_f13257741bc5_32.second b (review check_f13257741bc5_32 a b).2 :=
  verified_pair check_f13257741bc5_32 a b
example : tests check_f13257741bc5_32 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第二十七条（节选）　用人单位、公共就业服务机构、职业中介机构应当公开发布招聘信息，为劳动者提供公平就业的机会；设置招聘条件，除国家有特殊规定的工种或者岗位外，不得以民族、性别、宗教信仰、户籍、婚姻以及身体状况等与劳动岗位无关的因素为由，对劳动者就业设置歧视性限制。
义务和禁令分句分别核对
-/
def check_f70dffa541a2_27 : Rule :=
  ⟨⟨"用人单位、公共就业服务机构、职业中介机构", .duty, "公开发布招聘信息，为劳动者提供公平就业的机会"⟩, ⟨"设置招聘条件，除国家有特殊规定的工种或者岗位外，", .ban, "以民族、性别、宗教信仰、户籍、婚姻以及身体状况等与劳动岗位无关的因素为由，对劳动者就业设置歧视性限制"⟩⟩
theorem rule_f70dffa541a2_27 (a b : Evidence) :
    verified check_f70dffa541a2_27.first a (review check_f70dffa541a2_27 a b).1 ∧
    verified check_f70dffa541a2_27.second b (review check_f70dffa541a2_27 a b).2 :=
  verified_pair check_f70dffa541a2_27 a b
example : tests check_f70dffa541a2_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第三十五条（节选）　审计机关就审计事项进行调查时，经县级以上审计机关负责人批准，有权依法查询被审计单位在金融机构开设的帐户和存款情况，有关金融机构应当予以协助，并提供证明材料。
权利和义务分句分别核对
-/
def check_21f3867fc71d_35 : Rule :=
  ⟨⟨"审计机关就审计事项进行调查时，经县级以上审计机关负责人批准，", .right, "依法查询被审计单位在金融机构开设的帐户和存款情况"⟩, ⟨"有关金融机构", .duty, "予以协助，并提供证明材料"⟩⟩
theorem rule_21f3867fc71d_35 (a b : Evidence) :
    verified check_21f3867fc71d_35.first a (review check_21f3867fc71d_35 a b).1 ∧
    verified check_21f3867fc71d_35.second b (review check_21f3867fc71d_35 a b).2 :=
  verified_pair check_21f3867fc71d_35 a b
example : tests check_21f3867fc71d_35 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第二十二条（节选）　广播电台、电视台不得播放未取得制作经营许可的单位制作的广播电视节目；不得播放未取得发行许可的电视剧、动画片。
禁令和禁令分句分别核对
-/
def check_a6fb4b4326b4_22 : Rule :=
  ⟨⟨"广播电台、电视台", .ban, "播放未取得制作经营许可的单位制作的广播电视节目"⟩, ⟨"", .ban, "播放未取得发行许可的电视剧、动画片"⟩⟩
theorem rule_a6fb4b4326b4_22 (a b : Evidence) :
    verified check_a6fb4b4326b4_22.first a (review check_a6fb4b4326b4_22 a b).1 ∧
    verified check_a6fb4b4326b4_22.second b (review check_a6fb4b4326b4_22 a b).2 :=
  verified_pair check_a6fb4b4326b4_22 a b
example : tests check_a6fb4b4326b4_22 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第二十六条（节选）　工程建设招标人设有标底的，标底在开标前应当严格密封保存，任何人不得泄露。
义务和禁令分句分别核对
-/
def check_7e4076edc1b0_26 : Rule :=
  ⟨⟨"工程建设招标人设有标底的，标底在开标前", .duty, "严格密封保存"⟩, ⟨"任何人", .ban, "泄露"⟩⟩
theorem rule_7e4076edc1b0_26 (a b : Evidence) :
    verified check_7e4076edc1b0_26.first a (review check_7e4076edc1b0_26 a b).1 ∧
    verified check_7e4076edc1b0_26.second b (review check_7e4076edc1b0_26 a b).2 :=
  verified_pair check_7e4076edc1b0_26 a b
example : tests check_7e4076edc1b0_26 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第八条（节选）　志愿者可以将其身份信息、服务技能、服务时间、联系方式等个人基本信息，通过国务院民政部门指定的志愿服务信息系统自行注册，也可以通过志愿服务组织进行注册。
选项和选项分句分别核对
-/
def check_66b8747fe55b_8 : Rule :=
  ⟨⟨"志愿者", .option, "将其身份信息、服务技能、服务时间、联系方式等个人基本信息，通过国务院民政部门指定的志愿服务信息系统自行注册"⟩, ⟨"也", .option, "通过志愿服务组织进行注册"⟩⟩
theorem rule_66b8747fe55b_8 (a b : Evidence) :
    verified check_66b8747fe55b_8.first a (review check_66b8747fe55b_8 a b).1 ∧
    verified check_66b8747fe55b_8.second b (review check_66b8747fe55b_8 a b).2 :=
  verified_pair check_66b8747fe55b_8 a b
example : tests check_66b8747fe55b_8 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第十条（节选）　符合确立劳动关系情形的，平台企业、平台用工合作企业应当依法与新就业形态劳动者订立劳动合同，不得以订立其他书面协议等方式规避订立劳动合同，减损劳动者权益。
义务和禁令分句分别核对
-/
def check_e09639a590d7_10 : Rule :=
  ⟨⟨"符合确立劳动关系情形的，平台企业、平台用工合作企业", .duty, "依法与新就业形态劳动者订立劳动合同"⟩, ⟨"", .ban, "以订立其他书面协议等方式规避订立劳动合同，减损劳动者权益"⟩⟩
theorem rule_e09639a590d7_10 (a b : Evidence) :
    verified check_e09639a590d7_10.first a (review check_e09639a590d7_10 a b).1 ∧
    verified check_e09639a590d7_10.second b (review check_e09639a590d7_10 a b).2 :=
  verified_pair check_e09639a590d7_10 a b
example : tests check_e09639a590d7_10 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第二十七条（节选）　森林公园内的沼泽、河床、湖泊、溪流、瀑布等，除按照森林公园总体规划的要求进行整修、利用外，应当保持原貌，不得截流、改向、填堵或者进行其他改变。
义务和禁令分句分别核对
-/
def check_e7ee7db05ead_27 : Rule :=
  ⟨⟨"森林公园内的沼泽、河床、湖泊、溪流、瀑布等，除按照森林公园总体规划的要求进行整修、利用外，", .duty, "保持原貌"⟩, ⟨"", .ban, "截流、改向、填堵或者进行其他改变"⟩⟩
theorem rule_e7ee7db05ead_27 (a b : Evidence) :
    verified check_e7ee7db05ead_27.first a (review check_e7ee7db05ead_27 a b).1 ∧
    verified check_e7ee7db05ead_27.second b (review check_e7ee7db05ead_27 a b).2 :=
  verified_pair check_e7ee7db05ead_27 a b
example : tests check_e7ee7db05ead_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第十九条（节选）　水工程管理单位应当在水工程管理和保护范围的边界设立固定标志，任何单位和个人不得擅自移动和破坏。
义务和禁令分句分别核对
-/
def check_8c4a1da34f05_19 : Rule :=
  ⟨⟨"水工程管理单位", .duty, "在水工程管理和保护范围的边界设立固定标志"⟩, ⟨"任何单位和个人", .ban, "擅自移动和破坏"⟩⟩
theorem rule_8c4a1da34f05_19 (a b : Evidence) :
    verified check_8c4a1da34f05_19.first a (review check_8c4a1da34f05_19 a b).1 ∧
    verified check_8c4a1da34f05_19.second b (review check_8c4a1da34f05_19 a b).2 :=
  verified_pair check_8c4a1da34f05_19 a b
example : tests check_8c4a1da34f05_19 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第十九条（节选）　建设工程选址，应当尽可能避开不可移动红色资源；因特殊情况不能避开的，对不可移动红色资源应当尽可能实施原址保护。
义务和义务分句分别核对
-/
def check_e62c607305a7_19 : Rule :=
  ⟨⟨"建设工程选址，", .duty, "尽可能避开不可移动红色资源"⟩, ⟨"因特殊情况不能避开的，对不可移动红色资源", .duty, "尽可能实施原址保护"⟩⟩
theorem rule_e62c607305a7_19 (a b : Evidence) :
    verified check_e62c607305a7_19.first a (review check_e62c607305a7_19 a b).1 ∧
    verified check_e62c607305a7_19.second b (review check_e62c607305a7_19 a b).2 :=
  verified_pair check_e62c607305a7_19 a b
example : tests check_e62c607305a7_19 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第三十四条（节选）　城市园林绿化应当采用节水型浇灌方式，禁止采用漫灌等方式。
义务和禁令分句分别核对
-/
def check_bbd6fd231906_34 : Rule :=
  ⟨⟨"城市园林绿化", .duty, "采用节水型浇灌方式"⟩, ⟨"", .ban, "采用漫灌等方式"⟩⟩
theorem rule_bbd6fd231906_34 (a b : Evidence) :
    verified check_bbd6fd231906_34.first a (review check_bbd6fd231906_34 a b).1 ∧
    verified check_bbd6fd231906_34.second b (review check_bbd6fd231906_34 a b).2 :=
  verified_pair check_bbd6fd231906_34 a b
example : tests check_bbd6fd231906_34 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第十四条（节选）　协商代表参加集体协商视为正常劳动，用人单位应当保障协商代表履行职责所必需的工作条件和时间；协商代表因履行职责占用工作时间的，应当事先告知用人单位。
义务和义务分句分别核对
-/
def check_cd8f31594cfb_14 : Rule :=
  ⟨⟨"协商代表参加集体协商视为正常劳动，用人单位", .duty, "保障协商代表履行职责所必需的工作条件和时间"⟩, ⟨"协商代表因履行职责占用工作时间的，", .duty, "事先告知用人单位"⟩⟩
theorem rule_cd8f31594cfb_14 (a b : Evidence) :
    verified check_cd8f31594cfb_14.first a (review check_cd8f31594cfb_14 a b).1 ∧
    verified check_cd8f31594cfb_14.second b (review check_cd8f31594cfb_14 a b).2 :=
  verified_pair check_cd8f31594cfb_14 a b
example : tests check_cd8f31594cfb_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第三十七条（节选）　预算执行中，各级人民政府本级预算不同科目之间的资金需要调整的，县级以上人民政府应当提请常务委员会审查和批准，乡镇人民政府应当提请人民代表大会审查和批准。
义务和义务分句分别核对
-/
def check_b59635758246_37 : Rule :=
  ⟨⟨"预算执行中，各级人民政府本级预算不同科目之间的资金需要调整的，县级以上人民政府", .duty, "提请常务委员会审查和批准"⟩, ⟨"乡镇人民政府", .duty, "提请人民代表大会审查和批准"⟩⟩
theorem rule_b59635758246_37 (a b : Evidence) :
    verified check_b59635758246_37.first a (review check_b59635758246_37 a b).1 ∧
    verified check_b59635758246_37.second b (review check_b59635758246_37 a b).2 :=
  verified_pair check_b59635758246_37 a b
example : tests check_b59635758246_37 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第十四条（节选）　风景名胜区的河溪、泉水、瀑布、深潭的水流、水源，除按风景名胜区规划的要求整修、利用外，应当保持原状，不得截流、改向或者作其他改变。
义务和禁令分句分别核对
-/
def check_f60178427837_14 : Rule :=
  ⟨⟨"风景名胜区的河溪、泉水、瀑布、深潭的水流、水源，除按风景名胜区规划的要求整修、利用外，", .duty, "保持原状"⟩, ⟨"", .ban, "截流、改向或者作其他改变"⟩⟩
theorem rule_f60178427837_14 (a b : Evidence) :
    verified check_f60178427837_14.first a (review check_f60178427837_14 a b).1 ∧
    verified check_f60178427837_14.second b (review check_f60178427837_14 a b).2 :=
  verified_pair check_f60178427837_14 a b
example : tests check_f60178427837_14 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
