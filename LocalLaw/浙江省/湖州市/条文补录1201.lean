import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第十六条（节选）　文化和旅游部门应当会同市场监督管理等有关部门完善监督管理制度，
会同办理
-/
def check_3e788260db51_16 : Rule := ⟨.joint, "文化和旅游部门", "会同市场监督管理等有关部门", "完善监督管理制度"⟩
theorem rule_3e788260db51_16 (e : Evidence) :
    review check_3e788260db51_16 e = .complete ↔ fulfilled check_3e788260db51_16 e :=
  complete_iff check_3e788260db51_16 e
example : tests check_3e788260db51_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文节选
第十一条（节选）　乡镇街道行政规范性文件修改、废止、改变、撤销后，其他行政规范性文件存在相同问题的，乡镇人民政府、街道办事处应当及时修改或者废止。
及时办理
-/
def check_b1d85655ba10_11 : Rule := ⟨.time, "乡镇街道行政规范性文件修改、废止、改变、撤销后，其他行政规范性文件存在相同问题的，乡镇人民政府、街道办事处", "及时", "修改或者废止"⟩
theorem rule_b1d85655ba10_11 (e : Evidence) :
    review check_b1d85655ba10_11 e = .complete ↔ fulfilled check_b1d85655ba10_11 e :=
  complete_iff check_b1d85655ba10_11 e
example : tests check_b1d85655ba10_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文节选
第十二条（节选）　人大街道工委应当每年向区县人民代表大会常务委员会书面报告开展备案审查工作情况，
逐年办理
-/
def check_b1d85655ba10_12 : Rule := ⟨.period, "人大街道工委", "每年", "向区县人民代表大会常务委员会书面报告开展备案审查工作情况"⟩
theorem rule_b1d85655ba10_12 (e : Evidence) :
    review check_b1d85655ba10_12 e = .complete ↔ fulfilled check_b1d85655ba10_12 e :=
  complete_iff check_b1d85655ba10_12 e
example : tests check_b1d85655ba10_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文节选
第六条（节选）　市、区县人民政府应当定期组织开展城乡社区体育健身设施的统计调查、资源调查，
周期办理
-/
def check_62ccfc1bdc97_6 : Rule := ⟨.period, "市、区县人民政府", "定期", "组织开展城乡社区体育健身设施的统计调查、资源调查"⟩
theorem rule_62ccfc1bdc97_6 (e : Evidence) :
    review check_62ccfc1bdc97_6 e = .complete ↔ fulfilled check_62ccfc1bdc97_6 e :=
  complete_iff check_62ccfc1bdc97_6 e
example : tests check_62ccfc1bdc97_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第十一条（节选）　民政部门应当会同自然资源和规划等部门按照城乡一体、就近便利、相对集中、医养康养结合的原则，
会同办理
-/
def check_0f1d40b64078_11 : Rule := ⟨.joint, "民政部门", "会同自然资源和规划等部门", "按照城乡一体、就近便利、相对集中、医养康养结合的原则"⟩
theorem rule_0f1d40b64078_11 (e : Evidence) :
    review check_0f1d40b64078_11 e = .complete ↔ fulfilled check_0f1d40b64078_11 e :=
  complete_iff check_0f1d40b64078_11 e
example : tests check_0f1d40b64078_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第二十四条（节选）　民政部门应当会同市场监督管理部门建立居家养老助餐服务质量的评价和监督体系。
会同办理
-/
def check_0f1d40b64078_24 : Rule := ⟨.joint, "民政部门", "会同市场监督管理部门", "建立居家养老助餐服务质量的评价和监督体系"⟩
theorem rule_0f1d40b64078_24 (e : Evidence) :
    review check_0f1d40b64078_24 e = .complete ↔ fulfilled check_0f1d40b64078_24 e :=
  complete_iff check_0f1d40b64078_24 e
example : tests check_0f1d40b64078_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第二十九条（节选）　民政部门应当会同卫生健康、医疗保障部门推进乡镇（街道）康养联合体建设，
会同办理
-/
def check_0f1d40b64078_29 : Rule := ⟨.joint, "民政部门", "会同卫生健康、医疗保障部门", "推进乡镇（街道）康养联合体建设"⟩
theorem rule_0f1d40b64078_29 (e : Evidence) :
    review check_0f1d40b64078_29 e = .complete ↔ fulfilled check_0f1d40b64078_29 e :=
  complete_iff check_0f1d40b64078_29 e
