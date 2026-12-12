import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第二十五条（节选）　鼓励社会资本参与古梨树的保护利用，促进古梨树集中养护、统一管理。
政策表述与事项
-/
def check_452a65d7b3fd_25 : Rule := ⟨"", [.encourage], .none, "社会资本参与古梨树的保护利用，促进古梨树集中养护、统一管理"⟩
theorem rule_452a65d7b3fd_25 (e : Evidence) (cs : List Claim) :
    review check_452a65d7b3fd_25 e cs = .matchesText ↔ applies check_452a65d7b3fd_25 e cs :=
  matches_iff check_452a65d7b3fd_25 e cs
example : tests check_452a65d7b3fd_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第二十三条（节选）　支持社会力量建立远程居家照护服务系统，为居家老年人提供助餐、助医、助急等服务。
政策表述与事项
-/
def check_e0f019f0edb5_23 : Rule := ⟨"", [.support], .none, "社会力量建立远程居家照护服务系统，为居家老年人提供助餐、助医、助急等服务"⟩
theorem rule_e0f019f0edb5_23 (e : Evidence) (cs : List Claim) :
    review check_e0f019f0edb5_23 e cs = .matchesText ↔ applies check_e0f019f0edb5_23 e cs :=
  matches_iff check_e0f019f0edb5_23 e cs
example : tests check_e0f019f0edb5_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第三十四条（节选）　鼓励医疗卫生机构运用先进技术为入住养老机构的老年人进行远程医疗会诊，开通预约就诊、康复病床便捷通道，发生的医疗费用，按照医保规定结算。
政策表述与事项
-/
def check_e0f019f0edb5_34 : Rule := ⟨"", [.encourage], .none, "医疗卫生机构运用先进技术为入住养老机构的老年人进行远程医疗会诊，开通预约就诊、康复病床便捷通道，发生的医疗费用，按照医保规定结算"⟩
theorem rule_e0f019f0edb5_34 (e : Evidence) (cs : List Claim) :
    review check_e0f019f0edb5_34 e cs = .matchesText ↔ applies check_e0f019f0edb5_34 e cs :=
  matches_iff check_e0f019f0edb5_34 e cs
example : tests check_e0f019f0edb5_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第三十八条（节选）　鼓励基层医疗卫生机构与居家社区养老服务机构在设施设备、人员、服务等方面开展合作共建，为老年人提供医疗、护理、康复、家庭病床等服务。
政策表述与事项
-/
def check_e0f019f0edb5_38 : Rule := ⟨"", [.encourage], .none, "基层医疗卫生机构与居家社区养老服务机构在设施设备、人员、服务等方面开展合作共建，为老年人提供医疗、护理、康复、家庭病床等服务"⟩
theorem rule_e0f019f0edb5_38 (e : Evidence) (cs : List Claim) :
    review check_e0f019f0edb5_38 e cs = .matchesText ↔ applies check_e0f019f0edb5_38 e cs :=
  matches_iff check_e0f019f0edb5_38 e cs
example : tests check_e0f019f0edb5_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第三十九条（节选）　支持医疗卫生机构为老年人提供中医健康咨询评估、干预调理、随访管理等服务，并与养老机构开展合作，提供中医药服务。
政策表述与事项
-/
def check_e0f019f0edb5_39 : Rule := ⟨"", [.support], .none, "医疗卫生机构为老年人提供中医健康咨询评估、干预调理、随访管理等服务，并与养老机构开展合作，提供中医药服务"⟩
theorem rule_e0f019f0edb5_39 (e : Evidence) (cs : List Claim) :
    review check_e0f019f0edb5_39 e cs = .matchesText ↔ applies check_e0f019f0edb5_39 e cs :=
  matches_iff check_e0f019f0edb5_39 e cs
example : tests check_e0f019f0edb5_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第六条（节选）　鼓励按照城乡公共汽车客运一体化的要求，向周边的农村、学校、旅游景点、工业园区等延伸公共汽车客运线路。
政策表述与事项
-/
def check_22902c37acd9_6 : Rule := ⟨"", [.encourage], .none, "按照城乡公共汽车客运一体化的要求，向周边的农村、学校、旅游景点、工业园区等延伸公共汽车客运线路"⟩
theorem rule_22902c37acd9_6 (e : Evidence) (cs : List Claim) :
    review check_22902c37acd9_6 e cs = .matchesText ↔ applies check_22902c37acd9_6 e cs :=
  matches_iff check_22902c37acd9_6 e cs
