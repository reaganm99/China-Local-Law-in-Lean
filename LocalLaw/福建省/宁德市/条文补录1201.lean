import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第四十二条（节选）　法规公布后，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和宁德人大网、闽东日报等刊载。
及时办理
-/
def check_be098a8d2e5b_42 : Rule := ⟨.time, "法规公布后，法规文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报和宁德人大网、闽东日报等刊载"⟩
theorem rule_be098a8d2e5b_42 (e : Evidence) :
    review check_be098a8d2e5b_42 e = .complete ↔ fulfilled check_be098a8d2e5b_42 e :=
  complete_iff check_be098a8d2e5b_42 e
example : tests check_be098a8d2e5b_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第十一条（节选）　12345热线与110平台应当及时受理、转交处理并反馈结果。
及时办理
-/
def check_b1ed619d3fc4_11 : Rule := ⟨.time, "12345热线与110平台", "及时", "受理、转交处理并反馈结果"⟩
theorem rule_b1ed619d3fc4_11 (e : Evidence) :
    review check_b1ed619d3fc4_11 e = .complete ↔ fulfilled check_b1ed619d3fc4_11 e :=
  complete_iff check_b1ed619d3fc4_11 e
example : tests check_b1ed619d3fc4_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第三十二条（节选）　市人民政府城市管理主管部门应当会同有关部门制定生活垃圾分类目录和投放规范，
会同办理
-/
def check_1afae8ff2aa6_32 : Rule := ⟨.joint, "市人民政府城市管理主管部门", "会同有关部门", "制定生活垃圾分类目录和投放规范"⟩
theorem rule_1afae8ff2aa6_32 (e : Evidence) :
    review check_1afae8ff2aa6_32 e = .complete ↔ fulfilled check_1afae8ff2aa6_32 e :=
  complete_iff check_1afae8ff2aa6_32 e
example : tests check_1afae8ff2aa6_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第十一条（节选）　市、县（区）人民政府教育主管部门应当会同发展和改革、财政等部门根据幼儿园布局专项规划和学位需求，
会同办理
-/
def check_aa29410bbfca_11 : Rule := ⟨.joint, "市、县（区）人民政府教育主管部门", "会同发展和改革、财政等部门", "根据幼儿园布局专项规划和学位需求"⟩
theorem rule_aa29410bbfca_11 (e : Evidence) :
    review check_aa29410bbfca_11 e = .complete ↔ fulfilled check_aa29410bbfca_11 e :=
  complete_iff check_aa29410bbfca_11 e
example : tests check_aa29410bbfca_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第十六条（节选）　企事业单位、集体和社会力量投资建设普惠性民办幼儿园，当地人民政府应当及时落实国家、省、市有关教育用地、税费减免等优惠政策，
及时办理
-/
def check_aa29410bbfca_16 : Rule := ⟨.time, "企事业单位、集体和社会力量投资建设普惠性民办幼儿园，当地人民政府", "及时", "落实国家、省、市有关教育用地、税费减免等优惠政策"⟩
theorem rule_aa29410bbfca_16 (e : Evidence) :
    review check_aa29410bbfca_16 e = .complete ↔ fulfilled check_aa29410bbfca_16 e :=
  complete_iff check_aa29410bbfca_16 e
example : tests check_aa29410bbfca_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第十七条（节选）　新建、改（扩）建幼儿园的设计建设方案，应当书面征求当地教育主管部门意见。
书面方式
-/
def check_aa29410bbfca_17 : Rule := ⟨.written, "新建、改（扩）建幼儿园的设计建设方案，", "书面", "征求当地教育主管部门意见"⟩
theorem rule_aa29410bbfca_17 (e : Evidence) :
    review check_aa29410bbfca_17 e = .complete ↔ fulfilled check_aa29410bbfca_17 e :=
  complete_iff check_aa29410bbfca_17 e
example : tests check_aa29410bbfca_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第七条（节选）　市城市管理主管部门应当会同自然资源部门组织编制中心城区户外广告设置专项规划，
会同办理
-/
def check_8469af3207e6_7 : Rule := ⟨.joint, "市城市管理主管部门", "会同自然资源部门", "组织编制中心城区户外广告设置专项规划"⟩
theorem rule_8469af3207e6_7 (e : Evidence) :
    review check_8469af3207e6_7 e = .complete ↔ fulfilled check_8469af3207e6_7 e :=
  complete_iff check_8469af3207e6_7 e
example : tests check_8469af3207e6_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第十条（节选）　市、县（市、区）文化和旅游主管部门应当会同住房和城乡建设、自然资源等有关部门开展木拱廊桥专项调查，
会同办理
-/
def check_1f7454a102f4_10 : Rule := ⟨.joint, "市、县（市、区）文化和旅游主管部门", "会同住房和城乡建设、自然资源等有关部门", "开展木拱廊桥专项调查"⟩
theorem rule_1f7454a102f4_10 (e : Evidence) :
    review check_1f7454a102f4_10 e = .complete ↔ fulfilled check_1f7454a102f4_10 e :=
  complete_iff check_1f7454a102f4_10 e
example : tests check_1f7454a102f4_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第二十一条（节选）　对不听劝阻、制止的，应当及时向负有消防监督管理职责的部门报告，
及时办理
-/
def check_1663955cf742_21 : Rule := ⟨.time, "对不听劝阻、制止的，", "及时", "向负有消防监督管理职责的部门报告"⟩
theorem rule_1663955cf742_21 (e : Evidence) :
    review check_1663955cf742_21 e = .complete ↔ fulfilled check_1663955cf742_21 e :=
  complete_iff check_1663955cf742_21 e
example : tests check_1663955cf742_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第十条（节选）　平安建设主管部门、卫生健康部门应当会同教育、民政、公安等部门加强社会心理服务体系建设，
会同办理
-/
def check_cc412dd96e5b_10 : Rule := ⟨.joint, "平安建设主管部门、卫生健康部门", "会同教育、民政、公安等部门", "加强社会心理服务体系建设"⟩
theorem rule_cc412dd96e5b_10 (e : Evidence) :
    review check_cc412dd96e5b_10 e = .complete ↔ fulfilled check_cc412dd96e5b_10 e :=
  complete_iff check_cc412dd96e5b_10 e
example : tests check_cc412dd96e5b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第七条（节选）　市、县（市、区）文化和旅游主管部门应当会同党史方志、民政、退役军人事务等部门开展红色文化遗存普查工作，
会同办理
-/
def check_1ba834c66766_7 : Rule := ⟨.joint, "市、县（市、区）文化和旅游主管部门", "会同党史方志、民政、退役军人事务等部门", "开展红色文化遗存普查工作"⟩
theorem rule_1ba834c66766_7 (e : Evidence) :
    review check_1ba834c66766_7 e = .complete ↔ fulfilled check_1ba834c66766_7 e :=
  complete_iff check_1ba834c66766_7 e
example : tests check_1ba834c66766_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第十四条（节选）　从事河道采砂的单位或者个人应当按照河道采砂许可证的规定进行采砂，
依指定依据办理
-/
def check_7d4f54d272e5_14 : Rule := ⟨.basis, "从事河道采砂的单位或者个人", "按照河道采砂许可证的规定", "进行采砂"⟩
theorem rule_7d4f54d272e5_14 (e : Evidence) :
    review check_7d4f54d272e5_14 e = .complete ↔ fulfilled check_7d4f54d272e5_14 e :=
  complete_iff check_7d4f54d272e5_14 e
example : tests check_7d4f54d272e5_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
