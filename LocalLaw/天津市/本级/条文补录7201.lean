import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第四十三条（节选）　本市建立健全农业农村工作干部队伍的培养、配备、使用、管理机制，
制度建立和完善分项核对
-/
def check_a8975c7c9aa4_43 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "农业农村工作干部队伍的培养、配备、使用、管理机制"⟩
theorem rule_a8975c7c9aa4_43 (e : Evidence) :
    review check_a8975c7c9aa4_43 e = .matched ↔ confirmed check_a8975c7c9aa4_43 e :=
  matched_iff check_a8975c7c9aa4_43 e
example : tests check_a8975c7c9aa4_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第六十四条（节选）　本市实行乡村振兴战略目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_a8975c7c9aa4_64 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "乡村振兴战略目标责任制和考核评价制度"⟩
theorem rule_a8975c7c9aa4_64 (e : Evidence) :
    review check_a8975c7c9aa4_64 e = .matched ↔ confirmed check_a8975c7c9aa4_64 e :=
  matched_iff check_a8975c7c9aa4_64 e
example : tests check_a8975c7c9aa4_64 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第六十五条（节选）　市有关部门建立客观反映乡村振兴进展的指标和统计体系。
制度建设动作核对
-/
def check_a8975c7c9aa4_65 : Rule :=
  ⟨"市有关部门", .stated, "", .establish, none, "客观反映乡村振兴进展的指标和统计体系"⟩
theorem rule_a8975c7c9aa4_65 (e : Evidence) :
    review check_a8975c7c9aa4_65 e = .matched ↔ confirmed check_a8975c7c9aa4_65 e :=
  matched_iff check_a8975c7c9aa4_65 e
example : tests check_a8975c7c9aa4_65 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第二十五条（节选）　本市健全完善人才顺畅有序流动机制，
制度建立和完善分项核对
-/
def check_78f151ec4977_25 : Rule :=
  ⟨"本市", .stated, "", .strengthen, (some .improve), "人才顺畅有序流动机制"⟩
theorem rule_78f151ec4977_25 (e : Evidence) :
    review check_78f151ec4977_25 e = .matched ↔ confirmed check_78f151ec4977_25 e :=
  matched_iff check_78f151ec4977_25 e
example : tests check_78f151ec4977_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .matched, .notMatched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第三十七条（节选）　本市坚持完善人才使用机制，
制度建设动作核对
-/
def check_78f151ec4977_37 : Rule :=
  ⟨"本市坚持", .stated, "", .improve, none, "人才使用机制"⟩
theorem rule_78f151ec4977_37 (e : Evidence) :
    review check_78f151ec4977_37 e = .matched ↔ confirmed check_78f151ec4977_37 e :=
  matched_iff check_78f151ec4977_37 e
example : tests check_78f151ec4977_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第四十条（节选）　本市建立健全科学、合理、多元的人才评价机制，
制度建立和完善分项核对
-/
def check_78f151ec4977_40 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "科学、合理、多元的人才评价机制"⟩
theorem rule_78f151ec4977_40 (e : Evidence) :
    review check_78f151ec4977_40 e = .matched ↔ confirmed check_78f151ec4977_40 e :=
  matched_iff check_78f151ec4977_40 e
example : tests check_78f151ec4977_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第五十六条（节选）　本市实行人才工作目标责任制，
制度运行与推行核对
-/
def check_78f151ec4977_56 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "人才工作目标责任制"⟩
theorem rule_78f151ec4977_56 (e : Evidence) :
    review check_78f151ec4977_56 e = .matched ↔ confirmed check_78f151ec4977_56 e :=
  matched_iff check_78f151ec4977_56 e
example : tests check_78f151ec4977_56 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第五十二条（节选）　本市建立健全规范性文件备案审查考评机制，
制度建立和完善分项核对
-/
def check_0c36f6d1d318_52 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "规范性文件备案审查考评机制"⟩
theorem rule_0c36f6d1d318_52 (e : Evidence) :
    review check_0c36f6d1d318_52 e = .matched ↔ confirmed check_0c36f6d1d318_52 e :=
  matched_iff check_0c36f6d1d318_52 e
example : tests check_0c36f6d1d318_52 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第二十六条（节选）　市场准入实行负面清单制度，
制度运行与推行核对
-/
def check_f1fa9058ea0b_26 : Rule :=
  ⟨"市场准入", .stated, "", .operate, none, "负面清单制度"⟩
theorem rule_f1fa9058ea0b_26 (e : Evidence) :
    review check_f1fa9058ea0b_26 e = .matched ↔ confirmed check_f1fa9058ea0b_26 e :=
  matched_iff check_f1fa9058ea0b_26 e
