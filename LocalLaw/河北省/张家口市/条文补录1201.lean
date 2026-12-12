import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第十九条（节选）　对陈旧、破损的设施，应当及时清洗、维修或者更换。
及时办理
-/
def check_7241e41a0088_19 : Rule := ⟨.time, "对陈旧、破损的设施，", "及时", "清洗、维修或者更换"⟩
theorem rule_7241e41a0088_19 (e : Evidence) :
    review check_7241e41a0088_19 e = .complete ↔ fulfilled check_7241e41a0088_19 e :=
  complete_iff check_7241e41a0088_19 e
example : tests check_7241e41a0088_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第二十九条（节选）　城市市容和环境卫生责任人应当及时清扫和铲除责任区内的积雪。
及时办理
-/
def check_7241e41a0088_29 : Rule := ⟨.time, "城市市容和环境卫生责任人", "及时", "清扫和铲除责任区内的积雪"⟩
theorem rule_7241e41a0088_29 (e : Evidence) :
    review check_7241e41a0088_29 e = .complete ↔ fulfilled check_7241e41a0088_29 e :=
  complete_iff check_7241e41a0088_29 e
example : tests check_7241e41a0088_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第六条（节选）　县级以上人民政府应当每年向本级人民代表大会常务委员会报告城市绿化工作情况，
逐年办理
-/
def check_61063d1d4b35_6 : Rule := ⟨.period, "县级以上人民政府", "每年", "向本级人民代表大会常务委员会报告城市绿化工作情况"⟩
theorem rule_61063d1d4b35_6 (e : Evidence) :
    review check_61063d1d4b35_6 e = .complete ↔ fulfilled check_61063d1d4b35_6 e :=
  complete_iff check_61063d1d4b35_6 e
example : tests check_61063d1d4b35_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第二十一条（节选）　街道办事处负责对专业绿化管护范围之外的绿化进行监督管理，发现毁绿占绿等行为应当及时告知城市管理综合行政执法部门，
及时办理
-/
def check_61063d1d4b35_21 : Rule := ⟨.time, "街道办事处负责对专业绿化管护范围之外的绿化进行监督管理，发现毁绿占绿等行为", "及时", "告知城市管理综合行政执法部门"⟩
theorem rule_61063d1d4b35_21 (e : Evidence) :
    review check_61063d1d4b35_21 e = .complete ↔ fulfilled check_61063d1d4b35_21 e :=
  complete_iff check_61063d1d4b35_21 e
example : tests check_61063d1d4b35_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第九条（节选）　对经核查属实的重大事故隐患或者安全生产违法行为，应当按照有关规定给予举报人奖励。
依指定依据办理
-/
def check_6bddf5aebdfd_9 : Rule := ⟨.basis, "对经核查属实的重大事故隐患或者安全生产违法行为，", "按照有关规定", "给予举报人奖励"⟩
theorem rule_6bddf5aebdfd_9 (e : Evidence) :
    review check_6bddf5aebdfd_9 e = .complete ↔ fulfilled check_6bddf5aebdfd_9 e :=
  complete_iff check_6bddf5aebdfd_9 e
example : tests check_6bddf5aebdfd_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第三十五条（节选）　市、县级人民政府应当每年向本级人民代表大会或者其常务委员会报告安全生产情况，
逐年办理
-/
def check_6bddf5aebdfd_35 : Rule := ⟨.period, "市、县级人民政府", "每年", "向本级人民代表大会或者其常务委员会报告安全生产情况"⟩
theorem rule_6bddf5aebdfd_35 (e : Evidence) :
    review check_6bddf5aebdfd_35 e = .complete ↔ fulfilled check_6bddf5aebdfd_35 e :=
  complete_iff check_6bddf5aebdfd_35 e
example : tests check_6bddf5aebdfd_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第二十七条（节选）　负责快递业监督管理工作的县级人民政府有关部门对辖区内快递企业安全生产负有安全检查职责，发现辖区内快递企业违法行为，应当及时固定问题隐患线索，
及时办理
-/
def check_8b7e3df0e11c_27 : Rule := ⟨.time, "负责快递业监督管理工作的县级人民政府有关部门对辖区内快递企业安全生产负有安全检查职责，发现辖区内快递企业违法行为，", "及时", "固定问题隐患线索"⟩
theorem rule_8b7e3df0e11c_27 (e : Evidence) :
    review check_8b7e3df0e11c_27 e = .complete ↔ fulfilled check_8b7e3df0e11c_27 e :=
  complete_iff check_8b7e3df0e11c_27 e
example : tests check_8b7e3df0e11c_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第十条（节选）　从事气候资源探测的气象台站、其他组织和个人，应当按照国家有关规定向省气象主管机构汇交所获得的气候资源探测资料。
依指定依据办理
-/
def check_cdee6ecf3ff7_10 : Rule := ⟨.basis, "从事气候资源探测的气象台站、其他组织和个人，", "按照国家有关规定", "向省气象主管机构汇交所获得的气候资源探测资料"⟩
theorem rule_cdee6ecf3ff7_10 (e : Evidence) :
    review check_cdee6ecf3ff7_10 e = .complete ↔ fulfilled check_cdee6ecf3ff7_10 e :=
  complete_iff check_cdee6ecf3ff7_10 e
example : tests check_cdee6ecf3ff7_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第六十条（节选）　建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，相关业主应当及时采取修缮以及其他消除危险的安全治理措施。
及时办理
-/
def check_499e39475d2a_60 : Rule := ⟨.time, "建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，相关业主", "及时", "采取修缮以及其他消除危险的安全治理措施"⟩
theorem rule_499e39475d2a_60 (e : Evidence) :
    review check_499e39475d2a_60 e = .complete ↔ fulfilled check_499e39475d2a_60 e :=
  complete_iff check_499e39475d2a_60 e
example : tests check_499e39475d2a_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第六十四条（节选）　专业运营单位应当及时采取措施，
及时办理
-/
def check_499e39475d2a_64 : Rule := ⟨.time, "专业运营单位", "及时", "采取措施"⟩
theorem rule_499e39475d2a_64 (e : Evidence) :
    review check_499e39475d2a_64 e = .complete ↔ fulfilled check_499e39475d2a_64 e :=
  complete_iff check_499e39475d2a_64 e
example : tests check_499e39475d2a_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第二十八条（节选）　商务部门应当会同有关部门制定再生资源回收网点规划，
会同办理
-/
def check_1f51a4a674b7_28 : Rule := ⟨.joint, "商务部门", "会同有关部门", "制定再生资源回收网点规划"⟩
theorem rule_1f51a4a674b7_28 (e : Evidence) :
    review check_1f51a4a674b7_28 e = .complete ↔ fulfilled check_1f51a4a674b7_28 e :=
  complete_iff check_1f51a4a674b7_28 e
example : tests check_1f51a4a674b7_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第九条（节选）　市、蔚县人民政府相关部门接到投诉和举报，应当及时受理并依法组织核查、处理。
及时办理
-/
def check_87f7cfd59687_9 : Rule := ⟨.time, "市、蔚县人民政府相关部门接到投诉和举报，", "及时", "受理并依法组织核查、处理"⟩
theorem rule_87f7cfd59687_9 (e : Evidence) :
    review check_87f7cfd59687_9 e = .complete ↔ fulfilled check_87f7cfd59687_9 e :=
  complete_iff check_87f7cfd59687_9 e
example : tests check_87f7cfd59687_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
