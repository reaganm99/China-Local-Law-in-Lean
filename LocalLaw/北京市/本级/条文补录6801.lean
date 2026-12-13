import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第二十二条（节选）　市文物部门组织建立北京中轴线世界文化遗产信息平台，
分工和事项分别核对
-/
def check_b7cac74d8305_22 : Rule :=
  ⟨"市文物部门", "", .organize, none, "建立北京中轴线世界文化遗产信息平台"⟩
theorem rule_b7cac74d8305_22 (e : Evidence) :
    review check_b7cac74d8305_22 e = .matched ↔ confirmed check_b7cac74d8305_22 e :=
  matched_iff check_b7cac74d8305_22 e
example : tests check_b7cac74d8305_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第二十二条（节选）　北京历史文化名城保护委员会负责对区人民政府报送的材料进行评审，
分工和事项分别核对
-/
def check_dfbd274d6aa0_22 : Rule :=
  ⟨"北京历史文化名城保护委员会", "", .responsible, none, "对区人民政府报送的材料进行评审"⟩
theorem rule_dfbd274d6aa0_22 (e : Evidence) :
    review check_dfbd274d6aa0_22 e = .matched ↔ confirmed check_dfbd274d6aa0_22 e :=
  matched_iff check_dfbd274d6aa0_22 e
example : tests check_dfbd274d6aa0_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第五条（节选）　市和区教育部门负责组织学校开展安全工作，
分工和事项分别核对
-/
def check_d83eea7a6cd1_5 : Rule :=
  ⟨"市和区教育部门", "", .responsible, none, "组织学校开展安全工作"⟩
theorem rule_d83eea7a6cd1_5 (e : Evidence) :
    review check_d83eea7a6cd1_5 e = .matched ↔ confirmed check_d83eea7a6cd1_5 e :=
  matched_iff check_d83eea7a6cd1_5 e
example : tests check_d83eea7a6cd1_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第四条（节选）　市人大常委会人事任免工作机构负责有关任免事项的具体工作。
分工和事项分别核对
-/
def check_95b0e28bf0f0_4 : Rule :=
  ⟨"市人大常委会人事任免工作机构", "", .responsible, none, "有关任免事项的具体工作"⟩
theorem rule_95b0e28bf0f0_4 (e : Evidence) :
    review check_95b0e28bf0f0_4 e = .matched ↔ confirmed check_95b0e28bf0f0_4 e :=
  matched_iff check_95b0e28bf0f0_4 e
example : tests check_95b0e28bf0f0_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第七条（节选）　各级人民政府农村合作经济管理部门负责农村集体资产管理工作的指导，
分工和事项分别核对
-/
def check_e89f1cef2b5d_7 : Rule :=
  ⟨"各级人民政府农村合作经济管理部门", "", .responsible, none, "农村集体资产管理工作的指导"⟩
theorem rule_e89f1cef2b5d_7 (e : Evidence) :
    review check_e89f1cef2b5d_7 e = .matched ↔ confirmed check_e89f1cef2b5d_7 e :=
  matched_iff check_e89f1cef2b5d_7 e
example : tests check_e89f1cef2b5d_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第十二条（节选）　市生态环境部门负责建设本市土壤环境质量综合监测网络，
分工和事项分别核对
-/
def check_d51425112e1d_12 : Rule :=
  ⟨"市生态环境部门", "", .responsible, none, "建设本市土壤环境质量综合监测网络"⟩
theorem rule_d51425112e1d_12 (e : Evidence) :
    review check_d51425112e1d_12 e = .matched ↔ confirmed check_d51425112e1d_12 e :=
  matched_iff check_d51425112e1d_12 e
example : tests check_d51425112e1d_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第十七条（节选）　环境保护行政主管部门负责确定重点污染源单位名录，
分工和事项分别核对
-/
def check_070b03337fb1_17 : Rule :=
  ⟨"环境保护行政主管部门", "", .responsible, none, "确定重点污染源单位名录"⟩
theorem rule_070b03337fb1_17 (e : Evidence) :
    review check_070b03337fb1_17 e = .matched ↔ confirmed check_070b03337fb1_17 e :=
  matched_iff check_070b03337fb1_17 e
