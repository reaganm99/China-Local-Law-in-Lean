import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第八条（节选）　本市义务教育实行免试入学制度，
制度运行与推行核对
-/
def check_309203bf7c3a_8 : Rule :=
  ⟨"本市义务教育", .stated, "", .operate, none, "免试入学制度"⟩
theorem rule_309203bf7c3a_8 (e : Evidence) :
    review check_309203bf7c3a_8 e = .matched ↔ confirmed check_309203bf7c3a_8 e :=
  matched_iff check_309203bf7c3a_8 e
example : tests check_309203bf7c3a_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第三十五条（节选）　本市实行统一的教师职务制度。
制度运行与推行核对
-/
def check_309203bf7c3a_35 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "统一的教师职务制度"⟩
theorem rule_309203bf7c3a_35 (e : Evidence) :
    review check_309203bf7c3a_35 e = .matched ↔ confirmed check_309203bf7c3a_35 e :=
  matched_iff check_309203bf7c3a_35 e
example : tests check_309203bf7c3a_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第十九条（节选）　产品质量实行以抽查为主要方式的监督检查制度，
制度运行与推行核对
-/
def check_0dd2d8b7571c_19 : Rule :=
  ⟨"产品质量", .stated, "", .operate, none, "以抽查为主要方式的监督检查制度"⟩
theorem rule_0dd2d8b7571c_19 (e : Evidence) :
    review check_0dd2d8b7571c_19 e = .matched ↔ confirmed check_0dd2d8b7571c_19 e :=
  matched_iff check_0dd2d8b7571c_19 e
example : tests check_0dd2d8b7571c_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第十六条（节选）　本市建立健全知识产权快速协同保护机制，
制度建立和完善分项核对
-/
def check_f5a18c8da102_16 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "知识产权快速协同保护机制"⟩
theorem rule_f5a18c8da102_16 (e : Evidence) :
    review check_f5a18c8da102_16 e = .matched ↔ confirmed check_f5a18c8da102_16 e :=
  matched_iff check_f5a18c8da102_16 e
example : tests check_f5a18c8da102_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第二十四条（节选）　市、区县（自治县）人民政府建立健全人力资源服务体制机制，
制度建立和完善分项核对
-/
def check_f5a18c8da102_24 : Rule :=
  ⟨"市、区县（自治县）人民政府", .stated, "", .establish, (some .strengthen), "人力资源服务体制机制"⟩
theorem rule_f5a18c8da102_24 (e : Evidence) :
    review check_f5a18c8da102_24 e = .matched ↔ confirmed check_f5a18c8da102_24 e :=
  matched_iff check_f5a18c8da102_24 e
example : tests check_f5a18c8da102_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第六十条（节选）　市、区县（自治县）人民政府建立健全跨部门、跨区域行政执法联动响应和协作机制，
制度建立和完善分项核对
-/
def check_f5a18c8da102_60 : Rule :=
  ⟨"市、区县（自治县）人民政府", .stated, "", .establish, (some .strengthen), "跨部门、跨区域行政执法联动响应和协作机制"⟩
theorem rule_f5a18c8da102_60 (e : Evidence) :
    review check_f5a18c8da102_60 e = .matched ↔ confirmed check_f5a18c8da102_60 e :=
  matched_iff check_f5a18c8da102_60 e
example : tests check_f5a18c8da102_60 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第七条（节选）　国家机关信访工作实行领导责任制。
制度运行与推行核对
-/
def check_1c2cf33144fc_7 : Rule :=
  ⟨"国家机关信访工作", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_1c2cf33144fc_7 (e : Evidence) :
    review check_1c2cf33144fc_7 e = .matched ↔ confirmed check_1c2cf33144fc_7 e :=
  matched_iff check_1c2cf33144fc_7 e
