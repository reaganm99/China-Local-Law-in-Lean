import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第十三条（节选）　管委会建立完善政务信息公开制度，
制度建立和完善分项核对
-/
def check_db4bbb9103b7_13 : Rule :=
  ⟨"管委会", .stated, "", .establish, (some .improve), "政务信息公开制度"⟩
theorem rule_db4bbb9103b7_13 (e : Evidence) :
    review check_db4bbb9103b7_13 e = .matched ↔ confirmed check_db4bbb9103b7_13 e :=
  matched_iff check_db4bbb9103b7_13 e
example : tests check_db4bbb9103b7_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第五条（节选）　县级以上人民政府实行义务教育工作目标责任制度和问责制度，
制度运行与推行核对
-/
def check_ff0a24b463c4_5 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .operate, none, "义务教育工作目标责任制度和问责制度"⟩
theorem rule_ff0a24b463c4_5 (e : Evidence) :
    review check_ff0a24b463c4_5 e = .matched ↔ confirmed check_ff0a24b463c4_5 e :=
  matched_iff check_ff0a24b463c4_5 e
example : tests check_ff0a24b463c4_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第十三条（节选）　县级以上人民政府及其教育行政部门建立教育资源共享机制，
制度建设动作核对
-/
def check_ff0a24b463c4_13 : Rule :=
  ⟨"县级以上人民政府及其教育行政部门", .stated, "", .establish, none, "教育资源共享机制"⟩
theorem rule_ff0a24b463c4_13 (e : Evidence) :
    review check_ff0a24b463c4_13 e = .matched ↔ confirmed check_ff0a24b463c4_13 e :=
  matched_iff check_ff0a24b463c4_13 e
example : tests check_ff0a24b463c4_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第六条（节选）　交通建设项目实行项目法人责任制、招标投标制、工程监理制、合同管理制。
制度运行与推行核对
-/
def check_23f9fa0dddb8_6 : Rule :=
  ⟨"交通建设项目", .stated, "", .operate, none, "项目法人责任制、招标投标制、工程监理制、合同管理制"⟩
theorem rule_23f9fa0dddb8_6 (e : Evidence) :
    review check_23f9fa0dddb8_6 e = .matched ↔ confirmed check_23f9fa0dddb8_6 e :=
  matched_iff check_23f9fa0dddb8_6 e
example : tests check_23f9fa0dddb8_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第十四条（节选）　交通建设实行工程质量责任制。
制度运行与推行核对
-/
def check_23f9fa0dddb8_14 : Rule :=
  ⟨"交通建设", .stated, "", .operate, none, "工程质量责任制"⟩
theorem rule_23f9fa0dddb8_14 (e : Evidence) :
    review check_23f9fa0dddb8_14 e = .matched ↔ confirmed check_23f9fa0dddb8_14 e :=
  matched_iff check_23f9fa0dddb8_14 e
example : tests check_23f9fa0dddb8_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第二十五条（节选）　专门委员会建立健全主任委员办公会议制度，
制度建立和完善分项核对
-/
def check_d82efa15a255_25 : Rule :=
  ⟨"专门委员会", .stated, "", .establish, (some .strengthen), "主任委员办公会议制度"⟩
theorem rule_d82efa15a255_25 (e : Evidence) :
    review check_d82efa15a255_25 e = .matched ↔ confirmed check_d82efa15a255_25 e :=
  matched_iff check_d82efa15a255_25 e
example : tests check_d82efa15a255_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第三十四条（节选）　县级以上人民政府建立国有资本经营预算制度，
制度建设动作核对
-/
def check_1607f82761db_34 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "国有资本经营预算制度"⟩
theorem rule_1607f82761db_34 (e : Evidence) :
    review check_1607f82761db_34 e = .matched ↔ confirmed check_1607f82761db_34 e :=
  matched_iff check_1607f82761db_34 e
example : tests check_1607f82761db_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第十条（节选）　城乡规划管理实行岗位证书制度，
制度运行与推行核对
-/
def check_8182a9dcd187_10 : Rule :=
  ⟨"城乡规划管理", .stated, "", .operate, none, "岗位证书制度"⟩
theorem rule_8182a9dcd187_10 (e : Evidence) :
    review check_8182a9dcd187_10 e = .matched ↔ confirmed check_8182a9dcd187_10 e :=
  matched_iff check_8182a9dcd187_10 e
