import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第四条（节选）　自贸试验区各片区应当根据国家规定的功能定位和目标发展优势产业，实现优势互补、错位发展、相互借鉴、合作联动、协同开放。
义务限定核对·依据或标准
-/
def check_ad3144615eaa_4 : Rule :=
  ⟨"自贸试验区各片区应当", .basis, "根据国家规定的功能定位和目标发展优势产业，实现优势互补、错位发展、相互借鉴、合作联动、协同开放"⟩
theorem rule_ad3144615eaa_4 (e : Evidence) :
    (review check_ad3144615eaa_4 e = .matched ↔
      e.scope check_ad3144615eaa_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_ad3144615eaa_4.conduct = .yes ∧ e.qualification check_ad3144615eaa_4.aspect check_ad3144615eaa_4.conduct = .yes) ∧
    (review check_ad3144615eaa_4 e = .wrongQualification ↔
      e.scope check_ad3144615eaa_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_ad3144615eaa_4.conduct = .yes ∧ e.qualification check_ad3144615eaa_4.aspect check_ad3144615eaa_4.conduct = .no) :=
  outcomes check_ad3144615eaa_4 e
example : tests check_ad3144615eaa_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第二十四条（节选）　天府新区应当坚持公园城市产城融合、职住平衡、宜居宜业的发展导向，合理规划产业空间布局，探索构建灵活高效的产业空间用地保障体系。
义务限定核对·原则要求
-/
def check_58ca21d3338a_24 : Rule :=
  ⟨"天府新区应当", .principle, "坚持公园城市产城融合、职住平衡、宜居宜业的发展导向，合理规划产业空间布局，探索构建灵活高效的产业空间用地保障体系"⟩
theorem rule_58ca21d3338a_24 (e : Evidence) :
    (review check_58ca21d3338a_24 e = .matched ↔
      e.scope check_58ca21d3338a_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_58ca21d3338a_24.conduct = .yes ∧ e.qualification check_58ca21d3338a_24.aspect check_58ca21d3338a_24.conduct = .yes) ∧
    (review check_58ca21d3338a_24 e = .wrongQualification ↔
      e.scope check_58ca21d3338a_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_58ca21d3338a_24.conduct = .yes ∧ e.qualification check_58ca21d3338a_24.aspect check_58ca21d3338a_24.conduct = .no) :=
  outcomes check_58ca21d3338a_24 e
example : tests check_58ca21d3338a_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第八十七条（节选）　撤职案应当以书面形式提出，写明撤职的对象和理由，并提供有关依据材料。
义务限定核对·行为方式
-/
def check_c8f68368cb0a_87 : Rule :=
  ⟨"撤职案应当", .means, "以书面形式提出，写明撤职的对象和理由，并提供有关依据材料"⟩
theorem rule_c8f68368cb0a_87 (e : Evidence) :
    (review check_c8f68368cb0a_87 e = .matched ↔
      e.scope check_c8f68368cb0a_87.context = .yes ∧ e.linked = .yes ∧
      e.action check_c8f68368cb0a_87.conduct = .yes ∧ e.qualification check_c8f68368cb0a_87.aspect check_c8f68368cb0a_87.conduct = .yes) ∧
    (review check_c8f68368cb0a_87 e = .wrongQualification ↔
      e.scope check_c8f68368cb0a_87.context = .yes ∧ e.linked = .yes ∧
      e.action check_c8f68368cb0a_87.conduct = .yes ∧ e.qualification check_c8f68368cb0a_87.aspect check_c8f68368cb0a_87.conduct = .no) :=
  outcomes check_c8f68368cb0a_87 e
example : tests check_c8f68368cb0a_87 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第四十条（节选）　公司工会主席、副主席应当作为董事会、监事会中职工代表的首推候选人。
义务限定核对·用途限定
-/
def check_77dc3832dd4d_40 : Rule :=
  ⟨"公司工会主席、副主席应当", .purpose, "作为董事会、监事会中职工代表的首推候选人"⟩