example : tests check_1c2cf33144fc_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第三条（节选）　市、区县（自治县）人民政府建立反不正当竞争工作协调机制，
制度建设动作核对
-/
def check_1e0c451093a7_3 : Rule :=
  ⟨"市、区县（自治县）人民政府", .stated, "", .establish, none, "反不正当竞争工作协调机制"⟩
theorem rule_1e0c451093a7_3 (e : Evidence) :
    review check_1e0c451093a7_3 e = .matched ↔ confirmed check_1e0c451093a7_3 e :=
  matched_iff check_1e0c451093a7_3 e
example : tests check_1e0c451093a7_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第三十一条（节选）　本市建立政府引导、市场主导、行业自律、社会参与的公平竞争社会共治机制，
制度建设动作核对
-/
def check_1e0c451093a7_31 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "政府引导、市场主导、行业自律、社会参与的公平竞争社会共治机制"⟩
theorem rule_1e0c451093a7_31 (e : Evidence) :
    review check_1e0c451093a7_31 e = .matched ↔ confirmed check_1e0c451093a7_31 e :=
  matched_iff check_1e0c451093a7_31 e
example : tests check_1e0c451093a7_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第二十八条（节选）　试卷评判人员实行回避制度。
制度运行与推行核对
-/
def check_dcc49163d979_28 : Rule :=
  ⟨"试卷评判人员", .stated, "", .operate, none, "回避制度"⟩
theorem rule_dcc49163d979_28 (e : Evidence) :
    review check_dcc49163d979_28 e = .matched ↔ confirmed check_dcc49163d979_28 e :=
  matched_iff check_dcc49163d979_28 e
example : tests check_dcc49163d979_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第五十八条（节选）　本市实行土地储备制度，
制度运行与推行核对
-/
def check_22e4e7aa1373_58 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "土地储备制度"⟩
theorem rule_22e4e7aa1373_58 (e : Evidence) :
    review check_22e4e7aa1373_58 e = .matched ↔ confirmed check_22e4e7aa1373_58 e :=
  matched_iff check_22e4e7aa1373_58 e
example : tests check_22e4e7aa1373_58 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第六十六条（节选）　本市建立土地督察制度。
制度建设动作核对
-/
def check_22e4e7aa1373_66 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "土地督察制度"⟩
theorem rule_22e4e7aa1373_66 (e : Evidence) :
    review check_22e4e7aa1373_66 e = .matched ↔ confirmed check_22e4e7aa1373_66 e :=
  matched_iff check_22e4e7aa1373_66 e
example : tests check_22e4e7aa1373_66 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第六条（节选）　市、区县（自治县）生态环境主管部门对本行政区域的大气污染防治实施统一监督管理，
制度运行与推行核对
-/
def check_01c5111672d9_6 : Rule :=
  ⟨"市、区县（自治县）生态环境主管部门对本行政区域的大气污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_01c5111672d9_6 (e : Evidence) :
    review check_01c5111672d9_6 e = .matched ↔ confirmed check_01c5111672d9_6 e :=
  matched_iff check_01c5111672d9_6 e
example : tests check_01c5111672d9_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第十六条（节选）　天然气经营实行特许经营制度。
制度运行与推行核对
-/
def check_bb459f0b56b4_16 : Rule :=
  ⟨"天然气经营", .stated, "", .operate, none, "特许经营制度"⟩
theorem rule_bb459f0b56b4_16 (e : Evidence) :
    review check_bb459f0b56b4_16 e = .matched ↔ confirmed check_bb459f0b56b4_16 e :=
  matched_iff check_bb459f0b56b4_16 e
example : tests check_bb459f0b56b4_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第四条（节选）　升挂国旗的机构依法对各自管辖范围内国旗的升挂、使用和收回实施监督管理。
制度运行与推行核对
-/
def check_493407d72339_4 : Rule :=
  ⟨"升挂国旗的机构依法对各自管辖范围内国旗的升挂、使用和收回", .stated, "", .implement, none, "监督管理"⟩