example : tests check_f1fa9058ea0b_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第五十七条（节选）　本市健全住房市场体系和住房保障体系，
制度建设动作核对
-/
def check_f1fa9058ea0b_57 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "住房市场体系和住房保障体系"⟩
theorem rule_f1fa9058ea0b_57 (e : Evidence) :
    review check_f1fa9058ea0b_57 e = .matched ↔ confirmed check_f1fa9058ea0b_57 e :=
  matched_iff check_f1fa9058ea0b_57 e
example : tests check_f1fa9058ea0b_57 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第六十四条（节选）　市人民政府建立和完善营商环境评价制度，
制度建立和完善分项核对
-/
def check_f1fa9058ea0b_64 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, (some .improve), "营商环境评价制度"⟩
theorem rule_f1fa9058ea0b_64 (e : Evidence) :
    review check_f1fa9058ea0b_64 e = .matched ↔ confirmed check_f1fa9058ea0b_64 e :=
  matched_iff check_f1fa9058ea0b_64 e
example : tests check_f1fa9058ea0b_64 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第三十条（节选）　本市建立生活必需商品应急供应管理机制，
制度建设动作核对
-/
def check_40171d116b14_30 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "生活必需商品应急供应管理机制"⟩
theorem rule_40171d116b14_30 (e : Evidence) :
    review check_40171d116b14_30 e = .matched ↔ confirmed check_40171d116b14_30 e :=
  matched_iff check_40171d116b14_30 e
example : tests check_40171d116b14_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第四十八条（节选）　本市建立多部门联合惩戒制度，
制度建设动作核对
-/
def check_11b3d906f18f_48 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "多部门联合惩戒制度"⟩
theorem rule_11b3d906f18f_48 (e : Evidence) :
    review check_11b3d906f18f_48 e = .matched ↔ confirmed check_11b3d906f18f_48 e :=
  matched_iff check_11b3d906f18f_48 e
example : tests check_11b3d906f18f_48 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第九条（节选）　本市健全全民健身跨区域交流合作机制，
制度建设动作核对
-/
def check_ccea61a72eec_9 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "全民健身跨区域交流合作机制"⟩
theorem rule_ccea61a72eec_9 (e : Evidence) :
    review check_ccea61a72eec_9 e = .matched ↔ confirmed check_ccea61a72eec_9 e :=
  matched_iff check_ccea61a72eec_9 e
example : tests check_ccea61a72eec_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第五十四条（节选）　本市与北京市、河北省建立公路协同发展数据共享机制，
制度建设动作核对
-/
def check_14204e7dde11_54 : Rule :=
  ⟨"本市与北京市、河北省", .stated, "", .establish, none, "公路协同发展数据共享机制"⟩
theorem rule_14204e7dde11_54 (e : Evidence) :
    review check_14204e7dde11_54 e = .matched ↔ confirmed check_14204e7dde11_54 e :=
  matched_iff check_14204e7dde11_54 e
example : tests check_14204e7dde11_54 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第五条（节选）　市农业机械化主管部门与北京市、河北省等省市有关部门建立农业机械化区域协作机制，
制度建设动作核对
-/
def check_140d55b85f46_5 : Rule :=
  ⟨"市农业机械化主管部门与北京市、河北省等省市有关部门", .stated, "", .establish, none, "农业机械化区域协作机制"⟩
theorem rule_140d55b85f46_5 (e : Evidence) :
    review check_140d55b85f46_5 e = .matched ↔ confirmed check_140d55b85f46_5 e :=
  matched_iff check_140d55b85f46_5 e
example : tests check_140d55b85f46_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第六条（节选）　本市实行土壤污染防治目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_3edf90c2581f_6 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "土壤污染防治目标责任制和考核评价制度"⟩
theorem rule_3edf90c2581f_6 (e : Evidence) :
    review check_3edf90c2581f_6 e = .matched ↔ confirmed check_3edf90c2581f_6 e :=
  matched_iff check_3edf90c2581f_6 e
example : tests check_3edf90c2581f_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第八条（节选）　本市建立、完善土壤污染防治专业技术人才培养和引进机制，
制度建立和完善分项核对
-/
def check_3edf90c2581f_8 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .improve), "土壤污染防治专业技术人才培养和引进机制"⟩
theorem rule_3edf90c2581f_8 (e : Evidence) :
    review check_3edf90c2581f_8 e = .matched ↔ confirmed check_3edf90c2581f_8 e :=
  matched_iff check_3edf90c2581f_8 e
example : tests check_3edf90c2581f_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第二十九条（节选）　养老保险基金实行双重审计制度。
制度运行与推行核对
-/
def check_8f06f2d45a09_29 : Rule :=
  ⟨"养老保险基金", .stated, "", .operate, none, "双重审计制度"⟩
theorem rule_8f06f2d45a09_29 (e : Evidence) :
    review check_8f06f2d45a09_29 e = .matched ↔ confirmed check_8f06f2d45a09_29 e :=
  matched_iff check_8f06f2d45a09_29 e
