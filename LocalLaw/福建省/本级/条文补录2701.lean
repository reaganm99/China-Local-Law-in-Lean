import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第五条（节选）　片区应当根据发展定位和目标，优势互补，
遵照依据核对
-/
def check_8238a70eabf2_5 : Rule := ⟨"片区", .source, "根据", "发展定位和目标", "优势互补"⟩
theorem rule_8238a70eabf2_5 (e : Evidence) :
    review check_8238a70eabf2_5 e = .met ↔ fulfilled check_8238a70eabf2_5 e :=
  met_iff check_8238a70eabf2_5 e
example : tests check_8238a70eabf2_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第四条（节选）　实验区应当按照先行先试、改革创新、统筹协调、分步推进的原则，立足全方位开放，
遵照依据核对
-/
def check_f566009be44a_4 : Rule := ⟨"实验区", .source, "按照", "先行先试、改革创新、统筹协调、分步推进的原则", "立足全方位开放"⟩
theorem rule_f566009be44a_4 (e : Evidence) :
    review check_f566009be44a_4 e = .met ↔ fulfilled check_f566009be44a_4 e :=
  met_iff check_f566009be44a_4 e
example : tests check_f566009be44a_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第十七条（节选）　重点区域应当依据修建性详细规划进行土地开发。
遵照依据核对
-/
def check_f566009be44a_17 : Rule := ⟨"重点区域", .source, "依据", "修建性详细规划", "进行土地开发"⟩
theorem rule_f566009be44a_17 (e : Evidence) :
    review check_f566009be44a_17 e = .met ↔ fulfilled check_f566009be44a_17 e :=
  met_iff check_f566009be44a_17 e
example : tests check_f566009be44a_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第十九条（节选）　市、县（市、区）人民政府应当通过用地保障、财政补贴、税费减免等方式，鼓励和支持企业事业单位、社会组织和个人出资建设居家养老服务设施。
明示途径核对
-/
def check_d74f3835b931_19 : Rule := ⟨"市、县（市、区）人民政府", .means, "通过", "用地保障、财政补贴、税费减免等方式", "鼓励和支持企业事业单位、社会组织和个人出资建设居家养老服务设施"⟩
theorem rule_d74f3835b931_19 (e : Evidence) :
    review check_d74f3835b931_19 e = .met ↔ fulfilled check_d74f3835b931_19 e :=
  met_iff check_d74f3835b931_19 e
example : tests check_d74f3835b931_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第六条（节选）　乡村振兴规划的编制，应当与国民经济和社会发展规划、国土空间规划相衔接，
衔接关系核对
-/
def check_08a28d5b3716_6 : Rule := ⟨"乡村振兴规划的编制，", .relation, "与", "国民经济和社会发展规划、国土空间规划", "相衔接"⟩
theorem rule_08a28d5b3716_6 (e : Evidence) :
    review check_08a28d5b3716_6 e = .met ↔ fulfilled check_08a28d5b3716_6 e :=
  met_iff check_08a28d5b3716_6 e
example : tests check_08a28d5b3716_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第二十八条（节选）　监理单位应当按照法律、法规以及工程建设技术标准、监理规范、设计文件和工程施工合同、监理合同等有关规定，公正、科学、独立、诚信地开展监理工作。
遵照依据核对
-/
def check_88fe87251209_28 : Rule := ⟨"监理单位", .source, "按照", "法律、法规以及工程建设技术标准、监理规范、设计文件和工程施工合同、监理合同等有关规定", "公正、科学、独立、诚信地开展监理工作"⟩
theorem rule_88fe87251209_28 (e : Evidence) :
    review check_88fe87251209_28 e = .met ↔ fulfilled check_88fe87251209_28 e :=
  met_iff check_88fe87251209_28 e
example : tests check_88fe87251209_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第二十四条（节选）　行业协会、商会应当依照法律、法规和章程，加强行业自律，
遵照依据核对
-/
def check_4cd3ec951b68_24 : Rule := ⟨"行业协会、商会", .source, "依照", "法律、法规和章程", "加强行业自律"⟩
theorem rule_4cd3ec951b68_24 (e : Evidence) :
    review check_4cd3ec951b68_24 e = .met ↔ fulfilled check_4cd3ec951b68_24 e :=
  met_iff check_4cd3ec951b68_24 e
