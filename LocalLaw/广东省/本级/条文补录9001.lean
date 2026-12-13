import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第五十二条（节选）　南沙应当创新招商引资方式和激励机制，鼓励通过股权投资基金、政府投资基金等方式引进社会资本，
列明手段与对应事项核对
-/
def check_c761efce7b55_52 : Rule :=
  ⟨"南沙应当创新招商引资方式和激励机制，鼓励通过", ["股权投资基金", "政府投资基金"], "方式", "引进社会资本"⟩
theorem rule_c761efce7b55_52 (e : Evidence) :
    review check_c761efce7b55_52 e = .listed ↔ matched check_c761efce7b55_52 e :=
  listed_iff check_c761efce7b55_52 e
example : tests check_c761efce7b55_52 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第二十二条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频、电子化报到等方式为代表履职提供便利和服务。
列明手段与对应事项核对
-/
def check_716516e12e56_22 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用", ["网络视频", "电子化报到"], "方式", "为代表履职提供便利和服务"⟩
theorem rule_716516e12e56_22 (e : Evidence) :
    review check_716516e12e56_22 e = .listed ↔ matched check_716516e12e56_22 e :=
  listed_iff check_716516e12e56_22 e
example : tests check_716516e12e56_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第十五条（节选）　高等院校、科学技术研究开发机构通过协议定价、技术交易市场挂牌交易、拍卖等方式确定科技成果价格，
列明手段与对应事项核对
-/
def check_2f3252d08cc9_15 : Rule :=
  ⟨"高等院校、科学技术研究开发机构通过", ["协议定价", "技术交易市场挂牌交易", "拍卖"], "方式", "确定科技成果价格"⟩
theorem rule_2f3252d08cc9_15 (e : Evidence) :
    review check_2f3252d08cc9_15 e = .listed ↔ matched check_2f3252d08cc9_15 e :=
  listed_iff check_2f3252d08cc9_15 e
example : tests check_2f3252d08cc9_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第三十五条（节选）　各级人民政府应当对实施免费或者低收费向公众开放的公共体育设施、学校体育设施和社会体育设施，通过政府购买服务、补贴等形式给予支持；
列明手段与对应事项核对
-/
def check_38b348623363_35 : Rule :=
  ⟨"各级人民政府应当对实施免费或者低收费向公众开放的公共体育设施、学校体育设施和社会体育设施，通过", ["政府购买服务", "补贴"], "形式", "给予支持"⟩
theorem rule_38b348623363_35 (e : Evidence) :
    review check_38b348623363_35 e = .listed ↔ matched check_38b348623363_35 e :=
  listed_iff check_38b348623363_35 e
example : tests check_38b348623363_35 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第六条（节选）　广播电台、电视台、报刊出版单位、互联网信息服务提供者和通信运营商应当发挥正确舆论引导作用，宣传报道全民阅读活动，并以开辟专栏、推介优秀出版物、普及阅读知识、刊播全民阅读公益广告等方式提供全民阅读信息服务，
列明手段与对应事项核对
-/
def check_ef7378746420_6 : Rule :=
  ⟨"广播电台、电视台、报刊出版单位、互联网信息服务提供者和通信运营商应当发挥正确舆论引导作用，宣传报道全民阅读活动，并以", ["开辟专栏", "推介优秀出版物", "普及阅读知识", "刊播全民阅读公益广告"], "方式", "提供全民阅读信息服务"⟩
theorem rule_ef7378746420_6 (e : Evidence) :
    review check_ef7378746420_6 e = .listed ↔ matched check_ef7378746420_6 e :=
  listed_iff check_ef7378746420_6 e
example : tests check_ef7378746420_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第三十一条（节选）　鼓励民间文艺表演团体、演出经纪机构、演出场所经营单位等参与公共文化服务活动，文化等有关主管部门可以通过购买服务、提供资源等方式予以支持。
可选手段及所属事项核对
-/
def check_984b277318d8_31 : Rule :=
  ⟨"鼓励民间文艺表演团体、演出经纪机构、演出场所经营单位等参与公共文化服务活动，文化等有关主管部门可以通过", ["购买服务", "提供资源"], "方式", "予以支持"⟩
theorem rule_984b277318d8_31 (e : Evidence) :
    review check_984b277318d8_31 e = .listed ↔ matched check_984b277318d8_31 e :=
  listed_iff check_984b277318d8_31 e
example : tests check_984b277318d8_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第二十二条（节选）　充分发挥大型企业、链主企业的牵头引领作用，支持大型企业与中小企业之间、产业链上下游企业之间的协同合作，通过项目投资、技术对接等方式，促进制造业企业融通发展。
列明手段与对应事项核对
-/
def check_6c2d48c4bdde_22 : Rule :=
  ⟨"充分发挥大型企业、链主企业的牵头引领作用，支持大型企业与中小企业之间、产业链上下游企业之间的协同合作，通过", ["项目投资", "技术对接"], "方式", "促进制造业企业融通发展"⟩
theorem rule_6c2d48c4bdde_22 (e : Evidence) :
    review check_6c2d48c4bdde_22 e = .listed ↔ matched check_6c2d48c4bdde_22 e :=
  listed_iff check_6c2d48c4bdde_22 e
example : tests check_6c2d48c4bdde_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第十二条（节选）　省人民代表大会常务委员会通过立法规划和年度立法计划、专项立法计划等形式，加强对立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_a9ef6a47ad76_12 : Rule :=
  ⟨"省人民代表大会常务委员会通过", ["立法规划和年度立法计划", "专项立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_a9ef6a47ad76_12 (e : Evidence) :
    review check_a9ef6a47ad76_12 e = .listed ↔ matched check_a9ef6a47ad76_12 e :=
  listed_iff check_a9ef6a47ad76_12 e
example : tests check_a9ef6a47ad76_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第十九条（节选）　工会帮助、指导职工与企业在班组、车间、分厂、公司、集团公司等层级，通过召开沟通会、恳谈会、企业行政与企业工会联席会议等形式进行沟通协商，
列明手段与对应事项核对
-/
def check_9aa041a76dfb_19 : Rule :=
  ⟨"工会帮助、指导职工与企业在班组、车间、分厂、公司、集团公司等层级，通过", ["召开沟通会", "恳谈会", "企业行政与企业工会联席会议"], "形式", "进行沟通协商"⟩
theorem rule_9aa041a76dfb_19 (e : Evidence) :
    review check_9aa041a76dfb_19 e = .listed ↔ matched check_9aa041a76dfb_19 e :=
  listed_iff check_9aa041a76dfb_19 e
example : tests check_9aa041a76dfb_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第二十九条（节选）　鼓励单位和个人按照水土保持规划，采取承包、投资、入股等方式参与水土流失治理，
列明手段与对应事项核对
-/
def check_ffbf3ebc24fb_29 : Rule :=
  ⟨"鼓励单位和个人按照水土保持规划，采取", ["承包", "投资", "入股"], "方式", "参与水土流失治理"⟩
theorem rule_ffbf3ebc24fb_29 (e : Evidence) :
    review check_ffbf3ebc24fb_29 e = .listed ↔ matched check_ffbf3ebc24fb_29 e :=
  listed_iff check_ffbf3ebc24fb_29 e
example : tests check_ffbf3ebc24fb_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
