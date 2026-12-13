import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第四十四条（节选）　自贸试验区应当全面推进工程建设项目审批制度改革，探索投资项目先建后验管理新模式。
工作措施与目标分列核对
-/
def check_655c23a0381a_44 : Rule :=
  ⟨"自贸试验区应当全面", ["推进"], "工程建设项目审批制度改革，探索投资项目先建后验管理新模式"⟩
theorem rule_655c23a0381a_44 (e : Evidence) (f : String → Fact) :
    ((review check_655c23a0381a_44 e).1 = .recorded ↔
      check_655c23a0381a_44.verbs ≠ [] ∧ e.scope check_655c23a0381a_44.context = .yes ∧
      e.sameSubject check_655c23a0381a_44.subject = .yes ∧
      ∀ v ∈ check_655c23a0381a_44.verbs, e.measure v check_655c23a0381a_44.subject = .yes) ∧
    review check_655c23a0381a_44 {e with outcome := f} = ((review check_655c23a0381a_44 e).1, f check_655c23a0381a_44.subject) :=
  ⟨recorded_iff check_655c23a0381a_44 e, outcome_independent check_655c23a0381a_44 e f⟩
example : tests check_655c23a0381a_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第五十七条（节选）　自贸试验区实行更加开放的人才培养和引进政策，建立便利的境外学历、学位、执业资格、资质、技能等级认定机制。
工作措施与目标分列核对
-/
def check_655c23a0381a_57 : Rule :=
  ⟨"自贸试验区", ["实行"], "更加开放的人才培养和引进政策，建立便利的境外学历、学位、执业资格、资质、技能等级认定机制"⟩
theorem rule_655c23a0381a_57 (e : Evidence) (f : String → Fact) :
    ((review check_655c23a0381a_57 e).1 = .recorded ↔
      check_655c23a0381a_57.verbs ≠ [] ∧ e.scope check_655c23a0381a_57.context = .yes ∧
      e.sameSubject check_655c23a0381a_57.subject = .yes ∧
      ∀ v ∈ check_655c23a0381a_57.verbs, e.measure v check_655c23a0381a_57.subject = .yes) ∧
    review check_655c23a0381a_57 {e with outcome := f} = ((review check_655c23a0381a_57 e).1, f check_655c23a0381a_57.subject) :=
  ⟨recorded_iff check_655c23a0381a_57 e, outcome_independent check_655c23a0381a_57 e f⟩
example : tests check_655c23a0381a_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第五条（节选）　省人民政府工业和信息化部门和设区的市、县（市、区）人民政府明确的中小企业促进工作综合管理部门（以下统称中小企业促进工作综合管理部门）组织实施促进中小企业发展的政策措施，对中小企业促进工作进行综合协调、服务指导和监督检查。
工作措施与目标分列核对
-/
def check_8d41e432a84e_5 : Rule :=
  ⟨"省人民政府工业和信息化部门和设区的市、县（市、区）人民政府明确的中小企业", ["促进"], "工作综合管理部门（以下统称中小企业促进工作综合管理部门）组织实施促进中小企业发展的政策措施，对中小企业促进工作进行综合协调、服务指导和监督检查"⟩
theorem rule_8d41e432a84e_5 (e : Evidence) (f : String → Fact) :
    ((review check_8d41e432a84e_5 e).1 = .recorded ↔
      check_8d41e432a84e_5.verbs ≠ [] ∧ e.scope check_8d41e432a84e_5.context = .yes ∧
      e.sameSubject check_8d41e432a84e_5.subject = .yes ∧
      ∀ v ∈ check_8d41e432a84e_5.verbs, e.measure v check_8d41e432a84e_5.subject = .yes) ∧
    review check_8d41e432a84e_5 {e with outcome := f} = ((review check_8d41e432a84e_5 e).1, f check_8d41e432a84e_5.subject) :=
  ⟨recorded_iff check_8d41e432a84e_5 e, outcome_independent check_8d41e432a84e_5 e f⟩
example : tests check_8d41e432a84e_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第三十七条（节选）　省人大常委会建立代表建议、批评和意见办理通报制度，对办理工作进度慢、办理成效不明显、重答复轻办理的承办单位及时督促提醒，情节严重者在一定范围内进行通报。
工作措施与目标分列核对
-/
def check_4a7ff8c618e2_37 : Rule :=
  ⟨"省人大常委会", ["建立"], "代表建议、批评和意见办理通报制度，对办理工作进度慢、办理成效不明显、重答复轻办理的承办单位及时督促提醒，情节严重者在一定范围内进行通报"⟩
