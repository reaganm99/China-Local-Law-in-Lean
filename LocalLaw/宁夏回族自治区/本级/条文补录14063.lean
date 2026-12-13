import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第二十四条（节选）　鼓励和支持企业通过购买科技成果、技术入股等方式，承接区内外科技成果并实施转化；
列明手段与对应事项核对
-/
def check_5b27dbb86639_24 : Rule :=
  ⟨"鼓励和支持企业通过", ["购买科技成果", "技术入股"], "方式", "承接区内外科技成果并实施转化"⟩
theorem rule_5b27dbb86639_24 (e : Evidence) :
    review check_5b27dbb86639_24 e = .listed ↔ matched check_5b27dbb86639_24 e :=
  listed_iff check_5b27dbb86639_24 e
example : tests check_5b27dbb86639_24 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第二十九条（节选）　高等院校、研究开发机构等事业单位通过协议定价、挂牌交易、拍卖等方式确定科技成果价格，
列明手段与对应事项核对
-/
def check_5b27dbb86639_29 : Rule :=
  ⟨"高等院校、研究开发机构等事业单位通过", ["协议定价", "挂牌交易", "拍卖"], "方式", "确定科技成果价格"⟩
theorem rule_5b27dbb86639_29 (e : Evidence) :
    review check_5b27dbb86639_29 e = .listed ↔ matched check_5b27dbb86639_29 e :=
  listed_iff check_5b27dbb86639_29 e
example : tests check_5b27dbb86639_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第三十二条（节选）　（五）以出让公路冠名权、广告权、路域资源开发权、绿化经营权等方式筹集的资金；
列明手段与对应事项核对
-/
def check_3fc55f51e8dd_32 : Rule :=
  ⟨"（五）以", ["出让公路冠名权", "广告权", "路域资源开发权", "绿化经营权"], "方式", "筹集的资金"⟩
theorem rule_3fc55f51e8dd_32 (e : Evidence) :
    review check_3fc55f51e8dd_32 e = .listed ↔ matched check_3fc55f51e8dd_32 e :=
  listed_iff check_3fc55f51e8dd_32 e
example : tests check_3fc55f51e8dd_32 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第七条（节选）　常务委员会综合运用听取和审议专项工作报告、执法检查、专题询问、专题调研等方式开展监督，
列明手段与对应事项核对
-/
def check_b4591d5a5cb1_7 : Rule :=
  ⟨"常务委员会综合运用", ["听取和审议专项工作报告", "执法检查", "专题询问", "专题调研"], "方式", "开展监督"⟩
theorem rule_b4591d5a5cb1_7 (e : Evidence) :
    review check_b4591d5a5cb1_7 e = .listed ↔ matched check_b4591d5a5cb1_7 e :=
  listed_iff check_b4591d5a5cb1_7 e
example : tests check_b4591d5a5cb1_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第二十七条（节选）　工会通过走访慰问、困难帮扶、健康关爱等方式，为新就业形态劳动者提供服务。
列明手段与对应事项核对
-/
def check_14a8966173ab_27 : Rule :=
  ⟨"工会通过", ["走访慰问", "困难帮扶", "健康关爱"], "方式", "为新就业形态劳动者提供服务"⟩
theorem rule_14a8966173ab_27 (e : Evidence) :
    review check_14a8966173ab_27 e = .listed ↔ matched check_14a8966173ab_27 e :=
  listed_iff check_14a8966173ab_27 e
example : tests check_14a8966173ab_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第十四条（节选）　自治区人民政府水行政主管部门及其所属的水工程管理机构和引黄古灌区遗产所在地设区的市、县（市、区）人民政府水行政主管部门应当通过现场检查、自动监测和书面核查等方式，加强对引黄古灌区遗产保护措施落实情况的监督检查，
办理要求中的列举方式核对
-/
def check_12ea20c4d814_14 : Rule :=
  ⟨"自治区人民政府水行政主管部门及其所属的水工程管理机构和引黄古灌区遗产所在地设区的市、县（市、区）人民政府水行政主管部门应当通过", ["现场检查", "自动监测和书面核查"], "方式", "加强对引黄古灌区遗产保护措施落实情况的监督检查"⟩
theorem rule_12ea20c4d814_14 (e : Evidence) :
    review check_12ea20c4d814_14 e = .listed ↔ matched check_12ea20c4d814_14 e :=
  listed_iff check_12ea20c4d814_14 e
example : tests check_12ea20c4d814_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第二十条（节选）　地方金融管理部门、中央金融管理部门驻宁机构加强协调合作，为民营经济组织依法在境内外证券交易所上市、在全国中小企业股份转让系统、区域性股权市场挂牌交易提供指导和服务，支持民营经济组织通过发行股票、债券、资产证券化等方式直接融资。
列明手段与对应事项核对
-/
def check_dd13725a4479_20 : Rule :=
  ⟨"地方金融管理部门、中央金融管理部门驻宁机构加强协调合作，为民营经济组织依法在境内外证券交易所上市、在全国中小企业股份转让系统、区域性股权市场挂牌交易提供指导和服务，支持民营经济组织通过", ["发行股票", "债券", "资产证券化"], "方式", "直接融资"⟩
theorem rule_dd13725a4479_20 (e : Evidence) :
    review check_dd13725a4479_20 e = .listed ↔ matched check_dd13725a4479_20 e :=
  listed_iff check_dd13725a4479_20 e
example : tests check_dd13725a4479_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第三十七条（节选）　开展技术对接、合作和交流，通过知识产权许可、转让等方式，促进知识产权转化和运用。
列明手段与对应事项核对
-/
def check_34823ee79c50_37 : Rule :=
  ⟨"开展技术对接、合作和交流，通过", ["知识产权许可", "转让"], "方式", "促进知识产权转化和运用"⟩
theorem rule_34823ee79c50_37 (e : Evidence) :
    review check_34823ee79c50_37 e = .listed ↔ matched check_34823ee79c50_37 e :=
  listed_iff check_34823ee79c50_37 e
example : tests check_34823ee79c50_37 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第十二条（节选）　通过承包、租赁、拍卖等形式获得使用权的草原、林地，
列明手段与对应事项核对
-/
def check_bc0cb4762cbd_12 : Rule :=
  ⟨"通过", ["承包", "租赁", "拍卖"], "形式", "获得使用权的草原、林地"⟩
theorem rule_bc0cb4762cbd_12 (e : Evidence) :
    review check_bc0cb4762cbd_12 e = .listed ↔ matched check_bc0cb4762cbd_12 e :=
  listed_iff check_bc0cb4762cbd_12 e
example : tests check_bc0cb4762cbd_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第二十八条（节选）　各级人民政府鼓励和支持单位、个人在自愿的前提下，以捐资、投入劳动、合作等形式开展公益性治沙活动。
列明手段与对应事项核对
-/
def check_e821804081ee_28 : Rule :=
  ⟨"各级人民政府鼓励和支持单位、个人在自愿的前提下，以", ["捐资", "投入劳动", "合作"], "形式", "开展公益性治沙活动"⟩
theorem rule_e821804081ee_28 (e : Evidence) :
    review check_e821804081ee_28 e = .listed ↔ matched check_e821804081ee_28 e :=
  listed_iff check_e821804081ee_28 e
example : tests check_e821804081ee_28 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