example : tests check_4cd3ec951b68_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第二十三条（节选）　支持中小企业运用融资租赁方式实施技术改造和设备更新，县级以上地方人民政府应当按照融资租赁机构对中小企业融资额的一定比例，给予融资租赁机构政策性风险补助。
遵照依据核对
-/
def check_26a4d8af53d9_23 : Rule := ⟨"支持中小企业运用融资租赁方式实施技术改造和设备更新，县级以上地方人民政府", .source, "按照", "融资租赁机构对中小企业融资额的一定比例", "给予融资租赁机构政策性风险补助"⟩
theorem rule_26a4d8af53d9_23 (e : Evidence) :
    review check_26a4d8af53d9_23 e = .met ↔ fulfilled check_26a4d8af53d9_23 e :=
  met_iff check_26a4d8af53d9_23 e
example : tests check_26a4d8af53d9_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第二十六条（节选）　县级以上地方人民政府及省级以上开发区应当根据本地经济发展需要建设企业公共技术服务平台，
遵照依据核对
-/
def check_26a4d8af53d9_26 : Rule := ⟨"县级以上地方人民政府及省级以上开发区", .source, "根据", "本地经济发展需要", "建设企业公共技术服务平台"⟩
theorem rule_26a4d8af53d9_26 (e : Evidence) :
    review check_26a4d8af53d9_26 e = .met ↔ fulfilled check_26a4d8af53d9_26 e :=
  met_iff check_26a4d8af53d9_26 e
example : tests check_26a4d8af53d9_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第六条（节选）　现代物流业发展规划应当与土地利用总体规划、城乡规划、交通运输规划、港口规划以及法律法规规定的其他有关规划相衔接。
衔接关系核对
-/
def check_63bd457f2811_6 : Rule := ⟨"现代物流业发展规划", .relation, "与", "土地利用总体规划、城乡规划、交通运输规划、港口规划以及法律法规规定的其他有关规划", "相衔接"⟩
theorem rule_63bd457f2811_6 (e : Evidence) :
    review check_63bd457f2811_6 e = .met ↔ fulfilled check_63bd457f2811_6 e :=
  met_iff check_63bd457f2811_6 e
example : tests check_63bd457f2811_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第十五条（节选）　体育社会组织应当依据章程提供健身指导，
遵照依据核对
-/
def check_5c63d7728e3c_15 : Rule := ⟨"体育社会组织", .source, "依据", "章程", "提供健身指导"⟩
theorem rule_5c63d7728e3c_15 (e : Evidence) :
    review check_5c63d7728e3c_15 e = .met ↔ fulfilled check_5c63d7728e3c_15 e :=
  met_iff check_5c63d7728e3c_15 e
example : tests check_5c63d7728e3c_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第十四条（节选）　支援农村生产支出、农业综合开发、各项农业事业费和支农周转金，应当按国家规定的用途使用。
遵照依据核对
-/
def check_f9c95c2d7e41_14 : Rule := ⟨"支援农村生产支出、农业综合开发、各项农业事业费和支农周转金，", .source, "按", "国家规定的用途", "使用"⟩
theorem rule_f9c95c2d7e41_14 (e : Evidence) :
    review check_f9c95c2d7e41_14 e = .met ↔ fulfilled check_f9c95c2d7e41_14 e :=
  met_iff check_f9c95c2d7e41_14 e
example : tests check_f9c95c2d7e41_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第十一条（节选）　农业机械新技术和新机具的推广，应当按照试验、示范、推广的程序进行。
遵照依据核对
-/
def check_258f51bbffcd_11 : Rule := ⟨"农业机械新技术和新机具的推广，", .source, "按照", "试验、示范、推广的程序", "进行"⟩
theorem rule_258f51bbffcd_11 (e : Evidence) :
    review check_258f51bbffcd_11 e = .met ↔ fulfilled check_258f51bbffcd_11 e :=
  met_iff check_258f51bbffcd_11 e
example : tests check_258f51bbffcd_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第四十五条（节选）　历史建筑的合理利用应当与其历史价值、内部结构相适应，
适应关系核对
-/
def check_87beb5c038b7_45 : Rule := ⟨"历史建筑的合理利用", .relation, "与", "其历史价值、内部结构", "相适应"⟩
theorem rule_87beb5c038b7_45 (e : Evidence) :
    review check_87beb5c038b7_45 e = .met ↔ fulfilled check_87beb5c038b7_45 e :=
  met_iff check_87beb5c038b7_45 e
