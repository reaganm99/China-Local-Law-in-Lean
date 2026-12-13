import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第二条（节选）　四川省实行九年义务教育制度。
制度运行与推行核对
-/
def check_605d6b3b40ef_2 : Rule :=
  ⟨"四川省", .stated, "", .operate, none, "九年义务教育制度"⟩
theorem rule_605d6b3b40ef_2 (e : Evidence) :
    review check_605d6b3b40ef_2 e = .matched ↔ confirmed check_605d6b3b40ef_2 e :=
  matched_iff check_605d6b3b40ef_2 e
example : tests check_605d6b3b40ef_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第三十五条（节选）　政府还贷收费公路项目实行市（州）统一管理。
制度运行与推行核对
-/
def check_2767d51d3de0_35 : Rule :=
  ⟨"政府还贷收费公路项目", .stated, "", .operate, none, "市（州）统一管理"⟩
theorem rule_2767d51d3de0_35 (e : Evidence) :
    review check_2767d51d3de0_35 e = .matched ↔ confirmed check_2767d51d3de0_35 e :=
  matched_iff check_2767d51d3de0_35 e
example : tests check_2767d51d3de0_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第三十九条（节选）　国有、集体企业及其控股企业、事业单位应当实行厂务公开制度。
制度运行与推行核对
-/
def check_77dc3832dd4d_39 : Rule :=
  ⟨"国有、集体企业及其控股企业、事业单位", .duty, "", .operate, none, "厂务公开制度"⟩
theorem rule_77dc3832dd4d_39 (e : Evidence) :
    review check_77dc3832dd4d_39 e = .matched ↔ confirmed check_77dc3832dd4d_39 e :=
  matched_iff check_77dc3832dd4d_39 e
example : tests check_77dc3832dd4d_39 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第二十三条（节选）　防汛物资实行分级负担、分级储备、分级管理。
制度运行与推行核对
-/
def check_45377f78dd0a_23 : Rule :=
  ⟨"防汛物资", .stated, "", .operate, none, "分级负担、分级储备、分级管理"⟩
theorem rule_45377f78dd0a_23 (e : Evidence) :
    review check_45377f78dd0a_23 e = .matched ↔ confirmed check_45377f78dd0a_23 e :=
  matched_iff check_45377f78dd0a_23 e
example : tests check_45377f78dd0a_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第三十七条（节选）　世界遗产地实行访客限额管理。
制度运行与推行核对
-/
def check_bd567fc22f64_37 : Rule :=
  ⟨"世界遗产地", .stated, "", .operate, none, "访客限额管理"⟩
theorem rule_bd567fc22f64_37 (e : Evidence) :
    review check_bd567fc22f64_37 e = .matched ↔ confirmed check_bd567fc22f64_37 e :=
  matched_iff check_bd567fc22f64_37 e
example : tests check_bd567fc22f64_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第六条（节选）　对产品质量实行以抽查为主要方式的监督检查制度。
制度运行与推行核对
-/
def check_cbb4cd943c9c_6 : Rule :=
  ⟨"对产品质量", .stated, "", .operate, none, "以抽查为主要方式的监督检查制度"⟩
theorem rule_cbb4cd943c9c_6 (e : Evidence) :
    review check_cbb4cd943c9c_6 e = .matched ↔ confirmed check_cbb4cd943c9c_6 e :=
  matched_iff check_cbb4cd943c9c_6 e
example : tests check_cbb4cd943c9c_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第六条（节选）　省、市（州）、县（市、区）建立公共文化服务综合协调机制，
制度建设动作核对
-/
def check_82476df2b9e5_6 : Rule :=
  ⟨"省、市（州）、县（市、区）", .stated, "", .establish, none, "公共文化服务综合协调机制"⟩
theorem rule_82476df2b9e5_6 (e : Evidence) :
    review check_82476df2b9e5_6 e = .matched ↔ confirmed check_82476df2b9e5_6 e :=
  matched_iff check_82476df2b9e5_6 e
example : tests check_82476df2b9e5_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第九条（节选）　省人民政府交通运输主管部门建立全省标准统一、衔接配套的农村公路数字化管理和服务体系，
制度建设动作核对
-/
def check_a98e25c936a4_9 : Rule :=
  ⟨"省人民政府交通运输主管部门", .stated, "", .establish, none, "全省标准统一、衔接配套的农村公路数字化管理和服务体系"⟩
