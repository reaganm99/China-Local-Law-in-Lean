import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第五条（节选）　市人民政府住房与建设、综合执法等环境卫生主管部门负责全市城镇环境卫生管理工作。
直接负责事项
-/
def check_58291c31fa99_5 : Rule := ⟨.direct, "市人民政府住房与建设、综合执法等环境卫生主管部门", "全市城镇环境卫生管理工作"⟩
theorem rule_58291c31fa99_5 (x : Record) :
    assess check_58291c31fa99_5 x = .missing ↔
      x.inScope check_58291c31fa99_5.office check_58291c31fa99_5.matter = .yes ∧
      allocation check_58291c31fa99_5 x = .yes ∧ x.performed check_58291c31fa99_5.office check_58291c31fa99_5.matter = .no :=
  missing_iff _ _
example : tests check_58291c31fa99_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第六条（节选）　市、县（市、区）人民政府卫生健康行政主管部门负责二次供水的卫生监督工作。
直接负责事项
-/
def check_294fc514050a_6 : Rule := ⟨.direct, "市、县（市、区）人民政府卫生健康行政主管部门", "二次供水的卫生监督工作"⟩
theorem rule_294fc514050a_6 (x : Record) :
    assess check_294fc514050a_6 x = .missing ↔
      x.inScope check_294fc514050a_6.office check_294fc514050a_6.matter = .yes ∧
      allocation check_294fc514050a_6 x = .yes ∧ x.performed check_294fc514050a_6.office check_294fc514050a_6.matter = .no :=
  missing_iff _ _
example : tests check_294fc514050a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第五条（节选）　住房和城乡建设主管部门负责房屋建筑及其附属设施建设、市政基础设施建设、园林绿化、装饰装修、建（构）筑物拆除等工程施工和预拌混凝土、预拌砂浆生产等扬尘污染防治监督管理工作。
直接负责事项
-/
def check_c17c298c4dee_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋建筑及其附属设施建设、市政基础设施建设、园林绿化、装饰装修、建（构）筑物拆除等工程施工和预拌混凝土、预拌砂浆生产等扬尘污染防治监督管理工作"⟩
theorem rule_c17c298c4dee_5 (x : Record) :
    assess check_c17c298c4dee_5 x = .missing ↔
      x.inScope check_c17c298c4dee_5.office check_c17c298c4dee_5.matter = .yes ∧
      allocation check_c17c298c4dee_5 x = .yes ∧ x.performed check_c17c298c4dee_5.office check_c17c298c4dee_5.matter = .no :=
  missing_iff _ _
example : tests check_c17c298c4dee_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第六条（节选）　市、县（市、区）公安机关交通管理部门负责道路机动车停车管理、道沿石以下停车泊位的施划以及停车场设置的交通影响评价等工作。
直接负责事项
-/
def check_1e93dbdc540a_6 : Rule := ⟨.direct, "市、县（市、区）公安机关交通管理部门", "道路机动车停车管理、道沿石以下停车泊位的施划以及停车场设置的交通影响评价等工作"⟩
theorem rule_1e93dbdc540a_6 (x : Record) :
    assess check_1e93dbdc540a_6 x = .missing ↔
      x.inScope check_1e93dbdc540a_6.office check_1e93dbdc540a_6.matter = .yes ∧
      allocation check_1e93dbdc540a_6 x = .yes ∧ x.performed check_1e93dbdc540a_6.office check_1e93dbdc540a_6.matter = .no :=
  missing_iff _ _
example : tests check_1e93dbdc540a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第五条（节选）　榆林市、神木市人民政府林业和草原、公安、自然资源和规划、生态环境、水利、农业农村、文化和旅游等部门应当按照各自的职责共同做好与红碱淖保护区有关的工作。
职责分工事项
-/
def check_78dccac06942_5 : Rule := ⟨.allocated, "榆林市、神木市人民政府林业和草原、公安、自然资源和规划、生态环境、水利、农业农村、文化和旅游等部门", "共同做好与红碱淖保护区有关的工作"⟩
theorem rule_78dccac06942_5 (x : Record) :
    assess check_78dccac06942_5 x = .missing ↔
      x.inScope check_78dccac06942_5.office check_78dccac06942_5.matter = .yes ∧
      allocation check_78dccac06942_5 x = .yes ∧ x.performed check_78dccac06942_5.office check_78dccac06942_5.matter = .no :=
  missing_iff _ _
example : tests check_78dccac06942_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第五条（节选）　市、县（市、区）文化和旅游主管部门负责本行政区域内陕北民歌保护传承发展工作。
直接负责事项
-/
def check_ec45eede29ec_5 : Rule := ⟨.direct, "市、县（市、区）文化和旅游主管部门", "本行政区域内陕北民歌保护传承发展工作"⟩
theorem rule_ec45eede29ec_5 (x : Record) :
    assess check_ec45eede29ec_5 x = .missing ↔
      x.inScope check_ec45eede29ec_5.office check_ec45eede29ec_5.matter = .yes ∧
      allocation check_ec45eede29ec_5 x = .yes ∧ x.performed check_ec45eede29ec_5.office check_ec45eede29ec_5.matter = .no :=
  missing_iff _ _
example : tests check_ec45eede29ec_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
