import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第七条（节选）　乌海市及周边地区实行重点大气污染物排放总量控制制度。
制度运行与推行核对
-/
def check_53686dbd0bf8_7 : Rule :=
  ⟨"乌海市及周边地区", .stated, "", .operate, none, "重点大气污染物排放总量控制制度"⟩
theorem rule_53686dbd0bf8_7 (e : Evidence) :
    review check_53686dbd0bf8_7 e = .matched ↔ confirmed check_53686dbd0bf8_7 e :=
  matched_iff check_53686dbd0bf8_7 e
example : tests check_53686dbd0bf8_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第二十七条（节选）　乌海市及周边地区大气污染联防联控联治应当实行政府主导、区域联动、单位施治、全民参与、社会监督的工作机制和网格化监管机制。
制度运行与推行核对
-/
def check_53686dbd0bf8_27 : Rule :=
  ⟨"乌海市及周边地区大气污染联防联控联治", .duty, "", .operate, none, "政府主导、区域联动、单位施治、全民参与、社会监督的工作机制和网格化监管机制"⟩
theorem rule_53686dbd0bf8_27 (e : Evidence) :
    review check_53686dbd0bf8_27 e = .matched ↔ confirmed check_53686dbd0bf8_27 e :=
  matched_iff check_53686dbd0bf8_27 e
example : tests check_53686dbd0bf8_27 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第十六条（节选）　元上都遗址保护工作的重大事项实行专家咨询论证制度。
制度运行与推行核对
-/
def check_853764cc5acd_16 : Rule :=
  ⟨"元上都遗址保护工作的重大事项", .stated, "", .operate, none, "专家咨询论证制度"⟩
theorem rule_853764cc5acd_16 (e : Evidence) :
    review check_853764cc5acd_16 e = .matched ↔ confirmed check_853764cc5acd_16 e :=
  matched_iff check_853764cc5acd_16 e
example : tests check_853764cc5acd_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第九条（节选）　自治区建立全方位建设模范自治区协调机制，
制度建设动作核对
-/
def check_930d1af38599_9 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "全方位建设模范自治区协调机制"⟩
theorem rule_930d1af38599_9 (e : Evidence) :
    review check_930d1af38599_9 e = .matched ↔ confirmed check_930d1af38599_9 e :=
  matched_iff check_930d1af38599_9 e
example : tests check_930d1af38599_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第五十六条（节选）　自治区建立铸牢中华民族共同体意识宣传教育常态化机制，
制度建设动作核对
-/
def check_930d1af38599_56 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "铸牢中华民族共同体意识宣传教育常态化机制"⟩
theorem rule_930d1af38599_56 (e : Evidence) :
    review check_930d1af38599_56 e = .matched ↔ confirmed check_930d1af38599_56 e :=
  matched_iff check_930d1af38599_56 e
example : tests check_930d1af38599_56 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第六十一条（节选）　自治区建立健全监督检查和跟踪问效机制，
制度建立和完善分项核对
-/
def check_930d1af38599_61 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "监督检查和跟踪问效机制"⟩
theorem rule_930d1af38599_61 (e : Evidence) :
    review check_930d1af38599_61 e = .matched ↔ confirmed check_930d1af38599_61 e :=
  matched_iff check_930d1af38599_61 e
example : tests check_930d1af38599_61 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第三十八条（节选）　自治区实行公路工程质量监督制度。
制度运行与推行核对
-/
def check_a1c634755d37_38 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "公路工程质量监督制度"⟩
theorem rule_a1c634755d37_38 (e : Evidence) :
    review check_a1c634755d37_38 e = .matched ↔ confirmed check_a1c634755d37_38 e :=
  matched_iff check_a1c634755d37_38 e
example : tests check_a1c634755d37_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第七条（节选）　农业灌溉用水实行取水许可制度和有偿使用制度。
制度运行与推行核对
-/
def check_39abc3102604_7 : Rule :=
  ⟨"农业灌溉用水", .stated, "", .operate, none, "取水许可制度和有偿使用制度"⟩