example : tests check_8182a9dcd187_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第七条（节选）　县级以上人民政府应急管理部门依法对本行政区域内安全生产工作实施综合监督管理。
制度运行与推行核对
-/
def check_aada10e7d458_7 : Rule :=
  ⟨"县级以上人民政府应急管理部门依法对本行政区域内安全生产工作", .stated, "", .implement, none, "综合监督管理"⟩
theorem rule_aada10e7d458_7 (e : Evidence) :
    review check_aada10e7d458_7 e = .matched ↔ confirmed check_aada10e7d458_7 e :=
  matched_iff check_aada10e7d458_7 e
example : tests check_aada10e7d458_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第六条（节选）　工会建立联系广泛、服务职工的工会工作体系，
制度建设动作核对
-/
def check_6d2ca807370c_6 : Rule :=
  ⟨"工会", .stated, "", .establish, none, "联系广泛、服务职工的工会工作体系"⟩
theorem rule_6d2ca807370c_6 (e : Evidence) :
    review check_6d2ca807370c_6 e = .matched ↔ confirmed check_6d2ca807370c_6 e :=
  matched_iff check_6d2ca807370c_6 e
example : tests check_6d2ca807370c_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第五条（节选）　全省逐步推行母婴保健保偿责任制。
制度运行与推行核对
-/
def check_55aa4e3a1c75_5 : Rule :=
  ⟨"全省", .stated, "逐步", .promote, none, "母婴保健保偿责任制"⟩
theorem rule_55aa4e3a1c75_5 (e : Evidence) :
    review check_55aa4e3a1c75_5 e = .matched ↔ confirmed check_55aa4e3a1c75_5 e :=
  matched_iff check_55aa4e3a1c75_5 e
example : tests check_55aa4e3a1c75_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第二十七条（节选）　河道采砂实行许可制度和有偿使用制度。
制度运行与推行核对
-/
def check_516d8b90dda1_27 : Rule :=
  ⟨"河道采砂", .stated, "", .operate, none, "许可制度和有偿使用制度"⟩
theorem rule_516d8b90dda1_27 (e : Evidence) :
    review check_516d8b90dda1_27 e = .matched ↔ confirmed check_516d8b90dda1_27 e :=
  matched_iff check_516d8b90dda1_27 e
example : tests check_516d8b90dda1_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第二条（节选）　对烟草专卖品的生产、销售和运输等依法实行专卖管理，
制度运行与推行核对
-/
def check_2ebef7767791_2 : Rule :=
  ⟨"对烟草专卖品的生产、销售和运输等", .stated, "依法", .operate, none, "专卖管理"⟩
theorem rule_2ebef7767791_2 (e : Evidence) :
    review check_2ebef7767791_2 e = .matched ↔ confirmed check_2ebef7767791_2 e :=
  matched_iff check_2ebef7767791_2 e
example : tests check_2ebef7767791_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第十六条（节选）　县级以上人民政府建立失业预警制度。
制度建设动作核对
-/
def check_436973e351c5_16 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "失业预警制度"⟩
theorem rule_436973e351c5_16 (e : Evidence) :
    review check_436973e351c5_16 e = .matched ↔ confirmed check_436973e351c5_16 e :=
  matched_iff check_436973e351c5_16 e
example : tests check_436973e351c5_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第十七条（节选）　网络平台服务提供者应当建立健全信息审核、监测预警、应急处置、投诉举报等制度，
制度建立和完善分项核对
-/
def check_20f8718c0a5b_17 : Rule :=
  ⟨"网络平台服务提供者", .duty, "", .establish, (some .strengthen), "信息审核、监测预警、应急处置、投诉举报等制度"⟩
theorem rule_20f8718c0a5b_17 (e : Evidence) :
    review check_20f8718c0a5b_17 e = .matched ↔ confirmed check_20f8718c0a5b_17 e :=
  matched_iff check_20f8718c0a5b_17 e
example : tests check_20f8718c0a5b_17 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第六条（节选）　汉江流域水环境保护实行目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_c678db679fa1_6 : Rule :=
  ⟨"汉江流域水环境保护", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_c678db679fa1_6 (e : Evidence) :
    review check_c678db679fa1_6 e = .matched ↔ confirmed check_c678db679fa1_6 e :=
  matched_iff check_c678db679fa1_6 e
example : tests check_c678db679fa1_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第十五条（节选）　河道采砂实行总量控制制度。
制度运行与推行核对
-/
def check_4eae8bf072a2_15 : Rule :=
  ⟨"河道采砂", .stated, "", .operate, none, "总量控制制度"⟩