theorem rule_493407d72339_4 (e : Evidence) :
    review check_493407d72339_4 e = .matched ↔ confirmed check_493407d72339_4 e :=
  matched_iff check_493407d72339_4 e
example : tests check_493407d72339_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第十条（节选）　学校实行教师年度考核制度，
制度运行与推行核对
-/
def check_24fccb016346_10 : Rule :=
  ⟨"学校", .stated, "", .operate, none, "教师年度考核制度"⟩
theorem rule_24fccb016346_10 (e : Evidence) :
    review check_24fccb016346_10 e = .matched ↔ confirmed check_24fccb016346_10 e :=
  matched_iff check_24fccb016346_10 e
example : tests check_24fccb016346_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第十五条（节选）　捕捞生产实行限额限期间捕捞制度。
制度运行与推行核对
-/
def check_d8770e9b5b00_15 : Rule :=
  ⟨"捕捞生产", .stated, "", .operate, none, "限额限期间捕捞制度"⟩
theorem rule_d8770e9b5b00_15 (e : Evidence) :
    review check_d8770e9b5b00_15 e = .matched ↔ confirmed check_d8770e9b5b00_15 e :=
  matched_iff check_d8770e9b5b00_15 e
example : tests check_d8770e9b5b00_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第二十四条（节选）　市人力资源社会保障部门会同有关部门和单位建立健全终身职业技能培训制度，
制度建立和完善分项核对
-/
def check_7886f47ea6fe_24 : Rule :=
  ⟨"市人力资源社会保障部门会同有关部门和单位", .stated, "", .establish, (some .strengthen), "终身职业技能培训制度"⟩
theorem rule_7886f47ea6fe_24 (e : Evidence) :
    review check_7886f47ea6fe_24 e = .matched ↔ confirmed check_7886f47ea6fe_24 e :=
  matched_iff check_7886f47ea6fe_24 e
example : tests check_7886f47ea6fe_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第五十二条（节选）　承担有移民搬迁安置任务的乡（镇）、街道实行会计委派制度，
制度运行与推行核对
-/
def check_540e00300e52_52 : Rule :=
  ⟨"承担有移民搬迁安置任务的乡（镇）、街道", .stated, "", .operate, none, "会计委派制度"⟩
theorem rule_540e00300e52_52 (e : Evidence) :
    review check_540e00300e52_52 e = .matched ↔ confirmed check_540e00300e52_52 e :=
  matched_iff check_540e00300e52_52 e
example : tests check_540e00300e52_52 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第二十八条（节选）　人力资源和社会保障行政部门会同统计部门建立人力资源调查统计制度，
制度建设动作核对
-/
def check_e3ea40d64a96_28 : Rule :=
  ⟨"人力资源和社会保障行政部门会同统计部门", .stated, "", .establish, none, "人力资源调查统计制度"⟩
theorem rule_e3ea40d64a96_28 (e : Evidence) :
    review check_e3ea40d64a96_28 e = .matched ↔ confirmed check_e3ea40d64a96_28 e :=
  matched_iff check_e3ea40d64a96_28 e
example : tests check_e3ea40d64a96_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第十条（节选）　市容环境卫生管理实行责任区制度。
制度运行与推行核对
-/
def check_2d3be3925d68_10 : Rule :=
  ⟨"市容环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_2d3be3925d68_10 (e : Evidence) :
    review check_2d3be3925d68_10 e = .matched ↔ confirmed check_2d3be3925d68_10 e :=
  matched_iff check_2d3be3925d68_10 e
example : tests check_2d3be3925d68_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第三条（节选）　市住房城乡建设主管部门对全市建筑活动实施统一监督管理。
制度运行与推行核对
-/
def check_9502480e74c6_3 : Rule :=
  ⟨"市住房城乡建设主管部门对全市建筑活动", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_9502480e74c6_3 (e : Evidence) :
    review check_9502480e74c6_3 e = .matched ↔ confirmed check_9502480e74c6_3 e :=
  matched_iff check_9502480e74c6_3 e
