import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第四十五条（节选）　地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报、金昌人大网和金昌日报上刊载。
及时办理
-/
def check_a7ab5fc4ae73_45 : Rule := ⟨.time, "地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报、金昌人大网和金昌日报上刊载"⟩
theorem rule_a7ab5fc4ae73_45 (e : Evidence) :
    review check_a7ab5fc4ae73_45 e = .complete ↔ fulfilled check_a7ab5fc4ae73_45 e :=
  complete_iff check_a7ab5fc4ae73_45 e
example : tests check_a7ab5fc4ae73_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第四十三条（节选）　城市河道、沟渠、下水道清疏作业产生的垃圾，应当及时运送至指定地点，
及时办理
-/
def check_70b5883bd33c_43 : Rule := ⟨.time, "城市河道、沟渠、下水道清疏作业产生的垃圾，", "及时", "运送至指定地点"⟩
theorem rule_70b5883bd33c_43 (e : Evidence) :
    review check_70b5883bd33c_43 e = .complete ↔ fulfilled check_70b5883bd33c_43 e :=
  complete_iff check_70b5883bd33c_43 e
example : tests check_70b5883bd33c_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第十七条（节选）　可回收物和有害垃圾应当定期定点或者预约收集、运输，
周期办理
-/
def check_640436e9e365_17 : Rule := ⟨.period, "可回收物和有害垃圾", "定期", "定点或者预约收集、运输"⟩
theorem rule_640436e9e365_17 (e : Evidence) :
    review check_640436e9e365_17 e = .complete ↔ fulfilled check_640436e9e365_17 e :=
  complete_iff check_640436e9e365_17 e
example : tests check_640436e9e365_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第二十四条（节选）　市、县（区）人民政府城市市容和环境卫生主管部门应当会同有关部门设立生活垃圾科普教育基地，
会同办理
-/
def check_640436e9e365_24 : Rule := ⟨.joint, "市、县（区）人民政府城市市容和环境卫生主管部门", "会同有关部门", "设立生活垃圾科普教育基地"⟩
theorem rule_640436e9e365_24 (e : Evidence) :
    review check_640436e9e365_24 e = .complete ↔ fulfilled check_640436e9e365_24 e :=
  complete_iff check_640436e9e365_24 e
example : tests check_640436e9e365_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第九条（节选）　市政公用设施行政主管部门应当会同有关部门编制市政公用设施专项规划和年度实施计划，
会同办理
-/
def check_cf855e6c3864_9 : Rule := ⟨.joint, "市政公用设施行政主管部门", "会同有关部门", "编制市政公用设施专项规划和年度实施计划"⟩
theorem rule_cf855e6c3864_9 (e : Evidence) :
    review check_cf855e6c3864_9 e = .complete ↔ fulfilled check_cf855e6c3864_9 e :=
  complete_iff check_cf855e6c3864_9 e
example : tests check_cf855e6c3864_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第三十七条（节选）　市政公用设施的各类检查井、箱、盖或者覆盖物以及其它附属设施出现缺损，可能影响使用和安全时，市政公用设施养护、维修主体应当及时补缺或者修复。
及时办理
-/
def check_cf855e6c3864_37 : Rule := ⟨.time, "市政公用设施的各类检查井、箱、盖或者覆盖物以及其它附属设施出现缺损，可能影响使用和安全时，市政公用设施养护、维修主体", "及时", "补缺或者修复"⟩
theorem rule_cf855e6c3864_37 (e : Evidence) :
    review check_cf855e6c3864_37 e = .complete ↔ fulfilled check_cf855e6c3864_37 e :=
  complete_iff check_cf855e6c3864_37 e
example : tests check_cf855e6c3864_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第四十条（节选）　因各类事故造成市政公用设施损坏的，责任单位或者个人在采取应急措施的同时，应当立即向市政公用设施管理单位报告，
立即办理
-/
def check_cf855e6c3864_40 : Rule := ⟨.time, "因各类事故造成市政公用设施损坏的，责任单位或者个人在采取应急措施的同时，", "立即", "向市政公用设施管理单位报告"⟩
theorem rule_cf855e6c3864_40 (e : Evidence) :
    review check_cf855e6c3864_40 e = .complete ↔ fulfilled check_cf855e6c3864_40 e :=
  complete_iff check_cf855e6c3864_40 e
example : tests check_cf855e6c3864_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第三十六条（节选）　对于查验发现的问题，建设单位应当及时解决并组织前期物业服务人复验。
及时办理
-/
def check_376494846322_36 : Rule := ⟨.time, "对于查验发现的问题，建设单位", "及时", "解决并组织前期物业服务人复验"⟩
theorem rule_376494846322_36 (e : Evidence) :
    review check_376494846322_36 e = .complete ↔ fulfilled check_376494846322_36 e :=
  complete_iff check_376494846322_36 e
example : tests check_376494846322_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