theorem rule_39abc3102604_7 (e : Evidence) :
    review check_39abc3102604_7 e = .matched ↔ confirmed check_39abc3102604_7 e :=
  matched_iff check_39abc3102604_7 e
example : tests check_39abc3102604_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第十七条（节选）　农业灌溉实行灌溉用水总量控制和定额管理相结合的制度。
制度运行与推行核对
-/
def check_39abc3102604_17 : Rule :=
  ⟨"农业灌溉", .stated, "", .operate, none, "灌溉用水总量控制和定额管理相结合的制度"⟩
theorem rule_39abc3102604_17 (e : Evidence) :
    review check_39abc3102604_17 e = .matched ↔ confirmed check_39abc3102604_17 e :=
  matched_iff check_39abc3102604_17 e
example : tests check_39abc3102604_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第八条（节选）　自治区人民政府建立种子储备制度，
制度建设动作核对
-/
def check_f5708e579131_8 : Rule :=
  ⟨"自治区人民政府", .stated, "", .establish, none, "种子储备制度"⟩
theorem rule_f5708e579131_8 (e : Evidence) :
    review check_f5708e579131_8 e = .matched ↔ confirmed check_f5708e579131_8 e :=
  matched_iff check_f5708e579131_8 e
example : tests check_f5708e579131_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第十八条（节选）　农村牧区公路建设项目实行工程质量保证金制度和农民工工资保证金制度。
制度运行与推行核对
-/
def check_96b796410faf_18 : Rule :=
  ⟨"农村牧区公路建设项目", .stated, "", .operate, none, "工程质量保证金制度和农民工工资保证金制度"⟩
theorem rule_96b796410faf_18 (e : Evidence) :
    review check_96b796410faf_18 e = .matched ↔ confirmed check_96b796410faf_18 e :=
  matched_iff check_96b796410faf_18 e
example : tests check_96b796410faf_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第二十四条（节选）　农村牧区饮用水供水实行有偿使用制度。
制度运行与推行核对
-/
def check_0448ab8b6778_24 : Rule :=
  ⟨"农村牧区饮用水供水", .stated, "", .operate, none, "有偿使用制度"⟩
theorem rule_0448ab8b6778_24 (e : Evidence) :
    review check_0448ab8b6778_24 e = .matched ↔ confirmed check_0448ab8b6778_24 e :=
  matched_iff check_0448ab8b6778_24 e
example : tests check_0448ab8b6778_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第三十七条（节选）　自治区实行噪声污染防治目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_66d365ca3cf3_37 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "噪声污染防治目标责任制和考核评价制度"⟩
theorem rule_66d365ca3cf3_37 (e : Evidence) :
    review check_66d365ca3cf3_37 e = .matched ↔ confirmed check_66d365ca3cf3_37 e :=
  matched_iff check_66d365ca3cf3_37 e
example : tests check_66d365ca3cf3_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第五条（节选）　自治区实行固体废物污染防治目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_36263f3e8730_5 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "固体废物污染防治目标责任制和考核评价制度"⟩
theorem rule_36263f3e8730_5 (e : Evidence) :
    review check_36263f3e8730_5 e = .matched ↔ confirmed check_36263f3e8730_5 e :=
  matched_iff check_36263f3e8730_5 e
example : tests check_36263f3e8730_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第二十条（节选）　旗县级以上人民政府环境卫生主管部门建立健全建筑垃圾全过程管理制度，
制度建立和完善分项核对
-/
def check_36263f3e8730_20 : Rule :=
  ⟨"旗县级以上人民政府环境卫生主管部门", .stated, "", .establish, (some .strengthen), "建筑垃圾全过程管理制度"⟩
theorem rule_36263f3e8730_20 (e : Evidence) :
    review check_36263f3e8730_20 e = .matched ↔ confirmed check_36263f3e8730_20 e :=
  matched_iff check_36263f3e8730_20 e
example : tests check_36263f3e8730_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第七条（节选）　自治区实行地下水取用水总量控制和水位控制制度，
制度运行与推行核对
-/
def check_68fb8c479f28_7 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "地下水取用水总量控制和水位控制制度"⟩
theorem rule_68fb8c479f28_7 (e : Evidence) :
    review check_68fb8c479f28_7 e = .matched ↔ confirmed check_68fb8c479f28_7 e :=
  matched_iff check_68fb8c479f28_7 e
