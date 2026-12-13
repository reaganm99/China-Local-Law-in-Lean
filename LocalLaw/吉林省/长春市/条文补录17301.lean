import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第二条（节选）　本条例所称农业技术推广，是指通过试验、示范、引进、培训、指导以及咨询服务等，把农业技术普及应用于农业生产的产前、产中、产后全过程的活动。
地方用语在完整释义下的个案归类
-/
def check_f2cfa542b52f_2 : Rule :=
  ⟨"农业技术推广", "通过试验、示范、引进、培训、指导以及咨询服务等，把农业技术普及应用于农业生产的产前、产中、产后全过程的活动"⟩
theorem rule_f2cfa542b52f_2 (e : Review) :
    assess check_f2cfa542b52f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f2cfa542b52f_2.term = .yes ∧
      ((e.description check_f2cfa542b52f_2.meaning = .yes ∧ e.usage check_f2cfa542b52f_2.term = .no) ∨
       (e.description check_f2cfa542b52f_2.meaning = .no ∧ e.usage check_f2cfa542b52f_2.term = .yes)) :=
  conflict_iff check_f2cfa542b52f_2 e
example : tests check_f2cfa542b52f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第三条（节选）　本规定所称的法规是指市人民代表大会（以下简称代表大会）和市人民代表大会常务委员会（以下简称常务委员会）制定，报经吉林省人民代表大会常务委员会（以下简称省人大常委会）批准，在本市行政区域内实施的具有法律效力的规范性文件。
地方用语在完整释义下的个案归类
-/
def check_3808b0159140_3 : Rule :=
  ⟨"法规", "市人民代表大会（以下简称代表大会）和市人民代表大会常务委员会（以下简称常务委员会）制定，报经吉林省人民代表大会常务委员会（以下简称省人大常委会）批准，在本市行政区域内实施的具有法律效力的规范性文件"⟩
theorem rule_3808b0159140_3 (e : Review) :
    assess check_3808b0159140_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3808b0159140_3.term = .yes ∧
      ((e.description check_3808b0159140_3.meaning = .yes ∧ e.usage check_3808b0159140_3.term = .no) ∨
       (e.description check_3808b0159140_3.meaning = .no ∧ e.usage check_3808b0159140_3.term = .yes)) :=
  conflict_iff check_3808b0159140_3 e
example : tests check_3808b0159140_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第十九条（节选）　本条例所称危险房屋，是指结构已严重损坏或者承重构件已属于危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋。
地方用语在完整释义下的个案归类
-/
def check_f9676546c285_19 : Rule :=
  ⟨"危险房屋", "结构已严重损坏或者承重构件已属于危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋"⟩
theorem rule_f9676546c285_19 (e : Review) :
    assess check_f9676546c285_19 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f9676546c285_19.term = .yes ∧
      ((e.description check_f9676546c285_19.meaning = .yes ∧ e.usage check_f9676546c285_19.term = .no) ∨
       (e.description check_f9676546c285_19.meaning = .no ∧ e.usage check_f9676546c285_19.term = .yes)) :=
  conflict_iff check_f9676546c285_19 e
example : tests check_f9676546c285_19 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第三条（节选）　本条例所称档案安全保护，是指为档案存储和利用创造适宜的环境，采用的保护设施和采取的保护措施。
地方用语在完整释义下的个案归类
-/
def check_9ee2f44c6a15_3 : Rule :=
  ⟨"档案安全保护", "为档案存储和利用创造适宜的环境，采用的保护设施和采取的保护措施"⟩
theorem rule_9ee2f44c6a15_3 (e : Review) :
    assess check_9ee2f44c6a15_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9ee2f44c6a15_3.term = .yes ∧
      ((e.description check_9ee2f44c6a15_3.meaning = .yes ∧ e.usage check_9ee2f44c6a15_3.term = .no) ∨
       (e.description check_9ee2f44c6a15_3.meaning = .no ∧ e.usage check_9ee2f44c6a15_3.term = .yes)) :=
  conflict_iff check_9ee2f44c6a15_3 e
example : tests check_9ee2f44c6a15_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第四条（节选）　本条例所称档案征集，是指本市各级国家档案馆（以下简称档案馆）在本行政区域内，将流散在社会的对国家和社会具有保存价值或者应当保密的档案收集进馆的行为。
地方用语在完整释义下的个案归类
-/
def check_7edb59493f97_4 : Rule :=
  ⟨"档案征集", "本市各级国家档案馆（以下简称档案馆）在本行政区域内，将流散在社会的对国家和社会具有保存价值或者应当保密的档案收集进馆的行为"⟩
theorem rule_7edb59493f97_4 (e : Review) :
    assess check_7edb59493f97_4 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7edb59493f97_4.term = .yes ∧
      ((e.description check_7edb59493f97_4.meaning = .yes ∧ e.usage check_7edb59493f97_4.term = .no) ∨
       (e.description check_7edb59493f97_4.meaning = .no ∧ e.usage check_7edb59493f97_4.term = .yes)) :=
  conflict_iff check_7edb59493f97_4 e
example : tests check_7edb59493f97_4 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第三条（节选）　本条例所称院前医疗急救机构是指急救中心和急救站（点）。
地方用语在完整释义下的个案归类
-/
def check_ce4d30c74586_3 : Rule :=
  ⟨"院前医疗急救机构", "急救中心和急救站（点）"⟩
theorem rule_ce4d30c74586_3 (e : Review) :
    assess check_ce4d30c74586_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ce4d30c74586_3.term = .yes ∧
      ((e.description check_ce4d30c74586_3.meaning = .yes ∧ e.usage check_ce4d30c74586_3.term = .no) ∨
       (e.description check_ce4d30c74586_3.meaning = .no ∧ e.usage check_ce4d30c74586_3.term = .yes)) :=
  conflict_iff check_ce4d30c74586_3 e
example : tests check_ce4d30c74586_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第四十八条（节选）　本条例所称城市公共供水，是指城市自来水企业以公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水。
地方用语在完整释义下的个案归类
-/
def check_3cc866b87cd9_48 : Rule :=
  ⟨"城市公共供水", "城市自来水企业以公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水"⟩
theorem rule_3cc866b87cd9_48 (e : Review) :
    assess check_3cc866b87cd9_48 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3cc866b87cd9_48.term = .yes ∧
      ((e.description check_3cc866b87cd9_48.meaning = .yes ∧ e.usage check_3cc866b87cd9_48.term = .no) ∨
       (e.description check_3cc866b87cd9_48.meaning = .no ∧ e.usage check_3cc866b87cd9_48.term = .yes)) :=
  conflict_iff check_3cc866b87cd9_48 e
example : tests check_3cc866b87cd9_48 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
