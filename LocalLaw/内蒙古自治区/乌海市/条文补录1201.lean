import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第二十八条（节选）　专业评估机构应当按照本市相关规定提供专业服务，
依指定依据办理
-/
def check_c3302dcfc62a_28 : Rule := ⟨.basis, "专业评估机构", "按照本市相关规定", "提供专业服务"⟩
theorem rule_c3302dcfc62a_28 (e : Evidence) :
    review check_c3302dcfc62a_28 e = .complete ↔ fulfilled check_c3302dcfc62a_28 e :=
  complete_iff check_c3302dcfc62a_28 e
example : tests check_c3302dcfc62a_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第三十七条（节选）　劝阻、制止无效的，及时报告有关管理单位，有关管理单位应当及时依法处理。
及时办理
-/
def check_c3302dcfc62a_37 : Rule := ⟨.time, "劝阻、制止无效的，及时报告有关管理单位，有关管理单位", "及时", "依法处理"⟩
theorem rule_c3302dcfc62a_37 (e : Evidence) :
    review check_c3302dcfc62a_37 e = .complete ↔ fulfilled check_c3302dcfc62a_37 e :=
  complete_iff check_c3302dcfc62a_37 e
example : tests check_c3302dcfc62a_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第三十九条（节选）　市住房和城乡建设管理部门应当根据有关规定制定具体标准，
依指定依据办理
-/
def check_c3302dcfc62a_39 : Rule := ⟨.basis, "市住房和城乡建设管理部门", "根据有关规定", "制定具体标准"⟩
theorem rule_c3302dcfc62a_39 (e : Evidence) :
    review check_c3302dcfc62a_39 e = .complete ↔ fulfilled check_c3302dcfc62a_39 e :=
  complete_iff check_c3302dcfc62a_39 e
example : tests check_c3302dcfc62a_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第四十二条（节选）　建筑物共有部分存在安全隐患，危及公共利益或者他人合法权益的，责任人应当及时采取修缮以及其他消除危险的安全治理措施。
及时办理
-/
def check_c3302dcfc62a_42 : Rule := ⟨.time, "建筑物共有部分存在安全隐患，危及公共利益或者他人合法权益的，责任人", "及时", "采取修缮以及其他消除危险的安全治理措施"⟩
theorem rule_c3302dcfc62a_42 (e : Evidence) :
    review check_c3302dcfc62a_42 e = .complete ↔ fulfilled check_c3302dcfc62a_42 e :=
  complete_iff check_c3302dcfc62a_42 e
example : tests check_c3302dcfc62a_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第十六条（节选）　符合养犬条件的，各区城市管理综合执法部门应当及时办理登记手续，
及时办理
-/
def check_5e5821c84c33_16 : Rule := ⟨.time, "符合养犬条件的，各区城市管理综合执法部门", "及时", "办理登记手续"⟩
theorem rule_5e5821c84c33_16 (e : Evidence) :
    review check_5e5821c84c33_16 e = .complete ↔ fulfilled check_5e5821c84c33_16 e :=
  complete_iff check_5e5821c84c33_16 e
example : tests check_5e5821c84c33_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第十七条（节选）　犬牌损毁或者遗失的，养犬人应当及时申请补办。
及时办理
-/
def check_5e5821c84c33_17 : Rule := ⟨.time, "犬牌损毁或者遗失的，养犬人", "及时", "申请补办"⟩
theorem rule_5e5821c84c33_17 (e : Evidence) :
    review check_5e5821c84c33_17 e = .complete ↔ fulfilled check_5e5821c84c33_17 e :=
  complete_iff check_5e5821c84c33_17 e
example : tests check_5e5821c84c33_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第二十七条（节选）　发生犬只伤人的，养犬人应当立即将伤者送医，
立即办理
-/
def check_5e5821c84c33_27 : Rule := ⟨.time, "发生犬只伤人的，养犬人", "立即", "将伤者送医"⟩
theorem rule_5e5821c84c33_27 (e : Evidence) :
    review check_5e5821c84c33_27 e = .complete ↔ fulfilled check_5e5821c84c33_27 e :=
  complete_iff check_5e5821c84c33_27 e
example : tests check_5e5821c84c33_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第三十条（节选）　河道、渠道、湖泊管理单位，应当及时清理河道、渠道、湖泊内淤泥杂物和漂浮物，
及时办理
-/
def check_86381279d0c8_30 : Rule := ⟨.time, "河道、渠道、湖泊管理单位，", "及时", "清理河道、渠道、湖泊内淤泥杂物和漂浮物"⟩
theorem rule_86381279d0c8_30 (e : Evidence) :
    review check_86381279d0c8_30 e = .complete ↔ fulfilled check_86381279d0c8_30 e :=
  complete_iff check_86381279d0c8_30 e
example : tests check_86381279d0c8_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第十二条（节选）　土壤污染重点监管单位在自行监测中发现土壤和地下水存在污染迹象或者污染物含量呈现上升趋势的，应当立即查找原因，
立即办理
-/
def check_f521d3dd0251_12 : Rule := ⟨.time, "土壤污染重点监管单位在自行监测中发现土壤和地下水存在污染迹象或者污染物含量呈现上升趋势的，", "立即", "查找原因"⟩
theorem rule_f521d3dd0251_12 (e : Evidence) :
    review check_f521d3dd0251_12 e = .complete ↔ fulfilled check_f521d3dd0251_12 e :=
  complete_iff check_f521d3dd0251_12 e