theorem rule_a98e25c936a4_9 (e : Evidence) :
    review check_a98e25c936a4_9 e = .matched ↔ confirmed check_a98e25c936a4_9 e :=
  matched_iff check_a98e25c936a4_9 e
example : tests check_a98e25c936a4_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第三条（节选）　省人民政府建立反不正当竞争工作协调机制，
制度建设动作核对
-/
def check_4b3d5bda42de_3 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "反不正当竞争工作协调机制"⟩
theorem rule_4b3d5bda42de_3 (e : Evidence) :
    review check_4b3d5bda42de_3 e = .matched ↔ confirmed check_4b3d5bda42de_3 e :=
  matched_iff check_4b3d5bda42de_3 e
example : tests check_4b3d5bda42de_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第二十三条（节选）　嘉陵江流域建立健全水环境质量监测和水污染物排放监测等监测网络体系。
制度建立和完善分项核对
-/
def check_2776517efd7d_23 : Rule :=
  ⟨"嘉陵江流域", .stated, "", .establish, (some .strengthen), "水环境质量监测和水污染物排放监测等监测网络体系"⟩
theorem rule_2776517efd7d_23 (e : Evidence) :
    review check_2776517efd7d_23 e = .matched ↔ confirmed check_2776517efd7d_23 e :=
  matched_iff check_2776517efd7d_23 e
example : tests check_2776517efd7d_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第九十二条（节选）　嘉陵江流域省、市、县级司法机关与相邻省、直辖市同级司法机关协同建立健全流域保护司法工作协作机制，
制度建立和完善分项核对
-/
def check_2776517efd7d_92 : Rule :=
  ⟨"嘉陵江流域省、市、县级司法机关与相邻省、直辖市同级司法机关", .stated, "协同", .establish, (some .strengthen), "流域保护司法工作协作机制"⟩
theorem rule_2776517efd7d_92 (e : Evidence) :
    review check_2776517efd7d_92 e = .matched ↔ confirmed check_2776517efd7d_92 e :=
  matched_iff check_2776517efd7d_92 e
example : tests check_2776517efd7d_92 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第三十六条（节选）　国家和省投资的重大建设项目依法实行稽察特派员制度，
制度运行与推行核对
-/
def check_14484e8f536d_36 : Rule :=
  ⟨"国家和省投资的重大建设项目", .stated, "依法", .operate, none, "稽察特派员制度"⟩
theorem rule_14484e8f536d_36 (e : Evidence) :
    review check_14484e8f536d_36 e = .matched ↔ confirmed check_14484e8f536d_36 e :=
  matched_iff check_14484e8f536d_36 e
example : tests check_14484e8f536d_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第六十一条（节选）　本省依法实行土壤污染防治目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_bc2c28dcaf05_61 : Rule :=
  ⟨"本省", .stated, "依法", .operate, none, "土壤污染防治目标责任制和考核评价制度"⟩
theorem rule_bc2c28dcaf05_61 (e : Evidence) :
    review check_bc2c28dcaf05_61 e = .matched ↔ confirmed check_bc2c28dcaf05_61 e :=
  matched_iff check_bc2c28dcaf05_61 e
example : tests check_bc2c28dcaf05_61 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第八条（节选）　省人民政府与毗邻省、自治区、直辖市在地质灾害防治方面建立区域协同联动工作机制。
制度建设动作核对
-/
def check_8e7ec063d542_8 : Rule :=
  ⟨"省人民政府与毗邻省、自治区、直辖市在地质灾害防治方面", .stated, "", .establish, none, "区域协同联动工作机制"⟩
theorem rule_8e7ec063d542_8 (e : Evidence) :
    review check_8e7ec063d542_8 e = .matched ↔ confirmed check_8e7ec063d542_8 e :=
  matched_iff check_8e7ec063d542_8 e
example : tests check_8e7ec063d542_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第十五条（节选）　城乡环境综合治理工作实行责任区制度。
制度运行与推行核对
-/
def check_3b3cf57934b0_15 : Rule :=
  ⟨"城乡环境综合治理工作", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_3b3cf57934b0_15 (e : Evidence) :
    review check_3b3cf57934b0_15 e = .matched ↔ confirmed check_3b3cf57934b0_15 e :=
  matched_iff check_3b3cf57934b0_15 e
example : tests check_3b3cf57934b0_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第四十二条（节选）　城市供水价格实行听证制度和公示制度。
制度运行与推行核对
-/
def check_c9d1e62c7bd2_42 : Rule :=
  ⟨"城市供水价格", .stated, "", .operate, none, "听证制度和公示制度"⟩
