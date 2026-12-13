import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第四十二条（节选）　各级人民政府建立健全城乡融合发展体制机制，
制度建立和完善分项核对
-/
def check_6de1e1ec983d_42 : Rule :=
  ⟨"各级人民政府", .stated, "", .establish, (some .strengthen), "城乡融合发展体制机制"⟩
theorem rule_6de1e1ec983d_42 (e : Evidence) :
    review check_6de1e1ec983d_42 e = .matched ↔ confirmed check_6de1e1ec983d_42 e :=
  matched_iff check_6de1e1ec983d_42 e
example : tests check_6de1e1ec983d_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第二十八条（节选）　自治区实行统一的动产和权利担保登记制度。
制度运行与推行核对
-/
def check_dcc6233eef38_28 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "统一的动产和权利担保登记制度"⟩
theorem rule_dcc6233eef38_28 (e : Evidence) :
    review check_dcc6233eef38_28 e = .matched ↔ confirmed check_dcc6233eef38_28 e :=
  matched_iff check_dcc6233eef38_28 e
example : tests check_dcc6233eef38_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第六条（节选）　自治区实行冰川保护目标责任制和绩效评价考核制度，
制度运行与推行核对
-/
def check_3f3efb4dc3c9_6 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "冰川保护目标责任制和绩效评价考核制度"⟩
theorem rule_3f3efb4dc3c9_6 (e : Evidence) :
    review check_3f3efb4dc3c9_6 e = .matched ↔ confirmed check_3f3efb4dc3c9_6 e :=
  matched_iff check_3f3efb4dc3c9_6 e
example : tests check_3f3efb4dc3c9_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第五条（节选）　自治区建立健全国家固边兴边富民行动示范区创建工作协调机制，
制度建立和完善分项核对
-/
def check_a6a525d62e0b_5 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "国家固边兴边富民行动示范区创建工作协调机制"⟩
theorem rule_a6a525d62e0b_5 (e : Evidence) :
    review check_a6a525d62e0b_5 e = .matched ↔ confirmed check_a6a525d62e0b_5 e :=
  matched_iff check_a6a525d62e0b_5 e
example : tests check_a6a525d62e0b_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第四十三条（节选）　各级人民政府建立示范创建监督员制度，
制度建设动作核对
-/
def check_a6481f2fc140_43 : Rule :=
  ⟨"各级人民政府", .stated, "", .establish, none, "示范创建监督员制度"⟩
theorem rule_a6481f2fc140_43 (e : Evidence) :
    review check_a6481f2fc140_43 e = .matched ↔ confirmed check_a6481f2fc140_43 e :=
  matched_iff check_a6481f2fc140_43 e
example : tests check_a6481f2fc140_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第四条（节选）　自治区建立城乡社区治理工作协调机制，
制度建设动作核对
-/
def check_c4abc0ad9c84_4 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "城乡社区治理工作协调机制"⟩
theorem rule_c4abc0ad9c84_4 (e : Evidence) :
    review check_c4abc0ad9c84_4 e = .matched ↔ confirmed check_c4abc0ad9c84_4 e :=
  matched_iff check_c4abc0ad9c84_4 e
example : tests check_c4abc0ad9c84_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第二条（节选）　自治区实行九年义务教育制度。
制度运行与推行核对
-/
def check_b7c3d480147a_2 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "九年义务教育制度"⟩
theorem rule_b7c3d480147a_2 (e : Evidence) :
    review check_b7c3d480147a_2 e = .matched ↔ confirmed check_b7c3d480147a_2 e :=
  matched_iff check_b7c3d480147a_2 e
example : tests check_b7c3d480147a_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第八条（节选）　自治区建立健全国家安全保障体系，
制度建立和完善分项核对
-/
def check_c64de994d8bc_8 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "国家安全保障体系"⟩
theorem rule_c64de994d8bc_8 (e : Evidence) :
    review check_c64de994d8bc_8 e = .matched ↔ confirmed check_c64de994d8bc_8 e :=
  matched_iff check_c64de994d8bc_8 e
example : tests check_c64de994d8bc_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第十五条（节选）　自治区健全铸牢中华民族共同体意识制度机制，
制度建设动作核对
-/
def check_c64de994d8bc_15 : Rule :=
  ⟨"自治区", .stated, "", .strengthen, none, "铸牢中华民族共同体意识制度机制"⟩