theorem rule_4eae8bf072a2_15 (e : Evidence) :
    review check_4eae8bf072a2_15 e = .matched ↔ confirmed check_4eae8bf072a2_15 e :=
  matched_iff check_4eae8bf072a2_15 e
example : tests check_4eae8bf072a2_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第八条（节选）　全省基础测绘实行分级管理与成果定期更新制度。
制度运行与推行核对
-/
def check_ee0d4604dfa3_8 : Rule :=
  ⟨"全省基础测绘", .stated, "", .operate, none, "分级管理与成果定期更新制度"⟩
theorem rule_ee0d4604dfa3_8 (e : Evidence) :
    review check_ee0d4604dfa3_8 e = .matched ↔ confirmed check_ee0d4604dfa3_8 e :=
  matched_iff check_ee0d4604dfa3_8 e
example : tests check_ee0d4604dfa3_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第二十三条（节选）　国家基础地理信息数据实行使用许可制度。
制度运行与推行核对
-/
def check_ee0d4604dfa3_23 : Rule :=
  ⟨"国家基础地理信息数据", .stated, "", .operate, none, "使用许可制度"⟩
theorem rule_ee0d4604dfa3_23 (e : Evidence) :
    review check_ee0d4604dfa3_23 e = .matched ↔ confirmed check_ee0d4604dfa3_23 e :=
  matched_iff check_ee0d4604dfa3_23 e
example : tests check_ee0d4604dfa3_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第五条（节选）　清江流域水生态环境保护实行目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_c29499afb362_5 : Rule :=
  ⟨"清江流域水生态环境保护", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_c29499afb362_5 (e : Evidence) :
    review check_c29499afb362_5 e = .matched ↔ confirmed check_c29499afb362_5 e :=
  matched_iff check_c29499afb362_5 e
example : tests check_c29499afb362_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第八条（节选）　清江流域对重点水污染物排放实施总量控制制度。
制度运行与推行核对
-/
def check_c29499afb362_8 : Rule :=
  ⟨"清江流域对重点水污染物排放", .stated, "", .implement, none, "总量控制制度"⟩
theorem rule_c29499afb362_8 (e : Evidence) :
    review check_c29499afb362_8 e = .matched ↔ confirmed check_c29499afb362_8 e :=
  matched_iff check_c29499afb362_8 e
example : tests check_c29499afb362_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第四条（节选）　湖泊保护实行名录制度。
制度运行与推行核对
-/
def check_a6386d3bf255_4 : Rule :=
  ⟨"湖泊保护", .stated, "", .operate, none, "名录制度"⟩
theorem rule_a6386d3bf255_4 (e : Evidence) :
    review check_a6386d3bf255_4 e = .matched ↔ confirmed check_a6386d3bf255_4 e :=
  matched_iff check_a6386d3bf255_4 e
example : tests check_a6386d3bf255_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第五条（节选）　采矿权实行有偿取得的制度。
制度运行与推行核对
-/
def check_5816917c217b_5 : Rule :=
  ⟨"采矿权", .stated, "", .operate, none, "有偿取得的制度"⟩
theorem rule_5816917c217b_5 (e : Evidence) :
    review check_5816917c217b_5 e = .matched ↔ confirmed check_5816917c217b_5 e :=
  matched_iff check_5816917c217b_5 e
example : tests check_5816917c217b_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第三十条（节选）　县级以上人民政府及其有关部门建立节约用水奖励制度，
制度建设动作核对
-/
def check_bc94d2a8ca32_30 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .stated, "", .establish, none, "节约用水奖励制度"⟩
theorem rule_bc94d2a8ca32_30 (e : Evidence) :
    review check_bc94d2a8ca32_30 e = .matched ↔ confirmed check_bc94d2a8ca32_30 e :=
  matched_iff check_bc94d2a8ca32_30 e
example : tests check_bc94d2a8ca32_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第四十四条（节选）　神农架国家公园实行收支两条线管理，
制度运行与推行核对
-/
def check_c51764d30e3d_44 : Rule :=
  ⟨"神农架国家公园", .stated, "", .operate, none, "收支两条线管理"⟩
theorem rule_c51764d30e3d_44 (e : Evidence) :
    review check_c51764d30e3d_44 e = .matched ↔ confirmed check_c51764d30e3d_44 e :=
  matched_iff check_c51764d30e3d_44 e
example : tests check_c51764d30e3d_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
