import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第三十七条（节选）　重点建议、批评和意见的办理工作按照第二十七条的规定向社会公开。
按明文援引核对办理
-/
def check_abd9cb42a643_37 : Rule :=
  ⟨"重点建议、批评和意见的办理工作", "按照", "第二十七条的规定", "向社会公开", .direct⟩
theorem rule_abd9cb42a643_37 (e : Evidence) :
    review check_abd9cb42a643_37 e = success check_abd9cb42a643_37.mode ↔
    e.scope check_abd9cb42a643_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_abd9cb42a643_37.authority = .yes ∧ e.version check_abd9cb42a643_37.authority = .yes ∧
    route check_abd9cb42a643_37 e = .yes ∧ e.performed check_abd9cb42a643_37.act = .yes ∧
    e.conformity check_abd9cb42a643_37.authority check_abd9cb42a643_37.act = .yes :=
  success_iff check_abd9cb42a643_37 e
example : tests check_abd9cb42a643_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第十三条（节选）　政府投资建设的保障性住房，由发展改革部门按照经批准的住房保障年度计划和政府投资项目管理的有关规定统一立项，规划和自然资源部门按期选址，市、区主管部门组织政府投资项目建设机构建设或者通过项目法人招标的方式建设。
按明文援引核对办理
-/
def check_7257f4aa1490_13 : Rule :=
  ⟨"政府投资建设的保障性住房，由发展改革部门", "按照", "经批准的住房保障年度计划和政府投资项目管理的有关规定", "统一立项，规划和自然资源部门按期选址，市、区主管部门组织政府投资项目建设机构建设或者通过项目法人招标的方式建设", .direct⟩
theorem rule_7257f4aa1490_13 (e : Evidence) :
    review check_7257f4aa1490_13 e = success check_7257f4aa1490_13.mode ↔
    e.scope check_7257f4aa1490_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7257f4aa1490_13.authority = .yes ∧ e.version check_7257f4aa1490_13.authority = .yes ∧
    route check_7257f4aa1490_13 e = .yes ∧ e.performed check_7257f4aa1490_13.act = .yes ∧
    e.conformity check_7257f4aa1490_13.authority check_7257f4aa1490_13.act = .yes :=
  success_iff check_7257f4aa1490_13 e
example : tests check_7257f4aa1490_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第三十八条（节选）　轮候到位的申请人放弃权利的，按照规定重新轮候，轮候在后的申请人依次递补。
按明文援引核对办理
-/
def check_7257f4aa1490_38 : Rule :=
  ⟨"轮候到位的申请人放弃权利的，", "按照", "规定", "重新轮候，轮候在后的申请人依次递补", .direct⟩
theorem rule_7257f4aa1490_38 (e : Evidence) :
    review check_7257f4aa1490_38 e = success check_7257f4aa1490_38.mode ↔
    e.scope check_7257f4aa1490_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7257f4aa1490_38.authority = .yes ∧ e.version check_7257f4aa1490_38.authority = .yes ∧
    route check_7257f4aa1490_38 e = .yes ∧ e.performed check_7257f4aa1490_38.act = .yes ∧
    e.conformity check_7257f4aa1490_38.authority check_7257f4aa1490_38.act = .yes :=
  success_iff check_7257f4aa1490_38 e
example : tests check_7257f4aa1490_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第十八条（节选）　合同价款在一百万元以上的建设工程，建设单位应当依法在工程开工前按照规定申领施工许可证。
按明文援引核对办理
-/
def check_0fff5969e256_18 : Rule :=
  ⟨"合同价款在一百万元以上的建设工程，建设单位应当依法在工程开工前", "按照", "规定", "申领施工许可证", .direct⟩
theorem rule_0fff5969e256_18 (e : Evidence) :
    review check_0fff5969e256_18 e = success check_0fff5969e256_18.mode ↔
    e.scope check_0fff5969e256_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0fff5969e256_18.authority = .yes ∧ e.version check_0fff5969e256_18.authority = .yes ∧
    route check_0fff5969e256_18 e = .yes ∧ e.performed check_0fff5969e256_18.act = .yes ∧
    e.conformity check_0fff5969e256_18.authority check_0fff5969e256_18.act = .yes :=
  success_iff check_0fff5969e256_18 e
example : tests check_0fff5969e256_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第五十四条（节选）　市政、交通、水务等建设工程的验收条件、程序和组织形式按照有关法律、法规和规章的规定进行。
按明文援引核对办理
-/
def check_0fff5969e256_54 : Rule :=
  ⟨"市政、交通、水务等建设工程的验收条件、程序和组织形式", "按照", "有关法律、法规和规章的规定", "进行", .direct⟩
theorem rule_0fff5969e256_54 (e : Evidence) :
    review check_0fff5969e256_54 e = success check_0fff5969e256_54.mode ↔
    e.scope check_0fff5969e256_54.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0fff5969e256_54.authority = .yes ∧ e.version check_0fff5969e256_54.authority = .yes ∧
    route check_0fff5969e256_54 e = .yes ∧ e.performed check_0fff5969e256_54.act = .yes ∧
    e.conformity check_0fff5969e256_54.authority check_0fff5969e256_54.act = .yes :=
  success_iff check_0fff5969e256_54 e
example : tests check_0fff5969e256_54 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第二条（节选）　商品林及城市园林绿化的规划、建设、管理和保护，按照有关法律、法规的规定执行。
按明文援引核对办理
-/
def check_19e478816fca_2 : Rule :=
  ⟨"商品林及城市园林绿化的规划、建设、管理和保护，", "按照", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_19e478816fca_2 (e : Evidence) :
    review check_19e478816fca_2 e = success check_19e478816fca_2.mode ↔
    e.scope check_19e478816fca_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_19e478816fca_2.authority = .yes ∧ e.version check_19e478816fca_2.authority = .yes ∧
    route check_19e478816fca_2 e = .yes ∧ e.performed check_19e478816fca_2.act = .yes ∧
    e.conformity check_19e478816fca_2.authority check_19e478816fca_2.act = .yes :=
  success_iff check_19e478816fca_2 e
example : tests check_19e478816fca_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第四十一条（节选）　对用于运输资源综合利用物资的专用车船，按照有关规定减免交通规费。
按明文援引核对办理
-/
def check_b8df6aa54308_41 : Rule :=
  ⟨"对用于运输资源综合利用物资的专用车船，", "按照", "有关规定", "减免交通规费", .direct⟩
theorem rule_b8df6aa54308_41 (e : Evidence) :
    review check_b8df6aa54308_41 e = success check_b8df6aa54308_41.mode ↔
    e.scope check_b8df6aa54308_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b8df6aa54308_41.authority = .yes ∧ e.version check_b8df6aa54308_41.authority = .yes ∧
    route check_b8df6aa54308_41 e = .yes ∧ e.performed check_b8df6aa54308_41.act = .yes ∧
    e.conformity check_b8df6aa54308_41.authority check_b8df6aa54308_41.act = .yes :=
  success_iff check_b8df6aa54308_41 e
example : tests check_b8df6aa54308_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