example : tests check_87beb5c038b7_45 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第十一条（节选）　固体废物贮存、利用、处置场所的管理单位应当按照国家有关规定和技术规范，对污染物排放情况及周边环境质量进行监测，
遵照依据核对
-/
def check_6ab292aad60d_11 : Rule := ⟨"固体废物贮存、利用、处置场所的管理单位", .source, "按照", "国家有关规定和技术规范", "对污染物排放情况及周边环境质量进行监测"⟩
theorem rule_6ab292aad60d_11 (e : Evidence) :
    review check_6ab292aad60d_11 e = .met ↔ fulfilled check_6ab292aad60d_11 e :=
  met_iff check_6ab292aad60d_11 e
example : tests check_6ab292aad60d_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第十三条（节选）　开展国防教育，应当按照全民国防教育大纲的要求，针对不同对象，
遵照依据核对
-/
def check_05f9d2d1a38a_13 : Rule := ⟨"开展国防教育，", .source, "按照", "全民国防教育大纲的要求", "针对不同对象"⟩
theorem rule_05f9d2d1a38a_13 (e : Evidence) :
    review check_05f9d2d1a38a_13 e = .met ↔ fulfilled check_05f9d2d1a38a_13 e :=
  met_iff check_05f9d2d1a38a_13 e
example : tests check_05f9d2d1a38a_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第十四条（节选）　开展国防教育活动应当结合实际，有针对性地设置古田会议精神、船政文化等具有本省特色的国防教育内容。
结合情形核对
-/
def check_05f9d2d1a38a_14 : Rule := ⟨"开展国防教育活动", .circumstance, "结合", "实际", "有针对性地设置古田会议精神、船政文化等具有本省特色的国防教育内容"⟩
theorem rule_05f9d2d1a38a_14 (e : Evidence) :
    review check_05f9d2d1a38a_14 e = .met ↔ fulfilled check_05f9d2d1a38a_14 e :=
  met_iff check_05f9d2d1a38a_14 e
example : tests check_05f9d2d1a38a_14 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第二十八条（节选）　高等学校应当根据国家国防教育课程教学任务，配备相应数量的专职国防教育教师；
遵照依据核对
-/
def check_05f9d2d1a38a_28 : Rule := ⟨"高等学校", .source, "根据", "国家国防教育课程教学任务", "配备相应数量的专职国防教育教师"⟩
theorem rule_05f9d2d1a38a_28 (e : Evidence) :
    review check_05f9d2d1a38a_28 e = .met ↔ fulfilled check_05f9d2d1a38a_28 e :=
  met_iff check_05f9d2d1a38a_28 e
example : tests check_05f9d2d1a38a_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第四十四条（节选）　县（市、区）、乡（镇）人民政府、街道办事处应当采取措施落实宅基地退出机制。
明示途径核对
-/
def check_a6764ba02342_44 : Rule := ⟨"县（市、区）、乡（镇）人民政府、街道办事处", .means, "采取", "措施", "落实宅基地退出机制"⟩
theorem rule_a6764ba02342_44 (e : Evidence) :
    review check_a6764ba02342_44 e = .met ↔ fulfilled check_a6764ba02342_44 e :=
  met_iff check_a6764ba02342_44 e
example : tests check_a6764ba02342_44 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第十五条（节选）　新建、改建、扩建建设项目，应当按照国家和本省的标准与规划条件，配套建设生活垃圾分类收集、转运设施，
遵照依据核对
-/
def check_d29a035b8004_15 : Rule := ⟨"新建、改建、扩建建设项目，", .source, "按照", "国家和本省的标准与规划条件", "配套建设生活垃圾分类收集、转运设施"⟩
theorem rule_d29a035b8004_15 (e : Evidence) :
    review check_d29a035b8004_15 e = .met ↔ fulfilled check_d29a035b8004_15 e :=
  met_iff check_d29a035b8004_15 e
example : tests check_d29a035b8004_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第三十四条（节选）　企业事业单位和其他生产经营者应当按照国家和本省规定，限期淘汰严重污染大气环境的工艺、设备和产品。
遵照依据核对
-/
def check_451fcd34a361_34 : Rule := ⟨"企业事业单位和其他生产经营者", .source, "按照", "国家和本省规定", "限期淘汰严重污染大气环境的工艺、设备和产品"⟩
theorem rule_451fcd34a361_34 (e : Evidence) :
    review check_451fcd34a361_34 e = .met ↔ fulfilled check_451fcd34a361_34 e :=
  met_iff check_451fcd34a361_34 e
example : tests check_451fcd34a361_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第十四条（节选）　生产经营单位应当按照国家有关规定，足额提取和使用安全生产费用，
遵照依据核对
-/
def check_9fd29a9da5cc_14 : Rule := ⟨"生产经营单位", .source, "按照", "国家有关规定", "足额提取和使用安全生产费用"⟩
theorem rule_9fd29a9da5cc_14 (e : Evidence) :
    review check_9fd29a9da5cc_14 e = .met ↔ fulfilled check_9fd29a9da5cc_14 e :=
  met_iff check_9fd29a9da5cc_14 e
