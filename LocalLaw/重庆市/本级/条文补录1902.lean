import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第五十八条（节选）　支持创新主体按照规定提高间接费用比例和扩大劳务费开支范围，赋予科研人员更大的科研经费使用权。
政策表述与事项
-/
def check_5d8cb914bc4c_58 : Rule := ⟨"", [.support], .none, "创新主体按照规定提高间接费用比例和扩大劳务费开支范围，赋予科研人员更大的科研经费使用权"⟩
theorem rule_5d8cb914bc4c_58 (e : Evidence) (cs : List Claim) :
    review check_5d8cb914bc4c_58 e cs = .matchesText ↔ applies check_5d8cb914bc4c_58 e cs :=
  matches_iff check_5d8cb914bc4c_58 e cs
example : tests check_5d8cb914bc4c_58 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第六十一条（节选）　支持符合条件的科技型企业发行债券，开展知识产权证券化融资。
政策表述与资格
-/
def check_5d8cb914bc4c_61 : Rule := ⟨"", [.support], .qualification "符合条件的", "科技型企业发行债券，开展知识产权证券化融资"⟩
theorem rule_5d8cb914bc4c_61 (e : Evidence) (cs : List Claim) :
    review check_5d8cb914bc4c_61 e cs = .matchesText ↔ applies check_5d8cb914bc4c_61 e cs :=
  matches_iff check_5d8cb914bc4c_61 e cs
example : tests check_5d8cb914bc4c_61 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第七条（节选）　鼓励和支持社会组织、个人参与精神卫生相关工作，开展专业化、多层次的精神卫生志愿服务和慈善活动，兴建精神卫生公益设施。
政策表述与事项
-/
def check_a2c7177e9fd0_7 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、个人参与精神卫生相关工作，开展专业化、多层次的精神卫生志愿服务和慈善活动，兴建精神卫生公益设施"⟩
theorem rule_a2c7177e9fd0_7 (e : Evidence) (cs : List Claim) :
    review check_a2c7177e9fd0_7 e cs = .matchesText ↔ applies check_a2c7177e9fd0_7 e cs :=
  matches_iff check_a2c7177e9fd0_7 e cs
example : tests check_a2c7177e9fd0_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第十二条（节选）　鼓励居民委员会、村民委员会、老年人组织以及其它组织，对敬老、养老、助老的先进典型子女和家庭进行表彰，弘扬中华民族传统美德。
政策表述与事项
-/
def check_829fc067c267_12 : Rule := ⟨"", [.encourage], .none, "居民委员会、村民委员会、老年人组织以及其它组织，对敬老、养老、助老的先进典型子女和家庭进行表彰，弘扬中华民族传统美德"⟩
theorem rule_829fc067c267_12 (e : Evidence) (cs : List Claim) :
    review check_829fc067c267_12 e cs = .matchesText ↔ applies check_829fc067c267_12 e cs :=
  matches_iff check_829fc067c267_12 e cs
example : tests check_829fc067c267_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第四十六条（节选）　鼓励通过基本公共卫生服务项目，每年为六十五周岁以上老年人，免费提供包括体检在内的健康管理服务。
政策表述与事项
-/
def check_829fc067c267_46 : Rule := ⟨"", [.encourage], .none, "通过基本公共卫生服务项目，每年为六十五周岁以上老年人，免费提供包括体检在内的健康管理服务"⟩
theorem rule_829fc067c267_46 (e : Evidence) (cs : List Claim) :
    review check_829fc067c267_46 e cs = .matchesText ↔ applies check_829fc067c267_46 e cs :=
  matches_iff check_829fc067c267_46 e cs
