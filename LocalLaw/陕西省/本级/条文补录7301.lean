import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第三条（节选）　本条例所称私营企业，是指依法注册登记，由公民投资设立或者由公民控股，以雇佣劳动为基础的营利性经济组织。
定义的属类与限定语核对
-/
def check_2b3f3302ce0d_3 : Rule :=
  ⟨"私营企业", "依法注册登记，由公民投资设立或者由公民控股，以雇佣劳动为基础", "营利性经济组织", []⟩
theorem rule_2b3f3302ce0d_3 (e : Evidence) :
    review check_2b3f3302ce0d_3 e = .matched ↔ fits check_2b3f3302ce0d_3 e :=
  matched_iff check_2b3f3302ce0d_3 e
example : tests check_2b3f3302ce0d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第二条（节选）　本条例所称的人民调解，是指人民调解委员会经纠纷当事人申请或者同意，对涉及民事权利义务的民间纠纷，在查明事实、分清是非的基础上，依据有关法律、法规、规章、国家政策和社会公德，通过说服教育，规劝疏导，促使纠纷当事人自愿达成和解协议的活动。
定义的属类与限定语核对
-/
def check_5f75d21c9deb_2 : Rule :=
  ⟨"人民调解", "人民调解委员会经纠纷当事人申请或者同意，对涉及民事权利义务的民间纠纷，在查明事实、分清是非的基础上，依据有关法律、法规、规章、国家政策和社会公德，通过说服教育，规劝疏导，促使纠纷当事人自愿达成和解协议", "活动", []⟩
theorem rule_5f75d21c9deb_2 (e : Evidence) :
    review check_5f75d21c9deb_2 e = .matched ↔ fits check_5f75d21c9deb_2 e :=
  matched_iff check_5f75d21c9deb_2 e
example : tests check_5f75d21c9deb_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第三条（节选）　本条例所称公路路政管理，是指县级以上人民政府交通运输主管部门及其所属的公路管理机构，依法对公路、公路用地、公路附属设施以及公路建筑控制区进行的行政管理活动。
定义的属类与限定语核对
-/
def check_ac112346eb59_3 : Rule :=
  ⟨"公路路政管理", "县级以上人民政府交通运输主管部门及其所属的公路管理机构，依法对公路、公路用地、公路附属设施以及公路建筑控制区进行", "行政管理活动", []⟩
theorem rule_ac112346eb59_3 (e : Evidence) :
    review check_ac112346eb59_3 e = .matched ↔ fits check_ac112346eb59_3 e :=
  matched_iff check_ac112346eb59_3 e
example : tests check_ac112346eb59_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第三条（节选）　本条例所称名木，是指具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木。
定义的属类与限定语核对
-/
def check_b81869629ec6_3 : Rule :=
  ⟨"名木", "具有重要历史、文化、科学、景观价值或者具有重要纪念意义", "树木", []⟩
theorem rule_b81869629ec6_3 (e : Evidence) :
    review check_b81869629ec6_3 e = .matched ↔ fits check_b81869629ec6_3 e :=
  matched_iff check_b81869629ec6_3 e
example : tests check_b81869629ec6_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第三条（节选）　本条例所称司法鉴定，是指在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动。
定义的属类与限定语核对
-/
def check_081fce7e2528_3 : Rule :=
  ⟨"司法鉴定", "在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见", "活动", []⟩
theorem rule_081fce7e2528_3 (e : Evidence) :
    review check_081fce7e2528_3 e = .matched ↔ fits check_081fce7e2528_3 e :=
  matched_iff check_081fce7e2528_3 e
example : tests check_081fce7e2528_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第二条（节选）　本规定所称规范性文件，是指本省行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织权利义务，具有普遍约束力，在一定时期内反复适用的文件。
定义的属类与限定语核对
-/
def check_94ecc577ad9b_2 : Rule :=
  ⟨"规范性文件", "本省行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织权利义务，具有普遍约束力，在一定时期内反复适用", "文件", []⟩
theorem rule_94ecc577ad9b_2 (e : Evidence) :
    review check_94ecc577ad9b_2 e = .matched ↔ fits check_94ecc577ad9b_2 e :=
  matched_iff check_94ecc577ad9b_2 e
example : tests check_94ecc577ad9b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第三条（节选）　本办法所称农业技术推广机构是指县级以上农业技术推广行政部门和乡（镇）人民政府设立的从事农业技术推广工作的国家事业机构。
定义的属类与限定语核对
-/
def check_62363bf19671_3 : Rule :=
  ⟨"农业技术推广机构", "县级以上农业技术推广行政部门和乡（镇）人民政府设立的从事农业技术推广工作", "国家事业机构", []⟩
