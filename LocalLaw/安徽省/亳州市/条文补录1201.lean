import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第十三条（节选）　业主委员会任期届满五个月前，应当书面告知街道办事处（乡镇人民政府）换届事宜。
书面方式
-/
def check_fc821af5943a_13 : Rule := ⟨.written, "业主委员会任期届满五个月前，", "书面", "告知街道办事处（乡镇人民政府）换届事宜"⟩
theorem rule_fc821af5943a_13 (e : Evidence) :
    review check_fc821af5943a_13 e = .complete ↔ fulfilled check_fc821af5943a_13 e :=
  complete_iff check_fc821af5943a_13 e
example : tests check_fc821af5943a_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第二十三条（节选）　市、县（区）物业管理主管部门应当会同有关部门加强对物业服务企业的监督管理，
会同办理
-/
def check_fc821af5943a_23 : Rule := ⟨.joint, "市、县（区）物业管理主管部门", "会同有关部门", "加强对物业服务企业的监督管理"⟩
theorem rule_fc821af5943a_23 (e : Evidence) :
    review check_fc821af5943a_23 e = .complete ↔ fulfilled check_fc821af5943a_23 e :=
  complete_iff check_fc821af5943a_23 e
example : tests check_fc821af5943a_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文节选
第十三条（节选）　在用住宅电梯经检验检测或者安全评估确认存在严重事故隐患，无改造、修理价值的，住宅电梯使用单位应当立即停止使用电梯，
立即办理
-/
def check_d66c86b18850_13 : Rule := ⟨.time, "在用住宅电梯经检验检测或者安全评估确认存在严重事故隐患，无改造、修理价值的，住宅电梯使用单位", "立即", "停止使用电梯"⟩
theorem rule_d66c86b18850_13 (e : Evidence) :
    review check_d66c86b18850_13 e = .complete ↔ fulfilled check_d66c86b18850_13 e :=
  complete_iff check_d66c86b18850_13 e
example : tests check_d66c86b18850_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第十九条（节选）　作业结束后，应当及时拆除临时设施，
及时办理
-/
def check_ba2e2f132241_19 : Rule := ⟨.time, "作业结束后，", "及时", "拆除临时设施"⟩
theorem rule_ba2e2f132241_19 (e : Evidence) :
    review check_ba2e2f132241_19 e = .complete ↔ fulfilled check_ba2e2f132241_19 e :=
  complete_iff check_ba2e2f132241_19 e
example : tests check_ba2e2f132241_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第二十四条（节选）　城市管理行政主管部门应当会同自然资源和规划、住房城乡建设等部门编制环境卫生设施专项规划和年度建设计划，
会同办理
-/
def check_ba2e2f132241_24 : Rule := ⟨.joint, "城市管理行政主管部门", "会同自然资源和规划、住房城乡建设等部门", "编制环境卫生设施专项规划和年度建设计划"⟩
theorem rule_ba2e2f132241_24 (e : Evidence) :
    review check_ba2e2f132241_24 e = .complete ↔ fulfilled check_ba2e2f132241_24 e :=
  complete_iff check_ba2e2f132241_24 e
example : tests check_ba2e2f132241_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第二十九条（节选）　对宠物在城市道路、其他公共场所排泄的粪便，饲养人或者管理人应当及时自行清除。
及时办理
-/
def check_ba2e2f132241_29 : Rule := ⟨.time, "对宠物在城市道路、其他公共场所排泄的粪便，饲养人或者管理人", "及时", "自行清除"⟩
theorem rule_ba2e2f132241_29 (e : Evidence) :
    review check_ba2e2f132241_29 e = .complete ↔ fulfilled check_ba2e2f132241_29 e :=
  complete_iff check_ba2e2f132241_29 e
example : tests check_ba2e2f132241_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第二十九条（节选）　城市绿化行政主管部门应当会同相关部门建立工作协调机制，
会同办理
-/
def check_cf94f0279985_29 : Rule := ⟨.joint, "城市绿化行政主管部门", "会同相关部门", "建立工作协调机制"⟩
theorem rule_cf94f0279985_29 (e : Evidence) :
    review check_cf94f0279985_29 e = .complete ↔ fulfilled check_cf94f0279985_29 e :=
  complete_iff check_cf94f0279985_29 e
example : tests check_cf94f0279985_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第二十二条（节选）　物业、保安、环境卫生等服务企业对服务区域内的不文明行为，应当及时予以劝阻、制止，
及时办理
-/
def check_6f4199595f01_22 : Rule := ⟨.time, "物业、保安、环境卫生等服务企业对服务区域内的不文明行为，", "及时", "予以劝阻、制止"⟩
theorem rule_6f4199595f01_22 (e : Evidence) :
    review check_6f4199595f01_22 e = .complete ↔ fulfilled check_6f4199595f01_22 e :=
  complete_iff check_6f4199595f01_22 e
example : tests check_6f4199595f01_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第二十三条（节选）　车站、码头、机场、宾馆、酒店、景区（点）等应当根据有关规定建设和维护无障碍设施，
依指定依据办理
-/
def check_a488190405c7_23 : Rule := ⟨.basis, "车站、码头、机场、宾馆、酒店、景区（点）等", "根据有关规定", "建设和维护无障碍设施"⟩
theorem rule_a488190405c7_23 (e : Evidence) :
    review check_a488190405c7_23 e = .complete ↔ fulfilled check_a488190405c7_23 e :=
  complete_iff check_a488190405c7_23 e
example : tests check_a488190405c7_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第二十九条（节选）　旅游经营者应当定期对提供的产品和服务进行安全检验、监测和评估，
周期办理
-/
def check_a488190405c7_29 : Rule := ⟨.period, "旅游经营者", "定期", "对提供的产品和服务进行安全检验、监测和评估"⟩
theorem rule_a488190405c7_29 (e : Evidence) :
    review check_a488190405c7_29 e = .complete ↔ fulfilled check_a488190405c7_29 e :=
  complete_iff check_a488190405c7_29 e
example : tests check_a488190405c7_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
