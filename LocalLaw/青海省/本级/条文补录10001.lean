import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第三十二条（节选）　工资集体合同有效期限一般为一年，期满前六十日内，双方应当依照本条例规定的程序重新启动工资集体协商。
义务限定核对·依据或标准
-/
def check_2e4dd505878b_32 : Rule :=
  ⟨"工资集体合同有效期限一般为一年，期满前六十日内，双方应当", .basis, "依照本条例规定的程序重新启动工资集体协商"⟩
theorem rule_2e4dd505878b_32 (e : Evidence) :
    (review check_2e4dd505878b_32 e = .matched ↔
      e.scope check_2e4dd505878b_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_2e4dd505878b_32.conduct = .yes ∧ e.qualification check_2e4dd505878b_32.aspect check_2e4dd505878b_32.conduct = .yes) ∧
    (review check_2e4dd505878b_32 e = .wrongQualification ↔
      e.scope check_2e4dd505878b_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_2e4dd505878b_32.conduct = .yes ∧ e.qualification check_2e4dd505878b_32.aspect check_2e4dd505878b_32.conduct = .no) :=
  outcomes check_2e4dd505878b_32 e
example : tests check_2e4dd505878b_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第四条（节选）　促进民族团结进步应当践行社会主义核心价值观，加强各民族交往交流交融，牢固树立汉族离不开少数民族、少数民族离不开汉族、各少数民族之间也相互离不开的思想，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，铸牢中华民族共同体意识。
义务限定核对·原则要求
-/
def check_6692b44af5fb_4 : Rule :=
  ⟨"促进民族团结进步应当", .principle, "践行社会主义核心价值观，加强各民族交往交流交融，牢固树立汉族离不开少数民族、少数民族离不开汉族、各少数民族之间也相互离不开的思想，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，铸牢中华民族共同体意识"⟩
theorem rule_6692b44af5fb_4 (e : Evidence) :
    (review check_6692b44af5fb_4 e = .matched ↔
      e.scope check_6692b44af5fb_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_6692b44af5fb_4.conduct = .yes ∧ e.qualification check_6692b44af5fb_4.aspect check_6692b44af5fb_4.conduct = .yes) ∧
    (review check_6692b44af5fb_4 e = .wrongQualification ↔
      e.scope check_6692b44af5fb_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_6692b44af5fb_4.conduct = .yes ∧ e.qualification check_6692b44af5fb_4.aspect check_6692b44af5fb_4.conduct = .no) :=
  outcomes check_6692b44af5fb_4 e
example : tests check_6692b44af5fb_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第六条（节选）　代表议案应当在大会主席团决定的议案截止时间之前提出。
义务限定核对·时间地点或场合
-/
def check_19b73bc83fbb_6 : Rule :=
  ⟨"代表议案应当", .occasion, "在大会主席团决定的议案截止时间之前提出"⟩
theorem rule_19b73bc83fbb_6 (e : Evidence) :
    (review check_19b73bc83fbb_6 e = .matched ↔
      e.scope check_19b73bc83fbb_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_19b73bc83fbb_6.conduct = .yes ∧ e.qualification check_19b73bc83fbb_6.aspect check_19b73bc83fbb_6.conduct = .yes) ∧
    (review check_19b73bc83fbb_6 e = .wrongQualification ↔
      e.scope check_19b73bc83fbb_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_19b73bc83fbb_6.conduct = .yes ∧ e.qualification check_19b73bc83fbb_6.aspect check_19b73bc83fbb_6.conduct = .no) :=
  outcomes check_19b73bc83fbb_6 e
example : tests check_19b73bc83fbb_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第九条（节选）　经主席团审议决定列入本次大会议程的代表议案，议案领衔人应当向大会全体会议作关于议案的说明。
义务限定核对·接收方
-/
def check_19b73bc83fbb_9 : Rule :=
  ⟨"经主席团审议决定列入本次大会议程的代表议案，议案领衔人应当", .recipient, "向大会全体会议作关于议案的说明"⟩
theorem rule_19b73bc83fbb_9 (e : Evidence) :
    (review check_19b73bc83fbb_9 e = .matched ↔
      e.scope check_19b73bc83fbb_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_19b73bc83fbb_9.conduct = .yes ∧ e.qualification check_19b73bc83fbb_9.aspect check_19b73bc83fbb_9.conduct = .yes) ∧
    (review check_19b73bc83fbb_9 e = .wrongQualification ↔
      e.scope check_19b73bc83fbb_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_19b73bc83fbb_9.conduct = .yes ∧ e.qualification check_19b73bc83fbb_9.aspect check_19b73bc83fbb_9.conduct = .no) :=
  outcomes check_19b73bc83fbb_9 e
