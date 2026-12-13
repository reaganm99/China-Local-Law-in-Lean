import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第五条（节选）　公路水运工程实行质量终身责任制。
制度运行与推行核对
-/
def check_67bb7440d11e_5 : Rule :=
  ⟨"公路水运工程", .stated, "", .operate, none, "质量终身责任制"⟩
theorem rule_67bb7440d11e_5 (e : Evidence) :
    review check_67bb7440d11e_5 e = .matched ↔ confirmed check_67bb7440d11e_5 e :=
  matched_iff check_67bb7440d11e_5 e
example : tests check_67bb7440d11e_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第二十三条（节选）　集体经济组织对集体资产实行民主管理，
制度运行与推行核对
-/
def check_4837add5bd72_23 : Rule :=
  ⟨"集体经济组织对集体资产", .stated, "", .operate, none, "民主管理"⟩
theorem rule_4837add5bd72_23 (e : Evidence) :
    review check_4837add5bd72_23 e = .matched ↔ confirmed check_4837add5bd72_23 e :=
  matched_iff check_4837add5bd72_23 e
example : tests check_4837add5bd72_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第十三条（节选）　农民专业合作社应当实行民主管理，
制度运行与推行核对
-/
def check_9b3e29d2d188_13 : Rule :=
  ⟨"农民专业合作社", .duty, "", .operate, none, "民主管理"⟩
theorem rule_9b3e29d2d188_13 (e : Evidence) :
    review check_9b3e29d2d188_13 e = .matched ↔ confirmed check_9b3e29d2d188_13 e :=
  matched_iff check_9b3e29d2d188_13 e
example : tests check_9b3e29d2d188_13 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第四十四条（节选）　规划选址实施分级管理制度。
制度运行与推行核对
-/
def check_65f2c8c814b3_44 : Rule :=
  ⟨"规划选址", .stated, "", .implement, none, "分级管理制度"⟩
theorem rule_65f2c8c814b3_44 (e : Evidence) :
    review check_65f2c8c814b3_44 e = .matched ↔ confirmed check_65f2c8c814b3_44 e :=
  matched_iff check_65f2c8c814b3_44 e
example : tests check_65f2c8c814b3_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第四条（节选）　城市供热实行统一规划和管理，
制度运行与推行核对
-/
def check_1e8b5130c80e_4 : Rule :=
  ⟨"城市供热", .stated, "", .operate, none, "统一规划和管理"⟩
theorem rule_1e8b5130c80e_4 (e : Evidence) :
    review check_1e8b5130c80e_4 e = .matched ↔ confirmed check_1e8b5130c80e_4 e :=
  matched_iff check_1e8b5130c80e_4 e
example : tests check_1e8b5130c80e_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第十六条（节选）　城市公共汽电车客运经营实行行政许可制度。
制度运行与推行核对
-/
def check_4f7b9d5e80c3_16 : Rule :=
  ⟨"城市公共汽电车客运经营", .stated, "", .operate, none, "行政许可制度"⟩
theorem rule_4f7b9d5e80c3_16 (e : Evidence) :
    review check_4f7b9d5e80c3_16 e = .matched ↔ confirmed check_4f7b9d5e80c3_16 e :=
  matched_iff check_4f7b9d5e80c3_16 e
example : tests check_4f7b9d5e80c3_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第三十四条（节选）　出租汽车客运经营实行行政许可制度。
制度运行与推行核对
-/
def check_4f7b9d5e80c3_34 : Rule :=
  ⟨"出租汽车客运经营", .stated, "", .operate, none, "行政许可制度"⟩
theorem rule_4f7b9d5e80c3_34 (e : Evidence) :
    review check_4f7b9d5e80c3_34 e = .matched ↔ confirmed check_4f7b9d5e80c3_34 e :=
  matched_iff check_4f7b9d5e80c3_34 e
example : tests check_4f7b9d5e80c3_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第十二条（节选）　城市市容和环境卫生管理实行责任区和责任人制度。
制度运行与推行核对
-/
def check_fc175734a1ee_12 : Rule :=
  ⟨"城市市容和环境卫生管理", .stated, "", .operate, none, "责任区和责任人制度"⟩