theorem rule_c9d1e62c7bd2_42 (e : Evidence) :
    review check_c9d1e62c7bd2_42 e = .matched ↔ confirmed check_c9d1e62c7bd2_42 e :=
  matched_iff check_c9d1e62c7bd2_42 e
example : tests check_c9d1e62c7bd2_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第四条（节选）　地方人民政府生态环境主管部门对大气污染防治实施统一监督管理，
制度运行与推行核对
-/
def check_f8489137bad8_4 : Rule :=
  ⟨"地方人民政府生态环境主管部门对大气污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_f8489137bad8_4 (e : Evidence) :
    review check_f8489137bad8_4 e = .matched ↔ confirmed check_f8489137bad8_4 e :=
  matched_iff check_f8489137bad8_4 e
example : tests check_f8489137bad8_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第二十三条（节选）　天然林资源保护实行监察制度。
制度运行与推行核对
-/
def check_0b15e21c1158_23 : Rule :=
  ⟨"天然林资源保护", .stated, "", .operate, none, "监察制度"⟩
theorem rule_0b15e21c1158_23 (e : Evidence) :
    review check_0b15e21c1158_23 e = .matched ↔ confirmed check_0b15e21c1158_23 e :=
  matched_iff check_0b15e21c1158_23 e
example : tests check_0b15e21c1158_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第十九条（节选）　安装、使用卫星电视广播地面接收设施实行许可制度。
制度运行与推行核对
-/
def check_e334d9eded5e_19 : Rule :=
  ⟨"安装、使用卫星电视广播地面接收设施", .stated, "", .operate, none, "许可制度"⟩
theorem rule_e334d9eded5e_19 (e : Evidence) :
    review check_e334d9eded5e_19 e = .matched ↔ confirmed check_e334d9eded5e_19 e :=
  matched_iff check_e334d9eded5e_19 e
example : tests check_e334d9eded5e_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第三十三条（节选）　省数据管理机构会同相关部门建立数据交易管理制度，
制度建设动作核对
-/
def check_183c35c39f87_33 : Rule :=
  ⟨"省数据管理机构会同相关部门", .stated, "", .establish, none, "数据交易管理制度"⟩
theorem rule_183c35c39f87_33 (e : Evidence) :
    review check_183c35c39f87_33 e = .matched ↔ confirmed check_183c35c39f87_33 e :=
  matched_iff check_183c35c39f87_33 e
example : tests check_183c35c39f87_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第五十八条（节选）　省网信部门会同有关部门建立健全数据安全风险评估、报告、信息共享、监测预警机制，
制度建立和完善分项核对
-/
def check_183c35c39f87_58 : Rule :=
  ⟨"省网信部门会同有关部门", .stated, "", .establish, (some .strengthen), "数据安全风险评估、报告、信息共享、监测预警机制"⟩
theorem rule_183c35c39f87_58 (e : Evidence) :
    review check_183c35c39f87_58 e = .matched ↔ confirmed check_183c35c39f87_58 e :=
  matched_iff check_183c35c39f87_58 e
example : tests check_183c35c39f87_58 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第五十九条（节选）　省网信部门会同有关部门建立健全数据安全应急处置机制，
制度建立和完善分项核对
-/
def check_183c35c39f87_59 : Rule :=
  ⟨"省网信部门会同有关部门", .stated, "", .establish, (some .strengthen), "数据安全应急处置机制"⟩
theorem rule_183c35c39f87_59 (e : Evidence) :
    review check_183c35c39f87_59 e = .matched ↔ confirmed check_183c35c39f87_59 e :=
  matched_iff check_183c35c39f87_59 e
example : tests check_183c35c39f87_59 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第五十五条（节选）　泸沽湖保护实行目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_1c156a77d699_55 : Rule :=
  ⟨"泸沽湖保护", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_1c156a77d699_55 (e : Evidence) :
    review check_1c156a77d699_55 e = .matched ↔ confirmed check_1c156a77d699_55 e :=
  matched_iff check_1c156a77d699_55 e
example : tests check_1c156a77d699_55 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第五十六条（节选）　省人民政府与云南省人民政府共同建立泸沽湖联席会议协调机制，
制度建设动作核对
-/
def check_1c156a77d699_56 : Rule :=
  ⟨"省人民政府与云南省人民政府", .stated, "共同", .establish, none, "泸沽湖联席会议协调机制"⟩
