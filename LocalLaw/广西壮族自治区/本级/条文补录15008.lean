import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第九条（节选）　种质资源保护单位应当按照国家有关规定开展农作物种质资源登记。
明示主体的整句履行义务
-/
def check_d4664004c6ae_9 : Rule :=
  ⟨"种质资源保护单位", "种质资源保护单位", "", "按照国家有关规定开展农作物种质资源登记", .duty⟩
theorem rule_d4664004c6ae_9 (e : Evidence) :
    review check_d4664004c6ae_9 e = outcome check_d4664004c6ae_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_9.context = .yes ∧ e.party check_d4664004c6ae_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_9.action = .yes ∧ qualification check_d4664004c6ae_9 e = .yes :=
  review_iff check_d4664004c6ae_9 e
example : tests check_d4664004c6ae_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第十四条（节选）　机关、团体、企业、事业等单位和依法确定的消防安全重点单位应当按照法律、法规规定履行消防安全职责。
明示主体的整句履行义务
-/
def check_c72ecc48ed37_14 : Rule :=
  ⟨"机关、团体、企业、事业等单位和依法确定的消防安全重点单位", "机关、团体、企业、事业等单位和依法确定的消防安全重点单位", "", "按照法律、法规规定履行消防安全职责", .duty⟩
theorem rule_c72ecc48ed37_14 (e : Evidence) :
    review check_c72ecc48ed37_14 e = outcome check_c72ecc48ed37_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_14.context = .yes ∧ e.party check_c72ecc48ed37_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_14.action = .yes ∧ qualification check_c72ecc48ed37_14 e = .yes :=
  review_iff check_c72ecc48ed37_14 e
example : tests check_c72ecc48ed37_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第四条（节选）　公民应当依法服兵役，自觉按照法律法规的规定接受征集。
明示主体的整句履行义务
-/
def check_e77a4d17dba5_4 : Rule :=
  ⟨"公民", "公民", "", "依法服兵役，自觉按照法律法规的规定接受征集", .duty⟩
theorem rule_e77a4d17dba5_4 (e : Evidence) :
    review check_e77a4d17dba5_4 e = outcome check_e77a4d17dba5_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77a4d17dba5_4.context = .yes ∧ e.party check_e77a4d17dba5_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77a4d17dba5_4.action = .yes ∧ qualification check_e77a4d17dba5_4 e = .yes :=
  review_iff check_e77a4d17dba5_4 e
example : tests check_e77a4d17dba5_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第十二条（节选）　县级人民政府兵役机关应当适时发布兵役登记公告，明确兵役登记对象、时间、方式、流程等有关事项。
明示主体的整句履行义务
-/
def check_e77a4d17dba5_12 : Rule :=
  ⟨"县级人民政府兵役机关", "县级人民政府兵役机关", "", "适时发布兵役登记公告，明确兵役登记对象、时间、方式、流程等有关事项", .duty⟩
theorem rule_e77a4d17dba5_12 (e : Evidence) :
    review check_e77a4d17dba5_12 e = outcome check_e77a4d17dba5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77a4d17dba5_12.context = .yes ∧ e.party check_e77a4d17dba5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77a4d17dba5_12.action = .yes ∧ qualification check_e77a4d17dba5_12 e = .yes :=
  review_iff check_e77a4d17dba5_12 e
example : tests check_e77a4d17dba5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第十五条（节选）　县级以上人民政府农业农村、林业部门应当支持植物新品种培育和种质资源挖掘以及育种材料创新，支持育成品种、自育亲本、实质性派生品种和具有特异性状的育种材料等申请植物新品种权，促进植物新品种研发、转化和推广。
明示主体的整句履行义务
-/
def check_ce6ed26cd901_15 : Rule :=
  ⟨"县级以上人民政府农业农村、林业部门", "县级以上人民政府农业农村、林业部门", "", "支持植物新品种培育和种质资源挖掘以及育种材料创新，支持育成品种、自育亲本、实质性派生品种和具有特异性状的育种材料等申请植物新品种权，促进植物新品种研发、转化和推广", .duty⟩
