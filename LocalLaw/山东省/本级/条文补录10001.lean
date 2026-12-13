import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第三条（节选）　自贸试验区应当围绕增强发展创新力、转变经济发展方式、建设海洋强国的战略要求，以制度创新为核心，探索可复制可推广经验，加快推进新旧动能接续转换、海洋经济高质量发展、区域经济合作持续深化，形成新时代改革开放的新高地。
义务限定核对·所涉对象
-/
def check_4568229a5cfb_3 : Rule :=
  ⟨"自贸试验区应当", .target, "围绕增强发展创新力、转变经济发展方式、建设海洋强国的战略要求，以制度创新为核心，探索可复制可推广经验，加快推进新旧动能接续转换、海洋经济高质量发展、区域经济合作持续深化，形成新时代改革开放的新高地"⟩
theorem rule_4568229a5cfb_3 (e : Evidence) :
    (review check_4568229a5cfb_3 e = .matched ↔
      e.scope check_4568229a5cfb_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_4568229a5cfb_3.conduct = .yes ∧ e.qualification check_4568229a5cfb_3.aspect check_4568229a5cfb_3.conduct = .yes) ∧
    (review check_4568229a5cfb_3 e = .wrongQualification ↔
      e.scope check_4568229a5cfb_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_4568229a5cfb_3.conduct = .yes ∧ e.qualification check_4568229a5cfb_3.aspect check_4568229a5cfb_3.conduct = .no) :=
  outcomes check_4568229a5cfb_3 e
example : tests check_4568229a5cfb_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第四十五条（节选）　自贸试验区应当按照国家有关规定创新与日本、韩国地方产业合作模式，推进研发创新、品牌打造、标准制定、产业链拓展等多环节合作，强化优势互补，共同开拓第三方市场，推动区域经济合作持续深化。
义务限定核对·依据或标准
-/
def check_4568229a5cfb_45 : Rule :=
  ⟨"自贸试验区应当", .basis, "按照国家有关规定创新与日本、韩国地方产业合作模式，推进研发创新、品牌打造、标准制定、产业链拓展等多环节合作，强化优势互补，共同开拓第三方市场，推动区域经济合作持续深化"⟩
theorem rule_4568229a5cfb_45 (e : Evidence) :
    (review check_4568229a5cfb_45 e = .matched ↔
      e.scope check_4568229a5cfb_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_4568229a5cfb_45.conduct = .yes ∧ e.qualification check_4568229a5cfb_45.aspect check_4568229a5cfb_45.conduct = .yes) ∧
    (review check_4568229a5cfb_45 e = .wrongQualification ↔
      e.scope check_4568229a5cfb_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_4568229a5cfb_45.conduct = .yes ∧ e.qualification check_4568229a5cfb_45.aspect check_4568229a5cfb_45.conduct = .no) :=
  outcomes check_4568229a5cfb_45 e
example : tests check_4568229a5cfb_45 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第五十五条（节选）　自贸试验区应当通过新闻发布会、信息通报例会或者书面发布等方式，及时发布涉及自贸试验区的有关法律、法规、政策文件以及公共服务、办事指南等信息，并通过多种途径和形式进行宣传解读。
义务限定核对·行为方式
-/
def check_4568229a5cfb_55 : Rule :=
  ⟨"自贸试验区应当", .means, "通过新闻发布会、信息通报例会或者书面发布等方式，及时发布涉及自贸试验区的有关法律、法规、政策文件以及公共服务、办事指南等信息，并通过多种途径和形式进行宣传解读"⟩
