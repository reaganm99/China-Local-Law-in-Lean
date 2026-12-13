import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第四十条（节选）　县级以上地方各级人民政府主管中小企业促进工作的部门，
分工和事项分别核对
-/
def check_34ba5e16deec_40 : Rule :=
  ⟨"县级以上地方各级人民政府", "", .inCharge, none, "中小企业促进工作的部门"⟩
theorem rule_34ba5e16deec_40 (e : Evidence) :
    review check_34ba5e16deec_40 e = .matched ↔ confirmed check_34ba5e16deec_40 e :=
  matched_iff check_34ba5e16deec_40 e
example : tests check_34ba5e16deec_40 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第四十条（节选）　县级以上地方人民政府交通行政主管部门负责组织制定本辖区公路突发事件应急预案，
分工和事项分别核对
-/
def check_2767d51d3de0_40 : Rule :=
  ⟨"县级以上地方人民政府交通行政主管部门", "", .responsible, none, "组织制定本辖区公路突发事件应急预案"⟩
theorem rule_2767d51d3de0_40 (e : Evidence) :
    review check_2767d51d3de0_40 e = .matched ↔ confirmed check_2767d51d3de0_40 e :=
  matched_iff check_2767d51d3de0_40 e
example : tests check_2767d51d3de0_40 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第三条（节选）　居民委员会协助县（市、区）人民政府及其街道办事处开展工作，
分工和事项分别核对
-/
def check_28a1b24ab163_3 : Rule :=
  ⟨"居民委员会", "", .assist, none, "县（市、区）人民政府及其街道办事处开展工作"⟩
theorem rule_28a1b24ab163_3 (e : Evidence) :
    review check_28a1b24ab163_3 e = .matched ↔ confirmed check_28a1b24ab163_3 e :=
  matched_iff check_28a1b24ab163_3 e
example : tests check_28a1b24ab163_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第二十四条（节选）　各级气象主管机构负责气候资源的综合调查、区划工作，
分工和事项分别核对
-/
def check_d23a15aa40df_24 : Rule :=
  ⟨"各级气象主管机构", "", .responsible, none, "气候资源的综合调查、区划工作"⟩
theorem rule_d23a15aa40df_24 (e : Evidence) :
    review check_d23a15aa40df_24 e = .matched ↔ confirmed check_d23a15aa40df_24 e :=
  matched_iff check_d23a15aa40df_24 e
example : tests check_d23a15aa40df_24 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第三十条（节选）　省人民政府水行政主管部门负责监测本省行政区域的水土流失动态、防治情况等，
分工和事项分别核对
-/
def check_6442fbee8fb4_30 : Rule :=
  ⟨"省人民政府水行政主管部门", "", .responsible, none, "监测本省行政区域的水土流失动态、防治情况等"⟩
theorem rule_6442fbee8fb4_30 (e : Evidence) :
    review check_6442fbee8fb4_30 e = .matched ↔ confirmed check_6442fbee8fb4_30 e :=
  matched_iff check_6442fbee8fb4_30 e
example : tests check_6442fbee8fb4_30 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第三十一条（节选）　省水行政主管部门负责拟定全省节约用水政策，
分工和事项分别核对
-/
def check_86573cdf3649_31 : Rule :=
  ⟨"省水行政主管部门", "", .responsible, none, "拟定全省节约用水政策"⟩
theorem rule_86573cdf3649_31 (e : Evidence) :
    review check_86573cdf3649_31 e = .matched ↔ confirmed check_86573cdf3649_31 e :=
  matched_iff check_86573cdf3649_31 e
example : tests check_86573cdf3649_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第十七条（节选）　县级以上地方人民政府经济和信息化主管部门组织实施工业节能技术政策，
分工和事项分别核对
-/
def check_085d916a94dc_17 : Rule :=
  ⟨"县级以上地方人民政府经济和信息化主管部门", "", .organize, none, "实施工业节能技术政策"⟩
theorem rule_085d916a94dc_17 (e : Evidence) :
    review check_085d916a94dc_17 e = .matched ↔ confirmed check_085d916a94dc_17 e :=
  matched_iff check_085d916a94dc_17 e
example : tests check_085d916a94dc_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第三十八条（节选）　交通运输行业发展机构承担交通运输综合行政执法相关的技术支撑、服务保障等辅助性工作。
分工和事项分别核对
-/
def check_97e1d47f77c0_38 : Rule :=
  ⟨"交通运输行业发展机构", "", .undertake, none, "交通运输综合行政执法相关的技术支撑、服务保障等辅助性工作"⟩
