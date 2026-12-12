import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第十九条（节选）　公共资源交易竞争主体和其他利害关系人认为交易文件、交易过程、交易结果侵害了自身合法权益的，可以依法以书面形式向公共资源交易项目单位提出异议或者质疑。
条件许可行为
-/
def check_93f837e9c1b0_19 : Rule := ⟨.may, some "公共资源交易竞争主体和其他利害关系人认为交易文件、交易过程、交易结果侵害了自身合法权益的", none, "依法以书面形式向公共资源交易项目单位提出异议或者质疑"⟩
theorem rule_93f837e9c1b0_19 (x : Request) :
    basis check_93f837e9c1b0_19 x = .allowed ↔ established check_93f837e9c1b0_19 x :=
  basis_iff check_93f837e9c1b0_19 x
example : tests check_93f837e9c1b0_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第八条（节选）　村民委员会可以通过一事一议方式筹集资金用于本村农村生活垃圾的清扫、分类、投放、收集等工作。
主体许可行为
-/
def check_409e03e541f8_8 : Rule := ⟨.may, none, some "村民委员会", "通过一事一议方式筹集资金用于本村农村生活垃圾的清扫、分类、投放、收集等工作"⟩
theorem rule_409e03e541f8_8 (x : Request) :
    basis check_409e03e541f8_8 x = .allowed ↔ established check_409e03e541f8_8 x :=
  basis_iff check_409e03e541f8_8 x
example : tests check_409e03e541f8_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第二十二条（节选）　保护责任人承担维护、修缮费用确有困难的，可以向市、县、区人民政府申请资金补助；
条件许可行为
-/
def check_453af2a7422d_22 : Rule := ⟨.may, some "保护责任人承担维护、修缮费用确有困难的", none, "向市、县、区人民政府申请资金补助"⟩
theorem rule_453af2a7422d_22 (x : Request) :
    basis check_453af2a7422d_22 x = .allowed ↔ established check_453af2a7422d_22 x :=
  basis_iff check_453af2a7422d_22 x
example : tests check_453af2a7422d_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第五十七条（节选）　市人民代表大会有关专门委员会或者常务委员会工作机构、办事机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_8197d3d17f94_57 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会或者常务委员会工作机构、办事机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_8197d3d17f94_57 (x : Request) :
    basis check_8197d3d17f94_57 x = .allowed ↔ established check_8197d3d17f94_57 x :=
  basis_iff check_8197d3d17f94_57 x
example : tests check_8197d3d17f94_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第六十六条（节选）　市人民政府和市人民代表大会各专门委员会可以向市人民代表大会常务委员会提出地方性法规解释要求或者提出相关法规案。
主体许可行为
-/
def check_8197d3d17f94_66 : Rule := ⟨.may, none, some "市人民政府和市人民代表大会各专门委员会", "向市人民代表大会常务委员会提出地方性法规解释要求或者提出相关法规案"⟩
theorem rule_8197d3d17f94_66 (x : Request) :
    basis check_8197d3d17f94_66 x = .allowed ↔ established check_8197d3d17f94_66 x :=
  basis_iff check_8197d3d17f94_66 x
example : tests check_8197d3d17f94_66 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第二十三条（节选）　市、县、区基层网格化服务管理主管部门在实施考核评价时，可以委托第三方机构对网格员、网格联动部门、网格服务单位开展满意度调查。
条件许可行为
-/
def check_049aef27d1f1_23 : Rule := ⟨.may, some "市、县、区基层网格化服务管理主管部门在实施考核评价时", none, "委托第三方机构对网格员、网格联动部门、网格服务单位开展满意度调查"⟩
theorem rule_049aef27d1f1_23 (x : Request) :
    basis check_049aef27d1f1_23 x = .allowed ↔ established check_049aef27d1f1_23 x :=
  basis_iff check_049aef27d1f1_23 x
example : tests check_049aef27d1f1_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第二十一条（节选）　任何单位和个人有权对不文明行为予以劝阻、投诉和举报。
主体权利行使
-/
def check_1c24497c05ff_21 : Rule := ⟨.right, none, some "任何单位和个人", "对不文明行为予以劝阻、投诉和举报"⟩
theorem rule_1c24497c05ff_21 (x : Request) :
    basis check_1c24497c05ff_21 x = .entitled ↔ established check_1c24497c05ff_21 x :=
  basis_iff check_1c24497c05ff_21 x
example : tests check_1c24497c05ff_21 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第二十三条（节选）　新闻媒体、社会团体以及其他社会组织、公民有权对重点排污单位的信息公开情况进行监督。
主体权利行使
-/
def check_64efa20cae60_23 : Rule := ⟨.right, none, some "新闻媒体、社会团体以及其他社会组织、公民", "对重点排污单位的信息公开情况进行监督"⟩
theorem rule_64efa20cae60_23 (x : Request) :
    basis check_64efa20cae60_23 x = .entitled ↔ established check_64efa20cae60_23 x :=
  basis_iff check_64efa20cae60_23 x
example : tests check_64efa20cae60_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
