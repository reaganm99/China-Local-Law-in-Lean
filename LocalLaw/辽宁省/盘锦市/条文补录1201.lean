import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第四十八条（节选）　公共厕所管理单位应当及时清淘粪便，
及时办理
-/
def check_7431e7d7edf4_48 : Rule := ⟨.time, "公共厕所管理单位", "及时", "清淘粪便"⟩
theorem rule_7431e7d7edf4_48 (e : Evidence) :
    review check_7431e7d7edf4_48 e = .complete ↔ fulfilled check_7431e7d7edf4_48 e :=
  complete_iff check_7431e7d7edf4_48 e
example : tests check_7431e7d7edf4_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第十六条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_cd7a6bbd4b11_16 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_cd7a6bbd4b11_16 (e : Evidence) :
    review check_cd7a6bbd4b11_16 e = .complete ↔ fulfilled check_cd7a6bbd4b11_16 e :=
  complete_iff check_cd7a6bbd4b11_16 e
example : tests check_cd7a6bbd4b11_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第二十四条（节选）　市生态环境主管部门应当向社会公布重点控制的挥发性有机物名录。
社会公开
-/
def check_cd7a6bbd4b11_24 : Rule := ⟨.publicNotice, "市生态环境主管部门", "向社会", "公布重点控制的挥发性有机物名录"⟩
theorem rule_cd7a6bbd4b11_24 (e : Evidence) :
    review check_cd7a6bbd4b11_24 e = .complete ↔ fulfilled check_cd7a6bbd4b11_24 e :=
  complete_iff check_cd7a6bbd4b11_24 e
example : tests check_cd7a6bbd4b11_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第二十七条（节选）　储油储气库、加油加气站、原油成品油码头、原油成品油运输船舶和油罐车、气罐车等应当定期进行挥发性有机物泄漏检测，
周期办理
-/
def check_cd7a6bbd4b11_27 : Rule := ⟨.period, "储油储气库、加油加气站、原油成品油码头、原油成品油运输船舶和油罐车、气罐车等", "定期", "进行挥发性有机物泄漏检测"⟩
theorem rule_cd7a6bbd4b11_27 (e : Evidence) :
    review check_cd7a6bbd4b11_27 e = .complete ↔ fulfilled check_cd7a6bbd4b11_27 e :=
  complete_iff check_cd7a6bbd4b11_27 e
example : tests check_cd7a6bbd4b11_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第三十七条（节选）　从事畜禽养殖生产经营活动的单位和个人，应当按照国家有关规定采取措施对养殖过程中产生的污水、畜禽粪便和尸体等进行收集、贮存、清运、无害化处理和资源化利用，
依指定依据办理
-/
def check_cd7a6bbd4b11_37 : Rule := ⟨.basis, "从事畜禽养殖生产经营活动的单位和个人，", "按照国家有关规定", "采取措施对养殖过程中产生的污水、畜禽粪便和尸体等进行收集、贮存、清运、无害化处理和资源化利用"⟩
theorem rule_cd7a6bbd4b11_37 (e : Evidence) :
    review check_cd7a6bbd4b11_37 e = .complete ↔ fulfilled check_cd7a6bbd4b11_37 e :=
  complete_iff check_cd7a6bbd4b11_37 e
example : tests check_cd7a6bbd4b11_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第二十一条（节选）　广播、电视、报纸、电信等媒体应当及时向社会播发或者刊登当地气象主管机构所属的气象台站提供的适时灾害性天气警报、气象灾害预警信号，
及时办理
-/
def check_5f91d40d7d95_21 : Rule := ⟨.time, "广播、电视、报纸、电信等媒体", "及时", "向社会播发或者刊登当地气象主管机构所属的气象台站提供的适时灾害性天气警报、气象灾害预警信号"⟩
theorem rule_5f91d40d7d95_21 (e : Evidence) :
    review check_5f91d40d7d95_21 e = .complete ↔ fulfilled check_5f91d40d7d95_21 e :=
  complete_iff check_5f91d40d7d95_21 e
example : tests check_5f91d40d7d95_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第二十二条（节选）　市、县（区）气象主管机构所属的气象台站应当及时向本级人民政府和有关部门报告灾害性天气预报、警报情况和气象灾害预警信息。
及时办理
-/
def check_5f91d40d7d95_22 : Rule := ⟨.time, "市、县（区）气象主管机构所属的气象台站", "及时", "向本级人民政府和有关部门报告灾害性天气预报、警报情况和气象灾害预警信息"⟩
theorem rule_5f91d40d7d95_22 (e : Evidence) :
    review check_5f91d40d7d95_22 e = .complete ↔ fulfilled check_5f91d40d7d95_22 e :=
  complete_iff check_5f91d40d7d95_22 e
example : tests check_5f91d40d7d95_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第二十四条（节选）　市、县（区）人民政府应当按照国家规定做好湿地登记、确权、发证等工作。
依指定依据办理
-/
def check_5cacc39e9402_24 : Rule := ⟨.basis, "市、县（区）人民政府", "按照国家规定", "做好湿地登记、确权、发证等工作"⟩
theorem rule_5cacc39e9402_24 (e : Evidence) :
    review check_5cacc39e9402_24 e = .complete ↔ fulfilled check_5cacc39e9402_24 e :=
  complete_iff check_5cacc39e9402_24 e
example : tests check_5cacc39e9402_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