example : tests check_8f06f2d45a09_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第七条（节选）　本市实施大气污染防治网格化精细管理，
制度运行与推行核对
-/
def check_9a0d228dba15_7 : Rule :=
  ⟨"本市", .stated, "", .implement, none, "大气污染防治网格化精细管理"⟩
theorem rule_9a0d228dba15_7 (e : Evidence) :
    review check_9a0d228dba15_7 e = .matched ↔ confirmed check_9a0d228dba15_7 e :=
  matched_iff check_9a0d228dba15_7 e
example : tests check_9a0d228dba15_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第六十九条（节选）　本市与北京市、河北省及周边地区建立大气污染防治协调合作机制，
制度建设动作核对
-/
def check_9a0d228dba15_69 : Rule :=
  ⟨"本市与北京市、河北省及周边地区", .stated, "", .establish, none, "大气污染防治协调合作机制"⟩
theorem rule_9a0d228dba15_69 (e : Evidence) :
    review check_9a0d228dba15_69 e = .matched ↔ confirmed check_9a0d228dba15_69 e :=
  matched_iff check_9a0d228dba15_69 e
example : tests check_9a0d228dba15_69 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第三十四条（节选）　本市建立学前教育资助制度，
制度建设动作核对
-/
def check_14e681cbdce0_34 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "学前教育资助制度"⟩
theorem rule_14e681cbdce0_34 (e : Evidence) :
    review check_14e681cbdce0_34 e = .matched ↔ confirmed check_14e681cbdce0_34 e :=
  matched_iff check_14e681cbdce0_34 e
example : tests check_14e681cbdce0_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第九条（节选）　市和区人民政府应急管理部门依法对本行政区域内的安全生产工作实施综合监督管理，
制度运行与推行核对
-/
def check_7628bfb9f148_9 : Rule :=
  ⟨"市和区人民政府应急管理部门依法对本行政区域内的安全生产工作", .stated, "", .implement, none, "综合监督管理"⟩
theorem rule_7628bfb9f148_9 (e : Evidence) :
    review check_7628bfb9f148_9 e = .matched ↔ confirmed check_7628bfb9f148_9 e :=
  matched_iff check_7628bfb9f148_9 e
example : tests check_7628bfb9f148_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第二条（节选）　本市依法实行九年义务教育制度。
制度运行与推行核对
-/
def check_a5d0d9d206bc_2 : Rule :=
  ⟨"本市", .stated, "依法", .operate, none, "九年义务教育制度"⟩
theorem rule_a5d0d9d206bc_2 (e : Evidence) :
    review check_a5d0d9d206bc_2 e = .matched ↔ confirmed check_a5d0d9d206bc_2 e :=
  matched_iff check_a5d0d9d206bc_2 e
example : tests check_a5d0d9d206bc_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第二十二条（节选）　学校应当建立和完善学校管理制度，
制度建立和完善分项核对
-/
def check_a5d0d9d206bc_22 : Rule :=
  ⟨"学校", .duty, "", .establish, (some .improve), "学校管理制度"⟩
theorem rule_a5d0d9d206bc_22 (e : Evidence) :
    review check_a5d0d9d206bc_22 e = .matched ↔ confirmed check_a5d0d9d206bc_22 e :=
  matched_iff check_a5d0d9d206bc_22 e
example : tests check_a5d0d9d206bc_22 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .matched, .missing, .matched, .matched, .matched] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第四条（节选）　工会通过建立联系广泛、服务职工的工会工作体系，
制度建设动作核对
-/
def check_e3ecc4fc9aeb_4 : Rule :=
  ⟨"工会通过", .stated, "", .establish, none, "联系广泛、服务职工的工会工作体系"⟩
theorem rule_e3ecc4fc9aeb_4 (e : Evidence) :
    review check_e3ecc4fc9aeb_4 e = .matched ↔ confirmed check_e3ecc4fc9aeb_4 e :=
  matched_iff check_e3ecc4fc9aeb_4 e
example : tests check_e3ecc4fc9aeb_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第三十二条（节选）　市和区县人民政府建立客运公共交通经营成本费用评价制度、政策性亏损评估制度和补贴、补偿制度。
制度建设动作核对
-/
def check_1c2db3962bd1_32 : Rule :=
  ⟨"市和区县人民政府", .stated, "", .establish, none, "客运公共交通经营成本费用评价制度、政策性亏损评估制度和补贴、补偿制度"⟩
theorem rule_1c2db3962bd1_32 (e : Evidence) :
    review check_1c2db3962bd1_32 e = .matched ↔ confirmed check_1c2db3962bd1_32 e :=
  matched_iff check_1c2db3962bd1_32 e