theorem rule_fc175734a1ee_12 (e : Evidence) :
    review check_fc175734a1ee_12 e = .matched ↔ confirmed check_fc175734a1ee_12 e :=
  matched_iff check_fc175734a1ee_12 e
example : tests check_fc175734a1ee_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第三十六条（节选）　建设工程勘察实行质量监理制度。
制度运行与推行核对
-/
def check_35b941641280_36 : Rule :=
  ⟨"建设工程勘察", .stated, "", .operate, none, "质量监理制度"⟩
theorem rule_35b941641280_36 (e : Evidence) :
    review check_35b941641280_36 e = .matched ↔ confirmed check_35b941641280_36 e :=
  matched_iff check_35b941641280_36 e
example : tests check_35b941641280_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第五十一条（节选）　本省行政区域实行官方兽医任命制度。
制度运行与推行核对
-/
def check_788e56ce49a4_51 : Rule :=
  ⟨"本省行政区域", .stated, "", .operate, none, "官方兽医任命制度"⟩
theorem rule_788e56ce49a4_51 (e : Evidence) :
    review check_788e56ce49a4_51 e = .matched ↔ confirmed check_788e56ce49a4_51 e :=
  matched_iff check_788e56ce49a4_51 e
example : tests check_788e56ce49a4_51 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第二十六条（节选）　村镇建设工程实行质量保修制度。
制度运行与推行核对
-/
def check_19385eb33238_26 : Rule :=
  ⟨"村镇建设工程", .stated, "", .operate, none, "质量保修制度"⟩
theorem rule_19385eb33238_26 (e : Evidence) :
    review check_19385eb33238_26 e = .matched ↔ confirmed check_19385eb33238_26 e :=
  matched_iff check_19385eb33238_26 e
example : tests check_19385eb33238_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第八条（节选）　保护区内自然资源与环境的保护管理工作实行统一协调、监督与分级、分部门管理相结合的制度。
制度运行与推行核对
-/
def check_bed2be018281_8 : Rule :=
  ⟨"保护区内自然资源与环境的保护管理工作", .stated, "", .operate, none, "统一协调、监督与分级、分部门管理相结合的制度"⟩
theorem rule_bed2be018281_8 (e : Evidence) :
    review check_bed2be018281_8 e = .matched ↔ confirmed check_bed2be018281_8 e :=
  matched_iff check_bed2be018281_8 e
example : tests check_bed2be018281_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第五十一条（节选）　省、市（州）人民政府建立标准化工作考核制度，
制度建设动作核对
-/
def check_ba6f621dd53e_51 : Rule :=
  ⟨"省、市（州）人民政府", .stated, "", .establish, none, "标准化工作考核制度"⟩
theorem rule_ba6f621dd53e_51 (e : Evidence) :
    review check_ba6f621dd53e_51 e = .matched ↔ confirmed check_ba6f621dd53e_51 e :=
  matched_iff check_ba6f621dd53e_51 e
example : tests check_ba6f621dd53e_51 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第五条（节选）　机场所在地县级以上人民政府及其有关部门依法对机场实施监督管理。
制度运行与推行核对
-/
def check_91b31d7a41ce_5 : Rule :=
  ⟨"机场所在地县级以上人民政府及其有关部门依法对机场", .stated, "", .implement, none, "监督管理"⟩
theorem rule_91b31d7a41ce_5 (e : Evidence) :
    review check_91b31d7a41ce_5 e = .matched ↔ confirmed check_91b31d7a41ce_5 e :=
  matched_iff check_91b31d7a41ce_5 e
example : tests check_91b31d7a41ce_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第三十一条（节选）　县级以上人民政府工业和信息化部门建立完善数字化转型公共服务体系，
制度建立和完善分项核对
-/
def check_18a634f3a76b_31 : Rule :=
  ⟨"县级以上人民政府工业和信息化部门", .stated, "", .establish, (some .improve), "数字化转型公共服务体系"⟩
