import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第十一条（节选）　市、县、乡级人民政府及应急管理、消防救援机构等有关部门和单位应当加强住宅小区消防安全宣传教育，提高业主、物业使用人及其家庭成员的消防安全意识。
并列两项任务
-/
def check_7ea45063f623_11 : Rule := ⟨"市、县、乡级人民政府及应急管理、消防救援机构等有关部门和单位", "加强住宅小区消防安全宣传教育", "提高业主、物业使用人及其家庭成员的消防安全意识", []⟩
theorem rule_7ea45063f623_11 (x : Record) :
    review check_7ea45063f623_11 x = .missing ↔ gap check_7ea45063f623_11 x :=
  missing_iff check_7ea45063f623_11 x
example : tests check_7ea45063f623_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第十四条（节选）　市、县级人民政府应当完善相关制度措施，推进落实住宅小区建筑保温材料全链条安全监管。
并列两项任务
-/
def check_7ea45063f623_14 : Rule := ⟨"市、县级人民政府", "完善相关制度措施", "推进落实住宅小区建筑保温材料全链条安全监管", []⟩
theorem rule_7ea45063f623_14 (x : Record) :
    review check_7ea45063f623_14 x = .missing ↔ gap check_7ea45063f623_14 x :=
  missing_iff check_7ea45063f623_14 x
example : tests check_7ea45063f623_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第七条（节选）　市、县级人民政府古树名木主管部门应当加强古树名木保护管理科学研究，推广应用先进养护技术，提高保护管理科技水平。
并列三项任务
-/
def check_5a1d8e80f35b_7 : Rule := ⟨"市、县级人民政府古树名木主管部门", "加强古树名木保护管理科学研究", "推广应用先进养护技术", ["提高保护管理科技水平"]⟩
theorem rule_5a1d8e80f35b_7 (x : Record) :
    review check_5a1d8e80f35b_7 x = .missing ↔ gap check_5a1d8e80f35b_7 x :=
  missing_iff check_5a1d8e80f35b_7 x
example : tests check_5a1d8e80f35b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第十三条（节选）　市、县级人民政府、乡镇人民政府（街道办事处）、村（居）民委员会应当建立生活垃圾清扫制度，明确清扫区域、标准要求、作业规范。
并列两项任务
-/
def check_46c7c08395e7_13 : Rule := ⟨"市、县级人民政府、乡镇人民政府（街道办事处）、村（居）民委员会", "建立生活垃圾清扫制度", "明确清扫区域、标准要求、作业规范", []⟩
theorem rule_46c7c08395e7_13 (x : Record) :
    review check_46c7c08395e7_13 x = .missing ↔ gap check_46c7c08395e7_13 x :=
  missing_iff check_46c7c08395e7_13 x
example : tests check_46c7c08395e7_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第八条（节选）　市、县级人民政府应当鼓励和支持大气污染防治科技研究，推广先进、适用的大气污染防治技术和装备，普及相关科学知识和法律、法规，提高全社会大气环境保护意识。
并列四项任务
-/
def check_f05aa59b9a07_8 : Rule := ⟨"市、县级人民政府", "鼓励和支持大气污染防治科技研究", "推广先进、适用的大气污染防治技术和装备", ["普及相关科学知识和法律、法规", "提高全社会大气环境保护意识"]⟩
theorem rule_f05aa59b9a07_8 (x : Record) :
    review check_f05aa59b9a07_8 x = .missing ↔ gap check_f05aa59b9a07_8 x :=
  missing_iff check_f05aa59b9a07_8 x
example : tests check_f05aa59b9a07_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第二十条（节选）　市、县级人民政府应当加强对本行政区域快递包装治理工作的统筹指导，推进快递业绿色低碳可持续发展。
并列两项任务
-/
def check_34e1cbc683f0_20 : Rule := ⟨"市、县级人民政府", "加强对本行政区域快递包装治理工作的统筹指导", "推进快递业绿色低碳可持续发展", []⟩
theorem rule_34e1cbc683f0_20 (x : Record) :
    review check_34e1cbc683f0_20 x = .missing ↔ gap check_34e1cbc683f0_20 x :=
  missing_iff check_34e1cbc683f0_20 x