example : tests check_68fb8c479f28_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第六条（节选）　自治区建立多元化保护区资金保障制度。
制度建设动作核对
-/
def check_f312c8f03281_6 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "多元化保护区资金保障制度"⟩
theorem rule_f312c8f03281_6 (e : Evidence) :
    review check_f312c8f03281_6 e = .matched ↔ confirmed check_f312c8f03281_6 e :=
  matched_iff check_f312c8f03281_6 e
example : tests check_f312c8f03281_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第二十一条（节选）　工会实行劳动法律监督制度，
制度运行与推行核对
-/
def check_f543a1a9dfc6_21 : Rule :=
  ⟨"工会", .stated, "", .operate, none, "劳动法律监督制度"⟩
theorem rule_f543a1a9dfc6_21 (e : Evidence) :
    review check_f543a1a9dfc6_21 e = .matched ↔ confirmed check_f543a1a9dfc6_21 e :=
  matched_iff check_f543a1a9dfc6_21 e
example : tests check_f543a1a9dfc6_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第三十一条（节选）　旗县级以上人民政府与同级工会建立联席会议制度，
制度建设动作核对
-/
def check_f543a1a9dfc6_31 : Rule :=
  ⟨"旗县级以上人民政府与同级工会", .stated, "", .establish, none, "联席会议制度"⟩
theorem rule_f543a1a9dfc6_31 (e : Evidence) :
    review check_f543a1a9dfc6_31 e = .matched ↔ confirmed check_f543a1a9dfc6_31 e :=
  matched_iff check_f543a1a9dfc6_31 e
example : tests check_f543a1a9dfc6_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第五十五条（节选）　嘎查村民委员会实行嘎查村务公开制度。
制度运行与推行核对
-/
def check_701d4899eb57_55 : Rule :=
  ⟨"嘎查村民委员会", .stated, "", .operate, none, "嘎查村务公开制度"⟩
theorem rule_701d4899eb57_55 (e : Evidence) :
    review check_701d4899eb57_55 e = .matched ↔ confirmed check_701d4899eb57_55 e :=
  matched_iff check_701d4899eb57_55 e
example : tests check_701d4899eb57_55 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第五条（节选）　自治区实行节能目标责任制和节能考核评价制度，
制度运行与推行核对
-/
def check_bba3928a378a_5 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "节能目标责任制和节能考核评价制度"⟩
theorem rule_bba3928a378a_5 (e : Evidence) :
    review check_bba3928a378a_5 e = .matched ↔ confirmed check_bba3928a378a_5 e :=
  matched_iff check_bba3928a378a_5 e
example : tests check_bba3928a378a_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第十四条（节选）　固定资产投资项目依法实行节能评估和审查制度。
制度运行与推行核对
-/
def check_bba3928a378a_14 : Rule :=
  ⟨"固定资产投资项目", .stated, "依法", .operate, none, "节能评估和审查制度"⟩
theorem rule_bba3928a378a_14 (e : Evidence) :
    review check_bba3928a378a_14 e = .matched ↔ confirmed check_bba3928a378a_14 e :=
  matched_iff check_bba3928a378a_14 e
example : tests check_bba3928a378a_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第六条（节选）　旗县级以上人民政府建立失业调控和失业预警机制，
制度建设动作核对
-/
def check_2f69495977ac_6 : Rule :=
  ⟨"旗县级以上人民政府", .stated, "", .establish, none, "失业调控和失业预警机制"⟩
theorem rule_2f69495977ac_6 (e : Evidence) :
    review check_2f69495977ac_6 e = .matched ↔ confirmed check_2f69495977ac_6 e :=
  matched_iff check_2f69495977ac_6 e
example : tests check_2f69495977ac_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第三十三条（节选）　旗县级以上人民政府建立健全劳动预备制度，
制度建立和完善分项核对
-/
def check_2f69495977ac_33 : Rule :=
  ⟨"旗县级以上人民政府", .stated, "", .establish, (some .strengthen), "劳动预备制度"⟩