theorem rule_1c156a77d699_56 (e : Evidence) :
    review check_1c156a77d699_56 e = .matched ↔ confirmed check_1c156a77d699_56 e :=
  matched_iff check_1c156a77d699_56 e
example : tests check_1c156a77d699_56 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第十七条（节选）　省市场监管（知识产权）部门建立专利开放许可信息披露机制，
制度建设动作核对
-/
def check_679f42f8e08b_17 : Rule :=
  ⟨"省市场监管（知识产权）部门", .stated, "", .establish, none, "专利开放许可信息披露机制"⟩
theorem rule_679f42f8e08b_17 (e : Evidence) :
    review check_679f42f8e08b_17 e = .matched ↔ confirmed check_679f42f8e08b_17 e :=
  matched_iff check_679f42f8e08b_17 e
example : tests check_679f42f8e08b_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第二十九条（节选）　本省建立行政保护与司法保护相结合的知识产权保护机制，
制度建设动作核对
-/
def check_679f42f8e08b_29 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "行政保护与司法保护相结合的知识产权保护机制"⟩
theorem rule_679f42f8e08b_29 (e : Evidence) :
    review check_679f42f8e08b_29 e = .matched ↔ confirmed check_679f42f8e08b_29 e :=
  matched_iff check_679f42f8e08b_29 e
example : tests check_679f42f8e08b_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第五十条（节选）　电子商务平台经营者应当依法建立知识产权内部管理机制和侵权快速反应机制，
制度建设动作核对
-/
def check_679f42f8e08b_50 : Rule :=
  ⟨"电子商务平台经营者", .duty, "依法", .establish, none, "知识产权内部管理机制和侵权快速反应机制"⟩
theorem rule_679f42f8e08b_50 (e : Evidence) :
    review check_679f42f8e08b_50 e = .matched ↔ confirmed check_679f42f8e08b_50 e :=
  matched_iff check_679f42f8e08b_50 e
example : tests check_679f42f8e08b_50 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第九条（节选）　勘查矿产资源实行统一的区块登记管理制度。
制度运行与推行核对
-/
def check_0f49f4e0d995_9 : Rule :=
  ⟨"勘查矿产资源", .stated, "", .operate, none, "统一的区块登记管理制度"⟩
theorem rule_0f49f4e0d995_9 (e : Evidence) :
    review check_0f49f4e0d995_9 e = .matched ↔ confirmed check_0f49f4e0d995_9 e :=
  matched_iff check_0f49f4e0d995_9 e
example : tests check_0f49f4e0d995_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第九条（节选）　本省建立健全社会信用体系，
制度建立和完善分项核对
-/
def check_cce8bf4aba01_9 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "社会信用体系"⟩
theorem rule_cce8bf4aba01_9 (e : Evidence) :
    review check_cce8bf4aba01_9 e = .matched ↔ confirmed check_cce8bf4aba01_9 e :=
  matched_iff check_cce8bf4aba01_9 e
example : tests check_cce8bf4aba01_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第四十三条（节选）　省人民政府建立区域科技创新合作机制，
制度建设动作核对
-/
def check_f741a7a60715_43 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "区域科技创新合作机制"⟩
theorem rule_f741a7a60715_43 (e : Evidence) :
    review check_f741a7a60715_43 e = .matched ↔ confirmed check_f741a7a60715_43 e :=
  matched_iff check_f741a7a60715_43 e
example : tests check_f741a7a60715_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第五十八条（节选）　省人民政府统计部门会同同级科学技术行政部门健全科学技术统计调查制度和创新调查制度，
制度建设动作核对
-/
def check_f741a7a60715_58 : Rule :=
  ⟨"省人民政府统计部门会同同级科学技术行政部门", .stated, "", .strengthen, none, "科学技术统计调查制度和创新调查制度"⟩
theorem rule_f741a7a60715_58 (e : Evidence) :
    review check_f741a7a60715_58 e = .matched ↔ confirmed check_f741a7a60715_58 e :=
  matched_iff check_f741a7a60715_58 e
example : tests check_f741a7a60715_58 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第十一条（节选）　人民检察院完善参与纠纷化解工作机制，
制度建设动作核对
-/
def check_626c251a338b_11 : Rule :=
  ⟨"人民检察院", .stated, "", .improve, none, "参与纠纷化解工作机制"⟩
theorem rule_626c251a338b_11 (e : Evidence) :
    review check_626c251a338b_11 e = .matched ↔ confirmed check_626c251a338b_11 e :=
  matched_iff check_626c251a338b_11 e