theorem rule_97e1d47f77c0_38 (e : Evidence) :
    review check_97e1d47f77c0_38 e = .matched ↔ confirmed check_97e1d47f77c0_38 e :=
  matched_iff check_97e1d47f77c0_38 e
example : tests check_97e1d47f77c0_38 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第三十四条（节选）　省人民代表大会常务委员会人事代表工作委员会负责承办国家机关工作人员任免的具体工作。
分工和事项分别核对
-/
def check_18882679a19f_34 : Rule :=
  ⟨"省人民代表大会常务委员会人事代表工作委员会", "", .responsible, none, "承办国家机关工作人员任免的具体工作"⟩
theorem rule_18882679a19f_34 (e : Evidence) :
    review check_18882679a19f_34 e = .matched ↔ confirmed check_18882679a19f_34 e :=
  matched_iff check_18882679a19f_34 e
example : tests check_18882679a19f_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第六条（节选）　县级人民政府组织有关部门制定献血规划和计划，
分工和事项分别核对
-/
def check_ca6aba71fa52_6 : Rule :=
  ⟨"县级人民政府", "", .organize, none, "有关部门制定献血规划和计划"⟩
theorem rule_ca6aba71fa52_6 (e : Evidence) :
    review check_ca6aba71fa52_6 e = .matched ↔ confirmed check_ca6aba71fa52_6 e :=
  matched_iff check_ca6aba71fa52_6 e
example : tests check_ca6aba71fa52_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第四条（节选）　地方各级人民政府负责本行政区域的农村扶贫开发工作，
分工和明示地域核对
-/
def check_e3cbfb10407a_4 : Rule :=
  ⟨"地方各级人民政府", "", .responsible, (some "本行政区域的"), "农村扶贫开发工作"⟩
theorem rule_e3cbfb10407a_4 (e : Evidence) :
    review check_e3cbfb10407a_4 e = .matched ↔ confirmed check_e3cbfb10407a_4 e :=
  matched_iff check_e3cbfb10407a_4 e
example : tests check_e3cbfb10407a_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第三条（节选）　省人民政府农业机械主管部门主管全省农村机电提灌工作，
分工和明示地域核对
-/
def check_b6471b7a2ca4_3 : Rule :=
  ⟨"省人民政府农业机械主管部门", "", .inCharge, (some "全省"), "农村机电提灌工作"⟩
theorem rule_b6471b7a2ca4_3 (e : Evidence) :
    review check_b6471b7a2ca4_3 e = .matched ↔ confirmed check_b6471b7a2ca4_3 e :=
  matched_iff check_b6471b7a2ca4_3 e
example : tests check_b6471b7a2ca4_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第三十七条（节选）　嘉陵江流域县级以上地方人民政府负责划定河道、湖泊管理范围，
分工和事项分别核对
-/
def check_2776517efd7d_37 : Rule :=
  ⟨"嘉陵江流域县级以上地方人民政府", "", .responsible, none, "划定河道、湖泊管理范围"⟩
theorem rule_2776517efd7d_37 (e : Evidence) :
    review check_2776517efd7d_37 e = .matched ↔ confirmed check_2776517efd7d_37 e :=
  matched_iff check_2776517efd7d_37 e
example : tests check_2776517efd7d_37 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第三条（节选）　省国土资源行政主管部门统一负责全省的土地监察工作。
分工和明示地域核对
-/
def check_adafe324f6f5_3 : Rule :=
  ⟨"省国土资源行政主管部门", "统一", .responsible, (some "全省的"), "土地监察工作"⟩
theorem rule_adafe324f6f5_3 (e : Evidence) :
    review check_adafe324f6f5_3 e = .matched ↔ confirmed check_adafe324f6f5_3 e :=
  matched_iff check_adafe324f6f5_3 e
example : tests check_adafe324f6f5_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第三十二条（节选）　城乡环境卫生行政部门负责城乡道路、桥梁、地下通道、公共广场等公共区域的清扫、保洁，
分工和事项分别核对
-/
def check_3b3cf57934b0_32 : Rule :=
  ⟨"城乡环境卫生行政部门", "", .responsible, none, "城乡道路、桥梁、地下通道、公共广场等公共区域的清扫、保洁"⟩
