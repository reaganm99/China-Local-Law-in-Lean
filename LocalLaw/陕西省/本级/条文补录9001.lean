import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第十一条（节选）　国家设立的研究开发机构、高等院校通过在技术交易市场挂牌交易、拍卖等方式确定科技成果价格，
列明手段与对应事项核对
-/
def check_5ca6a00e416d_11 : Rule :=
  ⟨"国家设立的研究开发机构、高等院校通过", ["在技术交易市场挂牌交易", "拍卖"], "方式", "确定科技成果价格"⟩
theorem rule_5ca6a00e416d_11 (e : Evidence) :
    review check_5ca6a00e416d_11 e = .listed ↔ matched check_5ca6a00e416d_11 e :=
  listed_iff check_5ca6a00e416d_11 e
example : tests check_5ca6a00e416d_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第二十四条（节选）　(二)依托居家养老服务中心、老年人日间照料中心等，采取上门服务、日间托管等方式，为老年人提供生活照料服务。
列明手段与对应事项核对
-/
def check_a2b3d4085241_24 : Rule :=
  ⟨"(二)依托居家养老服务中心、老年人日间照料中心等，采取", ["上门服务", "日间托管"], "方式", "为老年人提供生活照料服务"⟩
theorem rule_a2b3d4085241_24 (e : Evidence) :
    review check_a2b3d4085241_24 e = .listed ↔ matched check_a2b3d4085241_24 e :=
  listed_iff check_a2b3d4085241_24 e
example : tests check_a2b3d4085241_24 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第十二条（节选）　（三）采用笔录、录音、照相、录像等方式取得证据；
列明手段与对应事项核对
-/
def check_f5b1dab6d0c9_12 : Rule :=
  ⟨"（三）采用", ["笔录", "录音", "照相", "录像"], "方式", "取得证据"⟩
theorem rule_f5b1dab6d0c9_12 (e : Evidence) :
    review check_f5b1dab6d0c9_12 e = .listed ↔ matched check_f5b1dab6d0c9_12 e :=
  listed_iff check_f5b1dab6d0c9_12 e
example : tests check_f5b1dab6d0c9_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第五十一条（节选）　历史建筑可以在保持外观风貌、典型构件以及确保建筑安全的基础上活化利用，通过修缮、改造等方式融入现代生产生活。
列明手段与对应事项核对
-/
def check_d3e0ed22b841_51 : Rule :=
  ⟨"历史建筑可以在保持外观风貌、典型构件以及确保建筑安全的基础上活化利用，通过", ["修缮", "改造"], "方式", "融入现代生产生活"⟩
theorem rule_d3e0ed22b841_51 (e : Evidence) :
    review check_d3e0ed22b841_51 e = .listed ↔ matched check_d3e0ed22b841_51 e :=
  listed_iff check_d3e0ed22b841_51 e
example : tests check_d3e0ed22b841_51 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第四十九条（节选）　（三）二次供水是指将公共供水通过储存、加压等措施提供用水户使用的供水过程；
列明手段与对应事项核对
-/
def check_d676c5667999_49 : Rule :=
  ⟨"（三）二次供水是指将公共供水通过", ["储存", "加压"], "措施", "提供用水户使用的供水过程"⟩
theorem rule_d676c5667999_49 (e : Evidence) :
    review check_d676c5667999_49 e = .listed ↔ matched check_d676c5667999_49 e :=
  listed_iff check_d676c5667999_49 e
example : tests check_d676c5667999_49 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第二十一条（节选）　（三）以勘验、拍照、录音、摄像等方式进行取证;（四）在现场设置警示标志；
列明手段与对应事项核对
-/
def check_472d861e4bd9_21 : Rule :=
  ⟨"（三）以", ["勘验", "拍照", "录音", "摄像"], "方式", "进行取证;（四）在现场设置警示标志"⟩
theorem rule_472d861e4bd9_21 (e : Evidence) :
    review check_472d861e4bd9_21 e = .listed ↔ matched check_472d861e4bd9_21 e :=
  listed_iff check_472d861e4bd9_21 e
example : tests check_472d861e4bd9_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第七条（节选）　全国家庭教育宣传周期间，国家机关、企业事业单位、群团组织、社会组织、居民委员会、村民委员会等，可以通过公益宣传、讲座、论坛、经验分享会、实践活动等形式，集中开展家庭教育宣传以及公益性指导服务活动。
可选手段及所属事项核对
-/
def check_46d9e6c60d7d_7 : Rule :=
  ⟨"全国家庭教育宣传周期间，国家机关、企业事业单位、群团组织、社会组织、居民委员会、村民委员会等，可以通过", ["公益宣传", "讲座", "论坛", "经验分享会", "实践活动"], "形式", "集中开展家庭教育宣传以及公益性指导服务活动"⟩
theorem rule_46d9e6c60d7d_7 (e : Evidence) :
    review check_46d9e6c60d7d_7 e = .listed ↔ matched check_46d9e6c60d7d_7 e :=
  listed_iff check_46d9e6c60d7d_7 e
example : tests check_46d9e6c60d7d_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第四十二条（节选）　（二）参与化解和代理涉法涉诉信访案件工作，采取释法析理、提出处理建议、引导申诉、代理案件等方式，化解矛盾，
列明手段与对应事项核对
-/
def check_90dd1051502b_42 : Rule :=
  ⟨"（二）参与化解和代理涉法涉诉信访案件工作，采取", ["释法析理", "提出处理建议", "引导申诉", "代理案件"], "方式", "化解矛盾"⟩
theorem rule_90dd1051502b_42 (e : Evidence) :
    review check_90dd1051502b_42 e = .listed ↔ matched check_90dd1051502b_42 e :=
  listed_iff check_90dd1051502b_42 e
example : tests check_90dd1051502b_42 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第三十三条（节选）　在水力侵蚀地区，以天然沟壑及其两侧山坡地形成的小流域为单元，采取工程措施、植物措施和保护性耕作等措施，进行坡耕地和沟道水土流失综合治理。
列明手段与对应事项核对
-/
def check_882d21ad74e2_33 : Rule :=
  ⟨"在水力侵蚀地区，以天然沟壑及其两侧山坡地形成的小流域为单元，采取", ["工程措施", "植物措施和保护性耕作"], "措施", "进行坡耕地和沟道水土流失综合治理"⟩
theorem rule_882d21ad74e2_33 (e : Evidence) :
    review check_882d21ad74e2_33 e = .listed ↔ matched check_882d21ad74e2_33 e :=
  listed_iff check_882d21ad74e2_33 e
example : tests check_882d21ad74e2_33 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第四条（节选）　本省对非物质文化遗产采取认定、记录、建档等措施予以保存，
列明手段与对应事项核对
-/
def check_cd97ca87bbe7_4 : Rule :=
  ⟨"本省对非物质文化遗产采取", ["认定", "记录", "建档"], "措施", "予以保存"⟩
theorem rule_cd97ca87bbe7_4 (e : Evidence) :
    review check_cd97ca87bbe7_4 e = .listed ↔ matched check_cd97ca87bbe7_4 e :=
  listed_iff check_cd97ca87bbe7_4 e
example : tests check_cd97ca87bbe7_4 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
