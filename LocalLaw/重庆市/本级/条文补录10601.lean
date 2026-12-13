import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第十一条（节选）　在本级人大常委会主任因为健康情况不能工作或缺位时，由人大常委会主任会议提名，在人大常委会副主任中推选一人代理主任职务，直到主任恢复健康或者人民代表大会选出新的主任为止。
所列场合的承办核对
-/
def check_d247b3f1c772_11 : Rule :=
  ⟨"在本级人大常委会主任因为健康情况不能工作或缺位时", .atOccasion, "人大常委会主任会议提名，在人大常委会副主任中推选一人代理主任职务，直到主任恢复健康或者人民代表大会选出新的主任为止"⟩
theorem rule_d247b3f1c772_11 (e : Evidence) :
    review check_d247b3f1c772_11 e = .recorded ↔ e.scope check_d247b3f1c772_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d247b3f1c772_11 e = .yes ∧ e.office check_d247b3f1c772_11.handling = .yes ∧
      e.action check_d247b3f1c772_11.handling = .yes :=
  recorded_iff check_d247b3f1c772_11 e
example : tests check_d247b3f1c772_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第四十二条（节选）　在房屋征收公告和征收补偿方案确定的签约期限内，由区县（自治县）房屋征收部门与被征收人签订补偿协议。
明列事项的承办核对
-/
def check_5ece454ddfa6_42 : Rule :=
  ⟨"在房屋征收公告和征收补偿方案确定的签约期限内", .matter, "区县（自治县）房屋征收部门与被征收人签订补偿协议"⟩
theorem rule_5ece454ddfa6_42 (e : Evidence) :
    review check_5ece454ddfa6_42 e = .recorded ↔ e.scope check_5ece454ddfa6_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5ece454ddfa6_42 e = .yes ∧ e.office check_5ece454ddfa6_42.handling = .yes ∧
      e.action check_5ece454ddfa6_42.handling = .yes :=
  recorded_iff check_5ece454ddfa6_42 e
example : tests check_5ece454ddfa6_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第六十六条（节选）　已设立预购商品房抵押权预告登记的，在办理土地房屋权属转移登记时，原土地房屋预购商品房抵押权预告登记自动转为土地房屋抵押登记，由登记机构记载于不动产登记簿。
明列事项的承办核对
-/
def check_093e81c0475a_66 : Rule :=
  ⟨"已设立预购商品房抵押权预告登记的，在办理土地房屋权属转移登记时，原土地房屋预购商品房抵押权预告登记自动转为土地房屋抵押登记", .matter, "登记机构记载于不动产登记簿"⟩
theorem rule_093e81c0475a_66 (e : Evidence) :
    review check_093e81c0475a_66 e = .recorded ↔ e.scope check_093e81c0475a_66.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_093e81c0475a_66 e = .yes ∧ e.office check_093e81c0475a_66.handling = .yes ∧
      e.action check_093e81c0475a_66.handling = .yes :=
  recorded_iff check_093e81c0475a_66 e
example : tests check_093e81c0475a_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第三十三条（节选）　（二）在市、区县（自治县）人民政府批准的国土空间规划确定的城镇和村庄规划建设用地规模范围内，将农用地转为建设用地的，由市人民政府批准。
明示前提的承办核对
-/
def check_22e4e7aa1373_33 : Rule :=
  ⟨"（二）在市、区县（自治县）人民政府批准的国土空间规划确定的城镇和村庄规划建设用地规模范围内，将农用地转为建设用地的", .ifCase, "市人民政府批准"⟩
theorem rule_22e4e7aa1373_33 (e : Evidence) :
    review check_22e4e7aa1373_33 e = .recorded ↔ e.scope check_22e4e7aa1373_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_22e4e7aa1373_33 e = .yes ∧ e.office check_22e4e7aa1373_33.handling = .yes ∧
      e.action check_22e4e7aa1373_33.handling = .yes :=
  recorded_iff check_22e4e7aa1373_33 e
example : tests check_22e4e7aa1373_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第七十五条（节选）　开展法规集中清理，由市人民代表大会有关专门委员会和市人民代表大会常务委员会有关工作机构，根据各自职责范围对法规进行清理并提出意见。
明列事项的承办核对
-/
def check_6e1533977beb_75 : Rule :=
  ⟨"开展法规集中清理", .matter, "市人民代表大会有关专门委员会和市人民代表大会常务委员会有关工作机构，根据各自职责范围对法规进行清理并提出意见"⟩
theorem rule_6e1533977beb_75 (e : Evidence) :
    review check_6e1533977beb_75 e = .recorded ↔ e.scope check_6e1533977beb_75.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6e1533977beb_75 e = .yes ∧ e.office check_6e1533977beb_75.handling = .yes ∧
      e.action check_6e1533977beb_75.handling = .yes :=
  recorded_iff check_6e1533977beb_75 e