example : tests check_9fd29a9da5cc_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第十四条（节选）　各级教师培训机构应当根据教师教育教学工作的岗位特点安排教学活动。
遵照依据核对
-/
def check_cff8c7c62e58_14 : Rule := ⟨"各级教师培训机构", .source, "根据", "教师教育教学工作的岗位特点", "安排教学活动"⟩
theorem rule_cff8c7c62e58_14 (e : Evidence) :
    review check_cff8c7c62e58_14 e = .met ↔ fulfilled check_cff8c7c62e58_14 e :=
  met_iff check_cff8c7c62e58_14 e
example : tests check_cff8c7c62e58_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第二十条（节选）　国家建设需要征用、拆建城镇、乡村少数民族私有房屋和集体所有房屋，拆迁部门应当按有关规定，先安置后拆迁。
遵照依据核对
-/
def check_1c6b2fd5b196_20 : Rule := ⟨"国家建设需要征用、拆建城镇、乡村少数民族私有房屋和集体所有房屋，拆迁部门", .source, "按", "有关规定", "先安置后拆迁"⟩
theorem rule_1c6b2fd5b196_20 (e : Evidence) :
    review check_1c6b2fd5b196_20 e = .met ↔ fulfilled check_1c6b2fd5b196_20 e :=
  met_iff check_1c6b2fd5b196_20 e
example : tests check_1c6b2fd5b196_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第九条（节选）　村镇规划应当与国土规划、区域规划、江河流域规划、城市规划、土地利用总体规划相协调。
协调关系核对
-/
def check_75a7ddc08d4e_9 : Rule := ⟨"村镇规划", .relation, "与", "国土规划、区域规划、江河流域规划、城市规划、土地利用总体规划", "相协调"⟩
theorem rule_75a7ddc08d4e_9 (e : Evidence) :
    review check_75a7ddc08d4e_9 e = .met ↔ fulfilled check_75a7ddc08d4e_9 e :=
  met_iff check_75a7ddc08d4e_9 e
example : tests check_75a7ddc08d4e_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第二十四条（节选）　武夷山世界遗产所在地的县级以上地方人民政府及其有关行政管理部门，应当采取措施，继承、保护和弘扬武夷山历史传统和文化精华，
明示途径核对
-/
def check_0bc4ca759e9e_24 : Rule := ⟨"武夷山世界遗产所在地的县级以上地方人民政府及其有关行政管理部门，", .means, "采取", "措施", "继承、保护和弘扬武夷山历史传统和文化精华"⟩
theorem rule_0bc4ca759e9e_24 (e : Evidence) :
    review check_0bc4ca759e9e_24 e = .met ↔ fulfilled check_0bc4ca759e9e_24 e :=
  met_iff check_0bc4ca759e9e_24 e
example : tests check_0bc4ca759e9e_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第六条（节选）　有关行业协会、商会等应当依照法律、法规和章程，加强行业协调和自律，
遵照依据核对
-/
def check_7598e0f34fdd_6 : Rule := ⟨"有关行业协会、商会等", .source, "依照", "法律、法规和章程", "加强行业协调和自律"⟩
theorem rule_7598e0f34fdd_6 (e : Evidence) :
    review check_7598e0f34fdd_6 e = .met ↔ fulfilled check_7598e0f34fdd_6 e :=
  met_iff check_7598e0f34fdd_6 e
example : tests check_7598e0f34fdd_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第十七条（节选）　县（市、区）人民政府应当根据本地实际，为中小企业发展提供财政支持。
遵照依据核对
-/
def check_7598e0f34fdd_17 : Rule := ⟨"县（市、区）人民政府", .source, "根据", "本地实际", "为中小企业发展提供财政支持"⟩
theorem rule_7598e0f34fdd_17 (e : Evidence) :
    review check_7598e0f34fdd_17 e = .met ↔ fulfilled check_7598e0f34fdd_17 e :=
  met_iff check_7598e0f34fdd_17 e
example : tests check_7598e0f34fdd_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第四条（节选）　气象工作应当按照科技型、基础性的公益事业发展要求，把公益性气象服务放在首位。
遵照依据核对
-/
def check_3ff2f7382de5_4 : Rule := ⟨"气象工作", .source, "按照", "科技型、基础性的公益事业发展要求", "把公益性气象服务放在首位"⟩
theorem rule_3ff2f7382de5_4 (e : Evidence) :
    review check_3ff2f7382de5_4 e = .met ↔ fulfilled check_3ff2f7382de5_4 e :=
  met_iff check_3ff2f7382de5_4 e
