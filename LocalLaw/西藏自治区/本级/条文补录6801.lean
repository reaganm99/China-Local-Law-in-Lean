import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第七条（节选）　自治区人民政府司法行政部门负责本自治区行政区域内司法鉴定机构和司法鉴定人的登记、名册编制和公告，
分工和事项分别核对
-/
def check_81acc089d611_7 : Rule :=
  ⟨"自治区人民政府司法行政部门", "", .responsible, none, "本自治区行政区域内司法鉴定机构和司法鉴定人的登记、名册编制和公告"⟩
theorem rule_81acc089d611_7 (e : Evidence) :
    review check_81acc089d611_7 e = .matched ↔ confirmed check_81acc089d611_7 e :=
  matched_iff check_81acc089d611_7 e
example : tests check_81acc089d611_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第四十二条（节选）　各级人民政府负责本行政区域国家生态文明建设示范区创建工作，
分工和事项分别核对
-/
def check_a6481f2fc140_42 : Rule :=
  ⟨"各级人民政府", "", .responsible, none, "本行政区域国家生态文明建设示范区创建工作"⟩
theorem rule_a6481f2fc140_42 (e : Evidence) :
    review check_a6481f2fc140_42 e = .matched ↔ confirmed check_a6481f2fc140_42 e :=
  matched_iff check_a6481f2fc140_42 e
example : tests check_a6481f2fc140_42 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第六十六条（节选）　村（居）民委员会协助管理宗教活动场所以外的佛塔、玛尼拉康、玛尼石堆、经幡点、煨桑设施等，
分工和事项分别核对
-/
def check_72b689561d53_66 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "管理宗教活动场所以外的佛塔、玛尼拉康、玛尼石堆、经幡点、煨桑设施等"⟩
theorem rule_72b689561d53_66 (e : Evidence) :
    review check_72b689561d53_66 e = .matched ↔ confirmed check_72b689561d53_66 e :=
  matched_iff check_72b689561d53_66 e
example : tests check_72b689561d53_66 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第八条（节选）　县级以上人民政府组织实施的重点科技成果转化项目，
分工和事项分别核对
-/
def check_62a7c8aac3fc_8 : Rule :=
  ⟨"县级以上人民政府", "", .organize, none, "实施的重点科技成果转化项目"⟩
theorem rule_62a7c8aac3fc_8 (e : Evidence) :
    review check_62a7c8aac3fc_8 e = .matched ↔ confirmed check_62a7c8aac3fc_8 e :=
  matched_iff check_62a7c8aac3fc_8 e
example : tests check_62a7c8aac3fc_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第三条（节选）　居民委员会协助所在地的人民政府或它的派出机关开展工作。
分工和事项分别核对
-/
def check_67c994c5df06_3 : Rule :=
  ⟨"居民委员会", "", .assist, none, "所在地的人民政府或它的派出机关开展工作"⟩
theorem rule_67c994c5df06_3 (e : Evidence) :
    review check_67c994c5df06_3 e = .matched ↔ confirmed check_67c994c5df06_3 e :=
  matched_iff check_67c994c5df06_3 e
example : tests check_67c994c5df06_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第七条（节选）　村民委员会组织办理的公益性事业，
分工和事项分别核对
-/
def check_d25459ebc595_7 : Rule :=
  ⟨"村民委员会", "", .organize, none, "办理的公益性事业"⟩
theorem rule_d25459ebc595_7 (e : Evidence) :
    review check_d25459ebc595_7 e = .matched ↔ confirmed check_d25459ebc595_7 e :=
  matched_iff check_d25459ebc595_7 e
example : tests check_d25459ebc595_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第七条（节选）　自治区人民政府档案行政部门主管全区档案事业，
分工和事项分别核对
-/
def check_2baa97a9bbce_7 : Rule :=
  ⟨"自治区人民政府档案行政部门", "", .inCharge, none, "全区档案事业"⟩
theorem rule_2baa97a9bbce_7 (e : Evidence) :
    review check_2baa97a9bbce_7 e = .matched ↔ confirmed check_2baa97a9bbce_7 e :=
  matched_iff check_2baa97a9bbce_7 e
example : tests check_2baa97a9bbce_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第二十七条（节选）　各级人民政府组织造林绿化，
分工和事项分别核对
-/
def check_e48b5233847f_27 : Rule :=
  ⟨"各级人民政府", "", .organize, none, "造林绿化"⟩
theorem rule_e48b5233847f_27 (e : Evidence) :
    review check_e48b5233847f_27 e = .matched ↔ confirmed check_e48b5233847f_27 e :=
  matched_iff check_e48b5233847f_27 e
example : tests check_e48b5233847f_27 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第五条（节选）　县级以上人民政府科学技术行政主管部门负责本行政区域内的科普工作，
分工和明示地域核对
-/
def check_e2d48b415f45_5 : Rule :=
  ⟨"县级以上人民政府科学技术行政主管部门", "", .responsible, (some "本行政区域内的"), "科普工作"⟩
theorem rule_e2d48b415f45_5 (e : Evidence) :
    review check_e2d48b415f45_5 e = .matched ↔ confirmed check_e2d48b415f45_5 e :=
  matched_iff check_e2d48b415f45_5 e
example : tests check_e2d48b415f45_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第十七条（节选）　红十字会基层组织负责发展会员、志愿者，
分工和事项分别核对
-/
def check_6a78d5be8e88_17 : Rule :=
  ⟨"红十字会基层组织", "", .responsible, none, "发展会员、志愿者"⟩