example : tests check_9502480e74c6_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第四十三条（节选）　建筑工程实行安全监督管理制度。
制度运行与推行核对
-/
def check_9502480e74c6_43 : Rule :=
  ⟨"建筑工程", .stated, "", .operate, none, "安全监督管理制度"⟩
theorem rule_9502480e74c6_43 (e : Evidence) :
    review check_9502480e74c6_43 e = .matched ↔ confirmed check_9502480e74c6_43 e :=
  matched_iff check_9502480e74c6_43 e
example : tests check_9502480e74c6_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第五十七条（节选）　建筑工程实行质量保修制度。
制度运行与推行核对
-/
def check_9502480e74c6_57 : Rule :=
  ⟨"建筑工程", .stated, "", .operate, none, "质量保修制度"⟩
theorem rule_9502480e74c6_57 (e : Evidence) :
    review check_9502480e74c6_57 e = .matched ↔ confirmed check_9502480e74c6_57 e :=
  matched_iff check_9502480e74c6_57 e
example : tests check_9502480e74c6_57 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第十五条（节选）　技术合同实行认定登记和备案登记制度。
制度运行与推行核对
-/
def check_a3e27370ee86_15 : Rule :=
  ⟨"技术合同", .stated, "", .operate, none, "认定登记和备案登记制度"⟩
theorem rule_a3e27370ee86_15 (e : Evidence) :
    review check_a3e27370ee86_15 e = .matched ↔ confirmed check_a3e27370ee86_15 e :=
  matched_iff check_a3e27370ee86_15 e
example : tests check_a3e27370ee86_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第六条（节选）　本市建立健全统一规范、信息共享的招标投标交易平台体系，
制度建立和完善分项核对
-/
def check_52e643524797_6 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "统一规范、信息共享的招标投标交易平台体系"⟩
theorem rule_52e643524797_6 (e : Evidence) :
    review check_52e643524797_6 e = .matched ↔ confirmed check_52e643524797_6 e :=
  matched_iff check_52e643524797_6 e
example : tests check_52e643524797_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第七条（节选）　本市建立统一的招标投标领域信用分级分类管理制度，
制度建设动作核对
-/
def check_52e643524797_7 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "统一的招标投标领域信用分级分类管理制度"⟩
theorem rule_52e643524797_7 (e : Evidence) :
    review check_52e643524797_7 e = .matched ↔ confirmed check_52e643524797_7 e :=
  matched_iff check_52e643524797_7 e
example : tests check_52e643524797_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第四十七条（节选）　本市建立健全招标人对评标报告的审核制度。
制度建立和完善分项核对
-/
def check_52e643524797_47 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "招标人对评标报告的审核制度"⟩
theorem rule_52e643524797_47 (e : Evidence) :
    review check_52e643524797_47 e = .matched ↔ confirmed check_52e643524797_47 e :=
  matched_iff check_52e643524797_47 e
example : tests check_52e643524797_47 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第六十七条（节选）　本市实行旅游服务质量等级评定制度。
制度运行与推行核对
-/
def check_f9de6045d20c_67 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "旅游服务质量等级评定制度"⟩
theorem rule_f9de6045d20c_67 (e : Evidence) :
    review check_f9de6045d20c_67 e = .matched ↔ confirmed check_f9de6045d20c_67 e :=
  matched_iff check_f9de6045d20c_67 e
example : tests check_f9de6045d20c_67 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第八条（节选）　本市建立健全智能网联汽车区域协同创新合作机制，
制度建立和完善分项核对
-/
def check_9b47cd5a9146_8 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "智能网联汽车区域协同创新合作机制"⟩
theorem rule_9b47cd5a9146_8 (e : Evidence) :
    review check_9b47cd5a9146_8 e = .matched ↔ confirmed check_9b47cd5a9146_8 e :=
  matched_iff check_9b47cd5a9146_8 e