example : tests check_3ff2f7382de5_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第十二条（节选）　县级以上地方人民政府及其有关部门组织编制国民经济和社会发展规划以及国土空间规划、确定重大建设项目的布局，应当与当地水资源条件和防洪要求相适应，
适应关系核对
-/
def check_2cd644869775_12 : Rule := ⟨"县级以上地方人民政府及其有关部门组织编制国民经济和社会发展规划以及国土空间规划、确定重大建设项目的布局，", .relation, "与", "当地水资源条件和防洪要求", "相适应"⟩
theorem rule_2cd644869775_12 (e : Evidence) :
    review check_2cd644869775_12 e = .met ↔ fulfilled check_2cd644869775_12 e :=
  met_iff check_2cd644869775_12 e
example : tests check_2cd644869775_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第十五条（节选）　县级以上地方各级人民政府应当采取有效措施，加强江河、湖泊和自然植被的保护，
明示途径核对
-/
def check_2cd644869775_15 : Rule := ⟨"县级以上地方各级人民政府", .means, "采取", "有效措施", "加强江河、湖泊和自然植被的保护"⟩
theorem rule_2cd644869775_15 (e : Evidence) :
    review check_2cd644869775_15 e = .met ↔ fulfilled check_2cd644869775_15 e :=
  met_iff check_2cd644869775_15 e
example : tests check_2cd644869775_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第十五条（节选）　工会、共青团、妇联等人民团体和群众组织应当结合工作实际，对职工、青少年、妇女儿童等群体进行法治宣传教育。
结合情形核对
-/
def check_a256317e1ab8_15 : Rule := ⟨"工会、共青团、妇联等人民团体和群众组织", .circumstance, "结合", "工作实际", "对职工、青少年、妇女儿童等群体进行法治宣传教育"⟩
theorem rule_a256317e1ab8_15 (e : Evidence) :
    review check_a256317e1ab8_15 e = .met ↔ fulfilled check_a256317e1ab8_15 e :=
  met_iff check_a256317e1ab8_15 e
example : tests check_a256317e1ab8_15 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第十八条（节选）　优化利用区域的开发利用，应当采取有效的保护措施，集约节约利用海岸带资源，
明示途径核对
-/
def check_f2574a4b8563_18 : Rule := ⟨"优化利用区域的开发利用，", .means, "采取", "有效的保护措施", "集约节约利用海岸带资源"⟩
theorem rule_f2574a4b8563_18 (e : Evidence) :
    review check_f2574a4b8563_18 e = .met ↔ fulfilled check_f2574a4b8563_18 e :=
  met_iff check_f2574a4b8563_18 e
example : tests check_f2574a4b8563_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第五条（节选）　渔港规划应当根据经济和社会发展的需要编制，
遵照依据核对
-/
def check_e15f6fdb746a_5 : Rule := ⟨"渔港规划", .source, "根据", "经济和社会发展的需要", "编制"⟩
theorem rule_e15f6fdb746a_5 (e : Evidence) :
    review check_e15f6fdb746a_5 e = .met ↔ fulfilled check_e15f6fdb746a_5 e :=
  met_iff check_e15f6fdb746a_5 e
example : tests check_e15f6fdb746a_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第二十六条（节选）　港口经营人应当采取有效措施，防止对港口水域、码头以及周围环境的污染和危害。
明示途径核对
-/
def check_5ab1fd097ab2_26 : Rule := ⟨"港口经营人", .means, "采取", "有效措施", "防止对港口水域、码头以及周围环境的污染和危害"⟩
theorem rule_5ab1fd097ab2_26 (e : Evidence) :
    review check_5ab1fd097ab2_26 e = .met ↔ fulfilled check_5ab1fd097ab2_26 e :=
  met_iff check_5ab1fd097ab2_26 e
example : tests check_5ab1fd097ab2_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第二十条（节选）　设区的市、县（市）人民政府燃气管理部门应当根据法律、法规和特许经营协议约定，定期对管道燃气特许经营项目建设运营情况进行监测分析、绩效评价和监督管理，
遵照依据核对
-/
def check_1289ae3a3fe4_20 : Rule := ⟨"设区的市、县（市）人民政府燃气管理部门", .source, "根据", "法律、法规和特许经营协议约定", "定期对管道燃气特许经营项目建设运营情况进行监测分析、绩效评价和监督管理"⟩
theorem rule_1289ae3a3fe4_20 (e : Evidence) :
    review check_1289ae3a3fe4_20 e = .met ↔ fulfilled check_1289ae3a3fe4_20 e :=
  met_iff check_1289ae3a3fe4_20 e