theorem rule_18a634f3a76b_31 (e : Evidence) :
    review check_18a634f3a76b_31 e = .matched ↔ confirmed check_18a634f3a76b_31 e :=
  matched_iff check_18a634f3a76b_31 e
example : tests check_18a634f3a76b_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第十六条（节选）　政府投资建设的水网工程实行分级管理。
制度运行与推行核对
-/
def check_c24229e3dc52_16 : Rule :=
  ⟨"政府投资建设的水网工程", .stated, "", .operate, none, "分级管理"⟩
theorem rule_c24229e3dc52_16 (e : Evidence) :
    review check_c24229e3dc52_16 e = .matched ↔ confirmed check_c24229e3dc52_16 e :=
  matched_iff check_c24229e3dc52_16 e
example : tests check_c24229e3dc52_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第十一条（节选）　本省行政区域内建立省、市州、县（市、区）、乡（镇、街道）、村（居委会）五级河湖长组织体系。
制度建设动作核对
-/
def check_9a0e18412545_11 : Rule :=
  ⟨"本省行政区域内", .stated, "", .establish, none, "省、市州、县（市、区）、乡（镇、街道）、村（居委会）五级河湖长组织体系"⟩
theorem rule_9a0e18412545_11 (e : Evidence) :
    review check_9a0e18412545_11 e = .matched ↔ confirmed check_9a0e18412545_11 e :=
  matched_iff check_9a0e18412545_11 e
example : tests check_9a0e18412545_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第三十七条（节选）　河道采砂实行许可制度。
制度运行与推行核对
-/
def check_01dab53e3469_37 : Rule :=
  ⟨"河道采砂", .stated, "", .operate, none, "许可制度"⟩
theorem rule_01dab53e3469_37 (e : Evidence) :
    review check_01dab53e3469_37 e = .matched ↔ confirmed check_01dab53e3469_37 e :=
  matched_iff check_01dab53e3469_37 e
example : tests check_01dab53e3469_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第三条（节选）　本省依法实行公民无偿献血制度。
制度运行与推行核对
-/
def check_470db5baf8b0_3 : Rule :=
  ⟨"本省", .stated, "依法", .operate, none, "公民无偿献血制度"⟩
theorem rule_470db5baf8b0_3 (e : Evidence) :
    review check_470db5baf8b0_3 e = .matched ↔ confirmed check_470db5baf8b0_3 e :=
  matched_iff check_470db5baf8b0_3 e
example : tests check_470db5baf8b0_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第六条（节选）　生态环境主管部门对本行政区生态环境保护工作实施统一监督管理。
制度运行与推行核对
-/
def check_e8d0998cc9fc_6 : Rule :=
  ⟨"生态环境主管部门对本行政区生态环境保护工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_e8d0998cc9fc_6 (e : Evidence) :
    review check_e8d0998cc9fc_6 e = .matched ↔ confirmed check_e8d0998cc9fc_6 e :=
  matched_iff check_e8d0998cc9fc_6 e
example : tests check_e8d0998cc9fc_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第三条（节选）　生猪屠宰实行定点屠宰制度，
制度运行与推行核对
-/
def check_4345d502c9a6_3 : Rule :=
  ⟨"生猪屠宰", .stated, "", .operate, none, "定点屠宰制度"⟩
theorem rule_4345d502c9a6_3 (e : Evidence) :
    review check_4345d502c9a6_3 e = .matched ↔ confirmed check_4345d502c9a6_3 e :=
  matched_iff check_4345d502c9a6_3 e
example : tests check_4345d502c9a6_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第四条（节选）　矿产资源储量实行评审、备案、登记、统计制度。
制度运行与推行核对
-/
def check_958672ca2485_4 : Rule :=
  ⟨"矿产资源储量", .stated, "", .operate, none, "评审、备案、登记、统计制度"⟩
theorem rule_958672ca2485_4 (e : Evidence) :
    review check_958672ca2485_4 e = .matched ↔ confirmed check_958672ca2485_4 e :=
  matched_iff check_958672ca2485_4 e
example : tests check_958672ca2485_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第三十八条（节选）　采矿许可证实行年检制度。
制度运行与推行核对
-/
def check_14d6367da2ce_38 : Rule :=
  ⟨"采矿许可证", .stated, "", .operate, none, "年检制度"⟩