example : tests check_34e1cbc683f0_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第四十八条（节选）　市、县级政务服务管理部门应当建立健全政务服务中心管理制度，定期开展业务培训，提高政务服务质量，规范政务服务行为，维护政务服务秩序。
并列五项任务
-/
def check_f181d0377f91_48 : Rule := ⟨"市、县级政务服务管理部门", "建立健全政务服务中心管理制度", "定期开展业务培训", ["提高政务服务质量", "规范政务服务行为", "维护政务服务秩序"]⟩
theorem rule_f181d0377f91_48 (x : Record) :
    review check_f181d0377f91_48 x = .missing ↔ gap check_f181d0377f91_48 x :=
  missing_iff check_f181d0377f91_48 x
example : tests check_f181d0377f91_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第二十一条（节选）　市、县级人民政府和有关部门、单位应当加强公共图书馆、公共阅报栏、体育场馆和群众文艺、健身活动场所等公共文化体育设施建设，建立健全管理服务制度，提供便捷服务，推动全民阅读、全民健身文明习惯的养成。
并列四项任务
-/
def check_21bfd8a7fbb4_21 : Rule := ⟨"市、县级人民政府和有关部门、单位", "加强公共图书馆、公共阅报栏、体育场馆和群众文艺、健身活动场所等公共文化体育设施建设", "建立健全管理服务制度", ["提供便捷服务", "推动全民阅读、全民健身文明习惯的养成"]⟩
theorem rule_21bfd8a7fbb4_21 (x : Record) :
    review check_21bfd8a7fbb4_21 x = .missing ↔ gap check_21bfd8a7fbb4_21 x :=
  missing_iff check_21bfd8a7fbb4_21 x
example : tests check_21bfd8a7fbb4_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第八条（节选）　市、县级人民政府应当配合国家和省的有关部门做好跨区域数据共享和信用评价结果互认等工作，积极参与京津冀社会信用一体化建设，开展区域合作交流，推动形成相对统一的区域信用制度框架体系。
并列四项任务
-/
def check_14e16e130e0d_8 : Rule := ⟨"市、县级人民政府", "配合国家和省的有关部门做好跨区域数据共享和信用评价结果互认等工作", "积极参与京津冀社会信用一体化建设", ["开展区域合作交流", "推动形成相对统一的区域信用制度框架体系"]⟩
theorem rule_14e16e130e0d_8 (x : Record) :
    review check_14e16e130e0d_8 x = .missing ↔ gap check_14e16e130e0d_8 x :=
  missing_iff check_14e16e130e0d_8 x
example : tests check_14e16e130e0d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第四十二条（节选）　市、县级人民政府应当制定信用服务行业发展政策，推动信用业态和信用产品创新，扶持、培育和吸引有实力的信用服务机构，发展信用经济。
并列四项任务
-/
def check_14e16e130e0d_42 : Rule := ⟨"市、县级人民政府", "制定信用服务行业发展政策", "推动信用业态和信用产品创新", ["扶持、培育和吸引有实力的信用服务机构", "发展信用经济"]⟩
theorem rule_14e16e130e0d_42 (x : Record) :
    review check_14e16e130e0d_42 x = .missing ↔ gap check_14e16e130e0d_42 x :=
  missing_iff check_14e16e130e0d_42 x
example : tests check_14e16e130e0d_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第四十四条（节选）　市、县级人民政府应当建立健全信用服务监管制度，明确监管职责，完善信用服务机构准入和退出机制，推动形成依法经营、有市场公信力的信用服务机构体系。
并列四项任务
-/
def check_14e16e130e0d_44 : Rule := ⟨"市、县级人民政府", "建立健全信用服务监管制度", "明确监管职责", ["完善信用服务机构准入和退出机制", "推动形成依法经营、有市场公信力的信用服务机构体系"]⟩
theorem rule_14e16e130e0d_44 (x : Record) :
    review check_14e16e130e0d_44 x = .missing ↔ gap check_14e16e130e0d_44 x :=
  missing_iff check_14e16e130e0d_44 x
example : tests check_14e16e130e0d_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