example : tests check_1289ae3a3fe4_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第五十五条（节选）　燃气安全事故发生后，县级以上地方人民政府燃气管理、消防、应急管理、市场监督管理等有关部门应当根据各自职责，立即采取处置措施，
遵照依据核对
-/
def check_1289ae3a3fe4_55 : Rule := ⟨"燃气安全事故发生后，县级以上地方人民政府燃气管理、消防、应急管理、市场监督管理等有关部门", .source, "根据", "各自职责", "立即采取处置措施"⟩
theorem rule_1289ae3a3fe4_55 (e : Evidence) :
    review check_1289ae3a3fe4_55 e = .met ↔ fulfilled check_1289ae3a3fe4_55 e :=
  met_iff check_1289ae3a3fe4_55 e
example : tests check_1289ae3a3fe4_55 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第十二条（节选）　乡（镇）、村应当按照村镇建设规划整治环境，开展以普及科学卫生知识、改善农村饮用水卫生条件、修建卫生厕所和除害防病为重点的创建卫生乡（镇）、卫生村活动。
遵照依据核对
-/
def check_25d68d00f837_12 : Rule := ⟨"乡（镇）、村", .source, "按照", "村镇建设规划整治环境", "开展以普及科学卫生知识、改善农村饮用水卫生条件、修建卫生厕所和除害防病为重点的创建卫生乡（镇）、卫生村活动"⟩
theorem rule_25d68d00f837_12 (e : Evidence) :
    review check_25d68d00f837_12 e = .met ↔ fulfilled check_25d68d00f837_12 e :=
  met_iff check_25d68d00f837_12 e
example : tests check_25d68d00f837_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第六条（节选）　设区的市人民政府农业农村主管部门应当根据全省牲畜屠宰行业发展规划，制定本行政区域牲畜屠宰行业发展实施方案，
遵照依据核对
-/
def check_f61940fa982d_6 : Rule := ⟨"设区的市人民政府农业农村主管部门", .source, "根据", "全省牲畜屠宰行业发展规划", "制定本行政区域牲畜屠宰行业发展实施方案"⟩
theorem rule_f61940fa982d_6 (e : Evidence) :
    review check_f61940fa982d_6 e = .met ↔ fulfilled check_f61940fa982d_6 e :=
  met_iff check_f61940fa982d_6 e
example : tests check_f61940fa982d_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第十条（节选）　城乡规划、土地利用总体规划、空间规划、主体功能区规划、环境保护规划、水资源利用规划等重要规划应当与生态文明建设规划互相衔接，
衔接关系核对
-/
def check_a6d04900bfbf_10 : Rule := ⟨"城乡规划、土地利用总体规划、空间规划、主体功能区规划、环境保护规划、水资源利用规划等重要规划", .relation, "与", "生态文明建设规划互", "相衔接"⟩
theorem rule_a6d04900bfbf_10 (e : Evidence) :
    review check_a6d04900bfbf_10 e = .met ↔ fulfilled check_a6d04900bfbf_10 e :=
  met_iff check_a6d04900bfbf_10 e
example : tests check_a6d04900bfbf_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第十条（节选）　生态环境功能区划的调整和修改，应当按照法定程序进行，
遵照依据核对
-/
def check_476cf185ee3b_10 : Rule := ⟨"生态环境功能区划的调整和修改，", .source, "按照", "法定程序", "进行"⟩
theorem rule_476cf185ee3b_10 (e : Evidence) :
    review check_476cf185ee3b_10 e = .met ↔ fulfilled check_476cf185ee3b_10 e :=
  met_iff check_476cf185ee3b_10 e
example : tests check_476cf185ee3b_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第五十三条（节选）　在环境风险较高的领域，企业事业单位和其他生产经营者应当按照国家规定，投保环境污染责任保险。
遵照依据核对
-/
def check_476cf185ee3b_53 : Rule := ⟨"在环境风险较高的领域，企业事业单位和其他生产经营者", .source, "按照", "国家规定", "投保环境污染责任保险"⟩
theorem rule_476cf185ee3b_53 (e : Evidence) :
    review check_476cf185ee3b_53 e = .met ↔ fulfilled check_476cf185ee3b_53 e :=
  met_iff check_476cf185ee3b_53 e
