import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第一条（节选）　为了加强对中小学校用地的保护管理，保障和促进教育事业优先发展，根据《中华人民共和国教育法》和《中华人民共和国城市规划法》、《中华人民共和国土地管理法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_926f2a0c6d85_1 : Rule :=
  ⟨"加强对中小学校用地的保护管理", "保障和促进教育事业优先发展", [], (some "根据《中华人民共和国教育法》和《中华人民共和国城市规划法》、《中华人民共和国土地管理法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_926f2a0c6d85_1 (e : Evidence) :
    review check_926f2a0c6d85_1 e = .allSupported ↔ aligned check_926f2a0c6d85_1 e :=
  allSupported_iff check_926f2a0c6d85_1 e
example : tests check_926f2a0c6d85_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量，发挥立法的引领、推动和保障作用，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《黑龙江省人民代表大会及其常务委员会立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_10332f7df3b4_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量", ["发挥立法的引领、推动和保障作用"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《黑龙江省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_10332f7df3b4_1 (e : Evidence) :
    review check_10332f7df3b4_1 e = .allSupported ↔ aligned check_10332f7df3b4_1 e :=
  allSupported_iff check_10332f7df3b4_1 e
example : tests check_10332f7df3b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第一条（节选）　为了规范齐齐哈尔市人民代表大会常务委员会（以下简称常务委员会）议事程序，保障依法行使职权，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会常务委员会议事规则》《黑龙江省人民代表大会常务委员会议事规则》等法律法规，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_1d64eb3027bf_1 : Rule :=
  ⟨"规范齐齐哈尔市人民代表大会常务委员会（以下简称常务委员会）议事程序", "保障依法行使职权", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会常务委员会议事规则》《黑龙江省人民代表大会常务委员会议事规则》等法律法规"), (some "结合工作实际")⟩
theorem rule_1d64eb3027bf_1 (e : Evidence) :
    review check_1d64eb3027bf_1 e = .allSupported ↔ aligned check_1d64eb3027bf_1 e :=
  allSupported_iff check_1d64eb3027bf_1 e
example : tests check_1d64eb3027bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护住宅物业管理相关主体的合法权益，改善人民群众的居住和生活环境，促进和谐社区建设，根据《中华人民共和国民法典》、《物业管理条例》、《黑龙江省住宅物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_03e880ae9453_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护住宅物业管理相关主体的合法权益", ["改善人民群众的居住和生活环境", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》、《物业管理条例》、《黑龙江省住宅物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_03e880ae9453_1 (e : Evidence) :
    review check_03e880ae9453_1 e = .allSupported ↔ aligned check_03e880ae9453_1 e :=
  allSupported_iff check_03e880ae9453_1 e
example : tests check_03e880ae9453_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第一条（节选）　为了加强农业技术推广工作，加快先进农业科研成果和实用技术应用于农业生产，增强科技支撑保障能力，促进农业和农村经济可持续发展，加快现代农业进程，根据《中华人民共和国农业技术推广法》和有关法律法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d819d76c342a_1 : Rule :=
  ⟨"加强农业技术推广工作", "加快先进农业科研成果和实用技术应用于农业生产", ["增强科技支撑保障能力", "促进农业和农村经济可持续发展", "加快现代农业进程"], (some "根据《中华人民共和国农业技术推广法》和有关法律法规"), (some "结合我市实际")⟩
theorem rule_d819d76c342a_1 (e : Evidence) :
    review check_d819d76c342a_1 e = .allSupported ↔ aligned check_d819d76c342a_1 e :=
  allSupported_iff check_d819d76c342a_1 e
example : tests check_d819d76c342a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第一条（节选）　为了加强对本市历史街区、历史建筑的保护，继承和弘扬优秀历史文化，促进城市建设和社会文化协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7677cf8e5ebb_1 : Rule :=
  ⟨"加强对本市历史街区、历史建筑的保护", "继承和弘扬优秀历史文化", ["促进城市建设和社会文化协调发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7677cf8e5ebb_1 (e : Evidence) :
    review check_7677cf8e5ebb_1 e = .allSupported ↔ aligned check_7677cf8e5ebb_1 e :=
  allSupported_iff check_7677cf8e5ebb_1 e
example : tests check_7677cf8e5ebb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第一条（节选）　为了加强城乡规划管理，优化城镇布局和形态，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_50564963874a_1 : Rule :=
  ⟨"加强城乡规划管理", "优化城镇布局和形态", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_50564963874a_1 (e : Evidence) :
    review check_50564963874a_1 e = .allSupported ↔ aligned check_50564963874a_1 e :=
  allSupported_iff check_50564963874a_1 e
example : tests check_50564963874a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第一条（节选）　为了加强城市供水用水管理，保障城市供水安全，促进节约用水，维护用户和城市供水单位的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1245f874bc44_1 : Rule :=
  ⟨"加强城市供水用水管理", "保障城市供水安全", ["促进节约用水", "维护用户和城市供水单位的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1245f874bc44_1 (e : Evidence) :
    review check_1245f874bc44_1 e = .allSupported ↔ aligned check_1245f874bc44_1 e :=
  allSupported_iff check_1245f874bc44_1 e
example : tests check_1245f874bc44_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第一条（节选）　为了加强对城镇排水与污水处理的管理，保障城镇排水与污水处理设施安全运行，防治城镇水污染和内涝灾害，保障公民生命、财产安全和公共安全，根据《中华人民共和国水污染防治法》、《城镇排水与污水处理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7ff7a4e0033_1 : Rule :=
  ⟨"加强对城镇排水与污水处理的管理", "保障城镇排水与污水处理设施安全运行", ["防治城镇水污染和内涝灾害", "保障公民生命、财产安全和公共安全"], (some "根据《中华人民共和国水污染防治法》、《城镇排水与污水处理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e7ff7a4e0033_1 (e : Evidence) :
    review check_e7ff7a4e0033_1 e = .allSupported ↔ aligned check_e7ff7a4e0033_1 e :=
  allSupported_iff check_e7ff7a4e0033_1 e
example : tests check_e7ff7a4e0033_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第一条（节选）　为了加强城镇燃气管理，规范燃气经营和使用，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营企业的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4cbf957d3e1e_1 : Rule :=
  ⟨"加强城镇燃气管理", "规范燃气经营和使用", ["保障公民生命、财产安全和公共安全", "维护燃气用户和燃气经营企业的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4cbf957d3e1e_1 (e : Evidence) :
    review check_4cbf957d3e1e_1 e = .allSupported ↔ aligned check_4cbf957d3e1e_1 e :=
  allSupported_iff check_4cbf957d3e1e_1 e
example : tests check_4cbf957d3e1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、文明、有序的城市环境，根据《城市市容和环境卫生管理条例》《黑龙江省城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6677b34f8a8a_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、文明、有序的城市环境", [], (some "根据《城市市容和环境卫生管理条例》《黑龙江省城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_6677b34f8a8a_1 (e : Evidence) :
    review check_6677b34f8a8a_1 e = .allSupported ↔ aligned check_6677b34f8a8a_1 e :=
  allSupported_iff check_6677b34f8a8a_1 e
example : tests check_6677b34f8a8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，推进档案信息化建设，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》、《黑龙江省档案条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a537dee8cf8f_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "推进档案信息化建设"], (some "根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》、《黑龙江省档案条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_a537dee8cf8f_1 (e : Evidence) :
    review check_a537dee8cf8f_1 e = .allSupported ↔ aligned check_a537dee8cf8f_1 e :=
  allSupported_iff check_a537dee8cf8f_1 e
example : tests check_a537dee8cf8f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第一条（节选）　为加强殡葬管理，深化殡葬改革，促进社会主义精神文明建设，根据国务院《殡葬管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c6156388635_1 : Rule :=
  ⟨"加强殡葬管理", "深化殡葬改革", ["促进社会主义精神文明建设"], (some "根据国务院《殡葬管理条例》"), (some "结合本市实际")⟩
theorem rule_4c6156388635_1 (e : Evidence) :
    review check_4c6156388635_1 e = .allSupported ↔ aligned check_4c6156388635_1 e :=
  allSupported_iff check_4c6156388635_1 e
example : tests check_4c6156388635_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第一条（节选）　为了加强水资源管理，合理开发、利用、节约和保护水资源，适应国民经济和社会发展需要，根据《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a63113e4cea6_1 : Rule :=
  ⟨"加强水资源管理", "合理开发、利用、节约和保护水资源", ["适应国民经济和社会发展需要"], (some "根据《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a63113e4cea6_1 (e : Evidence) :
    review check_a63113e4cea6_1 e = .allSupported ↔ aligned check_a63113e4cea6_1 e :=
  allSupported_iff check_a63113e4cea6_1 e
example : tests check_a63113e4cea6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第一条（节选）　为加强犬类管理，保障公民健康和人身安全，维护社会公共秩序，保护市容环境，根据国家有关法律、法规，结合我市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_4db21f02bdcc_1 : Rule :=
  ⟨"加强犬类管理", "保障公民健康和人身安全", ["维护社会公共秩序", "保护市容环境"], (some "根据国家有关法律、法规"), (some "结合我市实际情况")⟩
theorem rule_4db21f02bdcc_1 (e : Evidence) :
    review check_4db21f02bdcc_1 e = .allSupported ↔ aligned check_4db21f02bdcc_1 e :=
  allSupported_iff check_4db21f02bdcc_1 e
example : tests check_4db21f02bdcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
