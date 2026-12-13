import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第二条（节选）　本条例所称农业生态环境，是指农业生物赖以生存和繁衍的各种天然的和人工改造的环境要素的总体，包括土壤、水体、大气和生物等。
地方用语在完整释义下的个案归类
-/
def check_41386f0ad75b_2 : Rule :=
  ⟨"农业生态环境", "农业生物赖以生存和繁衍的各种天然的和人工改造的环境要素的总体，包括土壤、水体、大气和生物等"⟩
theorem rule_41386f0ad75b_2 (e : Review) :
    assess check_41386f0ad75b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_41386f0ad75b_2.term = .yes ∧
      ((e.description check_41386f0ad75b_2.meaning = .yes ∧ e.usage check_41386f0ad75b_2.term = .no) ∨
       (e.description check_41386f0ad75b_2.meaning = .no ∧ e.usage check_41386f0ad75b_2.term = .yes)) :=
  conflict_iff check_41386f0ad75b_2 e
example : tests check_41386f0ad75b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第三条（节选）　本办法所称农业技术推广，是指通过试验、示范、培训、指导以及咨询服务等，把农业技术普及应用于农业产前、产中、产后全过程的活动。
地方用语在完整释义下的个案归类
-/
def check_071f394fdd6b_3 : Rule :=
  ⟨"农业技术推广", "通过试验、示范、培训、指导以及咨询服务等，把农业技术普及应用于农业产前、产中、产后全过程的活动"⟩
theorem rule_071f394fdd6b_3 (e : Review) :
    assess check_071f394fdd6b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_071f394fdd6b_3.term = .yes ∧
      ((e.description check_071f394fdd6b_3.meaning = .yes ∧ e.usage check_071f394fdd6b_3.term = .no) ∨
       (e.description check_071f394fdd6b_3.meaning = .no ∧ e.usage check_071f394fdd6b_3.term = .yes)) :=
  conflict_iff check_071f394fdd6b_3 e
example : tests check_071f394fdd6b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第二条（节选）　本办法所称农村土地，是指农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地、养殖水面和荒山、荒沟、荒丘、荒滩，以及其他依法用于农业的土地。
地方用语在完整释义下的个案归类
-/
def check_f13257741bc5_2 : Rule :=
  ⟨"农村土地", "农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地、养殖水面和荒山、荒沟、荒丘、荒滩，以及其他依法用于农业的土地"⟩
theorem rule_f13257741bc5_2 (e : Review) :
    assess check_f13257741bc5_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f13257741bc5_2.term = .yes ∧
      ((e.description check_f13257741bc5_2.meaning = .yes ∧ e.usage check_f13257741bc5_2.term = .no) ∨
       (e.description check_f13257741bc5_2.meaning = .no ∧ e.usage check_f13257741bc5_2.term = .yes)) :=
  conflict_iff check_f13257741bc5_2 e
example : tests check_f13257741bc5_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第六十条（节选）　本办法所称危险废物，是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的固体废物。
地方用语在完整释义下的个案归类
-/
def check_0f9032ecef29_60 : Rule :=
  ⟨"危险废物", "列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的固体废物"⟩
theorem rule_0f9032ecef29_60 (e : Review) :
    assess check_0f9032ecef29_60 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0f9032ecef29_60.term = .yes ∧
      ((e.description check_0f9032ecef29_60.meaning = .yes ∧ e.usage check_0f9032ecef29_60.term = .no) ∨
       (e.description check_0f9032ecef29_60.meaning = .no ∧ e.usage check_0f9032ecef29_60.term = .yes)) :=
  conflict_iff check_0f9032ecef29_60 e
example : tests check_0f9032ecef29_60 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第二条（节选）　本条例所称工业企业（以下简称企业）技术进步，是指企业通过研究开发和采用先进的技术、工艺、设备、材料、管理，进行的技术创新、技术改造、技术引进、技术推广等活动。
地方用语在完整释义下的个案归类
-/
def check_0eb8de38e23c_2 : Rule :=
  ⟨"工业企业（以下简称企业）技术进步", "企业通过研究开发和采用先进的技术、工艺、设备、材料、管理，进行的技术创新、技术改造、技术引进、技术推广等活动"⟩
theorem rule_0eb8de38e23c_2 (e : Review) :
    assess check_0eb8de38e23c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0eb8de38e23c_2.term = .yes ∧
      ((e.description check_0eb8de38e23c_2.meaning = .yes ∧ e.usage check_0eb8de38e23c_2.term = .no) ∨
       (e.description check_0eb8de38e23c_2.meaning = .no ∧ e.usage check_0eb8de38e23c_2.term = .yes)) :=
  conflict_iff check_0eb8de38e23c_2 e