theorem rule_4a7ff8c618e2_37 (e : Evidence) (f : String → Fact) :
    ((review check_4a7ff8c618e2_37 e).1 = .recorded ↔
      check_4a7ff8c618e2_37.verbs ≠ [] ∧ e.scope check_4a7ff8c618e2_37.context = .yes ∧
      e.sameSubject check_4a7ff8c618e2_37.subject = .yes ∧
      ∀ v ∈ check_4a7ff8c618e2_37.verbs, e.measure v check_4a7ff8c618e2_37.subject = .yes) ∧
    review check_4a7ff8c618e2_37 {e with outcome := f} = ((review check_4a7ff8c618e2_37 e).1, f check_4a7ff8c618e2_37.subject) :=
  ⟨recorded_iff check_4a7ff8c618e2_37 e, outcome_independent check_4a7ff8c618e2_37 e f⟩
example : tests check_4a7ff8c618e2_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第三十八条（节选）　省人大常委会定期组织开展评选表彰活动，评选确定优秀代表建议、批评和意见以及先进承办单位，进行通报表彰。
工作措施与目标分列核对
-/
def check_4a7ff8c618e2_38 : Rule :=
  ⟨"省人大常委会定期", ["组织"], "开展评选表彰活动，评选确定优秀代表建议、批评和意见以及先进承办单位，进行通报表彰"⟩
theorem rule_4a7ff8c618e2_38 (e : Evidence) (f : String → Fact) :
    ((review check_4a7ff8c618e2_38 e).1 = .recorded ↔
      check_4a7ff8c618e2_38.verbs ≠ [] ∧ e.scope check_4a7ff8c618e2_38.context = .yes ∧
      e.sameSubject check_4a7ff8c618e2_38.subject = .yes ∧
      ∀ v ∈ check_4a7ff8c618e2_38.verbs, e.measure v check_4a7ff8c618e2_38.subject = .yes) ∧
    review check_4a7ff8c618e2_38 {e with outcome := f} = ((review check_4a7ff8c618e2_38 e).1, f check_4a7ff8c618e2_38.subject) :=
  ⟨recorded_iff check_4a7ff8c618e2_38 e, outcome_independent check_4a7ff8c618e2_38 e f⟩
example : tests check_4a7ff8c618e2_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第四条（节选）　省人民代表大会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_e331197abdc3_4 : Rule :=
  ⟨"省人民代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_e331197abdc3_4 (e : Evidence) (f : String → Fact) :
    ((review check_e331197abdc3_4 e).1 = .recorded ↔
      check_e331197abdc3_4.verbs ≠ [] ∧ e.scope check_e331197abdc3_4.context = .yes ∧
      e.sameSubject check_e331197abdc3_4.subject = .yes ∧
      ∀ v ∈ check_e331197abdc3_4.verbs, e.measure v check_e331197abdc3_4.subject = .yes) ∧
    review check_e331197abdc3_4 {e with outcome := f} = ((review check_e331197abdc3_4 e).1, f check_e331197abdc3_4.subject) :=
  ⟨recorded_iff check_e331197abdc3_4 e, outcome_independent check_e331197abdc3_4 e f⟩
example : tests check_e331197abdc3_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第七条（节选）　鼓励各级国家机关在法治框架内探索原创性、差异化的优化营商环境具体措施。
工作措施与目标分列核对
-/
def check_3fa898fd068d_7 : Rule :=
  ⟨"", ["鼓励"], "各级国家机关在法治框架内探索原创性、差异化的优化营商环境具体措施"⟩
theorem rule_3fa898fd068d_7 (e : Evidence) (f : String → Fact) :
    ((review check_3fa898fd068d_7 e).1 = .recorded ↔
      check_3fa898fd068d_7.verbs ≠ [] ∧ e.scope check_3fa898fd068d_7.context = .yes ∧
      e.sameSubject check_3fa898fd068d_7.subject = .yes ∧
      ∀ v ∈ check_3fa898fd068d_7.verbs, e.measure v check_3fa898fd068d_7.subject = .yes) ∧
    review check_3fa898fd068d_7 {e with outcome := f} = ((review check_3fa898fd068d_7 e).1, f check_3fa898fd068d_7.subject) :=
  ⟨recorded_iff check_3fa898fd068d_7 e, outcome_independent check_3fa898fd068d_7 e f⟩