example : tests check_19b73bc83fbb_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第五条（节选）　常务委员会行使监督职权的情况,应当向本级人民代表大会报告和向社会公开，接受监督。
义务限定核对·接收方
-/
def check_29cdf146ee94_5 : Rule :=
  ⟨"常务委员会行使监督职权的情况,应当", .recipient, "向本级人民代表大会报告和向社会公开，接受监督"⟩
theorem rule_29cdf146ee94_5 (e : Evidence) :
    (review check_29cdf146ee94_5 e = .matched ↔
      e.scope check_29cdf146ee94_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_29cdf146ee94_5.conduct = .yes ∧ e.qualification check_29cdf146ee94_5.aspect check_29cdf146ee94_5.conduct = .yes) ∧
    (review check_29cdf146ee94_5 e = .wrongQualification ↔
      e.scope check_29cdf146ee94_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_29cdf146ee94_5.conduct = .yes ∧ e.qualification check_29cdf146ee94_5.aspect check_29cdf146ee94_5.conduct = .no) :=
  outcomes check_29cdf146ee94_5 e
example : tests check_29cdf146ee94_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第五十一条（节选）　撤职案应当以书面形式提出，写明撤职的对象和理由，并提供有关材料。
义务限定核对·行为方式
-/
def check_29cdf146ee94_51 : Rule :=
  ⟨"撤职案应当", .means, "以书面形式提出，写明撤职的对象和理由，并提供有关材料"⟩
theorem rule_29cdf146ee94_51 (e : Evidence) :
    (review check_29cdf146ee94_51 e = .matched ↔
      e.scope check_29cdf146ee94_51.context = .yes ∧ e.linked = .yes ∧
      e.action check_29cdf146ee94_51.conduct = .yes ∧ e.qualification check_29cdf146ee94_51.aspect check_29cdf146ee94_51.conduct = .yes) ∧
    (review check_29cdf146ee94_51 e = .wrongQualification ↔
      e.scope check_29cdf146ee94_51.context = .yes ∧ e.linked = .yes ∧
      e.action check_29cdf146ee94_51.conduct = .yes ∧ e.qualification check_29cdf146ee94_51.aspect check_29cdf146ee94_51.conduct = .no) :=
  outcomes check_29cdf146ee94_51 e
example : tests check_29cdf146ee94_51 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第二条（节选）　居民委员会是自我管理、自我教育、自我服务的基层群众性自治组织，其活动应当在法律、法规规定的范围内进行。
义务限定核对·时间地点或场合
-/
def check_2e3d8934cd13_2 : Rule :=
  ⟨"居民委员会是自我管理、自我教育、自我服务的基层群众性自治组织，其活动应当", .occasion, "在法律、法规规定的范围内进行"⟩
theorem rule_2e3d8934cd13_2 (e : Evidence) :
    (review check_2e3d8934cd13_2 e = .matched ↔
      e.scope check_2e3d8934cd13_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_2e3d8934cd13_2.conduct = .yes ∧ e.qualification check_2e3d8934cd13_2.aspect check_2e3d8934cd13_2.conduct = .yes) ∧
    (review check_2e3d8934cd13_2 e = .wrongQualification ↔
      e.scope check_2e3d8934cd13_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_2e3d8934cd13_2.conduct = .yes ∧ e.qualification check_2e3d8934cd13_2.aspect check_2e3d8934cd13_2.conduct = .no) :=
  outcomes check_2e3d8934cd13_2 e
example : tests check_2e3d8934cd13_2 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第十七条（节选）　土地、房产等权属证书，所采用的数据和附图必须由具备相应资质的测绘单位按照国家规定的技术规范测制。
义务限定核对·实施方
-/
def check_21a7bf31c675_17 : Rule :=
  ⟨"土地、房产等权属证书，所采用的数据和附图必须", .executor, "由具备相应资质的测绘单位按照国家规定的技术规范测制"⟩
theorem rule_21a7bf31c675_17 (e : Evidence) :
    (review check_21a7bf31c675_17 e = .matched ↔
      e.scope check_21a7bf31c675_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_21a7bf31c675_17.conduct = .yes ∧ e.qualification check_21a7bf31c675_17.aspect check_21a7bf31c675_17.conduct = .yes) ∧
    (review check_21a7bf31c675_17 e = .wrongQualification ↔
      e.scope check_21a7bf31c675_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_21a7bf31c675_17.conduct = .yes ∧ e.qualification check_21a7bf31c675_17.aspect check_21a7bf31c675_17.conduct = .no) :=
  outcomes check_21a7bf31c675_17 e