example : tests check_0eb8de38e23c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第二条（节选）　本规定所称长三角区域社会保障卡居民服务一卡通（以下简称长三角一卡通），是指在长三角区域内，以中华人民共和国社会保障卡（以下简称社会保障卡）作为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域，实现一卡多用、跨省通用。
地方用语在完整释义下的个案归类
-/
def check_8762c8b02065_2 : Rule :=
  ⟨"长三角区域社会保障卡居民服务一卡通（以下简称长三角一卡通）", "在长三角区域内，以中华人民共和国社会保障卡（以下简称社会保障卡）作为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域，实现一卡多用、跨省通用"⟩
theorem rule_8762c8b02065_2 (e : Review) :
    assess check_8762c8b02065_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8762c8b02065_2.term = .yes ∧
      ((e.description check_8762c8b02065_2.meaning = .yes ∧ e.usage check_8762c8b02065_2.term = .no) ∨
       (e.description check_8762c8b02065_2.meaning = .no ∧ e.usage check_8762c8b02065_2.term = .yes)) :=
  conflict_iff check_8762c8b02065_2 e
example : tests check_8762c8b02065_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第三十条（节选）　本条例所称危险房屋，是指结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋。
地方用语在完整释义下的个案归类
-/
def check_79468768a60d_30 : Rule :=
  ⟨"危险房屋", "结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋"⟩
theorem rule_79468768a60d_30 (e : Review) :
    assess check_79468768a60d_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_79468768a60d_30.term = .yes ∧
      ((e.description check_79468768a60d_30.meaning = .yes ∧ e.usage check_79468768a60d_30.term = .no) ∨
       (e.description check_79468768a60d_30.meaning = .no ∧ e.usage check_79468768a60d_30.term = .yes)) :=
  conflict_iff check_79468768a60d_30 e
example : tests check_79468768a60d_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第二条（节选）　本条例所称自然保护区，是指对有代表性的自然生态系统、珍稀濒危野生动植物物种的天然集中分布区、有特殊意义的自然遗迹等保护对象所在的陆地、陆地水体，依法划出一定面积予以特殊保护和管理的区域。
地方用语在完整释义下的个案归类
-/
def check_49216ee8e179_2 : Rule :=
  ⟨"自然保护区", "对有代表性的自然生态系统、珍稀濒危野生动植物物种的天然集中分布区、有特殊意义的自然遗迹等保护对象所在的陆地、陆地水体，依法划出一定面积予以特殊保护和管理的区域"⟩
theorem rule_49216ee8e179_2 (e : Review) :
    assess check_49216ee8e179_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_49216ee8e179_2.term = .yes ∧
      ((e.description check_49216ee8e179_2.meaning = .yes ∧ e.usage check_49216ee8e179_2.term = .no) ∨
       (e.description check_49216ee8e179_2.meaning = .no ∧ e.usage check_49216ee8e179_2.term = .yes)) :=
  conflict_iff check_49216ee8e179_2 e
example : tests check_49216ee8e179_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第二条（节选）　本条例所称见义勇为，是指在法定职责、法定义务和约定义务之外，为保护国家利益、社会公共利益或者他人人身财产安全，制止正在发生的违法犯罪或者实施救人、抢险、救灾等行为。
地方用语在完整释义下的个案归类
-/
def check_24a5bc6495e9_2 : Rule :=
  ⟨"见义勇为", "在法定职责、法定义务和约定义务之外，为保护国家利益、社会公共利益或者他人人身财产安全，制止正在发生的违法犯罪或者实施救人、抢险、救灾等行为"⟩
theorem rule_24a5bc6495e9_2 (e : Review) :
    assess check_24a5bc6495e9_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_24a5bc6495e9_2.term = .yes ∧
      ((e.description check_24a5bc6495e9_2.meaning = .yes ∧ e.usage check_24a5bc6495e9_2.term = .no) ∨
       (e.description check_24a5bc6495e9_2.meaning = .no ∧ e.usage check_24a5bc6495e9_2.term = .yes)) :=
  conflict_iff check_24a5bc6495e9_2 e
example : tests check_24a5bc6495e9_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第三条（节选）　本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。
地方用语在完整释义下的个案归类
-/
def check_68013b865e6c_3 : Rule :=
  ⟨"非物质文化遗产", "各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所"⟩
theorem rule_68013b865e6c_3 (e : Review) :
    assess check_68013b865e6c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_68013b865e6c_3.term = .yes ∧
      ((e.description check_68013b865e6c_3.meaning = .yes ∧ e.usage check_68013b865e6c_3.term = .no) ∨
       (e.description check_68013b865e6c_3.meaning = .no ∧ e.usage check_68013b865e6c_3.term = .yes)) :=
  conflict_iff check_68013b865e6c_3 e
example : tests check_68013b865e6c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