theorem rule_c64de994d8bc_15 (e : Evidence) :
    review check_c64de994d8bc_15 e = .matched ↔ confirmed check_c64de994d8bc_15 e :=
  matched_iff check_c64de994d8bc_15 e
example : tests check_c64de994d8bc_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第十九条（节选）　自治区完善地方金融监管体系，
制度建设动作核对
-/
def check_c64de994d8bc_19 : Rule :=
  ⟨"自治区", .stated, "", .improve, none, "地方金融监管体系"⟩
theorem rule_c64de994d8bc_19 (e : Evidence) :
    review check_c64de994d8bc_19 e = .matched ↔ confirmed check_c64de994d8bc_19 e :=
  matched_iff check_c64de994d8bc_19 e
example : tests check_c64de994d8bc_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第二十九条（节选）　自治区建立健全周边安全工作协调机制，
制度建立和完善分项核对
-/
def check_c64de994d8bc_29 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "周边安全工作协调机制"⟩
theorem rule_c64de994d8bc_29 (e : Evidence) :
    review check_c64de994d8bc_29 e = .matched ↔ confirmed check_c64de994d8bc_29 e :=
  matched_iff check_c64de994d8bc_29 e
example : tests check_c64de994d8bc_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第三十三条（节选）　自治区实行国家安全审查和监管的制度和机制。
制度运行与推行核对
-/
def check_c64de994d8bc_33 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "国家安全审查和监管的制度和机制"⟩
theorem rule_c64de994d8bc_33 (e : Evidence) :
    review check_c64de994d8bc_33 e = .matched ↔ confirmed check_c64de994d8bc_33 e :=
  matched_iff check_c64de994d8bc_33 e
example : tests check_c64de994d8bc_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第十六条（节选）　自治区建立耕地保护监督管理责任制。
制度建设动作核对
-/
def check_b0e19c782bc7_16 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "耕地保护监督管理责任制"⟩
theorem rule_b0e19c782bc7_16 (e : Evidence) :
    review check_b0e19c782bc7_16 e = .matched ↔ confirmed check_b0e19c782bc7_16 e :=
  matched_iff check_b0e19c782bc7_16 e
example : tests check_b0e19c782bc7_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第十六条（节选）　居民委员会实行民主管理制度，
制度运行与推行核对
-/
def check_67c994c5df06_16 : Rule :=
  ⟨"居民委员会", .stated, "", .operate, none, "民主管理制度"⟩
theorem rule_67c994c5df06_16 (e : Evidence) :
    review check_67c994c5df06_16 e = .matched ↔ confirmed check_67c994c5df06_16 e :=
  matched_iff check_67c994c5df06_16 e
example : tests check_67c994c5df06_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第六十条（节选）　自治区实行就业援助制度，
制度运行与推行核对
-/
def check_c2c340bb3ca0_60 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "就业援助制度"⟩
theorem rule_c2c340bb3ca0_60 (e : Evidence) :
    review check_c2c340bb3ca0_60 e = .matched ↔ confirmed check_c2c340bb3ca0_60 e :=
  matched_iff check_c2c340bb3ca0_60 e
example : tests check_c2c340bb3ca0_60 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第八条（节选）　村民委员会成员实行基本报酬和业绩考核奖励制度。
制度运行与推行核对
-/
def check_d25459ebc595_8 : Rule :=
  ⟨"村民委员会成员", .stated, "", .operate, none, "基本报酬和业绩考核奖励制度"⟩
theorem rule_d25459ebc595_8 (e : Evidence) :
    review check_d25459ebc595_8 e = .matched ↔ confirmed check_d25459ebc595_8 e :=
  matched_iff check_d25459ebc595_8 e
example : tests check_d25459ebc595_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第五条（节选）　自治区实行森林资源保护发展目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_e48b5233847f_5 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "森林资源保护发展目标责任制和考核评价制度"⟩
theorem rule_e48b5233847f_5 (e : Evidence) :
    review check_e48b5233847f_5 e = .matched ↔ confirmed check_e48b5233847f_5 e :=
  matched_iff check_e48b5233847f_5 e