example : tests check_22902c37acd9_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第七条（节选）　鼓励公共汽车客运行业开展爱岗敬业、明礼诚信等各类文明服务和安全技术竞赛，表彰奖励先进线路、班组、车辆和个人。
政策表述与事项
-/
def check_22902c37acd9_7 : Rule := ⟨"", [.encourage], .none, "公共汽车客运行业开展爱岗敬业、明礼诚信等各类文明服务和安全技术竞赛，表彰奖励先进线路、班组、车辆和个人"⟩
theorem rule_22902c37acd9_7 (e : Evidence) (cs : List Claim) :
    review check_22902c37acd9_7 e cs = .matchesText ↔ applies check_22902c37acd9_7 e cs :=
  matches_iff check_22902c37acd9_7 e cs
example : tests check_22902c37acd9_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第三十七条（节选）　鼓励巡游车经营者通过电信、互联网等电召服务方式提供运营服务，拓宽服务功能，方便公众乘车。
政策表述与事项
-/
def check_b5f79c8eeb78_37 : Rule := ⟨"", [.encourage], .none, "巡游车经营者通过电信、互联网等电召服务方式提供运营服务，拓宽服务功能，方便公众乘车"⟩
theorem rule_b5f79c8eeb78_37 (e : Evidence) (cs : List Claim) :
    review check_b5f79c8eeb78_37 e cs = .matchesText ↔ applies check_b5f79c8eeb78_37 e cs :=
  matches_iff check_b5f79c8eeb78_37 e cs
example : tests check_b5f79c8eeb78_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第八条（节选）　鼓励文明城市宣传与城市文化相结合，提升城市文化底蕴。
政策表述与事项
-/
def check_24ab4220355f_8 : Rule := ⟨"", [.encourage], .none, "文明城市宣传与城市文化相结合，提升城市文化底蕴"⟩
theorem rule_24ab4220355f_8 (e : Evidence) (cs : List Claim) :
    review check_24ab4220355f_8 e cs = .matchesText ↔ applies check_24ab4220355f_8 e cs :=
  matches_iff check_24ab4220355f_8 e cs
example : tests check_24ab4220355f_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第三十一条（节选）　倡导按需点餐、适量取餐，将剩余菜品打包。
政策表述与事项
-/
def check_24ab4220355f_31 : Rule := ⟨"", [.advocate], .none, "按需点餐、适量取餐，将剩余菜品打包"⟩
theorem rule_24ab4220355f_31 (e : Evidence) (cs : List Claim) :
    review check_24ab4220355f_31 e cs = .matchesText ↔ applies check_24ab4220355f_31 e cs :=
  matches_iff check_24ab4220355f_31 e cs
example : tests check_24ab4220355f_31 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第三十二条（节选）　鼓励加大优质网络文化产品供给，优化网络文化服务，推动精神文明建设品牌项目、活动载体向网上延伸拓展。
政策表述与事项
-/
def check_24ab4220355f_32 : Rule := ⟨"", [.encourage], .none, "加大优质网络文化产品供给，优化网络文化服务，推动精神文明建设品牌项目、活动载体向网上延伸拓展"⟩
theorem rule_24ab4220355f_32 (e : Evidence) (cs : List Claim) :
    review check_24ab4220355f_32 e cs = .matchesText ↔ applies check_24ab4220355f_32 e cs :=
  matches_iff check_24ab4220355f_32 e cs
example : tests check_24ab4220355f_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第三十三条（节选）　倡导家庭文明，注重家风家教家训，弘扬孝老爱亲、家庭和睦、勤俭持家的良好风尚。
政策表述与事项
-/
def check_24ab4220355f_33 : Rule := ⟨"", [.advocate], .none, "家庭文明，注重家风家教家训，弘扬孝老爱亲、家庭和睦、勤俭持家的良好风尚"⟩
theorem rule_24ab4220355f_33 (e : Evidence) (cs : List Claim) :
    review check_24ab4220355f_33 e cs = .matchesText ↔ applies check_24ab4220355f_33 e cs :=
  matches_iff check_24ab4220355f_33 e cs
