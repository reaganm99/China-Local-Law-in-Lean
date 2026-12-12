import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第二十三条（节选）　业主委员会任期届满未能选举产生新一届业主委员会的，业主委员会应当将其保管的有关财务凭证、业主清册、会议纪要等档案资料、印章以及其他属于业主大会所有的财物，移交给物业所在地居民委员会或者村民委员会保管。
分句条件义务
-/
def check_5f4a28452e50_23 : Branch := ⟨.d, "业主委员会任期届满未能选举产生新一届业主委员会的", "业主委员会", "将其保管的有关财务凭证、业主清册、会议纪要等档案资料、印章以及其他属于业主大会所有的财物，移交给物业所在地居民委员会或者村民委员会保管", ""⟩
theorem rule_5f4a28452e50_23 (e) :
    evaluate check_5f4a28452e50_23 e = .opposed ↔ Violated check_5f4a28452e50_23 e :=
  conflict_iff _ _
example : tests check_5f4a28452e50_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第三十六条（节选）　市人民政府房地产行政主管部门在制定物业服务合同和前期物业服务合同示范文本时，应当将物业服务收费调整机制作为示范文本的基本内容，供业主和物业服务人确定物业服务收费及其调整机制时选择。
分句条件义务
-/
def check_5f4a28452e50_36 : Branch := ⟨.d, "市人民政府房地产行政主管部门在制定物业服务合同和前期物业服务合同示范文本时", "", "将物业服务收费调整机制作为示范文本的基本内容，供业主和物业服务人确定物业服务收费及其调整机制时选择", ""⟩
theorem rule_5f4a28452e50_36 (e) :
    evaluate check_5f4a28452e50_36 e = .opposed ↔ Violated check_5f4a28452e50_36 e :=
  conflict_iff _ _
example : tests check_5f4a28452e50_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第十三条（节选）　包装销售的，应当在包装显著位置加贴英德红茶防伪溯源专用标识；
分句条件义务
-/
def check_91177504fb57_13 : Branch := ⟨.d, "包装销售的", "", "在包装显著位置加贴英德红茶防伪溯源专用标识", ""⟩
theorem rule_91177504fb57_13 (e) :
    evaluate check_91177504fb57_13 e = .opposed ↔ Violated check_91177504fb57_13 e :=
  conflict_iff _ _
example : tests check_91177504fb57_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第二十三条（节选）　拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，应当通过听证会、论证会等形式听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_90a8829823c6_23 : Branch := ⟨.dd, "拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的", "", "通过听证会、论证会等形式听取意见", "向制定机关作出书面说明"⟩
theorem rule_90a8829823c6_23 (e) :
    evaluate check_90a8829823c6_23 e = .opposed ↔ Violated check_90a8829823c6_23 e :=
  conflict_iff _ _
example : tests check_90a8829823c6_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第三十二条（节选）　网格化服务管理过程中，相关工作人员不得擅自将履职过程中获得的数据提供给其他组织和个人使用，不得泄露、出售或者非法向其他组织和个人提供知悉的国家秘密、工作秘密、商业秘密、个人信息。
条件下的两项禁止
-/
def check_8b3dcc4daedd_32 : Branch := ⟨.bb, "网格化服务管理过程中", "相关工作人员", "擅自将履职过程中获得的数据提供给其他组织和个人使用", "泄露、出售或者非法向其他组织和个人提供知悉的国家秘密、工作秘密、商业秘密、个人信息"⟩
theorem rule_8b3dcc4daedd_32 (e) :
    evaluate check_8b3dcc4daedd_32 e = .opposed ↔ Violated check_8b3dcc4daedd_32 e :=
  conflict_iff _ _
example : tests check_8b3dcc4daedd_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第八条（节选）　任何单位和个人应当尊重环境卫生作业人员及其劳动，不得妨碍、阻挠其正常作业。
义务与禁止
-/
def check_e48ce5b602c7_8 : Branch := ⟨.db, "", "任何单位和个人", "尊重环境卫生作业人员及其劳动", "妨碍、阻挠其正常作业"⟩
theorem rule_e48ce5b602c7_8 (e) :
    evaluate check_e48ce5b602c7_8 e = .opposed ↔ Violated check_e48ce5b602c7_8 e :=
  conflict_iff _ _
