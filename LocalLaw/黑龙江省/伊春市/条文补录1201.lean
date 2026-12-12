import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第二十六条（节选）　市人民政府法制工作机构应当及时掌握市人民政府各部门落实立法计划的情况，
及时办理
-/
def check_b49fe23c210b_26 : Rule := ⟨.time, "市人民政府法制工作机构", "及时", "掌握市人民政府各部门落实立法计划的情况"⟩
theorem rule_b49fe23c210b_26 (e : Evidence) :
    review check_b49fe23c210b_26 e = .complete ↔ fulfilled check_b49fe23c210b_26 e :=
  complete_iff check_b49fe23c210b_26 e
example : tests check_b49fe23c210b_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第四十五条（节选）　市、县（市）和乡、镇人民政府应当每年向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，
逐年办理
-/
def check_e661935c6fa3_45 : Rule := ⟨.period, "市、县（市）和乡、镇人民政府", "每年", "向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况"⟩
theorem rule_e661935c6fa3_45 (e : Evidence) :
    review check_e661935c6fa3_45 e = .complete ↔ fulfilled check_e661935c6fa3_45 e :=
  complete_iff check_e661935c6fa3_45 e
example : tests check_e661935c6fa3_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第四十六条（节选）　下级城乡规划主管部门应当每年向上一级城乡规划主管部门报告城乡规划行政许可核发和变更情况。
逐年办理
-/
def check_e661935c6fa3_46 : Rule := ⟨.period, "下级城乡规划主管部门", "每年", "向上一级城乡规划主管部门报告城乡规划行政许可核发和变更情况"⟩
theorem rule_e661935c6fa3_46 (e : Evidence) :
    review check_e661935c6fa3_46 e = .complete ↔ fulfilled check_e661935c6fa3_46 e :=
  complete_iff check_e661935c6fa3_46 e
example : tests check_e661935c6fa3_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第九条（节选）　接到举报的部门应当及时处理并对举报人的相关信息予以保密，
及时办理
-/
def check_104cfee60a20_9 : Rule := ⟨.time, "接到举报的部门", "及时", "处理并对举报人的相关信息予以保密"⟩
theorem rule_104cfee60a20_9 (e : Evidence) :
    review check_104cfee60a20_9 e = .complete ↔ fulfilled check_104cfee60a20_9 e :=
  complete_iff check_104cfee60a20_9 e
example : tests check_104cfee60a20_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第十四条（节选）　集中堆放场内的废弃食用菌包应当及时转运、处置。
及时办理
-/
def check_104cfee60a20_14 : Rule := ⟨.time, "集中堆放场内的废弃食用菌包", "及时", "转运、处置"⟩
theorem rule_104cfee60a20_14 (e : Evidence) :
    review check_104cfee60a20_14 e = .complete ↔ fulfilled check_104cfee60a20_14 e :=
  complete_iff check_104cfee60a20_14 e
example : tests check_104cfee60a20_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第十八条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_104cfee60a20_18 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_104cfee60a20_18 (e : Evidence) :
    review check_104cfee60a20_18 e = .complete ↔ fulfilled check_104cfee60a20_18 e :=
  complete_iff check_104cfee60a20_18 e
example : tests check_104cfee60a20_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《伊春市红松保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
原文节选
第十五条（节选）　红松保护行政主管部门和森林经营单位应当定期监测辖区内红松资源消长变化情况，
周期办理
-/
def check_5c992a948841_15 : Rule := ⟨.period, "红松保护行政主管部门和森林经营单位", "定期", "监测辖区内红松资源消长变化情况"⟩
theorem rule_5c992a948841_15 (e : Evidence) :
    review check_5c992a948841_15 e = .complete ↔ fulfilled check_5c992a948841_15 e :=
  complete_iff check_5c992a948841_15 e
example : tests check_5c992a948841_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