theorem rule_62363bf19671_3 (e : Evidence) :
    review check_62363bf19671_3 e = .matched ↔ fits check_62363bf19671_3 e :=
  matched_iff check_62363bf19671_3 e
example : tests check_62363bf19671_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第三条（节选）　本办法所称农民专业合作社，是指在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。
定义的属类与限定语核对
-/
def check_b9076149f48b_3 : Rule :=
  ⟨"农民专业合作社", "在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理", "互助性经济组织", []⟩
theorem rule_b9076149f48b_3 (e : Evidence) :
    review check_b9076149f48b_3 e = .matched ↔ fits check_b9076149f48b_3 e :=
  matched_iff check_b9076149f48b_3 e
example : tests check_b9076149f48b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第七十七条（节选）　本办法所称项目审批部门，是指根据国家固定资产投资审批程序，对项目的建议书、可行性研究报告、初步设计及开工报告等行使行政审批权的行政部门。
定义的属类与限定语核对
-/
def check_cea0dbc5abea_77 : Rule :=
  ⟨"项目审批部门", "根据国家固定资产投资审批程序，对项目的建议书、可行性研究报告、初步设计及开工报告等行使行政审批权", "行政部门", []⟩
theorem rule_cea0dbc5abea_77 (e : Evidence) :
    review check_cea0dbc5abea_77 e = .matched ↔ fits check_cea0dbc5abea_77 e :=
  matched_iff check_cea0dbc5abea_77 e
example : tests check_cea0dbc5abea_77 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第二条（节选）　本办法所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_d8db80da7842_2 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_d8db80da7842_2 (e : Evidence) :
    review check_d8db80da7842_2 e = .matched ↔ fits check_d8db80da7842_2 e :=
  matched_iff check_d8db80da7842_2 e
example : tests check_d8db80da7842_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第三条（节选）　本条例所称的志愿服务，是指自愿、无偿服务社会和帮助他人的公益性活动。
定义的属类与限定语核对
-/
def check_9a8640773da2_3 : Rule :=
  ⟨"志愿服务", "自愿、无偿服务社会和帮助他人", "公益性活动", []⟩
theorem rule_9a8640773da2_3 (e : Evidence) :
    review check_9a8640773da2_3 e = .matched ↔ fits check_9a8640773da2_3 e :=
  matched_iff check_9a8640773da2_3 e
example : tests check_9a8640773da2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第三条（节选）　本条例所称森林公园，是指以森林风景资源为基础，具备一定规模和质量的森林景观资源与环境条件，经法定程序批准设立的，供游览、休闲和开展科学研究、文化教育等活动的区域。
定义的属类与限定语核对
-/
def check_47c4715ba7f8_3 : Rule :=
  ⟨"森林公园", "以森林风景资源为基础，具备一定规模和质量的森林景观资源与环境条件，经法定程序批准设立的，供游览、休闲和开展科学研究、文化教育等活动", "区域", []⟩
theorem rule_47c4715ba7f8_3 (e : Evidence) :
    review check_47c4715ba7f8_3 e = .matched ↔ fits check_47c4715ba7f8_3 e :=
  matched_iff check_47c4715ba7f8_3 e
example : tests check_47c4715ba7f8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第三条（节选）　本条例所称物业服务管理，是指业主选聘物业服务人按照物业服务合同约定，在物业服务区域内为业主提供建筑物及其附属设施的维修养护、环境卫生和相关秩序的管理维护等服务的活动。
定义的属类与限定语核对
-/
def check_8fbd45f5ed53_3 : Rule :=
  ⟨"物业服务管理", "业主选聘物业服务人按照物业服务合同约定，在物业服务区域内为业主提供建筑物及其附属设施的维修养护、环境卫生和相关秩序的管理维护等服务", "活动", []⟩
theorem rule_8fbd45f5ed53_3 (e : Evidence) :
    review check_8fbd45f5ed53_3 e = .matched ↔ fits check_8fbd45f5ed53_3 e :=
  matched_iff check_8fbd45f5ed53_3 e
example : tests check_8fbd45f5ed53_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第二条（节选）　本条例所称的质量检验，是指质量检验机构按照规定的技术程序和方法，确定检验对象的特性、性能、状况或者其是否符合有关标准的活动。
定义的属类与限定语核对
-/
def check_de5a51cdc7f9_2 : Rule :=
  ⟨"质量检验", "质量检验机构按照规定的技术程序和方法，确定检验对象的特性、性能、状况或者其是否符合有关标准", "活动", []⟩
theorem rule_de5a51cdc7f9_2 (e : Evidence) :
    review check_de5a51cdc7f9_2 e = .matched ↔ fits check_de5a51cdc7f9_2 e :=
  matched_iff check_de5a51cdc7f9_2 e
example : tests check_de5a51cdc7f9_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
