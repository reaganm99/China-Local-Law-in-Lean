import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第四条（节选）　市人民代表大会及其常务委员会制定立法规划、年度立法计划和立法工作中的重大问题，应当及时向市委请示报告。
及时办理
-/
def check_2655412843ea_4 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定立法规划、年度立法计划和立法工作中的重大问题，", "及时", "向市委请示报告"⟩
theorem rule_2655412843ea_4 (e : Evidence) :
    review check_2655412843ea_4 e = .complete ↔ fulfilled check_2655412843ea_4 e :=
  complete_iff check_2655412843ea_4 e
example : tests check_2655412843ea_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第十四条（节选）　城市各类绿地实行绿线控制，城市绿化行政主管部门应当会同自然资源行政主管部门根据城市绿地系统规划确定城市绿线。
会同办理
-/
def check_4ab6886f219c_14 : Rule := ⟨.joint, "城市各类绿地实行绿线控制，城市绿化行政主管部门", "会同自然资源行政主管部门", "根据城市绿地系统规划确定城市绿线"⟩
theorem rule_4ab6886f219c_14 (e : Evidence) :
    review check_4ab6886f219c_14 e = .complete ↔ fulfilled check_4ab6886f219c_14 e :=
  complete_iff check_4ab6886f219c_14 e
example : tests check_4ab6886f219c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第二十二条（节选）　市、县（区）人民政府及有关部门应当根据有关规定建立健全权益保障和激励机制，
依指定依据办理
-/
def check_1b3c8297760d_22 : Rule := ⟨.basis, "市、县（区）人民政府及有关部门", "根据有关规定", "建立健全权益保障和激励机制"⟩
theorem rule_1b3c8297760d_22 (e : Evidence) :
    review check_1b3c8297760d_22 e = .complete ↔ fulfilled check_1b3c8297760d_22 e :=
  complete_iff check_1b3c8297760d_22 e
example : tests check_1b3c8297760d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第十二条（节选）　计划用水单位应当每年年底前向水行政主管部门提出下一年度的用水计划建议。
逐年办理
-/
def check_4e54edfe860c_12 : Rule := ⟨.period, "计划用水单位", "每年", "年底前向水行政主管部门提出下一年度的用水计划建议"⟩
theorem rule_4e54edfe860c_12 (e : Evidence) :
    review check_4e54edfe860c_12 e = .complete ↔ fulfilled check_4e54edfe860c_12 e :=
  complete_iff check_4e54edfe860c_12 e
example : tests check_4e54edfe860c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第十四条（节选）　需要申请取水的建设项目，申请人应当按照国家有关规定编制建设项目水资源论证报告书或者填写建设项目水资源论证表。
依指定依据办理
-/
def check_4e54edfe860c_14 : Rule := ⟨.basis, "需要申请取水的建设项目，申请人", "按照国家有关规定", "编制建设项目水资源论证报告书或者填写建设项目水资源论证表"⟩
theorem rule_4e54edfe860c_14 (e : Evidence) :
    review check_4e54edfe860c_14 e = .complete ↔ fulfilled check_4e54edfe860c_14 e :=
  complete_iff check_4e54edfe860c_14 e
example : tests check_4e54edfe860c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第二十六条（节选）　供水单位应当定期向水行政主管部门报送用水统计资料。
周期办理
-/
def check_4e54edfe860c_26 : Rule := ⟨.period, "供水单位", "定期", "向水行政主管部门报送用水统计资料"⟩
theorem rule_4e54edfe860c_26 (e : Evidence) :
    review check_4e54edfe860c_26 e = .complete ↔ fulfilled check_4e54edfe860c_26 e :=
  complete_iff check_4e54edfe860c_26 e
example : tests check_4e54edfe860c_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第四条（节选）　市、县（区）人民政府应当每年向同级人民代表大会及其常务委员会报告防沙治沙工作。
逐年办理
-/
def check_39c0eee88c4c_4 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向同级人民代表大会及其常务委员会报告防沙治沙工作"⟩
theorem rule_39c0eee88c4c_4 (e : Evidence) :
    review check_39c0eee88c4c_4 e = .complete ↔ fulfilled check_39c0eee88c4c_4 e :=
  complete_iff check_39c0eee88c4c_4 e
example : tests check_39c0eee88c4c_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