example : tests check_626c251a338b_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第四十二条（节选）　有关国家机关、人民团体和社会组织建立健全调解组织、调解员名册管理制度，
制度建立和完善分项核对
-/
def check_626c251a338b_42 : Rule :=
  ⟨"有关国家机关、人民团体和社会", .stated, "组织", .establish, (some .strengthen), "调解组织、调解员名册管理制度"⟩
theorem rule_626c251a338b_42 (e : Evidence) :
    review check_626c251a338b_42 e = .matched ↔ confirmed check_626c251a338b_42 e :=
  matched_iff check_626c251a338b_42 e
example : tests check_626c251a338b_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第十条（节选）　本省建立红色资源名录制度。
制度建设动作核对
-/
def check_0896c3aaf8a9_10 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "红色资源名录制度"⟩
theorem rule_0896c3aaf8a9_10 (e : Evidence) :
    review check_0896c3aaf8a9_10 e = .matched ↔ confirmed check_0896c3aaf8a9_10 e :=
  matched_iff check_0896c3aaf8a9_10 e
example : tests check_0896c3aaf8a9_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第十三条（节选）　红色资源名录实行动态管理。
制度运行与推行核对
-/
def check_0896c3aaf8a9_13 : Rule :=
  ⟨"红色资源名录", .stated, "", .operate, none, "动态管理"⟩
theorem rule_0896c3aaf8a9_13 (e : Evidence) :
    review check_0896c3aaf8a9_13 e = .matched ↔ confirmed check_0896c3aaf8a9_13 e :=
  matched_iff check_0896c3aaf8a9_13 e
example : tests check_0896c3aaf8a9_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第四条（节选）　水源所在地的各级人民政府建立政府、村级组织、企业、居民等各方面参与的共建共管共享机制，
制度建设动作核对
-/
def check_e9444439b58a_4 : Rule :=
  ⟨"水源所在地的各级人民政府", .stated, "", .establish, none, "政府、村级组织、企业、居民等各方面参与的共建共管共享机制"⟩
theorem rule_e9444439b58a_4 (e : Evidence) :
    review check_e9444439b58a_4 e = .matched ↔ confirmed check_e9444439b58a_4 e :=
  matched_iff check_e9444439b58a_4 e
example : tests check_e9444439b58a_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第十条（节选）　新蚕品种实行省统一审定制度。
制度运行与推行核对
-/
def check_d25c6b33b03c_10 : Rule :=
  ⟨"新蚕品种", .stated, "", .operate, none, "省统一审定制度"⟩
theorem rule_d25c6b33b03c_10 (e : Evidence) :
    review check_d25c6b33b03c_10 e = .matched ↔ confirmed check_d25c6b33b03c_10 e :=
  matched_iff check_d25c6b33b03c_10 e
example : tests check_d25c6b33b03c_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第二十三条（节选）　县级蚕种经营单位向农民销售普通蚕种实行许可制度，
制度运行与推行核对
-/
def check_d25c6b33b03c_23 : Rule :=
  ⟨"县级蚕种经营单位向农民销售普通蚕种", .stated, "", .operate, none, "许可制度"⟩
theorem rule_d25c6b33b03c_23 (e : Evidence) :
    review check_d25c6b33b03c_23 e = .matched ↔ confirmed check_d25c6b33b03c_23 e :=
  matched_iff check_d25c6b33b03c_23 e
example : tests check_d25c6b33b03c_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第七条（节选）　依法依规对本行政区域内的资产评估行业实施监督管理。
制度运行与推行核对
-/
def check_5fe52c96f18d_7 : Rule :=
  ⟨"依法依规对本行政区域内的资产评估行业", .stated, "", .implement, none, "监督管理"⟩
theorem rule_5fe52c96f18d_7 (e : Evidence) :
    review check_5fe52c96f18d_7 e = .matched ↔ confirmed check_5fe52c96f18d_7 e :=
  matched_iff check_5fe52c96f18d_7 e
example : tests check_5fe52c96f18d_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第三十三条（节选）　赤水河流域实行重点水污染物排放总量控制制度。
制度运行与推行核对
-/
def check_f328f43bb027_33 : Rule :=
  ⟨"赤水河流域", .stated, "", .operate, none, "重点水污染物排放总量控制制度"⟩
theorem rule_f328f43bb027_33 (e : Evidence) :
    review check_f328f43bb027_33 e = .matched ↔ confirmed check_f328f43bb027_33 e :=
  matched_iff check_f328f43bb027_33 e