example : tests check_3fa898fd068d_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第十九条（节选）　鼓励企业加大教育经费投入，建立健全职工继续教育、技术技能培训、考核和专业技术职务聘任（用）等制度，加强企业技术、技能人员的培养和培训，支持建设劳模和工匠人才创新工作室，推动职工参加技术创新活动。
工作措施与目标分列核对
-/
def check_7f143edc13b5_19 : Rule :=
  ⟨"", ["鼓励"], "企业加大教育经费投入，建立健全职工继续教育、技术技能培训、考核和专业技术职务聘任（用）等制度，加强企业技术、技能人员的培养和培训，支持建设劳模和工匠人才创新工作室，推动职工参加技术创新活动"⟩
theorem rule_7f143edc13b5_19 (e : Evidence) (f : String → Fact) :
    ((review check_7f143edc13b5_19 e).1 = .recorded ↔
      check_7f143edc13b5_19.verbs ≠ [] ∧ e.scope check_7f143edc13b5_19.context = .yes ∧
      e.sameSubject check_7f143edc13b5_19.subject = .yes ∧
      ∀ v ∈ check_7f143edc13b5_19.verbs, e.measure v check_7f143edc13b5_19.subject = .yes) ∧
    review check_7f143edc13b5_19 {e with outcome := f} = ((review check_7f143edc13b5_19 e).1, f check_7f143edc13b5_19.subject) :=
  ⟨recorded_iff check_7f143edc13b5_19 e, outcome_independent check_7f143edc13b5_19 e f⟩
example : tests check_7f143edc13b5_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第十八条（节选）　支持京津等省外创新主体在我省设立分支机构、孵化机构、中介机构、研发机构、科技园区和产业基地以及转化重大科技成果，享受省内各项支持政策。
工作措施与目标分列核对
-/
def check_71bf86719977_18 : Rule :=
  ⟨"", ["支持"], "京津等省外创新主体在我省设立分支机构、孵化机构、中介机构、研发机构、科技园区和产业基地以及转化重大科技成果，享受省内各项支持政策"⟩
theorem rule_71bf86719977_18 (e : Evidence) (f : String → Fact) :
    ((review check_71bf86719977_18 e).1 = .recorded ↔
      check_71bf86719977_18.verbs ≠ [] ∧ e.scope check_71bf86719977_18.context = .yes ∧
      e.sameSubject check_71bf86719977_18.subject = .yes ∧
      ∀ v ∈ check_71bf86719977_18.verbs, e.measure v check_71bf86719977_18.subject = .yes) ∧
    review check_71bf86719977_18 {e with outcome := f} = ((review check_71bf86719977_18 e).1, f check_71bf86719977_18.subject) :=
  ⟨recorded_iff check_71bf86719977_18 e, outcome_independent check_71bf86719977_18 e f⟩
example : tests check_71bf86719977_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第三十七条（节选）　本省统筹算力基础设施规划布局，推进数据中心建设和改造升级，引导合理配置存算比例。
工作措施与目标分列核对
-/
def check_094226f769fc_37 : Rule :=
  ⟨"本省", ["统筹"], "算力基础设施规划布局，推进数据中心建设和改造升级，引导合理配置存算比例"⟩
theorem rule_094226f769fc_37 (e : Evidence) (f : String → Fact) :
    ((review check_094226f769fc_37 e).1 = .recorded ↔
      check_094226f769fc_37.verbs ≠ [] ∧ e.scope check_094226f769fc_37.context = .yes ∧
      e.sameSubject check_094226f769fc_37.subject = .yes ∧
      ∀ v ∈ check_094226f769fc_37.verbs, e.measure v check_094226f769fc_37.subject = .yes) ∧
    review check_094226f769fc_37 {e with outcome := f} = ((review check_094226f769fc_37 e).1, f check_094226f769fc_37.subject) :=
  ⟨recorded_iff check_094226f769fc_37 e, outcome_independent check_094226f769fc_37 e f⟩