example : tests check_6e1533977beb_75 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第六十条（节选）　市、区县（自治县）人民代表大会代表向本级人民代表大会和本级人民代表大会常务委员会提出的建议、批评和意见，由本级人民代表大会常务委员会工作机构交有关机关、组织研究办理，并答复代表。
明列事项的承办核对
-/
def check_a75e051f3c19_60 : Rule :=
  ⟨"市、区县（自治县）人民代表大会代表向本级人民代表大会和本级人民代表大会常务委员会提出的建议、批评和意见", .matter, "本级人民代表大会常务委员会工作机构交有关机关、组织研究办理，并答复代表"⟩
theorem rule_a75e051f3c19_60 (e : Evidence) :
    review check_a75e051f3c19_60 e = .recorded ↔ e.scope check_a75e051f3c19_60.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a75e051f3c19_60 e = .yes ∧ e.office check_a75e051f3c19_60.handling = .yes ∧
      e.action check_a75e051f3c19_60.handling = .yes :=
  recorded_iff check_a75e051f3c19_60 e
example : tests check_a75e051f3c19_60 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第二十八条（节选）　村农民技术员的报酬，由村集体经济组织实行定额补助和区县（自治县）、乡、镇财政给予补助。
明列事项的承办核对
-/
def check_103868b70616_28 : Rule :=
  ⟨"村农民技术员的报酬", .matter, "村集体经济组织实行定额补助和区县（自治县）、乡、镇财政给予补助"⟩
theorem rule_103868b70616_28 (e : Evidence) :
    review check_103868b70616_28 e = .recorded ↔ e.scope check_103868b70616_28.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_103868b70616_28 e = .yes ∧ e.office check_103868b70616_28.handling = .yes ∧
      e.action check_103868b70616_28.handling = .yes :=
  recorded_iff check_103868b70616_28 e
example : tests check_103868b70616_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第八十三条（节选）　人大常委会听取的监督议题报告、审议意见，人民政府、监察委员会、人民法院或者人民检察院的审议意见研究处理情况报告或者执行决议情况的报告，由人大常委会有关工作机构向本级人大代表通报并向社会公布。
明列事项的承办核对
-/
def check_5da8a2c44507_83 : Rule :=
  ⟨"人大常委会听取的监督议题报告、审议意见，人民政府、监察委员会、人民法院或者人民检察院的审议意见研究处理情况报告或者执行决议情况的报告", .matter, "人大常委会有关工作机构向本级人大代表通报并向社会公布"⟩
theorem rule_5da8a2c44507_83 (e : Evidence) :
    review check_5da8a2c44507_83 e = .recorded ↔ e.scope check_5da8a2c44507_83.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5da8a2c44507_83 e = .yes ∧ e.office check_5da8a2c44507_83.handling = .yes ∧
      e.action check_5da8a2c44507_83.handling = .yes :=
  recorded_iff check_5da8a2c44507_83 e
example : tests check_5da8a2c44507_83 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第十条（节选）　农村移民在本区县（自治县）内安置的，由安置地农村集体经济组织与区县（自治县）移民行政部门或其委托的乡（镇）人民政府、街道办事处签订安置协议，区县（自治县）人民政府鉴证。
明示前提的承办核对
-/
def check_540e00300e52_10 : Rule :=
  ⟨"农村移民在本区县（自治县）内安置的", .ifCase, "安置地农村集体经济组织与区县（自治县）移民行政部门或其委托的乡（镇）人民政府、街道办事处签订安置协议，区县（自治县）人民政府鉴证"⟩
theorem rule_540e00300e52_10 (e : Evidence) :
    review check_540e00300e52_10 e = .recorded ↔ e.scope check_540e00300e52_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_540e00300e52_10 e = .yes ∧ e.office check_540e00300e52_10.handling = .yes ∧
      e.action check_540e00300e52_10.handling = .yes :=
  recorded_iff check_540e00300e52_10 e
example : tests check_540e00300e52_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第十六条（节选）　按规划新建的农村移民居民点的道路、供水、供电等基础设施，由乡（镇）或街道、村统一组织施工。
明列事项的承办核对
-/
def check_540e00300e52_16 : Rule :=
  ⟨"按规划新建的农村移民居民点的道路、供水、供电等基础设施", .matter, "乡（镇）或街道、村统一组织施工"⟩
theorem rule_540e00300e52_16 (e : Evidence) :
    review check_540e00300e52_16 e = .recorded ↔ e.scope check_540e00300e52_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_540e00300e52_16 e = .yes ∧ e.office check_540e00300e52_16.handling = .yes ∧
      e.action check_540e00300e52_16.handling = .yes :=
  recorded_iff check_540e00300e52_16 e
example : tests check_540e00300e52_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第十一条（节选）　基层工会具备法律规定的法人条件的，由市总工会确认其社团法人资格，颁发工会法人资格证书。
明示前提的承办核对
-/
def check_bbaa37f8d789_11 : Rule :=
  ⟨"基层工会具备法律规定的法人条件的", .ifCase, "市总工会确认其社团法人资格，颁发工会法人资格证书"⟩
