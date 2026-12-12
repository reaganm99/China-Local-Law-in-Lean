import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第五条（节选）　开发区内的单位和个人，必须遵守中华人民共和国法律、法规和本条例。
遵守执行核对
-/
def check_aaf19dfc6b17_5 : Rule := ⟨"开发区内的单位和个人，", none, .observe, "中华人民共和国法律、法规和本条例",
    "中华人民共和国法律、法规和本条例", [], none⟩
theorem rule_aaf19dfc6b17_5 (e : Evidence) :
    review check_aaf19dfc6b17_5 e = .unmet ↔ gap check_aaf19dfc6b17_5 e :=
  gap_iff check_aaf19dfc6b17_5 e
example : tests check_aaf19dfc6b17_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第八条（节选）　新建、扩建或者改建信息基础设施，应当符合城市总体规划和村镇建设规划。
符合要求核对
-/
def check_ee8ab006d478_8 : Rule := ⟨"新建、扩建或者改建信息基础设施，", none, .matchRule, "城市总体规划和村镇建设规划",
    "城市总体规划和村镇建设规划", [], none⟩
theorem rule_ee8ab006d478_8 (e : Evidence) :
    review check_ee8ab006d478_8 e = .unmet ↔ gap check_ee8ab006d478_8 e :=
  gap_iff check_ee8ab006d478_8 e
example : tests check_ee8ab006d478_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第六条（节选）　市和区（县、市）发展和改革、经信、教育、宗教、民政、财政、自然资源和规划、生态环境、交通运输、水利、农业农村、文广旅游、城市管理、应急管理等主管部门和消防救援机构应当按照各自职责共同做好历史文化名城、街区、名镇、名村以及历史建筑的保护、利用和监督管理工作。
依规办理核对
-/
def check_584f3ba643b1_6 : Rule := ⟨"市和区（县、市）发展和改革、经信、教育、宗教、民政、财政、自然资源和规划、生态环境、交通运输、水利、农业农村、文广旅游、城市管理、应急管理等主管部门和消防救援机构", none, .applyRule, "各自职责",
    "各自职责", [], some "共同做好历史文化名城、街区、名镇、名村以及历史建筑的保护、利用和监督管理工作"⟩
theorem rule_584f3ba643b1_6 (e : Evidence) :
    review check_584f3ba643b1_6 e = .unmet ↔ gap check_584f3ba643b1_6 e :=
  gap_iff check_584f3ba643b1_6 e
example : tests check_584f3ba643b1_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第五十五条（节选）　历史建筑的保护应当遵循原址保护原则。
原则适用核对
-/
def check_584f3ba643b1_55 : Rule := ⟨"历史建筑的保护", none, .principle, "原址保护原则",
    "原址保护原则", [], none⟩
theorem rule_584f3ba643b1_55 (e : Evidence) :
    review check_584f3ba643b1_55 e = .unmet ↔ gap check_584f3ba643b1_55 e :=
  gap_iff check_584f3ba643b1_55 e
example : tests check_584f3ba643b1_55 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第三条（节选）　古树名木保护应当遵循政府主导、属地管理、社会参与、科学保护的原则。
原则适用核对
-/
def check_e3bf2e6c2ac3_3 : Rule := ⟨"古树名木保护", none, .principle, "政府主导、属地管理、社会参与、科学保护的原则",
    "政府主导、属地管理、社会参与、科学保护的原则", [], none⟩
theorem rule_e3bf2e6c2ac3_3 (e : Evidence) :
    review check_e3bf2e6c2ac3_3 e = .unmet ↔ gap check_e3bf2e6c2ac3_3 e :=
  gap_iff check_e3bf2e6c2ac3_3 e
example : tests check_e3bf2e6c2ac3_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第三条（节选）　网格化服务管理应当坚持党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则。
原则适用核对
-/
def check_17b46ae77474_3 : Rule := ⟨"网格化服务管理", none, .principle, "党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则",
    "党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则", [], none⟩
theorem rule_17b46ae77474_3 (e : Evidence) :
    review check_17b46ae77474_3 e = .unmet ↔ gap check_17b46ae77474_3 e :=
  gap_iff check_17b46ae77474_3 e