example : tests check_094226f769fc_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第四十二条（节选）　使用国家鼓励发展循环经济技术、工艺、设备和材料的企业事业单位，适用本省发展循环经济的各项扶持政策。
工作措施与目标分列核对
-/
def check_7403c2f65118_42 : Rule :=
  ⟨"使用国家", ["鼓励"], "发展循环经济技术、工艺、设备和材料的企业事业单位，适用本省发展循环经济的各项扶持政策"⟩
theorem rule_7403c2f65118_42 (e : Evidence) (f : String → Fact) :
    ((review check_7403c2f65118_42 e).1 = .recorded ↔
      check_7403c2f65118_42.verbs ≠ [] ∧ e.scope check_7403c2f65118_42.context = .yes ∧
      e.sameSubject check_7403c2f65118_42.subject = .yes ∧
      ∀ v ∈ check_7403c2f65118_42.verbs, e.measure v check_7403c2f65118_42.subject = .yes) ∧
    review check_7403c2f65118_42 {e with outcome := f} = ((review check_7403c2f65118_42 e).1, f check_7403c2f65118_42.subject) :=
  ⟨recorded_iff check_7403c2f65118_42 e, outcome_independent check_7403c2f65118_42 e f⟩
example : tests check_7403c2f65118_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第十条（节选）　本省加强西柏坡精神、塞罕坝精神等伟大精神研究阐释。
工作措施与目标分列核对
-/
def check_c6ceb3512dff_10 : Rule :=
  ⟨"本省", ["加强"], "西柏坡精神、塞罕坝精神等伟大精神研究阐释"⟩
theorem rule_c6ceb3512dff_10 (e : Evidence) (f : String → Fact) :
    ((review check_c6ceb3512dff_10 e).1 = .recorded ↔
      check_c6ceb3512dff_10.verbs ≠ [] ∧ e.scope check_c6ceb3512dff_10.context = .yes ∧
      e.sameSubject check_c6ceb3512dff_10.subject = .yes ∧
      ∀ v ∈ check_c6ceb3512dff_10.verbs, e.measure v check_c6ceb3512dff_10.subject = .yes) ∧
    review check_c6ceb3512dff_10 {e with outcome := f} = ((review check_c6ceb3512dff_10 e).1, f check_c6ceb3512dff_10.subject) :=
  ⟨recorded_iff check_c6ceb3512dff_10 e, outcome_independent check_c6ceb3512dff_10 e f⟩
example : tests check_c6ceb3512dff_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第三条（节选）　本省推行绿色发展方式，促进清洁生产和循环经济发展，倡导简约适度、绿色低碳的生活方式，引导公众积极参与固体废物污染环境防治。
工作措施与目标分列核对
-/
def check_9283ed4b6456_3 : Rule :=
  ⟨"本省", ["推行"], "绿色发展方式，促进清洁生产和循环经济发展，倡导简约适度、绿色低碳的生活方式，引导公众积极参与固体废物污染环境防治"⟩
theorem rule_9283ed4b6456_3 (e : Evidence) (f : String → Fact) :
    ((review check_9283ed4b6456_3 e).1 = .recorded ↔
      check_9283ed4b6456_3.verbs ≠ [] ∧ e.scope check_9283ed4b6456_3.context = .yes ∧
      e.sameSubject check_9283ed4b6456_3.subject = .yes ∧
      ∀ v ∈ check_9283ed4b6456_3.verbs, e.measure v check_9283ed4b6456_3.subject = .yes) ∧
    review check_9283ed4b6456_3 {e with outcome := f} = ((review check_9283ed4b6456_3 e).1, f check_9283ed4b6456_3.subject) :=
  ⟨recorded_iff check_9283ed4b6456_3 e, outcome_independent check_9283ed4b6456_3 e f⟩
example : tests check_9283ed4b6456_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第二十四条（节选）　学校实行校务公开制度，定期向教职工、学生和社会公开学校的招生计划、学生入学条件和入学结果、教育教学决策、财务收支、收费项目及标准等重大事项。
工作措施与目标分列核对
-/
def check_f9114d1f9da8_24 : Rule :=
  ⟨"学校", ["实行"], "校务公开制度，定期向教职工、学生和社会公开学校的招生计划、学生入学条件和入学结果、教育教学决策、财务收支、收费项目及标准等重大事项"⟩