theorem rule_4568229a5cfb_55 (e : Evidence) :
    (review check_4568229a5cfb_55 e = .matched ↔
      e.scope check_4568229a5cfb_55.context = .yes ∧ e.linked = .yes ∧
      e.action check_4568229a5cfb_55.conduct = .yes ∧ e.qualification check_4568229a5cfb_55.aspect check_4568229a5cfb_55.conduct = .yes) ∧
    (review check_4568229a5cfb_55 e = .wrongQualification ↔
      e.scope check_4568229a5cfb_55.context = .yes ∧ e.linked = .yes ∧
      e.action check_4568229a5cfb_55.conduct = .yes ∧ e.qualification check_4568229a5cfb_55.aspect check_4568229a5cfb_55.conduct = .no) :=
  outcomes check_4568229a5cfb_55 e
example : tests check_4568229a5cfb_55 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第二十条（节选）　举行立法听证会时，陈述人应当按照听证机构事先确定的发言顺序和发言时间发言。
义务限定核对·依据或标准
-/
def check_a853768c455c_20 : Rule :=
  ⟨"举行立法听证会时，陈述人应当", .basis, "按照听证机构事先确定的发言顺序和发言时间发言"⟩
theorem rule_a853768c455c_20 (e : Evidence) :
    (review check_a853768c455c_20 e = .matched ↔
      e.scope check_a853768c455c_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_a853768c455c_20.conduct = .yes ∧ e.qualification check_a853768c455c_20.aspect check_a853768c455c_20.conduct = .yes) ∧
    (review check_a853768c455c_20 e = .wrongQualification ↔
      e.scope check_a853768c455c_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_a853768c455c_20.conduct = .yes ∧ e.qualification check_a853768c455c_20.aspect check_a853768c455c_20.conduct = .no) :=
  outcomes check_a853768c455c_20 e
example : tests check_a853768c455c_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第二十一条（节选）　陈述人应当围绕听证事项客观陈述事实，如实提供情况和信息。
义务限定核对·所涉对象
-/
def check_a853768c455c_21 : Rule :=
  ⟨"陈述人应当", .target, "围绕听证事项客观陈述事实，如实提供情况和信息"⟩
theorem rule_a853768c455c_21 (e : Evidence) :
    (review check_a853768c455c_21 e = .matched ↔
      e.scope check_a853768c455c_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_a853768c455c_21.conduct = .yes ∧ e.qualification check_a853768c455c_21.aspect check_a853768c455c_21.conduct = .yes) ∧
    (review check_a853768c455c_21 e = .wrongQualification ↔
      e.scope check_a853768c455c_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_a853768c455c_21.conduct = .yes ∧ e.qualification check_a853768c455c_21.aspect check_a853768c455c_21.conduct = .no) :=
  outcomes check_a853768c455c_21 e
example : tests check_a853768c455c_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第十九条（节选）　企业实施技术改造应当运用先进适用技术，加强对生产全过程的改造，注重向研发、设计、营销、服务等领域延伸，向产业链协作的专业化、规模化、集聚化转变，推进新模式、新业态跨界融合发展。
义务限定核对·行为方式
-/
def check_c5d6378a7c8d_19 : Rule :=
  ⟨"企业实施技术改造应当", .means, "运用先进适用技术，加强对生产全过程的改造，注重向研发、设计、营销、服务等领域延伸，向产业链协作的专业化、规模化、集聚化转变，推进新模式、新业态跨界融合发展"⟩
theorem rule_c5d6378a7c8d_19 (e : Evidence) :
    (review check_c5d6378a7c8d_19 e = .matched ↔
      e.scope check_c5d6378a7c8d_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_c5d6378a7c8d_19.conduct = .yes ∧ e.qualification check_c5d6378a7c8d_19.aspect check_c5d6378a7c8d_19.conduct = .yes) ∧
    (review check_c5d6378a7c8d_19 e = .wrongQualification ↔
      e.scope check_c5d6378a7c8d_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_c5d6378a7c8d_19.conduct = .yes ∧ e.qualification check_c5d6378a7c8d_19.aspect check_c5d6378a7c8d_19.conduct = .no) :=
  outcomes check_c5d6378a7c8d_19 e