example : tests check_21a7bf31c675_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第二条（节选）　凡在本省行政区域内从事矿产资源勘探，矿山工程设计，矿山建设、生产、闭坑等矿产资源开采活动的单位和个人，必须遵守本办法。
义务限定核对·依据或标准
-/
def check_92ee84967417_2 : Rule :=
  ⟨"凡在本省行政区域内从事矿产资源勘探，矿山工程设计，矿山建设、生产、闭坑等矿产资源开采活动的单位和个人，必须", .basis, "遵守本办法"⟩
theorem rule_92ee84967417_2 (e : Evidence) :
    (review check_92ee84967417_2 e = .matched ↔
      e.scope check_92ee84967417_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_92ee84967417_2.conduct = .yes ∧ e.qualification check_92ee84967417_2.aspect check_92ee84967417_2.conduct = .yes) ∧
    (review check_92ee84967417_2 e = .wrongQualification ↔
      e.scope check_92ee84967417_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_92ee84967417_2.conduct = .yes ∧ e.qualification check_92ee84967417_2.aspect check_92ee84967417_2.conduct = .no) :=
  outcomes check_92ee84967417_2 e
example : tests check_92ee84967417_2 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第十二条（节选）　县级以上红十字会应当将财政资金、社会捐赠资金和物资实行专账核算，专款专用，分类管理。
义务限定核对·处置对象
-/
def check_47495c5b81e5_12 : Rule :=
  ⟨"县级以上红十字会应当", .subjectMatter, "将财政资金、社会捐赠资金和物资实行专账核算，专款专用，分类管理"⟩
theorem rule_47495c5b81e5_12 (e : Evidence) :
    (review check_47495c5b81e5_12 e = .matched ↔
      e.scope check_47495c5b81e5_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_47495c5b81e5_12.conduct = .yes ∧ e.qualification check_47495c5b81e5_12.aspect check_47495c5b81e5_12.conduct = .yes) ∧
    (review check_47495c5b81e5_12 e = .wrongQualification ↔
      e.scope check_47495c5b81e5_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_47495c5b81e5_12.conduct = .yes ∧ e.qualification check_47495c5b81e5_12.aspect check_47495c5b81e5_12.conduct = .no) :=
  outcomes check_47495c5b81e5_12 e
example : tests check_47495c5b81e5_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第二条（节选）　凡在本省行政区域内举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》和本办法。
义务限定核对·依据或标准
-/
def check_50a0708a700a_2 : Rule :=
  ⟨"凡在本省行政区域内举行集会、游行、示威，必须", .basis, "遵守《中华人民共和国集会游行示威法》和本办法"⟩
theorem rule_50a0708a700a_2 (e : Evidence) :
    (review check_50a0708a700a_2 e = .matched ↔
      e.scope check_50a0708a700a_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_50a0708a700a_2.conduct = .yes ∧ e.qualification check_50a0708a700a_2.aspect check_50a0708a700a_2.conduct = .yes) ∧
    (review check_50a0708a700a_2 e = .wrongQualification ↔
      e.scope check_50a0708a700a_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_50a0708a700a_2.conduct = .yes ∧ e.qualification check_50a0708a700a_2.aspect check_50a0708a700a_2.conduct = .no) :=
  outcomes check_50a0708a700a_2 e
example : tests check_50a0708a700a_2 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第四条（节选）　实施河长制湖长制应当坚持生态优先、绿色发展，党政领导、部门联动，问题导向、因地制宜，强化监督、严格考核的原则。
义务限定核对·原则要求
-/
def check_64ca5f05315d_4 : Rule :=
  ⟨"实施河长制湖长制应当", .principle, "坚持生态优先、绿色发展，党政领导、部门联动，问题导向、因地制宜，强化监督、严格考核的原则"⟩
theorem rule_64ca5f05315d_4 (e : Evidence) :
    (review check_64ca5f05315d_4 e = .matched ↔
      e.scope check_64ca5f05315d_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_64ca5f05315d_4.conduct = .yes ∧ e.qualification check_64ca5f05315d_4.aspect check_64ca5f05315d_4.conduct = .yes) ∧
    (review check_64ca5f05315d_4 e = .wrongQualification ↔
      e.scope check_64ca5f05315d_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_64ca5f05315d_4.conduct = .yes ∧ e.qualification check_64ca5f05315d_4.aspect check_64ca5f05315d_4.conduct = .no) :=
  outcomes check_64ca5f05315d_4 e
