import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第三十一条（节选）　市、县（市、区）住房和城乡建设主管部门应当会同有关部门对传统村落保护和利用状况进行监督检查，
会同办理
-/
def check_7902e4e621f0_31 : Rule := ⟨.joint, "市、县（市、区）住房和城乡建设主管部门", "会同有关部门", "对传统村落保护和利用状况进行监督检查"⟩
theorem rule_7902e4e621f0_31 (e : Evidence) :
    review check_7902e4e621f0_31 e = .complete ↔ fulfilled check_7902e4e621f0_31 e :=
  complete_iff check_7902e4e621f0_31 e
example : tests check_7902e4e621f0_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第十七条（节选）　人才科技融合工作机构应当会同人才科技融合发展工作各责任单位建立和完善系统性、前瞻性、梯次化的人才引进培养体系，
会同办理
-/
def check_c473d4a755b9_17 : Rule := ⟨.joint, "人才科技融合工作机构", "会同人才科技融合发展工作各责任单位", "建立和完善系统性、前瞻性、梯次化的人才引进培养体系"⟩
theorem rule_c473d4a755b9_17 (e : Evidence) :
    review check_c473d4a755b9_17 e = .complete ↔ fulfilled check_c473d4a755b9_17 e :=
  complete_iff check_c473d4a755b9_17 e
example : tests check_c473d4a755b9_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第四十六条（节选）　地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在丽水市人民代表大会常务委员会公报和丽水人大网以及《丽水日报》上全文刊载。
及时办理
-/
def check_e412f7978218_46 : Rule := ⟨.time, "地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在丽水市人民代表大会常务委员会公报和丽水人大网以及《丽水日报》上全文刊载"⟩
theorem rule_e412f7978218_46 (e : Evidence) :
    review check_e412f7978218_46 e = .complete ↔ fulfilled check_e412f7978218_46 e :=
  complete_iff check_e412f7978218_46 e
example : tests check_e412f7978218_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第二十二条（节选）　使用柴油、汽油等燃料的船舶应当按照国家和省有关规定使用低硫燃油或者采取使用尾气后处理等与使用低硫燃油等效的替代措施。
依指定依据办理
-/
def check_2e6147f04e90_22 : Rule := ⟨.basis, "使用柴油、汽油等燃料的船舶", "按照国家和省有关规定", "使用低硫燃油或者采取使用尾气后处理等与使用低硫燃油等效的替代措施"⟩
theorem rule_2e6147f04e90_22 (e : Evidence) :
    review check_2e6147f04e90_22 e = .complete ↔ fulfilled check_2e6147f04e90_22 e :=
  complete_iff check_2e6147f04e90_22 e
example : tests check_2e6147f04e90_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第四条（节选）　丽水市市容环境卫生行政主管部门应当会同有关行政主管部门制定本行政区域的城市容貌标准（含部分环境卫生内容），
会同办理
-/
def check_a584eab4605a_4 : Rule := ⟨.joint, "丽水市市容环境卫生行政主管部门", "会同有关行政主管部门", "制定本行政区域的城市容貌标准（含部分环境卫生内容）"⟩
theorem rule_a584eab4605a_4 (e : Evidence) :
    review check_a584eab4605a_4 e = .complete ↔ fulfilled check_a584eab4605a_4 e :=
  complete_iff check_a584eab4605a_4 e
example : tests check_a584eab4605a_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第十九条（节选）　所在地文物行政主管部门或者大窑龙泉窑遗址保护机构应当及时赶赴现场处置。
及时办理
-/
def check_81adc6cd3826_19 : Rule := ⟨.time, "所在地文物行政主管部门或者大窑龙泉窑遗址保护机构", "及时", "赶赴现场处置"⟩
theorem rule_81adc6cd3826_19 (e : Evidence) :
    review check_81adc6cd3826_19 e = .complete ↔ fulfilled check_81adc6cd3826_19 e :=
  complete_iff check_81adc6cd3826_19 e