theorem rule_14d6367da2ce_38 (e : Evidence) :
    review check_14d6367da2ce_38 e = .matched ↔ confirmed check_14d6367da2ce_38 e :=
  matched_iff check_14d6367da2ce_38 e
example : tests check_14d6367da2ce_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第十九条（节选）　矿产资源开发利用与保护实行矿产督察员制度。
制度运行与推行核对
-/
def check_60f8bc77ca1d_19 : Rule :=
  ⟨"矿产资源开发利用与保护", .stated, "", .operate, none, "矿产督察员制度"⟩
theorem rule_60f8bc77ca1d_19 (e : Evidence) :
    review check_60f8bc77ca1d_19 e = .matched ↔ confirmed check_60f8bc77ca1d_19 e :=
  matched_iff check_60f8bc77ca1d_19 e
example : tests check_60f8bc77ca1d_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第五条（节选）　乡镇人民政府、城市街道办事处建立禁毒工作协调机制，
制度建设动作核对
-/
def check_d544f69c1a05_5 : Rule :=
  ⟨"乡镇人民政府、城市街道办事处", .stated, "", .establish, none, "禁毒工作协调机制"⟩
theorem rule_d544f69c1a05_5 (e : Evidence) :
    review check_d544f69c1a05_5 e = .matched ↔ confirmed check_d544f69c1a05_5 e :=
  matched_iff check_d544f69c1a05_5 e
example : tests check_d544f69c1a05_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第十条（节选）　节能工作实行目标责任制和节能考核评价制度。
制度运行与推行核对
-/
def check_208942c30fe6_10 : Rule :=
  ⟨"节能工作", .stated, "", .operate, none, "目标责任制和节能考核评价制度"⟩
theorem rule_208942c30fe6_10 (e : Evidence) :
    review check_208942c30fe6_10 e = .matched ↔ confirmed check_208942c30fe6_10 e :=
  matched_iff check_208942c30fe6_10 e
example : tests check_208942c30fe6_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第四条（节选）　各有关部门实行防汛岗位责任制。
制度运行与推行核对
-/
def check_b7f3355d82a7_4 : Rule :=
  ⟨"各有关部门", .stated, "", .operate, none, "防汛岗位责任制"⟩
theorem rule_b7f3355d82a7_4 (e : Evidence) :
    review check_b7f3355d82a7_4 e = .matched ↔ confirmed check_b7f3355d82a7_4 e :=
  matched_iff check_b7f3355d82a7_4 e
example : tests check_b7f3355d82a7_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第四十二条（节选）　灾情和救灾等信息实行归口管理，
制度运行与推行核对
-/
def check_2d817a16367d_42 : Rule :=
  ⟨"灾情和救灾等信息", .stated, "", .operate, none, "归口管理"⟩
theorem rule_2d817a16367d_42 (e : Evidence) :
    review check_2d817a16367d_42 e = .matched ↔ confirmed check_2d817a16367d_42 e :=
  matched_iff check_2d817a16367d_42 e
example : tests check_2d817a16367d_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第十四条（节选）　预防职务犯罪工作实行领导责任制，
制度运行与推行核对
-/
def check_8459f33416d3_14 : Rule :=
  ⟨"预防职务犯罪工作", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_8459f33416d3_14 (e : Evidence) :
    review check_8459f33416d3_14 e = .matched ↔ confirmed check_8459f33416d3_14 e :=
  matched_iff check_8459f33416d3_14 e
example : tests check_8459f33416d3_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第五十条（节选）　黑土地保护实行目标责任制考核制度。
制度运行与推行核对
-/
def check_39b7b0810824_50 : Rule :=
  ⟨"黑土地保护", .stated, "", .operate, none, "目标责任制考核制度"⟩
theorem rule_39b7b0810824_50 (e : Evidence) :
    review check_39b7b0810824_50 e = .matched ↔ confirmed check_39b7b0810824_50 e :=
  matched_iff check_39b7b0810824_50 e
example : tests check_39b7b0810824_50 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
