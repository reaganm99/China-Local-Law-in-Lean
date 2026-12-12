import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第三十条（节选）　对于个别成果产出周期较长的，可以采取阶段性评估和后评估相结合的方式进行评估。
条件许可行为
-/
def check_34d62b761880_30 : Rule := ⟨.may, some "对于个别成果产出周期较长的", none, "采取阶段性评估和后评估相结合的方式进行评估"⟩
theorem rule_34d62b761880_30 (x : Request) :
    basis check_34d62b761880_30 x = .allowed ↔ established check_34d62b761880_30 x :=
  basis_iff check_34d62b761880_30 x
example : tests check_34d62b761880_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第三十三条（节选）　国有企业可以采用年薪制、协议工资制等方式引进高层次人才和高技能人才。
主体许可行为
-/
def check_34d62b761880_33 : Rule := ⟨.may, none, some "国有企业", "采用年薪制、协议工资制等方式引进高层次人才和高技能人才"⟩
theorem rule_34d62b761880_33 (x : Request) :
    basis check_34d62b761880_33 x = .allowed ↔ established check_34d62b761880_33 x :=
  basis_iff check_34d62b761880_33 x
example : tests check_34d62b761880_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第五条（节选）　遇有特殊需要时，可以临时召集常务委员会会议。
条件许可行为
-/
def check_f389d2a4726d_5 : Rule := ⟨.may, some "遇有特殊需要时", none, "临时召集常务委员会会议"⟩
theorem rule_f389d2a4726d_5 (x : Request) :
    basis check_f389d2a4726d_5 x = .allowed ↔ established check_f389d2a4726d_5 x :=
  basis_iff check_f389d2a4726d_5 x
example : tests check_f389d2a4726d_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第五十三条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_cad2e06e1f75_53 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_cad2e06e1f75_53 (x : Request) :
    basis check_cad2e06e1f75_53 x = .allowed ↔ established check_cad2e06e1f75_53 x :=
  basis_iff check_cad2e06e1f75_53 x
example : tests check_cad2e06e1f75_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第二十一条（节选）　在筹备组开展筹备工作过程中业主代表无正当理由三次不参加筹备工作的，街道办事处、乡镇人民政府可以组织业主在候补代表中重新确定业主代表。
条件许可行为
-/
def check_60b93c32470a_21 : Rule := ⟨.may, some "在筹备组开展筹备工作过程中业主代表无正当理由三次不参加筹备工作的", some "街道办事处、乡镇人民政府", "组织业主在候补代表中重新确定业主代表"⟩
theorem rule_60b93c32470a_21 (x : Request) :
    basis check_60b93c32470a_21 x = .allowed ↔ established check_60b93c32470a_21 x :=
  basis_iff check_60b93c32470a_21 x
example : tests check_60b93c32470a_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第三十四条（节选）　业主大会、业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_60b93c32470a_34 : Rule := ⟨.may, some "业主大会、业主委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_60b93c32470a_34 (x : Request) :
    basis check_60b93c32470a_34 x = .allowed ↔ established check_60b93c32470a_34 x :=
  basis_iff check_60b93c32470a_34 x
example : tests check_60b93c32470a_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第六条（节选）　房屋征收部门可以委托房屋征收实施单位承担房屋征收与补偿的具体工作。
主体许可行为
-/
def check_bd5c2bb2fe08_6 : Rule := ⟨.may, none, some "房屋征收部门", "委托房屋征收实施单位承担房屋征收与补偿的具体工作"⟩
theorem rule_bd5c2bb2fe08_6 (x : Request) :
    basis check_bd5c2bb2fe08_6 x = .allowed ↔ established check_bd5c2bb2fe08_6 x :=
  basis_iff check_bd5c2bb2fe08_6 x
example : tests check_bd5c2bb2fe08_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第六十二条（节选）　有关的专门委员会、常务委员会工作机构可以组织对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_1eeca84e8c15_62 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会工作机构", "组织对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_1eeca84e8c15_62 (x : Request) :
    basis check_1eeca84e8c15_62 x = .allowed ↔ established check_1eeca84e8c15_62 x :=
  basis_iff check_1eeca84e8c15_62 x
example : tests check_1eeca84e8c15_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
