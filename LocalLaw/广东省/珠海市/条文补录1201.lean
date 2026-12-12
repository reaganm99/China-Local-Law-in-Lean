import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第五十六条（节选）　市人民代表大会及其常务委员会制定的法规公布后，法规文本以及草案的说明、审议结果报告等应当及时在常务委员会公报、门户网站和《珠海特区报》上刊登。
及时办理
-/
def check_4bf95396d49a_56 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定的法规公布后，法规文本以及草案的说明、审议结果报告等", "及时", "在常务委员会公报、门户网站和《珠海特区报》上刊登"⟩
theorem rule_4bf95396d49a_56 (e : Evidence) :
    review check_4bf95396d49a_56 e = .complete ↔ fulfilled check_4bf95396d49a_56 e :=
  complete_iff check_4bf95396d49a_56 e
example : tests check_4bf95396d49a_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
原文节选
第七条（节选）　市人民政府及其有关部门编制涉及前山河流域的城镇污水和垃圾处理设施建设、工业污染控制、农业污染控制、水资源保护与水生态修复等专项规划时，应当书面征求中山市人民政府及其有关部门意见，
书面方式
-/
def check_c3a431782db0_7 : Rule := ⟨.written, "市人民政府及其有关部门编制涉及前山河流域的城镇污水和垃圾处理设施建设、工业污染控制、农业污染控制、水资源保护与水生态修复等专项规划时，", "书面", "征求中山市人民政府及其有关部门意见"⟩
theorem rule_c3a431782db0_7 (e : Evidence) :
    review check_c3a431782db0_7 e = .complete ↔ fulfilled check_c3a431782db0_7 e :=
  complete_iff check_c3a431782db0_7 e
example : tests check_c3a431782db0_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
原文节选
第十六条（节选）　市、区人民政府有关部门对中山市人民政府有关部门、有关镇人民政府书面提出的协助执法请求，应当及时办理并书面告知办理结果。
及时办理
-/
def check_c3a431782db0_16 : Rule := ⟨.time, "市、区人民政府有关部门对中山市人民政府有关部门、有关镇人民政府书面提出的协助执法请求，", "及时", "办理并书面告知办理结果"⟩
theorem rule_c3a431782db0_16 (e : Evidence) :
    review check_c3a431782db0_16 e = .complete ↔ fulfilled check_c3a431782db0_16 e :=
  complete_iff check_c3a431782db0_16 e
example : tests check_c3a431782db0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第三十八条（节选）　确定不文明行为重点治理清单应当向社会公开征求意见，
社会公开
-/
def check_a7368e6db50d_38 : Rule := ⟨.publicNotice, "确定不文明行为重点治理清单", "向社会", "公开征求意见"⟩
theorem rule_a7368e6db50d_38 (e : Evidence) :
    review check_a7368e6db50d_38 e = .complete ↔ fulfilled check_a7368e6db50d_38 e :=
  complete_iff check_a7368e6db50d_38 e
example : tests check_a7368e6db50d_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第三十九条（节选）　市精神文明建设委员会办公室应当定期对重点治理工作进行评估，
周期办理
-/
def check_a7368e6db50d_39 : Rule := ⟨.period, "市精神文明建设委员会办公室", "定期", "对重点治理工作进行评估"⟩
theorem rule_a7368e6db50d_39 (e : Evidence) :
    review check_a7368e6db50d_39 e = .complete ↔ fulfilled check_a7368e6db50d_39 e :=
  complete_iff check_a7368e6db50d_39 e
example : tests check_a7368e6db50d_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第六条（节选）　船舶进入船舶报告区，应当立即向海事机构报告。
立即办理
-/
def check_3c4dcfe661fa_6 : Rule := ⟨.time, "船舶进入船舶报告区，", "立即", "向海事机构报告"⟩
theorem rule_3c4dcfe661fa_6 (e : Evidence) :
    review check_3c4dcfe661fa_6 e = .complete ↔ fulfilled check_3c4dcfe661fa_6 e :=
  complete_iff check_3c4dcfe661fa_6 e
example : tests check_3c4dcfe661fa_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第十七条（节选）　渡口所在地的区、镇人民政府、街道办事处应当定期对渡口进行安全检查，
周期办理
-/
def check_3c4dcfe661fa_17 : Rule := ⟨.period, "渡口所在地的区、镇人民政府、街道办事处", "定期", "对渡口进行安全检查"⟩
theorem rule_3c4dcfe661fa_17 (e : Evidence) :
    review check_3c4dcfe661fa_17 e = .complete ↔ fulfilled check_3c4dcfe661fa_17 e :=
  complete_iff check_3c4dcfe661fa_17 e
example : tests check_3c4dcfe661fa_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第二十三条（节选）　航道、锚地、码头泊位、港池和调头区的水深、宽度发生变化的，或者桥梁的结构有安全问题和河（海）床的状态危及桥梁安全的，其经营人、管理人应当及时报告海事机构和航道、港口行政管理部门，
及时办理
-/
def check_3c4dcfe661fa_23 : Rule := ⟨.time, "航道、锚地、码头泊位、港池和调头区的水深、宽度发生变化的，或者桥梁的结构有安全问题和河（海）床的状态危及桥梁安全的，其经营人、管理人", "及时", "报告海事机构和航道、港口行政管理部门"⟩
theorem rule_3c4dcfe661fa_23 (e : Evidence) :
    review check_3c4dcfe661fa_23 e = .complete ↔ fulfilled check_3c4dcfe661fa_23 e :=
  complete_iff check_3c4dcfe661fa_23 e
example : tests check_3c4dcfe661fa_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第二十六条（节选）　发生险情、灾情危及人身和港口设施安全或者影响港口生产、经营秩序时，港口主管部门应当立即向市政府报告，
立即办理
-/
def check_4ad8bd349c7e_26 : Rule := ⟨.time, "发生险情、灾情危及人身和港口设施安全或者影响港口生产、经营秩序时，港口主管部门", "立即", "向市政府报告"⟩
theorem rule_4ad8bd349c7e_26 (e : Evidence) :
    review check_4ad8bd349c7e_26 e = .complete ↔ fulfilled check_4ad8bd349c7e_26 e :=
  complete_iff check_4ad8bd349c7e_26 e
example : tests check_4ad8bd349c7e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第十四条（节选）　船舶或者其代理人、货物所有人或者代理人必须按照国家规定向主管部门办理申报手续。
依指定依据办理
-/
def check_0624062ffdf0_14 : Rule := ⟨.basis, "船舶或者其代理人、货物所有人或者代理人", "按照国家规定", "向主管部门办理申报手续"⟩
theorem rule_0624062ffdf0_14 (e : Evidence) :
    review check_0624062ffdf0_14 e = .complete ↔ fulfilled check_0624062ffdf0_14 e :=
  complete_iff check_0624062ffdf0_14 e
example : tests check_0624062ffdf0_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第四十一条（节选）　船舶、码头发生污染水域事故，船舶或者船岸双方应当立即采取有效的控制、清除或者减轻污染损害的措施，
立即办理
-/
def check_0624062ffdf0_41 : Rule := ⟨.time, "船舶、码头发生污染水域事故，船舶或者船岸双方", "立即", "采取有效的控制、清除或者减轻污染损害的措施"⟩
theorem rule_0624062ffdf0_41 (e : Evidence) :
    review check_0624062ffdf0_41 e = .complete ↔ fulfilled check_0624062ffdf0_41 e :=
  complete_iff check_0624062ffdf0_41 e
example : tests check_0624062ffdf0_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