example : tests check_c5d6378a7c8d_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第三十二条（节选）　推荐代表候选人应当以书面方式提出。
义务限定核对·行为方式
-/
def check_1e09e07284c3_32 : Rule :=
  ⟨"推荐代表候选人应当", .means, "以书面方式提出"⟩
theorem rule_1e09e07284c3_32 (e : Evidence) :
    (review check_1e09e07284c3_32 e = .matched ↔
      e.scope check_1e09e07284c3_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_1e09e07284c3_32.conduct = .yes ∧ e.qualification check_1e09e07284c3_32.aspect check_1e09e07284c3_32.conduct = .yes) ∧
    (review check_1e09e07284c3_32 e = .wrongQualification ↔
      e.scope check_1e09e07284c3_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_1e09e07284c3_32.conduct = .yes ∧ e.qualification check_1e09e07284c3_32.aspect check_1e09e07284c3_32.conduct = .no) :=
  outcomes check_1e09e07284c3_32 e
example : tests check_1e09e07284c3_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第四十一条（节选）　投票站或者选举大会，都必须由选举委员会派员主持。
义务限定核对·实施方
-/
def check_1e09e07284c3_41 : Rule :=
  ⟨"投票站或者选举大会，都必须", .executor, "由选举委员会派员主持"⟩
theorem rule_1e09e07284c3_41 (e : Evidence) :
    (review check_1e09e07284c3_41 e = .matched ↔
      e.scope check_1e09e07284c3_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_1e09e07284c3_41.conduct = .yes ∧ e.qualification check_1e09e07284c3_41.aspect check_1e09e07284c3_41.conduct = .yes) ∧
    (review check_1e09e07284c3_41 e = .wrongQualification ↔
      e.scope check_1e09e07284c3_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_1e09e07284c3_41.conduct = .yes ∧ e.qualification check_1e09e07284c3_41.aspect check_1e09e07284c3_41.conduct = .no) :=
  outcomes check_1e09e07284c3_41 e
example : tests check_1e09e07284c3_41 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第六条（节选）　口岸开放应当按照国家和省制定的口岸开放规划与计划有步骤地进行。
义务限定核对·依据或标准
-/
def check_f9bad2dc8c42_6 : Rule :=
  ⟨"口岸开放应当", .basis, "按照国家和省制定的口岸开放规划与计划有步骤地进行"⟩
theorem rule_f9bad2dc8c42_6 (e : Evidence) :
    (review check_f9bad2dc8c42_6 e = .matched ↔
      e.scope check_f9bad2dc8c42_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9bad2dc8c42_6.conduct = .yes ∧ e.qualification check_f9bad2dc8c42_6.aspect check_f9bad2dc8c42_6.conduct = .yes) ∧
    (review check_f9bad2dc8c42_6 e = .wrongQualification ↔
      e.scope check_f9bad2dc8c42_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9bad2dc8c42_6.conduct = .yes ∧ e.qualification check_f9bad2dc8c42_6.aspect check_f9bad2dc8c42_6.conduct = .no) :=
  outcomes check_f9bad2dc8c42_6 e
example : tests check_f9bad2dc8c42_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第十三条（节选）　国有林场应当在保护好现有森林资源的基础上，大力造林、育林，培育后备资源，改善生态环境。
义务限定核对·时间地点或场合
-/
def check_da28f18c756f_13 : Rule :=
  ⟨"国有林场应当", .occasion, "在保护好现有森林资源的基础上，大力造林、育林，培育后备资源，改善生态环境"⟩
theorem rule_da28f18c756f_13 (e : Evidence) :
    (review check_da28f18c756f_13 e = .matched ↔
      e.scope check_da28f18c756f_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_da28f18c756f_13.conduct = .yes ∧ e.qualification check_da28f18c756f_13.aspect check_da28f18c756f_13.conduct = .yes) ∧
    (review check_da28f18c756f_13 e = .wrongQualification ↔
      e.scope check_da28f18c756f_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_da28f18c756f_13.conduct = .yes ∧ e.qualification check_da28f18c756f_13.aspect check_da28f18c756f_13.conduct = .no) :=
  outcomes check_da28f18c756f_13 e