example : tests check_9b47cd5a9146_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第三十五条（节选）　市标准化行政主管部门对地方专业标准化技术委员会实行统一规划、组建和管理。
制度运行与推行核对
-/
def check_3439c55e06f6_35 : Rule :=
  ⟨"市标准化行政主管部门对地方专业标准化技术委员会", .stated, "", .operate, none, "统一规划、组建和管理"⟩
theorem rule_3439c55e06f6_35 (e : Evidence) :
    review check_3439c55e06f6_35 e = .matched ↔ confirmed check_3439c55e06f6_35 e :=
  matched_iff check_3439c55e06f6_35 e
example : tests check_3439c55e06f6_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第三十一条（节选）　本市完善科技资源开放共享机制，
制度建设动作核对
-/
def check_b9136bcbbbc2_31 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "科技资源开放共享机制"⟩
theorem rule_b9136bcbbbc2_31 (e : Evidence) :
    review check_b9136bcbbbc2_31 e = .matched ↔ confirmed check_b9136bcbbbc2_31 e :=
  matched_iff check_b9136bcbbbc2_31 e
example : tests check_b9136bcbbbc2_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第六条（节选）　市、区县（自治县）生态环境主管部门对本行政区域内的水污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_a2ce1adef102_6 : Rule :=
  ⟨"市、区县（自治县）生态环境主管部门对本行政区域内的水污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_a2ce1adef102_6 (e : Evidence) :
    review check_a2ce1adef102_6 e = .matched ↔ confirmed check_a2ce1adef102_6 e :=
  matched_iff check_a2ce1adef102_6 e
example : tests check_a2ce1adef102_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第十九条（节选）　本市建立水生态环境质量监测和水污染物排放监测制度。
制度建设动作核对
-/
def check_a2ce1adef102_19 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "水生态环境质量监测和水污染物排放监测制度"⟩
theorem rule_a2ce1adef102_19 (e : Evidence) :
    review check_a2ce1adef102_19 e = .matched ↔ confirmed check_a2ce1adef102_19 e :=
  matched_iff check_a2ce1adef102_19 e
example : tests check_a2ce1adef102_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第十六条（节选）　市、区县（自治县）环境保护主管部门对饮用水水源的水污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_53a67d8c3adb_16 : Rule :=
  ⟨"市、区县（自治县）环境保护主管部门对饮用水水源的水污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_53a67d8c3adb_16 (e : Evidence) :
    review check_53a67d8c3adb_16 e = .matched ↔ confirmed check_53a67d8c3adb_16 e :=
  matched_iff check_53a67d8c3adb_16 e
example : tests check_53a67d8c3adb_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第十四条（节选）　燃气经营许可证实行一点一证制度。
制度运行与推行核对
-/
def check_cd55c1200222_14 : Rule :=
  ⟨"燃气经营许可证", .stated, "", .operate, none, "一点一证制度"⟩
theorem rule_cd55c1200222_14 (e : Evidence) :
    review check_cd55c1200222_14 e = .matched ↔ confirmed check_cd55c1200222_14 e :=
  matched_iff check_cd55c1200222_14 e
example : tests check_cd55c1200222_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第五条（节选）　本市实行全民爱国卫生义务劳动、周末卫生日、爱国卫生月、卫生责任区、卫生单位检查评比等制度。
制度运行与推行核对
-/
def check_bd80839530a4_5 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "全民爱国卫生义务劳动、周末卫生日、爱国卫生月、卫生责任区、卫生单位检查评比等制度"⟩
theorem rule_bd80839530a4_5 (e : Evidence) :
    review check_bd80839530a4_5 e = .matched ↔ confirmed check_bd80839530a4_5 e :=
  matched_iff check_bd80839530a4_5 e
example : tests check_bd80839530a4_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第十一条（节选）　爱国卫生工作实行目标管理责任制。
制度运行与推行核对
-/
def check_bd80839530a4_11 : Rule :=
  ⟨"爱国卫生工作", .stated, "", .operate, none, "目标管理责任制"⟩