example : tests check_476cf185ee3b_53 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第九条（节选）　城镇建设用地范围内的新建民用建筑，应当按照基本级以上绿色建筑标准建设。
遵照依据核对
-/
def check_86fe564a3c5e_9 : Rule := ⟨"城镇建设用地范围内的新建民用建筑，", .source, "按照", "基本级以上绿色建筑标准", "建设"⟩
theorem rule_86fe564a3c5e_9 (e : Evidence) :
    review check_86fe564a3c5e_9 e = .met ↔ fulfilled check_86fe564a3c5e_9 e :=
  met_iff check_86fe564a3c5e_9 e
example : tests check_86fe564a3c5e_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第十三条（节选）　养护船舶作业时应当采取有效措施，减少对过往船舶正常航行的影响。
明示途径核对
-/
def check_8279be21f511_13 : Rule := ⟨"养护船舶作业时", .means, "采取", "有效措施", "减少对过往船舶正常航行的影响"⟩
theorem rule_8279be21f511_13 (e : Evidence) :
    review check_8279be21f511_13 e = .met ↔ fulfilled check_8279be21f511_13 e :=
  met_iff check_8279be21f511_13 e
example : tests check_8279be21f511_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第二十六条（节选）　公用设施、公共场所的照明和大型建筑物装饰性景观照明，应当按照节能要求，严格控制能耗，
遵照依据核对
-/
def check_d3d7983851b4_26 : Rule := ⟨"公用设施、公共场所的照明和大型建筑物装饰性景观照明，", .source, "按照", "节能要求", "严格控制能耗"⟩
theorem rule_d3d7983851b4_26 (e : Evidence) :
    review check_d3d7983851b4_26 e = .met ↔ fulfilled check_d3d7983851b4_26 e :=
  met_iff check_d3d7983851b4_26 e
example : tests check_d3d7983851b4_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第八条（节选）　省人民政府有关部门和闽江、九龙江流域所在设区的市、县（市、区）人民政府及其有关部门应当采取措施，保护流域内历史文化名城名镇名村，
明示途径核对
-/
def check_c69bb6a47609_8 : Rule := ⟨"省人民政府有关部门和闽江、九龙江流域所在设区的市、县（市、区）人民政府及其有关部门", .means, "采取", "措施", "保护流域内历史文化名城名镇名村"⟩
theorem rule_c69bb6a47609_8 (e : Evidence) :
    review check_c69bb6a47609_8 e = .met ↔ fulfilled check_c69bb6a47609_8 e :=
  met_iff check_c69bb6a47609_8 e
example : tests check_c69bb6a47609_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第十六条（节选）　闽江、九龙江流域县级以上地方人民政府应当按照河道岸线规划，对闽江、九龙江流域范围内河流岸线实施严格管制，
遵照依据核对
-/
def check_c69bb6a47609_16 : Rule := ⟨"闽江、九龙江流域县级以上地方人民政府", .source, "按照", "河道岸线规划", "对闽江、九龙江流域范围内河流岸线实施严格管制"⟩
theorem rule_c69bb6a47609_16 (e : Evidence) :
    review check_c69bb6a47609_16 e = .met ↔ fulfilled check_c69bb6a47609_16 e :=
  met_iff check_c69bb6a47609_16 e
example : tests check_c69bb6a47609_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第十七条（节选）　闽江、九龙江流域水资源保护与利用，应当根据流域综合规划，优先满足城乡居民生活用水，
遵照依据核对
-/
def check_c69bb6a47609_17 : Rule := ⟨"闽江、九龙江流域水资源保护与利用，", .source, "根据", "流域综合规划", "优先满足城乡居民生活用水"⟩
theorem rule_c69bb6a47609_17 (e : Evidence) :
    review check_c69bb6a47609_17 e = .met ↔ fulfilled check_c69bb6a47609_17 e :=
  met_iff check_c69bb6a47609_17 e
example : tests check_c69bb6a47609_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第二十二条（节选）　从事河道采砂的单位和个人，应当按照河道采砂许可证规定的开采地点、期限、数量等要求进行采砂。
遵照依据核对
-/
def check_c69bb6a47609_22 : Rule := ⟨"从事河道采砂的单位和个人，", .source, "按照", "河道采砂许可证规定的开采地点、期限、数量等要求", "进行采砂"⟩
theorem rule_c69bb6a47609_22 (e : Evidence) :
    review check_c69bb6a47609_22 e = .met ↔ fulfilled check_c69bb6a47609_22 e :=
  met_iff check_c69bb6a47609_22 e