theorem rule_3b3cf57934b0_32 (e : Evidence) :
    review check_3b3cf57934b0_32 e = .matched ↔ confirmed check_3b3cf57934b0_32 e :=
  matched_iff check_3b3cf57934b0_32 e
example : tests check_3b3cf57934b0_32 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第六条（节选）　省人民政府城市建设行政主管部门主管全省城市园林绿化工作。
分工和明示地域核对
-/
def check_69c6da57150c_6 : Rule :=
  ⟨"省人民政府城市建设行政主管部门", "", .inCharge, (some "全省"), "城市园林绿化工作"⟩
theorem rule_69c6da57150c_6 (e : Evidence) :
    review check_69c6da57150c_6 e = .matched ↔ confirmed check_69c6da57150c_6 e :=
  matched_iff check_69c6da57150c_6 e
example : tests check_69c6da57150c_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第七条（节选）　县级以上地方基层群众自治指导监督部门负责指导和监督本行政区域内的居民委员会选举工作。
分工和事项分别核对
-/
def check_460ad363fe79_7 : Rule :=
  ⟨"县级以上地方基层群众自治指导监督部门", "", .responsible, none, "指导和监督本行政区域内的居民委员会选举工作"⟩
theorem rule_460ad363fe79_7 (e : Evidence) :
    review check_460ad363fe79_7 e = .matched ↔ confirmed check_460ad363fe79_7 e :=
  matched_iff check_460ad363fe79_7 e
example : tests check_460ad363fe79_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第六条（节选）　开展城市管理相对集中行政处罚权工作的人民政府负责该项工作的组织和领导。
分工和事项分别核对
-/
def check_4e3d0b87b23a_6 : Rule :=
  ⟨"开展城市管理相对集中行政处罚权工作的人民政府", "", .responsible, none, "该项工作的组织和领导"⟩
theorem rule_4e3d0b87b23a_6 (e : Evidence) :
    review check_4e3d0b87b23a_6 e = .matched ↔ confirmed check_4e3d0b87b23a_6 e :=
  matched_iff check_4e3d0b87b23a_6 e
example : tests check_4e3d0b87b23a_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第三十九条（节选）　城镇节约用水管理部门负责中水设施的监督检查，
分工和事项分别核对
-/
def check_54a1352e089c_39 : Rule :=
  ⟨"城镇节约用水管理部门", "", .responsible, none, "中水设施的监督检查"⟩
theorem rule_54a1352e089c_39 (e : Evidence) :
    review check_54a1352e089c_39 e = .matched ↔ confirmed check_54a1352e089c_39 e :=
  matched_iff check_54a1352e089c_39 e
example : tests check_54a1352e089c_39 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第八条（节选）　规划设计单位负责移民安置相关规划设计，
分工和事项分别核对
-/
def check_eec87d4dc73c_8 : Rule :=
  ⟨"规划设计单位", "", .responsible, none, "移民安置相关规划设计"⟩
theorem rule_eec87d4dc73c_8 (e : Evidence) :
    review check_eec87d4dc73c_8 e = .matched ↔ confirmed check_eec87d4dc73c_8 e :=
  matched_iff check_eec87d4dc73c_8 e
example : tests check_eec87d4dc73c_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第四条（节选）　省人民政府劳动保障行政部门主管全省的失业保险工作。
分工和明示地域核对
-/
def check_de1a15ab58c6_4 : Rule :=
  ⟨"省人民政府劳动保障行政部门", "", .inCharge, (some "全省的"), "失业保险工作"⟩
theorem rule_de1a15ab58c6_4 (e : Evidence) :
    review check_de1a15ab58c6_4 e = .matched ↔ confirmed check_de1a15ab58c6_4 e :=
  matched_iff check_de1a15ab58c6_4 e
example : tests check_de1a15ab58c6_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第八条（节选）　网信部门负责统筹网络信息内容监督管理工作，
分工和事项分别核对
-/
def check_2ec83db58aa3_8 : Rule :=
  ⟨"网信部门", "", .responsible, none, "统筹网络信息内容监督管理工作"⟩
theorem rule_2ec83db58aa3_8 (e : Evidence) :
    review check_2ec83db58aa3_8 e = .matched ↔ confirmed check_2ec83db58aa3_8 e :=
  matched_iff check_2ec83db58aa3_8 e