example : tests check_64ca5f05315d_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第三十一条（节选）　经两次选举还不足的名额应当在三个月内再行选举。
义务限定核对·时间地点或场合
-/
def check_a93a589f7836_31 : Rule :=
  ⟨"经两次选举还不足的名额应当", .occasion, "在三个月内再行选举"⟩
theorem rule_a93a589f7836_31 (e : Evidence) :
    (review check_a93a589f7836_31 e = .matched ↔
      e.scope check_a93a589f7836_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_a93a589f7836_31.conduct = .yes ∧ e.qualification check_a93a589f7836_31.aspect check_a93a589f7836_31.conduct = .yes) ∧
    (review check_a93a589f7836_31 e = .wrongQualification ↔
      e.scope check_a93a589f7836_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_a93a589f7836_31.conduct = .yes ∧ e.qualification check_a93a589f7836_31.aspect check_a93a589f7836_31.conduct = .no) :=
  outcomes check_a93a589f7836_31 e
example : tests check_a93a589f7836_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第二十七条（节选）　地震小区划图应当作为当地一般建设工程抗震设防要求的依据。
义务限定核对·用途限定
-/
def check_53400582515a_27 : Rule :=
  ⟨"地震小区划图应当", .purpose, "作为当地一般建设工程抗震设防要求的依据"⟩
theorem rule_53400582515a_27 (e : Evidence) :
    (review check_53400582515a_27 e = .matched ↔
      e.scope check_53400582515a_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_53400582515a_27.conduct = .yes ∧ e.qualification check_53400582515a_27.aspect check_53400582515a_27.conduct = .yes) ∧
    (review check_53400582515a_27 e = .wrongQualification ↔
      e.scope check_53400582515a_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_53400582515a_27.conduct = .yes ∧ e.qualification check_53400582515a_27.aspect check_53400582515a_27.conduct = .no) :=
  outcomes check_53400582515a_27 e
example : tests check_53400582515a_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第十六条（节选）　食品小作坊应当在生产经营场所醒目位置悬挂营业执照、食品小作坊许可证、食品安全承诺书、从业人员健康证明和使用的食品添加剂目录。
义务限定核对·时间地点或场合
-/
def check_356f829d330f_16 : Rule :=
  ⟨"食品小作坊应当", .occasion, "在生产经营场所醒目位置悬挂营业执照、食品小作坊许可证、食品安全承诺书、从业人员健康证明和使用的食品添加剂目录"⟩
theorem rule_356f829d330f_16 (e : Evidence) :
    (review check_356f829d330f_16 e = .matched ↔
      e.scope check_356f829d330f_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_356f829d330f_16.conduct = .yes ∧ e.qualification check_356f829d330f_16.aspect check_356f829d330f_16.conduct = .yes) ∧
    (review check_356f829d330f_16 e = .wrongQualification ↔
      e.scope check_356f829d330f_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_356f829d330f_16.conduct = .yes ∧ e.qualification check_356f829d330f_16.aspect check_356f829d330f_16.conduct = .no) :=
  outcomes check_356f829d330f_16 e
example : tests check_356f829d330f_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第三十一条（节选）　经过人工收费车道驶入高速公路的车辆应当在入口处领取通行凭证，在出口处交回通行凭证。
义务限定核对·时间地点或场合
-/
def check_32250ed8d37c_31 : Rule :=
  ⟨"经过人工收费车道驶入高速公路的车辆应当", .occasion, "在入口处领取通行凭证，在出口处交回通行凭证"⟩
theorem rule_32250ed8d37c_31 (e : Evidence) :
    (review check_32250ed8d37c_31 e = .matched ↔
      e.scope check_32250ed8d37c_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_32250ed8d37c_31.conduct = .yes ∧ e.qualification check_32250ed8d37c_31.aspect check_32250ed8d37c_31.conduct = .yes) ∧
    (review check_32250ed8d37c_31 e = .wrongQualification ↔
      e.scope check_32250ed8d37c_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_32250ed8d37c_31.conduct = .yes ∧ e.qualification check_32250ed8d37c_31.aspect check_32250ed8d37c_31.conduct = .no) :=
  outcomes check_32250ed8d37c_31 e
example : tests check_32250ed8d37c_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