theorem rule_f9114d1f9da8_24 (e : Evidence) (f : String → Fact) :
    ((review check_f9114d1f9da8_24 e).1 = .recorded ↔
      check_f9114d1f9da8_24.verbs ≠ [] ∧ e.scope check_f9114d1f9da8_24.context = .yes ∧
      e.sameSubject check_f9114d1f9da8_24.subject = .yes ∧
      ∀ v ∈ check_f9114d1f9da8_24.verbs, e.measure v check_f9114d1f9da8_24.subject = .yes) ∧
    review check_f9114d1f9da8_24 {e with outcome := f} = ((review check_f9114d1f9da8_24 e).1, f check_f9114d1f9da8_24.subject) :=
  ⟨recorded_iff check_f9114d1f9da8_24 e, outcome_independent check_f9114d1f9da8_24 e f⟩
example : tests check_f9114d1f9da8_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第二十一条（节选）　鼓励地热能开发企业、科研机构、高等学校等开展地热能高效开发利用关键技术研发，为地热能开发利用提供技术支持。
工作措施与目标分列核对
-/
def check_d5f07b27a876_21 : Rule :=
  ⟨"", ["鼓励"], "地热能开发企业、科研机构、高等学校等开展地热能高效开发利用关键技术研发，为地热能开发利用提供技术支持"⟩
theorem rule_d5f07b27a876_21 (e : Evidence) (f : String → Fact) :
    ((review check_d5f07b27a876_21 e).1 = .recorded ↔
      check_d5f07b27a876_21.verbs ≠ [] ∧ e.scope check_d5f07b27a876_21.context = .yes ∧
      e.sameSubject check_d5f07b27a876_21.subject = .yes ∧
      ∀ v ∈ check_d5f07b27a876_21.verbs, e.measure v check_d5f07b27a876_21.subject = .yes) ∧
    review check_d5f07b27a876_21 {e with outcome := f} = ((review check_d5f07b27a876_21 e).1, f check_d5f07b27a876_21.subject) :=
  ⟨recorded_iff check_d5f07b27a876_21 e, outcome_independent check_d5f07b27a876_21 e f⟩
example : tests check_d5f07b27a876_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第十六条（节选）　鼓励和支持企业事业单位、社会组织和个人等社会力量通过依法兴办实体、资助项目、从事志愿服务以及开展科学研究、技术创新和成果推广等形式，参与和支持档案事业发展。
两项措施逐项核对
-/
def check_eba6ccc7c2d7_16 : Rule :=
  ⟨"", ["鼓励", "支持"], "企业事业单位、社会组织和个人等社会力量通过依法兴办实体、资助项目、从事志愿服务以及开展科学研究、技术创新和成果推广等形式，参与和支持档案事业发展"⟩
theorem rule_eba6ccc7c2d7_16 (e : Evidence) (f : String → Fact) :
    ((review check_eba6ccc7c2d7_16 e).1 = .recorded ↔
      check_eba6ccc7c2d7_16.verbs ≠ [] ∧ e.scope check_eba6ccc7c2d7_16.context = .yes ∧
      e.sameSubject check_eba6ccc7c2d7_16.subject = .yes ∧
      ∀ v ∈ check_eba6ccc7c2d7_16.verbs, e.measure v check_eba6ccc7c2d7_16.subject = .yes) ∧
    review check_eba6ccc7c2d7_16 {e with outcome := f} = ((review check_eba6ccc7c2d7_16 e).1, f check_eba6ccc7c2d7_16.subject) :=
  ⟨recorded_iff check_eba6ccc7c2d7_16 e, outcome_independent check_eba6ccc7c2d7_16 e f⟩
example : tests check_eba6ccc7c2d7_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第五十四条（节选）　档案主管部门与其他相关主管部门建立执法协作机制，通过信息共享、联合执法、案件移送等方式，加强档案监督检查工作。
工作措施与目标分列核对
-/
def check_eba6ccc7c2d7_54 : Rule :=
  ⟨"档案主管部门与其他相关主管部门", ["建立"], "执法协作机制，通过信息共享、联合执法、案件移送等方式，加强档案监督检查工作"⟩