example : tests check_81adc6cd3826_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第三十六条（节选）　民政部门应当会同财政、自然资源和规划、住房和城乡建设等部门对居家养老服务用房的配置和使用情况、政府提供的居家养老服务项目绩效情况等进行监督检查，
会同办理
-/
def check_30d928cca349_36 : Rule := ⟨.joint, "民政部门", "会同财政、自然资源和规划、住房和城乡建设等部门", "对居家养老服务用房的配置和使用情况、政府提供的居家养老服务项目绩效情况等进行监督检查"⟩
theorem rule_30d928cca349_36 (e : Evidence) :
    review check_30d928cca349_36 e = .complete ↔ fulfilled check_30d928cca349_36 e :=
  complete_iff check_30d928cca349_36 e
example : tests check_30d928cca349_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第十条（节选）　建设单位应当及时收集整理项目产权资料，
及时办理
-/
def check_515ba591fc22_10 : Rule := ⟨.time, "建设单位", "及时", "收集整理项目产权资料"⟩
theorem rule_515ba591fc22_10 (e : Evidence) :
    review check_515ba591fc22_10 e = .complete ↔ fulfilled check_515ba591fc22_10 e :=
  complete_iff check_515ba591fc22_10 e
example : tests check_515ba591fc22_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第十条（节选）　市、县（市、区）人民政府对在革命遗址保护、管理和利用工作中做出突出贡献的单位和个人，应当按照有关规定给予褒扬和奖励。
依指定依据办理
-/
def check_73fbb7c1012e_10 : Rule := ⟨.basis, "市、县（市、区）人民政府对在革命遗址保护、管理和利用工作中做出突出贡献的单位和个人，", "按照有关规定", "给予褒扬和奖励"⟩
theorem rule_73fbb7c1012e_10 (e : Evidence) :
    review check_73fbb7c1012e_10 e = .complete ↔ fulfilled check_73fbb7c1012e_10 e :=
  complete_iff check_73fbb7c1012e_10 e
example : tests check_73fbb7c1012e_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第二十五条（节选）　对检查中发现存在重大险情的革命遗址，应当及时开展抢救性保护和修复。
及时办理
-/
def check_73fbb7c1012e_25 : Rule := ⟨.time, "对检查中发现存在重大险情的革命遗址，", "及时", "开展抢救性保护和修复"⟩
theorem rule_73fbb7c1012e_25 (e : Evidence) :
    review check_73fbb7c1012e_25 e = .complete ↔ fulfilled check_73fbb7c1012e_25 e :=
  complete_iff check_73fbb7c1012e_25 e
example : tests check_73fbb7c1012e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第二十七条（节选）　具备开放条件的国有革命遗址应当免费对社会公众开放，
免费办理
-/
def check_73fbb7c1012e_27 : Rule := ⟨.free, "具备开放条件的国有革命遗址", "免费", "对社会公众开放"⟩
theorem rule_73fbb7c1012e_27 (e : Evidence) :
    review check_73fbb7c1012e_27 e = .complete ↔ fulfilled check_73fbb7c1012e_27 e :=
  complete_iff check_73fbb7c1012e_27 e
example : tests check_73fbb7c1012e_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第八条（节选）　市、县（市、区）人民政府应当依照有关规定对在饮用水水源保护工作中做出显著成绩或者突出贡献的单位和个人给予表彰和奖励。
依指定依据办理
-/
def check_e73df4ca2105_8 : Rule := ⟨.basis, "市、县（市、区）人民政府", "依照有关规定", "对在饮用水水源保护工作中做出显著成绩或者突出贡献的单位和个人给予表彰和奖励"⟩
theorem rule_e73df4ca2105_8 (e : Evidence) :
    review check_e73df4ca2105_8 e = .complete ↔ fulfilled check_e73df4ca2105_8 e :=
  complete_iff check_e73df4ca2105_8 e
example : tests check_e73df4ca2105_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