theorem rule_2f69495977ac_33 (e : Evidence) :
    review check_2f69495977ac_33 e = .matched ↔ confirmed check_2f69495977ac_33 e :=
  matched_iff check_2f69495977ac_33 e
example : tests check_2f69495977ac_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第五条（节选）　自治区建立建设国家向北开放重要桥头堡工作协调机制，
制度建设动作核对
-/
def check_2f8fc2b24433_5 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "建设国家向北开放重要桥头堡工作协调机制"⟩
theorem rule_2f8fc2b24433_5 (e : Evidence) :
    review check_2f8fc2b24433_5 e = .matched ↔ confirmed check_2f8fc2b24433_5 e :=
  matched_iff check_2f8fc2b24433_5 e
example : tests check_2f8fc2b24433_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第七条（节选）　自治区建立建设国家重要农畜产品生产基地工作协调机制，
制度建设动作核对
-/
def check_27724aaca072_7 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "建设国家重要农畜产品生产基地工作协调机制"⟩
theorem rule_27724aaca072_7 (e : Evidence) :
    review check_27724aaca072_7 e = .matched ↔ confirmed check_27724aaca072_7 e :=
  matched_iff check_27724aaca072_7 e
example : tests check_27724aaca072_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第七十条（节选）　自治区建立健全多层次农牧业保险体系，
制度建立和完善分项核对
-/
def check_27724aaca072_70 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "多层次农牧业保险体系"⟩
theorem rule_27724aaca072_70 (e : Evidence) :
    review check_27724aaca072_70 e = .matched ↔ confirmed check_27724aaca072_70 e :=
  matched_iff check_27724aaca072_70 e
example : tests check_27724aaca072_70 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第五条（节选）　自治区建立建设国家重要能源和战略资源基地工作协调机制，
制度建设动作核对
-/
def check_ef5c8663406c_5 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "建设国家重要能源和战略资源基地工作协调机制"⟩
theorem rule_ef5c8663406c_5 (e : Evidence) :
    review check_ef5c8663406c_5 e = .matched ↔ confirmed check_ef5c8663406c_5 e :=
  matched_iff check_ef5c8663406c_5 e
example : tests check_ef5c8663406c_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第二十四条（节选）　自治区完善油气与风能、太阳能等能源资源协同开发机制，
制度建设动作核对
-/
def check_ef5c8663406c_24 : Rule :=
  ⟨"自治区", .stated, "", .improve, none, "油气与风能、太阳能等能源资源协同开发机制"⟩
theorem rule_ef5c8663406c_24 (e : Evidence) :
    review check_ef5c8663406c_24 e = .matched ↔ confirmed check_ef5c8663406c_24 e :=
  matched_iff check_ef5c8663406c_24 e
example : tests check_ef5c8663406c_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第五十五条（节选）　自治区完善能源开发利用机制，
制度建设动作核对
-/
def check_ef5c8663406c_55 : Rule :=
  ⟨"自治区", .stated, "", .improve, none, "能源开发利用机制"⟩
theorem rule_ef5c8663406c_55 (e : Evidence) :
    review check_ef5c8663406c_55 e = .matched ↔ confirmed check_ef5c8663406c_55 e :=
  matched_iff check_ef5c8663406c_55 e
example : tests check_ef5c8663406c_55 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第六条（节选）　自治区建立建设我国北方重要生态安全屏障工作协调机制，
制度建设动作核对
-/
def check_32c322bcd58d_6 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "建设我国北方重要生态安全屏障工作协调机制"⟩
theorem rule_32c322bcd58d_6 (e : Evidence) :
    review check_32c322bcd58d_6 e = .matched ↔ confirmed check_32c322bcd58d_6 e :=
  matched_iff check_32c322bcd58d_6 e
