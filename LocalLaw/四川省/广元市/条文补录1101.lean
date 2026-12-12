import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第十二条（节选）　金融机构应当创新金融产品，规范金融服务收费，优化提升金融服务质效。
并列三项任务
-/
def check_d8e580e6f49d_12 : Rule := ⟨"金融机构", "创新金融产品", "规范金融服务收费", ["优化提升金融服务质效"]⟩
theorem rule_d8e580e6f49d_12 (x : Record) :
    review check_d8e580e6f49d_12 x = .missing ↔ gap check_d8e580e6f49d_12 x :=
  missing_iff check_d8e580e6f49d_12 x
example : tests check_d8e580e6f49d_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第十三条（节选）　市、县（区）人民政府及其有关部门应当落实就业创业扶持政策，强化创业要素保障。
并列两项任务
-/
def check_d8e580e6f49d_13 : Rule := ⟨"市、县（区）人民政府及其有关部门", "落实就业创业扶持政策", "强化创业要素保障", []⟩
theorem rule_d8e580e6f49d_13 (x : Record) :
    review check_d8e580e6f49d_13 x = .missing ↔ gap check_d8e580e6f49d_13 x :=
  missing_iff check_d8e580e6f49d_13 x
example : tests check_d8e580e6f49d_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第十七条（节选）　政府采购监督管理部门应当加强政府采购活动全过程监督，强化预算约束和综合行政执法力度。
并列两项任务
-/
def check_d8e580e6f49d_17 : Rule := ⟨"政府采购监督管理部门", "加强政府采购活动全过程监督", "强化预算约束和综合行政执法力度", []⟩
theorem rule_d8e580e6f49d_17 (x : Record) :
    review check_d8e580e6f49d_17 x = .missing ↔ gap check_d8e580e6f49d_17 x :=
  missing_iff check_d8e580e6f49d_17 x
example : tests check_d8e580e6f49d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第三十二条（节选）　金融机构应当优化外汇服务，促进跨境贸易便利化。
并列两项任务
-/
def check_d8e580e6f49d_32 : Rule := ⟨"金融机构", "优化外汇服务", "促进跨境贸易便利化", []⟩
theorem rule_d8e580e6f49d_32 (x : Record) :
    review check_d8e580e6f49d_32 x = .missing ↔ gap check_d8e580e6f49d_32 x :=
  missing_iff check_d8e580e6f49d_32 x
example : tests check_d8e580e6f49d_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第六条（节选）　市、县（区）人民政府应当建立剑门蜀道保护协调机制，统筹做好剑门蜀道保护工作的综合协调、组织推进、督促检查。
并列两项任务
-/
def check_d683bfa29475_6 : Rule := ⟨"市、县（区）人民政府", "建立剑门蜀道保护协调机制", "统筹做好剑门蜀道保护工作的综合协调、组织推进、督促检查", []⟩
theorem rule_d683bfa29475_6 (x : Record) :
    review check_d683bfa29475_6 x = .missing ↔ gap check_d683bfa29475_6 x :=
  missing_iff check_d683bfa29475_6 x
example : tests check_d683bfa29475_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第三十七条（节选）　市、县（区）人民政府应当加快建立分类投放、分类收集、分类运输、分类处理的生活垃圾分类处理系统，构建机制、落实责任、完善奖惩、全面覆盖。
并列两项任务
-/
def check_76ff025e8a28_37 : Rule := ⟨"市、县（区）人民政府", "加快建立分类投放、分类收集、分类运输、分类处理的生活垃圾分类处理系统", "构建机制、落实责任、完善奖惩、全面覆盖", []⟩
theorem rule_76ff025e8a28_37 (x : Record) :
    review check_76ff025e8a28_37 x = .missing ↔ gap check_76ff025e8a28_37 x :=
  missing_iff check_76ff025e8a28_37 x
