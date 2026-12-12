import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第五十九条（节选）　乡镇人民政府、街道办事处应当支持利用村级公共服务场所、闲置校舍等建设村级养老服务站、幸福院、托老所等非营利性养老服务设施和公共文化体育设施。
乡镇和街道职责
-/
def check_829fc067c267_59 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持利用村级公共服务场所、闲置校舍等建设村级养老服务站、幸福院、托老所等非营利性养老服务设施和公共文化体育设施", false⟩
theorem rule_829fc067c267_59 (xs : List Entry) :
    review check_829fc067c267_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_829fc067c267_59 x :=
  witness _ _
example : tests check_829fc067c267_59 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第六十二条（节选）　乡镇人民政府、街道办事处应当培育和扶持基层老年协会等老年人组织，加强老年人组织规范化建设，推动老年人自我管理、自我教育、自我服务，促进老年人参与社会发展。
乡镇和街道职责
-/
def check_829fc067c267_62 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "培育和扶持基层老年协会等老年人组织，加强老年人组织规范化建设，推动老年人自我管理、自我教育、自我服务，促进老年人参与社会发展", false⟩
theorem rule_829fc067c267_62 (xs : List Entry) :
    review check_829fc067c267_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_829fc067c267_62 x :=
  witness _ _
example : tests check_829fc067c267_62 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当依法协助做好航道保护相关工作。
乡镇和街道职责
-/
def check_01b1d183b832_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依法协助做好航道保护相关工作", false⟩
theorem rule_01b1d183b832_4 (xs : List Entry) :
    review check_01b1d183b832_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01b1d183b832_4 x :=
  witness _ _
example : tests check_01b1d183b832_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第十一条（节选）　居民委员会、村民委员会应当协助各级人民政府及其有关部门开展艾滋病防治的宣传教育、重点场所排查、动员检测、综合干预、关怀救助等工作。
村居委员会职责
-/
def check_bf2be12d91e4_11 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助各级人民政府及其有关部门开展艾滋病防治的宣传教育、重点场所排查、动员检测、综合干预、关怀救助等工作", false⟩
theorem rule_bf2be12d91e4_11 (xs : List Entry) :
    review check_bf2be12d91e4_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf2be12d91e4_11 x :=
  witness _ _
example : tests check_bf2be12d91e4_11 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当按照区县（自治县）人民政府的部署，配合公安机关和疾病预防控制机构，加强对拒绝治疗、失访的感染者和病人的核查追踪。
乡镇和街道职责
-/
def check_bf2be12d91e4_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照区县（自治县）人民政府的部署，配合公安机关和疾病预防控制机构，加强对拒绝治疗、失访的感染者和病人的核查追踪", false⟩
theorem rule_bf2be12d91e4_25 (xs : List Entry) :
    review check_bf2be12d91e4_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf2be12d91e4_25 x :=
  witness _ _
example : tests check_bf2be12d91e4_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第三十三条（节选）　任何单位和个人不得伪造、骗取艾滋病检测报告。
普遍禁止
-/
def check_bf2be12d91e4_33 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、骗取艾滋病检测报告", true⟩
theorem rule_bf2be12d91e4_33 (xs : List Entry) :
    review check_bf2be12d91e4_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf2be12d91e4_33 x :=
  witness _ _
example : tests check_bf2be12d91e4_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第十条（节选）　乡（镇）人民政府、街道办事处应当协助上级人民政府及其有关部门做好节能工作。
乡镇和街道职责
-/
def check_e23e4cd68bef_10 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助上级人民政府及其有关部门做好节能工作", false⟩
theorem rule_e23e4cd68bef_10 (xs : List Entry) :
    review check_e23e4cd68bef_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e23e4cd68bef_10 x :=
  witness _ _
example : tests check_e23e4cd68bef_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第五十三条（节选）　任何单位和个人不得阻碍轨道交通运营事故处置和恢复运营。
普遍禁止
-/
def check_ffbbccced29c_53 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍轨道交通运营事故处置和恢复运营", true⟩
theorem rule_ffbbccced29c_53 (xs : List Entry) :
    review check_ffbbccced29c_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffbbccced29c_53 x :=
  witness _ _
example : tests check_ffbbccced29c_53 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第二十二条（节选）　任何单位或者个人不得转借、冒用、伪造、变造、骗领机动车驾驶证。
普遍禁止
-/
def check_01e10a361e8c_22 : Rule := ⟨.publicActors, "任何单位或者个人", "转借、冒用、伪造、变造、骗领机动车驾驶证", true⟩
theorem rule_01e10a361e8c_22 (xs : List Entry) :
    review check_01e10a361e8c_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01e10a361e8c_22 x :=
  witness _ _
example : tests check_01e10a361e8c_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第十条（节选）　任何单位和个人不得损毁邮政设施或者影响邮政设施的正常使用。
普遍禁止
-/
def check_579a902cfc87_10 : Rule := ⟨.publicActors, "任何单位和个人", "损毁邮政设施或者影响邮政设施的正常使用", true⟩
theorem rule_579a902cfc87_10 (xs : List Entry) :
    review check_579a902cfc87_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_579a902cfc87_10 x :=
  witness _ _
example : tests check_579a902cfc87_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第十条（节选）　任何单位和个人不得压制和打击报复检举人、控告人。
普遍禁止
-/
def check_cba3fcc5f6a4_10 : Rule := ⟨.publicActors, "任何单位和个人", "压制和打击报复检举人、控告人", true⟩
theorem rule_cba3fcc5f6a4_10 (xs : List Entry) :
    review check_cba3fcc5f6a4_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cba3fcc5f6a4_10 x :=
  witness _ _
example : tests check_cba3fcc5f6a4_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第五十二条（节选）　乡镇人民政府、街道办事处应当统筹辖区内的社区服务中心、青少年活动中心、法治教育实践基地等场所资源，设置至少一处预防未成年人犯罪服务站点，为开展预防未成年人犯罪工作提供条件。
乡镇和街道职责
-/
def check_da9d7d22325c_52 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "统筹辖区内的社区服务中心、青少年活动中心、法治教育实践基地等场所资源，设置至少一处预防未成年人犯罪服务站点，为开展预防未成年人犯罪工作提供条件", false⟩
theorem rule_da9d7d22325c_52 (xs : List Entry) :
    review check_da9d7d22325c_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da9d7d22325c_52 x :=
  witness _ _
example : tests check_da9d7d22325c_52 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第十一条（节选）　任何单位和个人不得伪造、涂改、倒卖、出租、出借或者以其他形式转让登记证。
普遍禁止
-/
def check_979be1d2888f_11 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、涂改、倒卖、出租、出借或者以其他形式转让登记证", true⟩
theorem rule_979be1d2888f_11 (xs : List Entry) :
    review check_979be1d2888f_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_979be1d2888f_11 x :=
  witness _ _
example : tests check_979be1d2888f_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当按照区县（自治县）人民政府的统一规划和相关要求，会同市政管理部门、食品药品监督管理部门划定食品摊贩经营区域、确定经营时段。
乡镇和街道职责
-/
def check_979be1d2888f_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照区县（自治县）人民政府的统一规划和相关要求，会同市政管理部门、食品药品监督管理部门划定食品摊贩经营区域、确定经营时段", false⟩
theorem rule_979be1d2888f_25 (xs : List Entry) :
    review check_979be1d2888f_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_979be1d2888f_25 x :=
  witness _ _
example : tests check_979be1d2888f_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