example : tests check_2ec83db58aa3_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第九条（节选）　邮政管理部门负责寄递渠道的安全监督管理，
分工和事项分别核对
-/
def check_2ec83db58aa3_9 : Rule :=
  ⟨"邮政管理部门", "", .responsible, none, "寄递渠道的安全监督管理"⟩
theorem rule_2ec83db58aa3_9 (e : Evidence) :
    review check_2ec83db58aa3_9 e = .matched ↔ confirmed check_2ec83db58aa3_9 e :=
  matched_iff check_2ec83db58aa3_9 e
example : tests check_2ec83db58aa3_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第五条（节选）　县级以上地方人民政府审计机关负责政府投资建设项目审计工作，
分工和事项分别核对
-/
def check_cf9894ad5548_5 : Rule :=
  ⟨"县级以上地方人民政府审计机关", "", .responsible, none, "政府投资建设项目审计工作"⟩
theorem rule_cf9894ad5548_5 (e : Evidence) :
    review check_cf9894ad5548_5 e = .matched ↔ confirmed check_cf9894ad5548_5 e :=
  matched_iff check_cf9894ad5548_5 e
example : tests check_cf9894ad5548_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第二十八条（节选）　县级以上机关事务管理部门负责本级机关公职人员租赁住房的统一规划、建设、管理等工作，
分工和事项分别核对
-/
def check_95d83ec817d1_28 : Rule :=
  ⟨"县级以上机关事务管理部门", "", .responsible, none, "本级机关公职人员租赁住房的统一规划、建设、管理等工作"⟩
theorem rule_95d83ec817d1_28 (e : Evidence) :
    review check_95d83ec817d1_28 e = .matched ↔ confirmed check_95d83ec817d1_28 e :=
  matched_iff check_95d83ec817d1_28 e
example : tests check_95d83ec817d1_28 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第七条（节选）　县级以上地方基层群众自治指导监督部门负责指导和监督本行政区域内的村民委员会选举工作。
分工和事项分别核对
-/
def check_68b2532774be_7 : Rule :=
  ⟨"县级以上地方基层群众自治指导监督部门", "", .responsible, none, "指导和监督本行政区域内的村民委员会选举工作"⟩
theorem rule_68b2532774be_7 (e : Evidence) :
    review check_68b2532774be_7 e = .matched ↔ confirmed check_68b2532774be_7 e :=
  matched_iff check_68b2532774be_7 e
example : tests check_68b2532774be_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第八条（节选）　县级以上地方人民政府林业草原主管部门组织开展林木种质资源普查、收集、整理、鉴定、登记、保存、交流和利用等工作，
分工和事项分别核对
-/
def check_87c33af3c91a_8 : Rule :=
  ⟨"县级以上地方人民政府林业草原主管部门", "", .organize, none, "开展林木种质资源普查、收集、整理、鉴定、登记、保存、交流和利用等工作"⟩
theorem rule_87c33af3c91a_8 (e : Evidence) :
    review check_87c33af3c91a_8 e = .matched ↔ confirmed check_87c33af3c91a_8 e :=
  matched_iff check_87c33af3c91a_8 e
example : tests check_87c33af3c91a_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第五条（节选）　县级以上地方各级档案主管部门主管本行政区域内的档案工作，
分工和明示地域核对
-/
def check_0228fd29d47e_5 : Rule :=
  ⟨"县级以上地方各级档案主管部门", "", .inCharge, (some "本行政区域内的"), "档案工作"⟩
theorem rule_0228fd29d47e_5 (e : Evidence) :
    review check_0228fd29d47e_5 e = .matched ↔ confirmed check_0228fd29d47e_5 e :=
  matched_iff check_0228fd29d47e_5 e
example : tests check_0228fd29d47e_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第十九条（节选）　省人民政府水行政主管部门负责全省水文监测资料汇交的监督管理，
分工和明示地域核对
-/
def check_4a58e0a5b1a2_19 : Rule :=
  ⟨"省人民政府水行政主管部门", "", .responsible, (some "全省"), "水文监测资料汇交的监督管理"⟩
theorem rule_4a58e0a5b1a2_19 (e : Evidence) :
    review check_4a58e0a5b1a2_19 e = .matched ↔ confirmed check_4a58e0a5b1a2_19 e :=
  matched_iff check_4a58e0a5b1a2_19 e