example : tests check_da28f18c756f_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第十三条（节选）　妇女联合会应当践行全过程人民民主，畅通妇女诉求表达渠道，倾听妇女意见建议。
义务限定核对·原则要求
-/
def check_4a21d4f72ac0_13 : Rule :=
  ⟨"妇女联合会应当", .principle, "践行全过程人民民主，畅通妇女诉求表达渠道，倾听妇女意见建议"⟩
theorem rule_4a21d4f72ac0_13 (e : Evidence) :
    (review check_4a21d4f72ac0_13 e = .matched ↔
      e.scope check_4a21d4f72ac0_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_4a21d4f72ac0_13.conduct = .yes ∧ e.qualification check_4a21d4f72ac0_13.aspect check_4a21d4f72ac0_13.conduct = .yes) ∧
    (review check_4a21d4f72ac0_13 e = .wrongQualification ↔
      e.scope check_4a21d4f72ac0_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_4a21d4f72ac0_13.conduct = .yes ∧ e.qualification check_4a21d4f72ac0_13.aspect check_4a21d4f72ac0_13.conduct = .no) :=
  outcomes check_4a21d4f72ac0_13 e
example : tests check_4a21d4f72ac0_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第三十一条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当在三个月内向代表和转交机关反馈。
义务限定核对·时间地点或场合
-/
def check_23bea56af515_31 : Rule :=
  ⟨"有关机关、组织对报告中提出的意见和建议的研究处理情况应当", .occasion, "在三个月内向代表和转交机关反馈"⟩
theorem rule_23bea56af515_31 (e : Evidence) :
    (review check_23bea56af515_31 e = .matched ↔
      e.scope check_23bea56af515_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_23bea56af515_31.conduct = .yes ∧ e.qualification check_23bea56af515_31.aspect check_23bea56af515_31.conduct = .yes) ∧
    (review check_23bea56af515_31 e = .wrongQualification ↔
      e.scope check_23bea56af515_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_23bea56af515_31.conduct = .yes ∧ e.qualification check_23bea56af515_31.aspect check_23bea56af515_31.conduct = .no) :=
  outcomes check_23bea56af515_31 e
example : tests check_23bea56af515_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第五十条（节选）　公共汽车应当在公交专用车道内按照顺序行驶。
义务限定核对·时间地点或场合
-/
def check_f8d99323e4e3_50 : Rule :=
  ⟨"公共汽车应当", .occasion, "在公交专用车道内按照顺序行驶"⟩
theorem rule_f8d99323e4e3_50 (e : Evidence) :
    (review check_f8d99323e4e3_50 e = .matched ↔
      e.scope check_f8d99323e4e3_50.context = .yes ∧ e.linked = .yes ∧
      e.action check_f8d99323e4e3_50.conduct = .yes ∧ e.qualification check_f8d99323e4e3_50.aspect check_f8d99323e4e3_50.conduct = .yes) ∧
    (review check_f8d99323e4e3_50 e = .wrongQualification ↔
      e.scope check_f8d99323e4e3_50.context = .yes ∧ e.linked = .yes ∧
      e.action check_f8d99323e4e3_50.conduct = .yes ∧ e.qualification check_f8d99323e4e3_50.aspect check_f8d99323e4e3_50.conduct = .no) :=
  outcomes check_f8d99323e4e3_50 e
example : tests check_f8d99323e4e3_50 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第三十八条（节选）　经济责任审计结果应当作为考核、任免、奖惩被审计对象的依据。
义务限定核对·用途限定
-/
def check_a35c85e95ada_38 : Rule :=
  ⟨"经济责任审计结果应当", .purpose, "作为考核、任免、奖惩被审计对象的依据"⟩