example : tests check_c69bb6a47609_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第二十三条（节选）　闽江、九龙江流域县级以上地方人民政府应当采取措施，鼓励在闽江、九龙江各级河道沿岸封山育林、造林绿化，
明示途径核对
-/
def check_c69bb6a47609_23 : Rule := ⟨"闽江、九龙江流域县级以上地方人民政府", .means, "采取", "措施", "鼓励在闽江、九龙江各级河道沿岸封山育林、造林绿化"⟩
theorem rule_c69bb6a47609_23 (e : Evidence) :
    review check_c69bb6a47609_23 e = .met ↔ fulfilled check_c69bb6a47609_23 e :=
  met_iff check_c69bb6a47609_23 e
example : tests check_c69bb6a47609_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第二十五条（节选）　省人民政府生态环境主管部门和其他有关部门以及闽江、九龙江流域所在设区的市、县（市、区）人民政府应当采取有效措施，加大对流域的水污染防治力度，
明示途径核对
-/
def check_c69bb6a47609_25 : Rule := ⟨"省人民政府生态环境主管部门和其他有关部门以及闽江、九龙江流域所在设区的市、县（市、区）人民政府", .means, "采取", "有效措施", "加大对流域的水污染防治力度"⟩
theorem rule_c69bb6a47609_25 (e : Evidence) :
    review check_c69bb6a47609_25 e = .met ↔ fulfilled check_c69bb6a47609_25 e :=
  met_iff check_c69bb6a47609_25 e
example : tests check_c69bb6a47609_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第四十六条（节选）　恢复重建应当根据地震灾害情况，避开抗震危险地段，
遵照依据核对
-/
def check_184ed64d7549_46 : Rule := ⟨"恢复重建", .source, "根据", "地震灾害情况", "避开抗震危险地段"⟩
theorem rule_184ed64d7549_46 (e : Evidence) :
    review check_184ed64d7549_46 e = .met ↔ fulfilled check_184ed64d7549_46 e :=
  met_iff check_184ed64d7549_46 e
example : tests check_184ed64d7549_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第三十二条（节选）　严格控制预算调剂，各部门、单位的预算支出应当按照预算执行，
遵照依据核对
-/
def check_d4eef2272051_32 : Rule := ⟨"严格控制预算调剂，各部门、单位的预算支出", .source, "按照", "预算", "执行"⟩
theorem rule_d4eef2272051_32 (e : Evidence) :
    review check_d4eef2272051_32 e = .met ↔ fulfilled check_d4eef2272051_32 e :=
  met_iff check_d4eef2272051_32 e
example : tests check_d4eef2272051_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第三十五条（节选）　县级以上人大常委会应当结合本级人民政府提出的上一年度预算执行和其他财政收支的审计工作报告，对本级决算草案进行审查。
结合情形核对
-/
def check_d4eef2272051_35 : Rule := ⟨"县级以上人大常委会", .circumstance, "结合", "本级人民政府提出的上一年度预算执行和其他财政收支的审计工作报告", "对本级决算草案进行审查"⟩
theorem rule_d4eef2272051_35 (e : Evidence) :
    review check_d4eef2272051_35 e = .met ↔ fulfilled check_d4eef2272051_35 e :=
  met_iff check_d4eef2272051_35 e
example : tests check_d4eef2272051_35 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第二十八条（节选）　在风景名胜区进行建设活动，建设单位和施工单位应当采取有效措施，保护景物、水体、林草植被、野生动物资源、地形地貌和地质遗迹，
明示途径核对
-/
def check_73e408255b19_28 : Rule := ⟨"在风景名胜区进行建设活动，建设单位和施工单位", .means, "采取", "有效措施", "保护景物、水体、林草植被、野生动物资源、地形地貌和地质遗迹"⟩
theorem rule_73e408255b19_28 (e : Evidence) :
    review check_73e408255b19_28 e = .met ↔ fulfilled check_73e408255b19_28 e :=
  met_iff check_73e408255b19_28 e
example : tests check_73e408255b19_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第四十条（节选）　风景名胜区的门票收入和风景名胜资源有偿使用费应当依照有关法律、法规的规定，实行收支两条线管理，
遵照依据核对
-/
def check_73e408255b19_40 : Rule := ⟨"风景名胜区的门票收入和风景名胜资源有偿使用费", .source, "依照", "有关法律、法规的规定", "实行收支两条线管理"⟩
theorem rule_73e408255b19_40 (e : Evidence) :
    review check_73e408255b19_40 e = .met ↔ fulfilled check_73e408255b19_40 e :=
  met_iff check_73e408255b19_40 e
example : tests check_73e408255b19_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