example : tests check_24ab4220355f_33 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第三十四条（节选）　倡导婚事新办、婚嫁文明，抵制高额彩礼。
政策表述与事项
-/
def check_24ab4220355f_34 : Rule := ⟨"", [.advocate], .none, "婚事新办、婚嫁文明，抵制高额彩礼"⟩
theorem rule_24ab4220355f_34 (e : Evidence) (cs : List Claim) :
    review check_24ab4220355f_34 e cs = .matchesText ↔ applies check_24ab4220355f_34 e cs :=
  matches_iff check_24ab4220355f_34 e cs
example : tests check_24ab4220355f_34 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第三十五条（节选）　倡导鼓励网络祭祀、鲜花祭祀、家庭追思会、社区公祭、集体公祭等文明祭祀方式，摒弃殡葬陋习，破除封建迷信，树立尊重生命、绿色文明的祭祀新风。
政策表述与事项
-/
def check_24ab4220355f_35 : Rule := ⟨"", [.advocate, .encourage], .none, "网络祭祀、鲜花祭祀、家庭追思会、社区公祭、集体公祭等文明祭祀方式，摒弃殡葬陋习，破除封建迷信，树立尊重生命、绿色文明的祭祀新风"⟩
theorem rule_24ab4220355f_35 (e : Evidence) (cs : List Claim) :
    review check_24ab4220355f_35 e cs = .matchesText ↔ applies check_24ab4220355f_35 e cs :=
  matches_iff check_24ab4220355f_35 e cs
example : tests check_24ab4220355f_35 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第三十八条（节选）　倡导个人采取适当、有效方式实施见义勇为行为。
政策表述与事项
-/
def check_24ab4220355f_38 : Rule := ⟨"", [.advocate], .none, "个人采取适当、有效方式实施见义勇为行为"⟩
theorem rule_24ab4220355f_38 (e : Evidence) (cs : List Claim) :
    review check_24ab4220355f_38 e cs = .matchesText ↔ applies check_24ab4220355f_38 e cs :=
  matches_iff check_24ab4220355f_38 e cs
example : tests check_24ab4220355f_38 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第九条（节选）　支持气象灾害防御先进技术的推广和应用，加强国内外技术交流与合作，提高气象灾害防御的科技水平。
政策表述与事项
-/
def check_dd3e8bf2a08b_9 : Rule := ⟨"", [.support], .none, "气象灾害防御先进技术的推广和应用，加强国内外技术交流与合作，提高气象灾害防御的科技水平"⟩
theorem rule_dd3e8bf2a08b_9 (e : Evidence) (cs : List Claim) :
    review check_dd3e8bf2a08b_9 e cs = .matchesText ↔ applies check_dd3e8bf2a08b_9 e cs :=
  matches_iff check_dd3e8bf2a08b_9 e cs
example : tests check_dd3e8bf2a08b_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第四十三条（节选）　鼓励广播、电视、报纸、电信等媒体刊播气象防灾减灾公益广告，宣传气象灾害防御法律、法规和科学知识。
政策表述与事项
-/
def check_dd3e8bf2a08b_43 : Rule := ⟨"", [.encourage], .none, "广播、电视、报纸、电信等媒体刊播气象防灾减灾公益广告，宣传气象灾害防御法律、法规和科学知识"⟩
theorem rule_dd3e8bf2a08b_43 (e : Evidence) (cs : List Claim) :
    review check_dd3e8bf2a08b_43 e cs = .matchesText ↔ applies check_dd3e8bf2a08b_43 e cs :=
  matches_iff check_dd3e8bf2a08b_43 e cs
