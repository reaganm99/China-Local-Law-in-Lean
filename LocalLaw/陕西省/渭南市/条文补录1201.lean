import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第三十五条（节选）　市、县（市、区）住房和城乡建设部门应当会同文化和旅游（文物）、自然资源和规划、农业农村等部门对传统村落保护工作进行监督检查，
会同办理
-/
def check_6bd8705c5241_35 : Rule := ⟨.joint, "市、县（市、区）住房和城乡建设部门", "会同文化和旅游（文物）、自然资源和规划、农业农村等部门", "对传统村落保护工作进行监督检查"⟩
theorem rule_6bd8705c5241_35 (e : Evidence) :
    review check_6bd8705c5241_35 e = .complete ↔ fulfilled check_6bd8705c5241_35 e :=
  complete_iff check_6bd8705c5241_35 e
example : tests check_6bd8705c5241_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第五十四条（节选）　收到投诉、举报的机关或者部门应当及时依法查处或者移交相关行政主管部门依法查处，
及时办理
-/
def check_0373655375c3_54 : Rule := ⟨.time, "收到投诉、举报的机关或者部门", "及时", "依法查处或者移交相关行政主管部门依法查处"⟩
theorem rule_0373655375c3_54 (e : Evidence) :
    review check_0373655375c3_54 e = .complete ↔ fulfilled check_0373655375c3_54 e :=
  complete_iff check_0373655375c3_54 e
example : tests check_0373655375c3_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第四十一条（节选）　市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，应当及时在市人民代表大会常务委员会公报和中国人大网、陕西人大网、渭南人大网、渭南市人民政府网以及渭南日报上刊登。
及时办理
-/
def check_c2820e8b8453_41 : Rule := ⟨.time, "市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，", "及时", "在市人民代表大会常务委员会公报和中国人大网、陕西人大网、渭南人大网、渭南市人民政府网以及渭南日报上刊登"⟩
theorem rule_c2820e8b8453_41 (e : Evidence) :
    review check_c2820e8b8453_41 e = .complete ↔ fulfilled check_c2820e8b8453_41 e :=
  complete_iff check_c2820e8b8453_41 e
example : tests check_c2820e8b8453_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第六条（节选）　供水、卫生健康等行政主管部门应当向社会公布投诉、举报电话，
社会公开
-/
def check_ce0b0a05f96d_6 : Rule := ⟨.publicNotice, "供水、卫生健康等行政主管部门", "向社会", "公布投诉、举报电话"⟩
theorem rule_ce0b0a05f96d_6 (e : Evidence) :
    review check_ce0b0a05f96d_6 e = .complete ↔ fulfilled check_ce0b0a05f96d_6 e :=
  complete_iff check_ce0b0a05f96d_6 e
example : tests check_ce0b0a05f96d_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第十一条（节选）　韩城市人民政府应当定期开展历史文化资源普查，
周期办理
-/
def check_8710586137b1_11 : Rule := ⟨.period, "韩城市人民政府", "定期", "开展历史文化资源普查"⟩
theorem rule_8710586137b1_11 (e : Evidence) :
    review check_8710586137b1_11 e = .complete ↔ fulfilled check_8710586137b1_11 e :=
  complete_iff check_8710586137b1_11 e
example : tests check_8710586137b1_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第四十二条（节选）　韩城市人民政府应当每年组织有关主管部门和韩城古城保护专家咨询委员会对古城的保护利用情况进行检查与评估。
逐年办理
-/
def check_8710586137b1_42 : Rule := ⟨.period, "韩城市人民政府", "每年", "组织有关主管部门和韩城古城保护专家咨询委员会对古城的保护利用情况进行检查与评估"⟩
theorem rule_8710586137b1_42 (e : Evidence) :
    review check_8710586137b1_42 e = .complete ↔ fulfilled check_8710586137b1_42 e :=
  complete_iff check_8710586137b1_42 e
example : tests check_8710586137b1_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第十五条（节选）　对魏长城本体上已经承包到户的土地，应当及时调整魏长城本体的土地性质，
及时办理
-/
def check_96824477e22c_15 : Rule := ⟨.time, "对魏长城本体上已经承包到户的土地，", "及时", "调整魏长城本体的土地性质"⟩
theorem rule_96824477e22c_15 (e : Evidence) :
    review check_96824477e22c_15 e = .complete ↔ fulfilled check_96824477e22c_15 e :=
  complete_iff check_96824477e22c_15 e
example : tests check_96824477e22c_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