example : tests check_829fc067c267_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第五十五条（节选）　鼓励律师事务所、公证机构、司法鉴定机构、基层法律服务所对经济困难的老年人减免法律服务费用，对行动不便、患病残疾的老年人实行电话或者网上预约，上门服务。
政策表述与事项
-/
def check_829fc067c267_55 : Rule := ⟨"", [.encourage], .none, "律师事务所、公证机构、司法鉴定机构、基层法律服务所对经济困难的老年人减免法律服务费用，对行动不便、患病残疾的老年人实行电话或者网上预约，上门服务"⟩
theorem rule_829fc067c267_55 (e : Evidence) (cs : List Claim) :
    review check_829fc067c267_55 e cs = .matchesText ↔ applies check_829fc067c267_55 e cs :=
  matches_iff check_829fc067c267_55 e cs
example : tests check_829fc067c267_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第二十五条（节选）　鼓励红十字会、慈善组织、志愿者等社会力量在人民政府统筹安排下，向被转移人员提供心理疏导、发放救灾物资等服务，帮助缓解心理压力，提高救助保障水平。
政策表述与事项
-/
def check_7204e72cd1df_25 : Rule := ⟨"", [.encourage], .none, "红十字会、慈善组织、志愿者等社会力量在人民政府统筹安排下，向被转移人员提供心理疏导、发放救灾物资等服务，帮助缓解心理压力，提高救助保障水平"⟩
theorem rule_7204e72cd1df_25 (e : Evidence) (cs : List Claim) :
    review check_7204e72cd1df_25 e cs = .matchesText ↔ applies check_7204e72cd1df_25 e cs :=
  matches_iff check_7204e72cd1df_25 e cs
example : tests check_7204e72cd1df_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第七条（节选）　鼓励、支持节能科学技术的研究、开发、示范和推广，促进节能科学技术进步和成果转化。
政策表述与事项
-/
def check_e23e4cd68bef_7 : Rule := ⟨"", [.encourage, .support], .none, "节能科学技术的研究、开发、示范和推广，促进节能科学技术进步和成果转化"⟩
theorem rule_e23e4cd68bef_7 (e : Evidence) (cs : List Claim) :
    review check_e23e4cd68bef_7 e cs = .matchesText ↔ applies check_e23e4cd68bef_7 e cs :=
  matches_iff check_e23e4cd68bef_7 e cs
example : tests check_e23e4cd68bef_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第三十五条（节选）　鼓励、支持用能单位通过电力需求侧管理、合同能源管理、设备融资租赁等市场机制推动技术改造和更新，降低能耗，节约能源。
政策表述与事项
-/
def check_e23e4cd68bef_35 : Rule := ⟨"", [.encourage, .support], .none, "用能单位通过电力需求侧管理、合同能源管理、设备融资租赁等市场机制推动技术改造和更新，降低能耗，节约能源"⟩
theorem rule_e23e4cd68bef_35 (e : Evidence) (cs : List Claim) :
    review check_e23e4cd68bef_35 e cs = .matchesText ↔ applies check_e23e4cd68bef_35 e cs :=
  matches_iff check_e23e4cd68bef_35 e cs
example : tests check_e23e4cd68bef_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第十八条（节选）　鼓励民营企业招聘工作人员时，优先录用见义勇为人员或者因见义勇为死亡、致残人员的配偶、子女、父母。
政策表述与事项
-/
def check_96d0ed89e8f3_18 : Rule := ⟨"", [.encourage], .none, "民营企业招聘工作人员时，优先录用见义勇为人员或者因见义勇为死亡、致残人员的配偶、子女、父母"⟩
theorem rule_96d0ed89e8f3_18 (e : Evidence) (cs : List Claim) :
    review check_96d0ed89e8f3_18 e cs = .matchesText ↔ applies check_96d0ed89e8f3_18 e cs :=
  matches_iff check_96d0ed89e8f3_18 e cs