example : tests check_4a58e0a5b1a2_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第四条（节选）　省人民政府交通行政主管部门主管全省港口行政工作，
分工和明示地域核对
-/
def check_23adc7135764_4 : Rule :=
  ⟨"省人民政府交通行政主管部门", "", .inCharge, (some "全省"), "港口行政工作"⟩
theorem rule_23adc7135764_4 (e : Evidence) :
    review check_23adc7135764_4 e = .matched ↔ confirmed check_23adc7135764_4 e :=
  matched_iff check_23adc7135764_4 e
example : tests check_23adc7135764_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第十二条（节选）　地方各级爱国卫生运动委员会负责组织健康四川活动月相关活动，
分工和事项分别核对
-/
def check_8e0aa98900ac_12 : Rule :=
  ⟨"地方各级爱国卫生运动委员会", "", .responsible, none, "组织健康四川活动月相关活动"⟩
theorem rule_8e0aa98900ac_12 (e : Evidence) :
    review check_8e0aa98900ac_12 e = .matched ↔ confirmed check_8e0aa98900ac_12 e :=
  matched_iff check_8e0aa98900ac_12 e
example : tests check_8e0aa98900ac_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第十七条（节选）　县级以上地方人民政府环境保护主管部门组织开展本行政区域的生态环境质量监测、污染源及辐射源监督性监测和突发环境事件应急监测，
分工和事项分别核对
-/
def check_e344322d1fe5_17 : Rule :=
  ⟨"县级以上地方人民政府环境保护主管部门", "", .organize, none, "开展本行政区域的生态环境质量监测、污染源及辐射源监督性监测和突发环境事件应急监测"⟩
theorem rule_e344322d1fe5_17 (e : Evidence) :
    review check_e344322d1fe5_17 e = .matched ↔ confirmed check_e344322d1fe5_17 e :=
  matched_iff check_e344322d1fe5_17 e
example : tests check_e344322d1fe5_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第四条（节选）　县级以上人民政府有关部门协助同级地质矿产行政主管部门实施本条例。
分工和事项分别核对
-/
def check_0f49f4e0d995_4 : Rule :=
  ⟨"县级以上人民政府有关部门", "", .assist, none, "同级地质矿产行政主管部门实施本条例"⟩
theorem rule_0f49f4e0d995_4 (e : Evidence) :
    review check_0f49f4e0d995_4 e = .matched ↔ confirmed check_0f49f4e0d995_4 e :=
  matched_iff check_0f49f4e0d995_4 e
example : tests check_0f49f4e0d995_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第五条（节选）　社会保障卡合作金融机构负责社会保障卡金融功能的服务和保障，
分工和事项分别核对
-/
def check_8b2d32049fc0_5 : Rule :=
  ⟨"社会保障卡合作金融机构", "", .responsible, none, "社会保障卡金融功能的服务和保障"⟩
theorem rule_8b2d32049fc0_5 (e : Evidence) :
    review check_8b2d32049fc0_5 e = .matched ↔ confirmed check_8b2d32049fc0_5 e :=
  matched_iff check_8b2d32049fc0_5 e
example : tests check_8b2d32049fc0_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第五条（节选）　县级以上地方各级人民政府统计机构主管本行政区域内的统计工作。
分工和明示地域核对
-/
def check_931a7814ace7_5 : Rule :=
  ⟨"县级以上地方各级人民政府统计机构", "", .inCharge, (some "本行政区域内的"), "统计工作"⟩
theorem rule_931a7814ace7_5 (e : Evidence) :
    review check_931a7814ace7_5 e = .matched ↔ confirmed check_931a7814ace7_5 e :=
  matched_iff check_931a7814ace7_5 e
example : tests check_931a7814ace7_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第三十一条（节选）　县级以上地方各级人民政府统计机构负责查处本行政区域内的统计违法案件，
分工和事项分别核对
-/
def check_931a7814ace7_31 : Rule :=
  ⟨"县级以上地方各级人民政府统计机构", "", .responsible, none, "查处本行政区域内的统计违法案件"⟩
theorem rule_931a7814ace7_31 (e : Evidence) :
    review check_931a7814ace7_31 e = .matched ↔ confirmed check_931a7814ace7_31 e :=
  matched_iff check_931a7814ace7_31 e
example : tests check_931a7814ace7_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第五条（节选）　县级以上地方人民政府的绿化委员会统一负责本行政区域绿化工作，
分工和事项分别核对
-/
def check_1da57659e7a6_5 : Rule :=
  ⟨"县级以上地方人民政府的绿化委员会", "统一", .responsible, none, "本行政区域绿化工作"⟩
