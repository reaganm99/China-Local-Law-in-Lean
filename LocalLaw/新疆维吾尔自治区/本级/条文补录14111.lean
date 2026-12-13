import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第二十八条（节选）　电信业务经营者发现含有极端化内容的信息的，应当立即停止传输，
立即办理
-/
def check_5d58f533b518_28 : Rule := ⟨.time, "电信业务经营者发现含有极端化内容的信息的，", "立即", "停止传输"⟩
theorem rule_5d58f533b518_28 (e : Evidence) :
    review check_5d58f533b518_28 e = .complete ↔ fulfilled check_5d58f533b518_28 e :=
  complete_iff check_5d58f533b518_28 e
example : tests check_5d58f533b518_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第三十五条（节选）　发现生产经营单位对举报者实施报复的，应当及时依法查处；
及时办理
-/
def check_f852ae56985f_35 : Rule := ⟨.time, "发现生产经营单位对举报者实施报复的，", "及时", "依法查处"⟩
theorem rule_f852ae56985f_35 (e : Evidence) :
    review check_f852ae56985f_35 e = .complete ↔ fulfilled check_f852ae56985f_35 e :=
  complete_iff check_f852ae56985f_35 e
example : tests check_f852ae56985f_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第四十五条（节选）　清理时应当按照道路施工作业的规定实行安全控制。
依指定依据办理
-/
def check_bed1f4886268_45 : Rule := ⟨.basis, "清理时", "按照道路施工作业的规定", "实行安全控制"⟩
theorem rule_bed1f4886268_45 (e : Evidence) :
    review check_bed1f4886268_45 e = .complete ↔ fulfilled check_bed1f4886268_45 e :=
  complete_iff check_bed1f4886268_45 e
example : tests check_bed1f4886268_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第九条（节选）　对不属于本部门职责的，应当及时移送有关部门处理。
及时办理
-/
def check_4dbc59060259_9 : Rule := ⟨.time, "对不属于本部门职责的，", "及时", "移送有关部门处理"⟩
theorem rule_4dbc59060259_9 (e : Evidence) :
    review check_4dbc59060259_9 e = .complete ↔ fulfilled check_4dbc59060259_9 e :=
  complete_iff check_4dbc59060259_9 e
example : tests check_4dbc59060259_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第十四条（节选）　信息网络服务提供者发现网络传播虚假信息的，应当立即停止传输，
立即办理
-/
def check_9f36dea8153e_14 : Rule := ⟨.time, "信息网络服务提供者发现网络传播虚假信息的，", "立即", "停止传输"⟩
theorem rule_9f36dea8153e_14 (e : Evidence) :
    review check_9f36dea8153e_14 e = .complete ↔ fulfilled check_9f36dea8153e_14 e :=
  complete_iff check_9f36dea8153e_14 e
example : tests check_9f36dea8153e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第二十八条（节选）　用人单位与职工方应当每年根据本单位利润、本单位劳动生产率、当地人民政府发布的工资指导线、本年度城镇居民消费价格指数等就职工年度工资水平、年度工资调整办法和年度工资总收入进行协商，
逐年办理
-/
def check_505ecf508649_28 : Rule := ⟨.period, "用人单位与职工方", "每年", "根据本单位利润、本单位劳动生产率、当地人民政府发布的工资指导线、本年度城镇居民消费价格指数等就职工年度工资水平、年度工资调整办法和年度工资总收入进行协商"⟩
theorem rule_505ecf508649_28 (e : Evidence) :
    review check_505ecf508649_28 e = .complete ↔ fulfilled check_505ecf508649_28 e :=
  complete_iff check_505ecf508649_28 e
example : tests check_505ecf508649_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第四十条（节选）　自治区交通运输综合行政执法机构应当按照有关规定开展路政巡查，
依指定依据办理
-/
def check_da3c012ad40b_40 : Rule := ⟨.basis, "自治区交通运输综合行政执法机构", "按照有关规定", "开展路政巡查"⟩
theorem rule_da3c012ad40b_40 (e : Evidence) :
    review check_da3c012ad40b_40 e = .complete ↔ fulfilled check_da3c012ad40b_40 e :=
  complete_iff check_da3c012ad40b_40 e
example : tests check_da3c012ad40b_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