theorem rule_77dc3832dd4d_40 (e : Evidence) :
    (review check_77dc3832dd4d_40 e = .matched ↔
      e.scope check_77dc3832dd4d_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_77dc3832dd4d_40.conduct = .yes ∧ e.qualification check_77dc3832dd4d_40.aspect check_77dc3832dd4d_40.conduct = .yes) ∧
    (review check_77dc3832dd4d_40 e = .wrongQualification ↔
      e.scope check_77dc3832dd4d_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_77dc3832dd4d_40.conduct = .yes ∧ e.qualification check_77dc3832dd4d_40.aspect check_77dc3832dd4d_40.conduct = .no) :=
  outcomes check_77dc3832dd4d_40 e
example : tests check_77dc3832dd4d_40 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第六条（节选）　举行集会、游行、示威，必须依照本办法，向主管机关提出申请并获得许可。
义务限定核对·依据或标准
-/
def check_0e2e798f30d7_6 : Rule :=
  ⟨"举行集会、游行、示威，必须", .basis, "依照本办法，向主管机关提出申请并获得许可"⟩
theorem rule_0e2e798f30d7_6 (e : Evidence) :
    (review check_0e2e798f30d7_6 e = .matched ↔
      e.scope check_0e2e798f30d7_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_0e2e798f30d7_6.conduct = .yes ∧ e.qualification check_0e2e798f30d7_6.aspect check_0e2e798f30d7_6.conduct = .yes) ∧
    (review check_0e2e798f30d7_6 e = .wrongQualification ↔
      e.scope check_0e2e798f30d7_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_0e2e798f30d7_6.conduct = .yes ∧ e.qualification check_0e2e798f30d7_6.aspect check_0e2e798f30d7_6.conduct = .no) :=
  outcomes check_0e2e798f30d7_6 e
example : tests check_0e2e798f30d7_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第十二条（节选）　抽样方法、数量应当符合标准或者有效文件的规定。
义务限定核对·依据或标准
-/
def check_cbb4cd943c9c_12 : Rule :=
  ⟨"抽样方法、数量应当", .basis, "符合标准或者有效文件的规定"⟩
theorem rule_cbb4cd943c9c_12 (e : Evidence) :
    (review check_cbb4cd943c9c_12 e = .matched ↔
      e.scope check_cbb4cd943c9c_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_cbb4cd943c9c_12.conduct = .yes ∧ e.qualification check_cbb4cd943c9c_12.aspect check_cbb4cd943c9c_12.conduct = .yes) ∧
    (review check_cbb4cd943c9c_12 e = .wrongQualification ↔
      e.scope check_cbb4cd943c9c_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_cbb4cd943c9c_12.conduct = .yes ∧ e.qualification check_cbb4cd943c9c_12.aspect check_cbb4cd943c9c_12.conduct = .no) :=
  outcomes check_cbb4cd943c9c_12 e
example : tests check_cbb4cd943c9c_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第二十六条（节选）　农业机械作业服务提供者应当按照国家或者地方规定的作业质量标准提供服务。
义务限定核对·依据或标准
-/
def check_bd4995be051a_26 : Rule :=
  ⟨"农业机械作业服务提供者应当", .basis, "按照国家或者地方规定的作业质量标准提供服务"⟩
theorem rule_bd4995be051a_26 (e : Evidence) :
    (review check_bd4995be051a_26 e = .matched ↔
      e.scope check_bd4995be051a_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd4995be051a_26.conduct = .yes ∧ e.qualification check_bd4995be051a_26.aspect check_bd4995be051a_26.conduct = .yes) ∧
    (review check_bd4995be051a_26 e = .wrongQualification ↔
      e.scope check_bd4995be051a_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd4995be051a_26.conduct = .yes ∧ e.qualification check_bd4995be051a_26.aspect check_bd4995be051a_26.conduct = .no) :=
  outcomes check_bd4995be051a_26 e