example : tests check_070b03337fb1_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第二十三条（节选）　常务委员会组织本级人民代表大会代表开展闭会期间的活动；
分工和事项分别核对
-/
def check_c2c574d595ee_23 : Rule :=
  ⟨"常务委员会", "", .organize, none, "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_c2c574d595ee_23 (e : Evidence) :
    review check_c2c574d595ee_23 e = .matched ↔ confirmed check_c2c574d595ee_23 e :=
  matched_iff check_c2c574d595ee_23 e
example : tests check_c2c574d595ee_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第八条（节选）　市文物部门负责组织制定市级以上文物保护单位的具体保护措施，
分工和事项分别核对
-/
def check_d7fd767c9e16_8 : Rule :=
  ⟨"市文物部门", "", .responsible, none, "组织制定市级以上文物保护单位的具体保护措施"⟩
theorem rule_d7fd767c9e16_8 (e : Evidence) :
    review check_d7fd767c9e16_8 e = .matched ↔ confirmed check_d7fd767c9e16_8 e :=
  matched_iff check_d7fd767c9e16_8 e
example : tests check_d7fd767c9e16_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第七条（节选）　市档案行政管理部门主管本市档案事业，
分工和事项分别核对
-/
def check_0a6927abf77a_7 : Rule :=
  ⟨"市档案行政管理部门", "", .inCharge, none, "本市档案事业"⟩
theorem rule_0a6927abf77a_7 (e : Evidence) :
    review check_0a6927abf77a_7 e = .matched ↔ confirmed check_0a6927abf77a_7 e :=
  matched_iff check_0a6927abf77a_7 e
example : tests check_0a6927abf77a_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第五条（节选）　辖区内渔业水域较大的乡镇人民政府，协助区、县渔业行政主管部门和渔政监督管理机构，
分工和事项分别核对
-/
def check_a9d6f84a4a88_5 : Rule :=
  ⟨"辖区内渔业水域较大的乡镇人民政府", "", .assist, none, "区、县渔业行政主管部门和渔政监督管理机构"⟩
theorem rule_a9d6f84a4a88_5 (e : Evidence) :
    review check_a9d6f84a4a88_5 e = .matched ↔ confirmed check_a9d6f84a4a88_5 e :=
  matched_iff check_a9d6f84a4a88_5 e
example : tests check_a9d6f84a4a88_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第六条（节选）　市和区发展改革部门主管本行政区域内的节能监督管理工作，
分工和明示地域核对
-/
def check_5f0023bddd78_6 : Rule :=
  ⟨"市和区发展改革部门", "", .inCharge, (some "本行政区域内的"), "节能监督管理工作"⟩
theorem rule_5f0023bddd78_6 (e : Evidence) :
    review check_5f0023bddd78_6 e = .matched ↔ confirmed check_5f0023bddd78_6 e :=
  matched_iff check_5f0023bddd78_6 e
example : tests check_5f0023bddd78_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第二十二条（节选）　住房城乡建设部门负责统筹推进建筑绿色运行、维护管理，
分工和事项分别核对
-/
def check_869b4067cc8c_22 : Rule :=
  ⟨"住房城乡建设部门", "", .responsible, none, "统筹推进建筑绿色运行、维护管理"⟩
theorem rule_869b4067cc8c_22 (e : Evidence) :
    review check_869b4067cc8c_22 e = .matched ↔ confirmed check_869b4067cc8c_22 e :=
  matched_iff check_869b4067cc8c_22 e
example : tests check_869b4067cc8c_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第五条（节选）　精神文明建设委员会办事机构负责本行政区域内志愿服务工作的统筹规划、协调指导、督促检查、经验推广和宣传表彰，
分工和明示地域核对
-/
def check_1c2eccfbe339_5 : Rule :=
  ⟨"精神文明建设委员会办事机构", "", .responsible, (some "本行政区域内"), "志愿服务工作的统筹规划、协调指导、督促检查、经验推广和宣传表彰"⟩