theorem rule_a35c85e95ada_38 (e : Evidence) :
    (review check_a35c85e95ada_38 e = .matched ↔
      e.scope check_a35c85e95ada_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_a35c85e95ada_38.conduct = .yes ∧ e.qualification check_a35c85e95ada_38.aspect check_a35c85e95ada_38.conduct = .yes) ∧
    (review check_a35c85e95ada_38 e = .wrongQualification ↔
      e.scope check_a35c85e95ada_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_a35c85e95ada_38.conduct = .yes ∧ e.qualification check_a35c85e95ada_38.aspect check_a35c85e95ada_38.conduct = .no) :=
  outcomes check_a35c85e95ada_38 e
example : tests check_a35c85e95ada_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第三十九条（节选）　绩效审计结果应当作为本级人民政府及有关部门、单位改进决策和管理的参考依据。
义务限定核对·用途限定
-/
def check_a35c85e95ada_39 : Rule :=
  ⟨"绩效审计结果应当", .purpose, "作为本级人民政府及有关部门、单位改进决策和管理的参考依据"⟩
theorem rule_a35c85e95ada_39 (e : Evidence) :
    (review check_a35c85e95ada_39 e = .matched ↔
      e.scope check_a35c85e95ada_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_a35c85e95ada_39.conduct = .yes ∧ e.qualification check_a35c85e95ada_39.aspect check_a35c85e95ada_39.conduct = .yes) ∧
    (review check_a35c85e95ada_39 e = .wrongQualification ↔
      e.scope check_a35c85e95ada_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_a35c85e95ada_39.conduct = .yes ∧ e.qualification check_a35c85e95ada_39.aspect check_a35c85e95ada_39.conduct = .no) :=
  outcomes check_a35c85e95ada_39 e
example : tests check_a35c85e95ada_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第十七条（节选）　督导结论应当作为有关部门对被督导单位及其主要负责人政绩考核、奖惩任免的重要依据。
义务限定核对·用途限定
-/
def check_f565d27448f3_17 : Rule :=
  ⟨"督导结论应当", .purpose, "作为有关部门对被督导单位及其主要负责人政绩考核、奖惩任免的重要依据"⟩
theorem rule_f565d27448f3_17 (e : Evidence) :
    (review check_f565d27448f3_17 e = .matched ↔
      e.scope check_f565d27448f3_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_f565d27448f3_17.conduct = .yes ∧ e.qualification check_f565d27448f3_17.aspect check_f565d27448f3_17.conduct = .yes) ∧
    (review check_f565d27448f3_17 e = .wrongQualification ↔
      e.scope check_f565d27448f3_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_f565d27448f3_17.conduct = .yes ∧ e.qualification check_f565d27448f3_17.aspect check_f565d27448f3_17.conduct = .no) :=
  outcomes check_f565d27448f3_17 e
example : tests check_f565d27448f3_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第二十八条（节选）　婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作，维护未成年人合法权益。
义务限定核对·依据或标准
-/
def check_bb709dcc5de3_28 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当", .basis, "参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作，维护未成年人合法权益"⟩
theorem rule_bb709dcc5de3_28 (e : Evidence) :
    (review check_bb709dcc5de3_28 e = .matched ↔
      e.scope check_bb709dcc5de3_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_bb709dcc5de3_28.conduct = .yes ∧ e.qualification check_bb709dcc5de3_28.aspect check_bb709dcc5de3_28.conduct = .yes) ∧
    (review check_bb709dcc5de3_28 e = .wrongQualification ↔
      e.scope check_bb709dcc5de3_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_bb709dcc5de3_28.conduct = .yes ∧ e.qualification check_bb709dcc5de3_28.aspect check_bb709dcc5de3_28.conduct = .no) :=
  outcomes check_bb709dcc5de3_28 e
example : tests check_bb709dcc5de3_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第二十条（节选）　地方标准、团体标准和企业标准应当按照国务院标准化行政主管部门公布的编号规则进行标准编号。
义务限定核对·依据或标准
-/
def check_9a2c971c9263_20 : Rule :=
  ⟨"地方标准、团体标准和企业标准应当", .basis, "按照国务院标准化行政主管部门公布的编号规则进行标准编号"⟩