theorem rule_eba6ccc7c2d7_54 (e : Evidence) (f : String → Fact) :
    ((review check_eba6ccc7c2d7_54 e).1 = .recorded ↔
      check_eba6ccc7c2d7_54.verbs ≠ [] ∧ e.scope check_eba6ccc7c2d7_54.context = .yes ∧
      e.sameSubject check_eba6ccc7c2d7_54.subject = .yes ∧
      ∀ v ∈ check_eba6ccc7c2d7_54.verbs, e.measure v check_eba6ccc7c2d7_54.subject = .yes) ∧
    review check_eba6ccc7c2d7_54 {e with outcome := f} = ((review check_eba6ccc7c2d7_54 e).1, f check_eba6ccc7c2d7_54.subject) :=
  ⟨recorded_iff check_eba6ccc7c2d7_54 e, outcome_independent check_eba6ccc7c2d7_54 e f⟩
example : tests check_eba6ccc7c2d7_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第三十五条（节选）　鼓励社会资金投资既有民用建筑节能改造，建立能源供应计量服务体系，鼓励实行合同能源管理，推进能源供应计量技术开发和应用。
工作措施与目标分列核对
-/
def check_b8f215997880_35 : Rule :=
  ⟨"", ["鼓励"], "社会资金投资既有民用建筑节能改造，建立能源供应计量服务体系，鼓励实行合同能源管理，推进能源供应计量技术开发和应用"⟩
theorem rule_b8f215997880_35 (e : Evidence) (f : String → Fact) :
    ((review check_b8f215997880_35 e).1 = .recorded ↔
      check_b8f215997880_35.verbs ≠ [] ∧ e.scope check_b8f215997880_35.context = .yes ∧
      e.sameSubject check_b8f215997880_35.subject = .yes ∧
      ∀ v ∈ check_b8f215997880_35.verbs, e.measure v check_b8f215997880_35.subject = .yes) ∧
    review check_b8f215997880_35 {e with outcome := f} = ((review check_b8f215997880_35 e).1, f check_b8f215997880_35.subject) :=
  ⟨recorded_iff check_b8f215997880_35 e, outcome_independent check_b8f215997880_35 e f⟩
example : tests check_b8f215997880_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第二十三条（节选）　支持符合条件的民营经济组织发行短期融资券、中期票据、非公开定向债务融资工具等，鼓励科技型民营经济组织发行科技创新债券。
工作措施与目标分列核对
-/
def check_f6a8a87281b7_23 : Rule :=
  ⟨"", ["支持"], "符合条件的民营经济组织发行短期融资券、中期票据、非公开定向债务融资工具等，鼓励科技型民营经济组织发行科技创新债券"⟩
theorem rule_f6a8a87281b7_23 (e : Evidence) (f : String → Fact) :
    ((review check_f6a8a87281b7_23 e).1 = .recorded ↔
      check_f6a8a87281b7_23.verbs ≠ [] ∧ e.scope check_f6a8a87281b7_23.context = .yes ∧
      e.sameSubject check_f6a8a87281b7_23.subject = .yes ∧
      ∀ v ∈ check_f6a8a87281b7_23.verbs, e.measure v check_f6a8a87281b7_23.subject = .yes) ∧
    review check_f6a8a87281b7_23 {e with outcome := f} = ((review check_f6a8a87281b7_23 e).1, f check_f6a8a87281b7_23.subject) :=
  ⟨recorded_iff check_f6a8a87281b7_23 e, outcome_independent check_f6a8a87281b7_23 e f⟩
example : tests check_f6a8a87281b7_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第十六条（节选）　各级人民政府水行政主管部门依法维护水利工程的管理秩序和水事秩序。
工作措施与目标分列核对
-/
def check_7c2b09fcee1e_16 : Rule :=
  ⟨"各级人民政府水行政主管部门依法", ["维护"], "水利工程的管理秩序和水事秩序"⟩