example : tests check_1c2db3962bd1_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第六十六条（节选）　本市建立健全市容和环境卫生公众全过程参与机制，
制度建立和完善分项核对
-/
def check_d33e5e249ba3_66 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "市容和环境卫生公众全过程参与机制"⟩
theorem rule_d33e5e249ba3_66 (e : Evidence) :
    review check_d33e5e249ba3_66 e = .matched ↔ confirmed check_d33e5e249ba3_66 e :=
  matched_iff check_d33e5e249ba3_66 e
example : tests check_d33e5e249ba3_66 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第二十九条（节选）　本市完善市、区、乡镇（街道）三级平安建设形势分析研判机制，
制度建设动作核对
-/
def check_28bde0b0a6f8_29 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "市、区、乡镇（街道）三级平安建设形势分析研判机制"⟩
theorem rule_28bde0b0a6f8_29 (e : Evidence) :
    review check_28bde0b0a6f8_29 e = .matched ↔ confirmed check_28bde0b0a6f8_29 e :=
  matched_iff check_28bde0b0a6f8_29 e
example : tests check_28bde0b0a6f8_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第四十一条（节选）　本市完善公共法律服务体系，
制度建设动作核对
-/
def check_28bde0b0a6f8_41 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "公共法律服务体系"⟩
theorem rule_28bde0b0a6f8_41 (e : Evidence) :
    review check_28bde0b0a6f8_41 e = .matched ↔ confirmed check_28bde0b0a6f8_41 e :=
  matched_iff check_28bde0b0a6f8_41 e
example : tests check_28bde0b0a6f8_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第四十三条（节选）　本市健全公共安全保障体系，
制度建设动作核对
-/
def check_28bde0b0a6f8_43 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "公共安全保障体系"⟩
theorem rule_28bde0b0a6f8_43 (e : Evidence) :
    review check_28bde0b0a6f8_43 e = .matched ↔ confirmed check_28bde0b0a6f8_43 e :=
  matched_iff check_28bde0b0a6f8_43 e
example : tests check_28bde0b0a6f8_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第五条（节选）　本市建立健全建筑市场信用体系，
制度建立和完善分项核对
-/
def check_11269947277d_5 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "建筑市场信用体系"⟩
theorem rule_11269947277d_5 (e : Evidence) :
    review check_11269947277d_5 e = .matched ↔ confirmed check_11269947277d_5 e :=
  matched_iff check_11269947277d_5 e
example : tests check_11269947277d_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第四十一条（节选）　本市建立志愿服务时间储蓄制度。
制度建设动作核对
-/
def check_b53dc4842997_41 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "志愿服务时间储蓄制度"⟩
theorem rule_b53dc4842997_41 (e : Evidence) :
    review check_b53dc4842997_41 e = .matched ↔ confirmed check_b53dc4842997_41 e :=
  matched_iff check_b53dc4842997_41 e
example : tests check_b53dc4842997_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第六条（节选）　本市实行房地产交易网络管理制度。
制度运行与推行核对
-/
def check_fd2c5a07b0f7_6 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "房地产交易网络管理制度"⟩
theorem rule_fd2c5a07b0f7_6 (e : Evidence) :
    review check_fd2c5a07b0f7_6 e = .matched ↔ confirmed check_fd2c5a07b0f7_6 e :=
  matched_iff check_fd2c5a07b0f7_6 e
example : tests check_fd2c5a07b0f7_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第九条（节选）　本市与北京市、河北省以及周边地区建立无线电管理协作机制，
制度建设动作核对
-/
def check_a9f4e770646b_9 : Rule :=
  ⟨"本市与北京市、河北省以及周边地区", .stated, "", .establish, none, "无线电管理协作机制"⟩
theorem rule_a9f4e770646b_9 (e : Evidence) :
    review check_a9f4e770646b_9 e = .matched ↔ confirmed check_a9f4e770646b_9 e :=
  matched_iff check_a9f4e770646b_9 e
example : tests check_a9f4e770646b_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第三十三条（节选）　本市实行非道路移动机械使用登记管理制度。
制度运行与推行核对
-/
def check_2f951d25b636_33 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "非道路移动机械使用登记管理制度"⟩
theorem rule_2f951d25b636_33 (e : Evidence) :
    review check_2f951d25b636_33 e = .matched ↔ confirmed check_2f951d25b636_33 e :=
  matched_iff check_2f951d25b636_33 e
example : tests check_2f951d25b636_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第三十八条（节选）　本市与北京市、河北省共同实行非道路移动机械使用登记管理制度，
制度运行与推行核对
-/
def check_2f951d25b636_38 : Rule :=
  ⟨"本市与北京市、河北省", .stated, "共同", .operate, none, "非道路移动机械使用登记管理制度"⟩
theorem rule_2f951d25b636_38 (e : Evidence) :
    review check_2f951d25b636_38 e = .matched ↔ confirmed check_2f951d25b636_38 e :=
  matched_iff check_2f951d25b636_38 e