example : tests check_96d0ed89e8f3_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第十五条（节选）　鼓励在轨道交通建设中采用技术成熟、经济适用的新技术、新材料、新工艺和新设备，稳妥有序扩展创新应用场景，提升智能化、绿色化水平。
政策表述与事项
-/
def check_ffbbccced29c_15 : Rule := ⟨"", [.encourage], .none, "在轨道交通建设中采用技术成熟、经济适用的新技术、新材料、新工艺和新设备，稳妥有序扩展创新应用场景，提升智能化、绿色化水平"⟩
theorem rule_ffbbccced29c_15 (e : Evidence) (cs : List Claim) :
    review check_ffbbccced29c_15 e cs = .matchesText ↔ applies check_ffbbccced29c_15 e cs :=
  matches_iff check_ffbbccced29c_15 e cs
example : tests check_ffbbccced29c_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第七条（节选）　鼓励单位和个人在公安机关交通管理部门的组织下，提供志愿服务，协助维护道路交通秩序。
政策表述与事项
-/
def check_01e10a361e8c_7 : Rule := ⟨"", [.encourage], .none, "单位和个人在公安机关交通管理部门的组织下，提供志愿服务，协助维护道路交通秩序"⟩
theorem rule_01e10a361e8c_7 (e : Evidence) (cs : List Claim) :
    review check_01e10a361e8c_7 e cs = .matchesText ↔ applies check_01e10a361e8c_7 e cs :=
  matches_iff check_01e10a361e8c_7 e cs
example : tests check_01e10a361e8c_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第十条（节选）　鼓励客运班线经营者开展班车客运定制服务，依法按照旅客需求灵活确定发车时间、上下旅客地点。
政策表述与事项
-/
def check_054a00526d21_10 : Rule := ⟨"", [.encourage], .none, "客运班线经营者开展班车客运定制服务，依法按照旅客需求灵活确定发车时间、上下旅客地点"⟩
theorem rule_054a00526d21_10 (e : Evidence) (cs : List Claim) :
    review check_054a00526d21_10 e cs = .matchesText ↔ applies check_054a00526d21_10 e cs :=
  matches_iff check_054a00526d21_10 e cs
example : tests check_054a00526d21_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第十五条（节选）　鼓励以安全服务质量、信用评价结果为重要依据，通过招标等方式投放巡游出租汽车车辆经营权。
政策表述与事项
-/
def check_054a00526d21_15 : Rule := ⟨"", [.encourage], .none, "以安全服务质量、信用评价结果为重要依据，通过招标等方式投放巡游出租汽车车辆经营权"⟩
theorem rule_054a00526d21_15 (e : Evidence) (cs : List Claim) :
    review check_054a00526d21_15 e cs = .matchesText ↔ applies check_054a00526d21_15 e cs :=
  matches_iff check_054a00526d21_15 e cs
example : tests check_054a00526d21_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第四十三条（节选）　鼓励多个经营快递业务的企业共享末端服务设施，为用户提供便捷的快递末端服务。
政策表述与事项
-/
def check_579a902cfc87_43 : Rule := ⟨"", [.encourage], .none, "多个经营快递业务的企业共享末端服务设施，为用户提供便捷的快递末端服务"⟩
theorem rule_579a902cfc87_43 (e : Evidence) (cs : List Claim) :
    review check_579a902cfc87_43 e cs = .matchesText ↔ applies check_579a902cfc87_43 e cs :=
  matches_iff check_579a902cfc87_43 e cs
example : tests check_579a902cfc87_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第八条（节选）　鼓励和支持高等院校、科研院所和企事业单位等开展防震减灾科学技术研究，逐步提高防震减灾科学技术研究经费投入，推广应用先进的科学技术成果。
政策表述与事项
-/
def check_552d0ab6a9d8_8 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研院所和企事业单位等开展防震减灾科学技术研究，逐步提高防震减灾科学技术研究经费投入，推广应用先进的科学技术成果"⟩
theorem rule_552d0ab6a9d8_8 (e : Evidence) (cs : List Claim) :
    review check_552d0ab6a9d8_8 e cs = .matchesText ↔ applies check_552d0ab6a9d8_8 e cs :=
  matches_iff check_552d0ab6a9d8_8 e cs