example : tests check_dd3e8bf2a08b_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第五条（节选）　鼓励和支持业主委员会、物业管理委员会、物业服务人根据有关法律和章程设立工会、共青团、妇女组织，发挥群团组织在物业管理中的作用。
政策表述与事项
-/
def check_1688784fbd3c_5 : Rule := ⟨"", [.encourage, .support], .none, "业主委员会、物业管理委员会、物业服务人根据有关法律和章程设立工会、共青团、妇女组织，发挥群团组织在物业管理中的作用"⟩
theorem rule_1688784fbd3c_5 (e : Evidence) (cs : List Claim) :
    review check_1688784fbd3c_5 e cs = .matchesText ↔ applies check_1688784fbd3c_5 e cs :=
  matches_iff check_1688784fbd3c_5 e cs
example : tests check_1688784fbd3c_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第二十六条（节选）　鼓励村（社区）针对就业、社保、医保等民生问题，收集群众诉求，依法协助相关部门开展政策解读，推动惠民政策有效落实。
政策表述与事项
-/
def check_a6cc13ee45bf_26 : Rule := ⟨"", [.encourage], .none, "村（社区）针对就业、社保、医保等民生问题，收集群众诉求，依法协助相关部门开展政策解读，推动惠民政策有效落实"⟩
theorem rule_a6cc13ee45bf_26 (e : Evidence) (cs : List Claim) :
    review check_a6cc13ee45bf_26 e cs = .matchesText ↔ applies check_a6cc13ee45bf_26 e cs :=
  matches_iff check_a6cc13ee45bf_26 e cs
example : tests check_a6cc13ee45bf_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第十九条（节选）　鼓励和支持企业建立研发机构，运用国内外高新技术和先进适用技术，促进企业技术创新，增强企业核心竞争力。
政策表述与事项
-/
def check_7e245bdd920b_19 : Rule := ⟨"", [.encourage, .support], .none, "企业建立研发机构，运用国内外高新技术和先进适用技术，促进企业技术创新，增强企业核心竞争力"⟩
theorem rule_7e245bdd920b_19 (e : Evidence) (cs : List Claim) :
    review check_7e245bdd920b_19 e cs = .matchesText ↔ applies check_7e245bdd920b_19 e cs :=
  matches_iff check_7e245bdd920b_19 e cs
example : tests check_7e245bdd920b_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第二十条（节选）　鼓励企业与科学技术研究开发机构、高等学校建立产业技术创新战略联盟等形式的合作机制，促进科学技术成果的转化。
政策表述与事项
-/
def check_7e245bdd920b_20 : Rule := ⟨"", [.encourage], .none, "企业与科学技术研究开发机构、高等学校建立产业技术创新战略联盟等形式的合作机制，促进科学技术成果的转化"⟩
theorem rule_7e245bdd920b_20 (e : Evidence) (cs : List Claim) :
    review check_7e245bdd920b_20 e cs = .matchesText ↔ applies check_7e245bdd920b_20 e cs :=
  matches_iff check_7e245bdd920b_20 e cs
example : tests check_7e245bdd920b_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第二十八条（节选）　鼓励各类科研机构按照市场需求，发挥专业优势，从事科学技术研究开发和经营活动，扩大产品出口和创办境外企业。
政策表述与事项
-/
def check_7e245bdd920b_28 : Rule := ⟨"", [.encourage], .none, "各类科研机构按照市场需求，发挥专业优势，从事科学技术研究开发和经营活动，扩大产品出口和创办境外企业"⟩
theorem rule_7e245bdd920b_28 (e : Evidence) (cs : List Claim) :
    review check_7e245bdd920b_28 e cs = .matchesText ↔ applies check_7e245bdd920b_28 e cs :=
  matches_iff check_7e245bdd920b_28 e cs
example : tests check_7e245bdd920b_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第八条（节选）　鼓励社会力量依法投资建设轨道交通，其合法权益受法律保护。
政策表述与事项
-/
def check_2472ad7ec116_8 : Rule := ⟨"", [.encourage], .none, "社会力量依法投资建设轨道交通，其合法权益受法律保护"⟩
theorem rule_2472ad7ec116_8 (e : Evidence) (cs : List Claim) :
    review check_2472ad7ec116_8 e cs = .matchesText ↔ applies check_2472ad7ec116_8 e cs :=
  matches_iff check_2472ad7ec116_8 e cs