example : tests check_2f951d25b636_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第七条（节选）　本市与北京市、河北省健全区域协同标准化工作机制，
制度建设动作核对
-/
def check_59b6e4cc1dc8_7 : Rule :=
  ⟨"本市与北京市、河北省", .stated, "", .strengthen, none, "区域协同标准化工作机制"⟩
theorem rule_59b6e4cc1dc8_7 (e : Evidence) :
    review check_59b6e4cc1dc8_7 e = .matched ↔ confirmed check_59b6e4cc1dc8_7 e :=
  matched_iff check_59b6e4cc1dc8_7 e
example : tests check_59b6e4cc1dc8_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第八条（节选）　各级人民政府建立健全残疾人状况统计调查制度，
制度建立和完善分项核对
-/
def check_f1feda06fcc4_8 : Rule :=
  ⟨"各级人民政府", .stated, "", .establish, (some .strengthen), "残疾人状况统计调查制度"⟩
theorem rule_f1feda06fcc4_8 (e : Evidence) :
    review check_f1feda06fcc4_8 e = .matched ↔ confirmed check_f1feda06fcc4_8 e :=
  matched_iff check_f1feda06fcc4_8 e
example : tests check_f1feda06fcc4_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第四十五条（节选）　人力资源和社会保障部门建立健全人力资源服务机制，
制度建立和完善分项核对
-/
def check_faf73ea8e947_45 : Rule :=
  ⟨"人力资源和社会保障部门", .stated, "", .establish, (some .strengthen), "人力资源服务机制"⟩
theorem rule_faf73ea8e947_45 (e : Evidence) :
    review check_faf73ea8e947_45 e = .matched ↔ confirmed check_faf73ea8e947_45 e :=
  matched_iff check_faf73ea8e947_45 e
example : tests check_faf73ea8e947_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第五十四条（节选）　本市建立健全民营经济组织经营者教育培训机制，
制度建立和完善分项核对
-/
def check_faf73ea8e947_54 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "民营经济组织经营者教育培训机制"⟩
theorem rule_faf73ea8e947_54 (e : Evidence) :
    review check_faf73ea8e947_54 e = .matched ↔ confirmed check_faf73ea8e947_54 e :=
  matched_iff check_faf73ea8e947_54 e
example : tests check_faf73ea8e947_54 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第六十五条（节选）　本市与北京市、河北省及周边地区建立水污染防治上下游联动协作机制和统一协同的流域水环境管理机制，
制度建设动作核对
-/
def check_6796228f520e_65 : Rule :=
  ⟨"本市与北京市、河北省及周边地区", .stated, "", .establish, none, "水污染防治上下游联动协作机制和统一协同的流域水环境管理机制"⟩
theorem rule_6796228f520e_65 (e : Evidence) :
    review check_6796228f520e_65 e = .matched ↔ confirmed check_6796228f520e_65 e :=
  matched_iff check_6796228f520e_65 e
example : tests check_6796228f520e_65 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第六十六条（节选）　本市与河北省建立区域饮用水水源水质监测、预警、应急处理联动机制，
制度建设动作核对
-/
def check_6796228f520e_66 : Rule :=
  ⟨"本市与河北省", .stated, "", .establish, none, "区域饮用水水源水质监测、预警、应急处理联动机制"⟩
theorem rule_6796228f520e_66 (e : Evidence) :
    review check_6796228f520e_66 e = .matched ↔ confirmed check_6796228f520e_66 e :=
  matched_iff check_6796228f520e_66 e
example : tests check_6796228f520e_66 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第六十七条（节选）　本市与北京市、河北省及周边地区建立跨行政区域水污染事故应急联动和会商机制，
制度建设动作核对
-/
def check_6796228f520e_67 : Rule :=
  ⟨"本市与北京市、河北省及周边地区", .stated, "", .establish, none, "跨行政区域水污染事故应急联动和会商机制"⟩
theorem rule_6796228f520e_67 (e : Evidence) :
    review check_6796228f520e_67 e = .matched ↔ confirmed check_6796228f520e_67 e :=
  matched_iff check_6796228f520e_67 e
example : tests check_6796228f520e_67 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第六十八条（节选）　本市建立永久性保护生态区域生态补偿机制，
制度建设动作核对
-/
def check_6796228f520e_68 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "永久性保护生态区域生态补偿机制"⟩
theorem rule_6796228f520e_68 (e : Evidence) :
    review check_6796228f520e_68 e = .matched ↔ confirmed check_6796228f520e_68 e :=
  matched_iff check_6796228f520e_68 e
example : tests check_6796228f520e_68 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第四十四条（节选）　永定河流域建立水生态监测机制，
制度建设动作核对
-/
def check_1565e1b7abde_44 : Rule :=
  ⟨"永定河流域", .stated, "", .establish, none, "水生态监测机制"⟩