example : tests check_0f1d40b64078_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第十三条（节选）　对不听劝阻、制止的，应当及时报告卫生健康主管部门和协助取证，
及时办理
-/
def check_e82a6e792077_13 : Rule := ⟨.time, "对不听劝阻、制止的，", "及时", "报告卫生健康主管部门和协助取证"⟩
theorem rule_e82a6e792077_13 (e : Evidence) :
    review check_e82a6e792077_13 e = .complete ↔ fulfilled check_e82a6e792077_13 e :=
  complete_iff check_e82a6e792077_13 e
example : tests check_e82a6e792077_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第十五条（节选）　市场监督管理部门应当会同相关部门推进智能网联车辆相关标准的制定和实施。
会同办理
-/
def check_88b65eb38de8_15 : Rule := ⟨.joint, "市场监督管理部门", "会同相关部门", "推进智能网联车辆相关标准的制定和实施"⟩
theorem rule_88b65eb38de8_15 (e : Evidence) :
    review check_88b65eb38de8_15 e = .complete ↔ fulfilled check_88b65eb38de8_15 e :=
  complete_iff check_88b65eb38de8_15 e
example : tests check_88b65eb38de8_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第二十四条（节选）　智能网联车辆发生故障、交通事故等影响道路交通安全的情况以及遇到交通临时管控时，安全员应当及时采取应急处置措施，
及时办理
-/
def check_88b65eb38de8_24 : Rule := ⟨.time, "智能网联车辆发生故障、交通事故等影响道路交通安全的情况以及遇到交通临时管控时，安全员", "及时", "采取应急处置措施"⟩
theorem rule_88b65eb38de8_24 (e : Evidence) :
    review check_88b65eb38de8_24 e = .complete ↔ fulfilled check_88b65eb38de8_24 e :=
  complete_iff check_88b65eb38de8_24 e
example : tests check_88b65eb38de8_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第九条（节选）　为桑基鱼塘系统保护工作做出突出贡献的组织和个人，市、相关区县人民政府应当按照有关规定给予褒扬激励。
依指定依据办理
-/
def check_84f01610e703_9 : Rule := ⟨.basis, "为桑基鱼塘系统保护工作做出突出贡献的组织和个人，市、相关区县人民政府", "按照有关规定", "给予褒扬激励"⟩
theorem rule_84f01610e703_9 (e : Evidence) :
    review check_84f01610e703_9 e = .complete ↔ fulfilled check_84f01610e703_9 e :=
  complete_iff check_84f01610e703_9 e
example : tests check_84f01610e703_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第八条（节选）　为湖笔保护和发展做出突出贡献的组织和个人，市、区县人民政府应当按照有关规定给予褒扬激励。
依指定依据办理
-/
def check_c360b4b296aa_8 : Rule := ⟨.basis, "为湖笔保护和发展做出突出贡献的组织和个人，市、区县人民政府", "按照有关规定", "给予褒扬激励"⟩
theorem rule_c360b4b296aa_8 (e : Evidence) :
    review check_c360b4b296aa_8 e = .complete ↔ fulfilled check_c360b4b296aa_8 e :=
  complete_iff check_c360b4b296aa_8 e
example : tests check_c360b4b296aa_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第十条（节选）　市文化广电旅游主管部门应当会同经济和信息化、发展和改革、自然资源和规划、建设等部门制定保护名录的具体管理办法，
会同办理
-/
def check_c360b4b296aa_10 : Rule := ⟨.joint, "市文化广电旅游主管部门", "会同经济和信息化、发展和改革、自然资源和规划、建设等部门", "制定保护名录的具体管理办法"⟩
theorem rule_c360b4b296aa_10 (e : Evidence) :
    review check_c360b4b296aa_10 e = .complete ↔ fulfilled check_c360b4b296aa_10 e :=
  complete_iff check_c360b4b296aa_10 e
