import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第三十八条（节选）　市人民政府发展改革、财政主管部门应当及时向市人民代表大会财政经济委员会汇报全市国民经济和社会发展计划、市级预算调整方案，
及时办理
-/
def check_f0f6c9e5c15a_38 : Rule := ⟨.time, "市人民政府发展改革、财政主管部门", "及时", "向市人民代表大会财政经济委员会汇报全市国民经济和社会发展计划、市级预算调整方案"⟩
theorem rule_f0f6c9e5c15a_38 (e : Evidence) :
    review check_f0f6c9e5c15a_38 e = .complete ↔ fulfilled check_f0f6c9e5c15a_38 e :=
  complete_iff check_f0f6c9e5c15a_38 e
example : tests check_f0f6c9e5c15a_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第七十三条（节选）　市人民代表大会通过的法规、决议、决定，发布的公告等，应当及时在《赣州市人民代表大会常务委员会公报》《赣南日报》和赣州人大网站等媒体上刊登。
及时办理
-/
def check_f0f6c9e5c15a_73 : Rule := ⟨.time, "市人民代表大会通过的法规、决议、决定，发布的公告等，", "及时", "在《赣州市人民代表大会常务委员会公报》《赣南日报》和赣州人大网站等媒体上刊登"⟩
theorem rule_f0f6c9e5c15a_73 (e : Evidence) :
    review check_f0f6c9e5c15a_73 e = .complete ↔ fulfilled check_f0f6c9e5c15a_73 e :=
  complete_iff check_f0f6c9e5c15a_73 e
example : tests check_f0f6c9e5c15a_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第二十六条（节选）　养犬人、动物诊疗机构、犬只收容救助场所、犬只经营机构发现饲养的犬只患有或者疑似患有狂犬病的，应当立即向所在地农业农村主管部门或者动物疫病预防控制机构报告，
立即办理
-/
def check_49e04f2055dd_26 : Rule := ⟨.time, "养犬人、动物诊疗机构、犬只收容救助场所、犬只经营机构发现饲养的犬只患有或者疑似患有狂犬病的，", "立即", "向所在地农业农村主管部门或者动物疫病预防控制机构报告"⟩
theorem rule_49e04f2055dd_26 (e : Evidence) :
    review check_49e04f2055dd_26 e = .complete ↔ fulfilled check_49e04f2055dd_26 e :=
  complete_iff check_49e04f2055dd_26 e
example : tests check_49e04f2055dd_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第二十七条（节选）　犬只死亡的，养犬人、动物诊疗机构、犬只收容救助场所、犬只经营机构应当按照国家和省有关规定进行无害化处理，
依指定依据办理
-/
def check_49e04f2055dd_27 : Rule := ⟨.basis, "犬只死亡的，养犬人、动物诊疗机构、犬只收容救助场所、犬只经营机构", "按照国家和省有关规定", "进行无害化处理"⟩
theorem rule_49e04f2055dd_27 (e : Evidence) :
    review check_49e04f2055dd_27 e = .complete ↔ fulfilled check_49e04f2055dd_27 e :=
  complete_iff check_49e04f2055dd_27 e
example : tests check_49e04f2055dd_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第二十二条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当免费提供农村住房建设施工合同示范文本，
免费办理
-/
def check_714b3f54f059_22 : Rule := ⟨.free, "县（市、区）人民政府住房和城乡建设主管部门", "免费", "提供农村住房建设施工合同示范文本"⟩
theorem rule_714b3f54f059_22 (e : Evidence) :
    review check_714b3f54f059_22 e = .complete ↔ fulfilled check_714b3f54f059_22 e :=
  complete_iff check_714b3f54f059_22 e
example : tests check_714b3f54f059_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第六条（节选）　发现水土流失隐患，应当及时报告乡（镇）人民政府、街道办事处或者县级人民政府水行政主管部门；
及时办理
-/
def check_184970c0b804_6 : Rule := ⟨.time, "发现水土流失隐患，", "及时", "报告乡（镇）人民政府、街道办事处或者县级人民政府水行政主管部门"⟩
theorem rule_184970c0b804_6 (e : Evidence) :
    review check_184970c0b804_6 e = .complete ↔ fulfilled check_184970c0b804_6 e :=
  complete_iff check_184970c0b804_6 e