theorem rule_1565e1b7abde_44 (e : Evidence) :
    review check_1565e1b7abde_44 e = .matched ↔ confirmed check_1565e1b7abde_44 e :=
  matched_iff check_1565e1b7abde_44 e
example : tests check_1565e1b7abde_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第六条（节选）　本市实行公民终身法治教育制度，
制度运行与推行核对
-/
def check_aac27703cae1_6 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "公民终身法治教育制度"⟩
theorem rule_aac27703cae1_6 (e : Evidence) :
    review check_aac27703cae1_6 e = .matched ↔ confirmed check_aac27703cae1_6 e :=
  matched_iff check_aac27703cae1_6 e
example : tests check_aac27703cae1_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第三十二条（节选）　本市建立普法责任年度履职报告评议制度，
制度建设动作核对
-/
def check_aac27703cae1_32 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "普法责任年度履职报告评议制度"⟩
theorem rule_aac27703cae1_32 (e : Evidence) :
    review check_aac27703cae1_32 e = .matched ↔ confirmed check_aac27703cae1_32 e :=
  matched_iff check_aac27703cae1_32 e
example : tests check_aac27703cae1_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第二十二条（节选）　船舶进出渔港实行报告制度。
制度运行与推行核对
-/
def check_d30e0f7c973c_22 : Rule :=
  ⟨"船舶进出渔港", .stated, "", .operate, none, "报告制度"⟩
theorem rule_d30e0f7c973c_22 (e : Evidence) :
    review check_d30e0f7c973c_22 e = .matched ↔ confirmed check_d30e0f7c973c_22 e :=
  matched_iff check_d30e0f7c973c_22 e
example : tests check_d30e0f7c973c_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第十六条（节选）　市规划资源主管部门、区湿地保护管理部门建立湿地保护专家咨询机制，
制度建设动作核对
-/
def check_39ebd596ca3b_16 : Rule :=
  ⟨"市规划资源主管部门、区湿地保护管理部门", .stated, "", .establish, none, "湿地保护专家咨询机制"⟩
theorem rule_39ebd596ca3b_16 (e : Evidence) :
    review check_39ebd596ca3b_16 e = .matched ↔ confirmed check_39ebd596ca3b_16 e :=
  matched_iff check_39ebd596ca3b_16 e
example : tests check_39ebd596ca3b_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第三十四条（节选）　本市的爱国卫生工作实行部门监督与社会监督相结合、定期检查与随机抽查相结合的制度。
制度运行与推行核对
-/
def check_cdf1fbc5e57d_34 : Rule :=
  ⟨"本市的爱国卫生工作", .stated, "", .operate, none, "部门监督与社会监督相结合、定期检查与随机抽查相结合的制度"⟩
theorem rule_cdf1fbc5e57d_34 (e : Evidence) :
    review check_cdf1fbc5e57d_34 e = .matched ↔ confirmed check_cdf1fbc5e57d_34 e :=
  matched_iff check_cdf1fbc5e57d_34 e
example : tests check_cdf1fbc5e57d_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第二十二条（节选）　本市实行个人储血、家庭成员互助、单位集体互助、社会援助的凭证用血制度。
制度运行与推行核对
-/
def check_56e5d664e1ad_22 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "个人储血、家庭成员互助、单位集体互助、社会援助的凭证用血制度"⟩
theorem rule_56e5d664e1ad_22 (e : Evidence) :
    review check_56e5d664e1ad_22 e = .matched ↔ confirmed check_56e5d664e1ad_22 e :=
  matched_iff check_56e5d664e1ad_22 e
example : tests check_56e5d664e1ad_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第二十三条（节选）　市人民政府建立环境监察制度，
制度建设动作核对
-/
def check_bff3b40f8659_23 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "环境监察制度"⟩
theorem rule_bff3b40f8659_23 (e : Evidence) :
    review check_bff3b40f8659_23 e = .matched ↔ confirmed check_bff3b40f8659_23 e :=
  matched_iff check_bff3b40f8659_23 e
example : tests check_bff3b40f8659_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第六十七条（节选）　本市与北京市、河北省及周边地区建立污染防治联动协作机制，
制度建设动作核对
-/
def check_bff3b40f8659_67 : Rule :=
  ⟨"本市与北京市、河北省及周边地区", .stated, "", .establish, none, "污染防治联动协作机制"⟩
theorem rule_bff3b40f8659_67 (e : Evidence) :
    review check_bff3b40f8659_67 e = .matched ↔ confirmed check_bff3b40f8659_67 e :=
  matched_iff check_bff3b40f8659_67 e