theorem rule_bbaa37f8d789_11 (e : Evidence) :
    review check_bbaa37f8d789_11 e = .recorded ↔ e.scope check_bbaa37f8d789_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bbaa37f8d789_11 e = .yes ∧ e.office check_bbaa37f8d789_11.handling = .yes ∧
      e.action check_bbaa37f8d789_11.handling = .yes :=
  recorded_iff check_bbaa37f8d789_11 e
example : tests check_bbaa37f8d789_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第三十三条（节选）　依法设置的户外广告设施和发布的户外广告，因公共利益需要拆除，由城市管理主管部门、交通行政执法机构或者市场监督管理部门按照各自职责依法予以拆除。
明列事项的承办核对
-/
def check_48c03fe9e630_33 : Rule :=
  ⟨"依法设置的户外广告设施和发布的户外广告，因公共利益需要拆除", .matter, "城市管理主管部门、交通行政执法机构或者市场监督管理部门按照各自职责依法予以拆除"⟩
theorem rule_48c03fe9e630_33 (e : Evidence) :
    review check_48c03fe9e630_33 e = .recorded ↔ e.scope check_48c03fe9e630_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_48c03fe9e630_33 e = .yes ∧ e.office check_48c03fe9e630_33.handling = .yes ∧
      e.action check_48c03fe9e630_33.handling = .yes :=
  recorded_iff check_48c03fe9e630_33 e
example : tests check_48c03fe9e630_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第二十条（节选）　村民委员会成员候选人，由村党组织或者登记参加选举的村民提名推荐。
明列事项的承办核对
-/
def check_8932e57a0540_20 : Rule :=
  ⟨"村民委员会成员候选人", .matter, "村党组织或者登记参加选举的村民提名推荐"⟩
theorem rule_8932e57a0540_20 (e : Evidence) :
    review check_8932e57a0540_20 e = .recorded ↔ e.scope check_8932e57a0540_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8932e57a0540_20 e = .yes ∧ e.office check_8932e57a0540_20.handling = .yes ∧
      e.action check_8932e57a0540_20.handling = .yes :=
  recorded_iff check_8932e57a0540_20 e
example : tests check_8932e57a0540_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第二十七条（节选）　征收、征用林地需要伐除的林木，由原林地经营单位或个人向区县（自治县、市）林业主管部门申办采伐许可证，纳入年森林采伐限额。
明列事项的承办核对
-/
def check_2e959ad86fb5_27 : Rule :=
  ⟨"征收、征用林地需要伐除的林木", .matter, "原林地经营单位或个人向区县（自治县、市）林业主管部门申办采伐许可证，纳入年森林采伐限额"⟩
theorem rule_2e959ad86fb5_27 (e : Evidence) :
    review check_2e959ad86fb5_27 e = .recorded ↔ e.scope check_2e959ad86fb5_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2e959ad86fb5_27 e = .yes ∧ e.office check_2e959ad86fb5_27.handling = .yes ∧
      e.action check_2e959ad86fb5_27.handling = .yes :=
  recorded_iff check_2e959ad86fb5_27 e
example : tests check_2e959ad86fb5_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第二十七条（节选）　通用机场选址报告报市交通主管部门初步审查后，由项目投资人或者项目法人向民用航空管理部门提出审查申请。
所列节点之后的承办核对
-/
def check_aeaff8dfa986_27 : Rule :=
  ⟨"通用机场选址报告报市交通主管部门初步审查后", .later, "项目投资人或者项目法人向民用航空管理部门提出审查申请"⟩
theorem rule_aeaff8dfa986_27 (e : Evidence) :
    review check_aeaff8dfa986_27 e = .recorded ↔ e.scope check_aeaff8dfa986_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_aeaff8dfa986_27 e = .yes ∧ e.office check_aeaff8dfa986_27.handling = .yes ∧
      e.action check_aeaff8dfa986_27.handling = .yes :=
  recorded_iff check_aeaff8dfa986_27 e
example : tests check_aeaff8dfa986_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第十五条（节选）　（二）相关设施建设在后的，由设施管理部门或者设施经营单位负责设置、管理和维护。
明示前提的承办核对
-/
def check_a86ce9b2de09_15 : Rule :=
  ⟨"（二）相关设施建设在后的", .ifCase, "设施管理部门或者设施经营单位负责设置、管理和维护"⟩
theorem rule_a86ce9b2de09_15 (e : Evidence) :
    review check_a86ce9b2de09_15 e = .recorded ↔ e.scope check_a86ce9b2de09_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a86ce9b2de09_15 e = .yes ∧ e.office check_a86ce9b2de09_15.handling = .yes ∧
      e.action check_a86ce9b2de09_15.handling = .yes :=
  recorded_iff check_a86ce9b2de09_15 e
example : tests check_a86ce9b2de09_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