example : tests check_bd4995be051a_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第三条（节选）　城市供水应当坚持开发水源与计划用水、节约用水相结合的原则，合理利用水资源，并根据社会经济发展需要，科学地确定供水规模、类别、价格。
义务限定核对·原则要求
-/
def check_c9d1e62c7bd2_3 : Rule :=
  ⟨"城市供水应当", .principle, "坚持开发水源与计划用水、节约用水相结合的原则，合理利用水资源，并根据社会经济发展需要，科学地确定供水规模、类别、价格"⟩
theorem rule_c9d1e62c7bd2_3 (e : Evidence) :
    (review check_c9d1e62c7bd2_3 e = .matched ↔
      e.scope check_c9d1e62c7bd2_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_c9d1e62c7bd2_3.conduct = .yes ∧ e.qualification check_c9d1e62c7bd2_3.aspect check_c9d1e62c7bd2_3.conduct = .yes) ∧
    (review check_c9d1e62c7bd2_3 e = .wrongQualification ↔
      e.scope check_c9d1e62c7bd2_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_c9d1e62c7bd2_3.conduct = .yes ∧ e.qualification check_c9d1e62c7bd2_3.aspect check_c9d1e62c7bd2_3.conduct = .no) :=
  outcomes check_c9d1e62c7bd2_3 e
example : tests check_c9d1e62c7bd2_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第二十七条（节选）　江河湖岸的重点地段应当按照城市规划逐步建成河滨、湖滨公园，完善游憩设施。
义务限定核对·依据或标准
-/
def check_69c6da57150c_27 : Rule :=
  ⟨"江河湖岸的重点地段应当", .basis, "按照城市规划逐步建成河滨、湖滨公园，完善游憩设施"⟩
theorem rule_69c6da57150c_27 (e : Evidence) :
    (review check_69c6da57150c_27 e = .matched ↔
      e.scope check_69c6da57150c_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_69c6da57150c_27.conduct = .yes ∧ e.qualification check_69c6da57150c_27.aspect check_69c6da57150c_27.conduct = .yes) ∧
    (review check_69c6da57150c_27 e = .wrongQualification ↔
      e.scope check_69c6da57150c_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_69c6da57150c_27.conduct = .yes ∧ e.qualification check_69c6da57150c_27.aspect check_69c6da57150c_27.conduct = .no) :=
  outcomes check_69c6da57150c_27 e
example : tests check_69c6da57150c_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第二十条（节选）　一人同时被提名为两项以上职务的候选人时，本人应当以书面形式确认作为其中一项职务的候选人。
义务限定核对·行为方式
-/
def check_460ad363fe79_20 : Rule :=
  ⟨"一人同时被提名为两项以上职务的候选人时，本人应当", .means, "以书面形式确认作为其中一项职务的候选人"⟩
theorem rule_460ad363fe79_20 (e : Evidence) :
    (review check_460ad363fe79_20 e = .matched ↔
      e.scope check_460ad363fe79_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_460ad363fe79_20.conduct = .yes ∧ e.qualification check_460ad363fe79_20.aspect check_460ad363fe79_20.conduct = .yes) ∧
    (review check_460ad363fe79_20 e = .wrongQualification ↔
      e.scope check_460ad363fe79_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_460ad363fe79_20.conduct = .yes ∧ e.qualification check_460ad363fe79_20.aspect check_460ad363fe79_20.conduct = .no) :=
  outcomes check_460ad363fe79_20 e
example : tests check_460ad363fe79_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第三十四条（节选）　执法部门的人员编制应当按照城市规划区及实行城市化管理的区域面积及人口数量合理配备，具体由机构编制部门按照规定权限和程序核定。
义务限定核对·依据或标准
-/
def check_4e3d0b87b23a_34 : Rule :=
  ⟨"执法部门的人员编制应当", .basis, "按照城市规划区及实行城市化管理的区域面积及人口数量合理配备，具体由机构编制部门按照规定权限和程序核定"⟩