example : tests check_e48b5233847f_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第十四条（节选）　自治区实行天然林全面保护制度，
制度运行与推行核对
-/
def check_e48b5233847f_14 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "天然林全面保护制度"⟩
theorem rule_e48b5233847f_14 (e : Evidence) :
    review check_e48b5233847f_14 e = .matched ↔ confirmed check_e48b5233847f_14 e :=
  matched_iff check_e48b5233847f_14 e
example : tests check_e48b5233847f_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第四十七条（节选）　自治区建立健全区域协作机制，
制度建立和完善分项核对
-/
def check_e48b5233847f_47 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "区域协作机制"⟩
theorem rule_e48b5233847f_47 (e : Evidence) :
    review check_e48b5233847f_47 e = .matched ↔ confirmed check_e48b5233847f_47 e :=
  matched_iff check_e48b5233847f_47 e
example : tests check_e48b5233847f_47 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第五条（节选）　自治区对水资源依法实行取水许可制度、有偿使用制度。
制度运行与推行核对
-/
def check_2a384ddce6c1_5 : Rule :=
  ⟨"自治区对水资源", .stated, "依法", .operate, none, "取水许可制度、有偿使用制度"⟩
theorem rule_2a384ddce6c1_5 (e : Evidence) :
    review check_2a384ddce6c1_5 e = .matched ↔ confirmed check_2a384ddce6c1_5 e :=
  matched_iff check_2a384ddce6c1_5 e
example : tests check_2a384ddce6c1_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第十七条（节选）　自治区对捕捞业实行许可制度。
制度运行与推行核对
-/
def check_aa2f8c3a4e9c_17 : Rule :=
  ⟨"自治区对捕捞业", .stated, "", .operate, none, "许可制度"⟩
theorem rule_aa2f8c3a4e9c_17 (e : Evidence) :
    review check_aa2f8c3a4e9c_17 e = .matched ↔ confirmed check_aa2f8c3a4e9c_17 e :=
  matched_iff check_aa2f8c3a4e9c_17 e
example : tests check_aa2f8c3a4e9c_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第十九条（节选）　自治区人民政府建立健全以企业为主体、市场为导向、产学研用深度融合的技术创新体系，
制度建立和完善分项核对
-/
def check_54079843570b_19 : Rule :=
  ⟨"自治区人民政府", .stated, "", .establish, (some .strengthen), "以企业为主体、市场为导向、产学研用深度融合的技术创新体系"⟩
theorem rule_54079843570b_19 (e : Evidence) :
    review check_54079843570b_19 e = .matched ↔ confirmed check_54079843570b_19 e :=
  matched_iff check_54079843570b_19 e
example : tests check_54079843570b_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第八条（节选）　自治区实行督学制度。
制度运行与推行核对
-/
def check_23ef6a56e9fa_8 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "督学制度"⟩
theorem rule_23ef6a56e9fa_8 (e : Evidence) :
    review check_23ef6a56e9fa_8 e = .matched ↔ confirmed check_23ef6a56e9fa_8 e :=
  matched_iff check_23ef6a56e9fa_8 e
example : tests check_23ef6a56e9fa_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第三十三条（节选）　自治区建立铸牢中华民族共同体意识宣传教育常态化机制，
制度建设动作核对
-/
def check_a8e2555458c8_33 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "铸牢中华民族共同体意识宣传教育常态化机制"⟩
theorem rule_a8e2555458c8_33 (e : Evidence) :
    review check_a8e2555458c8_33 e = .matched ↔ confirmed check_a8e2555458c8_33 e :=
  matched_iff check_a8e2555458c8_33 e
example : tests check_a8e2555458c8_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第四十条（节选）　自治区健全完善民族团结进步模范区创建工作机制，
制度建立和完善分项核对
-/
def check_a8e2555458c8_40 : Rule :=
  ⟨"自治区", .stated, "", .strengthen, (some .improve), "民族团结进步模范区创建工作机制"⟩
theorem rule_a8e2555458c8_40 (e : Evidence) :
    review check_a8e2555458c8_40 e = .matched ↔ confirmed check_a8e2555458c8_40 e :=
  matched_iff check_a8e2555458c8_40 e
example : tests check_a8e2555458c8_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .matched, .notMatched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第三十一条（节选）　自治区实行气候可行性论证制度。
制度运行与推行核对
-/
def check_94a51d5fa0e1_31 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "气候可行性论证制度"⟩
theorem rule_94a51d5fa0e1_31 (e : Evidence) :
    review check_94a51d5fa0e1_31 e = .matched ↔ confirmed check_94a51d5fa0e1_31 e :=
  matched_iff check_94a51d5fa0e1_31 e