theorem rule_7c2b09fcee1e_16 (e : Evidence) (f : String → Fact) :
    ((review check_7c2b09fcee1e_16 e).1 = .recorded ↔
      check_7c2b09fcee1e_16.verbs ≠ [] ∧ e.scope check_7c2b09fcee1e_16.context = .yes ∧
      e.sameSubject check_7c2b09fcee1e_16.subject = .yes ∧
      ∀ v ∈ check_7c2b09fcee1e_16.verbs, e.measure v check_7c2b09fcee1e_16.subject = .yes) ∧
    review check_7c2b09fcee1e_16 {e with outcome := f} = ((review check_7c2b09fcee1e_16 e).1, f check_7c2b09fcee1e_16.subject) :=
  ⟨recorded_iff check_7c2b09fcee1e_16 e, outcome_independent check_7c2b09fcee1e_16 e f⟩
example : tests check_7c2b09fcee1e_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第十条（节选）　本省加强宪法宣传教育，结合国家宪法日、宪法宣传周，通过多种形式开展以宪法为主题的宣传教育活动，推动宪法宣传教育常态化、长效化。
工作措施与目标分列核对
-/
def check_413d8c4abd9b_10 : Rule :=
  ⟨"本省", ["加强"], "宪法宣传教育，结合国家宪法日、宪法宣传周，通过多种形式开展以宪法为主题的宣传教育活动，推动宪法宣传教育常态化、长效化"⟩
theorem rule_413d8c4abd9b_10 (e : Evidence) (f : String → Fact) :
    ((review check_413d8c4abd9b_10 e).1 = .recorded ↔
      check_413d8c4abd9b_10.verbs ≠ [] ∧ e.scope check_413d8c4abd9b_10.context = .yes ∧
      e.sameSubject check_413d8c4abd9b_10.subject = .yes ∧
      ∀ v ∈ check_413d8c4abd9b_10.verbs, e.measure v check_413d8c4abd9b_10.subject = .yes) ∧
    review check_413d8c4abd9b_10 {e with outcome := f} = ((review check_413d8c4abd9b_10 e).1, f check_413d8c4abd9b_10.subject) :=
  ⟨recorded_iff check_413d8c4abd9b_10 e, outcome_independent check_413d8c4abd9b_10 e f⟩
example : tests check_413d8c4abd9b_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第二十五条（节选）　本省加强对开展境外投资合作、对外援助的企业以及出境人员等的法治宣传教育，提供涉外法律服务，引导其遵守我国和当地法律，防范和应对法律风险。
工作措施与目标分列核对
-/
def check_413d8c4abd9b_25 : Rule :=
  ⟨"本省", ["加强"], "对开展境外投资合作、对外援助的企业以及出境人员等的法治宣传教育，提供涉外法律服务，引导其遵守我国和当地法律，防范和应对法律风险"⟩
theorem rule_413d8c4abd9b_25 (e : Evidence) (f : String → Fact) :
    ((review check_413d8c4abd9b_25 e).1 = .recorded ↔
      check_413d8c4abd9b_25.verbs ≠ [] ∧ e.scope check_413d8c4abd9b_25.context = .yes ∧
      e.sameSubject check_413d8c4abd9b_25.subject = .yes ∧
      ∀ v ∈ check_413d8c4abd9b_25.verbs, e.measure v check_413d8c4abd9b_25.subject = .yes) ∧
    review check_413d8c4abd9b_25 {e with outcome := f} = ((review check_413d8c4abd9b_25 e).1, f check_413d8c4abd9b_25.subject) :=
  ⟨recorded_iff check_413d8c4abd9b_25 e, outcome_independent check_413d8c4abd9b_25 e f⟩
example : tests check_413d8c4abd9b_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第六十三条（节选）　鼓励港口协会等社会组织发挥行业自律作用，引导港口经营人遵守法律、法规和行业规范，诚信经营，自觉维护市场竞争秩序。
工作措施与目标分列核对
-/
def check_eec7fa385f1c_63 : Rule :=
  ⟨"", ["鼓励"], "港口协会等社会组织发挥行业自律作用，引导港口经营人遵守法律、法规和行业规范，诚信经营，自觉维护市场竞争秩序"⟩
theorem rule_eec7fa385f1c_63 (e : Evidence) (f : String → Fact) :
    ((review check_eec7fa385f1c_63 e).1 = .recorded ↔
      check_eec7fa385f1c_63.verbs ≠ [] ∧ e.scope check_eec7fa385f1c_63.context = .yes ∧
      e.sameSubject check_eec7fa385f1c_63.subject = .yes ∧
      ∀ v ∈ check_eec7fa385f1c_63.verbs, e.measure v check_eec7fa385f1c_63.subject = .yes) ∧
    review check_eec7fa385f1c_63 {e with outcome := f} = ((review check_eec7fa385f1c_63 e).1, f check_eec7fa385f1c_63.subject) :=
  ⟨recorded_iff check_eec7fa385f1c_63 e, outcome_independent check_eec7fa385f1c_63 e f⟩