theorem rule_4e3d0b87b23a_34 (e : Evidence) :
    (review check_4e3d0b87b23a_34 e = .matched ↔
      e.scope check_4e3d0b87b23a_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_4e3d0b87b23a_34.conduct = .yes ∧ e.qualification check_4e3d0b87b23a_34.aspect check_4e3d0b87b23a_34.conduct = .yes) ∧
    (review check_4e3d0b87b23a_34 e = .wrongQualification ↔
      e.scope check_4e3d0b87b23a_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_4e3d0b87b23a_34.conduct = .yes ∧ e.qualification check_4e3d0b87b23a_34.aspect check_4e3d0b87b23a_34.conduct = .no) :=
  outcomes check_4e3d0b87b23a_34 e
example : tests check_4e3d0b87b23a_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第六十四条（节选）　宗教团体、宗教院校、宗教活动场所注销或者终止的，依法清算后的剩余财产应当用于与其宗旨相符的事业。
义务限定核对·用途限定
-/
def check_41b71eea06fb_64 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所注销或者终止的，依法清算后的剩余财产应当", .purpose, "用于与其宗旨相符的事业"⟩
theorem rule_41b71eea06fb_64 (e : Evidence) :
    (review check_41b71eea06fb_64 e = .matched ↔
      e.scope check_41b71eea06fb_64.context = .yes ∧ e.linked = .yes ∧
      e.action check_41b71eea06fb_64.conduct = .yes ∧ e.qualification check_41b71eea06fb_64.aspect check_41b71eea06fb_64.conduct = .yes) ∧
    (review check_41b71eea06fb_64 e = .wrongQualification ↔
      e.scope check_41b71eea06fb_64.context = .yes ∧ e.linked = .yes ∧
      e.action check_41b71eea06fb_64.conduct = .yes ∧ e.qualification check_41b71eea06fb_64.aspect check_41b71eea06fb_64.conduct = .no) :=
  outcomes check_41b71eea06fb_64 e
example : tests check_41b71eea06fb_64 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第三条（节选）　广播电视事业必须坚持为人民服务、为社会主义服务的方向。
义务限定核对·原则要求
-/
def check_e334d9eded5e_3 : Rule :=
  ⟨"广播电视事业必须", .principle, "坚持为人民服务、为社会主义服务的方向"⟩
theorem rule_e334d9eded5e_3 (e : Evidence) :
    (review check_e334d9eded5e_3 e = .matched ↔
      e.scope check_e334d9eded5e_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_e334d9eded5e_3.conduct = .yes ∧ e.qualification check_e334d9eded5e_3.aspect check_e334d9eded5e_3.conduct = .yes) ∧
    (review check_e334d9eded5e_3 e = .wrongQualification ↔
      e.scope check_e334d9eded5e_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_e334d9eded5e_3.conduct = .yes ∧ e.qualification check_e334d9eded5e_3.aspect check_e334d9eded5e_3.conduct = .no) :=
  outcomes check_e334d9eded5e_3 e
example : tests check_e334d9eded5e_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第三条（节选）　科技创新中心建设应当坚持服务国家战略，坚持科技创新与制度创新相结合、自立自强与开放合作相结合、政府引导与市场主导相结合的原则，推进教育科技人才一体发展，推动科技创新与产业创新深度融合，因地制宜发展新质生产力。
义务限定核对·原则要求
-/
def check_9d06f69eb09e_3 : Rule :=
  ⟨"科技创新中心建设应当", .principle, "坚持服务国家战略，坚持科技创新与制度创新相结合、自立自强与开放合作相结合、政府引导与市场主导相结合的原则，推进教育科技人才一体发展，推动科技创新与产业创新深度融合，因地制宜发展新质生产力"⟩
theorem rule_9d06f69eb09e_3 (e : Evidence) :
    (review check_9d06f69eb09e_3 e = .matched ↔
      e.scope check_9d06f69eb09e_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_9d06f69eb09e_3.conduct = .yes ∧ e.qualification check_9d06f69eb09e_3.aspect check_9d06f69eb09e_3.conduct = .yes) ∧
    (review check_9d06f69eb09e_3 e = .wrongQualification ↔
      e.scope check_9d06f69eb09e_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_9d06f69eb09e_3.conduct = .yes ∧ e.qualification check_9d06f69eb09e_3.aspect check_9d06f69eb09e_3.conduct = .no) :=
  outcomes check_9d06f69eb09e_3 e