example : tests check_552d0ab6a9d8_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第四条（节选）　鼓励和支持青年开展电子商务、文化创意、旅游休闲、健康养老、物流配送、餐饮零售、家政服务等就业导向型创业，以创业带动就业。
政策表述与事项
-/
def check_ea51b41c1ea1_4 : Rule := ⟨"", [.encourage, .support], .none, "青年开展电子商务、文化创意、旅游休闲、健康养老、物流配送、餐饮零售、家政服务等就业导向型创业，以创业带动就业"⟩
theorem rule_ea51b41c1ea1_4 (e : Evidence) (cs : List Claim) :
    review check_ea51b41c1ea1_4 e cs = .matchesText ↔ applies check_ea51b41c1ea1_4 e cs :=
  matches_iff check_ea51b41c1ea1_4 e cs
example : tests check_ea51b41c1ea1_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第十三条（节选）　鼓励高等学校、科研机构、企业等建设的各类创业载体面向创业青年开放一定比例的优惠或者免费创业空间，并结合自身优势提供创业配套服务。
政策表述与事项
-/
def check_ea51b41c1ea1_13 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构、企业等建设的各类创业载体面向创业青年开放一定比例的优惠或者免费创业空间，并结合自身优势提供创业配套服务"⟩
theorem rule_ea51b41c1ea1_13 (e : Evidence) (cs : List Claim) :
    review check_ea51b41c1ea1_13 e cs = .matchesText ↔ applies check_ea51b41c1ea1_13 e cs :=
  matches_iff check_ea51b41c1ea1_13 e cs
example : tests check_ea51b41c1ea1_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第二十三条（节选）　支持创业青年参与国际交流合作，为创业青年提供国（境）外投资、开拓国际市场等方面的指导与服务；
政策表述与事项
-/
def check_ea51b41c1ea1_23 : Rule := ⟨"", [.support], .none, "创业青年参与国际交流合作，为创业青年提供国（境）外投资、开拓国际市场等方面的指导与服务"⟩
theorem rule_ea51b41c1ea1_23 (e : Evidence) (cs : List Claim) :
    review check_ea51b41c1ea1_23 e cs = .matchesText ↔ applies check_ea51b41c1ea1_23 e cs :=
  matches_iff check_ea51b41c1ea1_23 e cs
example : tests check_ea51b41c1ea1_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第二十四条（节选）　鼓励申办国家级创新创业赛事活动，吸引优秀青年创业项目和人才留渝来渝。
政策表述与事项
-/
def check_ea51b41c1ea1_24 : Rule := ⟨"", [.encourage], .none, "申办国家级创新创业赛事活动，吸引优秀青年创业项目和人才留渝来渝"⟩
theorem rule_ea51b41c1ea1_24 (e : Evidence) (cs : List Claim) :
    review check_ea51b41c1ea1_24 e cs = .matchesText ↔ applies check_ea51b41c1ea1_24 e cs :=
  matches_iff check_ea51b41c1ea1_24 e cs
example : tests check_ea51b41c1ea1_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第三十四条（节选）　鼓励公民、法人和其他组织将其所有的非物质文化遗产资料和实物捐赠给政府设立的文化机构收藏，或者委托政府设立的文化机构保管或者展出。
政策表述与事项
-/
def check_004e049e1fa0_34 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织将其所有的非物质文化遗产资料和实物捐赠给政府设立的文化机构收藏，或者委托政府设立的文化机构保管或者展出"⟩
theorem rule_004e049e1fa0_34 (e : Evidence) (cs : List Claim) :
    review check_004e049e1fa0_34 e cs = .matchesText ↔ applies check_004e049e1fa0_34 e cs :=
  matches_iff check_004e049e1fa0_34 e cs
