import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文节选
第十三条（节选）　畜禽养殖专业户、畜禽散养户应当及时对畜禽粪便、污水等进行收集、贮存、清运，
及时办理
-/
def check_7f8750089561_13 : Rule := ⟨.time, "畜禽养殖专业户、畜禽散养户", "及时", "对畜禽粪便、污水等进行收集、贮存、清运"⟩
theorem rule_7f8750089561_13 (e : Evidence) :
    review check_7f8750089561_13 e = .complete ↔ fulfilled check_7f8750089561_13 e :=
  complete_iff check_7f8750089561_13 e
example : tests check_7f8750089561_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第二十条（节选）　市、县（区）精神文明建设指导委员会和市、县（区）人民政府应当按照国家、省有关规定对文明行为及文明行为促进工作进行表彰奖励。
依指定依据办理
-/
def check_7e89b130f6b0_20 : Rule := ⟨.basis, "市、县（区）精神文明建设指导委员会和市、县（区）人民政府", "按照国家、省有关规定", "对文明行为及文明行为促进工作进行表彰奖励"⟩
theorem rule_7e89b130f6b0_20 (e : Evidence) :
    review check_7e89b130f6b0_20 e = .complete ↔ fulfilled check_7e89b130f6b0_20 e :=
  complete_iff check_7e89b130f6b0_20 e
example : tests check_7e89b130f6b0_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第十四条（节选）　重点排污单位应当如实向社会公开其主要排放污染物名称、排放方式、排放浓度和总量、超标排放情况以及防治污染设施的建设和运行情况，
如实提供
-/
def check_05e1837b6982_14 : Rule := ⟨.truthful, "重点排污单位", "如实", "向社会公开其主要排放污染物名称、排放方式、排放浓度和总量、超标排放情况以及防治污染设施的建设和运行情况"⟩
theorem rule_05e1837b6982_14 (e : Evidence) :
    review check_05e1837b6982_14 e = .complete ↔ fulfilled check_05e1837b6982_14 e :=
  complete_iff check_05e1837b6982_14 e
example : tests check_05e1837b6982_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第十七条（节选）　漾弓江流域的餐饮经营者应当按照有关规定处置厨余垃圾，
依指定依据办理
-/
def check_05e1837b6982_17 : Rule := ⟨.basis, "漾弓江流域的餐饮经营者", "按照有关规定", "处置厨余垃圾"⟩
theorem rule_05e1837b6982_17 (e : Evidence) :
    review check_05e1837b6982_17 e = .complete ↔ fulfilled check_05e1837b6982_17 e :=
  complete_iff check_05e1837b6982_17 e
example : tests check_05e1837b6982_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第二十六条（节选）　市、县（区）人民政府及其有关部门应当定期调查评估漾弓江流域地下水资源状况，
周期办理
-/
def check_05e1837b6982_26 : Rule := ⟨.period, "市、县（区）人民政府及其有关部门", "定期", "调查评估漾弓江流域地下水资源状况"⟩
theorem rule_05e1837b6982_26 (e : Evidence) :
    review check_05e1837b6982_26 e = .complete ↔ fulfilled check_05e1837b6982_26 e :=
  complete_iff check_05e1837b6982_26 e
example : tests check_05e1837b6982_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