example : tests check_2472ad7ec116_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第二十四条（节选）　支持高等学校、职业学校设置与黄河文化保护传承相关的专业或者课程，推动高等学校设立黄河文化研究机构，开展黄河文化系统研究和专业人才培养。
政策表述与事项
-/
def check_e5b7f3e671d2_24 : Rule := ⟨"", [.support], .none, "高等学校、职业学校设置与黄河文化保护传承相关的专业或者课程，推动高等学校设立黄河文化研究机构，开展黄河文化系统研究和专业人才培养"⟩
theorem rule_e5b7f3e671d2_24 (e : Evidence) (cs : List Claim) :
    review check_e5b7f3e671d2_24 e cs = .matchesText ↔ applies check_e5b7f3e671d2_24 e cs :=
  matches_iff check_e5b7f3e671d2_24 e cs
example : tests check_e5b7f3e671d2_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第三十一条（节选）　鼓励、支持公民、法人和其他组织依法通过非遗工坊、文化电商、研学实践等市场化方式，活化利用黄河文化资源，发展黄河文化创意产业，培育具有区域影响力的文化创意品牌，开发具有黄河文化特色的旅游文创产品、纪念品。
政策表述与事项
-/
def check_e5b7f3e671d2_31 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织依法通过非遗工坊、文化电商、研学实践等市场化方式，活化利用黄河文化资源，发展黄河文化创意产业，培育具有区域影响力的文化创意品牌，开发具有黄河文化特色的旅游文创产品、纪念品"⟩
theorem rule_e5b7f3e671d2_31 (e : Evidence) (cs : List Claim) :
    review check_e5b7f3e671d2_31 e cs = .matchesText ↔ applies check_e5b7f3e671d2_31 e cs :=
  matches_iff check_e5b7f3e671d2_31 e cs
example : tests check_e5b7f3e671d2_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第三十四条（节选）　支持县（区）人民政府与三市（州）同级人民政府开展资源共享、信息互通、联合策展、宣传推广等常态化协作，协同推动黄河文化保护传承弘扬工作。
政策表述与事项
-/
def check_e5b7f3e671d2_34 : Rule := ⟨"", [.support], .none, "县（区）人民政府与三市（州）同级人民政府开展资源共享、信息互通、联合策展、宣传推广等常态化协作，协同推动黄河文化保护传承弘扬工作"⟩
theorem rule_e5b7f3e671d2_34 (e : Evidence) (cs : List Claim) :
    review check_e5b7f3e671d2_34 e cs = .matchesText ↔ applies check_e5b7f3e671d2_34 e cs :=
  matches_iff check_e5b7f3e671d2_34 e cs
example : tests check_e5b7f3e671d2_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第四十四条（节选）　市人民政府支持设立黄河文化保护专项基金，促进黄河文化保护传承弘扬事业。
政策表述与事项
-/
def check_e5b7f3e671d2_44 : Rule := ⟨"市人民政府", [.support], .none, "设立黄河文化保护专项基金，促进黄河文化保护传承弘扬事业"⟩
theorem rule_e5b7f3e671d2_44 (e : Evidence) (cs : List Claim) :
    review check_e5b7f3e671d2_44 e cs = .matchesText ↔ applies check_e5b7f3e671d2_44 e cs :=
  matches_iff check_e5b7f3e671d2_44 e cs
example : tests check_e5b7f3e671d2_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第四十九条（节选）　鼓励在公共建筑、公共场所、交通站点、公共交通工具等公共空间和设施使用具有黄河文化特色的经典元素、标志性符号，或者通过设置宣传牌、宣传栏和电子屏等方式宣传、展示黄河文化。
政策表述与事项
-/
def check_e5b7f3e671d2_49 : Rule := ⟨"", [.encourage], .none, "在公共建筑、公共场所、交通站点、公共交通工具等公共空间和设施使用具有黄河文化特色的经典元素、标志性符号，或者通过设置宣传牌、宣传栏和电子屏等方式宣传、展示黄河文化"⟩
theorem rule_e5b7f3e671d2_49 (e : Evidence) (cs : List Claim) :
    review check_e5b7f3e671d2_49 e cs = .matchesText ↔ applies check_e5b7f3e671d2_49 e cs :=
  matches_iff check_e5b7f3e671d2_49 e cs