example : tests check_004e049e1fa0_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第九条（节选）　支持火锅产业相关企业开展火锅食品原料初加工、精深加工和综合利用加工，推动制作技术改造升级，加强新型非热加工、锁鲜等技术的研发应用。
政策表述与事项
-/
def check_e17ec1af8ed5_9 : Rule := ⟨"", [.support], .none, "火锅产业相关企业开展火锅食品原料初加工、精深加工和综合利用加工，推动制作技术改造升级，加强新型非热加工、锁鲜等技术的研发应用"⟩
theorem rule_e17ec1af8ed5_9 (e : Evidence) (cs : List Claim) :
    review check_e17ec1af8ed5_9 e cs = .matchesText ↔ applies check_e17ec1af8ed5_9 e cs :=
  matches_iff check_e17ec1af8ed5_9 e cs
example : tests check_e17ec1af8ed5_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第十一条（节选）　鼓励火锅产业经营者创新定制化、主题化消费业态，拓展直播电商、在线展览、美食品鉴等营销方式，发展外卖配送服务模式，推动餐饮服务线上线下融合。
政策表述与事项
-/
def check_e17ec1af8ed5_11 : Rule := ⟨"", [.encourage], .none, "火锅产业经营者创新定制化、主题化消费业态，拓展直播电商、在线展览、美食品鉴等营销方式，发展外卖配送服务模式，推动餐饮服务线上线下融合"⟩
theorem rule_e17ec1af8ed5_11 (e : Evidence) (cs : List Claim) :
    review check_e17ec1af8ed5_11 e cs = .matchesText ↔ applies check_e17ec1af8ed5_11 e cs :=
  matches_iff check_e17ec1af8ed5_11 e cs
example : tests check_e17ec1af8ed5_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第十三条（节选）　本市支持重庆火锅产业经营者等与高等学校、科研机构合作，开展火锅产业相关技术科研攻关，促进科研成果高效转化应用，推动底料、菜品、设施设备、器皿餐具和商业模式等创新。
政策表述与事项
-/
def check_e17ec1af8ed5_13 : Rule := ⟨"本市", [.support], .none, "重庆火锅产业经营者等与高等学校、科研机构合作，开展火锅产业相关技术科研攻关，促进科研成果高效转化应用，推动底料、菜品、设施设备、器皿餐具和商业模式等创新"⟩
theorem rule_e17ec1af8ed5_13 (e : Evidence) (cs : List Claim) :
    review check_e17ec1af8ed5_13 e cs = .matchesText ↔ applies check_e17ec1af8ed5_13 e cs :=
  matches_iff check_e17ec1af8ed5_13 e cs
example : tests check_e17ec1af8ed5_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第十七条（节选）　鼓励重庆火锅产业经营者加强区域合作、产业协作，开展技术与文化交流，推动火锅产业资源共享、创新协同、开放发展。
政策表述与事项
-/
def check_e17ec1af8ed5_17 : Rule := ⟨"", [.encourage], .none, "重庆火锅产业经营者加强区域合作、产业协作，开展技术与文化交流，推动火锅产业资源共享、创新协同、开放发展"⟩
theorem rule_e17ec1af8ed5_17 (e : Evidence) (cs : List Claim) :
    review check_e17ec1af8ed5_17 e cs = .matchesText ↔ applies check_e17ec1af8ed5_17 e cs :=
  matches_iff check_e17ec1af8ed5_17 e cs
example : tests check_e17ec1af8ed5_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第十九条（节选）　鼓励社会力量通过资本、技术、项目、服务等方式，参与火锅产业发展促进相关工作。
政策表述与事项
-/
def check_e17ec1af8ed5_19 : Rule := ⟨"", [.encourage], .none, "社会力量通过资本、技术、项目、服务等方式，参与火锅产业发展促进相关工作"⟩
theorem rule_e17ec1af8ed5_19 (e : Evidence) (cs : List Claim) :
    review check_e17ec1af8ed5_19 e cs = .matchesText ↔ applies check_e17ec1af8ed5_19 e cs :=
  matches_iff check_e17ec1af8ed5_19 e cs
example : tests check_e17ec1af8ed5_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