example : tests check_32c322bcd58d_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第二十六条（节选）　自治区实行河流跨行政区域断面交接制度。
制度运行与推行核对
-/
def check_32c322bcd58d_26 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "河流跨行政区域断面交接制度"⟩
theorem rule_32c322bcd58d_26 (e : Evidence) :
    review check_32c322bcd58d_26 e = .matched ↔ confirmed check_32c322bcd58d_26 e :=
  matched_iff check_32c322bcd58d_26 e
example : tests check_32c322bcd58d_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第六十六条（节选）　自治区实行最严格水资源管理制度，
制度运行与推行核对
-/
def check_32c322bcd58d_66 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "最严格水资源管理制度"⟩
theorem rule_32c322bcd58d_66 (e : Evidence) :
    review check_32c322bcd58d_66 e = .matched ↔ confirmed check_32c322bcd58d_66 e :=
  matched_iff check_32c322bcd58d_66 e
example : tests check_32c322bcd58d_66 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第三十六条（节选）　自治区建立文明行为记录制度。
制度建设动作核对
-/
def check_65c2a0754ffb_36 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "文明行为记录制度"⟩
theorem rule_65c2a0754ffb_36 (e : Evidence) :
    review check_65c2a0754ffb_36 e = .matched ↔ confirmed check_65c2a0754ffb_36 e :=
  matched_iff check_65c2a0754ffb_36 e
example : tests check_65c2a0754ffb_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第三十九条（节选）　自治区建立健全文明创建制度。
制度建立和完善分项核对
-/
def check_65c2a0754ffb_39 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "文明创建制度"⟩
theorem rule_65c2a0754ffb_39 (e : Evidence) :
    review check_65c2a0754ffb_39 e = .matched ↔ confirmed check_65c2a0754ffb_39 e :=
  matched_iff check_65c2a0754ffb_39 e
example : tests check_65c2a0754ffb_39 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第六条（节选）　自治区人民政府、盟行政公署和设区的市人民政府建立林木种子贮备制度，
制度建设动作核对
-/
def check_740fc5c5dd7d_6 : Rule :=
  ⟨"自治区人民政府、盟行政公署和设区的市人民政府", .stated, "", .establish, none, "林木种子贮备制度"⟩
theorem rule_740fc5c5dd7d_6 (e : Evidence) :
    review check_740fc5c5dd7d_6 e = .matched ↔ confirmed check_740fc5c5dd7d_6 e :=
  matched_iff check_740fc5c5dd7d_6 e
example : tests check_740fc5c5dd7d_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第十一条（节选）　主要林木品种在推广应用前实行审定制度。
制度运行与推行核对
-/
def check_740fc5c5dd7d_11 : Rule :=
  ⟨"主要林木品种在推广应用前", .stated, "", .operate, none, "审定制度"⟩
theorem rule_740fc5c5dd7d_11 (e : Evidence) :
    review check_740fc5c5dd7d_11 e = .matched ↔ confirmed check_740fc5c5dd7d_11 e :=
  matched_iff check_740fc5c5dd7d_11 e
example : tests check_740fc5c5dd7d_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第三十六条（节选）　建筑节能工程实行质量保修制度。
制度运行与推行核对
-/
def check_10b765ff0dd5_36 : Rule :=
  ⟨"建筑节能工程", .stated, "", .operate, none, "质量保修制度"⟩
theorem rule_10b765ff0dd5_36 (e : Evidence) :
    review check_10b765ff0dd5_36 e = .matched ↔ confirmed check_10b765ff0dd5_36 e :=
  matched_iff check_10b765ff0dd5_36 e
example : tests check_10b765ff0dd5_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第十二条（节选）　自治区建立民营经济组织参与自治区重大项目建设的长效机制，
制度建设动作核对
-/
def check_0905180b55ea_12 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "民营经济组织参与自治区重大项目建设的长效机制"⟩
theorem rule_0905180b55ea_12 (e : Evidence) :
    review check_0905180b55ea_12 e = .matched ↔ confirmed check_0905180b55ea_12 e :=
  matched_iff check_0905180b55ea_12 e