example : tests check_e5b7f3e671d2_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第二十二条（节选）　鼓励大景区内的公共建筑、公共场所、交通站点、公共交通工具等使用具有黄河文化特色的经典性元素、标志性符号，设置黄河文化宣传牌、宣传栏、电子屏。
政策表述与事项
-/
def check_02bf2fd9aeaf_22 : Rule := ⟨"", [.encourage], .none, "大景区内的公共建筑、公共场所、交通站点、公共交通工具等使用具有黄河文化特色的经典性元素、标志性符号，设置黄河文化宣传牌、宣传栏、电子屏"⟩
theorem rule_02bf2fd9aeaf_22 (e : Evidence) (cs : List Claim) :
    review check_02bf2fd9aeaf_22 e cs = .matchesText ↔ applies check_02bf2fd9aeaf_22 e cs :=
  matches_iff check_02bf2fd9aeaf_22 e cs
example : tests check_02bf2fd9aeaf_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第十五条（节选）　引导兰州牛肉拉面生产经营者建立具备标准化生产、冷链物流能力的大型中央厨房基地，实现原材料跨区域集中采购、统一加工和专门配送。
政策表述与事项
-/
def check_738d7c8bed5c_15 : Rule := ⟨"", [.guide], .none, "兰州牛肉拉面生产经营者建立具备标准化生产、冷链物流能力的大型中央厨房基地，实现原材料跨区域集中采购、统一加工和专门配送"⟩
theorem rule_738d7c8bed5c_15 (e : Evidence) (cs : List Claim) :
    review check_738d7c8bed5c_15 e cs = .matchesText ↔ applies check_738d7c8bed5c_15 e cs :=
  matches_iff check_738d7c8bed5c_15 e cs
example : tests check_738d7c8bed5c_15 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第十六条（节选）　鼓励、支持兰州牛肉拉面生产经营者传承和面、揉面、拉面、调汤等传统制作技艺，保持兰州牛肉拉面的独特风味，维护传统特色和品质。
政策表述与事项
-/
def check_738d7c8bed5c_16 : Rule := ⟨"", [.encourage, .support], .none, "兰州牛肉拉面生产经营者传承和面、揉面、拉面、调汤等传统制作技艺，保持兰州牛肉拉面的独特风味，维护传统特色和品质"⟩
theorem rule_738d7c8bed5c_16 (e : Evidence) (cs : List Claim) :
    review check_738d7c8bed5c_16 e cs = .matchesText ↔ applies check_738d7c8bed5c_16 e cs :=
  matches_iff check_738d7c8bed5c_16 e cs
example : tests check_738d7c8bed5c_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第十七条（节选）　鼓励、引导、支持兰州牛肉拉面餐饮门店改造升级，注重体现兰州牛肉拉面文化，增强餐饮美食体验感。
政策表述与事项
-/
def check_738d7c8bed5c_17 : Rule := ⟨"", [.encourage, .guide, .support], .none, "兰州牛肉拉面餐饮门店改造升级，注重体现兰州牛肉拉面文化，增强餐饮美食体验感"⟩
theorem rule_738d7c8bed5c_17 (e : Evidence) (cs : List Claim) :
    review check_738d7c8bed5c_17 e cs = .matchesText ↔ applies check_738d7c8bed5c_17 e cs :=
  matches_iff check_738d7c8bed5c_17 e cs
example : tests check_738d7c8bed5c_17 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第十九条（节选）　鼓励兰州牛肉拉面生产经营者通过进展会、进商超、进景区、进枢纽、进社区、进食堂等方式，扩大线下销售市场。
政策表述与事项
-/
def check_738d7c8bed5c_19 : Rule := ⟨"", [.encourage], .none, "兰州牛肉拉面生产经营者通过进展会、进商超、进景区、进枢纽、进社区、进食堂等方式，扩大线下销售市场"⟩
theorem rule_738d7c8bed5c_19 (e : Evidence) (cs : List Claim) :
    review check_738d7c8bed5c_19 e cs = .matchesText ↔ applies check_738d7c8bed5c_19 e cs :=
  matches_iff check_738d7c8bed5c_19 e cs
