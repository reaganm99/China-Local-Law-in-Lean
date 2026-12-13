import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第四十七条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_3dc8d3147aba_47 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_3dc8d3147aba_47 (e : Evidence) :
    review check_3dc8d3147aba_47 e = branch check_3dc8d3147aba_47 ↔ matched check_3dc8d3147aba_47 e :=
  branch_iff check_3dc8d3147aba_47 e
example : tests check_3dc8d3147aba_47 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_74a9f6ad62ef_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_74a9f6ad62ef_2 (e : Evidence) :
    review check_74a9f6ad62ef_2 e = branch check_74a9f6ad62ef_2 ↔ matched check_74a9f6ad62ef_2 e :=
  branch_iff check_74a9f6ad62ef_2 e
example : tests check_74a9f6ad62ef_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第三条（节选）　凡有益于经济建设、社会发展和科技进步的技术、技术信息均可以交易，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_4bb0702fabce_3 : Rule :=
  ⟨"凡有益于经济建设、社会发展和科技进步的技术、技术信息均可以交易，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_4bb0702fabce_3 (e : Evidence) :
    review check_4bb0702fabce_3 e = branch check_4bb0702fabce_3 ↔ matched check_4bb0702fabce_3 e :=
  branch_iff check_4bb0702fabce_3 e
example : tests check_4bb0702fabce_3 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第九条（节选）　以政府财政投入为主的科技计划项目应当招标，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_4bb0702fabce_9 : Rule :=
  ⟨"以政府财政投入为主的科技计划项目应当招标，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_4bb0702fabce_9 (e : Evidence) :
    review check_4bb0702fabce_9 e = branch check_4bb0702fabce_9 ↔ matched check_4bb0702fabce_9 e :=
  branch_iff check_4bb0702fabce_9 e
example : tests check_4bb0702fabce_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第二十八条（节选）　以技术成果作价出资的，其作价金额可以由交易双方协商约定，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_4bb0702fabce_28 : Rule :=
  ⟨"以技术成果作价出资的，其作价金额可以由交易双方协商约定，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_4bb0702fabce_28 (e : Evidence) :
    review check_4bb0702fabce_28 e = branch check_4bb0702fabce_28 ↔ matched check_4bb0702fabce_28 e :=
  branch_iff check_4bb0702fabce_28 e
example : tests check_4bb0702fabce_28 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第四十六条（节选）　本市行政区域内民营企业以外的其他民营市场主体的促进工作，参照本条例执行，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_afde33c0db01_46 : Rule :=
  ⟨"本市行政区域内民营企业以外的其他民营市场主体的促进工作，参照本条例执行，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_afde33c0db01_46 (e : Evidence) :
    review check_afde33c0db01_46 e = branch check_afde33c0db01_46 ↔ matched check_afde33c0db01_46 e :=
  branch_iff check_afde33c0db01_46 e
example : tests check_afde33c0db01_46 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