example : tests check_0905180b55ea_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第十六条（节选）　自治区实行河湖水域岸线分区管理。
制度运行与推行核对
-/
def check_9e9a8bd937d9_16 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "河湖水域岸线分区管理"⟩
theorem rule_9e9a8bd937d9_16 (e : Evidence) :
    review check_9e9a8bd937d9_16 e = .matched ↔ confirmed check_9e9a8bd937d9_16 e :=
  matched_iff check_9e9a8bd937d9_16 e
example : tests check_9e9a8bd937d9_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第二十条（节选）　自治区实行河流跨行政区域断面交接制度。
制度运行与推行核对
-/
def check_9e9a8bd937d9_20 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "河流跨行政区域断面交接制度"⟩
theorem rule_9e9a8bd937d9_20 (e : Evidence) :
    review check_9e9a8bd937d9_20 e = .matched ↔ confirmed check_9e9a8bd937d9_20 e :=
  matched_iff check_9e9a8bd937d9_20 e
example : tests check_9e9a8bd937d9_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第十四条（节选）　湿地实行分级管理。
制度运行与推行核对
-/
def check_a1bf5b9fc344_14 : Rule :=
  ⟨"湿地", .stated, "", .operate, none, "分级管理"⟩
theorem rule_a1bf5b9fc344_14 (e : Evidence) :
    review check_a1bf5b9fc344_14 e = .matched ↔ confirmed check_a1bf5b9fc344_14 e :=
  matched_iff check_a1bf5b9fc344_14 e
example : tests check_a1bf5b9fc344_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第十八条（节选）　旗县级以上人民政府林业草原主管部门建立湿地保护专家咨询机制，
制度建设动作核对
-/
def check_a1bf5b9fc344_18 : Rule :=
  ⟨"旗县级以上人民政府林业草原主管部门", .stated, "", .establish, none, "湿地保护专家咨询机制"⟩
theorem rule_a1bf5b9fc344_18 (e : Evidence) :
    review check_a1bf5b9fc344_18 e = .matched ↔ confirmed check_a1bf5b9fc344_18 e :=
  matched_iff check_a1bf5b9fc344_18 e
example : tests check_a1bf5b9fc344_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第十条（节选）　自治区建立健全社会信用体系，
制度建立和完善分项核对
-/
def check_e5e4a3629762_10 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "社会信用体系"⟩
theorem rule_e5e4a3629762_10 (e : Evidence) :
    review check_e5e4a3629762_10 e = .matched ↔ confirmed check_e5e4a3629762_10 e :=
  matched_iff check_e5e4a3629762_10 e
example : tests check_e5e4a3629762_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第二十九条（节选）　自治区人民政府建立守信激励和失信惩戒机制，
制度建设动作核对
-/
def check_e5e4a3629762_29 : Rule :=
  ⟨"自治区人民政府", .stated, "", .establish, none, "守信激励和失信惩戒机制"⟩
theorem rule_e5e4a3629762_29 (e : Evidence) :
    review check_e5e4a3629762_29 e = .matched ↔ confirmed check_e5e4a3629762_29 e :=
  matched_iff check_e5e4a3629762_29 e
example : tests check_e5e4a3629762_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第十一条（节选）　自治区完善重大科学技术决策咨询制度，
制度建设动作核对
-/
def check_455e1f8db19a_11 : Rule :=
  ⟨"自治区", .stated, "", .improve, none, "重大科学技术决策咨询制度"⟩
theorem rule_455e1f8db19a_11 (e : Evidence) :
    review check_455e1f8db19a_11 e = .matched ↔ confirmed check_455e1f8db19a_11 e :=
  matched_iff check_455e1f8db19a_11 e
example : tests check_455e1f8db19a_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第六十五条（节选）　自治区建立健全区域科技创新合作体系，
制度建立和完善分项核对
-/
def check_455e1f8db19a_65 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "区域科技创新合作体系"⟩
theorem rule_455e1f8db19a_65 (e : Evidence) :
    review check_455e1f8db19a_65 e = .matched ↔ confirmed check_455e1f8db19a_65 e :=
  matched_iff check_455e1f8db19a_65 e