example : tests check_bff3b40f8659_67 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第二十八条（节选）　本市健全社会心理疏导和危机干预机制，
制度建设动作核对
-/
def check_2aa8d306f41a_28 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "社会心理疏导和危机干预机制"⟩
theorem rule_2aa8d306f41a_28 (e : Evidence) :
    review check_2aa8d306f41a_28 e = .matched ↔ confirmed check_2aa8d306f41a_28 e :=
  matched_iff check_2aa8d306f41a_28 e
example : tests check_2aa8d306f41a_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第三十四条（节选）　本市建立和完善知识产权纠纷多元解决机制，
制度建立和完善分项核对
-/
def check_9845eba9a994_34 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .improve), "知识产权纠纷多元解决机制"⟩
theorem rule_9845eba9a994_34 (e : Evidence) :
    review check_9845eba9a994_34 e = .matched ↔ confirmed check_9845eba9a994_34 e :=
  matched_iff check_9845eba9a994_34 e
example : tests check_9845eba9a994_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第十四条（节选）　矿产资源开采实行审批登记和采矿许可证制度。
制度运行与推行核对
-/
def check_f9fb3963a707_14 : Rule :=
  ⟨"矿产资源开采", .stated, "", .operate, none, "审批登记和采矿许可证制度"⟩
theorem rule_f9fb3963a707_14 (e : Evidence) :
    review check_f9fb3963a707_14 e = .matched ↔ confirmed check_f9fb3963a707_14 e :=
  matched_iff check_f9fb3963a707_14 e
example : tests check_f9fb3963a707_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第六十八条（节选）　本市建立健全生态保护补偿机制，
制度建立和完善分项核对
-/
def check_c4127df071bb_68 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "生态保护补偿机制"⟩
theorem rule_c4127df071bb_68 (e : Evidence) :
    review check_c4127df071bb_68 e = .matched ↔ confirmed check_c4127df071bb_68 e :=
  matched_iff check_c4127df071bb_68 e
example : tests check_c4127df071bb_68 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第十七条（节选）　本市建立公共信用信息和市场信用信息的互通、共享机制，
制度建设动作核对
-/
def check_3f085cebdfae_17 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "公共信用信息和市场信用信息的互通、共享机制"⟩
theorem rule_3f085cebdfae_17 (e : Evidence) :
    review check_3f085cebdfae_17 e = .matched ↔ confirmed check_3f085cebdfae_17 e :=
  matched_iff check_3f085cebdfae_17 e
example : tests check_3f085cebdfae_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第四十三条（节选）　本市实行科学技术人员分类评价制度，
制度运行与推行核对
-/
def check_31d3ab42cd18_43 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "科学技术人员分类评价制度"⟩
theorem rule_31d3ab42cd18_43 (e : Evidence) :
    review check_31d3ab42cd18_43 e = .matched ↔ confirmed check_31d3ab42cd18_43 e :=
  matched_iff check_31d3ab42cd18_43 e
example : tests check_31d3ab42cd18_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第四十九条（节选）　本市建立全方位、多层次、多渠道的科技创新区域与国际合作体系，
制度建设动作核对
-/
def check_31d3ab42cd18_49 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "全方位、多层次、多渠道的科技创新区域与国际合作体系"⟩
theorem rule_31d3ab42cd18_49 (e : Evidence) :
    review check_31d3ab42cd18_49 e = .matched ↔ confirmed check_31d3ab42cd18_49 e :=
  matched_iff check_31d3ab42cd18_49 e
example : tests check_31d3ab42cd18_49 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第六十六条（节选）　本市改革完善重大科学技术决策咨询制度，
制度建设动作核对
-/
def check_31d3ab42cd18_66 : Rule :=
  ⟨"本市改革", .stated, "", .improve, none, "重大科学技术决策咨询制度"⟩
theorem rule_31d3ab42cd18_66 (e : Evidence) :
    review check_31d3ab42cd18_66 e = .matched ↔ confirmed check_31d3ab42cd18_66 e :=
  matched_iff check_31d3ab42cd18_66 e
example : tests check_31d3ab42cd18_66 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第四条（节选）　市和区人民政府建立有效的社会动员机制，
制度建设动作核对
-/
def check_17aebc376d83_4 : Rule :=
  ⟨"市和区人民政府", .stated, "", .establish, none, "有效的社会动员机制"⟩
theorem rule_17aebc376d83_4 (e : Evidence) :
    review check_17aebc376d83_4 e = .matched ↔ confirmed check_17aebc376d83_4 e :=
  matched_iff check_17aebc376d83_4 e
example : tests check_17aebc376d83_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第三十五条（节选）　本市建立健全能源应急保障体系，
制度建立和完善分项核对
-/
def check_17aebc376d83_35 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "能源应急保障体系"⟩
theorem rule_17aebc376d83_35 (e : Evidence) :
    review check_17aebc376d83_35 e = .matched ↔ confirmed check_17aebc376d83_35 e :=
  matched_iff check_17aebc376d83_35 e