theorem rule_6a78d5be8e88_17 (e : Evidence) :
    review check_6a78d5be8e88_17 e = .matched ↔ confirmed check_6a78d5be8e88_17 e :=
  matched_iff check_6a78d5be8e88_17 e
example : tests check_6a78d5be8e88_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第四条（节选）　自治区人民政府草原行政主管部门主管全区的草原监督管理工作。
分工和事项分别核对
-/
def check_8d22e6f31869_4 : Rule :=
  ⟨"自治区人民政府草原行政主管部门", "", .inCharge, none, "全区的草原监督管理工作"⟩
theorem rule_8d22e6f31869_4 (e : Evidence) :
    review check_8d22e6f31869_4 e = .matched ↔ confirmed check_8d22e6f31869_4 e :=
  matched_iff check_8d22e6f31869_4 e
example : tests check_8d22e6f31869_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第二十九条（节选）　县级以上人民政府负责管理地震工作的部门或者机构收到可能与地震有关的异常现象报告，
分工和事项分别核对
-/
def check_c8a4fd7ea7a5_29 : Rule :=
  ⟨"县级以上人民政府", "", .responsible, none, "管理地震工作的部门或者机构收到可能与地震有关的异常现象报告"⟩
theorem rule_c8a4fd7ea7a5_29 (e : Evidence) :
    review check_c8a4fd7ea7a5_29 e = .matched ↔ confirmed check_c8a4fd7ea7a5_29 e :=
  matched_iff check_c8a4fd7ea7a5_29 e
example : tests check_c8a4fd7ea7a5_29 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第五条（节选）　县级以上精神文明建设指导机构负责规划、协调、督促和检查本行政区的志愿服务活动。
分工和事项分别核对
-/
def check_4981980315b6_5 : Rule :=
  ⟨"县级以上精神文明建设指导机构", "", .responsible, none, "规划、协调、督促和检查本行政区的志愿服务活动"⟩
theorem rule_4981980315b6_5 (e : Evidence) :
    review check_4981980315b6_5 e = .matched ↔ confirmed check_4981980315b6_5 e :=
  matched_iff check_4981980315b6_5 e
example : tests check_4981980315b6_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第六条（节选）　中国民用航空西藏自治区管理局派出机构具体负责民用机场的保护工作。
分工和事项分别核对
-/
def check_655d09f74285_6 : Rule :=
  ⟨"中国民用航空西藏自治区管理局派出机构", "具体", .responsible, none, "民用机场的保护工作"⟩
theorem rule_655d09f74285_6 (e : Evidence) :
    review check_655d09f74285_6 e = .matched ↔ confirmed check_655d09f74285_6 e :=
  matched_iff check_655d09f74285_6 e
example : tests check_655d09f74285_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第七条（节选）　自治区气象主管机构负责全区气候资源综合调查、区划工作，
分工和事项分别核对
-/
def check_94a51d5fa0e1_7 : Rule :=
  ⟨"自治区气象主管机构", "", .responsible, none, "全区气候资源综合调查、区划工作"⟩
theorem rule_94a51d5fa0e1_7 (e : Evidence) :
    review check_94a51d5fa0e1_7 e = .matched ↔ confirmed check_94a51d5fa0e1_7 e :=
  matched_iff check_94a51d5fa0e1_7 e
example : tests check_94a51d5fa0e1_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第二十六条（节选）　自治区气象主管机构负责全区气候资源的综合调查、区划工作，
分工和事项分别核对
-/
def check_dab0a617fa17_26 : Rule :=
  ⟨"自治区气象主管机构", "", .responsible, none, "全区气候资源的综合调查、区划工作"⟩
theorem rule_dab0a617fa17_26 (e : Evidence) :
    review check_dab0a617fa17_26 e = .matched ↔ confirmed check_dab0a617fa17_26 e :=
  matched_iff check_dab0a617fa17_26 e
example : tests check_dab0a617fa17_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第四条（节选）　各级人民政府负责本行政区域内的消防工作，
分工和明示地域核对
-/
def check_a62c00e7ea04_4 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内的"), "消防工作"⟩
theorem rule_a62c00e7ea04_4 (e : Evidence) :
    review check_a62c00e7ea04_4 e = .matched ↔ confirmed check_a62c00e7ea04_4 e :=
  matched_iff check_a62c00e7ea04_4 e
example : tests check_a62c00e7ea04_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第十条（节选）　自治区通信主管部门负责组织协调通信设施的统一建设，
分工和事项分别核对
-/
def check_6c815ebee569_10 : Rule :=
  ⟨"自治区通信主管部门", "", .responsible, none, "组织协调通信设施的统一建设"⟩
theorem rule_6c815ebee569_10 (e : Evidence) :
    review check_6c815ebee569_10 e = .matched ↔ confirmed check_6c815ebee569_10 e :=
  matched_iff check_6c815ebee569_10 e
example : tests check_6c815ebee569_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第十九条（节选）　县级以上气象主管机构负责防雷检测工作的监督管理，
分工和事项分别核对
-/
def check_67c3ed3cee5e_19 : Rule :=
  ⟨"县级以上气象主管机构", "", .responsible, none, "防雷检测工作的监督管理"⟩
theorem rule_67c3ed3cee5e_19 (e : Evidence) :
    review check_67c3ed3cee5e_19 e = .matched ↔ confirmed check_67c3ed3cee5e_19 e :=
  matched_iff check_67c3ed3cee5e_19 e
example : tests check_67c3ed3cee5e_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