example : tests check_738d7c8bed5c_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第二十条（节选）　鼓励兰州牛肉拉面相关行业协会以及兰州牛肉拉面产业海外推广组织、推广大使，宣传兰州牛肉拉面产品、品牌和文化，开拓国际市场。
政策表述与事项
-/
def check_738d7c8bed5c_20 : Rule := ⟨"", [.encourage], .none, "兰州牛肉拉面相关行业协会以及兰州牛肉拉面产业海外推广组织、推广大使，宣传兰州牛肉拉面产品、品牌和文化，开拓国际市场"⟩
theorem rule_738d7c8bed5c_20 (e : Evidence) (cs : List Claim) :
    review check_738d7c8bed5c_20 e cs = .matchesText ↔ applies check_738d7c8bed5c_20 e cs :=
  matches_iff check_738d7c8bed5c_20 e cs
example : tests check_738d7c8bed5c_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第三十二条（节选）　鼓励银行、保险等金融机构开发和提供适合兰州牛肉拉面产业发展的金融产品，优化金融服务。
政策表述与事项
-/
def check_738d7c8bed5c_32 : Rule := ⟨"", [.encourage], .none, "银行、保险等金融机构开发和提供适合兰州牛肉拉面产业发展的金融产品，优化金融服务"⟩
theorem rule_738d7c8bed5c_32 (e : Evidence) (cs : List Claim) :
    review check_738d7c8bed5c_32 e cs = .matchesText ↔ applies check_738d7c8bed5c_32 e cs :=
  matches_iff check_738d7c8bed5c_32 e cs
example : tests check_738d7c8bed5c_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第三十四条（节选）　鼓励、支持兰州牛肉拉面供应链企业规模化、品牌化发展，培育良好的兰州牛肉拉面产业生态。
政策表述与事项
-/
def check_738d7c8bed5c_34 : Rule := ⟨"", [.encourage, .support], .none, "兰州牛肉拉面供应链企业规模化、品牌化发展，培育良好的兰州牛肉拉面产业生态"⟩
theorem rule_738d7c8bed5c_34 (e : Evidence) (cs : List Claim) :
    review check_738d7c8bed5c_34 e cs = .matchesText ↔ applies check_738d7c8bed5c_34 e cs :=
  matches_iff check_738d7c8bed5c_34 e cs
example : tests check_738d7c8bed5c_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第三十八条（节选）　鼓励、支持企业与科学技术研究开发机构、高等学校和其他组织通过产学研合作开展兰州牛肉拉面产业相关核心技术攻关，促进科技成果转化。
政策表述与事项
-/
def check_738d7c8bed5c_38 : Rule := ⟨"", [.encourage, .support], .none, "企业与科学技术研究开发机构、高等学校和其他组织通过产学研合作开展兰州牛肉拉面产业相关核心技术攻关，促进科技成果转化"⟩
theorem rule_738d7c8bed5c_38 (e : Evidence) (cs : List Claim) :
    review check_738d7c8bed5c_38 e cs = .matchesText ↔ applies check_738d7c8bed5c_38 e cs :=
  matches_iff check_738d7c8bed5c_38 e cs
example : tests check_738d7c8bed5c_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第四十条（节选）　鼓励、支持建设兰州牛肉拉面博物馆、展览馆、主题公园等文化场所，打造主题鲜明的文化地标。
政策表述与事项
-/
def check_738d7c8bed5c_40 : Rule := ⟨"", [.encourage, .support], .none, "建设兰州牛肉拉面博物馆、展览馆、主题公园等文化场所，打造主题鲜明的文化地标"⟩
theorem rule_738d7c8bed5c_40 (e : Evidence) (cs : List Claim) :
    review check_738d7c8bed5c_40 e cs = .matchesText ↔ applies check_738d7c8bed5c_40 e cs :=
  matches_iff check_738d7c8bed5c_40 e cs
