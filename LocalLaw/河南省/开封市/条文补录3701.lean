import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第十四条（节选）　市、县(区)人民政府在城市拆迁、旧城改造时，应当根据中小学校、幼儿园布局专项规划和现有中小学校、幼儿园用地面积，按照先建后拆的原则，做好中小学校、幼儿园的补偿建设或者重新建设工作。
当时履责分支核对
-/
def check_07ae270b0e0c_14 : Rule := ⟨"市、县(区)人民政府在城市拆迁、旧城改造时", .atEvent, "", .duty, "根据中小学校、幼儿园布局专项规划和现有中小学校、幼儿园用地面积，按照先建后拆的原则，做好中小学校、幼儿园的补偿建设或者重新建设工作"⟩
theorem rule_07ae270b0e0c_14 (e : Evidence) :
    favorable (review check_07ae270b0e0c_14 e) ↔ supported check_07ae270b0e0c_14 e :=
  review_iff check_07ae270b0e0c_14 e
example : tests check_07ae270b0e0c_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第十三条（节选）　建设工程项目不能按照本条例第十二条规定标准进行建设的，建设单位应当按照所缺的绿地面积缴纳绿地补偿金。
条件履责分支核对
-/
def check_025ff1eca78b_13 : Rule := ⟨"建设工程项目不能按照本条例第十二条规定标准进行建设的", .caseFact, "建设单位", .duty, "按照所缺的绿地面积缴纳绿地补偿金"⟩
theorem rule_025ff1eca78b_13 (e : Evidence) :
    favorable (review check_025ff1eca78b_13 e) ↔ supported check_025ff1eca78b_13 e :=
  review_iff check_025ff1eca78b_13 e
example : tests check_025ff1eca78b_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第九条（节选）　已建成的城镇居住区未配套建设居家社区养老服务用房或者未达到配建标准的，县、区人民政府应当通过新建、改建、扩建、购置、置换、租赁等方式，在本条例施行之日起三年内配置到位。
条件履责分支核对
-/
def check_31f37b2dcf2a_9 : Rule := ⟨"已建成的城镇居住区未配套建设居家社区养老服务用房或者未达到配建标准的", .caseFact, "县、区人民政府", .duty, "通过新建、改建、扩建、购置、置换、租赁等方式，在本条例施行之日起三年内配置到位"⟩
theorem rule_31f37b2dcf2a_9 (e : Evidence) :
    favorable (review check_31f37b2dcf2a_9 e) ↔ supported check_31f37b2dcf2a_9 e :=
  review_iff check_31f37b2dcf2a_9 e
example : tests check_31f37b2dcf2a_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