example : tests check_c360b4b296aa_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第二十八条（节选）　备案机关应当及时将物业承接查验协议转送相关的街道办事处、乡镇人民政府和居（村）民委员会。
及时办理
-/
def check_4b20664d0edc_28 : Rule := ⟨.time, "备案机关", "及时", "将物业承接查验协议转送相关的街道办事处、乡镇人民政府和居（村）民委员会"⟩
theorem rule_4b20664d0edc_28 (e : Evidence) :
    review check_4b20664d0edc_28 e = .complete ↔ fulfilled check_4b20664d0edc_28 e :=
  complete_iff check_4b20664d0edc_28 e
example : tests check_4b20664d0edc_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第三十二条（节选）　自然资源和规划、农业农村等部门应当定期组织开展对野生动植物及其栖息地状况的调查、监测和评估，
周期办理
-/
def check_8e345b48dcf6_32 : Rule := ⟨.period, "自然资源和规划、农业农村等部门", "定期", "组织开展对野生动植物及其栖息地状况的调查、监测和评估"⟩
theorem rule_8e345b48dcf6_32 (e : Evidence) :
    review check_8e345b48dcf6_32 e = .complete ↔ fulfilled check_8e345b48dcf6_32 e :=
  complete_iff check_8e345b48dcf6_32 e
example : tests check_8e345b48dcf6_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第四十四条（节选）　生态环境主管部门应当会同有关部门按照国家和省有关要求，
会同办理
-/
def check_8e345b48dcf6_44 : Rule := ⟨.joint, "生态环境主管部门", "会同有关部门", "按照国家和省有关要求"⟩
theorem rule_8e345b48dcf6_44 (e : Evidence) :
    review check_8e345b48dcf6_44 e = .complete ↔ fulfilled check_8e345b48dcf6_44 e :=
  complete_iff check_8e345b48dcf6_44 e
example : tests check_8e345b48dcf6_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第十条（节选）　市交通运输主管部门应当会同市生态环境主管部门编制绿色港口发展规划，
会同办理
-/
def check_52f1fd04151d_10 : Rule := ⟨.joint, "市交通运输主管部门", "会同市生态环境主管部门", "编制绿色港口发展规划"⟩
theorem rule_52f1fd04151d_10 (e : Evidence) :
    review check_52f1fd04151d_10 e = .complete ↔ fulfilled check_52f1fd04151d_10 e :=
  complete_iff check_52f1fd04151d_10 e
example : tests check_52f1fd04151d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第二十二条（节选）　船舶应当按照有关规定配备相关设施，
依指定依据办理
-/
def check_52f1fd04151d_22 : Rule := ⟨.basis, "船舶", "按照有关规定", "配备相关设施"⟩
theorem rule_52f1fd04151d_22 (e : Evidence) :
    review check_52f1fd04151d_22 e = .complete ↔ fulfilled check_52f1fd04151d_22 e :=
  complete_iff check_52f1fd04151d_22 e
example : tests check_52f1fd04151d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第四十四条（节选）　处理结果应当及时向市金融工作部门、中央金融管理部门驻湖机构通报。
及时办理
-/
def check_27125dec9468_44 : Rule := ⟨.time, "处理结果", "及时", "向市金融工作部门、中央金融管理部门驻湖机构通报"⟩
theorem rule_27125dec9468_44 (e : Evidence) :
    review check_27125dec9468_44 e = .complete ↔ fulfilled check_27125dec9468_44 e :=
  complete_iff check_27125dec9468_44 e
example : tests check_27125dec9468_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第二十条（节选）　饲养家禽、家畜的，应当及时对家禽、家畜的粪便、尸体、污水等进行收集、贮存、清运，
及时办理
-/
def check_bc287a6484ac_20 : Rule := ⟨.time, "饲养家禽、家畜的，", "及时", "对家禽、家畜的粪便、尸体、污水等进行收集、贮存、清运"⟩
theorem rule_bc287a6484ac_20 (e : Evidence) :
    review check_bc287a6484ac_20 e = .complete ↔ fulfilled check_bc287a6484ac_20 e :=
  complete_iff check_bc287a6484ac_20 e
