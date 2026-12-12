import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第六条（节选）　有关部门对检举或者投诉事项应当及时调查处理，
及时办理
-/
def check_582952536ed1_6 : Rule := ⟨.time, "有关部门对检举或者投诉事项", "及时", "调查处理"⟩
theorem rule_582952536ed1_6 (e : Evidence) :
    review check_582952536ed1_6 e = .complete ↔ fulfilled check_582952536ed1_6 e :=
  complete_iff check_582952536ed1_6 e
example : tests check_582952536ed1_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第十七条（节选）　施工完毕，应当及时清理、恢复原状。
及时办理
-/
def check_b10c271d7b12_17 : Rule := ⟨.time, "施工完毕，", "及时", "清理、恢复原状"⟩
theorem rule_b10c271d7b12_17 (e : Evidence) :
    review check_b10c271d7b12_17 e = .complete ↔ fulfilled check_b10c271d7b12_17 e :=
  complete_iff check_b10c271d7b12_17 e
example : tests check_b10c271d7b12_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第二十七条（节选）　户外广告设置后，出现破损、脱色等现象的，设置单位或者管理人应当及时刷新、更换、维护或者拆除。
及时办理
-/
def check_b10c271d7b12_27 : Rule := ⟨.time, "户外广告设置后，出现破损、脱色等现象的，设置单位或者管理人", "及时", "刷新、更换、维护或者拆除"⟩
theorem rule_b10c271d7b12_27 (e : Evidence) :
    review check_b10c271d7b12_27 e = .complete ↔ fulfilled check_b10c271d7b12_27 e :=
  complete_iff check_b10c271d7b12_27 e
example : tests check_b10c271d7b12_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第十三条（节选）　对列入强制回收目录的产品和包装物，应当按照国家有关规定进行回收。
依指定依据办理
-/
def check_7c1199979800_13 : Rule := ⟨.basis, "对列入强制回收目录的产品和包装物，", "按照国家有关规定", "进行回收"⟩
theorem rule_7c1199979800_13 (e : Evidence) :
    review check_7c1199979800_13 e = .complete ↔ fulfilled check_7c1199979800_13 e :=
  complete_iff check_7c1199979800_13 e
example : tests check_7c1199979800_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第四条（节选）　村（居）民委员会协助做好散煤污染防治工作，发现本区域内的散煤污染违法行为，应当及时劝阻并报告有关主管部门。
及时办理
-/
def check_d1ab598c05ba_4 : Rule := ⟨.time, "村（居）民委员会协助做好散煤污染防治工作，发现本区域内的散煤污染违法行为，", "及时", "劝阻并报告有关主管部门"⟩
theorem rule_d1ab598c05ba_4 (e : Evidence) :
    review check_d1ab598c05ba_4 e = .complete ↔ fulfilled check_d1ab598c05ba_4 e :=
  complete_iff check_d1ab598c05ba_4 e
example : tests check_d1ab598c05ba_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第七条（节选）　有关部门对检举或者投诉事项应当及时调查处理，
及时办理
-/
def check_d63706766b0d_7 : Rule := ⟨.time, "有关部门对检举或者投诉事项", "及时", "调查处理"⟩
theorem rule_d63706766b0d_7 (e : Evidence) :
    review check_d63706766b0d_7 e = .complete ↔ fulfilled check_d63706766b0d_7 e :=
  complete_iff check_d63706766b0d_7 e
example : tests check_d63706766b0d_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第十五条（节选）　市生态环境主管部门应当及时将国家标准、国务院和本省有关规定向社会公布。
及时办理
-/
def check_d63706766b0d_15 : Rule := ⟨.time, "市生态环境主管部门", "及时", "将国家标准、国务院和本省有关规定向社会公布"⟩
theorem rule_d63706766b0d_15 (e : Evidence) :
    review check_d63706766b0d_15 e = .complete ↔ fulfilled check_d63706766b0d_15 e :=
  complete_iff check_d63706766b0d_15 e
example : tests check_d63706766b0d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第十九条（节选）　游乐项目经营者应当定期对游乐设施进行安全运行检查、检测和维修保养。
周期办理
-/
def check_0db1a9cfba58_19 : Rule := ⟨.period, "游乐项目经营者", "定期", "对游乐设施进行安全运行检查、检测和维修保养"⟩
theorem rule_0db1a9cfba58_19 (e : Evidence) :
    review check_0db1a9cfba58_19 e = .complete ↔ fulfilled check_0db1a9cfba58_19 e :=
  complete_iff check_0db1a9cfba58_19 e
example : tests check_0db1a9cfba58_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第三十七条（节选）　对检查中发现的安全隐患，应当立即设置警示标志，
立即办理
-/
def check_4a578a5cf8b0_37 : Rule := ⟨.time, "对检查中发现的安全隐患，", "立即", "设置警示标志"⟩
theorem rule_4a578a5cf8b0_37 (e : Evidence) :
    review check_4a578a5cf8b0_37 e = .complete ↔ fulfilled check_4a578a5cf8b0_37 e :=
  complete_iff check_4a578a5cf8b0_37 e
example : tests check_4a578a5cf8b0_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第三十九条（节选）　建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，相关业主应当及时采取修缮以及其他消除危险的安全治理措施。
及时办理
-/
def check_4a578a5cf8b0_39 : Rule := ⟨.time, "建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，相关业主", "及时", "采取修缮以及其他消除危险的安全治理措施"⟩
theorem rule_4a578a5cf8b0_39 (e : Evidence) :
    review check_4a578a5cf8b0_39 e = .complete ↔ fulfilled check_4a578a5cf8b0_39 e :=
  complete_iff check_4a578a5cf8b0_39 e
example : tests check_4a578a5cf8b0_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第十七条（节选）　接到报告后，舞阳县人民政府文物行政部门应当立即安排人员赶赴现场，
立即办理
-/
def check_76d96d07e4de_17 : Rule := ⟨.time, "接到报告后，舞阳县人民政府文物行政部门", "立即", "安排人员赶赴现场"⟩
theorem rule_76d96d07e4de_17 (e : Evidence) :
    review check_76d96d07e4de_17 e = .complete ↔ fulfilled check_76d96d07e4de_17 e :=
  complete_iff check_76d96d07e4de_17 e
example : tests check_76d96d07e4de_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第五条（节选）　市、县（区）人民政府应当定期组织生态环境、城市管理、水行政、农业农村等有关部门对黑臭水体进行调查统计，
周期办理
-/
def check_eef22d6a95b2_5 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "组织生态环境、城市管理、水行政、农业农村等有关部门对黑臭水体进行调查统计"⟩
theorem rule_eef22d6a95b2_5 (e : Evidence) :
    review check_eef22d6a95b2_5 e = .complete ↔ fulfilled check_eef22d6a95b2_5 e :=
  complete_iff check_eef22d6a95b2_5 e
example : tests check_eef22d6a95b2_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