example : tests check_94a51d5fa0e1_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第五条（节选）　自治区人民政府生态环境主管部门对水污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_1b3607fc53e0_5 : Rule :=
  ⟨"自治区人民政府生态环境主管部门对水污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_1b3607fc53e0_5 (e : Evidence) :
    review check_1b3607fc53e0_5 e = .matched ↔ confirmed check_1b3607fc53e0_5 e :=
  matched_iff check_1b3607fc53e0_5 e
example : tests check_1b3607fc53e0_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第六条（节选）　自治区实行水环境保护目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_1b3607fc53e0_6 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "水环境保护目标责任制和考核评价制度"⟩
theorem rule_1b3607fc53e0_6 (e : Evidence) :
    review check_1b3607fc53e0_6 e = .matched ↔ confirmed check_1b3607fc53e0_6 e :=
  matched_iff check_1b3607fc53e0_6 e
example : tests check_1b3607fc53e0_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第五十二条（节选）　自治区建立完善重点流域、重点区域水污染防治协作机制，
制度建立和完善分项核对
-/
def check_1b3607fc53e0_52 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .improve), "重点流域、重点区域水污染防治协作机制"⟩
theorem rule_1b3607fc53e0_52 (e : Evidence) :
    review check_1b3607fc53e0_52 e = .matched ↔ confirmed check_1b3607fc53e0_52 e :=
  matched_iff check_1b3607fc53e0_52 e
example : tests check_1b3607fc53e0_52 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第四条（节选）　流动人口服务管理实行居住登记和居住证制度。
制度运行与推行核对
-/
def check_485bb695aa8b_4 : Rule :=
  ⟨"流动人口服务管理", .stated, "", .operate, none, "居住登记和居住证制度"⟩
theorem rule_485bb695aa8b_4 (e : Evidence) :
    review check_485bb695aa8b_4 e = .matched ↔ confirmed check_485bb695aa8b_4 e :=
  matched_iff check_485bb695aa8b_4 e
example : tests check_485bb695aa8b_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第二十四条（节选）　网信部门会同有关主管部门建立健全网络信息安全联合惩戒机制，
制度建立和完善分项核对
-/
def check_40f5add89353_24 : Rule :=
  ⟨"网信部门会同有关主管部门", .stated, "", .establish, (some .strengthen), "网络信息安全联合惩戒机制"⟩
theorem rule_40f5add89353_24 (e : Evidence) :
    review check_40f5add89353_24 e = .matched ↔ confirmed check_40f5add89353_24 e :=
  matched_iff check_40f5add89353_24 e
example : tests check_40f5add89353_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第三十二条（节选）　企事业单位实行多级民主管理制度，
制度运行与推行核对
-/
def check_573444d651a1_32 : Rule :=
  ⟨"企事业单位", .stated, "", .operate, none, "多级民主管理制度"⟩
theorem rule_573444d651a1_32 (e : Evidence) :
    review check_573444d651a1_32 e = .matched ↔ confirmed check_573444d651a1_32 e :=
  matched_iff check_573444d651a1_32 e
example : tests check_573444d651a1_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第三十二条（节选）　自治区实行机动车驾驶人驾驶安全信息记录制度。
制度运行与推行核对
-/
def check_cd73cbb174f5_32 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "机动车驾驶人驾驶安全信息记录制度"⟩
theorem rule_cd73cbb174f5_32 (e : Evidence) :
    review check_cd73cbb174f5_32 e = .matched ↔ confirmed check_cd73cbb174f5_32 e :=
  matched_iff check_cd73cbb174f5_32 e
example : tests check_cd73cbb174f5_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第二十三条（节选）　旅游客运车辆实行专段号牌管理。
制度运行与推行核对
-/
def check_0ee86020247a_23 : Rule :=
  ⟨"旅游客运车辆", .stated, "", .operate, none, "专段号牌管理"⟩
theorem rule_0ee86020247a_23 (e : Evidence) :
    review check_0ee86020247a_23 e = .matched ↔ confirmed check_0ee86020247a_23 e :=
  matched_iff check_0ee86020247a_23 e
example : tests check_0ee86020247a_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