example : tests check_9d06f69eb09e_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第二十二条（节选）　一人同时被提名为两项以上职务的候选人时，本人应当以书面形式确认作为其中一项职务的候选人。
义务限定核对·行为方式
-/
def check_68b2532774be_22 : Rule :=
  ⟨"一人同时被提名为两项以上职务的候选人时，本人应当", .means, "以书面形式确认作为其中一项职务的候选人"⟩
theorem rule_68b2532774be_22 (e : Evidence) :
    (review check_68b2532774be_22 e = .matched ↔
      e.scope check_68b2532774be_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_68b2532774be_22.conduct = .yes ∧ e.qualification check_68b2532774be_22.aspect check_68b2532774be_22.conduct = .yes) ∧
    (review check_68b2532774be_22 e = .wrongQualification ↔
      e.scope check_68b2532774be_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_68b2532774be_22.conduct = .yes ∧ e.qualification check_68b2532774be_22.aspect check_68b2532774be_22.conduct = .no) :=
  outcomes check_68b2532774be_22 e
example : tests check_68b2532774be_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第二条（节选）　在四川省行政区域内进行村镇规划、建设、管理活动，必须遵守《村庄和集镇规划建设管理条例》和本条例。
义务限定核对·依据或标准
-/
def check_2ae89507143a_2 : Rule :=
  ⟨"在四川省行政区域内进行村镇规划、建设、管理活动，必须", .basis, "遵守《村庄和集镇规划建设管理条例》和本条例"⟩
theorem rule_2ae89507143a_2 (e : Evidence) :
    (review check_2ae89507143a_2 e = .matched ↔
      e.scope check_2ae89507143a_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_2ae89507143a_2.conduct = .yes ∧ e.qualification check_2ae89507143a_2.aspect check_2ae89507143a_2.conduct = .yes) ∧
    (review check_2ae89507143a_2 e = .wrongQualification ↔
      e.scope check_2ae89507143a_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_2ae89507143a_2.conduct = .yes ∧ e.qualification check_2ae89507143a_2.aspect check_2ae89507143a_2.conduct = .no) :=
  outcomes check_2ae89507143a_2 e
example : tests check_2ae89507143a_2 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第四条（节选）　民族团结进步事业应当坚持中国共产党的领导、坚持中国特色社会主义道路、坚持维护祖国统一、坚持各民族一律平等、坚持和完善民族区域自治制度、坚持国家法治统一，坚决反对民族分裂。
义务限定核对·原则要求
-/
def check_3442ad3a94db_4 : Rule :=
  ⟨"民族团结进步事业应当", .principle, "坚持中国共产党的领导、坚持中国特色社会主义道路、坚持维护祖国统一、坚持各民族一律平等、坚持和完善民族区域自治制度、坚持国家法治统一，坚决反对民族分裂"⟩
theorem rule_3442ad3a94db_4 (e : Evidence) :
    (review check_3442ad3a94db_4 e = .matched ↔
      e.scope check_3442ad3a94db_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_3442ad3a94db_4.conduct = .yes ∧ e.qualification check_3442ad3a94db_4.aspect check_3442ad3a94db_4.conduct = .yes) ∧
    (review check_3442ad3a94db_4 e = .wrongQualification ↔
      e.scope check_3442ad3a94db_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_3442ad3a94db_4.conduct = .yes ∧ e.qualification check_3442ad3a94db_4.aspect check_3442ad3a94db_4.conduct = .no) :=
  outcomes check_3442ad3a94db_4 e