theorem rule_9a2c971c9263_20 (e : Evidence) :
    (review check_9a2c971c9263_20 e = .matched ↔
      e.scope check_9a2c971c9263_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a2c971c9263_20.conduct = .yes ∧ e.qualification check_9a2c971c9263_20.aspect check_9a2c971c9263_20.conduct = .yes) ∧
    (review check_9a2c971c9263_20 e = .wrongQualification ↔
      e.scope check_9a2c971c9263_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a2c971c9263_20.conduct = .yes ∧ e.qualification check_9a2c971c9263_20.aspect check_9a2c971c9263_20.conduct = .no) :=
  outcomes check_9a2c971c9263_20 e
example : tests check_9a2c971c9263_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第二十五条（节选）　海域使用权除依法申请取得外，有条件的应当通过招标或者拍卖的方式确定海域使用权人。
义务限定核对·行为方式
-/
def check_26f07fd0c6c7_25 : Rule :=
  ⟨"海域使用权除依法申请取得外，有条件的应当", .means, "通过招标或者拍卖的方式确定海域使用权人"⟩
theorem rule_26f07fd0c6c7_25 (e : Evidence) :
    (review check_26f07fd0c6c7_25 e = .matched ↔
      e.scope check_26f07fd0c6c7_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_26f07fd0c6c7_25.conduct = .yes ∧ e.qualification check_26f07fd0c6c7_25.aspect check_26f07fd0c6c7_25.conduct = .yes) ∧
    (review check_26f07fd0c6c7_25 e = .wrongQualification ↔
      e.scope check_26f07fd0c6c7_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_26f07fd0c6c7_25.conduct = .yes ∧ e.qualification check_26f07fd0c6c7_25.aspect check_26f07fd0c6c7_25.conduct = .no) :=
  outcomes check_26f07fd0c6c7_25 e
example : tests check_26f07fd0c6c7_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第三十八条（节选）　被中断供电的用户消除对电网安全和电能供应的影响，且具备安全用电条件的，供电企业应当在二十四小时内恢复供电。
义务限定核对·时间地点或场合
-/
def check_eb386d22c9e8_38 : Rule :=
  ⟨"被中断供电的用户消除对电网安全和电能供应的影响，且具备安全用电条件的，供电企业应当", .occasion, "在二十四小时内恢复供电"⟩
theorem rule_eb386d22c9e8_38 (e : Evidence) :
    (review check_eb386d22c9e8_38 e = .matched ↔
      e.scope check_eb386d22c9e8_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_eb386d22c9e8_38.conduct = .yes ∧ e.qualification check_eb386d22c9e8_38.aspect check_eb386d22c9e8_38.conduct = .yes) ∧
    (review check_eb386d22c9e8_38 e = .wrongQualification ↔
      e.scope check_eb386d22c9e8_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_eb386d22c9e8_38.conduct = .yes ∧ e.qualification check_eb386d22c9e8_38.aspect check_eb386d22c9e8_38.conduct = .no) :=
  outcomes check_eb386d22c9e8_38 e
example : tests check_eb386d22c9e8_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第三十五条（节选）　高等学校、公务员培训机构和国有企业社会科学界联合会应当按照社会科学普及规划，组建专职或者兼职的社会科学普及队伍。
义务限定核对·依据或标准
-/
def check_43925676c8d7_35 : Rule :=
  ⟨"高等学校、公务员培训机构和国有企业社会科学界联合会应当", .basis, "按照社会科学普及规划，组建专职或者兼职的社会科学普及队伍"⟩