example : tests check_eec7fa385f1c_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第十二条（节选）　省人民政府林业草原主管部门成立湿地保护专家委员会，建立湿地保护专家库，为拟定湿地保护规划、湿地名录、相关标准等提供决策支持。
工作措施与目标分列核对
-/
def check_a1e3bca57542_12 : Rule :=
  ⟨"省人民政府林业草原主管部门成立湿地保护专家委员会，", ["建立"], "湿地保护专家库，为拟定湿地保护规划、湿地名录、相关标准等提供决策支持"⟩
theorem rule_a1e3bca57542_12 (e : Evidence) (f : String → Fact) :
    ((review check_a1e3bca57542_12 e).1 = .recorded ↔
      check_a1e3bca57542_12.verbs ≠ [] ∧ e.scope check_a1e3bca57542_12.context = .yes ∧
      e.sameSubject check_a1e3bca57542_12.subject = .yes ∧
      ∀ v ∈ check_a1e3bca57542_12.verbs, e.measure v check_a1e3bca57542_12.subject = .yes) ∧
    review check_a1e3bca57542_12 {e with outcome := f} = ((review check_a1e3bca57542_12 e).1, f check_a1e3bca57542_12.subject) :=
  ⟨recorded_iff check_a1e3bca57542_12 e, outcome_independent check_a1e3bca57542_12 e f⟩
example : tests check_a1e3bca57542_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第二十六条（节选）　鼓励知识产权与技术标准有效融合，支持知识产权权利人将具有自主知识产权的创新成果转化为国际标准、国家标准、行业标准、地方标准、团体标准，培育标准必要专利。
工作措施与目标分列核对
-/
def check_e6bc2931737d_26 : Rule :=
  ⟨"", ["鼓励"], "知识产权与技术标准有效融合，支持知识产权权利人将具有自主知识产权的创新成果转化为国际标准、国家标准、行业标准、地方标准、团体标准，培育标准必要专利"⟩
theorem rule_e6bc2931737d_26 (e : Evidence) (f : String → Fact) :
    ((review check_e6bc2931737d_26 e).1 = .recorded ↔
      check_e6bc2931737d_26.verbs ≠ [] ∧ e.scope check_e6bc2931737d_26.context = .yes ∧
      e.sameSubject check_e6bc2931737d_26.subject = .yes ∧
      ∀ v ∈ check_e6bc2931737d_26.verbs, e.measure v check_e6bc2931737d_26.subject = .yes) ∧
    review check_e6bc2931737d_26 {e with outcome := f} = ((review check_e6bc2931737d_26 e).1, f check_e6bc2931737d_26.subject) :=
  ⟨recorded_iff check_e6bc2931737d_26 e, outcome_independent check_e6bc2931737d_26 e f⟩
example : tests check_e6bc2931737d_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第五十九条（节选）　鼓励金融机构对符合贷款条件的节水工程建设、节水技术改造、非常规水源利用等项目优先给予支持。
工作措施与目标分列核对
-/
def check_353a25516855_59 : Rule :=
  ⟨"", ["鼓励"], "金融机构对符合贷款条件的节水工程建设、节水技术改造、非常规水源利用等项目优先给予支持"⟩
theorem rule_353a25516855_59 (e : Evidence) (f : String → Fact) :
    ((review check_353a25516855_59 e).1 = .recorded ↔
      check_353a25516855_59.verbs ≠ [] ∧ e.scope check_353a25516855_59.context = .yes ∧
      e.sameSubject check_353a25516855_59.subject = .yes ∧
      ∀ v ∈ check_353a25516855_59.verbs, e.measure v check_353a25516855_59.subject = .yes) ∧
    review check_353a25516855_59 {e with outcome := f} = ((review check_353a25516855_59 e).1, f check_353a25516855_59.subject) :=
  ⟨recorded_iff check_353a25516855_59 e, outcome_independent check_353a25516855_59 e f⟩
example : tests check_353a25516855_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