example : tests check_3442ad3a94db_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第二十一条（节选）　船舶航行、停泊、作业，设置浮动设施应当符合国家和省规定的安全条件，遵守《中华人民共和国内河避碰规则》和航务海事管理机构、航道管理机构发布的通航安全规定。
义务限定核对·依据或标准
-/
def check_034771c40f9d_21 : Rule :=
  ⟨"船舶航行、停泊、作业，设置浮动设施应当", .basis, "符合国家和省规定的安全条件，遵守《中华人民共和国内河避碰规则》和航务海事管理机构、航道管理机构发布的通航安全规定"⟩
theorem rule_034771c40f9d_21 (e : Evidence) :
    (review check_034771c40f9d_21 e = .matched ↔
      e.scope check_034771c40f9d_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_034771c40f9d_21.conduct = .yes ∧ e.qualification check_034771c40f9d_21.aspect check_034771c40f9d_21.conduct = .yes) ∧
    (review check_034771c40f9d_21 e = .wrongQualification ↔
      e.scope check_034771c40f9d_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_034771c40f9d_21.conduct = .yes ∧ e.qualification check_034771c40f9d_21.aspect check_034771c40f9d_21.conduct = .no) :=
  outcomes check_034771c40f9d_21 e
example : tests check_034771c40f9d_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第四十五条（节选）　水利工程收取的水费应当用于工程的运行、管理、维护、水生态保护和可持续发展。
义务限定核对·用途限定
-/
def check_1ef748246169_45 : Rule :=
  ⟨"水利工程收取的水费应当", .purpose, "用于工程的运行、管理、维护、水生态保护和可持续发展"⟩
theorem rule_1ef748246169_45 (e : Evidence) :
    (review check_1ef748246169_45 e = .matched ↔
      e.scope check_1ef748246169_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_1ef748246169_45.conduct = .yes ∧ e.qualification check_1ef748246169_45.aspect check_1ef748246169_45.conduct = .yes) ∧
    (review check_1ef748246169_45 e = .wrongQualification ↔
      e.scope check_1ef748246169_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_1ef748246169_45.conduct = .yes ∧ e.qualification check_1ef748246169_45.aspect check_1ef748246169_45.conduct = .no) :=
  outcomes check_1ef748246169_45 e
example : tests check_1ef748246169_45 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第五十二条（节选）　被检查单位应当配合，如实反映情况，提供必要的资料。
义务限定核对·共同参与
-/
def check_1c156a77d699_52 : Rule :=
  ⟨"被检查单位应当", .joint, "配合，如实反映情况，提供必要的资料"⟩
theorem rule_1c156a77d699_52 (e : Evidence) :
    (review check_1c156a77d699_52 e = .matched ↔
      e.scope check_1c156a77d699_52.context = .yes ∧ e.linked = .yes ∧
      e.action check_1c156a77d699_52.conduct = .yes ∧ e.qualification check_1c156a77d699_52.aspect check_1c156a77d699_52.conduct = .yes) ∧
    (review check_1c156a77d699_52 e = .wrongQualification ↔
      e.scope check_1c156a77d699_52.context = .yes ∧ e.linked = .yes ∧
      e.action check_1c156a77d699_52.conduct = .yes ∧ e.qualification check_1c156a77d699_52.aspect check_1c156a77d699_52.conduct = .no) :=
  outcomes check_1c156a77d699_52 e
example : tests check_1c156a77d699_52 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第十五条（节选）　新建物业各类配套建筑应当按照工程建设强制性标准和规范同步规划设计、同步验收。
义务限定核对·依据或标准
-/
def check_c3961b007c34_15 : Rule :=
  ⟨"新建物业各类配套建筑应当", .basis, "按照工程建设强制性标准和规范同步规划设计、同步验收"⟩
theorem rule_c3961b007c34_15 (e : Evidence) :
    (review check_c3961b007c34_15 e = .matched ↔
      e.scope check_c3961b007c34_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3961b007c34_15.conduct = .yes ∧ e.qualification check_c3961b007c34_15.aspect check_c3961b007c34_15.conduct = .yes) ∧
    (review check_c3961b007c34_15 e = .wrongQualification ↔
      e.scope check_c3961b007c34_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3961b007c34_15.conduct = .yes ∧ e.qualification check_c3961b007c34_15.aspect check_c3961b007c34_15.conduct = .no) :=
  outcomes check_c3961b007c34_15 e
