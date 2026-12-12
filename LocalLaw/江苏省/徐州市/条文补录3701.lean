import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第十六条（节选）　市人大常委会审议执法检查报告时，有关法律法规实施机关应当派有关负责人员到会，听取意见，回答询问。
当时履责分支核对
-/
def check_a9f430f5395c_16 : Rule := ⟨"市人大常委会审议执法检查报告时", .atEvent, "有关法律法规实施机关", .duty, "派有关负责人员到会，听取意见，回答询问"⟩
theorem rule_a9f430f5395c_16 (e : Evidence) :
    favorable (review check_a9f430f5395c_16 e) ↔ supported check_a9f430f5395c_16 e :=
  review_iff check_a9f430f5395c_16 e
example : tests check_a9f430f5395c_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第四十八条（节选）　市容环卫部门查处违反本条例的行为，需要相关部门、机构认定、鉴定、检验、检测或者提供与案件有关的材料、信息的，相关部门、机构应当依法予以协助。
条件履责分支核对
-/
def check_8f2932b79cb1_48 : Rule := ⟨"市容环卫部门查处违反本条例的行为，需要相关部门、机构认定、鉴定、检验、检测或者提供与案件有关的材料、信息的", .caseFact, "相关部门、机构", .duty, "依法予以协助"⟩
theorem rule_8f2932b79cb1_48 (e : Evidence) :
    favorable (review check_8f2932b79cb1_48 e) ↔ supported check_8f2932b79cb1_48 e :=
  review_iff check_8f2932b79cb1_48 e
example : tests check_8f2932b79cb1_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第十二条（节选）　在其他时间进行作业的，应当采取有效措施，避免或者减轻对周围居民造成环境噪声污染。
条件履责分支核对
-/
def check_b363c780c26b_12 : Rule := ⟨"在其他时间进行作业的", .caseFact, "", .duty, "采取有效措施，避免或者减轻对周围居民造成环境噪声污染"⟩
theorem rule_b363c780c26b_12 (e : Evidence) :
    favorable (review check_b363c780c26b_12 e) ↔ supported check_b363c780c26b_12 e :=
  review_iff check_b363c780c26b_12 e
example : tests check_b363c780c26b_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第十四条（节选）　其专业技术人员，依法需要取得相应执业资格的，应当在执业资格证书许可范围内从事建筑装饰装修活动。
条件履责分支核对
-/
def check_b363c780c26b_14 : Rule := ⟨"其专业技术人员，依法需要取得相应执业资格的", .caseFact, "", .duty, "在执业资格证书许可范围内从事建筑装饰装修活动"⟩
theorem rule_b363c780c26b_14 (e : Evidence) :
    favorable (review check_b363c780c26b_14 e) ↔ supported check_b363c780c26b_14 e :=
  review_iff check_b363c780c26b_14 e
example : tests check_b363c780c26b_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第二十条（节选）　房屋装饰装修工程开工前，装饰装修企业应当核实所承接的装饰装修工程是否属于本条例第十五条、第十六条所列情形。
事前履责分支核对
-/
def check_63d14417e4a3_20 : Rule := ⟨"房屋装饰装修工程开工前", .before, "装饰装修企业", .duty, "核实所承接的装饰装修工程是否属于本条例第十五条、第十六条所列情形"⟩
theorem rule_63d14417e4a3_20 (e : Evidence) :
    favorable (review check_63d14417e4a3_20 e) ↔ supported check_63d14417e4a3_20 e :=
  review_iff check_63d14417e4a3_20 e
example : tests check_63d14417e4a3_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第四十九条（节选）　有关部门在履行数据安全监管职责中，发现数据处理活动存在较大安全风险的，可以按照规定的权限和程序对有关个人、组织进行约谈，并要求有关个人、组织采取整改措施，消除隐患。
条件授权分支核对
-/
def check_bbd1aecc70a7_49 : Rule := ⟨"有关部门在履行数据安全监管职责中，发现数据处理活动存在较大安全风险的", .caseFact, "", .permission, "按照规定的权限和程序对有关个人、组织进行约谈，并要求有关个人、组织采取整改措施，消除隐患"⟩
theorem rule_bbd1aecc70a7_49 (e : Evidence) :
    favorable (review check_bbd1aecc70a7_49 e) ↔ supported check_bbd1aecc70a7_49 e :=
  review_iff check_bbd1aecc70a7_49 e
example : tests check_bbd1aecc70a7_49 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第三十三条（节选）　城市绿化、道路清扫等市政用水和观赏性景观、生态湿地等环境用水，有条件使用再生水的，应当使用再生水；
条件履责分支核对
-/
def check_0ff0dd7d5023_33 : Rule := ⟨"城市绿化、道路清扫等市政用水和观赏性景观、生态湿地等环境用水，有条件使用再生水的", .caseFact, "", .duty, "使用再生水"⟩
theorem rule_0ff0dd7d5023_33 (e : Evidence) :
    favorable (review check_0ff0dd7d5023_33 e) ↔ supported check_0ff0dd7d5023_33 e :=
  review_iff check_0ff0dd7d5023_33 e
example : tests check_0ff0dd7d5023_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第四十二条（节选）　因污染骆马湖水环境、破坏骆马湖水生态，对公民、法人或者其他组织造成民事权益损害的，应当依法承担民事责任。
条件履责分支核对
-/
def check_1933e621584d_42 : Rule := ⟨"因污染骆马湖水环境、破坏骆马湖水生态，对公民、法人或者其他组织造成民事权益损害的", .caseFact, "", .duty, "依法承担民事责任"⟩
theorem rule_1933e621584d_42 (e : Evidence) :
    favorable (review check_1933e621584d_42 e) ↔ supported check_1933e621584d_42 e :=
  review_iff check_1933e621584d_42 e
example : tests check_1933e621584d_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
