import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《邵阳市农村集中式饮用水安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca
原文节选
第六条（节选）　农村集中式饮用水供水单位应当依法办理取水许可证和卫生许可证，建立健全相关管理制度，加强工程设施管理及运行管护。
并列三项任务
-/
def check_8f59b241da07_6 : Rule := ⟨"农村集中式饮用水供水单位", "依法办理取水许可证和卫生许可证", "建立健全相关管理制度", ["加强工程设施管理及运行管护"]⟩
theorem rule_8f59b241da07_6 (x : Record) :
    review check_8f59b241da07_6 x = .missing ↔ gap check_8f59b241da07_6 x :=
  missing_iff check_8f59b241da07_6 x
example : tests check_8f59b241da07_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第八条（节选）　市、县（市、区）人民政府应当统筹利用各类培训资源，加强地方特色食品制作技艺、经营管理、市场营销、餐饮服务、物流配送、电子商务等方面人才培训。
并列两项任务
-/
def check_94c339873187_8 : Rule := ⟨"市、县（市、区）人民政府", "统筹利用各类培训资源", "加强地方特色食品制作技艺、经营管理、市场营销、餐饮服务、物流配送、电子商务等方面人才培训", []⟩
theorem rule_94c339873187_8 (x : Record) :
    review check_94c339873187_8 x = .missing ↔ gap check_94c339873187_8 x :=
  missing_iff check_94c339873187_8 x
example : tests check_94c339873187_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第十四条（节选）　市、县（市、区）人民政府应当推进地方特色食品行业与文旅行业融合交流，支持和引导生产经营者利用地方特色食品生产基地开发工业旅游、生态园、休闲农庄等旅游项目。
并列两项任务
-/
def check_94c339873187_14 : Rule := ⟨"市、县（市、区）人民政府", "推进地方特色食品行业与文旅行业融合交流", "支持和引导生产经营者利用地方特色食品生产基地开发工业旅游、生态园、休闲农庄等旅游项目", []⟩
theorem rule_94c339873187_14 (x : Record) :
    review check_94c339873187_14 x = .missing ↔ gap check_94c339873187_14 x :=
  missing_iff check_94c339873187_14 x
example : tests check_94c339873187_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第十五条（节选）　市、县（市、区）人民政府应当执行国家和省有关财税、金融等政策措施，促进地方特色食品产业可持续发展。
并列两项任务
-/
def check_94c339873187_15 : Rule := ⟨"市、县（市、区）人民政府", "执行国家和省有关财税、金融等政策措施", "促进地方特色食品产业可持续发展", []⟩
theorem rule_94c339873187_15 (x : Record) :
    review check_94c339873187_15 x = .missing ↔ gap check_94c339873187_15 x :=
  missing_iff check_94c339873187_15 x
example : tests check_94c339873187_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强大气颗粒物污染防治有关法律法规的宣传教育，普及大气颗粒物污染防治知识，提高公众的环境保护意识和法治观念。
并列三项任务
-/
def check_a75f9036b285_6 : Rule := ⟨"市、县（市、区）人民政府", "加强大气颗粒物污染防治有关法律法规的宣传教育", "普及大气颗粒物污染防治知识", ["提高公众的环境保护意识和法治观念"]⟩
theorem rule_a75f9036b285_6 (x : Record) :
    review check_a75f9036b285_6 x = .missing ↔ gap check_a75f9036b285_6 x :=
  missing_iff check_a75f9036b285_6 x
example : tests check_a75f9036b285_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邵阳市崀山脐橙产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193249a62c238fe
原文节选
第七条（节选）　市、新宁县人民政府市场监督管理部门应当加强对注册商标、专利等知识产权的保护，依法查处以假充真、以次充好、伪造产地等违法行为，维护崀山脐橙市场秩序，保护消费者和生产经营者的合法权益。
并列四项任务
-/
def check_225c2b875bbf_7 : Rule := ⟨"市、新宁县人民政府市场监督管理部门", "加强对注册商标、专利等知识产权的保护", "依法查处以假充真、以次充好、伪造产地等违法行为", ["维护崀山脐橙市场秩序", "保护消费者和生产经营者的合法权益"]⟩
theorem rule_225c2b875bbf_7 (x : Record) :
    review check_225c2b875bbf_7 x = .missing ↔ gap check_225c2b875bbf_7 x :=
  missing_iff check_225c2b875bbf_7 x