theorem rule_1da57659e7a6_5 (e : Evidence) :
    review check_1da57659e7a6_5 e = .matched ↔ confirmed check_1da57659e7a6_5 e :=
  matched_iff check_1da57659e7a6_5 e
example : tests check_1da57659e7a6_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第四条（节选）　省农业行政主管部门负责全省蚕种管理工作，
分工和明示地域核对
-/
def check_d25c6b33b03c_4 : Rule :=
  ⟨"省农业行政主管部门", "", .responsible, (some "全省"), "蚕种管理工作"⟩
theorem rule_d25c6b33b03c_4 (e : Evidence) :
    review check_d25c6b33b03c_4 e = .matched ↔ confirmed check_d25c6b33b03c_4 e :=
  matched_iff check_d25c6b33b03c_4 e
example : tests check_d25c6b33b03c_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第五条（节选）　审计机关对本级人民政府财政部门具体组织本级预算执行的情况，
分工和事项分别核对
-/
def check_1efee7485f97_5 : Rule :=
  ⟨"审计机关对本级人民政府财政部门", "具体", .organize, none, "本级预算执行的情况"⟩
theorem rule_1efee7485f97_5 (e : Evidence) :
    review check_1efee7485f97_5 e = .matched ↔ confirmed check_1efee7485f97_5 e :=
  matched_iff check_1efee7485f97_5 e
example : tests check_1efee7485f97_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第十七条（节选）　赤水河流域县级以上地方人民政府负责划定赤水河流域河道管理范围，
分工和事项分别核对
-/
def check_f328f43bb027_17 : Rule :=
  ⟨"赤水河流域县级以上地方人民政府", "", .responsible, none, "划定赤水河流域河道管理范围"⟩
theorem rule_f328f43bb027_17 (e : Evidence) :
    review check_f328f43bb027_17 e = .matched ↔ confirmed check_f328f43bb027_17 e :=
  matched_iff check_f328f43bb027_17 e
example : tests check_f328f43bb027_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第十八条（节选）　灌区内县级以上地方人民政府负责都江堰水利工程建设征地补偿安置工作，
分工和事项分别核对
-/
def check_5cd03b01ac95_18 : Rule :=
  ⟨"灌区内县级以上地方人民政府", "", .responsible, none, "都江堰水利工程建设征地补偿安置工作"⟩
theorem rule_5cd03b01ac95_18 (e : Evidence) :
    review check_5cd03b01ac95_18 e = .matched ↔ confirmed check_5cd03b01ac95_18 e :=
  matched_iff check_5cd03b01ac95_18 e
example : tests check_5cd03b01ac95_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第八条（节选）　县级以上地方人民政府劳动保障部门主管集体合同的审查，
分工和事项分别核对
-/
def check_88b13df21348_8 : Rule :=
  ⟨"县级以上地方人民政府劳动保障部门", "", .inCharge, none, "集体合同的审查"⟩
theorem rule_88b13df21348_8 (e : Evidence) :
    review check_88b13df21348_8 e = .matched ↔ confirmed check_88b13df21348_8 e :=
  matched_iff check_88b13df21348_8 e
example : tests check_88b13df21348_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第六条（节选）　县级以上地方人民政府财政部门主管本级非税收入征收监督管理工作。
分工和事项分别核对
-/
def check_9285a0a8458d_6 : Rule :=
  ⟨"县级以上地方人民政府财政部门", "", .inCharge, none, "本级非税收入征收监督管理工作"⟩
theorem rule_9285a0a8458d_6 (e : Evidence) :
    review check_9285a0a8458d_6 e = .matched ↔ confirmed check_9285a0a8458d_6 e :=
  matched_iff check_9285a0a8458d_6 e
example : tests check_9285a0a8458d_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第三条（节选）　省人民政府交通运输主管部门主管全省高速公路工作。
分工和明示地域核对
-/
def check_e5669cdbddaf_3 : Rule :=
  ⟨"省人民政府交通运输主管部门", "", .inCharge, (some "全省"), "高速公路工作"⟩
theorem rule_e5669cdbddaf_3 (e : Evidence) :
    review check_e5669cdbddaf_3 e = .matched ↔ confirmed check_e5669cdbddaf_3 e :=
  matched_iff check_e5669cdbddaf_3 e
example : tests check_e5669cdbddaf_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
