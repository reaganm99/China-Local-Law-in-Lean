import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第十九条（节选）　步行街区商会、行业协会可以通过制定行业自律规范等，加强街区经营者自律管理，提高经营服务水平，维护各方合法权益。
许可条件与完整事项
-/
def check_e068ee31c40a_19 : Rule := ⟨.may, none, some "步行街区商会、行业协会", .none, "通过制定行业自律规范等，加强街区经营者自律管理，提高经营服务水平，维护各方合法权益"⟩
theorem rule_e068ee31c40a_19 (e : Evidence) :
    review check_e068ee31c40a_19 e = .allowed ↔ established check_e068ee31c40a_19 e :=
  established_iff check_e068ee31c40a_19 e
example : tests check_e068ee31c40a_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第六十条（节选）　市人民政府、市监察委员会、市人民法院、市人民检察院和市人民代表大会各专门委员会以及区、县（市）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规的解释要求。
许可条件与完整事项
-/
def check_bfd4409ecff7_60 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市人民法院、市人民检察院和市人民代表大会各专门委员会以及区、县（市）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规的解释要求"⟩
theorem rule_bfd4409ecff7_60 (e : Evidence) :
    review check_bfd4409ecff7_60 e = .allowed ↔ established check_bfd4409ecff7_60 e :=
  established_iff check_bfd4409ecff7_60 e
example : tests check_bfd4409ecff7_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第五十七条（节选）　市、区县（市）人民政府因保护需要，可以与国有历史院落和历史建筑承租人协商，对承租人予以合理安置后，解除房屋租赁合同，收回历史建筑使用权。
许可条件与完整事项
-/
def check_826390397154_57 : Rule := ⟨.may, some "市、区县（市）人民政府因保护需要", none, .none, "与国有历史院落和历史建筑承租人协商，对承租人予以合理安置后，解除房屋租赁合同，收回历史建筑使用权"⟩
theorem rule_826390397154_57 (e : Evidence) :
    review check_826390397154_57 e = .allowed ↔ established check_826390397154_57 e :=
  established_iff check_826390397154_57 e
example : tests check_826390397154_57 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第十三条（节选）　县（市、区）物业行政主管部门可以探索实施改造后老旧住宅小区物业服务区域整合，经业主同意后，选聘物业服务人，根据实际情况采取相应物业管理模式。
许可条件与完整事项
-/
def check_335e4d9a679b_13 : Rule := ⟨.may, none, some "县（市、区）物业行政主管部门", .none, "探索实施改造后老旧住宅小区物业服务区域整合，经业主同意后，选聘物业服务人，根据实际情况采取相应物业管理模式"⟩
theorem rule_335e4d9a679b_13 (e : Evidence) :
    review check_335e4d9a679b_13 e = .allowed ↔ established check_335e4d9a679b_13 e :=
  established_iff check_335e4d9a679b_13 e
example : tests check_335e4d9a679b_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第十五条（节选）　道里区、双城区人民政府根据松花江新发饮用水水源保护需要，可以依法征收水源保护区内集体所有的土地。
许可条件与完整事项
-/
def check_56d712278cb2_15 : Rule := ⟨.may, some "道里区、双城区人民政府根据松花江新发饮用水水源保护需要", none, .none, "依法征收水源保护区内集体所有的土地"⟩
theorem rule_56d712278cb2_15 (e : Evidence) :
    review check_56d712278cb2_15 e = .allowed ↔ established check_56d712278cb2_15 e :=
  established_iff check_56d712278cb2_15 e
example : tests check_56d712278cb2_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第十五条（节选）　市人民政府和沿江区、县人民政府及其有关部门可以依托森林、湿地、温泉等生态资源，开发具有安全保障的保健养生、旅居养老、康复疗养等旅游产品，促进康养旅游发展。
许可条件与完整事项
-/
def check_f97717d27600_15 : Rule := ⟨.may, none, some "市人民政府和沿江区、县人民政府及其有关部门", .none, "依托森林、湿地、温泉等生态资源，开发具有安全保障的保健养生、旅居养老、康复疗养等旅游产品，促进康养旅游发展"⟩
theorem rule_f97717d27600_15 (e : Evidence) :
    review check_f97717d27600_15 e = .allowed ↔ established check_f97717d27600_15 e :=
  established_iff check_f97717d27600_15 e
example : tests check_f97717d27600_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第二十一条（节选）　旅游经营者可以依托本地自然、社会和文化资源发展特色民宿、主题酒店等，提供符合卫生及安全标准的多样化住宿服务。
许可条件与完整事项
-/
def check_f97717d27600_21 : Rule := ⟨.may, none, some "旅游经营者", .none, "依托本地自然、社会和文化资源发展特色民宿、主题酒店等，提供符合卫生及安全标准的多样化住宿服务"⟩
theorem rule_f97717d27600_21 (e : Evidence) :
    review check_f97717d27600_21 e = .allowed ↔ established check_f97717d27600_21 e :=
  established_iff check_f97717d27600_21 e
example : tests check_f97717d27600_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第七条（节选）　学校可以配备校车，用于接送本校学生。
许可条件与完整事项
-/
def check_ed2472ebe6fb_7 : Rule := ⟨.may, none, some "学校", .none, "配备校车，用于接送本校学生"⟩
theorem rule_ed2472ebe6fb_7 (e : Evidence) :
    review check_ed2472ebe6fb_7 e = .allowed ↔ established check_ed2472ebe6fb_7 e :=
  established_iff check_ed2472ebe6fb_7 e
example : tests check_ed2472ebe6fb_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