example : tests check_225c2b875bbf_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邵阳市崀山脐橙产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193249a62c238fe
原文节选
第九条（节选）　市、新宁县人民政府应当加强崀山脐橙产业科研创新工作，推动产学研协同发展。
并列两项任务
-/
def check_225c2b875bbf_9 : Rule := ⟨"市、新宁县人民政府", "加强崀山脐橙产业科研创新工作", "推动产学研协同发展", []⟩
theorem rule_225c2b875bbf_9 (x : Record) :
    review check_225c2b875bbf_9 x = .missing ↔ gap check_225c2b875bbf_9 x :=
  missing_iff check_225c2b875bbf_9 x
example : tests check_225c2b875bbf_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当组织、引导、支持企业事业单位、社会组织、志愿者等社会力量，参与资江流域生态环境保护和修复、资源合理利用、促进绿色发展等活动。
并列两项任务
-/
def check_35b2af2797c6_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "组织、引导、支持企业事业单位、社会组织、志愿者等社会力量", "参与资江流域生态环境保护和修复、资源合理利用、促进绿色发展等活动", []⟩
theorem rule_35b2af2797c6_8 (x : Record) :
    review check_35b2af2797c6_8 x = .missing ↔ gap check_35b2af2797c6_8 x :=
  missing_iff check_35b2af2797c6_8 x
example : tests check_35b2af2797c6_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第十三条（节选）　市、县（市、区）人民政府应当统筹规划建设城镇污水集中处理设施及其配套管网，提高城镇污水的收集率和处理率，推进雨污分流建设和改造。
并列三项任务
-/
def check_35b2af2797c6_13 : Rule := ⟨"市、县（市、区）人民政府", "统筹规划建设城镇污水集中处理设施及其配套管网", "提高城镇污水的收集率和处理率", ["推进雨污分流建设和改造"]⟩
theorem rule_35b2af2797c6_13 (x : Record) :
    review check_35b2af2797c6_13 x = .missing ↔ gap check_35b2af2797c6_13 x :=
  missing_iff check_35b2af2797c6_13 x
example : tests check_35b2af2797c6_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第二十九条（节选）　市、县（市）人民政府农业农村主管部门会同有关部门应当加强资江流域禁渔执法工作，依法查处电鱼、毒鱼、炸鱼等破坏渔业资源和生态环境的捕捞行为。
并列两项任务
-/
def check_35b2af2797c6_29 : Rule := ⟨"市、县（市）人民政府农业农村主管部门会同有关部门", "加强资江流域禁渔执法工作", "依法查处电鱼、毒鱼、炸鱼等破坏渔业资源和生态环境的捕捞行为", []⟩
theorem rule_35b2af2797c6_29 (x : Record) :
    review check_35b2af2797c6_29 x = .missing ↔ gap check_35b2af2797c6_29 x :=
  missing_iff check_35b2af2797c6_29 x
example : tests check_35b2af2797c6_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当支持、引导绿色低碳技术研发推广，发展绿色低碳经济。
并列两项任务
-/
def check_35b2af2797c6_32 : Rule := ⟨"市、县（市、区）人民政府", "支持、引导绿色低碳技术研发推广", "发展绿色低碳经济", []⟩
theorem rule_35b2af2797c6_32 (x : Record) :
    review check_35b2af2797c6_32 x = .missing ↔ gap check_35b2af2797c6_32 x :=
  missing_iff check_35b2af2797c6_32 x
example : tests check_35b2af2797c6_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