example : tests check_17aebc376d83_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第七条（节选）　本市建立健全粮食安全保障投入机制，
制度建立和完善分项核对
-/
def check_23a30bbbffe6_7 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "粮食安全保障投入机制"⟩
theorem rule_23a30bbbffe6_7 (e : Evidence) :
    review check_23a30bbbffe6_7 e = .matched ↔ confirmed check_23a30bbbffe6_7 e :=
  matched_iff check_23a30bbbffe6_7 e
example : tests check_23a30bbbffe6_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第二十九条（节选）　本市健全粮食生产者收益保障机制，
制度建设动作核对
-/
def check_23a30bbbffe6_29 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "粮食生产者收益保障机制"⟩
theorem rule_23a30bbbffe6_29 (e : Evidence) :
    review check_23a30bbbffe6_29 e = .matched ↔ confirmed check_23a30bbbffe6_29 e :=
  matched_iff check_23a30bbbffe6_29 e
example : tests check_23a30bbbffe6_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第二十六条（节选）　职业学校通过校企合作获得的收益应当实行专账管理，
制度运行与推行核对
-/
def check_d81165adba48_26 : Rule :=
  ⟨"职业学校通过校企合作获得的收益", .duty, "", .operate, none, "专账管理"⟩
theorem rule_d81165adba48_26 (e : Evidence) :
    review check_d81165adba48_26 e = .matched ↔ confirmed check_d81165adba48_26 e :=
  matched_iff check_d81165adba48_26 e
example : tests check_d81165adba48_26 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第三十一条（节选）　市教育部门、市教育招生考试机构会同有关部门建立健全符合本市职业教育特点的考试招生制度，
制度建立和完善分项核对
-/
def check_8b2b9d4ca953_31 : Rule :=
  ⟨"市教育部门、市教育招生考试机构会同有关部门", .stated, "", .establish, (some .strengthen), "符合本市职业教育特点的考试招生制度"⟩
theorem rule_8b2b9d4ca953_31 (e : Evidence) :
    review check_8b2b9d4ca953_31 e = .matched ↔ confirmed check_8b2b9d4ca953_31 e :=
  matched_iff check_8b2b9d4ca953_31 e
example : tests check_8b2b9d4ca953_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第六条（节选）　本市用水实行总量控制和定额管理相结合的制度。
制度运行与推行核对
-/
def check_4d01c3ceb63c_6 : Rule :=
  ⟨"本市用水", .stated, "", .operate, none, "总量控制和定额管理相结合的制度"⟩
theorem rule_4d01c3ceb63c_6 (e : Evidence) :
    review check_4d01c3ceb63c_6 e = .matched ↔ confirmed check_4d01c3ceb63c_6 e :=
  matched_iff check_4d01c3ceb63c_6 e
example : tests check_4d01c3ceb63c_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第十七条（节选）　市和区、县人民政府实行节能降耗预警调控制度。
制度运行与推行核对
-/
def check_bd5974a5473a_17 : Rule :=
  ⟨"市和区、县人民政府", .stated, "", .operate, none, "节能降耗预警调控制度"⟩
theorem rule_bd5974a5473a_17 (e : Evidence) :
    review check_bd5974a5473a_17 e = .matched ↔ confirmed check_bd5974a5473a_17 e :=
  matched_iff check_bd5974a5473a_17 e
example : tests check_bd5974a5473a_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第五十条（节选）　本市对食品小作坊、小餐饮实行许可制度，
制度运行与推行核对
-/
def check_19272fb95564_50 : Rule :=
  ⟨"本市对食品小作坊、小餐饮", .stated, "", .operate, none, "许可制度"⟩
theorem rule_19272fb95564_50 (e : Evidence) :
    review check_19272fb95564_50 e = .matched ↔ confirmed check_19272fb95564_50 e :=
  matched_iff check_19272fb95564_50 e
example : tests check_19272fb95564_50 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第六条（节选）　园区内的国有土地实行有偿使用制度。
制度运行与推行核对
-/
def check_680d457bf860_6 : Rule :=
  ⟨"园区内的国有土地", .stated, "", .operate, none, "有偿使用制度"⟩
theorem rule_680d457bf860_6 (e : Evidence) :
    review check_680d457bf860_6 e = .matched ↔ confirmed check_680d457bf860_6 e :=
  matched_iff check_680d457bf860_6 e
example : tests check_680d457bf860_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第二十七条（节选）　园区内的企业实行现代企业制度。
制度运行与推行核对
-/
def check_680d457bf860_27 : Rule :=
  ⟨"园区内的企业", .stated, "", .operate, none, "现代企业制度"⟩
theorem rule_680d457bf860_27 (e : Evidence) :
    review check_680d457bf860_27 e = .matched ↔ confirmed check_680d457bf860_27 e :=
  matched_iff check_680d457bf860_27 e
example : tests check_680d457bf860_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