example : tests check_f521d3dd0251_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第十三条（节选）　发生突发事件可能造成土壤污染的，属地人民政府及其有关部门、相关企业事业单位及其生产经营者应当立即采取应急措施，
立即办理
-/
def check_f521d3dd0251_13 : Rule := ⟨.time, "发生突发事件可能造成土壤污染的，属地人民政府及其有关部门、相关企业事业单位及其生产经营者", "立即", "采取应急措施"⟩
theorem rule_f521d3dd0251_13 (e : Evidence) :
    review check_f521d3dd0251_13 e = .complete ↔ fulfilled check_f521d3dd0251_13 e :=
  complete_iff check_f521d3dd0251_13 e
example : tests check_f521d3dd0251_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第二十条（节选）　列入污染地块名录的地块，土壤污染责任人应当按照有关规定进行土壤污染风险评估。
依指定依据办理
-/
def check_f521d3dd0251_20 : Rule := ⟨.basis, "列入污染地块名录的地块，土壤污染责任人", "按照有关规定", "进行土壤污染风险评估"⟩
theorem rule_f521d3dd0251_20 (e : Evidence) :
    review check_f521d3dd0251_20 e = .complete ↔ fulfilled check_f521d3dd0251_20 e :=
  complete_iff check_f521d3dd0251_20 e
example : tests check_f521d3dd0251_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第二十一条（节选）　对土壤污染状况调查报告评审表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人应当按照国务院生态环境主管部门的规定进行土壤污染风险评估，
依指定依据办理
-/
def check_f521d3dd0251_21 : Rule := ⟨.basis, "对土壤污染状况调查报告评审表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人", "按照国务院生态环境主管部门的规定", "进行土壤污染风险评估"⟩
theorem rule_f521d3dd0251_21 (e : Evidence) :
    review check_f521d3dd0251_21 e = .complete ↔ fulfilled check_f521d3dd0251_21 e :=
  complete_iff check_f521d3dd0251_21 e
example : tests check_f521d3dd0251_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第十八条（节选）　海勃湾生态涵养区应当按照国家有关规定进行规划和建设，
依指定依据办理
-/
def check_c28a15f0abe8_18 : Rule := ⟨.basis, "海勃湾生态涵养区", "按照国家有关规定", "进行规划和建设"⟩
theorem rule_c28a15f0abe8_18 (e : Evidence) :
    review check_c28a15f0abe8_18 e = .complete ↔ fulfilled check_c28a15f0abe8_18 e :=
  complete_iff check_c28a15f0abe8_18 e
example : tests check_c28a15f0abe8_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第七条（节选）　接受举报的部门应当及时调查处理，
及时办理
-/
def check_57ba10c74ad3_7 : Rule := ⟨.time, "接受举报的部门", "及时", "调查处理"⟩
theorem rule_57ba10c74ad3_7 (e : Evidence) :
    review check_57ba10c74ad3_7 e = .complete ↔ fulfilled check_57ba10c74ad3_7 e :=
  complete_iff check_57ba10c74ad3_7 e
example : tests check_57ba10c74ad3_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第十八条（节选）　市、区人民政府自然资源主管部门应当会同财政等有关部门对矿区生态修复费用的提取使用情况进行监督检查。
会同办理
-/
def check_57ba10c74ad3_18 : Rule := ⟨.joint, "市、区人民政府自然资源主管部门", "会同财政等有关部门", "对矿区生态修复费用的提取使用情况进行监督检查"⟩
theorem rule_57ba10c74ad3_18 (e : Evidence) :
    review check_57ba10c74ad3_18 e = .complete ↔ fulfilled check_57ba10c74ad3_18 e :=
  complete_iff check_57ba10c74ad3_18 e
example : tests check_57ba10c74ad3_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第二十五条（节选）　矿山企业、采空区灾害治理项目和无主矿山治理项目等各类矿山治理项目、煤炭洗选企业及其他工矿企业应当及时开展矸石自燃、煤层自燃等火点治理工作。
及时办理
-/
def check_57ba10c74ad3_25 : Rule := ⟨.time, "矿山企业、采空区灾害治理项目和无主矿山治理项目等各类矿山治理项目、煤炭洗选企业及其他工矿企业", "及时", "开展矸石自燃、煤层自燃等火点治理工作"⟩
theorem rule_57ba10c74ad3_25 (e : Evidence) :
    review check_57ba10c74ad3_25 e = .complete ↔ fulfilled check_57ba10c74ad3_25 e :=
  complete_iff check_57ba10c74ad3_25 e
example : tests check_57ba10c74ad3_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第三十三条（节选）　使用三年以上的非道路移动机械应当每年进行一次污染物排放检验，
逐年办理
-/
def check_57ba10c74ad3_33 : Rule := ⟨.period, "使用三年以上的非道路移动机械", "每年", "进行一次污染物排放检验"⟩
theorem rule_57ba10c74ad3_33 (e : Evidence) :
    review check_57ba10c74ad3_33 e = .complete ↔ fulfilled check_57ba10c74ad3_33 e :=
  complete_iff check_57ba10c74ad3_33 e
example : tests check_57ba10c74ad3_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第十一条（节选）　取水单位和个人应当定期向水行政主管部门报送用水统计资料。
周期办理
-/
def check_8e3948ef8961_11 : Rule := ⟨.period, "取水单位和个人", "定期", "向水行政主管部门报送用水统计资料"⟩
theorem rule_8e3948ef8961_11 (e : Evidence) :
    review check_8e3948ef8961_11 e = .complete ↔ fulfilled check_8e3948ef8961_11 e :=
  complete_iff check_8e3948ef8961_11 e
example : tests check_8e3948ef8961_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
