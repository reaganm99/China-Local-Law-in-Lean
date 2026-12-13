import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第四十一条（节选）　本条例所称的农田宜机化改造，是指在一定区域内，采用工程、生物等措施，对分散零碎的地块进行小并大、短变长、陡变缓、弯变直和互联互通等整理整治活动，以满足农业机械作业，特别是大中型机械作业要求的持续改造过程。
地方用语在完整释义下的个案归类
-/
def check_546193f402a3_41 : Rule :=
  ⟨"农田宜机化改造", "在一定区域内，采用工程、生物等措施，对分散零碎的地块进行小并大、短变长、陡变缓、弯变直和互联互通等整理整治活动，以满足农业机械作业，特别是大中型机械作业要求的持续改造过程"⟩
theorem rule_546193f402a3_41 (e : Review) :
    assess check_546193f402a3_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_546193f402a3_41.term = .yes ∧
      ((e.description check_546193f402a3_41.meaning = .yes ∧ e.usage check_546193f402a3_41.term = .no) ∨
       (e.description check_546193f402a3_41.meaning = .no ∧ e.usage check_546193f402a3_41.term = .yes)) :=
  conflict_iff check_546193f402a3_41 e
example : tests check_546193f402a3_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第四十四条（节选）　本条例所称失业人员，是指在法定劳动年龄内，具有劳动能力，现用人单位依法终止、解除劳动关系而未就业的人员，已办理退休手续的人员除外。
地方用语在完整释义下的个案归类
-/
def check_e06597f54209_44 : Rule :=
  ⟨"失业人员", "在法定劳动年龄内，具有劳动能力，现用人单位依法终止、解除劳动关系而未就业的人员，已办理退休手续的人员除外"⟩
theorem rule_e06597f54209_44 (e : Review) :
    assess check_e06597f54209_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e06597f54209_44.term = .yes ∧
      ((e.description check_e06597f54209_44.meaning = .yes ∧ e.usage check_e06597f54209_44.term = .no) ∨
       (e.description check_e06597f54209_44.meaning = .no ∧ e.usage check_e06597f54209_44.term = .yes)) :=
  conflict_iff check_e06597f54209_44 e
example : tests check_e06597f54209_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第三条（节选）　本办法所称农业技术推广，是指通过试验、示范、宣传、培训、指导以及咨询服务等，把农业技术普及应用于农业生产产前、产中、产后全过程的活动。
地方用语在完整释义下的个案归类
-/
def check_103868b70616_3 : Rule :=
  ⟨"农业技术推广", "通过试验、示范、宣传、培训、指导以及咨询服务等，把农业技术普及应用于农业生产产前、产中、产后全过程的活动"⟩
theorem rule_103868b70616_3 (e : Review) :
    assess check_103868b70616_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_103868b70616_3.term = .yes ∧
      ((e.description check_103868b70616_3.meaning = .yes ∧ e.usage check_103868b70616_3.term = .no) ∨
       (e.description check_103868b70616_3.meaning = .no ∧ e.usage check_103868b70616_3.term = .yes)) :=
  conflict_iff check_103868b70616_3 e
example : tests check_103868b70616_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第三条（节选）　本办法所称农村土地，是指农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地和荒山、荒沟、荒丘、荒滩、养殖水面，以及其他依法用于农业的土地。
地方用语在完整释义下的个案归类
-/
def check_209bd84f4ce5_3 : Rule :=
  ⟨"农村土地", "农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地和荒山、荒沟、荒丘、荒滩、养殖水面，以及其他依法用于农业的土地"⟩
theorem rule_209bd84f4ce5_3 (e : Review) :
    assess check_209bd84f4ce5_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_209bd84f4ce5_3.term = .yes ∧
      ((e.description check_209bd84f4ce5_3.meaning = .yes ∧ e.usage check_209bd84f4ce5_3.term = .no) ∨
       (e.description check_209bd84f4ce5_3.meaning = .no ∧ e.usage check_209bd84f4ce5_3.term = .yes)) :=
  conflict_iff check_209bd84f4ce5_3 e
example : tests check_209bd84f4ce5_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第二条（节选）　本条例所称液化石油气（以下简称液化气），是指作为燃料使用的以丙烷、丁烷为主要成分的液态石油气体。
地方用语在完整释义下的个案归类
-/
def check_cd55c1200222_2 : Rule :=
  ⟨"液化石油气（以下简称液化气）", "作为燃料使用的以丙烷、丁烷为主要成分的液态石油气体"⟩
