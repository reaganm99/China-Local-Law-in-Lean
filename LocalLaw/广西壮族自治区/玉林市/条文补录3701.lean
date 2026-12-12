import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第十八条（节选）　主要街道和重点区域建（构）筑物临街一侧，需要设置隔离设施的，应当采用透景或者半透景的围墙、栅栏、绿篱、花坛（池）、草坪等作为分界，并保持整洁美观。
条件履责分支核对
-/
def check_cd9587d1fa35_18 : Rule := ⟨"主要街道和重点区域建（构）筑物临街一侧，需要设置隔离设施的", .caseFact, "", .duty, "采用透景或者半透景的围墙、栅栏、绿篱、花坛（池）、草坪等作为分界，并保持整洁美观"⟩
theorem rule_cd9587d1fa35_18 (e : Evidence) :
    favorable (review check_cd9587d1fa35_18 e) ↔ supported check_cd9587d1fa35_18 e :=
  review_iff check_cd9587d1fa35_18 e
example : tests check_cd9587d1fa35_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第二十条（节选）　起草单位在起草法规草案时，应当深入调查研究，广泛听取各方面的意见，对法规草案规范的主要事项和涉及到的专业技术问题进行论证；
当时履责分支核对
-/
def check_ff8c0b74d175_20 : Rule := ⟨"起草单位在起草法规草案时", .atEvent, "", .duty, "深入调查研究，广泛听取各方面的意见，对法规草案规范的主要事项和涉及到的专业技术问题进行论证"⟩
theorem rule_ff8c0b74d175_20 (e : Evidence) :
    favorable (review check_ff8c0b74d175_20 e) ↔ supported check_ff8c0b74d175_20 e :=
  review_iff check_ff8c0b74d175_20 e
example : tests check_ff8c0b74d175_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第二十二条（节选）　提请市人民代表大会或者常务委员会会议审议的法规案，在提请审议前，应当对法规案中有关执法主体的职责和权限划分做好协调工作；
事前履责分支核对
-/
def check_ff8c0b74d175_22 : Rule := ⟨"提请市人民代表大会或者常务委员会会议审议的法规案，在提请审议前", .before, "", .duty, "对法规案中有关执法主体的职责和权限划分做好协调工作"⟩
theorem rule_ff8c0b74d175_22 (e : Evidence) :
    favorable (review check_ff8c0b74d175_22 e) ↔ supported check_ff8c0b74d175_22 e :=
  review_iff check_ff8c0b74d175_22 e
example : tests check_ff8c0b74d175_22 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第十一条（节选）　年度绩效目标确定后，因重大决策调整、机构调整、不可抗力因素等确需调整的，绩效责任单位、绩效管理考评单位应当按照规定报同级绩效管理工作机构审定。
条件履责分支核对
-/
def check_9e157b928472_11 : Rule := ⟨"年度绩效目标确定后，因重大决策调整、机构调整、不可抗力因素等确需调整的", .caseFact, "绩效责任单位、绩效管理考评单位", .duty, "按照规定报同级绩效管理工作机构审定"⟩
theorem rule_9e157b928472_11 (e : Evidence) :
    favorable (review check_9e157b928472_11 e) ↔ supported check_9e157b928472_11 e :=
  review_iff check_9e157b928472_11 e
example : tests check_9e157b928472_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