theorem rule_ce6ed26cd901_15 (e : Evidence) :
    review check_ce6ed26cd901_15 e = outcome check_ce6ed26cd901_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce6ed26cd901_15.context = .yes ∧ e.party check_ce6ed26cd901_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce6ed26cd901_15.action = .yes ∧ qualification check_ce6ed26cd901_15 e = .yes :=
  review_iff check_ce6ed26cd901_15 e
example : tests check_ce6ed26cd901_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第十八条（节选）　公共场所的所有权人和经营者应当维护公共场所的治安秩序。
明示主体的整句履行义务
-/
def check_64d571494e35_18 : Rule :=
  ⟨"公共场所的所有权人和经营者", "公共场所的所有权人和经营者", "", "维护公共场所的治安秩序", .duty⟩
theorem rule_64d571494e35_18 (e : Evidence) :
    review check_64d571494e35_18 e = outcome check_64d571494e35_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_18.context = .yes ∧ e.party check_64d571494e35_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_18.action = .yes ∧ qualification check_64d571494e35_18 e = .yes :=
  review_iff check_64d571494e35_18 e
example : tests check_64d571494e35_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第十七条（节选）　自治区和红树林资源所在地设区的市、县级人民政府以及有关主管部门应当采取各种措施扶持红树林育种、育苗和造林，按照红树林资源保护规划恢复和适当扩大红树林湿地面积。
明示主体的整句履行义务
-/
def check_22f85990662f_17 : Rule :=
  ⟨"自治区和红树林资源所在地设区的市、县级人民政府以及有关主管部门", "自治区和红树林资源所在地设区的市、县级人民政府以及有关主管部门", "", "采取各种措施扶持红树林育种、育苗和造林，按照红树林资源保护规划恢复和适当扩大红树林湿地面积", .duty⟩
theorem rule_22f85990662f_17 (e : Evidence) :
    review check_22f85990662f_17 e = outcome check_22f85990662f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_22f85990662f_17.context = .yes ∧ e.party check_22f85990662f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22f85990662f_17.action = .yes ∧ qualification check_22f85990662f_17 e = .yes :=
  review_iff check_22f85990662f_17 e
example : tests check_22f85990662f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第十九条（节选）　自治区和红树林资源所在地设区的市、县级人民政府应当根据实际情况，采取必要的管理和技术措施，保持红树林的自然特性和生态特征，防止红树林生态系统功能退化。
适用语境与履行义务
-/
def check_22f85990662f_19 : Rule :=
  ⟨"自治区和红树林资源所在地设区的市、县级人民政府", "自治区和红树林资源所在地设区的市、县级人民政府", "", "根据实际情况，采取必要的管理和技术措施，保持红树林的自然特性和生态特征，防止红树林生态系统功能退化", .duty⟩
theorem rule_22f85990662f_19 (e : Evidence) :
    review check_22f85990662f_19 e = outcome check_22f85990662f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_22f85990662f_19.context = .yes ∧ e.party check_22f85990662f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22f85990662f_19.action = .yes ∧ qualification check_22f85990662f_19 e = .yes :=
  review_iff check_22f85990662f_19 e
example : tests check_22f85990662f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第二条（节选）　县级以上人民政府应当建立健全预防中小学生溺水工作联动机制，定期研究部署预防中小学生溺水工作，组织开展对危险水域的排查整治，将预防中小学生溺水工作经费纳入本级预算。
明示主体的整句履行义务
-/
def check_2ede376892dc_2 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全预防中小学生溺水工作联动机制，定期研究部署预防中小学生溺水工作，组织开展对危险水域的排查整治，将预防中小学生溺水工作经费纳入本级预算", .duty⟩
theorem rule_2ede376892dc_2 (e : Evidence) :
    review check_2ede376892dc_2 e = outcome check_2ede376892dc_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ede376892dc_2.context = .yes ∧ e.party check_2ede376892dc_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ede376892dc_2.action = .yes ∧ qualification check_2ede376892dc_2 e = .yes :=
  review_iff check_2ede376892dc_2 e
example : tests check_2ede376892dc_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