example : tests check_f328f43bb027_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第五十六条（节选）　省人民政府与邻省同级人民政府共同建立赤水河流域联席会议协调机制，
制度建设动作核对
-/
def check_f328f43bb027_56 : Rule :=
  ⟨"省人民政府与邻省同级人民政府", .stated, "共同", .establish, none, "赤水河流域联席会议协调机制"⟩
theorem rule_f328f43bb027_56 (e : Evidence) :
    review check_f328f43bb027_56 e = .matched ↔ confirmed check_f328f43bb027_56 e :=
  matched_iff check_f328f43bb027_56 e
example : tests check_f328f43bb027_56 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第三十五条（节选）　快递业务经营许可证实行年度报告制度。
制度运行与推行核对
-/
def check_128215ca4c03_35 : Rule :=
  ⟨"快递业务经营许可证", .stated, "", .operate, none, "年度报告制度"⟩
theorem rule_128215ca4c03_35 (e : Evidence) :
    review check_128215ca4c03_35 e = .matched ↔ confirmed check_128215ca4c03_35 e :=
  matched_iff check_128215ca4c03_35 e
example : tests check_128215ca4c03_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第二十一条（节选）　长江防护林体系建设实行阶段检查、年度检查、竣工验收的制度。
制度运行与推行核对
-/
def check_e5ac3e7d973e_21 : Rule :=
  ⟨"长江防护林体系建设", .stated, "", .operate, none, "阶段检查、年度检查、竣工验收的制度"⟩
theorem rule_e5ac3e7d973e_21 (e : Evidence) :
    review check_e5ac3e7d973e_21 e = .matched ↔ confirmed check_e5ac3e7d973e_21 e :=
  matched_iff check_e5ac3e7d973e_21 e
example : tests check_e5ac3e7d973e_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第七条（节选）　政府劳动保障部门、企业经营者组织、工会组织建立劳动关系三方协调机制，
制度建设动作核对
-/
def check_88b13df21348_7 : Rule :=
  ⟨"政府劳动保障部门、企业经营者组织、工会", .stated, "组织", .establish, none, "劳动关系三方协调机制"⟩
theorem rule_88b13df21348_7 (e : Evidence) :
    review check_88b13df21348_7 e = .matched ↔ confirmed check_88b13df21348_7 e :=
  matched_iff check_88b13df21348_7 e
example : tests check_88b13df21348_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第三条（节选）　四川省饮用水水源实行饮用水水源保护区制度。
制度运行与推行核对
-/
def check_9a7ad601dfb4_3 : Rule :=
  ⟨"四川省饮用水水源", .stated, "", .operate, none, "饮用水水源保护区制度"⟩
theorem rule_9a7ad601dfb4_3 (e : Evidence) :
    review check_9a7ad601dfb4_3 e = .matched ↔ confirmed check_9a7ad601dfb4_3 e :=
  matched_iff check_9a7ad601dfb4_3 e
example : tests check_9a7ad601dfb4_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第二十六条（节选）　示范区建立健全创新企业的退出机制，
制度建立和完善分项核对
-/
def check_98d30541d00d_26 : Rule :=
  ⟨"示范区", .stated, "", .establish, (some .strengthen), "创新企业的退出机制"⟩
theorem rule_98d30541d00d_26 (e : Evidence) :
    review check_98d30541d00d_26 e = .matched ↔ confirmed check_98d30541d00d_26 e :=
  matched_iff check_98d30541d00d_26 e
example : tests check_98d30541d00d_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第三十五条（节选）　示范区建立科技型中小企业融资风险分担制度，
制度建设动作核对
-/
def check_98d30541d00d_35 : Rule :=
  ⟨"示范区", .stated, "", .establish, none, "科技型中小企业融资风险分担制度"⟩
theorem rule_98d30541d00d_35 (e : Evidence) :
    review check_98d30541d00d_35 e = .matched ↔ confirmed check_98d30541d00d_35 e :=
  matched_iff check_98d30541d00d_35 e
example : tests check_98d30541d00d_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第五十一条（节选）　示范区建立政务服务事项动态调整机制，
制度建设动作核对
-/
def check_98d30541d00d_51 : Rule :=
  ⟨"示范区", .stated, "", .establish, none, "政务服务事项动态调整机制"⟩
theorem rule_98d30541d00d_51 (e : Evidence) :
    review check_98d30541d00d_51 e = .matched ↔ confirmed check_98d30541d00d_51 e :=
  matched_iff check_98d30541d00d_51 e
example : tests check_98d30541d00d_51 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