theorem rule_1c2eccfbe339_5 (e : Evidence) :
    review check_1c2eccfbe339_5 e = .matched ↔ confirmed check_1c2eccfbe339_5 e :=
  matched_iff check_1c2eccfbe339_5 e
example : tests check_1c2eccfbe339_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第十条（节选）　建设单位组织建设工程竣工验收，
分工和事项分别核对
-/
def check_79c697495497_10 : Rule :=
  ⟨"建设单位", "", .organize, none, "建设工程竣工验收"⟩
theorem rule_79c697495497_10 (e : Evidence) :
    review check_79c697495497_10 e = .matched ↔ confirmed check_79c697495497_10 e :=
  matched_iff check_79c697495497_10 e
example : tests check_79c697495497_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第四十三条（节选）　市场监督管理部门负责用气设备及其配件等产品质量的监督检查，
分工和事项分别核对
-/
def check_5f15951357a5_43 : Rule :=
  ⟨"市场监督管理部门", "", .responsible, none, "用气设备及其配件等产品质量的监督检查"⟩
theorem rule_5f15951357a5_43 (e : Evidence) :
    review check_5f15951357a5_43 e = .matched ↔ confirmed check_5f15951357a5_43 e :=
  matched_iff check_5f15951357a5_43 e
example : tests check_5f15951357a5_43 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第五条（节选）　市和区地质矿产行政主管部门依法负责本行政区域内矿产资源勘查、开采的监督管理工作。
分工和明示地域核对
-/
def check_d3a0e77d33e0_5 : Rule :=
  ⟨"市和区地质矿产行政主管部门", "依法", .responsible, (some "本行政区域内"), "矿产资源勘查、开采的监督管理工作"⟩
theorem rule_d3a0e77d33e0_5 (e : Evidence) :
    review check_d3a0e77d33e0_5 e = .matched ↔ confirmed check_d3a0e77d33e0_5 e :=
  matched_iff check_d3a0e77d33e0_5 e
example : tests check_d3a0e77d33e0_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第十一条（节选）　市科学技术行政部门负责全市科普工作，
分工和明示地域核对
-/
def check_d02355c26278_11 : Rule :=
  ⟨"市科学技术行政部门", "", .responsible, (some "全市"), "科普工作"⟩
theorem rule_d02355c26278_11 (e : Evidence) :
    review check_d02355c26278_11 e = .matched ↔ confirmed check_d02355c26278_11 e :=
  matched_iff check_d02355c26278_11 e
example : tests check_d02355c26278_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第二十七条（节选）　街道办事处组织居民和辖区单位参与街区更新，
分工和事项分别核对
-/
def check_bb64a57ec8c1_27 : Rule :=
  ⟨"街道办事处", "", .organize, none, "居民和辖区单位参与街区更新"⟩
theorem rule_bb64a57ec8c1_27 (e : Evidence) :
    review check_bb64a57ec8c1_27 e = .matched ↔ confirmed check_bb64a57ec8c1_27 e :=
  matched_iff check_bb64a57ec8c1_27 e
example : tests check_bb64a57ec8c1_27 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第十五条（节选）　市交通行政主管部门组织建立轨道交通建设与运营衔接工作机制，
分工和事项分别核对
-/
def check_74c873796ae2_15 : Rule :=
  ⟨"市交通行政主管部门", "", .organize, none, "建立轨道交通建设与运营衔接工作机制"⟩
theorem rule_74c873796ae2_15 (e : Evidence) :
    review check_74c873796ae2_15 e = .matched ↔ confirmed check_74c873796ae2_15 e :=
  matched_iff check_74c873796ae2_15 e
example : tests check_74c873796ae2_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第十四条（节选）　市野生动物主管部门负责组织制定本市野生动物收容救护技术规范，
分工和事项分别核对
-/
def check_57c160480a31_14 : Rule :=
  ⟨"市野生动物主管部门", "", .responsible, none, "组织制定本市野生动物收容救护技术规范"⟩
theorem rule_57c160480a31_14 (e : Evidence) :
    review check_57c160480a31_14 e = .matched ↔ confirmed check_57c160480a31_14 e :=
  matched_iff check_57c160480a31_14 e
example : tests check_57c160480a31_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