example : tests check_17b46ae77474_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第三条（节选）　房屋使用安全管理应当遵循预防为主、防治结合、综合治理、安全利民的原则。
原则适用核对
-/
def check_2106932b6914_3 : Rule := ⟨"房屋使用安全管理", none, .principle, "预防为主、防治结合、综合治理、安全利民的原则",
    "预防为主、防治结合、综合治理、安全利民的原则", [], none⟩
theorem rule_2106932b6914_3 (e : Evidence) :
    review check_2106932b6914_3 e = .unmet ↔ gap check_2106932b6914_3 e :=
  gap_iff check_2106932b6914_3 e
example : tests check_2106932b6914_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第十六条（节选）　外国人在本市境内参加宗教活动，应当遵守《中华人民共和国境内外国人宗教活动管理规定》《浙江省宗教事务条例》。
遵守执行核对
-/
def check_674c77bc9eb8_16 : Rule := ⟨"外国人在本市境内参加宗教活动，", none, .observe, "《中华人民共和国境内外国人宗教活动管理规定》《浙江省宗教事务条例》",
    "《中华人民共和国境内外国人宗教活动管理规定》《浙江省宗教事务条例》", [], none⟩
theorem rule_674c77bc9eb8_16 (e : Evidence) :
    review check_674c77bc9eb8_16 e = .unmet ↔ gap check_674c77bc9eb8_16 e :=
  gap_iff check_674c77bc9eb8_16 e
example : tests check_674c77bc9eb8_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第七条（节选）　工会劳动保障法律监督工作应当坚持依法监督、实事求是、依靠群众和与有关部门密切合作的原则。
原则适用核对
-/
def check_832f856add25_7 : Rule := ⟨"工会劳动保障法律监督工作", none, .principle, "依法监督、实事求是、依靠群众和与有关部门密切合作的原则",
    "依法监督、实事求是、依靠群众和与有关部门密切合作的原则", [], none⟩
theorem rule_832f856add25_7 (e : Evidence) :
    review check_832f856add25_7 e = .unmet ↔ gap check_832f856add25_7 e :=
  gap_iff check_832f856add25_7 e
example : tests check_832f856add25_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第十六条（节选）　市容环境卫生责任人应当按照本条例第十五条规定的要求履行环境卫生保洁责任。
依规办理核对
-/
def check_df9634484fae_16 : Rule := ⟨"市容环境卫生责任人", none, .applyRule, "本条例第十五条规定的要求",
    "本条例第十五条规定的要求", [], some "履行环境卫生保洁责任"⟩
theorem rule_df9634484fae_16 (e : Evidence) :
    review check_df9634484fae_16 e = .unmet ↔ gap check_df9634484fae_16 e :=
  gap_iff check_df9634484fae_16 e
example : tests check_df9634484fae_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第二十八条（节选）　从事建筑垃圾水路运输的单位，应当遵守港务、海事、航道等相关法律、法规的规定。
遵守执行核对
-/
def check_4308aac2db1e_28 : Rule := ⟨"从事建筑垃圾水路运输的单位，", none, .observe, "港务、海事、航道等相关法律、法规的规定",
    "港务、海事、航道等相关法律、法规的规定", [], none⟩
theorem rule_4308aac2db1e_28 (e : Evidence) :
    review check_4308aac2db1e_28 e = .unmet ↔ gap check_4308aac2db1e_28 e :=
  gap_iff check_4308aac2db1e_28 e
example : tests check_4308aac2db1e_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第三条（节选）　在本市行政区域内从事房地产中介服务活动的，均应当遵守本条例。
遵守执行核对
-/
def check_985123821291_3 : Rule := ⟨"在本市行政区域内从事房地产中介服务活动的，均", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_985123821291_3 (e : Evidence) :
    review check_985123821291_3 e = .unmet ↔ gap check_985123821291_3 e :=
  gap_iff check_985123821291_3 e
example : tests check_985123821291_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第二十四条（节选）　国有博物馆应当按照有关规定逐步向社会公众实行免费开放。
依规办理核对
-/
def check_0620c51a80d2_24 : Rule := ⟨"国有博物馆", none, .applyRule, "有关规定",
    "有关规定", [], some "逐步向社会公众实行免费开放"⟩