example : tests check_c3961b007c34_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第六十条（节选）　物业费的测算清单应当作为物业服务合同的附件。
义务限定核对·用途限定
-/
def check_c3961b007c34_60 : Rule :=
  ⟨"物业费的测算清单应当", .purpose, "作为物业服务合同的附件"⟩
theorem rule_c3961b007c34_60 (e : Evidence) :
    (review check_c3961b007c34_60 e = .matched ↔
      e.scope check_c3961b007c34_60.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3961b007c34_60.conduct = .yes ∧ e.qualification check_c3961b007c34_60.aspect check_c3961b007c34_60.conduct = .yes) ∧
    (review check_c3961b007c34_60 e = .wrongQualification ↔
      e.scope check_c3961b007c34_60.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3961b007c34_60.conduct = .yes ∧ e.qualification check_c3961b007c34_60.aspect check_c3961b007c34_60.conduct = .no) :=
  outcomes check_c3961b007c34_60 e
example : tests check_c3961b007c34_60 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第六十六条（节选）　夜间作业项目、预计施工时间等应当依法申报，并在施工前向附近居民公告。
义务限定核对·依据或标准
-/
def check_e344322d1fe5_66 : Rule :=
  ⟨"夜间作业项目、预计施工时间等应当", .basis, "依法申报，并在施工前向附近居民公告"⟩
theorem rule_e344322d1fe5_66 (e : Evidence) :
    (review check_e344322d1fe5_66 e = .matched ↔
      e.scope check_e344322d1fe5_66.context = .yes ∧ e.linked = .yes ∧
      e.action check_e344322d1fe5_66.conduct = .yes ∧ e.qualification check_e344322d1fe5_66.aspect check_e344322d1fe5_66.conduct = .yes) ∧
    (review check_e344322d1fe5_66 e = .wrongQualification ↔
      e.scope check_e344322d1fe5_66.context = .yes ∧ e.linked = .yes ∧
      e.action check_e344322d1fe5_66.conduct = .yes ∧ e.qualification check_e344322d1fe5_66.aspect check_e344322d1fe5_66.conduct = .no) :=
  outcomes check_e344322d1fe5_66 e
example : tests check_e344322d1fe5_66 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第三十二条（节选）　县级以上地方人民政府用于社会福利事业的彩票公益金，其50%以上的资金应当用于支持发展养老服务业。
义务限定核对·用途限定
-/
def check_8a406e4094cf_32 : Rule :=
  ⟨"县级以上地方人民政府用于社会福利事业的彩票公益金，其50%以上的资金应当", .purpose, "用于支持发展养老服务业"⟩
theorem rule_8a406e4094cf_32 (e : Evidence) :
    (review check_8a406e4094cf_32 e = .matched ↔
      e.scope check_8a406e4094cf_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_8a406e4094cf_32.conduct = .yes ∧ e.qualification check_8a406e4094cf_32.aspect check_8a406e4094cf_32.conduct = .yes) ∧
    (review check_8a406e4094cf_32 e = .wrongQualification ↔
      e.scope check_8a406e4094cf_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_8a406e4094cf_32.conduct = .yes ∧ e.qualification check_8a406e4094cf_32.aspect check_8a406e4094cf_32.conduct = .no) :=
  outcomes check_8a406e4094cf_32 e
example : tests check_8a406e4094cf_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第八条（节选）　县级以上地方人民政府行业主管部门、工会和中华职业教育社等群团组织、行业组织、企业、事业单位等应当依法履行实施职业教育的义务，参与、支持或者开展职业教育。
义务限定核对·依据或标准
-/
def check_3198c03cb11b_8 : Rule :=
  ⟨"县级以上地方人民政府行业主管部门、工会和中华职业教育社等群团组织、行业组织、企业、事业单位等应当", .basis, "依法履行实施职业教育的义务，参与、支持或者开展职业教育"⟩