theorem rule_bd80839530a4_11 (e : Evidence) :
    review check_bd80839530a4_11 e = .matched ↔ confirmed check_bd80839530a4_11 e :=
  matched_iff check_bd80839530a4_11 e
example : tests check_bd80839530a4_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第二十二条（节选）　爱国卫生工作实行专门监督与社会监督相结合的卫生监督制度。
制度运行与推行核对
-/
def check_bd80839530a4_22 : Rule :=
  ⟨"爱国卫生工作", .stated, "", .operate, none, "专门监督与社会监督相结合的卫生监督制度"⟩
theorem rule_bd80839530a4_22 (e : Evidence) :
    review check_bd80839530a4_22 e = .matched ↔ confirmed check_bd80839530a4_22 e :=
  matched_iff check_bd80839530a4_22 e
example : tests check_bd80839530a4_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第五十五条（节选）　本市对土壤环境保护实行污染程度分级和用途分类管理，
制度运行与推行核对
-/
def check_35b3ceb95a12_55 : Rule :=
  ⟨"本市对土壤环境保护", .stated, "", .operate, none, "污染程度分级和用途分类管理"⟩
theorem rule_35b3ceb95a12_55 (e : Evidence) :
    review check_35b3ceb95a12_55 e = .matched ↔ confirmed check_35b3ceb95a12_55 e :=
  matched_iff check_35b3ceb95a12_55 e
example : tests check_35b3ceb95a12_55 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第二十二条（节选）　本市建立市场导向的存量专利筛选评价、供需对接、推广应用、跟踪反馈机制，
制度建设动作核对
-/
def check_cadb0a146849_22 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "市场导向的存量专利筛选评价、供需对接、推广应用、跟踪反馈机制"⟩
theorem rule_cadb0a146849_22 (e : Evidence) :
    review check_cadb0a146849_22 e = .matched ↔ confirmed check_cadb0a146849_22 e :=
  matched_iff check_cadb0a146849_22 e
example : tests check_cadb0a146849_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第十六条（节选）　公共信用信息实行目录管理。
制度运行与推行核对
-/
def check_380fb232551f_16 : Rule :=
  ⟨"公共信用信息", .stated, "", .operate, none, "目录管理"⟩
theorem rule_380fb232551f_16 (e : Evidence) :
    review check_380fb232551f_16 e = .matched ↔ confirmed check_380fb232551f_16 e :=
  matched_iff check_380fb232551f_16 e
example : tests check_380fb232551f_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第三十四条（节选）　失信惩戒措施实行清单制管理。
制度运行与推行核对
-/
def check_380fb232551f_34 : Rule :=
  ⟨"失信惩戒措施", .stated, "", .operate, none, "清单制管理"⟩
theorem rule_380fb232551f_34 (e : Evidence) :
    review check_380fb232551f_34 e = .matched ↔ confirmed check_380fb232551f_34 e :=
  matched_iff check_380fb232551f_34 e
example : tests check_380fb232551f_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第二十三条（节选）　本市建立以企业为主体、市场为导向、产学研深度融合的技术创新体系，
制度建设动作核对
-/
def check_5d8cb914bc4c_23 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "以企业为主体、市场为导向、产学研深度融合的技术创新体系"⟩
theorem rule_5d8cb914bc4c_23 (e : Evidence) :
    review check_5d8cb914bc4c_23 e = .matched ↔ confirmed check_5d8cb914bc4c_23 e :=
  matched_iff check_5d8cb914bc4c_23 e
example : tests check_5d8cb914bc4c_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第三十六条（节选）　本市建立灵活的人才引进机制，
制度建设动作核对
-/
def check_5d8cb914bc4c_36 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "灵活的人才引进机制"⟩
theorem rule_5d8cb914bc4c_36 (e : Evidence) :
    review check_5d8cb914bc4c_36 e = .matched ↔ confirmed check_5d8cb914bc4c_36 e :=
  matched_iff check_5d8cb914bc4c_36 e