theorem rule_43925676c8d7_35 (e : Evidence) :
    (review check_43925676c8d7_35 e = .matched ↔
      e.scope check_43925676c8d7_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_43925676c8d7_35.conduct = .yes ∧ e.qualification check_43925676c8d7_35.aspect check_43925676c8d7_35.conduct = .yes) ∧
    (review check_43925676c8d7_35 e = .wrongQualification ↔
      e.scope check_43925676c8d7_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_43925676c8d7_35.conduct = .yes ∧ e.qualification check_43925676c8d7_35.aspect check_43925676c8d7_35.conduct = .no) :=
  outcomes check_43925676c8d7_35 e
example : tests check_43925676c8d7_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第二十二条（节选）　社区矫正机构、受委托的司法所应当根据社区矫正对象的实际情况，结合其日常表现，采取集中教育、个别谈话、公益活动、线上学习等多种方式对社区矫正对象实施教育矫正。
义务限定核对·依据或标准
-/
def check_510e976a94a3_22 : Rule :=
  ⟨"社区矫正机构、受委托的司法所应当", .basis, "根据社区矫正对象的实际情况，结合其日常表现，采取集中教育、个别谈话、公益活动、线上学习等多种方式对社区矫正对象实施教育矫正"⟩
theorem rule_510e976a94a3_22 (e : Evidence) :
    (review check_510e976a94a3_22 e = .matched ↔
      e.scope check_510e976a94a3_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_510e976a94a3_22.conduct = .yes ∧ e.qualification check_510e976a94a3_22.aspect check_510e976a94a3_22.conduct = .yes) ∧
    (review check_510e976a94a3_22 e = .wrongQualification ↔
      e.scope check_510e976a94a3_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_510e976a94a3_22.conduct = .yes ∧ e.qualification check_510e976a94a3_22.aspect check_510e976a94a3_22.conduct = .no) :=
  outcomes check_510e976a94a3_22 e
example : tests check_510e976a94a3_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第二十五条（节选）　生态环境影响报告书结论以及审查意见应当作为审批规划草案的重要依据。
义务限定核对·用途限定
-/
def check_93c4d81f64b3_25 : Rule :=
  ⟨"生态环境影响报告书结论以及审查意见应当", .purpose, "作为审批规划草案的重要依据"⟩
theorem rule_93c4d81f64b3_25 (e : Evidence) :
    (review check_93c4d81f64b3_25 e = .matched ↔
      e.scope check_93c4d81f64b3_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_93c4d81f64b3_25.conduct = .yes ∧ e.qualification check_93c4d81f64b3_25.aspect check_93c4d81f64b3_25.conduct = .yes) ∧
    (review check_93c4d81f64b3_25 e = .wrongQualification ↔
      e.scope check_93c4d81f64b3_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_93c4d81f64b3_25.conduct = .yes ∧ e.qualification check_93c4d81f64b3_25.aspect check_93c4d81f64b3_25.conduct = .no) :=
  outcomes check_93c4d81f64b3_25 e
example : tests check_93c4d81f64b3_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第十三条（节选）　食品小作坊、小餐饮和食品摊点应当在生产经营场所显著位置张贴或者悬挂登记、备案凭证和从业人员健康证明，公示食品添加剂使用情况和食品安全承诺等信息。
义务限定核对·时间地点或场合
-/
def check_9ca261700e48_13 : Rule :=
  ⟨"食品小作坊、小餐饮和食品摊点应当", .occasion, "在生产经营场所显著位置张贴或者悬挂登记、备案凭证和从业人员健康证明，公示食品添加剂使用情况和食品安全承诺等信息"⟩
theorem rule_9ca261700e48_13 (e : Evidence) :
    (review check_9ca261700e48_13 e = .matched ↔
      e.scope check_9ca261700e48_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_9ca261700e48_13.conduct = .yes ∧ e.qualification check_9ca261700e48_13.aspect check_9ca261700e48_13.conduct = .yes) ∧
    (review check_9ca261700e48_13 e = .wrongQualification ↔
      e.scope check_9ca261700e48_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_9ca261700e48_13.conduct = .yes ∧ e.qualification check_9ca261700e48_13.aspect check_9ca261700e48_13.conduct = .no) :=
  outcomes check_9ca261700e48_13 e