example : tests check_455e1f8db19a_65 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第五条（节选）　自治区建立筑牢祖国北疆安全稳定屏障工作协调机制，
制度建设动作核对
-/
def check_18b607b76238_5 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "筑牢祖国北疆安全稳定屏障工作协调机制"⟩
theorem rule_18b607b76238_5 (e : Evidence) :
    review check_18b607b76238_5 e = .matched ↔ confirmed check_18b607b76238_5 e :=
  matched_iff check_18b607b76238_5 e
example : tests check_18b607b76238_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第四条（节选）　自治区实行水资源刚性约束制度，
制度运行与推行核对
-/
def check_ca4ab8dafed7_4 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "水资源刚性约束制度"⟩
theorem rule_ca4ab8dafed7_4 (e : Evidence) :
    review check_ca4ab8dafed7_4 e = .matched ↔ confirmed check_ca4ab8dafed7_4 e :=
  matched_iff check_ca4ab8dafed7_4 e
example : tests check_ca4ab8dafed7_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第四十一条（节选）　自治区实行节水责任制和节水考核评价制度，
制度运行与推行核对
-/
def check_ca4ab8dafed7_41 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "节水责任制和节水考核评价制度"⟩
theorem rule_ca4ab8dafed7_41 (e : Evidence) :
    review check_ca4ab8dafed7_41 e = .matched ↔ confirmed check_ca4ab8dafed7_41 e :=
  matched_iff check_ca4ab8dafed7_41 e
example : tests check_ca4ab8dafed7_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第七条（节选）　自治区、盟市、旗县、苏木乡镇、嘎查村建立健全林草长制责任体系。
制度建立和完善分项核对
-/
def check_0a9b6a3c3d84_7 : Rule :=
  ⟨"自治区、盟市、旗县、苏木乡镇、嘎查村", .stated, "", .establish, (some .strengthen), "林草长制责任体系"⟩
theorem rule_0a9b6a3c3d84_7 (e : Evidence) :
    review check_0a9b6a3c3d84_7 e = .matched ↔ confirmed check_0a9b6a3c3d84_7 e :=
  matched_iff check_0a9b6a3c3d84_7 e
example : tests check_0a9b6a3c3d84_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第四十五条（节选）　自治区实行以草定畜、草畜平衡制度，
制度运行与推行核对
-/
def check_0a9b6a3c3d84_45 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "以草定畜、草畜平衡制度"⟩
theorem rule_0a9b6a3c3d84_45 (e : Evidence) :
    review check_0a9b6a3c3d84_45 e = .matched ↔ confirmed check_0a9b6a3c3d84_45 e :=
  matched_iff check_0a9b6a3c3d84_45 e
example : tests check_0a9b6a3c3d84_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第五条（节选）　自治区建立草畜平衡和禁牧休牧多元化补偿机制，
制度建设动作核对
-/
def check_f8399a4da9b8_5 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "草畜平衡和禁牧休牧多元化补偿机制"⟩
theorem rule_f8399a4da9b8_5 (e : Evidence) :
    review check_f8399a4da9b8_5 e = .matched ↔ confirmed check_f8399a4da9b8_5 e :=
  matched_iff check_f8399a4da9b8_5 e
example : tests check_f8399a4da9b8_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第十九条（节选）　自治区实行水资源刚性约束制度，
制度运行与推行核对
-/
def check_c8d78feeb680_19 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "水资源刚性约束制度"⟩
theorem rule_c8d78feeb680_19 (e : Evidence) :
    review check_c8d78feeb680_19 e = .matched ↔ confirmed check_c8d78feeb680_19 e :=
  matched_iff check_c8d78feeb680_19 e
example : tests check_c8d78feeb680_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第四十二条（节选）　黑土地保护实行目标责任考核制度。
制度运行与推行核对
-/
def check_25dcaf5699e7_42 : Rule :=
  ⟨"黑土地保护", .stated, "", .operate, none, "目标责任考核制度"⟩
theorem rule_25dcaf5699e7_42 (e : Evidence) :
    review check_25dcaf5699e7_42 e = .matched ↔ confirmed check_25dcaf5699e7_42 e :=
  matched_iff check_25dcaf5699e7_42 e
example : tests check_25dcaf5699e7_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