example : tests check_738d7c8bed5c_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第四十二条（节选）　鼓励、支持围绕兰州牛肉拉面制作技艺开展文学、音乐、美术、戏剧、影视等艺术作品的创作活动，弘扬非物质文化遗产。
政策表述与事项
-/
def check_738d7c8bed5c_42 : Rule := ⟨"", [.encourage, .support], .none, "围绕兰州牛肉拉面制作技艺开展文学、音乐、美术、戏剧、影视等艺术作品的创作活动，弘扬非物质文化遗产"⟩
theorem rule_738d7c8bed5c_42 (e : Evidence) (cs : List Claim) :
    review check_738d7c8bed5c_42 e cs = .matchesText ↔ applies check_738d7c8bed5c_42 e cs :=
  matches_iff check_738d7c8bed5c_42 e cs
example : tests check_738d7c8bed5c_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第六条（节选）　鼓励国内外组织和个人依法在高新区投资兴办高新技术企业或设立各类服务机构，进行各种形式的经济技术交流与合作。
政策表述与事项
-/
def check_946244cafcce_6 : Rule := ⟨"", [.encourage], .none, "国内外组织和个人依法在高新区投资兴办高新技术企业或设立各类服务机构，进行各种形式的经济技术交流与合作"⟩
theorem rule_946244cafcce_6 (e : Evidence) (cs : List Claim) :
    review check_946244cafcce_6 e cs = .matchesText ↔ applies check_946244cafcce_6 e cs :=
  matches_iff check_946244cafcce_6 e cs
example : tests check_946244cafcce_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第十六条（节选）　鼓励高等院校、科研机构在高新区兴办创业服务中心、大学科技园、留学人员创业园等各类孵化机构，为企业提供创业服务。
政策表述与事项
-/
def check_946244cafcce_16 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构在高新区兴办创业服务中心、大学科技园、留学人员创业园等各类孵化机构，为企业提供创业服务"⟩
theorem rule_946244cafcce_16 (e : Evidence) (cs : List Claim) :
    review check_946244cafcce_16 e cs = .matchesText ↔ applies check_946244cafcce_16 e cs :=
  matches_iff check_946244cafcce_16 e cs
example : tests check_946244cafcce_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第十七条（节选）　鼓励国内外组织和个人在高新区创办从事技术创新的企业和机构，或者从事技术创新的研究开发活动。
政策表述与事项
-/
def check_946244cafcce_17 : Rule := ⟨"", [.encourage], .none, "国内外组织和个人在高新区创办从事技术创新的企业和机构，或者从事技术创新的研究开发活动"⟩
theorem rule_946244cafcce_17 (e : Evidence) (cs : List Claim) :
    review check_946244cafcce_17 e cs = .matchesText ↔ applies check_946244cafcce_17 e cs :=
  matches_iff check_946244cafcce_17 e cs
example : tests check_946244cafcce_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第十九条（节选）　鼓励国内外组织和个人在高新区设立信用担保机构，为高新区企业提供融资担保业务。
政策表述与事项
-/
def check_946244cafcce_19 : Rule := ⟨"", [.encourage], .none, "国内外组织和个人在高新区设立信用担保机构，为高新区企业提供融资担保业务"⟩
theorem rule_946244cafcce_19 (e : Evidence) (cs : List Claim) :
    review check_946244cafcce_19 e cs = .matchesText ↔ applies check_946244cafcce_19 e cs :=
  matches_iff check_946244cafcce_19 e cs
example : tests check_946244cafcce_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第二十条（节选）　鼓励高新区的企业和科研机构在境外投资、融资，开展跨国经营和研究开发活动，进行国际经济技术、人才的交流与合作。
政策表述与事项
-/
def check_946244cafcce_20 : Rule := ⟨"", [.encourage], .none, "高新区的企业和科研机构在境外投资、融资，开展跨国经营和研究开发活动，进行国际经济技术、人才的交流与合作"⟩
theorem rule_946244cafcce_20 (e : Evidence) (cs : List Claim) :
    review check_946244cafcce_20 e cs = .matchesText ↔ applies check_946244cafcce_20 e cs :=
  matches_iff check_946244cafcce_20 e cs
example : tests check_946244cafcce_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