theorem rule_3198c03cb11b_8 (e : Evidence) :
    (review check_3198c03cb11b_8 e = .matched ↔
      e.scope check_3198c03cb11b_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_3198c03cb11b_8.conduct = .yes ∧ e.qualification check_3198c03cb11b_8.aspect check_3198c03cb11b_8.conduct = .yes) ∧
    (review check_3198c03cb11b_8 e = .wrongQualification ↔
      e.scope check_3198c03cb11b_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_3198c03cb11b_8.conduct = .yes ∧ e.qualification check_3198c03cb11b_8.aspect check_3198c03cb11b_8.conduct = .no) :=
  outcomes check_3198c03cb11b_8 e
example : tests check_3198c03cb11b_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第二十条（节选）　赤水河流域河道采砂应当依法取得赤水河流域县级以上地方人民政府水行政主管部门的许可。
义务限定核对·依据或标准
-/
def check_f328f43bb027_20 : Rule :=
  ⟨"赤水河流域河道采砂应当", .basis, "依法取得赤水河流域县级以上地方人民政府水行政主管部门的许可"⟩
theorem rule_f328f43bb027_20 (e : Evidence) :
    (review check_f328f43bb027_20 e = .matched ↔
      e.scope check_f328f43bb027_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_f328f43bb027_20.conduct = .yes ∧ e.qualification check_f328f43bb027_20.aspect check_f328f43bb027_20.conduct = .yes) ∧
    (review check_f328f43bb027_20 e = .wrongQualification ↔
      e.scope check_f328f43bb027_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_f328f43bb027_20.conduct = .yes ∧ e.qualification check_f328f43bb027_20.aspect check_f328f43bb027_20.conduct = .no) :=
  outcomes check_f328f43bb027_20 e
example : tests check_f328f43bb027_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第十七条（节选）　省邮政企业对国家给予的邮政普遍服务和特殊服务的补贴应当向少数民族地区和交通不便的边远地区倾斜。
义务限定核对·接收方
-/
def check_128215ca4c03_17 : Rule :=
  ⟨"省邮政企业对国家给予的邮政普遍服务和特殊服务的补贴应当", .recipient, "向少数民族地区和交通不便的边远地区倾斜"⟩
theorem rule_128215ca4c03_17 (e : Evidence) :
    (review check_128215ca4c03_17 e = .matched ↔
      e.scope check_128215ca4c03_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_128215ca4c03_17.conduct = .yes ∧ e.qualification check_128215ca4c03_17.aspect check_128215ca4c03_17.conduct = .yes) ∧
    (review check_128215ca4c03_17 e = .wrongQualification ↔
      e.scope check_128215ca4c03_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_128215ca4c03_17.conduct = .yes ∧ e.qualification check_128215ca4c03_17.aspect check_128215ca4c03_17.conduct = .no) :=
  outcomes check_128215ca4c03_17 e
example : tests check_128215ca4c03_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第五条（节选）　三江新区应当在区域协同、城市转型、产教城融合、开放合作等方面探索改革、先行先试，形成可复制可推广的创新成果。
义务限定核对·时间地点或场合
-/
def check_0f9fd624a703_5 : Rule :=
  ⟨"三江新区应当", .occasion, "在区域协同、城市转型、产教城融合、开放合作等方面探索改革、先行先试，形成可复制可推广的创新成果"⟩
theorem rule_0f9fd624a703_5 (e : Evidence) :
    (review check_0f9fd624a703_5 e = .matched ↔
      e.scope check_0f9fd624a703_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_0f9fd624a703_5.conduct = .yes ∧ e.qualification check_0f9fd624a703_5.aspect check_0f9fd624a703_5.conduct = .yes) ∧
    (review check_0f9fd624a703_5 e = .wrongQualification ↔
      e.scope check_0f9fd624a703_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_0f9fd624a703_5.conduct = .yes ∧ e.qualification check_0f9fd624a703_5.aspect check_0f9fd624a703_5.conduct = .no) :=
  outcomes check_0f9fd624a703_5 e
example : tests check_0f9fd624a703_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