example : tests check_184970c0b804_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第六条（节选）　市、县（市、区）人民政府以及燃气管理相关部门应当定期开展燃气法律、法规宣传教育，
周期办理
-/
def check_0193af348d4b_6 : Rule := ⟨.period, "市、县（市、区）人民政府以及燃气管理相关部门", "定期", "开展燃气法律、法规宣传教育"⟩
theorem rule_0193af348d4b_6 (e : Evidence) :
    review check_0193af348d4b_6 e = .complete ↔ fulfilled check_0193af348d4b_6 e :=
  complete_iff check_0193af348d4b_6 e
example : tests check_0193af348d4b_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第三十四条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营者，
立即办理
-/
def check_0193af348d4b_34 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营者"⟩
theorem rule_0193af348d4b_34 (e : Evidence) :
    review check_0193af348d4b_34 e = .complete ↔ fulfilled check_0193af348d4b_34 e :=
  complete_iff check_0193af348d4b_34 e
example : tests check_0193af348d4b_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第十二条（节选）　社会稳定风险评估报告及决策情况应当及时报同级平安建设统筹协调机构。
及时办理
-/
def check_12aaa2da370d_12 : Rule := ⟨.time, "社会稳定风险评估报告及决策情况", "及时", "报同级平安建设统筹协调机构"⟩
theorem rule_12aaa2da370d_12 (e : Evidence) :
    review check_12aaa2da370d_12 e = .complete ↔ fulfilled check_12aaa2da370d_12 e :=
  complete_iff check_12aaa2da370d_12 e
example : tests check_12aaa2da370d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第十六条（节选）　卫生健康主管部门应当会同相关部门加强社会心理服务体系建设，
会同办理
-/
def check_12aaa2da370d_16 : Rule := ⟨.joint, "卫生健康主管部门", "会同相关部门", "加强社会心理服务体系建设"⟩
theorem rule_12aaa2da370d_16 (e : Evidence) :
    review check_12aaa2da370d_16 e = .complete ↔ fulfilled check_12aaa2da370d_16 e :=
  complete_iff check_12aaa2da370d_16 e
example : tests check_12aaa2da370d_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第十九条（节选）　各级人民政府及有关部门、村（居）民委员会应当根据有关规定开展矛盾纠纷定期排查，
依指定依据办理
-/
def check_12aaa2da370d_19 : Rule := ⟨.basis, "各级人民政府及有关部门、村（居）民委员会", "根据有关规定", "开展矛盾纠纷定期排查"⟩
theorem rule_12aaa2da370d_19 (e : Evidence) :
    review check_12aaa2da370d_19 e = .complete ↔ fulfilled check_12aaa2da370d_19 e :=
  complete_iff check_12aaa2da370d_19 e
example : tests check_12aaa2da370d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第十二条（节选）　立法规划项目库和年度立法计划根据实际情况需要进行调整的，有关机关或者单位应当及时提出调整报告，
及时办理
-/
def check_b2672f70f034_12 : Rule := ⟨.time, "立法规划项目库和年度立法计划根据实际情况需要进行调整的，有关机关或者单位", "及时", "提出调整报告"⟩
theorem rule_b2672f70f034_12 (e : Evidence) :
    review check_b2672f70f034_12 e = .complete ↔ fulfilled check_b2672f70f034_12 e :=
  complete_iff check_b2672f70f034_12 e
example : tests check_b2672f70f034_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第五十九条（节选）　地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的部门应当及时对地方性法规进行检查，
及时办理
-/
def check_b2672f70f034_59 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的部门", "及时", "对地方性法规进行检查"⟩
theorem rule_b2672f70f034_59 (e : Evidence) :
    review check_b2672f70f034_59 e = .complete ↔ fulfilled check_b2672f70f034_59 e :=
  complete_iff check_b2672f70f034_59 e
example : tests check_b2672f70f034_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