example : tests check_5d8cb914bc4c_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第四十八条（节选）　本市建立区域科技创新合作机制，
制度建设动作核对
-/
def check_5d8cb914bc4c_48 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "区域科技创新合作机制"⟩
theorem rule_5d8cb914bc4c_48 (e : Evidence) :
    review check_5d8cb914bc4c_48 e = .matched ↔ confirmed check_5d8cb914bc4c_48 e :=
  matched_iff check_5d8cb914bc4c_48 e
example : tests check_5d8cb914bc4c_48 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第五条（节选）　市、区县（自治县）建立红色资源保护传承工作联席会议制度，
制度建设动作核对
-/
def check_460a103c8bc2_5 : Rule :=
  ⟨"市、区县（自治县）", .stated, "", .establish, none, "红色资源保护传承工作联席会议制度"⟩
theorem rule_460a103c8bc2_5 (e : Evidence) :
    review check_460a103c8bc2_5 e = .matched ↔ confirmed check_460a103c8bc2_5 e :=
  matched_iff check_460a103c8bc2_5 e
example : tests check_460a103c8bc2_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第二十四条（节选）　本市建立基本养老金正常调整机制，
制度建设动作核对
-/
def check_829fc067c267_24 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "基本养老金正常调整机制"⟩
theorem rule_829fc067c267_24 (e : Evidence) :
    review check_829fc067c267_24 e = .matched ↔ confirmed check_829fc067c267_24 e :=
  matched_iff check_829fc067c267_24 e
example : tests check_829fc067c267_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第十条（节选）　本市与其他省、自治区、直辖市建立艾滋病防治协作机制，
制度建设动作核对
-/
def check_bf2be12d91e4_10 : Rule :=
  ⟨"本市与其他省、自治区、直辖市", .stated, "", .establish, none, "艾滋病防治协作机制"⟩
theorem rule_bf2be12d91e4_10 (e : Evidence) :
    review check_bf2be12d91e4_10 e = .matched ↔ confirmed check_bf2be12d91e4_10 e :=
  matched_iff check_bf2be12d91e4_10 e
example : tests check_bf2be12d91e4_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第二十二条（节选）　蚕种冷库由市蚕种管理机构实行统一管理，
制度运行与推行核对
-/
def check_bc4b0a915e8e_22 : Rule :=
  ⟨"蚕种冷库由市蚕种管理机构", .stated, "", .operate, none, "统一管理"⟩
theorem rule_bc4b0a915e8e_22 (e : Evidence) :
    review check_bc4b0a915e8e_22 e = .matched ↔ confirmed check_bc4b0a915e8e_22 e :=
  matched_iff check_bc4b0a915e8e_22 e
example : tests check_bc4b0a915e8e_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第十九条（节选）　长江防护林体系建设实行阶段检查、年度检查、竣工验收制度。
制度运行与推行核对
-/
def check_57f5748c07d4_19 : Rule :=
  ⟨"长江防护林体系建设", .stated, "", .operate, none, "阶段检查、年度检查、竣工验收制度"⟩
theorem rule_57f5748c07d4_19 (e : Evidence) :
    review check_57f5748c07d4_19 e = .matched ↔ confirmed check_57f5748c07d4_19 e :=
  matched_iff check_57f5748c07d4_19 e
example : tests check_57f5748c07d4_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第十一条（节选）　本市建立健全预防未成年人犯罪工作信息共享和风险预警机制，
制度建立和完善分项核对
-/
def check_da9d7d22325c_11 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "预防未成年人犯罪工作信息共享和风险预警机制"⟩
theorem rule_da9d7d22325c_11 (e : Evidence) :
    review check_da9d7d22325c_11 e = .matched ↔ confirmed check_da9d7d22325c_11 e :=
  matched_iff check_da9d7d22325c_11 e
example : tests check_da9d7d22325c_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