example : tests check_9ca261700e48_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第二十三条（节选）　高新区选址应当符合城市总体规划和产业布局规划。
义务限定核对·依据或标准
-/
def check_320154dd1bad_23 : Rule :=
  ⟨"高新区选址应当", .basis, "符合城市总体规划和产业布局规划"⟩
theorem rule_320154dd1bad_23 (e : Evidence) :
    (review check_320154dd1bad_23 e = .matched ↔
      e.scope check_320154dd1bad_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_320154dd1bad_23.conduct = .yes ∧ e.qualification check_320154dd1bad_23.aspect check_320154dd1bad_23.conduct = .yes) ∧
    (review check_320154dd1bad_23 e = .wrongQualification ↔
      e.scope check_320154dd1bad_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_320154dd1bad_23.conduct = .yes ∧ e.qualification check_320154dd1bad_23.aspect check_320154dd1bad_23.conduct = .no) :=
  outcomes check_320154dd1bad_23 e
example : tests check_320154dd1bad_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第十二条（节选）　黄河三角洲水资源保护与利用应当坚持节水优先、统筹兼顾、集约使用、精打细算，优先满足城乡居民生活用水，保障基本生态用水，统筹生产用水，推动用水方式由粗放低效向节约集约转变。
义务限定核对·原则要求
-/
def check_f5922f2417db_12 : Rule :=
  ⟨"黄河三角洲水资源保护与利用应当", .principle, "坚持节水优先、统筹兼顾、集约使用、精打细算，优先满足城乡居民生活用水，保障基本生态用水，统筹生产用水，推动用水方式由粗放低效向节约集约转变"⟩
theorem rule_f5922f2417db_12 (e : Evidence) :
    (review check_f5922f2417db_12 e = .matched ↔
      e.scope check_f5922f2417db_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_f5922f2417db_12.conduct = .yes ∧ e.qualification check_f5922f2417db_12.aspect check_f5922f2417db_12.conduct = .yes) ∧
    (review check_f5922f2417db_12 e = .wrongQualification ↔
      e.scope check_f5922f2417db_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_f5922f2417db_12.conduct = .yes ∧ e.qualification check_f5922f2417db_12.aspect check_f5922f2417db_12.conduct = .no) :=
  outcomes check_f5922f2417db_12 e
example : tests check_f5922f2417db_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第六十九条（节选）　黄河文化保护传承弘扬应当坚持保护优先、活化传承、社会参与、协同推进的原则，弘扬文化传统，延续历史文脉，推动黄河文化创造性转化、创新性发展。
义务限定核对·原则要求
-/
def check_74cfe4940d55_69 : Rule :=
  ⟨"黄河文化保护传承弘扬应当", .principle, "坚持保护优先、活化传承、社会参与、协同推进的原则，弘扬文化传统，延续历史文脉，推动黄河文化创造性转化、创新性发展"⟩
theorem rule_74cfe4940d55_69 (e : Evidence) :
    (review check_74cfe4940d55_69 e = .matched ↔
      e.scope check_74cfe4940d55_69.context = .yes ∧ e.linked = .yes ∧
      e.action check_74cfe4940d55_69.conduct = .yes ∧ e.qualification check_74cfe4940d55_69.aspect check_74cfe4940d55_69.conduct = .yes) ∧
    (review check_74cfe4940d55_69 e = .wrongQualification ↔
      e.scope check_74cfe4940d55_69.context = .yes ∧ e.linked = .yes ∧
      e.action check_74cfe4940d55_69.conduct = .yes ∧ e.qualification check_74cfe4940d55_69.aspect check_74cfe4940d55_69.conduct = .no) :=
  outcomes check_74cfe4940d55_69 e
example : tests check_74cfe4940d55_69 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