theorem rule_0620c51a80d2_24 (e : Evidence) :
    review check_0620c51a80d2_24 e = .unmet ↔ gap check_0620c51a80d2_24 e :=
  gap_iff check_0620c51a80d2_24 e
example : tests check_0620c51a80d2_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第六条（节选）　无居民海岛管理应当遵循统一规划、保护为主、适度利用的原则。
原则适用核对
-/
def check_f9bcf2b6665a_6 : Rule := ⟨"无居民海岛管理", none, .principle, "统一规划、保护为主、适度利用的原则",
    "统一规划、保护为主、适度利用的原则", [], none⟩
theorem rule_f9bcf2b6665a_6 (e : Evidence) :
    review check_f9bcf2b6665a_6 e = .unmet ↔ gap check_f9bcf2b6665a_6 e :=
  gap_iff check_f9bcf2b6665a_6 e
example : tests check_f9bcf2b6665a_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第二条（节选）　凡在本市行政区域内开发、利用、节约、保护、管理水资源，应当遵守本条例。
遵守执行核对
-/
def check_684860845023_2 : Rule := ⟨"凡在本市行政区域内开发、利用、节约、保护、管理水资源，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_684860845023_2 (e : Evidence) :
    review check_684860845023_2 e = .unmet ↔ gap check_684860845023_2 e :=
  gap_iff check_684860845023_2 e
example : tests check_684860845023_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第三条（节选）　法治乡村建设应当坚持党的领导、政府负责、村民主体、社会参与和法治与自治、德治相结合的原则。
原则适用核对
-/
def check_baaeaea0ec70_3 : Rule := ⟨"法治乡村建设", none, .principle, "党的领导、政府负责、村民主体、社会参与和法治与自治、德治相结合的原则",
    "党的领导、政府负责、村民主体、社会参与和法治与自治、德治相结合的原则", [], none⟩
theorem rule_baaeaea0ec70_3 (e : Evidence) :
    review check_baaeaea0ec70_3 e = .unmet ↔ gap check_baaeaea0ec70_3 e :=
  gap_iff check_baaeaea0ec70_3 e
example : tests check_baaeaea0ec70_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第三条（节选）　电梯安全管理应当遵循安全第一、预防为主、权责明确、便民高效的原则。
原则适用核对
-/
def check_9d4dc449bf19_3 : Rule := ⟨"电梯安全管理", none, .principle, "安全第一、预防为主、权责明确、便民高效的原则",
    "安全第一、预防为主、权责明确、便民高效的原则", [], none⟩
theorem rule_9d4dc449bf19_3 (e : Evidence) :
    review check_9d4dc449bf19_3 e = .unmet ↔ gap check_9d4dc449bf19_3 e :=
  gap_iff check_9d4dc449bf19_3 e
example : tests check_9d4dc449bf19_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第二条（节选）　在象山港内从事航行、勘探、开发、生产、旅游、渔业、科学研究及其他活动，或者在沿象山港陆域内从事影响海洋环境活动的任何单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_28c97f0a803d_2 : Rule := ⟨"在象山港内从事航行、勘探、开发、生产、旅游、渔业、科学研究及其他活动，或者在沿象山港陆域内从事影响海洋环境活动的任何单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_28c97f0a803d_2 (e : Evidence) :
    review check_28c97f0a803d_2 e = .unmet ↔ gap check_28c97f0a803d_2 e :=
  gap_iff check_28c97f0a803d_2 e
example : tests check_28c97f0a803d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第三十一条（节选）　从事捕捞的单位和个人应当遵守最低可捕标准、渔具、网具、捕捞方法和禁渔期规定。
遵守执行核对
-/
def check_28c97f0a803d_31 : Rule := ⟨"从事捕捞的单位和个人", none, .observe, "最低可捕标准、渔具、网具、捕捞方法和禁渔期规定",
    "最低可捕标准、渔具、网具、捕捞方法和禁渔期规定", [], none⟩
theorem rule_28c97f0a803d_31 (e : Evidence) :
    review check_28c97f0a803d_31 e = .unmet ↔ gap check_28c97f0a803d_31 e :=
  gap_iff check_28c97f0a803d_31 e
example : tests check_28c97f0a803d_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
