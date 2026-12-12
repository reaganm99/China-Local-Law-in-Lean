import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第十七条（节选）　现有中小学校、幼儿园不动产权属存在争议的，在争议解决前，任何单位和个人不得改变土地利用现状。
事前禁令分支核对
-/
def check_ac034c418a84_17 : Rule := ⟨"现有中小学校、幼儿园不动产权属存在争议的，在争议解决前", .before, "任何单位和个人", .ban, "改变土地利用现状"⟩
theorem rule_ac034c418a84_17 (e : Evidence) :
    favorable (review check_ac034c418a84_17 e) ↔ supported check_ac034c418a84_17 e :=
  review_iff check_ac034c418a84_17 e
example : tests check_ac034c418a84_17 =
    [.pending, .forbiddenAct, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第三十三条（节选）　在符合规划要求的前提下，有关单位或者个人在原址上重建、改建房屋的，应当依法取得建设工程规划许可证或者乡村建设规划许可证。
条件履责分支核对
-/
def check_ad3f4c51018f_33 : Rule := ⟨"在符合规划要求的前提下，有关单位或者个人在原址上重建、改建房屋的", .caseFact, "", .duty, "依法取得建设工程规划许可证或者乡村建设规划许可证"⟩
theorem rule_ad3f4c51018f_33 (e : Evidence) :
    favorable (review check_ad3f4c51018f_33 e) ↔ supported check_ad3f4c51018f_33 e :=
  review_iff check_ad3f4c51018f_33 e
example : tests check_ad3f4c51018f_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第二十条（节选）　起草单位在起草地方性法规草案过程中，应当深入调查研究，采取座谈会、论证会、听证会等多种形式，广泛听取有关单位、市人民代表大会代表和社会公众的意见。
期间履责分支核对
-/
def check_2171a2ca3155_20 : Rule := ⟨"起草单位在起草地方性法规草案过程中", .during, "", .duty, "深入调查研究，采取座谈会、论证会、听证会等多种形式，广泛听取有关单位、市人民代表大会代表和社会公众的意见"⟩
theorem rule_2171a2ca3155_20 (e : Evidence) :
    favorable (review check_2171a2ca3155_20 e) ↔ supported check_2171a2ca3155_20 e :=
  review_iff check_2171a2ca3155_20 e
example : tests check_2171a2ca3155_20 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第十八条（节选）　因建设或者举办节庆、文化、体育活动等特殊需要，经批准临时堆放物料，搭建非永久性建（构）筑物或者其他设施的，应当保持市容整洁，并在建设或者活动结束后及时拆除。
条件履责分支核对
-/
def check_207f9aafe634_18 : Rule := ⟨"因建设或者举办节庆、文化、体育活动等特殊需要，经批准临时堆放物料，搭建非永久性建（构）筑物或者其他设施的", .caseFact, "", .duty, "保持市容整洁，并在建设或者活动结束后及时拆除"⟩
theorem rule_207f9aafe634_18 (e : Evidence) :
    favorable (review check_207f9aafe634_18 e) ↔ supported check_207f9aafe634_18 e :=
  review_iff check_207f9aafe634_18 e
example : tests check_207f9aafe634_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第二十五条（节选）　生活垃圾分类投放管理责任人发现投放人未按照分类标准投放的，可以拒绝其投放，并报告环境卫生主管部门处理。
条件授权分支核对
-/
def check_a155eacb85eb_25 : Rule := ⟨"生活垃圾分类投放管理责任人发现投放人未按照分类标准投放的", .caseFact, "", .permission, "拒绝其投放，并报告环境卫生主管部门处理"⟩
theorem rule_a155eacb85eb_25 (e : Evidence) :
    favorable (review check_a155eacb85eb_25 e) ↔ supported check_a155eacb85eb_25 e :=
  review_iff check_a155eacb85eb_25 e
example : tests check_a155eacb85eb_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第三十条（节选）　生活垃圾收集、运输单位发现交付的生活垃圾不符合分类标准的，可以拒绝接收，并报告环境卫生主管部门处理。
条件授权分支核对
-/
def check_a155eacb85eb_30 : Rule := ⟨"生活垃圾收集、运输单位发现交付的生活垃圾不符合分类标准的", .caseFact, "", .permission, "拒绝接收，并报告环境卫生主管部门处理"⟩
theorem rule_a155eacb85eb_30 (e : Evidence) :
    favorable (review check_a155eacb85eb_30 e) ↔ supported check_a155eacb85eb_30 e :=
  review_iff check_a155eacb85eb_30 e
example : tests check_a155eacb85eb_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第三十五条（节选）　生活垃圾处理单位发现交付的生活垃圾不符合分类标准规定的，可以拒绝接收，并报告环境卫生主管部门处理。
条件授权分支核对
-/
def check_a155eacb85eb_35 : Rule := ⟨"生活垃圾处理单位发现交付的生活垃圾不符合分类标准规定的", .caseFact, "", .permission, "拒绝接收，并报告环境卫生主管部门处理"⟩
theorem rule_a155eacb85eb_35 (e : Evidence) :
    favorable (review check_a155eacb85eb_35 e) ↔ supported check_a155eacb85eb_35 e :=
  review_iff check_a155eacb85eb_35 e
example : tests check_a155eacb85eb_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