example : tests check_76ff025e8a28_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第三十九条（节选）　市场监管部门应当监督餐厨垃圾产生单位与有资质的餐厨垃圾回收企业签订协议，建立台账；
并列两项任务
-/
def check_76ff025e8a28_39 : Rule := ⟨"市场监管部门", "监督餐厨垃圾产生单位与有资质的餐厨垃圾回收企业签订协议", "建立台账", []⟩
theorem rule_76ff025e8a28_39 (x : Record) :
    review check_76ff025e8a28_39 x = .missing ↔ gap check_76ff025e8a28_39 x :=
  missing_iff check_76ff025e8a28_39 x
example : tests check_76ff025e8a28_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第四十四条（节选）　市、县（区）人民政府应当加大对生活垃圾分类意义的宣传，普及生活垃圾分类知识，引导广大市民自觉参与生活垃圾分类工作。
并列三项任务
-/
def check_76ff025e8a28_44 : Rule := ⟨"市、县（区）人民政府", "加大对生活垃圾分类意义的宣传", "普及生活垃圾分类知识", ["引导广大市民自觉参与生活垃圾分类工作"]⟩
theorem rule_76ff025e8a28_44 (x : Record) :
    review check_76ff025e8a28_44 x = .missing ↔ gap check_76ff025e8a28_44 x :=
  missing_iff check_76ff025e8a28_44 x
example : tests check_76ff025e8a28_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第二十三条（节选）　市、县（区）精神文明建设指导机构及其办事机构应当制定精神文明建设规划，建立文明行为促进工作责任落实机制，指导部门单位、教育机构、行业协会、基层组织积极参与文明行为促进工作。
并列三项任务
-/
def check_b4f5e94db980_23 : Rule := ⟨"市、县（区）精神文明建设指导机构及其办事机构", "制定精神文明建设规划", "建立文明行为促进工作责任落实机制", ["指导部门单位、教育机构、行业协会、基层组织积极参与文明行为促进工作"]⟩
theorem rule_b4f5e94db980_23 (x : Record) :
    review check_b4f5e94db980_23 x = .missing ↔ gap check_b4f5e94db980_23 x :=
  missing_iff check_b4f5e94db980_23 x
example : tests check_b4f5e94db980_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第二十三条（节选）　市、县（区）人民政府应当建立完善海绵城市规划建设的统筹协调推进机制和考核机制，定期开展评估和考核。
并列两项任务
-/
def check_f0810309e45a_23 : Rule := ⟨"市、县（区）人民政府", "建立完善海绵城市规划建设的统筹协调推进机制和考核机制", "定期开展评估和考核", []⟩
theorem rule_f0810309e45a_23 (x : Record) :
    review check_f0810309e45a_23 x = .missing ↔ gap check_f0810309e45a_23 x :=
  missing_iff check_f0810309e45a_23 x
example : tests check_f0810309e45a_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第二十六条（节选）　市、县（区）人民政府住房城乡建设主管部门应当加强海绵城市设施监测管控，提升信息化管理水平。
并列两项任务
-/
def check_f0810309e45a_26 : Rule := ⟨"市、县（区）人民政府住房城乡建设主管部门", "加强海绵城市设施监测管控", "提升信息化管理水平", []⟩
theorem rule_f0810309e45a_26 (x : Record) :
    review check_f0810309e45a_26 x = .missing ↔ gap check_f0810309e45a_26 x :=
  missing_iff check_f0810309e45a_26 x
example : tests check_f0810309e45a_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第九条（节选）　市、县区人民政府应当建立饮用水水源信息公开制度，完善公众参与渠道，构建公众监督举报平台。
并列三项任务
-/
def check_8c227f46cd81_9 : Rule := ⟨"市、县区人民政府", "建立饮用水水源信息公开制度", "完善公众参与渠道", ["构建公众监督举报平台"]⟩
theorem rule_8c227f46cd81_9 (x : Record) :
    review check_8c227f46cd81_9 x = .missing ↔ gap check_8c227f46cd81_9 x :=
  missing_iff check_8c227f46cd81_9 x
example : tests check_8c227f46cd81_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
