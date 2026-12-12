import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第十三条（节选）　市、县（市）、区人民政府住房城乡建设主管部门应当会同自然资源和规划、文化广电和旅游等部门做好传统村落调查工作，
会同办理
-/
def check_f9f1e2a64f0d_13 : Rule := ⟨.joint, "市、县（市）、区人民政府住房城乡建设主管部门", "会同自然资源和规划、文化广电和旅游等部门", "做好传统村落调查工作"⟩
theorem rule_f9f1e2a64f0d_13 (e : Evidence) :
    review check_f9f1e2a64f0d_13 e = .complete ↔ fulfilled check_f9f1e2a64f0d_13 e :=
  complete_iff check_f9f1e2a64f0d_13 e
example : tests check_f9f1e2a64f0d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第二十二条（节选）　市、县（市）、区人民政府住房城乡建设主管部门应当会同自然资源和规划、文化广电和旅游等部门建立传统村落常态化监督管理机制，
会同办理
-/
def check_f9f1e2a64f0d_22 : Rule := ⟨.joint, "市、县（市）、区人民政府住房城乡建设主管部门", "会同自然资源和规划、文化广电和旅游等部门", "建立传统村落常态化监督管理机制"⟩
theorem rule_f9f1e2a64f0d_22 (e : Evidence) :
    review check_f9f1e2a64f0d_22 e = .complete ↔ fulfilled check_f9f1e2a64f0d_22 e :=
  complete_iff check_f9f1e2a64f0d_22 e
example : tests check_f9f1e2a64f0d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第十七条（节选）　日常养护责任人发现古树名木遭受损害或者出现生长异常等情形的，应当及时报告县（市）、区人民政府古树名木主管部门，
及时办理
-/
def check_14725648f1b8_17 : Rule := ⟨.time, "日常养护责任人发现古树名木遭受损害或者出现生长异常等情形的，", "及时", "报告县（市）、区人民政府古树名木主管部门"⟩
theorem rule_14725648f1b8_17 (e : Evidence) :
    review check_14725648f1b8_17 e = .complete ↔ fulfilled check_14725648f1b8_17 e :=
  complete_iff check_14725648f1b8_17 e
example : tests check_14725648f1b8_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第二十五条（节选）　生态环境主管部门应当会同交通运输、住房城乡建设、农业农村、水利等有关部门对非道路移动机械的大气污染物排放状况等进行现场监督检查，
会同办理
-/
def check_6706978b09b5_25 : Rule := ⟨.joint, "生态环境主管部门", "会同交通运输、住房城乡建设、农业农村、水利等有关部门", "对非道路移动机械的大气污染物排放状况等进行现场监督检查"⟩
theorem rule_6706978b09b5_25 (e : Evidence) :
    review check_6706978b09b5_25 e = .complete ↔ fulfilled check_6706978b09b5_25 e :=
  complete_iff check_6706978b09b5_25 e
example : tests check_6706978b09b5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第十五条（节选）　市人民政府自然资源主管部门应当会同有关部门开展山体资源本底调查，
会同办理
-/
def check_1f33dbecf7bf_15 : Rule := ⟨.joint, "市人民政府自然资源主管部门", "会同有关部门", "开展山体资源本底调查"⟩
theorem rule_1f33dbecf7bf_15 (e : Evidence) :
    review check_1f33dbecf7bf_15 e = .complete ↔ fulfilled check_1f33dbecf7bf_15 e :=
  complete_iff check_1f33dbecf7bf_15 e
example : tests check_1f33dbecf7bf_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第三十五条（节选）　受理投诉、举报的有关部门应当向社会公开不文明行为举报投诉方式、受理程序和办结时限，
社会公开
-/
def check_dfe6c882ef56_35 : Rule := ⟨.publicNotice, "受理投诉、举报的有关部门", "向社会", "公开不文明行为举报投诉方式、受理程序和办结时限"⟩
theorem rule_dfe6c882ef56_35 (e : Evidence) :
    review check_dfe6c882ef56_35 e = .complete ↔ fulfilled check_dfe6c882ef56_35 e :=
  complete_iff check_dfe6c882ef56_35 e
example : tests check_dfe6c882ef56_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第二十条（节选）　小秦岭保护区管理机构接到报告，应当立即采取灭火措施，
立即办理
-/
def check_c3e40b26f7a9_20 : Rule := ⟨.time, "小秦岭保护区管理机构接到报告，", "立即", "采取灭火措施"⟩
theorem rule_c3e40b26f7a9_20 (e : Evidence) :
    review check_c3e40b26f7a9_20 e = .complete ↔ fulfilled check_c3e40b26f7a9_20 e :=
  complete_iff check_c3e40b26f7a9_20 e
example : tests check_c3e40b26f7a9_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