theorem rule_cd55c1200222_2 (e : Review) :
    assess check_cd55c1200222_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cd55c1200222_2.term = .yes ∧
      ((e.description check_cd55c1200222_2.meaning = .yes ∧ e.usage check_cd55c1200222_2.term = .no) ∨
       (e.description check_cd55c1200222_2.meaning = .no ∧ e.usage check_cd55c1200222_2.term = .yes)) :=
  conflict_iff check_cd55c1200222_2 e
example : tests check_cd55c1200222_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第二条（节选）　本条例所称社会保障卡一卡通，是指以社会保障卡为载体，在社会保障、医疗卫生、交通出行、旅游观光、文化体验、金融服务等领域实现一卡通用。
地方用语在完整释义下的个案归类
-/
def check_c0ee4c4494de_2 : Rule :=
  ⟨"社会保障卡一卡通", "以社会保障卡为载体，在社会保障、医疗卫生、交通出行、旅游观光、文化体验、金融服务等领域实现一卡通用"⟩
theorem rule_c0ee4c4494de_2 (e : Review) :
    assess check_c0ee4c4494de_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c0ee4c4494de_2.term = .yes ∧
      ((e.description check_c0ee4c4494de_2.meaning = .yes ∧ e.usage check_c0ee4c4494de_2.term = .no) ∨
       (e.description check_c0ee4c4494de_2.meaning = .no ∧ e.usage check_c0ee4c4494de_2.term = .yes)) :=
  conflict_iff check_c0ee4c4494de_2 e
example : tests check_c0ee4c4494de_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第五十四条（节选）　本条例所称精神卫生医疗机构，是指精神卫生专科医疗机构和其他设有精神科的医疗机构。
地方用语在完整释义下的个案归类
-/
def check_a2c7177e9fd0_54 : Rule :=
  ⟨"精神卫生医疗机构", "精神卫生专科医疗机构和其他设有精神科的医疗机构"⟩
theorem rule_a2c7177e9fd0_54 (e : Review) :
    assess check_a2c7177e9fd0_54 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a2c7177e9fd0_54.term = .yes ∧
      ((e.description check_a2c7177e9fd0_54.meaning = .yes ∧ e.usage check_a2c7177e9fd0_54.term = .no) ∨
       (e.description check_a2c7177e9fd0_54.meaning = .no ∧ e.usage check_a2c7177e9fd0_54.term = .yes)) :=
  conflict_iff check_a2c7177e9fd0_54 e
example : tests check_a2c7177e9fd0_54 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第三条（节选）　本条例所称见义勇为人员，是指在法定职责、法定义务或者约定义务之外，为保护国家利益、集体利益、社会公共利益或者他人人身、财产安全，制止正在发生的违法犯罪行为或者抢险、救灾、救人等，事迹突出的行为人。
地方用语在完整释义下的个案归类
-/
def check_96d0ed89e8f3_3 : Rule :=
  ⟨"见义勇为人员", "在法定职责、法定义务或者约定义务之外，为保护国家利益、集体利益、社会公共利益或者他人人身、财产安全，制止正在发生的违法犯罪行为或者抢险、救灾、救人等，事迹突出的行为人"⟩
theorem rule_96d0ed89e8f3_3 (e : Review) :
    assess check_96d0ed89e8f3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_96d0ed89e8f3_3.term = .yes ∧
      ((e.description check_96d0ed89e8f3_3.meaning = .yes ∧ e.usage check_96d0ed89e8f3_3.term = .no) ∨
       (e.description check_96d0ed89e8f3_3.meaning = .no ∧ e.usage check_96d0ed89e8f3_3.term = .yes)) :=
  conflict_iff check_96d0ed89e8f3_3 e
example : tests check_96d0ed89e8f3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第三条（节选）　本规定所称的野生动物及其制品，是指野生动物的整体（含卵、蛋）、部分及衍生物。
地方用语在完整释义下的个案归类
-/
def check_697194218e5e_3 : Rule :=
  ⟨"野生动物及其制品", "野生动物的整体（含卵、蛋）、部分及衍生物"⟩
theorem rule_697194218e5e_3 (e : Review) :
    assess check_697194218e5e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_697194218e5e_3.term = .yes ∧
      ((e.description check_697194218e5e_3.meaning = .yes ∧ e.usage check_697194218e5e_3.term = .no) ∨
       (e.description check_697194218e5e_3.meaning = .no ∧ e.usage check_697194218e5e_3.term = .yes)) :=
  conflict_iff check_697194218e5e_3 e
example : tests check_697194218e5e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