example : tests check_bc287a6484ac_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第二十四条（节选）　电力、电视、通讯、网络等管线运营单位应当定期对管线进行清（整）理，
周期办理
-/
def check_bc287a6484ac_24 : Rule := ⟨.period, "电力、电视、通讯、网络等管线运营单位", "定期", "对管线进行清（整）理"⟩
theorem rule_bc287a6484ac_24 (e : Evidence) :
    review check_bc287a6484ac_24 e = .complete ↔ fulfilled check_bc287a6484ac_24 e :=
  complete_iff check_bc287a6484ac_24 e
example : tests check_bc287a6484ac_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第二十条（节选）　市场监督管理部门应当及时将经营性停车场设立登记信息通过共享、交换等方式提供给综合行政执法等部门。
及时办理
-/
def check_613df14624c2_20 : Rule := ⟨.time, "市场监督管理部门", "及时", "将经营性停车场设立登记信息通过共享、交换等方式提供给综合行政执法等部门"⟩
theorem rule_613df14624c2_20 (e : Evidence) :
    review check_613df14624c2_20 e = .complete ↔ fulfilled check_613df14624c2_20 e :=
  complete_iff check_613df14624c2_20 e
example : tests check_613df14624c2_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第二十八条（节选）　停车场应当按照有关规定建设新能源汽车充电设施或者预留安装条件。
依指定依据办理
-/
def check_613df14624c2_28 : Rule := ⟨.basis, "停车场", "按照有关规定", "建设新能源汽车充电设施或者预留安装条件"⟩
theorem rule_613df14624c2_28 (e : Evidence) :
    review check_613df14624c2_28 e = .complete ↔ fulfilled check_613df14624c2_28 e :=
  complete_iff check_613df14624c2_28 e
example : tests check_613df14624c2_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第十九条（节选）　人力资源和社会保障主管部门应当会同有关部门推进零工市场、就业服务驿站、乡村实践站点等建设，
会同办理
-/
def check_ffaaabdffade_19 : Rule := ⟨.joint, "人力资源和社会保障主管部门", "会同有关部门", "推进零工市场、就业服务驿站、乡村实践站点等建设"⟩
theorem rule_ffaaabdffade_19 (e : Evidence) :
    review check_ffaaabdffade_19 e = .complete ↔ fulfilled check_ffaaabdffade_19 e :=
  complete_iff check_ffaaabdffade_19 e
example : tests check_ffaaabdffade_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第二十二条（节选）　人才工作综合主管部门应当会同有关部门对青年就业、创新、创业政策开展动态监测、定期评估。
会同办理
-/
def check_ffaaabdffade_22 : Rule := ⟨.joint, "人才工作综合主管部门", "会同有关部门", "对青年就业、创新、创业政策开展动态监测、定期评估"⟩
theorem rule_ffaaabdffade_22 (e : Evidence) :
    review check_ffaaabdffade_22 e = .complete ↔ fulfilled check_ffaaabdffade_22 e :=
  complete_iff check_ffaaabdffade_22 e
example : tests check_ffaaabdffade_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第二十五条（节选）　对观察期内发现的问题，应当及时引导、妥善处置，
及时办理
-/
def check_ffaaabdffade_25 : Rule := ⟨.time, "对观察期内发现的问题，", "及时", "引导、妥善处置"⟩
theorem rule_ffaaabdffade_25 (e : Evidence) :
    review check_ffaaabdffade_25 e = .complete ↔ fulfilled check_ffaaabdffade_25 e :=
  complete_iff check_ffaaabdffade_25 e
example : tests check_ffaaabdffade_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第二十九条（节选）　对当事人拒绝调解或者调解不成的，人民法院应当及时立案、审理，
及时办理
-/
def check_eaa655a05615_29 : Rule := ⟨.time, "对当事人拒绝调解或者调解不成的，人民法院", "及时", "立案、审理"⟩
theorem rule_eaa655a05615_29 (e : Evidence) :
    review check_eaa655a05615_29 e = .complete ↔ fulfilled check_eaa655a05615_29 e :=
  complete_iff check_eaa655a05615_29 e
example : tests check_eaa655a05615_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