example : tests check_e48ce5b602c7_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第四十六条（节选）　被监督检查的单位或者个人应当予以配合，不得妨碍和阻挠。
义务与禁止
-/
def check_e48ce5b602c7_46 : Branch := ⟨.db, "", "被监督检查的单位或者个人", "予以配合", "妨碍和阻挠"⟩
theorem rule_e48ce5b602c7_46 (e) :
    evaluate check_e48ce5b602c7_46 e = .opposed ↔ Violated check_e48ce5b602c7_46 e :=
  conflict_iff _ _
example : tests check_e48ce5b602c7_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第十八条（节选）　宾馆、饭店、餐馆、单位饭堂等单位不得委托无相应资质条件的单位收集、运输、处理餐厨垃圾，不得将餐厨垃圾直接排入或者粉碎后排入公共水域、厕所、市政管道或者混入其他类型生活垃圾。
两项禁止
-/
def check_6192db53dcf2_18 : Branch := ⟨.bb, "", "宾馆、饭店、餐馆、单位饭堂等单位", "委托无相应资质条件的单位收集、运输、处理餐厨垃圾", "将餐厨垃圾直接排入或者粉碎后排入公共水域、厕所、市政管道或者混入其他类型生活垃圾"⟩
theorem rule_6192db53dcf2_18 (e) :
    evaluate check_6192db53dcf2_18 e = .opposed ↔ Violated check_6192db53dcf2_18 e :=
  conflict_iff _ _
example : tests check_6192db53dcf2_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第十一条（节选）　被征用的设施和场地损毁的，应当给予公平、合理的补偿。
分句条件义务
-/
def check_c983fd148268_11 : Branch := ⟨.d, "被征用的设施和场地损毁的", "", "给予公平、合理的补偿", ""⟩
theorem rule_c983fd148268_11 (e) :
    evaluate check_c983fd148268_11 e = .opposed ↔ Violated check_c983fd148268_11 e :=
  conflict_iff _ _
example : tests check_c983fd148268_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第二十一条（节选）　情况紧急的，应当立即组织群众开展自救、互救等先期处置工作。
分句条件义务
-/
def check_c983fd148268_21 : Branch := ⟨.d, "情况紧急的", "", "立即组织群众开展自救、互救等先期处置工作", ""⟩
theorem rule_c983fd148268_21 (e) :
    evaluate check_c983fd148268_21 e = .opposed ↔ Violated check_c983fd148268_21 e :=
  conflict_iff _ _
example : tests check_c983fd148268_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第二十三条（节选）　使用单位或者个人应当按照合同约定的用途使用土地，不得修建永久性建筑物、构筑物。
义务与禁止
-/
def check_410b59294965_23 : Branch := ⟨.db, "", "使用单位或者个人", "按照合同约定的用途使用土地", "修建永久性建筑物、构筑物"⟩
theorem rule_410b59294965_23 (e) :
    evaluate check_410b59294965_23 e = .opposed ↔ Violated check_410b59294965_23 e :=
  conflict_iff _ _
example : tests check_410b59294965_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第十七条（节选）　设施农业用地不再使用的，必须按照原地类相关要求开展土地复垦复耕工作，并达到耕地数量和质量的规定。
条件下的两项义务
-/
def check_c8a1bde6f8be_17 : Branch := ⟨.dd, "设施农业用地不再使用的", "", "按照原地类相关要求开展土地复垦复耕工作", "达到耕地数量和质量的规定"⟩
theorem rule_c8a1bde6f8be_17 (e) :
    evaluate check_c8a1bde6f8be_17 e = .opposed ↔ Violated check_c8a1bde6f8be_17 e :=
  conflict_iff _ _
example : tests check_c8a1bde6f8be_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第十八条（节选）　在饮用水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_7cddae4f5473_18 : Branch := ⟨.d, "在饮用水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_7cddae4f5473_18 (e) :
    evaluate check_7cddae4f5473_18 e = .opposed ↔ Violated check_7cddae4f5473_18 e :=
  conflict_iff _ _
example : tests check_7cddae4f5473_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
